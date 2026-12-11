/* MODULE OWNERSHIP */
/* @module command_scene_wave_and_orbit_records $050EA0 $05188E */
/* @region m68k_code command_scene_horizontal_hazard_update $050EA0 $050F3A */
/* @region structured_data scroll_band_dma_destinations $050F3A $050F48 */
/* @region m68k_code scroll_band_burst_controller_update $050F48 $050FAC */
/* @region pointer_table scroll_band_burst_controller_lifecycle_phase_table $050FAC $050FB4 */
/* @region m68k_code scroll_band_burst_controller_initialization $050FB4 $050FD8 */
/* @region structured_data scroll_band_burst_timer_by_rank $050FD8 $050FE8 */
/* @region m68k_code scroll_band_burst_and_heavy_body_initialization $050FE8 $05114A */
/* @region structured_data heavy_body_drop_variant_by_difficulty $05114A $051152 */
/* @region m68k_code descending_heavy_body_and_orbit_entry $051152 $051344 */
/* @region pointer_table four_record_orbit_controller_lifecycle_phase_table $051344 $051370 */
/* @region m68k_code four_record_orbit_and_rank_shooter_lifecycle $051370 $0517E0 */
/* @region structured_data rank_timed_shooter_fire_delay_by_rank $0517E0 $0517F0 */
/* @region m68k_code rank_timed_shooter_defeat_cleanup $0517F0 $051828 */
/* @region structured_data command_scene_spawn_lists $051828 $05188E */
/* @external AppearanceScriptStep_BurstPal3Frames $05663C */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SmokePuffPal3Short $0564FC */
/* @external AppearanceScript_FontSparkleLoop $05668C */
/* @external AwardScore $0035D6 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_C980 $0560DA */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external ScriptedAppearance_Update $0561F4 */
/* @external PlacementSpawnCycleController_FindFreeRecord $032282 */
/* @external CommandSceneHorizontalHazard_Frame $0E0AF8 */
/* @external PackedSpriteFrame_SharedPacked_164 $0E0B10 */
/* @external RankTimedShooter_IdleAnimation $0E2A58 */
/* @external RankTimedShooter_FiringAnimation $0E2A72 */
/* @external GoldenSilver_SatelliteTileAttributes $061B14 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external Random_Next $003630 */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRecordFromCE00AtOffset $056AFE */
/* @external SpawnRisingPickupByRandomBits $0585DC */
/* @external SpawnRisingDropVariant $05861C */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* END MODULE OWNERSHIP */
/*
 * Final Stage's command scene owns horizontal hazards, scroll-band bursts,
 * solid/descending bodies and ranked shooters, with three native spawn lists.
 * The four-satellite orbit also serves Smash Daisaku's Stage 5 exit scene.
 * Appearance, map and graphics owners remain shared; artwork identities are
 * bounded by these mechanical roles. Record reuse is deliberately partial.
 */

    .section .rom.command_scene_wave_and_orbit_records,"ax",@progbits

    .global CommandScene_SpawnSevenScrollBands
    .global CommandSpawnList_Apply
    .global CommandSpawnList_Opening
    .global CommandSpawnList_MidEncounter
    .global CommandSpawnList_LateEncounter
    .global CommandSceneHorizontalHazard_Update
    .global ScrollBandBurstController_Update
    .global HeavyBodyController_Update
    .global DescendingHeavyBodyController_Update
    .global HeavyBodyDebris_Update
    .global DefeatFragmentEmitter_Update
    .global FourRecordOrbitController_Update
    .global OrbitBounceEffect_Update
    .global RankTimedShooterController_Update

    .extern AppearanceScriptStep_BurstPal3Frames
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SmokePuffPal3Short
    .extern AppearanceScript_FontSparkleLoop
    .extern AwardScore
    .extern CosineTable
    .extern FindFreeRecord_C980
    .extern FindFreeRecord_D400
    .extern ScriptedAppearance_Update
    .extern PlacementSpawnCycleController_FindFreeRecord
    .extern CommandSceneHorizontalHazard_Frame
    .extern PackedSpriteFrame_SharedPacked_164
    .extern RankTimedShooter_IdleAnimation
    .extern RankTimedShooter_FiringAnimation
    .extern GoldenSilver_SatelliteTileAttributes
    .extern PickTargetPlayerByFrameBit
    .extern Random_Next
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRecordFromCE00AtOffset
    .extern SpawnRisingPickupByRandomBits
    .extern SpawnRisingDropVariant
    .extern VdpDmaQueue_Append4x4Block

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/game_vdp.inc"

    .equ CmdHazard_Phase, recState
    .equ ScrollBurst_Phase, recState
    .equ ScrollBandBurstController_SpawnTimer, 0x48
    .equ ScrollBurst_MapBlockDst, 0x4A /* VDP destination selector, not angle */
    .equ ScrollBurst_Block1, SceneMap_ForegroundMetatileDefinitions+0xBA0
    .equ ScrollBurst_Block2, SceneMap_ForegroundMetatileDefinitions+0xC00
    .equ HeavyBodyController_LifecyclePhase, recState
    .equ HeavyBodyDebris_LifecyclePhase, recState
    .equ DescHeavy_Phase, recState
    .equ DescendingHeavyBodyController_TargetScreenY, 0x48
    .equ DescHeavy_Complete, 0x4A
    .equ DefeatFragmentEmitter_SpawnTimer, 0x48
    .equ FourOrbit_Phase, recState
    .equ FourOrbit_FormRecs, FixedRecordC9E0+ObjectRecordSize
    .equ FourOrbit_RecCount, 4
    .equ FourOrbit_RecStride, ObjectRecordSize
    .equ FourRecordOrbitController_TargetFormationRadius, 0x4A
    .equ FourRecordOrbitController_PhaseTimer, 0x4E
    .equ FourRecordOrbitController_FormationRadius, 0x5C
    .equ FourOrbit_RadiusStep, 0x00008000
    .equ FourOrbit_InitRadius, 0x0010
    .equ FourOrbit_OrbitRadius, 0x0020
    .equ FourOrbit_ReentryRadius, 0x0014
    .equ FourOrbit_CenterY, 0x0120
    .equ FourOrbit_AnimY, 0x00E0
    .equ FourOrbit_ExitY, 0x0130
    .equ FourOrbit_ExitX, 0x01B0
    .equ FourOrbit_AscendTimer, 0x00A0
    .equ FourOrbit_AnimTimer, 0x0010
    .equ FourOrbit_ScrollHold, 0x0100
    .equ FourOrbit_PostScroll, 0x0080
    .equ FourOrbit_DoneTimer, 0x0030
    .equ FourOrbit_AnimSfxMask, 0x0007
    .equ FourOrbit_DescSfxMask, 0x000F
    .equ FourOrbit_SpawnMask, 0x0007
    .equ FourOrbit_ScrollPhase, FixedRecordC9E0+recState
    .equ FourOrbit_SceneAttrMask, SceneWorkspace8000+0x8A
    .equ FourOrbit_PhaseAscend, 0x04
    .equ FourOrbit_PhaseReenter, 0x28
    .equ OrbitBounceEffect_BounceCount, 0x5C
    .equ OrbitBounceEffect_GravityStep, 0x00006000
    .equ OrbitBounce_SpawnOffY, 0x0018
    .equ OrbitBounce_InitVelY, 0x0010
    .equ OrbitBounceEffect_FloorY, 0x0140
    .equ RankShoot_SpawnTimer, 0x48
    .equ RankShoot_Phase, recState
    .equ RankTimedShooterController_RecoveryCountdown, 0x4A
    .equ RankTimedShooterController_SpawnOffset, 0x4C

/* Installs full X=-3 motion, direct packed pose and collision; then flips by parity.
 * @input A5.l horizontal hazard; selector aliases $03AC/$0578, zero installs
 * @trash D0
 * @preserve A5
 * @effect record pose, collision/bounds, damage and motion; sound C7 at install
 * @note tile base/position fractions survive; engine owns extended-bounds retirement
 * @note SP balanced; CCR path-dependent, no queue/VDP write
 */
CommandSceneHorizontalHazard_Update:
    tst.w  CmdHazard_Phase(a5)
    bne.opt  CommandSceneHorizontalHazard_UpdateHorizontalFacing
    addq.w  #0x4, CmdHazard_Phase(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionX|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.l  #CommandSceneHorizontalHazard_Frame, recMappingFrame(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-32, 32, -32, 32), recPrimaryBoundsLocalTop(a5)
    move.w  #0xc, recDamage(a5)
    move.l  #-0x30000, recMotionX(a5)
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
CommandSceneHorizontalHazard_UpdateHorizontalFacing:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  CommandSceneHorizontalHazard_ClearHorizontalFacing
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
CommandSceneHorizontalHazard_ClearHorizontalFacing:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

/* Seven camera-relative bands: X=$A54-cameraX, Y=$108 stepping -$40.
 * The destination WORD at +4A is consumed only by the defeated band's DMA path.
 * @trash A0 A1 D0 D1 D2 D7
 * @preserve A5
 * @effect up to seven D400 selectors/positions/destinations; no phase/vitality reset
 * @note pool exhaustion stops the batch; SP balanced, CCR not a result
 */
CommandScene_SpawnSevenScrollBands:
    move.w  #0xa54, d1
    sub.w  MapCamera_PlaneA_X.w, d1
    move.w  #0x108, d2
    movea.l  #ScrollBandBurstController_DmaDestinations, a1
    moveq  #6, d7
ScrollBandBurstController_InitializeNextBand:
    jsr  FindFreeRecord_D400.l
    bne.opt  ScrollBandBurstController_ReturnAfterBandSpawn
    move.w  #ObjectSelector_ScrollBandBurstController, recType(a0)
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
    move.w  (a1)+, ScrollBurst_MapBlockDst(a0)
    subi.w  #0x40, d2
    dbra  d7, ScrollBandBurstController_InitializeNextBand
ScrollBandBurstController_ReturnAfterBandSpawn:
    rts

/* Seven VDP block destinations, one per scroll band; the second is +$200. */
ScrollBandBurstController_DmaDestinations:
    .2byte  0xC670,0xC270,0xCE70,0xCA70,0xC670,0xC270,0xCE70

/* Defeat takes priority over initialization and always queues the two map blocks.
 * @input A5.l band with phase $00/$04, +4A DMA destination; rank offset 0..$E even
 * @trash A0 A1 D0 D1 D2 D7
 * @preserve A5
 * @effect record, D400 lifetime burst, shake, sound and packed BCD 7000/player HUD
 * @effect defeat appends eight DMA row records from metatile RAM; no VDP/shadow write
 * @note births seed phase 4 to skip shared install; Y motion/private bytes persist
 * @note SP balanced; CCR path-dependent; timer-negative spawn requires Y >= $11C
 */
ScrollBandBurstController_Update:
    tst.w  recVitality(a5)
    bpl.opt  ScrollBandBurstController_CheckVerticalVisibility
    move.l  #0x7000, d0 /* 7,000 pts (BCD) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  recRenderState(a5)
    clr.w  ScrollBurst_Phase(a5)
    bra.w  ScrollBandBurstController_WriteTwoScrollRows
ScrollBandBurstController_CheckVerticalVisibility:
    tst.w  recScreenY(a5)
    bpl.opt  ScrollBandBurstController_EnableCollisionWithinVerticalWindow
ScrollBandBurstController_DisableCollisionBeforeY90:
    clr.b  recCollisionMembership(a5)
    bra.opt  ScrollBandBurstController_DispatchLifecyclePhase
ScrollBandBurstController_EnableCollisionWithinVerticalWindow:
    cmpi.w  #0x90, recScreenY(a5)
    bmi.opt  ScrollBandBurstController_DisableCollisionBeforeY90
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    cmpi.w  #0x170, recScreenY(a5)
    bmi.opt  ScrollBandBurstController_DispatchLifecyclePhase
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
ScrollBandBurstController_DispatchLifecyclePhase:
    movea.w  ScrollBurst_Phase(a5), a0
    movea.l  ScrollBandBurstController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

ScrollBandBurstController_LifecyclePhaseTable:
    .4byte  ScrollBandBurstController_InitializeBurstController /* phase $00 */
    .4byte  ScrollBandBurstController_SpawnDescendingBurst /* phase $04 */

ScrollBandBurstController_InitializeBurstController:
    addq.w  #0x4, ScrollBurst_Phase(a5)
    move.w  #RecControl_CameraLinked, recRenderState(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #0x78, recVitality(a5)
    move.w  RunningRank.w, d0
    move.w  ScrollBandBurstController_TimerByRank(pc, d0.w), ScrollBandBurstController_SpawnTimer(a5)
    rts

/*
 * Indexed by the running rank RunningRank at word stride, so eight entries
 * - the rank reaches $E.  A shorter timer at higher rank.
 */
ScrollBandBurstController_TimerByRank:
    .2byte  0x0080,0x0070,0x0060,0x0056,0x004C,0x0040,0x0040,0x0038

ScrollBandBurstController_SpawnDescendingBurst:
    tst.w  ScrollBandBurstController_SpawnTimer(a5)
    bmi.opt  ScrollBandBurstController_SpawnBurstWhenAtBottom
    subq.w  #0x1, ScrollBandBurstController_SpawnTimer(a5)
    rts
ScrollBandBurstController_SpawnBurstWhenAtBottom:
    cmpi.w  #0x11c, recScreenY(a5)
    bmi.w  ScrollBandBurstController_ReturnAfterBurstCheck
    move.w  #0x50, ScrollBandBurstController_SpawnTimer(a5)
    move.w  #0xa, ScreenShakeXCountdown.w
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  #0xffff0000, d1
    move.w  #0xb0, d2
    moveq  #9, d7
ScrollBandBurstController_SpawnBurstRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  ScrollBandBurstController_ReturnAfterBurstCheck
    move.w  #ObjectSelector_LifetimeEffect, recType(a0)
    move.w  #0x4, LifetimeEffect_LifecyclePhase(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a0)
    move.b  d2, recRenderPriorityBucket(a0)
    move.w  #0x4b9, recTileAttributes(a0)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a0)
    move.w  #0x2, recDamage(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-2, 2, -16, 16), recSecondaryBoundsLocalTop(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x8, recScreenX(a0)
    move.l  d1, recMotionX(a0)
    move.w  #0x20, LifetimeEffect_Lifetime(a0)
    subi.l  #0x30000, d1
    subq.w  #0x4, d2
    dbra  d7, ScrollBandBurstController_SpawnBurstRecord
ScrollBandBurstController_ReturnAfterBurstCheck:
    rts
ScrollBandBurstController_WriteTwoScrollRows:
    move.w  ScrollBurst_MapBlockDst(a5), d1
    move.l  #ScrollBurst_Block1, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addi.w  #0x200, d1
    move.l  #ScrollBurst_Block2, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    rts
/* Solid single 4x4 block; X boundary is checked before defeat/install.
 * @input A5.l $05A4/$05A8 block; DifficultySetting offset 0/2/4/6
 * @trash A0 A1 D0 D7
 * @preserve A5
 * @effect record collision/solid bounds; defeat awards packed BCD 20 and converts
 * @effect C800 random weapon or difficulty-variant drop; no queue/hardware write
 * @note negative vitality precedes phase-zero install; unassigned fields persist
 * @note SP balanced; CCR path-dependent; X < $80 retires without scoring
 */
HeavyBodyController_Update:
    cmpi.w  #0x80, recScreenX(a5)
    bmi.opt  CommandScene_MarkRetired
    tst.w  recVitality(a5)
    bmi.opt  HeavyBodyController_HandleDefeat
    tst.w  HeavyBodyController_LifecyclePhase(a5)
    bne.opt  HeavyBodyController_ReturnAfterInitialization
    addq.w  #0x4, HeavyBodyController_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x001|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 8, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-20, 20, -20, 20), recPrimaryBoundsLocalTop(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.w  #0xc7, recVitality(a5)
HeavyBodyController_ReturnAfterInitialization:
    rts
CommandScene_MarkRetired:
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
HeavyBodyController_HandleDefeat:
    moveq  #32, d0 /* 20 pts (BCD: 0x20) */
    jsr  AwardScore.l
    move.w  recType(a5), d0
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    clr.w  HeavyBodyController_LifecyclePhase(a5)
    clr.b  recCollisionMembership(a5)
    cmpi.w  #ObjectSelector_HeavyBodyDifficultyDrop, d0
    beq.opt  HeavyBodyController_SpawnDifficultyVariant
    jmp  SpawnRisingPickupByRandomBits.l
HeavyBodyController_SpawnDifficultyVariant:
    move.w  DifficultySetting.w, d0
    move.w  HeavyBodyController_DropVariantByDifficulty(pc, d0.w), d7
    jmp  SpawnRisingDropVariant.l

/* Difficulty byte offsets 0/2/4/6 select one WORD drop variant: 40/40/15/10. */
HeavyBodyController_DropVariantByDifficulty:
    .2byte  0x0028,0x0028,0x000F,0x000A

/* Five stacked block pieces descend six integer pixels/tick to spawn Y.
 * @input A5.l $05AC column; +4A landing latch gates defeat and contact shake
 * @trash A0 A1 D0 D4 D5 D7
 * @preserve A5
 * @effect record, shake/sound and packed BCD 573/player HUD; up to five D400 fragments
 * @note X < $88 retires first; births retain phases, X motion and Y-motion fractions
 * @note increments D4 between fragments but does not store it; SP balanced
 * @note CCR path-dependent; no queue/hardware writes
 */
DescendingHeavyBodyController_Update:
    cmpi.w  #0x88, recScreenX(a5)
    bmi.opt  CommandScene_MarkRetired
    tst.w  DescHeavy_Complete(a5)
    beq.opt  DescendingHeavyBodyController_ContinueDescent
    tst.w  recVitality(a5)
    bmi.w  DescendingHeavyBodyController_SpawnDefeatDebris
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  DescendingHeavyBodyController_ContinueDescent
    move.w  #0x2, ScreenShakeXCountdown.w
DescendingHeavyBodyController_ContinueDescent:
    tst.w  DescHeavy_Phase(a5)
    bne.opt  DescendingHeavyBodyController_DescendTowardTarget
    addq.w  #0x4, DescHeavy_Phase(a5)
    move.w  #RecControl_RenderPacked|RecControl_CameraLinked, recRenderState(a5)
    clr.w  recTileAttributes(a5)
    move.l  #PackedSpriteFrame_SharedPacked_164, recMappingFrame(a5)
    move.b  #0x20, recRenderPriorityBucket(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-112, 48, -20, 20), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-112, 48, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.w  #0x1f3, recVitality(a5)
    move.w  recScreenY(a5), DescendingHeavyBodyController_TargetScreenY(a5)
    clr.w  DescHeavy_Complete(a5)
    move.w  #0x80, recScreenY(a5)
DescendingHeavyBodyController_DescendTowardTarget:
    tst.w  DescHeavy_Complete(a5)
    bne.opt  CommandScene_Return
    addq.w  #0x6, recScreenY(a5)
    move.w  recScreenY(a5), d0
    cmp.w  DescendingHeavyBodyController_TargetScreenY(a5), d0
    bmi.opt  CommandScene_Return
    move.w  DescendingHeavyBodyController_TargetScreenY(a5), recScreenY(a5)
    addq.w  #0x1, DescHeavy_Complete(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xb8, d0
    jsr  SoundCommandQueue_Enqueue.l
CommandScene_Return:
    rts
DescendingHeavyBodyController_SpawnDefeatDebris:
    move.l  #0x573, d0 /* 573 pts (BCD) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_DefeatFragmentEmitter, recType(a5)
    move.w  #0x34, DefeatFragmentEmitter_SpawnTimer(a5)
    move.w  #RecControl_CameraLinked, recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  d4
    move.w  recScreenY(a5), d5
    addi.w  #0x20, d5
    move.w  d5, recScreenY(a5)
    moveq  #4, d7
DescendingHeavyBodyController_SpawnDebrisRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  DescendingHeavyBodyController_FinishDefeatBurst
    move.w  #ObjectSelector_HeavyBodyDebris, recType(a0)
    move.w  #RecControl_RenderMovingCamera, recRenderState(a0)
    move.w  #0x001|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a0)
    move.b  #0xbc, recRenderPriorityBucket(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  d5, recScreenY(a0)
    move.w  #0xffff, recMotionY(a0)
    addq.w  #0x2, d4
    subi.w  #0x20, d5
    dbra  d7, DescendingHeavyBodyController_SpawnDebrisRecord
DescendingHeavyBodyController_FinishDefeatBurst:
    move.w  #0xf, ScreenShakeXCountdown.w
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
/* Gravity $4400; downward motion at Y >= $120 converts to upward appearance.
 * @input A5.l $05B0 block fragment with engine-integrated Y motion
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect record motion, selector $0100/script cursor and phase zero on conversion
 * @note no allocation/queue/hardware; SP balanced, CCR path-dependent
 */
HeavyBodyDebris_Update:
    addi.l  #0x4400, recMotionY(a5)
    bmi.w  CommandScene_Return
    cmpi.w  #0x120, recScreenY(a5)
    bmi.w  CommandScene_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a5)
    clr.w  HeavyBodyDebris_LifecyclePhase(a5)
    move.l  #-0x23000, recMotionY(a5)
    rts
/* Column remnant emits one gravity appearance on even frames while timer lives.
 * @input A5.l $065C emitter, signed +48 countdown; retained PRNG seeds only
 * @trash A0 D0 D1
 * @preserve A5
 * @effect renews X shake; D400 appearance births; timer expiry/X < $88 retires
 * @note child phase/render state/Y fraction survive; no PRNG advance or queue
 * @note SP balanced, CCR path-dependent; no hardware write
 */
DefeatFragmentEmitter_Update:
    move.w  #0x8, ScreenShakeXCountdown.w
    cmpi.w  #0x88, recScreenX(a5)
    bmi.w  CommandScene_MarkRetired
    subq.w  #0x1, DefeatFragmentEmitter_SpawnTimer(a5)
    bmi.w  CommandScene_MarkRetired
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  DefeatFragmentEmitter_ReturnAfterSpawnAttempt
    jsr  FindFreeRecord_D400.l
    bne.opt  DefeatFragmentEmitter_ReturnAfterSpawnAttempt
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Short, AppearanceRecord_ScriptCursor(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    subq.w  #0x4, d0
    move.w  d0, recMotionY(a0)
    move.b  RandomState.w, d1
    andi.w  #0x1, d1
    tst.w  RandomState.w
    bpl.opt  DefeatFragmentEmitter_StoreHorizontalDrift
    neg.w  d1
DefeatFragmentEmitter_StoreHorizontalDrift:
    move.w  d1, recMotionX(a0)
    move.w  #0x8000, recMotionXFraction(a0)
    move.w  RandomState.w, d0
    andi.w  #0x1f, d0
    subi.w  #0x10, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
DefeatFragmentEmitter_ReturnAfterSpawnAttempt:
    rts
/* Fixed CA40..CB60 satellites surround A5; phase $28 follows C980 indefinitely.
 * @input A5.l controller, longword-table byte phase $00..$28 step 4
 * @trash A0 A1 A2 D0 D1 D2 D7
 * @preserve A5
 * @effect root, four satellites, D400 appearances/C980 bounce effects and PRNG
 * @effect shake, tile-attribute overlay, fixed C9E0 phase and transition-byte overwrite
 * @note fractional radius is 16.16; signed integer radius drives placement
 * @note appearance cadence has four attempts; successful allocations alone advance A1
 * @note SP balanced; CCR path-dependent; no hardware/DMA submission
 */
FourRecordOrbitController_Update:
    movea.w  FourOrbit_Phase(a5), a0
    movea.l  FourRecordOrbitController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/* Longword byte offsets $00..$28; $18/$20 reuse orbit phase $08.
 * Stage 5 ($10) selects permanent anchor-follow $28; normal entry selects $04.
 * Only normal exit $24 overwrites the transition byte and retires the formation. */
FourRecordOrbitController_LifecyclePhaseTable:
    .4byte  FourRecordOrbitController_InitializeRecords /* Phase_InitializeRecords ($00) */
    .4byte  FourRecordOrbitController_AscendAndSpawn /* Phase_AscendAndSpawn ($04) */
    .4byte  FourRecordOrbitController_AdvanceOrbit /* Phase_AdvanceOrbit ($08) */
    .4byte  FourRecordOrbitController_AnimateAndAscend /* Phase_AnimateAndAscend ($0C) */
    .4byte  FourRecordOrbitController_ScrollAndSpawn /* Phase_ScrollAndSpawn ($10) */
    .4byte  FourRecordOrbitController_HoldScroll /* Phase_HoldScroll ($14) */
    .4byte  FourRecordOrbitController_AdvanceOrbit /* Phase_AdvanceOrbit ($18, shared) */
    .4byte  FourRecordOrbitController_DescendAfterScroll /* Phase_DescendAfterScroll ($1C) */
    .4byte  FourRecordOrbitController_AdvanceOrbit /* Phase_AdvanceOrbit ($20, shared) */
    .4byte  FourRecordOrbitController_SignalCompletion /* Phase_SignalCompletion ($24) */
    .4byte  FourRecordOrbitController_ReenterFromAnchor /* Phase_ReenterFromAnchor ($28) */

FourRecordOrbitController_InitializeRecords:
    move.w  #FourOrbit_PhaseReenter, FourOrbit_Phase(a5)
    cmpi.w  #0x10, StageSelectionOffset.w
    beq.opt  FourRecordOrbitController_SelectEntryPhase
    move.w  #FourOrbit_PhaseAscend, FourOrbit_Phase(a5)
FourRecordOrbitController_SelectEntryPhase:
    /* Retain center position, phase timer and all unrelated private fields. */
    clr.w  recRenderState(a5)
    clr.l  FourRecordOrbitController_FormationRadius(a5)
    move.w  #FourOrbit_InitRadius, FourRecordOrbitController_TargetFormationRadius(a5)
    movea.w  #FourOrbit_FormRecs, a0
    movea.l  #GoldenSilver_SatelliteTileAttributes, a1
    moveq  #FourOrbit_RecCount-1, d7
FourRecordOrbitController_InitializeRecordLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  (a1)+, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    lea.l  FourOrbit_RecStride(a0), a0
    dbra  d7, FourRecordOrbitController_InitializeRecordLoop
    rts
FourRecordOrbitController_AscendAndSpawn:
    bsr.w  FourRecordOrbitController_TryFourAppearancesEveryEighthFrame
    bsr.w  FourRecordOrbitController_ChaseRadiusAndPlaceFour
    subq.w  #0x1, recScreenY(a5)
    cmpi.w  #FourOrbit_CenterY, recScreenY(a5)
    bpl.opt  FourRecordOrbitController_ContinuePhaseUpdate
    addq.w  #0x4, FourOrbit_Phase(a5)
    move.w  #FourOrbit_AscendTimer, FourRecordOrbitController_PhaseTimer(a5)
FourRecordOrbitController_ContinuePhaseUpdate:
    rts
FourRecordOrbitController_AdvanceOrbit:
    bsr.w  FourRecordOrbitController_TryFourAppearancesEveryEighthFrame
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    bsr.w  FourRecordOrbitController_ChaseRadiusAndPlaceFour
    subq.w  #0x1, FourRecordOrbitController_PhaseTimer(a5)
    bpl.opt  FourRecordOrbitController_ContinuePhaseUpdate
    addq.w  #0x4, FourOrbit_Phase(a5)
    move.w  #FourOrbit_OrbitRadius, FourRecordOrbitController_TargetFormationRadius(a5)
    rts
FourRecordOrbitController_AnimateAndAscend:
    bsr.w  FourRecordOrbitController_TryFourAppearancesEveryEighthFrame
    move.w  SceneFrameCounter.w, d0
    andi.w  #FourOrbit_AnimSfxMask, d0
    bne.opt  FourRecordOrbitController_ContinueAnimationSoundCadence
    move.b  #0xc3, d0
    jsr  SoundCommandQueue_Enqueue.l
FourRecordOrbitController_ContinueAnimationSoundCadence:
    bsr.w  FourRecordOrbitController_LoadFrameByCounter
    subq.w  #0x1, recScreenY(a5)
    cmpi.w  #FourOrbit_AnimY, recScreenY(a5)
    bpl.opt  FourRecordOrbitController_ContinuePhaseUpdate
    addq.w  #0x4, FourOrbit_Phase(a5)
    move.w  #FourOrbit_AnimTimer, FourRecordOrbitController_PhaseTimer(a5)
    rts
FourRecordOrbitController_ScrollAndSpawn:
    bsr.w  FourRecordOrbitController_LoadFrameByCounter
    bsr.w  FourRecordOrbitController_ArmOverlayAndSpawnBounce
    subq.w  #0x1, FourRecordOrbitController_PhaseTimer(a5)
    bpl.opt  FourRecordOrbitController_ContinuePhaseUpdate
    addq.w  #0x4, FourOrbit_Phase(a5)
    addq.w  #0x2, FourOrbit_ScrollPhase.w
    move.w  #FourOrbit_ScrollHold, FourRecordOrbitController_PhaseTimer(a5)
    rts
FourRecordOrbitController_HoldScroll:
    bsr.w  FourRecordOrbitController_LoadFrameByCounter
    bsr.w  FourRecordOrbitController_ArmOverlayAndSpawnBounce
    subq.w  #0x1, FourRecordOrbitController_PhaseTimer(a5)
    bpl.w  FourRecordOrbitController_ContinuePhaseUpdate
    addq.w  #0x4, FourOrbit_Phase(a5)
    move.w  #FourOrbit_PostScroll, FourRecordOrbitController_PhaseTimer(a5)
    rts
FourRecordOrbitController_DescendAfterScroll:
    bsr.w  FourRecordOrbitController_TryFourAppearancesEveryEighthFrame
    move.w  SceneFrameCounter.w, d0
    andi.w  #FourOrbit_DescSfxMask, d0
    bne.opt  FourRecordOrbitController_ContinueDescentSoundCadence
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
FourRecordOrbitController_ContinueDescentSoundCadence:
    bsr.w  FourRecordOrbitController_ChaseRadiusAndPlaceFour
    addq.w  #0x1, recScreenY(a5)
    cmpi.w  #FourOrbit_ExitY, recScreenY(a5)
    bmi.w  FourRecordOrbitController_ContinuePhaseUpdate
    addq.w  #0x4, FourOrbit_Phase(a5)
    move.w  #FourOrbit_DoneTimer, FourRecordOrbitController_PhaseTimer(a5)
    rts
FourRecordOrbitController_SignalCompletion:
    bsr.w  FourRecordOrbitController_TryFourAppearancesEveryEighthFrame
    move.w  SceneFrameCounter.w, d0
    andi.w  #FourOrbit_DescSfxMask, d0
    bne.opt  FourRecordOrbitController_ContinueCompletionSoundCadence
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
FourRecordOrbitController_ContinueCompletionSoundCadence:
    clr.w  FourRecordOrbitController_TargetFormationRadius(a5)
    bsr.w  FourRecordOrbitController_ChaseRadiusAndPlaceFour
    addq.w  #0x1, recScreenX(a5)
    cmpi.w  #FourOrbit_ExitX, recScreenX(a5)
    bmi.w  FourRecordOrbitController_ContinuePhaseUpdate
    /* Overwrite the entire byte; this does not preserve the other event bits. */
    move.b  #1<<SceneTransition_PrimaryEventCompleteBit, SceneTransitionFlags.w
    bset  #RecControl_RetireBit, recRenderState(a5)
    movea.w  #FourOrbit_FormRecs, a0
    moveq  #FourOrbit_RecCount-1, d7
FourRecordOrbitController_MarkFormationRecordsForRemovalLoop:
    bset  #RecControl_RetireBit, recRenderState(a0)
    lea.l  FourOrbit_RecStride(a0), a0
    dbra  d7, FourRecordOrbitController_MarkFormationRecordsForRemovalLoop
    rts
FourRecordOrbitController_ReenterFromAnchor:
    bsr.w  FourRecordOrbitController_TryFourAppearancesEveryEighthFrame
    movea.w  #FixedRecordC980, a0
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    subi.w  #0x10, recScreenY(a5)
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.w  #FourOrbit_ReentryRadius, FourRecordOrbitController_TargetFormationRadius(a5)
    bra.opt  FourRecordOrbitController_ChaseRadiusAndPlaceFour
FourRecordOrbitController_LoadFrameByCounter:
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    andi.w  #0x18, d0
    movea.w  d0, a0
    adda.l  #AppearanceScriptStep_BurstPal3Frames, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    ori.w  #VDP_TilePriority, recTileAttributes(a5)
FourRecordOrbitController_ChaseRadiusAndPlaceFour:
    move.w  FourRecordOrbitController_FormationRadius(a5), d0
    cmp.w  FourRecordOrbitController_TargetFormationRadius(a5), d0
    beq.opt  FourRecordOrbitController_PlaceFormationRecords
    bpl.opt  FourRecordOrbitController_DecreaseFormationRadius
    addi.l  #FourOrbit_RadiusStep, FourRecordOrbitController_FormationRadius(a5)
    bra.opt  FourRecordOrbitController_PlaceFormationRecords
FourRecordOrbitController_DecreaseFormationRadius:
    subi.l  #FourOrbit_RadiusStep, FourRecordOrbitController_FormationRadius(a5)
FourRecordOrbitController_PlaceFormationRecords:
    movea.w  #FourOrbit_FormRecs, a0
    moveq  #FourOrbit_RecCount-1, d7
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  SceneFrameCounter.w, d0
    asl.l  #0x1, d0
    andi.w  #TrigWave_OffsetMask, d0
FourRecordOrbitController_PlaceFormationRecordLoop:
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    muls.w  FourRecordOrbitController_FormationRadius(a5), d1
    muls.w  FourRecordOrbitController_FormationRadius(a5), d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    add.l  recScreenY(a5), d1
    add.l  recScreenX(a5), d2
    move.l  d1, recScreenY(a0)
    move.l  d2, recScreenX(a0)
    addi.w  #0x80, d0
    andi.w  #0x1fe, d0
    lea.l  FourOrbit_RecStride(a0), a0
    dbra  d7, FourRecordOrbitController_PlaceFormationRecordLoop
    rts
FourRecordOrbitController_ArmOverlayAndSpawnBounce:
    move.w  #0x2, ScreenShakeXCountdown.w
    move.w  #0x6, ScreenShakeYCountdown.w
    move.w  #VDP_TilePriority, FourOrbit_SceneAttrMask.w
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.w  FourRecordOrbitController_ContinuePhaseUpdate
    jsr  FindFreeRecord_C980.l
    bne.w  FourRecordOrbitController_ContinuePhaseUpdate
    move.w  #ObjectSelector_OrbitBounceEffect, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #OrbitBounce_SpawnOffY, recScreenY(a0)
    move.w  #OrbitBounce_InitVelY, recMotionY(a0)
    rts
/* Appearance advances before floor test, even if that call marks retirement.
 * @input A5.l $060C scripted effect; +5C WORD bounce count, not 16.16 acceleration
 * @trash A0 D0
 * @preserve A5
 * @effect record appearance, motion and wrapping bounce count; PRNG read only
 * @note first flight has no gravity when count zero; reused count is not cleared
 * @note X fraction reads cartridge WORD $008000, not immediate $8000 or work RAM
 * @note SP balanced; CCR path-dependent; no allocation/queue/hardware write
 */
OrbitBounceEffect_Update:
    tst.w  OrbitBounceEffect_BounceCount(a5)
    beq.opt  OrbitBounceEffect_IntegrateMotion
    addi.l  #OrbitBounceEffect_GravityStep, recMotionY(a5)
OrbitBounceEffect_IntegrateMotion:
    jsr  ScriptedAppearance_Update.l
    tst.w  recMotionY(a5)
    bmi.opt  OrbitBounceEffect_ReturnAfterMotionUpdate
    cmpi.w  #OrbitBounceEffect_FloorY, recScreenY(a5)
    bmi.opt  OrbitBounceEffect_ReturnAfterMotionUpdate
    addq.w  #0x1, OrbitBounceEffect_BounceCount(a5)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x7, d0
    subq.w  #0x4, d0
    move.w  d0, recMotionX(a5)
    .if GH_RELOCATED
    /* The original reads the cartridge word at $008000 as the X fraction; the
     * USA ROM holds 0 there. A relocated link puts other data at $008000, which
     * would add up to ~0.3 px per update of sideways drift, so use the 0. */
    clr.w  recMotionXFraction(a5)
    .else
    /* @numeric: cartridge WORD sampled as motion fraction; absolute LONG read retained. */
    move.w  0x8000.l, recMotionXFraction(a5)
    .endif
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x6, d0
    move.w  d0, recMotionY(a5)
OrbitBounceEffect_ReturnAfterMotionUpdate:
    rts
FourRecordOrbitController_TryFourAppearancesEveryEighthFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #FourOrbit_SpawnMask, d0
    bne.opt  FourRecordOrbitController_ReturnAfterAppearanceBirth
    movea.w  #FourOrbit_FormRecs, a1
    bsr.opt  FourRecordOrbitController_TryAppearanceAtNextSatellite
    bsr.opt  FourRecordOrbitController_TryAppearanceAtNextSatellite
    bsr.w  FourRecordOrbitController_TryAppearanceAtNextSatellite
/* The third BSR returns here, so a fourth attempt falls through with current A1. */
FourRecordOrbitController_TryAppearanceAtNextSatellite:
    jsr  Random_Next.l
    jsr  FindFreeRecord_D400.l
    bne.opt  FourRecordOrbitController_ReturnAfterAppearanceBirth
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_FontSparkleLoop, AppearanceRecord_ScriptCursor(a0)
    move.w  RandomState.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d0
    add.w  recScreenX(a1), d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d0
    add.w  recScreenY(a1), d0
    move.w  d0, recScreenY(a0)
    lea.l  FourOrbit_RecStride(a1), a1
FourRecordOrbitController_ReturnAfterAppearanceBirth:
    rts
/* Recovery pauses aim/fire; failed CE00 births leave timer negative for retry.
 * @input A5.l $0650/$0654 shooter; rank byte offset 0..$E even
 * @trash A0 A1 D0 D1 D4 D5 D6 D7
 * @preserve A5
 * @effect record, CE00 bouncing orb shots, PRNG and packed BCD 53/player HUD; shake
 * @note X < $80 retires before defeat; X >= $1D0 freezes recovery/fire timers
 * @note defeat converts to random burst without clearing collision or render flags
 * @note SP balanced, CCR path-dependent; no hardware/DMA write
 */
RankTimedShooterController_Update:
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  RankTimedShooterController_InitializeFiringCycle
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
RankTimedShooterController_InitializeFiringCycle:
    tst.w  recVitality(a5)
    bmi.w  RankTimedShooterController_HandleDefeat
    tst.w  RankShoot_Phase(a5)
    bne.opt  RankTimedShooterController_ActiveFiringCycle
    addq.w  #0x4, RankShoot_Phase(a5)
    move.w  #0x1, RankTimedShooterController_RecoveryCountdown(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_CameraLinked, recRenderState(a5)
    move.l  #RankTimedShooter_IdleAnimation, recMappingFrame(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.w  #0xfffe, RankTimedShooterController_SpawnOffset(a5)
    cmpi.w  #ObjectSelector_RankTimedShooterController, recType(a5)
    beq.opt  RankTimedShooterController_ContinueInitialization
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x4, RankTimedShooterController_SpawnOffset(a5)
RankTimedShooterController_ContinueInitialization:
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #0x78, recVitality(a5)
    bsr.opt  RankTimedShooterController_RollTimerByRank
RankTimedShooterController_ActiveFiringCycle:
    cmpi.w  #0x1d0, recScreenX(a5)
    bpl.w  RankTimedShooterController_ReturnAfterFiringCycle
    subq.w  #0x1, RankTimedShooterController_RecoveryCountdown(a5)
    bmi.opt  RankTimedShooterController_AimAndFire
    beq.opt  RankTimedShooterController_RestoreIdleMapping
    rts
RankTimedShooterController_RestoreIdleMapping:
    move.l  #RankTimedShooter_IdleAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
RankTimedShooterController_AimAndFire:
    jsr  PickTargetPlayerByFrameBit.l
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    moveq  #-16, d6
    moveq  #64, d7
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bmi.opt  RankTimedShooterController_PrepareProjectileLaunch
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    moveq  #16, d6
    moveq  #0, d7
RankTimedShooterController_PrepareProjectileLaunch:
    subq.w  #0x1, RankShoot_SpawnTimer(a5)
    bpl.opt  RankTimedShooterController_ReturnAfterFiringCycle
    move.w  #ObjectSelector_BouncingOrbAttack, d4
    move.w  RankTimedShooterController_SpawnOffset(a5), d5
    jsr  SpawnRecordFromCE00AtOffset.l
    bne.opt  RankTimedShooterController_ReturnAfterFiringCycle
    move.l  #RankTimedShooter_FiringAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x10, RankTimedShooterController_RecoveryCountdown(a5)
RankTimedShooterController_RollTimerByRank:
    jsr  Random_Next.l
    move.w  RandomState.w, d1
    andi.w  #0x3f, d1
    move.w  RunningRank.w, d0
    add.w  RankTimedShooterController_FireDelayBaseByRank(pc, d0.w), d1
    move.w  d1, RankShoot_SpawnTimer(a5)
    rts

/* Rank offsets 0/2/../$E select the WORD base, plus PRNG & $3F. */
RankTimedShooterController_FireDelayBaseByRank:
    .2byte  0x0060,0x0058,0x0050,0x0044,0x0038,0x0034,0x0030,0x0020

RankTimedShooterController_HandleDefeat:
    moveq  #83, d0 /* 53 pts (BCD: 0x53) */
    jsr  AwardScore.l
    move.w  #ObjectSelector_ScriptedRandomBurstEmitter, recType(a5)
    clr.w  RankShoot_Phase(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
RankTimedShooterController_ReturnAfterFiringCycle:
    rts

/* Allocate before reading the next selector, even for the terminal WORD.
 * @input A1.l six-byte selector/X/Y cursor; any negative selector terminates
 * @input D7.w maximum successful births minus one (DBRA convention)
 * @output A1.l next row, or two bytes beyond a read negative selector
 * @trash A0 A1 D0 D7
 * @preserve A5
 * @effect partial births in CB00..CDA0; writes selector and integer X/Y only
 * @note exhaustion leaves cursor/count unchanged for that attempt; no rollback
 * @note terminal read leaves a free slot untouched; SP balanced, CCR not a result
 */
CommandSpawnList_Apply:
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  CommandSpawnList_Apply_ReturnAfterList
    move.w  (a1)+, d0
    bmi.opt  CommandSpawnList_Apply_ReturnAfterList
    move.w  d0, recType(a0)
    move.w  (a1)+, recScreenX(a0)
    move.w  (a1)+, recScreenY(a0)
    dbra  d7, CommandSpawnList_Apply
CommandSpawnList_Apply_ReturnAfterList:
    rts

/* Native six-byte selector/X/Y rows; each list ends with one negative WORD.
 * The allocator cap may stop before the terminal; unassigned record fields persist. */
CommandSpawnList_Opening:
    .2byte  ObjectSelector_HeavyBodyRandomDrop,0x0100,0x0120
    .2byte  ObjectSelector_HeavyBodyRandomDrop,0x0120,0x0120
    .2byte  ObjectSelector_DescendingHeavyBody,0x0180,0x0100
    .2byte  -1 /* terminal selector only */
CommandSpawnList_MidEncounter:
    .2byte  ObjectSelector_DescendingHeavyBody,0x01B0,0x0100
    .2byte  ObjectSelector_RankTimedShooterController,0x0280,0x0128
    .2byte  ObjectSelector_RankTimedShooterAlternate,0x0400,0x00F0
    .2byte  ObjectSelector_RankTimedShooterController,0x0400,0x0128
    .2byte  ObjectSelector_RankTimedShooterController,0x04C0,0x00D8
    .2byte  ObjectSelector_RankTimedShooterController,0x0510,0x0128
    .2byte  ObjectSelector_HeavyBodyDifficultyDrop,0x0580,0x0120
    .2byte  -1 /* terminal selector only */
CommandSpawnList_LateEncounter:
    .2byte  ObjectSelector_RankTimedShooterController,0x0290,0x00B0
    .2byte  ObjectSelector_RankTimedShooterController,0x0290,0x00D0
    .2byte  ObjectSelector_RankTimedShooterController,0x0290,0x00F0
    .2byte  ObjectSelector_RankTimedShooterController,0x0290,0x0110
    .2byte  ObjectSelector_HeavyBodyRandomDrop,0x02D0,0x00E8
    .2byte  ObjectSelector_HeavyBodyDifficultyDrop,0x0350,0x00E8
    .2byte  -1 /* terminal selector only */
