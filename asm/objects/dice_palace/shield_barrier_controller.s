/* MODULE OWNERSHIP */
/* @module shield_barrier_controller $03A53C $03AC62 */
/* @region m68k_code shield_barrier_controller_update $03A53C $03A594 */
/* @region pointer_table shield_barrier_controller_phase_dispatch_table $03A594 $03A5C4 */
/* @region m68k_code shield_barrier_controller_phase_handlers $03A5C4 $03AA0A */
/* @region structured_data shield_barrier_controller_shield_tile_sources $03AA0A $03AA22 */
/* @region m68k_code shield_barrier_controller_shield_spawn_helpers $03AA22 $03AACA */
/* @region structured_data shield_barrier_controller_phase_timer_by_rank $03AACA $03AADA */
/* @region m68k_code shield_barrier_controller_scroll_and_spawn_helpers $03AADA $03AC62 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PlacementSpawnCycleController_FindFreeRecordFromPoolCursor $032288 */
/* @external RandomEmitter_SpawnConfiguredRecord $0577BA */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_ImpactFlashPal0 $0565D4 */
/* @external AppearanceScript_ImpactFlashPal0Fast $0565F6 */
/* @external CosineTable $0297FC */
/* @external SineTable $02977C */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace's two placed, map-backed shield barriers and their projectiles.
 * The primary barrier gates the opening camera sequence; the alternate barrier
 * follows the scrolling approach. Both share projectile emission and defeat.
 * Their appearance copies 4x4 metatile words from the loaded foreground
 * definitions into Plane A, updating the map shadow through the DMA service.
 * Shared row-scroll initialization also serves Vortex Base and Timeron.
 * Shield barrier is a descriptive identity; no proper enemy name is established.
 */

    .section .rom.shield_barrier_controller,"ax",@progbits

    .global PlaneA_InitializeHScrollRowsFromCamera
    .global ShieldBarrier_Controller_Update
    .global ShieldBarrier_Projectile_Update

    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern SoundCommandQueue_Enqueue
    .extern PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    .extern FindFreeRecord_D400
    .extern RandomEmitter_SpawnConfiguredRecord
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_ImpactFlashPal0
    .extern AppearanceScript_ImpactFlashPal0Fast
    .extern CosineTable
    .extern SineTable

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/configured_random_emitter_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"

/* Variant is a byte offset into the two-word VRAM destination table. */
    .equ ShieldBarrier_Controller_Phase, recState
    .equ ShieldBarrier_Controller_Variant, 0x06
    .equ ShieldBarrierVariant_Primary, 0x00
    .equ ShieldBarrierVariant_Alternate, 0x02
    .equ ShieldBarrierPhase_Initialize, 0x00
    .equ ShieldBarrierPhase_Approach, 0x04
    .equ ShieldBarrierPhase_ApproachSpawn, 0x08
    .equ ShieldBarrierPhase_ApproachFire, 0x0c
    .equ ShieldBarrierPhase_Defeat, 0x10
    .equ ShieldBarrierPhase_Teardown, 0x14
    .equ ShieldBarrierPhase_WaitForScene, 0x18
    .equ ShieldBarrierPhase_ChooseDirection, 0x1c
    .equ ShieldBarrierPhase_Accelerate, 0x20
    .equ ShieldBarrierPhase_OffsetRamp, 0x24
    .equ ShieldBarrierPhase_StationarySpawn, 0x28
    .equ ShieldBarrierPhase_StationaryFire, 0x2c
    .equ ShieldBarrierPhase_Stride, 0x04
/* +$48: countdown before phase $24, anchor X during $24, lifetime in defeat.
 * +$4A: shot angle / direction / offset countdown, then emitter interval.
 * +$4C/$50 likewise become emitter masks/velocity after defeat preemption. */
    .equ ShieldBarrier_Controller_PhaseTimer, 0x48
    .equ ShieldBarrier_Controller_AnchorScreenX, 0x48
    .equ ShieldCtrl_ProjAngle, 0x4A
    .equ ShieldCtrl_TravelDir, 0x4A
    .equ ShieldBarrier_Controller_ScrollOffsetTimer, 0x4A
    .equ ShieldCtrl_SweepDir, 0x4C
    .equ ShieldBarrier_Controller_ScrollPhase, 0x50
    .equ ShieldBarrier_Controller_ScrollPhaseLowByte, 0x51
    .equ ShieldBarrier_Controller_SavedScreenX, 0x5C
    .equ ShieldCtrl_TeardownBan, 0x58
    .equ ShieldCtrl_BanRelBit, 0x07
    .equ ShieldCtrl_RelVitality, 0x7fff
    .equ ShieldCtrl_ActVitality, 0x0370
    .equ ShieldBarrier_Controller_BossBarPhaseTimer, 0x40
    .equ ShieldCtrl_DirTimerMask, 0x7f
    .equ ShieldCtrl_DirTimerBias, 0x10
    .equ ShieldBarrier_Controller_LeftEntryBoundaryX, 0x0100
    .equ ShieldBarrier_Controller_RightEntryBoundaryX, 0x0170
    .equ ShieldCtrl_AccelStepX, 0x1000
    .equ ShieldBarrier_Controller_LeftSpeedLimit, 0xfffe0000
    .equ ShieldBarrier_Controller_RightSpeedLimit, 0x00020000
    .equ ShieldBarrier_Controller_LeftScrollBoundaryX, 0x00e0
    .equ ShieldCtrl_RightBoundX, 0x0190
    .equ ShieldBarrier_Controller_ScrollPhaseSeed, 0xffff
    .equ ShieldCtrl_BodyRowsM1, 0x9
    .equ ShieldBarrier_Controller_TargetMembership, (1<<CollisionList2Bit)
    .equ ShieldBarrier_Controller_CollisionBounds, RecBounds(-40, 40, -32, 56)
    .equ ShieldBarrier_Controller_PrimaryControl, RecControl_CameraLinked+RecControl_ApplyMotionX
    .equ ShieldBarrier_Controller_AlternateControl, RecControl_CameraLinked
    .equ ShieldBarrier_Controller_AlternateVitality, 0x12c
    .equ ShieldBarrier_Controller_EntryRetireX, 0x60
    .equ ShieldBarrier_Controller_EntryReadyX, 0xa0
/* RAM sources are sixteen foreground tile words, not graphics pixels.
 * Their definition offsets are $AA0/$AC0/$AE0 and $B80/$BA0/$BC0.
 * Blank definition $000 clears the primary base; $E00 restores alternate art.
 * Board/interior resource commands load the definitions at RAM $4000; their
 * editable metatiles and chunks live in assets/source/scene_maps/maps.json.
 * Flight/appearance sprites use the common VRAM $9000/$B000 tile streams. */
    .equ ShieldBarrier_TopFrame0, SceneMap_ForegroundMetatileDefinitions+0xAA0
    .equ ShieldBarrier_BottomFrame0, SceneMap_ForegroundMetatileDefinitions+0xB80
    .equ ShieldBarrier_TopFrame1, SceneMap_ForegroundMetatileDefinitions+0xAC0
    .equ ShieldBarrier_BottomFrame1, SceneMap_ForegroundMetatileDefinitions+0xBA0
    .equ ShieldBarrier_TopFrame2, SceneMap_ForegroundMetatileDefinitions+0xAE0
    .equ ShieldBarrier_BottomFrame2, SceneMap_ForegroundMetatileDefinitions+0xBC0
    .equ ShieldBarrier_BlankMetatile, SceneMap_ForegroundMetatileDefinitions
    .equ ShieldBarrier_AlternateRestoreMetatile, SceneMap_ForegroundMetatileDefinitions+0xE00

    .equ ShieldBarrier_Projectile_FlightPhase, recState
    .equ ShieldBarrier_Projectile_TravelAngle, 0x48
    .equ ShieldProj_Phase_Init, 0x00
    .equ ShieldBarrier_Projectile_FlightPhase_Active, 0x04
    .equ ShieldBarrier_Projectile_DamageGroupAHitBit, 0x04
    .equ ShieldBarrier_Projectile_DamageGroupBHitBit, 0x06
    .equ ShieldBarrier_Projectile_FlightRenderState, RecControl_RenderEnabled+RecControl_CameraLinked+RecControl_ApplyMotionY+RecControl_ApplyMotionX
    .equ ShieldProj_FlightTile, 0x04b5
    .equ ShieldBarrier_Projectile_FlightMappingFrame, 0x0500
    .equ ShieldBarrier_Projectile_FlightSpriteOffset, 0xf8f8
    .equ ShieldProj_DmgCollMemb, (1<<CollisionList1Bit|1<<CollisionList3Bit)
    .equ ShieldBarrier_Projectile_CollisionBounds, RecBounds(-3, 3, -3, 3)
    .equ ShieldBarrier_Projectile_DamageValue, 0x0004
    .equ ShieldBarrier_Projectile_ExitBoundaryY, 0x0140
    .equ ShieldProj_ImpPhase0, 0x0000
    .equ ShieldProj_ImpDampShift, 0x03
    .equ ShieldBarrier_Projectile_ImpactUpwardMotion, 0xffff0000 /* @numeric: Q16.16 upward velocity (-1.0 px/frame), not RAM */
    .equ ShieldProj_AltTileAttr, 0x481|VDP_TilePalette3
    .equ ShieldProj_AltFrame, 0x0000
    .equ ShieldProj_AltSprOff, 0xfcfc

    .equ ShieldBarrier_ProjectileChildSelector, ObjectSelector_ShieldBarrierProjectile
    .equ ShieldBarrier_AppearanceEffectChildSelector, ObjectSelector_ScriptedAppearance
    .equ ShieldBarrier_StandardEnemyChildSelector, ObjectSelector_MeleeGrabEnemy
    .equ ShieldApp_AnimPhase, recState
    .equ ShieldApp_AnimScript, 0x48
    .equ ShieldEnemy_InitRow, 0x06

    .equ ShieldBarrier_Controller_Emitter_Lifetime, 0x48

/*
 * Dispatch the barrier; negative signed vitality preempts EVERY valid phase.
 * The negative path installs defeat state and executes its first tick now.
 * @input A5.l live selector-$0254 record; phase is $00..$2C in steps of four
 * @trash D0 D1 D2 D6 D7 A0 A1 A2
 * @effect record state/motion, child pools, scene flags, banner target/mode,
 *         Plane-A scroll rows, foreground chunk bytes, shake, DMA/sound queues
 * @note Variant must be 0/2, RunningRank an even byte offset $00..$0E.
 *       A5/A6 retained; CCR/X path-dependent, no success result. No VDP port
 *       write here: queued map transfers are committed by the frame pipeline.
 */
ShieldBarrier_Controller_Update:
    move.w  recVitality(a5), d0
    bpl.opt  ShieldBarrier_Controller_DispatchPhase
    move.w  #ShieldBarrierPhase_Defeat, ShieldBarrier_Controller_Phase(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x40, ShieldBarrier_Controller_Emitter_Lifetime(a5)
    clr.w  RandomEmitter_SpawnInterval(a5)
    move.w  #0x1f, RandomEmitter_OffsetMaskX(a5)
    move.w  #0x1f, RandomEmitter_OffsetMaskY(a5)
    clr.w  RandomEmitter_VelocityX(a5)
    move.w  #0xfffd, RandomEmitter_VelocityY(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, RandomEmitter_AppearanceScript(a5)
    move.w  #ShieldBarrier_AppearanceEffectChildSelector, RandomEmitter_ChildSelector(a5)
    clr.w  RandomEmitter_SpawnCooldown(a5)
    move.w  recScreenX(a5), ShieldBarrier_Controller_SavedScreenX(a5)
ShieldBarrier_Controller_DispatchPhase:
    movea.w  ShieldBarrier_Controller_Phase(a5), a0
    movea.l  ShieldBarrier_Controller_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

ShieldBarrier_Controller_PhaseDispatchTable:
    .4byte  ShieldBarrier_Controller_InitializeVariantPhase /* phase $00 */
    .4byte  ShieldBarrier_Controller_EnterApproachPhase /* phase $04 */
    .4byte  ShieldBarrier_Controller_EnterSpawnWindowPhase /* phase $08 */
    .4byte  ShieldBarrier_Controller_EnterProjectilePulsePhase /* phase $0C */
    .4byte  ShieldBarrier_Controller_RunDefeatPhase /* phase $10 */
    .4byte  ShieldBarrier_Controller_RunTeardownPhase /* phase $14 */
    .4byte  ShieldBarrier_Controller_WaitForSceneReleasePhase /* phase $18 */
    .4byte  ShieldBarrier_Controller_SelectHorizontalDirectionPhase /* phase $1C */
    .4byte  ShieldBarrier_Controller_AccelerateTowardScrollEdgePhase /* phase $20 */
    .4byte  ShieldBarrier_Controller_RunOffsetRampPhase /* phase $24 */
    .4byte  ShieldBarrier_Controller_RunSpawnWindowPhase /* phase $28 */
    .4byte  ShieldBarrier_Controller_RunProjectilePulsePhase /* phase $2C */

ShieldBarrier_Controller_InitializeVariantPhase:
    move.b  #ShieldBarrier_Controller_TargetMembership, recCollisionMembership(a5)
    move.l  #ShieldBarrier_Controller_CollisionBounds, recPrimaryBoundsLocalTop(a5)
    movea.l  #ShieldBarrier_Controller_PhaseTimerByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), ShieldBarrier_Controller_PhaseTimer(a5)
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    bne.opt  ShieldBarrier_Controller_InitializeAlternateVariant
    move.w  #ShieldBarrierPhase_WaitForScene, ShieldBarrier_Controller_Phase(a5)
    move.w  #ShieldBarrier_Controller_PrimaryControl, recRenderState(a5)
    move.w  #ShieldCtrl_RelVitality, recVitality(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    rts
ShieldBarrier_Controller_InitializeAlternateVariant:
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.w  #ShieldBarrier_Controller_AlternateControl, recRenderState(a5)
    move.w  #ShieldBarrier_Controller_AlternateVitality, recVitality(a5)
    rts
ShieldBarrier_Controller_EnterApproachPhase:
    cmpi.w  #ShieldBarrier_Controller_EntryRetireX, recScreenX(a5)
    bmi.w  ShieldBarrier_Controller_RetireWhenLeftOfViewport
    subq.w  #0x1, ShieldBarrier_Controller_PhaseTimer(a5)
    bpl.opt  ShieldBarrier_Controller_AnimateBeforeEntry
    cmpi.w  #ShieldBarrier_Controller_EntryReadyX, recScreenX(a5)
    bmi.opt  ShieldBarrier_Controller_AnimateBeforeEntry
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.w  #0x40, ShieldBarrier_Controller_PhaseTimer(a5)
    rts
ShieldBarrier_Controller_AnimateBeforeEntry:
    bsr.w  ShieldBarrier_Controller_QueueAnimatedShieldTilePair
    rts
ShieldBarrier_Controller_EnterSpawnWindowPhase:
    cmpi.w  #ShieldBarrier_Controller_EntryRetireX, recScreenX(a5)
    bmi.w  ShieldBarrier_Controller_RetireWhenLeftOfViewport
ShieldBarrier_Controller_RunSpawnWindowPhase:
    bsr.w  ShieldBarrier_Controller_SpawnStandardEnemyIfPrimaryVariant
    subq.w  #0x1, ShieldBarrier_Controller_PhaseTimer(a5)
    bpl.opt  ShieldBarrier_Controller_AnimateDuringSpawnWindow
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.w  #0x90, ShieldBarrier_Controller_PhaseTimer(a5)
    move.w  #0x0, ShieldCtrl_ProjAngle(a5)
    move.w  #0x0, ShieldCtrl_SweepDir(a5)
    rts
ShieldBarrier_Controller_AnimateDuringSpawnWindow:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bsr.w  ShieldBarrier_Controller_QueueShieldTilePairFromCondition
    rts
ShieldBarrier_Controller_EnterProjectilePulsePhase:
    cmpi.w  #ShieldBarrier_Controller_EntryRetireX, recScreenX(a5)
    bmi.w  ShieldBarrier_Controller_RetireWhenLeftOfViewport
ShieldBarrier_Controller_RunProjectilePulsePhase:
    bsr.w  ShieldBarrier_Controller_SpawnStandardEnemyIfPrimaryVariant
    move.w  #0x4, ScreenShakeXCountdown.w
    subq.w  #0x1, ShieldBarrier_Controller_PhaseTimer(a5)
    bpl.opt  ShieldBarrier_Controller_EmitProjectilePulse
    movea.l  #ShieldBarrier_Controller_PhaseTimerByRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), ShieldBarrier_Controller_PhaseTimer(a5)
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    bne.opt  ShieldBarrier_Controller_RestartAlternatePhase
    move.w  #ShieldBarrierPhase_ChooseDirection, ShieldBarrier_Controller_Phase(a5)
    move.w  #0x20, ShieldBarrier_Controller_PhaseTimer(a5)
    rts
ShieldBarrier_Controller_RestartAlternatePhase:
    move.w  #ShieldBarrierPhase_Approach, ShieldBarrier_Controller_Phase(a5)
    rts
ShieldBarrier_Controller_EmitProjectilePulse:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bsr.w  ShieldBarrier_Controller_QueueShieldTilePairFromCondition
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  ShieldBarrier_Controller_SkipProjectilePulse
    bsr.w  ShieldBarrier_Controller_SpawnProjectileAndTrail
    move.b  #0xcb, d0
    jmp  SoundCommandQueue_Enqueue.l
ShieldBarrier_Controller_SkipProjectilePulse:
    rts
ShieldBarrier_Controller_RunDefeatPhase:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  ShieldBarrier_Controller_UpdateVariantResources
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
ShieldBarrier_Controller_UpdateVariantResources:
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    bne.opt  ShieldBarrier_Controller_AdvanceEmitterLifetime
    bsr.w  ShieldBarrier_Controller_UpdatePlaneARowScrollFromX
ShieldBarrier_Controller_AdvanceEmitterLifetime:
    move.w  #0x7, ScreenShakeXCountdown.w
    subq.w  #0x1, ShieldBarrier_Controller_Emitter_Lifetime(a5)
    bmi.opt  ShieldBarrier_Controller_BeginShieldTeardown
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  ShieldBarrier_Controller_RestoreSavedScreenX
    move.w  #0x40, recScreenX(a5)
    bra.opt  ShieldBarrier_Controller_QueueShieldAndSpawnConfiguredEmitter
ShieldBarrier_Controller_RestoreSavedScreenX:
    move.w  ShieldBarrier_Controller_SavedScreenX(a5), recScreenX(a5)
ShieldBarrier_Controller_QueueShieldAndSpawnConfiguredEmitter:
    bsr.w  ShieldBarrier_Controller_QueueAnimatedShieldTilePair
    jmp  RandomEmitter_SpawnConfiguredRecord.l
ShieldBarrier_Controller_BeginShieldTeardown:
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    bra.w  ShieldBarrier_Controller_QueueShieldBodyRows_FromVariant
/* Teardown marks retirement and queues twelve map blocks. The alternate exit changes chunk
 * definitions; it does not clear the scene-event release bit or banner mode. */
ShieldBarrier_Controller_RunTeardownPhase:
    move.w  #RecControl_Retire, recRenderState(a5)
    bsr.w  ShieldBarrier_Controller_RemoveShieldBaseAndBody
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    bne.opt  ShieldBarrier_Controller_EnterAlternateSceneResourceCleanup
    bclr  #ShieldCtrl_BanRelBit, SceneEventFlags.w
    move.w  #ShieldCtrl_TeardownBan, BannerMode.w
    rts
ShieldBarrier_Controller_EnterAlternateSceneResourceCleanup:
    bra.w  ShieldBarrier_Controller_OpenAlternateChunkDefinitions
/*
 * The scene gate restores protected vitality on each nonnegative update.
 * Release arms the boss bar for fixed C9E0, then initializes row scroll NOW.
 */
ShieldBarrier_Controller_WaitForSceneReleasePhase:
    move.w  #ShieldCtrl_RelVitality, recVitality(a5)
    btst  #ShieldCtrl_BanRelBit, SceneEventFlags.w
    beq.w  ShieldBarrier_Controller_QueueAnimatedShieldTilePair
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.w  #ShieldBarrier_Controller_BossBarPhaseTimer, ShieldBarrier_Controller_PhaseTimer(a5)
    move.w  #ShieldCtrl_ActVitality, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC9E0, BannerBossRecord.w
/*
 * Enable Plane-A row scroll and initialize the first 28 row values from the
 * negated camera X coordinate.
 * @output D0.w wrapped negated integer camera X
 * @output D7.w $FFFF
 * @output A0.l $FFFFE780
 * @trash D0 D7 A0
 * @effect sets PlaneA_ScrollControlFlags.7 and writes words E400..E760, stride $20
 * @note CCR N/Z from the final row MOVE, V=C=0; X from NEG. No A5 use,
 *       no DMA enqueue. Also called by Vortex Base and Timeron.
 */
PlaneA_InitializeHScrollRowsFromCamera:
    bset  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    movea.l  #HScrollDefaultBuffer, a0
    move.w  #0x1b, d7
    move.w  SceneCamera_PlaneA_X.w, d0
    neg.w  d0
PlaneA_InitializeHScrollRowsFromCamera_RowLoop:
    move.w  d0, (a0)
    adda.w  #0x20, a0
    dbra  d7, PlaneA_InitializeHScrollRowsFromCamera_RowLoop
    rts
/*
 * Phase $1C chooses the next horizontal travel direction from the random bit
 * and current viewport side, then arms the acceleration timer for phase $20.
 */
ShieldBarrier_Controller_SelectHorizontalDirectionPhase:
    bsr.w  ShieldBarrier_Controller_SpawnStandardEnemyEvery64Frames
    subq.w  #0x1, ShieldBarrier_Controller_PhaseTimer(a5)
    bpl.w  ShieldBarrier_Controller_AnimateDuringSpawnWindow
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #ShieldCtrl_DirTimerMask, d0
    addi.w  #ShieldCtrl_DirTimerBias, d0
    move.w  d0, ShieldBarrier_Controller_PhaseTimer(a5)
    btst  #0x0, RandomState_Byte1.w
    bne.opt  ShieldBarrier_Controller_CheckRightwardEntry
    cmpi.w  #ShieldBarrier_Controller_LeftEntryBoundaryX, recScreenX(a5)
    bmi.opt  ShieldBarrier_Controller_SetRightwardMovement
ShieldBarrier_Controller_SetLeftwardMovement:
    move.w  #0x0, ShieldCtrl_TravelDir(a5)
    rts
ShieldBarrier_Controller_CheckRightwardEntry:
    cmpi.w  #ShieldBarrier_Controller_RightEntryBoundaryX, recScreenX(a5)
    bpl.opt  ShieldBarrier_Controller_SetLeftwardMovement
ShieldBarrier_Controller_SetRightwardMovement:
    move.w  #0x2, ShieldCtrl_TravelDir(a5)
    rts
/* SUBQ then BPL uses wrapped word N, not an unsigned countdown. Movement has
 * already run this frame. Left speed exactly -2.0 still receives one decrement;
 * right speed exactly +2.0 holds. The original asymmetry is intentional here. */
ShieldBarrier_Controller_AccelerateTowardScrollEdgePhase:
    bsr.w  ShieldBarrier_Controller_SpawnStandardEnemyEvery64Frames
    subq.w  #0x1, ShieldBarrier_Controller_PhaseTimer(a5)
    bpl.opt  ShieldBarrier_Controller_UpdateHorizontalAcceleration
ShieldBarrier_Controller_BeginScrollPhase:
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  recScreenX(a5), ShieldBarrier_Controller_AnchorScreenX(a5)
    move.w  #0x8, ShieldCtrl_TravelDir(a5)
    move.w  #ShieldBarrier_Controller_ScrollPhaseSeed, ShieldBarrier_Controller_ScrollPhase(a5)
    rts
ShieldBarrier_Controller_UpdateHorizontalAcceleration:
    move.w  ShieldCtrl_TravelDir(a5), d0
    bne.opt  ShieldBarrier_Controller_AccelerateRight
    cmpi.l  #ShieldBarrier_Controller_LeftSpeedLimit, recMotionX(a5)
    bmi.opt  ShieldBarrier_Controller_CheckLeftBoundary
    subi.l  #ShieldCtrl_AccelStepX, recMotionX(a5)
ShieldBarrier_Controller_CheckLeftBoundary:
    cmpi.w  #ShieldBarrier_Controller_LeftScrollBoundaryX, recScreenX(a5)
    bmi.opt  ShieldBarrier_Controller_BeginScrollPhase
    bra.opt  ShieldBarrier_Controller_QueueShieldAndScroll
ShieldBarrier_Controller_AccelerateRight:
    cmpi.l  #ShieldBarrier_Controller_RightSpeedLimit, recMotionX(a5)
    bpl.opt  ShieldBarrier_Controller_CheckRightBoundary
    addi.l  #ShieldCtrl_AccelStepX, recMotionX(a5)
ShieldBarrier_Controller_CheckRightBoundary:
    cmpi.w  #ShieldCtrl_RightBoundX, recScreenX(a5)
    bpl.opt  ShieldBarrier_Controller_BeginScrollPhase
ShieldBarrier_Controller_QueueShieldAndScroll:
    bsr.opt  ShieldBarrier_Controller_QueueAnimatedShieldTilePair
    bra.w  ShieldBarrier_Controller_UpdatePlaneARowScrollFromX
/* Publish scroll using the previous X, THEN choose this frame's X. Two of each
 * four ticks spend the +$4A offset countdown; the other two hold anchor X. */
ShieldBarrier_Controller_RunOffsetRampPhase:
    bsr.w  ShieldBarrier_Controller_SpawnStandardEnemyEvery64Frames
    addq.w  #0x1, ShieldBarrier_Controller_ScrollPhase(a5)
    bsr.w  ShieldBarrier_Controller_UpdatePlaneARowScrollFromX
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bsr.opt  ShieldBarrier_Controller_QueueShieldTilePairFromCondition
    btst  #0x1, ShieldBarrier_Controller_ScrollPhaseLowByte(a5)
    bne.opt  ShieldBarrier_Controller_HoldAtAnchorX
    subq.w  #0x1, ShieldBarrier_Controller_ScrollOffsetTimer(a5)
    bmi.opt  ShieldBarrier_Controller_FinishOffsetRamp
    move.w  ShieldBarrier_Controller_AnchorScreenX(a5), d0
    add.w  ShieldBarrier_Controller_ScrollOffsetTimer(a5), d0
    move.w  d0, recScreenX(a5)
    rts
ShieldBarrier_Controller_HoldAtAnchorX:
    move.w  ShieldBarrier_Controller_AnchorScreenX(a5), recScreenX(a5)
    rts
ShieldBarrier_Controller_FinishOffsetRamp:
    move.w  ShieldBarrier_Controller_AnchorScreenX(a5), recScreenX(a5)
    addq.w  #ShieldBarrierPhase_Stride, ShieldBarrier_Controller_Phase(a5)
    move.w  #0x40, ShieldBarrier_Controller_PhaseTimer(a5)
    rts
/*
 * Select frame 0/1 by the caller's BTST result. Variant selects DESTINATION;
 * D0 is the RAM metatile SOURCE at the DMA call. The lower block is VRAM +$200.
 * @input A5.l controller, variant 0/2; CCR Z=1 selects frame 0, Z=0 frame 1
 * @trash D0 D1 A0
 * @effect appends two 4x4 transfers and updates the foreground tile-map shadow
 * @note CCR/X unspecified; DMA service preserves all data/address registers.
 */
ShieldBarrier_Controller_QueueShieldTilePairFromCondition:
    bne.opt  ShieldBarrier_Controller_QueueShieldFrame1
    movea.l  #ShieldBarrier_Controller_VramDestinationByVariant, a0
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.l  #ShieldBarrier_TopFrame0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addi.w  #0x200, d1
    move.l  #ShieldBarrier_BottomFrame0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
/*
 * Select metatile frames 1/2 from frame-counter bit 4 at the same VRAM sites.
 * @input A5.l controller, variant 0/2
 * @trash D0 D1 A0
 * @effect appends two 4x4 transfers and updates the foreground tile-map shadow
 * @note CCR/X unspecified; no queue-capacity check.
 */
ShieldBarrier_Controller_QueueAnimatedShieldTilePair:
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  ShieldBarrier_Controller_QueueShieldFrame2
ShieldBarrier_Controller_QueueShieldFrame1:
    movea.l  #ShieldBarrier_Controller_VramDestinationByVariant, a0
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.l  #ShieldBarrier_TopFrame1, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addi.w  #0x200, d1
    move.l  #ShieldBarrier_BottomFrame1, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
ShieldBarrier_Controller_QueueShieldFrame2:
    movea.l  #ShieldBarrier_Controller_VramDestinationByVariant, a0
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.l  #ShieldBarrier_TopFrame2, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addi.w  #0x200, d1
    move.l  #ShieldBarrier_BottomFrame2, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
/*
 * First defeat expiry blanks ten body blocks starting at destination -$208.
 * @input A5.l controller, variant 0/2
 * @trash D0 D1 D6 D7 A0 A2
 * @effect ten blank 4x4 transfers plus foreground shadow updates
 * @note CCR/X unspecified. Delta words accumulate; they are not row indices.
 */
ShieldBarrier_Controller_QueueShieldBodyRows_FromVariant:
    movea.l  #ShieldBarrier_Controller_VramDestinationByVariant, a0
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    move.w  (a0, d0.w), d1
    subi.w  #0x208, d1
/*
 * @input D1.w base encoded VRAM destination (first delta is zero)
 * @trash D0 D1 D6 D7 A2
 * @effect ten blank 4x4 transfers and foreground shadow updates
 * @note Uses no record pointer; DMA backend preserves GP registers, CCR/X unspecified.
 */
ShieldBarrier_Controller_QueueShieldBodyRows:
    move.w  #0x0, d0
    move.w  #ShieldCtrl_BodyRowsM1, d7
    movea.l  #ShieldBarrier_Controller_ShieldBodyRowDeltas, a2
ShieldBarrier_Controller_QueueShieldBodyRows_Loop:
    move.w  (a2)+, d6
    add.w  d6, d1
    move.l  #ShieldBarrier_BlankMetatile, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    dbra  d7, ShieldBarrier_Controller_QueueShieldBodyRows_Loop
    rts
/*
 * Remove two lower blocks (destination +$600/+$608), then ten body blocks
 * starting at destination +$1F8. Only the alternate lower blocks restore art;
 * all ten body blocks still copy the blank definition.
 * @input A5.l controller, variant 0/2
 * @trash D0 D1 D2 D6 D7 A0 A2
 * @effect twelve 4x4 transfers and foreground shadow updates
 * @note CCR/X unspecified; no hardware writes or queue-capacity check.
 */
ShieldBarrier_Controller_RemoveShieldBaseAndBody:
    movea.l  #ShieldBarrier_Controller_VramDestinationByVariant, a0
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.w  d1, d2
    addi.l  #0x600, d1
    move.w  ShieldBarrier_Controller_Variant(a5), d6
    bne.opt  ShieldBarrier_Controller_RemoveShieldBaseAndBody_AlternateDestination
    move.l  #ShieldBarrier_BlankMetatile, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  d2, d1
    addi.l  #0x608, d1
    move.l  #ShieldBarrier_BlankMetatile, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    bra.opt  ShieldBarrier_Controller_RemoveShieldBaseAndBody_BodyRows
ShieldBarrier_Controller_RemoveShieldBaseAndBody_AlternateDestination:
    move.l  #ShieldBarrier_AlternateRestoreMetatile, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  d2, d1
    addi.l  #0x608, d1
    move.l  #ShieldBarrier_AlternateRestoreMetatile, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
ShieldBarrier_Controller_RemoveShieldBaseAndBody_BodyRows:
    move.w  d2, d1
    addi.w  #0x1f8, d1
    bra.w  ShieldBarrier_Controller_QueueShieldBodyRows

/*
 * Two encoded Plane-A VRAM word destinations, indexed by variant byte offset.
 * The ten signed byte deltas below accumulate BEFORE each blank block copy.
 */
ShieldBarrier_Controller_VramDestinationByVariant:
    .2byte  0xC210
    .2byte  0xC268
ShieldBarrier_Controller_ShieldBodyRowDeltas:
    .2byte  0x0000
    .2byte  0x0008
    .2byte  0x0008
    .2byte  0x0008
    .2byte  0x0008
    .2byte  0x0200
    .2byte  0xFFF8
    .2byte  0xFFF8
    .2byte  0xFFF8
    .2byte  0xFFF8

/* The pool scheduler clears this record once it leaves the entry window. */
ShieldBarrier_Controller_RetireWhenLeftOfViewport:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Attempt projectile, THEN independent trail allocation at Y+$42. A failed
 * projectile does not advance the angle; a failed trail leaves the shot alive.
 * The downward sweep emits zero twice before rising; the upper endpoint once.
 * @input A5.l controller
 * @trash D0 A0
 * @effect zero/one/two partially initialized D400 children; successful first
 *         allocation advances the sweep and installs masked angle (sweep+$A6)
 * @note Allocator does not clear slots. No CCR success result; A5 retained.
 */
ShieldBarrier_Controller_SpawnProjectileAndTrail:
    jsr  FindFreeRecord_D400.l
    bne.w  ShieldBarrier_Controller_SpawnProjectileAndTrail_ReturnIfNoRecord
    move.w  #ShieldBarrier_ProjectileChildSelector, recType(a0)
    move.w  recScreenX(a5), d0
    addi.w  #0x0, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), d0
    addi.w  #0x42, d0
    move.w  d0, recScreenY(a0)
    move.w  ShieldCtrl_SweepDir(a5), d0
    bne.opt  ShieldBarrier_Controller_SpawnProjectileAndTrail_DecreaseLaunchAngle
    addq.w  #0x8, ShieldCtrl_ProjAngle(a5)
    cmpi.w  #0x40, ShieldCtrl_ProjAngle(a5)
    bmi.opt  ShieldBarrier_Controller_SpawnProjectileAndTrail_ConfigureProjectileAngle
    move.w  #0x40, ShieldCtrl_ProjAngle(a5)
    move.w  #0x2, ShieldCtrl_SweepDir(a5)
    bra.opt  ShieldBarrier_Controller_SpawnProjectileAndTrail_ConfigureProjectileAngle
ShieldBarrier_Controller_SpawnProjectileAndTrail_DecreaseLaunchAngle:
    subq.w  #0x8, ShieldCtrl_ProjAngle(a5)
    bpl.opt  ShieldBarrier_Controller_SpawnProjectileAndTrail_ConfigureProjectileAngle
    move.w  #0x0, ShieldCtrl_ProjAngle(a5)
    move.w  #0x0, ShieldCtrl_SweepDir(a5)
ShieldBarrier_Controller_SpawnProjectileAndTrail_ConfigureProjectileAngle:
    move.w  ShieldCtrl_ProjAngle(a5), d0
    addi.w  #0xa6, d0
    andi.w  #0x1fe, d0
    move.w  d0, ShieldBarrier_Projectile_TravelAngle(a0)
    jsr  FindFreeRecord_D400.l
    bne.opt  ShieldBarrier_Controller_SpawnProjectileAndTrail_ReturnIfNoRecord
    move.w  #ShieldBarrier_AppearanceEffectChildSelector, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, ShieldApp_AnimScript(a0)
    move.w  recScreenX(a5), d0
    addi.w  #0x0, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), d0
    addi.w  #0x42, d0
    move.w  d0, recScreenY(a0)
ShieldBarrier_Controller_SpawnProjectileAndTrail_ReturnIfNoRecord:
    rts

/*
 * Eight word countdowns, RunningRank is an even BYTE offset $00..$0E.
 * Loaded at initialization and alternate firing expiry; primary firing expiry
 * reads the table too, then overwrites the result with its fixed $20 timer.
 */
ShieldBarrier_Controller_PhaseTimerByRank:
    .2byte  0x0100
    .2byte  0x00E0
    .2byte  0x00C0
    .2byte  0x00A0
    .2byte  0x0080
    .2byte  0x0060
    .2byte  0x0040
    .2byte  0x0020

/*
 * Fill nineteen Plane A line-scroll entries with controller X minus $4E0.
 * @input A5.l controller
 * @output D0.w wrapped X-$4E0
 * @output D7.w $FFFF
 * @output A0.l $FFFFE660
 * @trash D0 D7 A0
 * @effect writes words E400..E640, stride $20; leaves remaining rows untouched
 * @note CCR N/Z from last MOVE, V=C=0; X from ADDI. Does not enable scroll mode.
 */
ShieldBarrier_Controller_UpdatePlaneARowScrollFromX:
    move.w  recScreenX(a5), d0
    addi.w  #0xfb20, d0
    movea.l  #HScrollDefaultBuffer, a0
    move.w  #0x12, d7
ShieldBarrier_Controller_UpdatePlaneARowScrollFromX_Loop:
    move.w  d0, (a0)
    adda.w  #0x20, a0
    dbra  d7, ShieldBarrier_Controller_UpdatePlaneARowScrollFromX_Loop
    rts
/* Edit loaded foreground CHUNK descriptors, not scroll scratch. Four longwords
 * and four byte entries become zero; two bytes select $B2. Stage streaming owns
 * subsequent publication. These local byte offsets retain their literal form. */
ShieldBarrier_Controller_OpenAlternateChunkDefinitions:
    moveq  #0, d0
    move.l  d0, (SceneMap_ForegroundChunks+0x284).l
    move.l  d0, (SceneMap_ForegroundChunks+0x28C).l
    move.l  d0, (SceneMap_ForegroundChunks+0x294).l
    move.l  d0, (SceneMap_ForegroundChunks+0x29C).l
    move.b  #0xb2, (SceneMap_ForegroundChunks+0x2A5).l
    move.b  #0xb2, (SceneMap_ForegroundChunks+0x2A6).l
    move.b  d0, (SceneMap_ForegroundChunks+0x2C0).l
    move.b  d0, (SceneMap_ForegroundChunks+0x2C8).l
    move.b  d0, (SceneMap_ForegroundChunks+0x2D0).l
    move.b  d0, (SceneMap_ForegroundChunks+0x2D8).l
    rts
/*
 * Skip the periodic melee/grab child for the alternate variant.
 * @input A5.l controller
 * @trash D0 A0
 * @effect may install one child through the shared periodic tail below
 * @note A5 retained; CCR/X path-dependent, no success result.
 */
ShieldBarrier_Controller_SpawnStandardEnemyIfPrimaryVariant:
    move.w  ShieldBarrier_Controller_Variant(a5), d0
    bne.opt  ShieldBarrier_Controller_ReturnWithoutEnemySpawn
/*
 * Every 64 frames, allocate a melee/grab enemy from CC80..CDA0. Only frame
 * count low byte $00 chooses X=$80; $40/$80/$C0 choose X=$1C0 (not alternating).
 * @input A5.l controller (variant test only at the gated entry above)
 * @trash D0 A0
 * @effect may write child selector, reaction row and integer X only
 * @note No slot clear; Y and fractions retained. CCR is not a success result.
 */
ShieldBarrier_Controller_SpawnStandardEnemyEvery64Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  ShieldBarrier_Controller_ReturnWithoutEnemySpawn
    movea.w  #FixedRecordC9E0+0x2A0, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  ShieldBarrier_Controller_ReturnWithoutEnemySpawn
    move.w  #ShieldBarrier_StandardEnemyChildSelector, recType(a0)
    move.w  #0x0, ShieldEnemy_InitRow(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xc0, d0
    bne.opt  ShieldBarrier_Controller_PlaceStandardEnemyAtRightSide
    move.w  #0x80, recScreenX(a0)
    rts
ShieldBarrier_Controller_PlaceStandardEnemyAtRightSide:
    move.w  #0x1c0, recScreenX(a0)
ShieldBarrier_Controller_ReturnWithoutEnemySpawn:
    rts
/*
 * The first call stamps the shield projectile and derives its 16.16 velocity
 * from the launch angle. Subsequent calls keep it flying until either damage
 * group marks a hit or screen Y reaches $140; both exits hand the record to
 * the type-$0100 appearance effect, while the live path alternates two frames.
 * @input A5.l live selector-$0258 record, phase zero/nonzero; even angle byte offset
 * @trash D0 D1 D2 A0 A1
 * @effect installs flight fields or retypes in place to ScriptedAppearance
 * @note Shared frame integration moves the shot before this update. Init does
 *       not process contacts/Y exit until the NEXT update. Impact retains
 *       render control/fractions/status, clears membership, damps X by ASR #3
 *       and sets Y=-1.0; the appearance handler initializes on its next call.
 *       A5/A6 retained; CCR/X path-dependent, no result or hardware/queue write.
 */
ShieldBarrier_Projectile_Update:
    move.w  ShieldBarrier_Projectile_FlightPhase(a5), d0
    bne.opt  ShieldBarrier_Projectile_AdvanceFlightPhase
    addq.w  #ShieldBarrier_Projectile_FlightPhase_Active, ShieldBarrier_Projectile_FlightPhase(a5)
    move.w  #ShieldBarrier_Projectile_FlightRenderState, recRenderState(a5)
    move.w  #ShieldProj_FlightTile, recTileAttributes(a5)
    move.w  #ShieldBarrier_Projectile_FlightMappingFrame, recMappingFrame(a5)
    move.w  #ShieldBarrier_Projectile_FlightSpriteOffset, recSingleSpriteXOffset(a5)
    move.b  #ShieldProj_DmgCollMemb, recCollisionMembership(a5)
    move.l  #ShieldBarrier_Projectile_CollisionBounds, recSecondaryBoundsLocalTop(a5)
    move.w  #ShieldBarrier_Projectile_DamageValue, recDamage(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  ShieldBarrier_Projectile_TravelAngle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x5, d1
    asl.l  #0x5, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    rts
ShieldBarrier_Projectile_AdvanceFlightPhase:
    btst  #ShieldBarrier_Projectile_DamageGroupAHitBit, recCollisionStatus(a5)
    bne.opt  ShieldBarrier_Projectile_ConvertToImpactAppearance
    btst  #ShieldBarrier_Projectile_DamageGroupBHitBit, recCollisionStatus(a5)
    bne.opt  ShieldBarrier_Projectile_ConvertToImpactAppearance
    cmpi.w  #ShieldBarrier_Projectile_ExitBoundaryY, recScreenY(a5)
    bmi.opt  ShieldBarrier_Projectile_AnimateFlightFrame
ShieldBarrier_Projectile_ConvertToImpactAppearance:
    move.w  #ShieldBarrier_AppearanceEffectChildSelector, recType(a5)
    move.l  #AppearanceScript_ImpactFlashPal0, ShieldApp_AnimScript(a5)
    move.w  #ShieldProj_ImpPhase0, ShieldApp_AnimPhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  recMotionX(a5), d0
    asr.l  #ShieldProj_ImpDampShift, d0
    move.l  d0, recMotionX(a5)
    move.l  #ShieldBarrier_Projectile_ImpactUpwardMotion, recMotionY(a5)
    rts
ShieldBarrier_Projectile_AnimateFlightFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  ShieldBarrier_Projectile_AnimateAlternateFlightFrame
    move.w  #ShieldProj_AltTileAttr, recTileAttributes(a5)
    move.w  #ShieldProj_AltFrame, recMappingFrame(a5)
    move.w  #ShieldProj_AltSprOff, recSingleSpriteXOffset(a5)
    rts
ShieldBarrier_Projectile_AnimateAlternateFlightFrame:
    move.w  #ShieldProj_FlightTile, recTileAttributes(a5)
    move.w  #ShieldBarrier_Projectile_FlightMappingFrame, recMappingFrame(a5)
    move.w  #ShieldBarrier_Projectile_FlightSpriteOffset, recSingleSpriteXOffset(a5)
    rts
