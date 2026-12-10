/* MODULE OWNERSHIP */
/* @module scene_camera_controller $004188 $0045A6 */
/* @region m68k_code scene_camera_helpers_and_plane_b_dispatch $004188 $0042FA */
/* @region pointer_table scene_camera_plane_b_line_scroll_phase_table $0042FA $00430A */
/* @region m68k_code scene_camera_plane_b_line_scroll_phases $00430A $004440 */
/* @region m68k_code scene_camera_controller_support $004440 $0045A6 */
/* END MODULE OWNERSHIP */
/*
 * Shared camera velocity, fixed-player scene policy and collision-map services.
 * Ancient Ruins owns the secondary eight-phase line-scroll route: ramp, hold,
 * converge, decay, disable and finish. Scene/map velocities mirror only where
 * explicitly written. Output is a 224-line RAM pair table; frame services own
 * its later DMA. Unrooted latch-clear/scene tails retain bounded identities.
 */

    .section .rom.scene_camera_controller,"ax",@progbits

    .global SceneCamera_SetPlaneAVelocities
    .global SceneCamera_SetPlaneBVelocities
    .global SceneCamera_ClearPlaneAVelocities
    .global ActivePlayerRecords_SetSpritePriority
    .global ActivePlayerRecords_SetRenderPriorityBucket
    .global ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurface
    .global ActivePlayerRecords_EnableCameraLink
    .global ActivePlayerRecords_DisableCameraLink
    .global PlayerPair_ClearEncounterTransitionLatch
    .global PlayerPair_SetEncounterTransitionLatch
    .global ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurface
    .global CollisionAttributes_ResetSceneOverrides
    .global SceneCamera_DispatchPlaneBLineScrollPhase
    .global SceneCamera_ClearPlaneBVelocities
    .global SceneCamera_InitializePlaneBLineScroll

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/stages/ancient_ruins.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/game/player_fields.inc"

/*
 * Module-scoped view of shared scene scratch RAM. Other stage controllers reuse
 * $A9C0 and $A9CC after this line-scroll effect is inactive, so these names are
 * intentionally used only inside this module.
 */
.equ SceneCamera_PlaneBLineScrollA, -0x5640
.equ SceneCamera_PlaneBLineScrollB, -0x563C
.equ SceneCamera_PlaneBLineScrollBiasA, -0x5638
.equ SceneCamera_PlaneBLineScrollBiasB, -0x5634
.equ SceneCamera_LineScrollHoldCountdown, -0x5630
/* These two unrooted tails only clear these local scratch words; finer roles
 * are not established by a producer/consumer chain. */
.equ SceneCamera_PrimaryScratch95C, -0x56A4
.equ SceneCamera_SecondaryScratch95E, -0x56A2

.equ SceneCamera_PhaseStep, 4
.equ SceneCamera_LineScrollEnterY, 0x01400000
.equ SceneCamera_LineScrollLowerY, 0x00800000
.equ SceneCamera_LineScrollMiddleY, 0x01000000
.equ SceneCamera_LineScrollUpperY, 0x01100000
.equ SceneCamera_LineScrollFinishX, 0x1C000000
.equ SceneCamera_LineScrollHoldTicks, 0x600
.equ SceneCamera_LineScrollBiasStepA, 0x800
.equ SceneCamera_LineScrollBiasStepB, 0x400
.equ SceneCamera_LineScrollCapIntegerA, 8
.equ SceneCamera_LineScrollCapIntegerB, 4
.equ SceneCamera_LineScrollGroupCount, 28
.equ SceneCamera_LineScrollGroupShift, 5
.equ SceneCamera_LineScrollBufferBytes, 0x380
.equ SceneCamera_LineScrollTopCell, 20
.equ SceneCollision_OverrideFirst, 0x72
.equ SceneCollision_OverrideWords, 125
.equ SceneCollision_RestoredClass, 0x44
.equ SceneCollision_RestoredTileA, 0x127
.equ SceneCollision_RestoredTileB, 0x128
.equ SceneCollision_RestoredTileC, 0x12C
.equ SceneCollision_RestoredTileD, 0x12E
.equ PlayerSpritePriority_HighByteBit, 7
.equ PlayerAlternateSurfaceBit, 7
.equ Player1SceneRenderState, Player1Record+recRenderState
.equ Player2SceneRenderState, Player2Record+recRenderState
.equ Player1SceneTileAttributes, Player1Record+recTileAttributes
.equ Player2SceneTileAttributes, Player2Record+recTileAttributes
.equ Player1SceneRenderPriority, Player1Record+recRenderPriorityBucket
.equ Player2SceneRenderPriority, Player2Record+recRenderPriorityBucket
.equ Player1SceneBoundaryFlags, Player1Record+playerBoundarySurfaceFlags
.equ Player2SceneBoundaryFlags, Player2Record+playerBoundarySurfaceFlags

/*
 * @input D0.l X signed 16.16 velocity
 * @input D1.l Y signed 16.16 velocity
 * @preserve D0-D7 A0-A6
 * @effect writes Plane-A X/Y velocities in both scene/map camera records
 * @note X/upper SR retained; NZVC describes D1.l, V/C clear. No queue/ports.
 */
SceneCamera_SetPlaneAVelocities:
    move.l  d0, SceneCamera_PlaneA_VelocityX.w
    move.l  d0, MapCamera_PlaneA_VelocityX.w
    move.l  d1, SceneCamera_PlaneA_VelocityY.w
    move.l  d1, MapCamera_PlaneA_VelocityY.w
    rts

/*
 * @input D0.l X signed 16.16 velocity
 * @input D1.l Y signed 16.16 velocity
 * @preserve D0-D7 A0-A6
 * @effect writes Plane-B X/Y velocities in both scene/map camera records
 * @note X/upper SR retained; NZVC describes D1.l, V/C clear. No queue/ports.
 */
SceneCamera_SetPlaneBVelocities:
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  d0, MapCamera_PlaneB_VelocityX.w
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    move.l  d1, MapCamera_PlaneB_VelocityY.w
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect stops Plane-A X/Y motion in both scene/map camera records
 * @note NZVC=$4; X/upper SR retained. No queue/ports.
 */
SceneCamera_ClearPlaneAVelocities:
    clr.l  SceneCamera_PlaneA_VelocityX.w
    clr.l  MapCamera_PlaneA_VelocityX.w
    clr.l  SceneCamera_PlaneA_VelocityY.w
    clr.l  MapCamera_PlaneA_VelocityY.w
    rts

/*
 * Set VDP sprite priority in the high byte of each active player's tile word.
 * @input ActivePlayerMask low bits select fixed P1/P2; no vitality/type test
 * @preserve D0-D7 A0-A6
 * @effect ORs tile attributes with $8000; no queue/ports
 * @note Only Z changes: P2 old priority if active, otherwise Z=1. X/N/V/C and
 *       upper SR retained. Inactive fixed records are untouched.
 */
ActivePlayerRecords_SetSpritePriority:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_SetSpritePrioritySkipP1
    bset  #PlayerSpritePriority_HighByteBit, Player1SceneTileAttributes.w
ActivePlayerRecords_SetSpritePrioritySkipP1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_SetSpritePriorityDone
    bset  #PlayerSpritePriority_HighByteBit, Player2SceneTileAttributes.w
ActivePlayerRecords_SetSpritePriorityDone:
    rts

/*
 * @input D0.b renderer bucket offset (rooted caller supplies $04); active bits
 * @preserve D0-D7 A0-A6
 * @effect replaces only recRenderPriorityBucket in selected fixed records
 * @note No domain guard. P2 active: NZVC from D0.b, V/C clear; otherwise Z=1
 *       and N/V/C from P1 write or entry. X/upper SR retained; no queue/ports.
 */
ActivePlayerRecords_SetRenderPriorityBucket:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_SetRenderPriorityBucketSkipP1
    move.b  d0, Player1SceneRenderPriority.w
ActivePlayerRecords_SetRenderPriorityBucketSkipP1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_SetRenderPriorityBucketDone
    move.b  d0, Player2SceneRenderPriority.w
ActivePlayerRecords_SetRenderPriorityBucketDone:
    rts

/*
 * @input ActivePlayerMask low bits select fixed records
 * @preserve D0-D7 A0-A6
 * @effect clears camera-link control and sets alternate-surface policy bit 7
 * @note X/upper SR retained. N/V/C follow last selected render-word write (or
 *       entry); Z follows P2's prior surface bit if active, else Z=1. No ports.
 */
ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurface:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurfaceSkipP1
    andi.w  #0xFFFF-RecControl_CameraLinked, Player1SceneRenderState.w
    bset  #PlayerAlternateSurfaceBit, Player1SceneBoundaryFlags.w
ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurfaceSkipP1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurfaceDone
    andi.w  #0xFFFF-RecControl_CameraLinked, Player2SceneRenderState.w
    bset  #PlayerAlternateSurfaceBit, Player2SceneBoundaryFlags.w
ActivePlayerRecords_DisableCameraLinkAndEnableAlternateSurfaceDone:
    rts

/*
 * @input ActivePlayerMask low bits select fixed records
 * @preserve D0-D7 A0-A6
 * @effect sets camera-linked control ($0100); no queue/ports
 * @note X/upper SR retained; active word writes set NZ and clear V/C. If P2 is
 *       inactive, final Z=1 regardless of P1 write. Other inactive bits ignored.
 */
ActivePlayerRecords_EnableCameraLink:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_EnableCameraLinkSkipP1
    ori.w  #RecControl_CameraLinked, Player1SceneRenderState.w
ActivePlayerRecords_EnableCameraLinkSkipP1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_EnableCameraLinkDone
    ori.w  #RecControl_CameraLinked, Player2SceneRenderState.w
ActivePlayerRecords_EnableCameraLinkDone:
    rts

/*
 * @input ActivePlayerMask low bits select fixed records
 * @preserve D0-D7 A0-A6
 * @effect clears camera-linked control ($0100); no queue/ports
 * @note X/upper SR retained; active word writes set NZ and clear V/C. If P2 is
 *       inactive, final Z=1 regardless of P1 write. Mask bits 0/1 both clear
 *       preserves N/V/C from entry.
 */
ActivePlayerRecords_DisableCameraLink:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_DisableCameraLinkSkipP1
    andi.w  #0xFFFF-RecControl_CameraLinked, Player1SceneRenderState.w
ActivePlayerRecords_DisableCameraLinkSkipP1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_DisableCameraLinkDone
    andi.w  #0xFFFF-RecControl_CameraLinked, Player2SceneRenderState.w
ActivePlayerRecords_DisableCameraLinkDone:
    rts

/*
 * The encounter-transition latch is bit 7 of each player's $C0 field.
 * Only that bit is proven here; the remaining field bits stay unnamed.
 * @preserve D0-D7 A0-A6
 * @effect clears the high-byte bit in BOTH fixed records regardless of mask
 * @note No known caller in maintained source. Z is inverse of old P2 bit;
 *       X/N/V/C and upper SR retained. No queue/ports.
 */
PlayerPair_ClearEncounterTransitionLatch:
    bclr  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bclr  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect sets encounter-transition high-byte bit 7 in BOTH fixed records
 * @note Ignores active mask. Z is inverse of old P2 bit; X/N/V/C and upper SR
 *       retained. No queue/ports. Flying Battleship is the rooted caller.
 */
PlayerPair_SetEncounterTransitionLatch:
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    rts

/*
 * @input ActivePlayerMask low bits select fixed records
 * @preserve D0-D7 A0-A6
 * @effect sets camera-link control and clears alternate-surface policy bit 7
 * @note X/upper SR retained. N/V/C follow last selected render-word write (or
 *       entry); Z follows P2's prior surface bit if active, else Z=1. No ports.
 */
ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurface:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurfaceSkipP1
    ori.w  #RecControl_CameraLinked, Player1SceneRenderState.w
    bclr  #PlayerAlternateSurfaceBit, Player1SceneBoundaryFlags.w
ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurfaceSkipP1:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurfaceDone
    ori.w  #RecControl_CameraLinked, Player2SceneRenderState.w
    bclr  #PlayerAlternateSurfaceBit, Player2SceneBoundaryFlags.w
ActivePlayerRecords_EnableCameraLinkAndDisableAlternateSurfaceDone:
    rts

/*
 * Ancient Ruins restores a 250-byte collision-attribute span, then four tile
 * classes; indices name bytes in the expanded lookup, not object record fields.
 * @output D0.l zero; D1.w=$FFFF (incoming high word retained)
 * @output A0.l SceneMap_CollisionAttributes
 * @trash D0 D1 A0
 * @effect zeroes [$FFFF7872,$FFFF796C), then restores four $44 class bytes
 * @note NZVC=0 from final positive byte; X/upper SR retained. No queue/ports.
 */
CollisionAttributes_ResetSceneOverrides:
    lea.l  SceneMap_CollisionAttributes+SceneCollision_OverrideFirst.l, a0
    moveq  #0, d0
    move.w  #SceneCollision_OverrideWords-1, d1
CollisionAttributes_ResetSceneOverridesLoop:
    move.w  d0, (a0)+
    dbra  d1, CollisionAttributes_ResetSceneOverridesLoop
    lea.l  SceneMap_CollisionAttributes.l, a0
    move.b  #SceneCollision_RestoredClass, SceneCollision_RestoredTileA(a0)
    move.b  #SceneCollision_RestoredClass, SceneCollision_RestoredTileB(a0)
    move.b  #SceneCollision_RestoredClass, SceneCollision_RestoredTileC(a0)
    move.b  #SceneCollision_RestoredClass, SceneCollision_RestoredTileD(a0)
    rts

/*
 * Ancient Ruins calls after its primary phase; transitions can fall through
 * several secondary phases this frame. Phase $10 enters AFTER hold seed.
 * @input SceneSecondarySequenceStep.w $00/$04/.../$1C; initialized camera/buffer
 * @trash D0-D7 A0 A2 A3
 * @effect phase-specific scene/map motion, scroll cache/flags and A9C0-D1 work;
 *         buffer-writing paths fill $380 bytes through HScrollDmaSource
 * @note No index guard or public CCR result; A1/A4-A6 and upper SR retained.
 *       Buffer requires signed next-Y integer >= -56; below that, DBRA counts
 *       and indexed spans can overrun. Mode cleanup clears whole flag bytes.
 *       Symbolic table resolves all eight static targets; its GP bound does
 *       not prove the indexed buffer/DBRA input domain or natural-play timing.
 */
SceneCamera_DispatchPlaneBLineScrollPhase:
    move.w  SceneSecondarySequenceStep.w, d0
    asr.w  #0x1, d0
    lea.l  SceneCamera_PlaneBLineScrollPhaseTable(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

SceneCamera_PlaneBLineScrollPhaseTable:
/*
 * Signed targets are relative to each table word.
 */
    .2byte  SceneCamera_EnterPlaneBLineScrollRamp-. /* phase $00 */
    .2byte  SceneCamera_GrowPlaneBLineScrollTowardLowerThreshold-. /* phase $04 */
    .2byte  SceneCamera_GrowPlaneBLineScrollTowardMiddleThreshold-. /* phase $08 */
    .2byte  SceneCamera_GrowPlaneBLineScrollTowardUpperThreshold-. /* phase $0C */
    .2byte  SceneCamera_SustainPlaneBLineScrollUntilPairConverges-. /* phase $10 */
    .2byte  SceneCamera_DecayPlaneBLineScrollUntilMotionGate-. /* phase $14 */
    .2byte  SceneCamera_WaitForPlaneAXFinishThreshold-. /* phase $18 */
    .2byte  SceneCamera_PlaneBLineScrollComplete-. /* phase $1C */

SceneCamera_EnterPlaneBLineScrollRamp:
/* Enter the Plane-B line-scroll phase: clamp the camera target, enable the
 * per-line VDP mode/plane flags, and seed the alternating scroll pair that
 * VdpDmaQueue_EnqueueHScrollTable will submit from HScrollDmaSource each VBlank.
 */
    cmpi.l  #SceneCamera_LineScrollEnterY, SceneCamera_PlaneB_Y.w
    bgt.w  SceneCamera_DeriveSecondaryMotionMirrored
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w
    move.l  #SceneCamera_LineScrollEnterY, SceneCamera_PlaneB_Y.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneB_ScrollControlFlags.w
    move.b  #PlaneScroll_ManualHorizontal, PlaneA_ScrollControlFlags.w
    bsr.w  SceneCamera_InitializePlaneBLineScroll

SceneCamera_GrowPlaneBLineScrollTowardLowerThreshold:
    cmpi.l  #SceneCamera_LineScrollLowerY, SceneCamera_PlaneB_Y.w
    ble.opt  SceneCamera_AdvanceAfterLowerPlaneBThreshold
    bsr.w  SceneCamera_DeriveSecondaryMotionMirrored
    bra.w  SceneCamera_GrowPlaneBLineScroll

SceneCamera_AdvanceAfterLowerPlaneBThreshold:
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w

SceneCamera_GrowPlaneBLineScrollTowardMiddleThreshold:
    cmpi.l  #SceneCamera_LineScrollMiddleY, SceneCamera_PlaneB_Y.w
    bge.opt  SceneCamera_AdvanceAfterMiddlePlaneBThreshold
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x2, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    asr.l  #0x2, d1
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    move.l  d1, MapCamera_PlaneB_VelocityY.w
    bra.w  SceneCamera_GrowPlaneBLineScroll
SceneCamera_AdvanceAfterMiddlePlaneBThreshold:
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w
    move.l  #SceneCamera_LineScrollMiddleY, MapCamera_PlaneB_Y.w
    bsr.w  SceneCamera_ClearPlaneBVelocities

SceneCamera_GrowPlaneBLineScrollTowardUpperThreshold:
    cmpi.l  #SceneCamera_LineScrollUpperY, SceneCamera_PlaneB_Y.w
    bge.opt  SceneCamera_AdvanceAfterUpperPlaneBThreshold
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x2, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    asr.l  #0x2, d1
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    bra.w  SceneCamera_GrowPlaneBLineScroll
SceneCamera_AdvanceAfterUpperPlaneBThreshold:
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w
    bsr.opt  SceneCamera_ClearPlaneBVelocities

/* Seed only on the phase-$0C fall-through; the phase-$10 table skips this. */
SceneCamera_StartPlaneBLineScrollHold:
    move.w  #SceneCamera_LineScrollHoldTicks, SceneCamera_LineScrollHoldCountdown.w
SceneCamera_SustainPlaneBLineScrollUntilPairConverges:
    subq.w  #0x1, SceneCamera_LineScrollHoldCountdown.w
    bpl.opt  SceneCamera_SustainPlaneBLineScroll
    move.w  SceneCamera_PlaneBLineScrollA.w, d0
    sub.w  SceneCamera_PlaneBLineScrollB.w, d0
    andi.w  #0xFF, d0
    cmpi.w  #0x2, d0
    beq.opt  SceneCamera_AdvanceToPlaneBLineScrollDecay
SceneCamera_SustainPlaneBLineScroll:
    bsr.opt  SceneCamera_DeriveSecondaryMotion
    bra.w  SceneCamera_GrowPlaneBLineScroll

SceneCamera_AdvanceToPlaneBLineScrollDecay:
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w

SceneCamera_DecayPlaneBLineScrollUntilMotionGate:
    tst.w  AncientRuins_WaveCompletionSignal.w
    beq.opt  SceneCamera_ContinuePlaneBLineScrollDecay
    move.l  SceneCamera_PlaneB_Y.w, d0
    andi.l  #0xFFFFFF, d0
    sub.l  SceneCamera_PlaneB_VelocityY.w, d0
    btst  #0x18, d0
    bne.opt  SceneCamera_AdvanceAfterPlaneBMotionGate
SceneCamera_ContinuePlaneBLineScrollDecay:
    bsr.opt  SceneCamera_DeriveSecondaryMotion
    bra.opt  SceneCamera_DecayPlaneBLineScroll
SceneCamera_AdvanceAfterPlaneBMotionGate:
/* Leave the line-scroll phase once the Plane-B motion gate completes: disable
 * the cached per-line mode and both plane flags, then stop the mirrored
 * velocities before the final camera state runs. That fall-through can derive
 * new scene velocity and map Y immediately; it does not promise a stopped wait. */
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w
    clr.b  VdpRegisterCache_ScrollModeValue.w
    clr.b  PlaneB_ScrollControlFlags.w
    clr.b  PlaneA_ScrollControlFlags.w
    bsr.opt  SceneCamera_ClearPlaneBVelocities

/* Direct phase-$18 entry does not perform the preceding mode/flag clear. */
SceneCamera_WaitForPlaneAXFinishThreshold:
    cmpi.l  #SceneCamera_LineScrollFinishX, SceneCamera_PlaneA_X.w
    blt.opt  SceneCamera_DeriveSecondaryMotionMirrored
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w

SceneCamera_PlaneBLineScrollComplete:
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect stops Plane-B X/Y motion in both scene/map camera records
 * @note NZVC=$4; X/upper SR retained. No queue/ports.
 */
SceneCamera_ClearPlaneBVelocities:
    clr.l  SceneCamera_PlaneB_VelocityX.w
    clr.l  MapCamera_PlaneB_VelocityX.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
    clr.l  MapCamera_PlaneB_VelocityY.w
    rts

/*
 * Quarter Plane-A X and halve Y into scene Plane-B velocity; mirror Y only.
 * Map Plane-B X velocity remains unchanged.
 * @trash D0 D1
 * @note Arithmetic shifts round negative values down; source velocities retained.
 */
SceneCamera_DeriveSecondaryMotionMirrored:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x2, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    asr.l  #0x1, d1
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    move.l  d1, MapCamera_PlaneB_VelocityY.w
    rts

/*
 * Same scene velocity derivation, retaining BOTH map velocities.
 * @trash D0 D1
 */
SceneCamera_DeriveSecondaryMotion:
    move.l  SceneCamera_PlaneA_VelocityX.w, d0
    asr.l  #0x2, d0
    move.l  d0, SceneCamera_PlaneB_VelocityX.w
    move.l  SceneCamera_PlaneA_VelocityY.w, d1
    asr.l  #0x1, d1
    move.l  d1, SceneCamera_PlaneB_VelocityY.w
    rts

/*
 * @output D0.l current SceneCamera_PlaneB_X, including its fraction
 * @trash D0
 * @effect seeds both alternating accumulators and clears their velocity biases
 * @note Does not set phases/countdown/modes or fill buffer. NZVC=$4; X/upper SR
 *       retained. Ancillary A9D0 and map/scene velocities survive. No ports.
 */
SceneCamera_InitializePlaneBLineScroll:
    move.l  SceneCamera_PlaneB_X.w, d0
    move.l  d0, SceneCamera_PlaneBLineScrollA.w
    move.l  d0, SceneCamera_PlaneBLineScrollB.w
    clr.l  SceneCamera_PlaneBLineScrollBiasA.w
    clr.l  SceneCamera_PlaneBLineScrollBiasB.w
    rts

SceneCamera_DecayPlaneBLineScroll:
    /* Zero floor is valid for the seeded 0..cap bias domain, not wrapped longs. */
    subi.l  #SceneCamera_LineScrollBiasStepA, SceneCamera_PlaneBLineScrollBiasA.w
    bpl.opt  SceneCamera_DecayLineScrollBiasB
    clr.l  SceneCamera_PlaneBLineScrollBiasA.w
SceneCamera_DecayLineScrollBiasB:
    subi.l  #SceneCamera_LineScrollBiasStepB, SceneCamera_PlaneBLineScrollBiasB.w
    bpl.opt  SceneCamera_DecayComplete
    clr.l  SceneCamera_PlaneBLineScrollBiasB.w
SceneCamera_DecayComplete:
    bra.opt  SceneCamera_UpdatePlaneBLineScrollBuffer

SceneCamera_GrowPlaneBLineScroll:
/*
 * Grow the two velocity biases to fixed caps of $00080000/$00040000.
 */
    addi.l  #SceneCamera_LineScrollBiasStepA, SceneCamera_PlaneBLineScrollBiasA.w
    moveq  #SceneCamera_LineScrollCapIntegerA, d0
    swap  d0
    cmp.l  SceneCamera_PlaneBLineScrollBiasA.w, d0
    bge.opt  SceneCamera_GrowLineScrollBiasB
    move.l  d0, SceneCamera_PlaneBLineScrollBiasA.w
SceneCamera_GrowLineScrollBiasB:
    addi.l  #SceneCamera_LineScrollBiasStepB, SceneCamera_PlaneBLineScrollBiasB.w
    moveq  #SceneCamera_LineScrollCapIntegerB, d0
    swap  d0
    cmp.l  SceneCamera_PlaneBLineScrollBiasB.w, d0
    bge.opt  SceneCamera_UpdatePlaneBLineScrollBuffer
    move.l  d0, SceneCamera_PlaneBLineScrollBiasB.w

/*
 * Advance 16.16 accumulators, then fill 28 eight-line groups (896 bytes).
 * Leading groups use -A.X / B=0. Remaining groups repeat -A.X / -B.A,-B.B;
 * frame parity swaps B order. MOVEM predecrement retains ascending register
 * order in memory. VBlank queues 1024 source bytes, leaving the final 128 here.
 * @trash D0-D7 A0 A2 A3
 * @effect updates A9C0/A9C4 and RAM through HScrollDmaSource; no queue/ports
 * @note Let y=signed high word of wrapped B.Y+B.VY, g=max(0,20-floor(y/8)).
 *       Normal g=0..27 fills exactly [source,source+$380). g=28 runs 65,536
 *       main groups; larger g also overruns and can wrap signed indexed start.
 *       A1/A4-A6 and upper SR retained. Return CCR/X follows final NEG.W B pair.
 */
SceneCamera_UpdatePlaneBLineScrollBuffer:
    move.l  SceneCamera_PlaneB_VelocityX.w, d0
    move.l  d0, d1
    add.l  SceneCamera_PlaneBLineScrollBiasA.w, d0
    add.l  d0, SceneCamera_PlaneBLineScrollA.w
    add.l  SceneCamera_PlaneBLineScrollBiasB.w, d1
    add.l  d1, SceneCamera_PlaneBLineScrollB.w
    move.w  #SceneCamera_LineScrollGroupCount, d1
    move.l  SceneCamera_PlaneB_Y.w, d0
    add.l  SceneCamera_PlaneB_VelocityY.w, d0
    swap  d0
    asr.w  #0x3, d0
    subi.w  #SceneCamera_LineScrollTopCell, d0
    bpl.opt  SceneCamera_FillMainHScrollSpan
    neg.w  d0
    sub.w  d0, d1
    move.w  d0, d2
    asl.w  #SceneCamera_LineScrollGroupShift, d2
    movea.l  HScrollDmaSource.w, a0
    lea.l  (a0, d2.w), a0
    subq.w  #0x1, d0
    move.w  SceneCamera_PlaneA_X.w, d2
    neg.w  d2
    swap  d2
    clr.w  d2
    move.l  d2, d3
    move.l  d2, d4
    move.l  d2, d5
    move.l  d2, d6
    move.l  d2, d7
    movea.l  d2, a2
    movea.l  d2, a3
SceneCamera_FillLeadingHScrollSpan:
    movem.l  d2-d7/a2-a3, -(a0)
    dbra  d0, SceneCamera_FillLeadingHScrollSpan
SceneCamera_FillMainHScrollSpan:
    movea.l  HScrollDmaSource.w, a0
    lea.l  SceneCamera_LineScrollBufferBytes(a0), a0
    subq.w  #0x1, d1
    move.w  SceneCamera_PlaneA_X.w, d2
    neg.w  d2
    swap  d2
    move.l  d2, d3
    btst  #GameStateFrame_ParityBit, GameStateFrameCounter_LowByte.w
    bne.opt  SceneCamera_UseOddFrameLineScrollOrder
    move.w  SceneCamera_PlaneBLineScrollA.w, d2
    move.w  SceneCamera_PlaneBLineScrollB.w, d3
    bra.opt  SceneCamera_NegateLineScrollPair
SceneCamera_UseOddFrameLineScrollOrder:
    move.w  SceneCamera_PlaneBLineScrollA.w, d3
    move.w  SceneCamera_PlaneBLineScrollB.w, d2
SceneCamera_NegateLineScrollPair:
    neg.w  d2
    neg.w  d3
    move.l  d2, d4
    move.l  d2, d6
    movea.l  d2, a2
    move.l  d3, d5
    move.l  d3, d7
    movea.l  d3, a3
SceneCamera_FillMainHScrollLoop:
    movem.l  d2-d7/a2-a3, -(a0)
    dbra  d1, SceneCamera_FillMainHScrollLoop
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect sets scene-event bit 7, clears bit 0 and local $A95C, advances primary
 * @note No maintained-source caller identified; local scratch purpose unknown.
 *       CCR/X from wrapped phase ADDQ; upper SR retained, no queue/ports.
 */
SceneCamera_AdvancePhaseAndSetFlags:
    bset  #SceneEvent_RequestBit, SceneEventFlags.w
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    clr.w  SceneCamera_PrimaryScratch95C.w
    addq.w  #SceneCamera_PhaseStep, ScenePrimarySequenceStep.w
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect clears local $A95E scratch and advances secondary by four
 * @note No maintained-source caller identified; scratch purpose unknown.
 *       CCR/X from wrapped phase ADDQ; upper SR retained, no queue/ports.
 */
SceneCamera_ClearField95EAndAdvanceState:
    clr.w  SceneCamera_SecondaryScratch95E.w
    addq.w  #SceneCamera_PhaseStep, SceneSecondarySequenceStep.w
    rts
