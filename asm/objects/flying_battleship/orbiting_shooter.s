/* MODULE OWNERSHIP */
/* @module flying_battleship_orbiting_shooter $0406B4 $040AD8 */
/* @region m68k_code flying_battleship_orbiting_shooter_dispatch $0406B4 $0406DA */
/* @region pointer_table flying_battleship_orbiting_shooter_lifecycle_phase_table $0406DA $0406EE */
/* @region m68k_code flying_battleship_orbiting_shooter_initialize $0406EE $0407BE */
/* @region structured_data flying_battleship_orbiting_shooter_angle_seed $0407BE $0407C2 */
/* @region m68k_code flying_battleship_orbiting_shooter_lifecycle_phases $0407C2 $0408FE */
/* @region structured_data flying_battleship_orbiting_shooter_timer_table $0408FE $04090E */
/* @region m68k_code flying_battleship_orbiting_shooter_child_motion_and_attack_support $04090E $040A6A */
/* @region structured_data flying_battleship_child_screen_y_table $040A6A $040A6E */
/* @region m68k_code flying_battleship_screen_y_helpers $040A6E $040AA6 */
/* @region structured_data flying_battleship_self_screen_y_table $040AA6 $040AAA */
/* @region m68k_code flying_battleship_camera_relative_motion $040AAA $040AD8 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRisingDropDefaultVariant $05861A */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship orbiting shooter controller (selector $02B8, slot $AE).
 *
 * The stage placement list installs two copies immediately before the finale.
 * Four ordered D400 handles form one radial chain, not four separate angles;
 * the fourth handle (+$4E) is also the firing/collision record. A fifth D400
 * record displays its packed body. Ordinary active-list rendering uses the
 * stage's $D800 single sprites and common $6000 packed tiles, without DMA here.
 * Five phases alternate orbit, aim, preparation and a four-attempt volley.
 * Child links are unchecked: partial initialization retains the original
 * unsafe cleanup behavior. Visual identity stays structural.
 */

    .section .rom.flying_battleship_orbiting_shooter,"ax",@progbits

    .global FlyingBattleshipOrbitingShooter_Update
    .global FlyingBattleshipOrbitingShooter_SetSelfTileAttributesByFrameBit
    .global FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords
    .global FlyingBattleshipOrbitingShooter_SetVariantTileAttributesByFrameBit
    .global FlyingBattleshipOrbitingShooter_ApplyVerticalOffset
    .global FlyingBattleshipOrbitingShooter_AddSceneCameraOffset

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern CosineTable
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern PickTargetPlayerByFrameBit
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern SineTable
    .extern SoundCommandQueue_Enqueue
    .extern SpawnRisingDropDefaultVariant

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/game_vdp.inc"

/* Four SHORT handles at $48/$4A/$4C/$4E. The last is a role alias, not a
 * separate link; the timer/angle fields do not overwrite this handle array. */
    .equ FbOrbShoot_Phase, 0x04
    .equ FlyingBattleshipOrbitingShooter_SceneYOffset, 0x06
    .equ FbOrbShoot_ChildHandles, 0x48
    .equ FlyingBattleshipOrbitingShooter_FiringRecord, 0x4E
    .equ FbOrbShoot_FireTimer, 0x50
    .equ FbOrbShoot_FirePrepTimer, 0x52
    .equ FlyingBattleshipOrbitingShooter_OrbitAngle, 0x56
    .equ FlyingBattleshipOrbitingShooter_TargetAngle, 0x58
    .equ FbOrbShoot_DisplayRec, 0x5A
    .equ FbOrbShoot_OscDir, 0x5C
    .equ FbOrbShoot_OscStep, 0x5E

    .equ FbOrbShoot_Phase_Init, 0x00
    .equ FlyingBattleshipOrbitingShooter_PhaseOrbit, 0x04
    .equ FlyingBattleshipOrbitingShooter_PhaseAim, 0x08
    .equ FlyingBattleshipOrbitingShooter_PhasePrepare, 0x0C
    .equ FlyingBattleshipOrbitingShooter_PhaseFire, 0x10

/*
 * Two FlyingBattleshipOrbitingShooterPlacement rows supply option 0, phase 0.
 * @input A5.l controller; phase 0..$10 in steps of 4; later phases require
 *           four valid short child links and a valid display link
 * @trash D0 D1 D2 D3 D4 D7 A0 A1 A2 A3
 * @effect initializes parent/five D400 children; rank timers, linked vitality
 *         test, aim and CE00 shots; retreat marks parent/children for retirement;
 *         defeat awards packed-BCD 460, attempts C800 drop, queues $BE and
 *         converts four children to paired-radial emitters before retiring display
 * @note No public CCR. X<$70 uses subtraction N, not a general signed compare.
 *       No handle validity or rollback on failed initialization. Uses ordinary
 *       D400 search (no clearing/reclaim), which preserves cursor A1/priority D1.
 */
FlyingBattleshipOrbitingShooter_Update:
    cmpi.w  #0x70, recScreenX(a5)
    bmi.w  FlyingBattleshipOrbitingShooter_DisableChildRecords
    move.w  FlyingBattleshipOrbitingShooter_FiringRecord(a5), d0
    beq.opt  FlyingBattleshipOrbitingShooter_DispatchLifecyclePhase
    movea.w  d0, a0
    move.w  recVitality(a0), d0
    bmi.w  FlyingBattleshipOrbitingShooter_RetireAndConvertChildren
FlyingBattleshipOrbitingShooter_DispatchLifecyclePhase:
    movea.w  FbOrbShoot_Phase(a5), a0
    movea.l  FlyingBattleshipOrbitingShooter_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipOrbitingShooter_LifecyclePhaseTable:
    .4byte  FlyingBattleshipOrbitingShooter_InitializeChildren /* phase $00 */
    .4byte  FlyingBattleshipOrbitingShooter_OrbitAndReload /* phase $04 */
    .4byte  FlyingBattleshipOrbitingShooter_AimAndOscillate /* phase $08 */
    .4byte  FlyingBattleshipOrbitingShooter_FirePreparation /* phase $0C */
    .4byte  FlyingBattleshipOrbitingShooter_FireRegVulcan /* phase $10 */

FlyingBattleshipOrbitingShooter_InitializeChildren:
    movea.l  #FlyingBattleshipOrbitingShooter_SceneYOffsetByOption, a0
    move.w  FlyingBattleshipOrbitingShooter_SceneYOffset(a5), d0
    move.w  (a0, d0.w), FlyingBattleshipOrbitingShooter_SceneYOffset(a5)
    addq.w  #0x4, FbOrbShoot_Phase(a5)
    move.b  #0xB0, d1
    move.b  d1, recRenderPriorityBucket(a5)
    movea.w  a5, a1
    adda.w  #FbOrbShoot_ChildHandles, a1
    move.w  #0x3, d7
    movea.w  a5, a0
    bsr.w  FlyingBattleshipOrbitingShooter_ConfigureChildRecord
FlyingBattleshipOrbitingShooter_SpawnChildRecordsLoop:
    jsr  FindFreeRecord_D400.l
    bne.w  FlyingBattleshipOrbitingShooter_DisableSelfAndChildren
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    subq.w  #0x4, d1
    move.b  d1, recRenderPriorityBucket(a0)
    bsr.opt  FlyingBattleshipOrbitingShooter_ConfigureChildRecord
    move.w  a0, (a1)+
    dbra  d7, FlyingBattleshipOrbitingShooter_SpawnChildRecordsLoop
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a5)
    move.w  #0x1C, FbOrbShoot_FireTimer(a5)
    move.w  #0x100, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    move.w  #0x6, FbOrbShoot_OscStep(a5)
    move.w  #0x6C0|VDP_TilePalette1, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a0)
    move.w  #0xD4, recVitality(a0)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a0)
    jsr  FindFreeRecord_D400.l
    bne.w  FlyingBattleshipOrbitingShooter_DisableSelfAndChildren
    move.w  a0, FbOrbShoot_DisplayRec(a5)
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a0)
    move.l  #PackedSpriteAnimation_PackedBankA_59, recMappingFrame(a0)
    move.b  #0xA4, recRenderPriorityBucket(a0)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a0)
    rts
FlyingBattleshipOrbitingShooter_ConfigureChildRecord:
    move.w  #0x6E4|VDP_TilePalette1, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x32, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x32, recSingleSpriteOffsets(a0)
    rts

FlyingBattleshipOrbitingShooter_SceneYOffsetByOption:
    .2byte  0x0140,0x0140 /* option offsets 0/2 become a ship-relative Y bias */

FlyingBattleshipOrbitingShooter_OrbitAndReload:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyChildMotion
    subq.w  #0x1, FbOrbShoot_FireTimer(a5)
    bpl.opt  FlyingBattleshipOrbitingShooter_OrbitAndReload_UpdateChildren
    addq.w  #0x4, FbOrbShoot_Phase(a5)
    bsr.w  FlyingBattleshipOrbitingShooter_ReloadTimer
FlyingBattleshipOrbitingShooter_OrbitAndReload_UpdateChildren:
    bra.w  FlyingBattleshipOrbitingShooter_UpdateChildPositions
FlyingBattleshipOrbitingShooter_AimAndOscillate:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyChildMotion
    subq.w  #0x1, FbOrbShoot_FireTimer(a5)
    bpl.opt  FlyingBattleshipOrbitingShooter_AimAndOscillate_UpdateChildren
    addq.w  #0x4, FbOrbShoot_Phase(a5)
    move.w  #0x20, FbOrbShoot_FirePrepTimer(a5)
    bsr.w  FlyingBattleshipOrbitingShooter_UpdateTargetAngle
    bra.w  FlyingBattleshipOrbitingShooter_ReloadTimer
FlyingBattleshipOrbitingShooter_AimAndOscillate_UpdateChildren:
    bsr.w  FlyingBattleshipOrbitingShooter_SetFiringRecordTileAttributesByFrameBit
    bsr.w  FlyingBattleshipOrbitingShooter_UpdateOscillation
    bra.opt  FlyingBattleshipOrbitingShooter_UpdateChildPositions
FlyingBattleshipOrbitingShooter_FirePreparation:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyChildMotion
    subq.w  #0x1, FbOrbShoot_FirePrepTimer(a5)
    bpl.opt  FlyingBattleshipOrbitingShooter_FirePreparation_UpdateChildren
    addq.w  #0x4, FbOrbShoot_Phase(a5)
    move.w  #0x20, FbOrbShoot_FirePrepTimer(a5)
FlyingBattleshipOrbitingShooter_FirePreparation_UpdateChildren:
    bsr.w  FlyingBattleshipOrbitingShooter_UpdateOscillation
    bra.opt  FlyingBattleshipOrbitingShooter_UpdateChildPositions
FlyingBattleshipOrbitingShooter_FireRegVulcan:
    bsr.w  FlyingBattleshipOrbitingShooter_ApplyChildMotion
    bsr.w  FlyingBattleshipOrbitingShooter_UpdateOscillation
    subq.w  #0x1, FbOrbShoot_FirePrepTimer(a5)
    bpl.opt  FlyingBattleshipOrbitingShooter_FireRegVulcan_CheckSpawnCadence
    move.w  #FlyingBattleshipOrbitingShooter_PhaseAim, FbOrbShoot_Phase(a5)
FlyingBattleshipOrbitingShooter_FireRegVulcan_UpdateChildren:
    bra.opt  FlyingBattleshipOrbitingShooter_UpdateChildPositions
FlyingBattleshipOrbitingShooter_FireRegVulcan_CheckSpawnCadence:
    move.w  FbOrbShoot_FirePrepTimer(a5), d0
    andi.w  #0x7, d0
    bne.opt  FlyingBattleshipOrbitingShooter_FireRegVulcan_UpdateChildren
    bsr.w  FlyingBattleshipOrbitingShooter_SpawnProjectile
    bra.opt  FlyingBattleshipOrbitingShooter_UpdateChildPositions
/* Retreat also retires the display. Initialization failure enters the tail
 * below and walks all four retained handles, including unstamped ones. */
FlyingBattleshipOrbitingShooter_DisableChildRecords:
    movea.w  FbOrbShoot_DisplayRec(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
FlyingBattleshipOrbitingShooter_DisableSelfAndChildren:
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.w  a5, a0
    adda.w  #FbOrbShoot_ChildHandles, a0
    move.w  #0x3, d7
FlyingBattleshipOrbitingShooter_DisableChildRecordsLoop:
    movea.w  (a0)+, a1
    move.w  recRenderState(a1), d0
    beq.opt  FlyingBattleshipOrbitingShooter_DisableChildRecordsAdvance
    move.w  #RecControl_Retire, recRenderState(a1)
FlyingBattleshipOrbitingShooter_DisableChildRecordsAdvance:
    dbra  d7, FlyingBattleshipOrbitingShooter_DisableChildRecordsLoop
    rts
/* One common angle, radii (X,Y)=(32,112),(64,224),(96,336),(128,448).
 * SWAP takes the signed product's high word (Q14 scale yields quarter radii);
 * writes integer XY only. Display follows child 4 at Y-12. */
FlyingBattleshipOrbitingShooter_UpdateChildPositions:
    move.w  FlyingBattleshipOrbitingShooter_OrbitAngle(a5), d0
    move.w  #0x70, d3
    move.w  #0x20, d4
    movea.w  a5, a2
    adda.w  #FbOrbShoot_ChildHandles, a2
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  #0x3, d7
FlyingBattleshipOrbitingShooter_UpdateChildPositionsLoop:
    movea.w  (a2)+, a3
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  d3, d1
    muls.w  d4, d2
    swap  d1
    swap  d2
    add.w  recScreenY(a5), d1
    add.w  recScreenX(a5), d2
    move.w  d1, recScreenY(a3)
    move.w  d2, recScreenX(a3)
    addi.w  #0x70, d3
    addi.w  #0x20, d4
    dbra  d7, FlyingBattleshipOrbitingShooter_UpdateChildPositionsLoop
    movea.w  FlyingBattleshipOrbitingShooter_FiringRecord(a5), a0
    movea.w  FbOrbShoot_DisplayRec(a5), a1
    move.w  recScreenX(a0), recScreenX(a1)
    move.w  recScreenY(a0), d0
    subi.w  #0xC, d0
    move.w  d0, recScreenY(a1)
    rts
FlyingBattleshipOrbitingShooter_ReloadTimer:
    movea.l  #FlyingBattleshipOrbitingShooter_TimerTable, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), FbOrbShoot_FireTimer(a5)
    rts

FlyingBattleshipOrbitingShooter_TimerTable:
    .2byte  0x0060,0x0058,0x0050,0x0048,0x0040,0x0020,0x001C,0x0018

FlyingBattleshipOrbitingShooter_UpdateTargetAngle:
    jsr  PickTargetPlayerByFrameBit.l
    movea.w  FlyingBattleshipOrbitingShooter_FiringRecord(a5), a1
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a1), d0
    sub.w  recScreenY(a1), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #0x1FE, d2
    move.w  d2, FlyingBattleshipOrbitingShooter_TargetAngle(a5)
    rts
FlyingBattleshipOrbitingShooter_SpawnProjectile:
    movea.w  FlyingBattleshipOrbitingShooter_FiringRecord(a5), a1
    move.w  FlyingBattleshipOrbitingShooter_TargetAngle(a5), d2
    jsr  FindFreeRecord_CE00.l
    bne.opt  FlyingBattleshipOrbitingShooter_SpawnProjectileReturn
    move.w  #ObjectSelector_RegVulcanProjectile, recType(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    addq.w  #0x4, recScreenY(a0)
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.w  (a2, d2.w), d1
    move.w  (a3, d2.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
    move.b  #0xB6, d0
    jmp  SoundCommandQueue_Enqueue.l
FlyingBattleshipOrbitingShooter_SpawnProjectileReturn:
    rts
FlyingBattleshipOrbitingShooter_UpdateOscillation:
    move.w  FbOrbShoot_OscDir(a5), d0
    bne.opt  FlyingBattleshipOrbitingShooter_IncreaseOscillationPhase
    cmpi.w  #0x160, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    bpl.opt  FlyingBattleshipOrbitingShooter_DecreaseOscillationAngle
    move.w  #0x2, FbOrbShoot_OscDir(a5)
FlyingBattleshipOrbitingShooter_ChooseOscillationStep:
    move.w  RandomState.w, d0
    andi.w  #0x2, d0
    addq.w  #0x2, d0
    move.w  d0, FbOrbShoot_OscStep(a5)
    rts
FlyingBattleshipOrbitingShooter_DecreaseOscillationAngle:
    move.w  FbOrbShoot_OscStep(a5), d0
    sub.w  d0, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    andi.w  #TrigWave_OffsetMask, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    rts
FlyingBattleshipOrbitingShooter_IncreaseOscillationPhase:
    cmpi.w  #0x1A0, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    bmi.opt  FlyingBattleshipOrbitingShooter_IncreaseOscillationAngle
    move.w  #0x0, FbOrbShoot_OscDir(a5)
    bra.opt  FlyingBattleshipOrbitingShooter_ChooseOscillationStep
FlyingBattleshipOrbitingShooter_IncreaseOscillationAngle:
    move.w  FbOrbShoot_OscStep(a5), d0
    add.w  d0, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    andi.w  #TrigWave_OffsetMask, FlyingBattleshipOrbitingShooter_OrbitAngle(a5)
    rts
FlyingBattleshipOrbitingShooter_RetireAndConvertChildren:
    move.b  #0xBE, d0
    jsr  SoundCommandQueue_Enqueue.l
    jsr  SpawnRisingDropDefaultVariant.l
    move.l  #0x460, d0 /* 460 pts (BCD) */
    jsr  AwardScore.l
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.w  a5, a0
    adda.w  #FbOrbShoot_ChildHandles, a0
    move.w  #0x50, d1
    move.w  #0x3, d7
FlyingBattleshipOrbitingShooter_ConvertChildrenLoop:
    movea.w  (a0)+, a1
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a1)
    move.b  #CollisionMembership_None, recCollisionMembership(a1)
    move.w  d1, PairedRadialEmitter_AnglePhase(a1)
    move.w  #0x4, PairedRadialEmitter_LastChildIndex(a1)
    move.w  #0x20, PairedRadialEmitter_AngleStep(a1)
    addi.w  #0x10, d1
    andi.w  #0x7C, d1
    dbra  d7, FlyingBattleshipOrbitingShooter_ConvertChildrenLoop
    movea.w  FbOrbShoot_DisplayRec(a5), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    rts
FlyingBattleshipOrbitingShooter_SetFiringRecordTileAttributesByFrameBit:
    movea.w  FlyingBattleshipOrbitingShooter_FiringRecord(a5), a0
FlyingBattleshipOrbitingShooter_SetRecordTileAttributesByFrameBit:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x2, d0
    movea.l  #FlyingBattleshipOrbitingShooter_ChildTileAttributesByFrame, a1
    move.w  (a1, d0.w), recTileAttributes(a0)
    rts

FlyingBattleshipOrbitingShooter_ChildTileAttributesByFrame:
    .2byte  0x26C0,0x26D0 /* selected by frame bit 1 */

/*
 * Ranked shooter $02B0 uses this sprite attribute cycle, not a Y helper.
 * @input A5.l single-sprite record in work RAM
 * @trash D0 A0 A1
 * @effect writes tile attributes $26C0/$26D0 by SceneFrameCounter bit 1
 * @note No public CCR result; other GP registers preserved.
 */
FlyingBattleshipOrbitingShooter_SetSelfTileAttributesByFrameBit:
    movea.w  a5, a0
    bra.opt  FlyingBattleshipOrbitingShooter_SetRecordTileAttributesByFrameBit
/*
 * Swapping Reg's fixed body calls this; C9E0 is the source record as well.
 * @trash D0 A0 A1
 * @effect writes $26C0/$26D0 to tile attributes at C9EE/CA4E/CC8E/CECE
 * @note Frame bit 1 selects the word; no public CCR result. A5 is preserved.
 */
FlyingBattleshipOrbitingShooter_CopyTileAttributesToRegBodyRecords:
    movea.w  #FixedRecordC9E0, a0
    bsr.opt  FlyingBattleshipOrbitingShooter_SetRecordTileAttributesByFrameBit
    move.w  recTileAttributes(a0), d0
    move.w  d0, (FixedRecordC9E0+0x6E).w
    move.w  d0, (FixedRecordC9E0+0x2AE).w
    move.w  d0, (ObjectPoolCE00Start+0xCE).w
    rts
/*
 * Registry $02C8's alternate cycle, independent of its Y update cadence.
 * @input A5.l single-sprite record in work RAM
 * @trash D0 A0 A1
 * @effect writes tile attributes $26C0/$26C9 by SceneFrameCounter bit 1
 * @note No public CCR result; other GP registers preserved.
 */
FlyingBattleshipOrbitingShooter_SetVariantTileAttributesByFrameBit:
    movea.w  a5, a0
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x2, d0
    movea.l  #FlyingBattleshipOrbitingShooter_SelfTileAttributesByFrame, a1
    move.w  (a1, d0.w), recTileAttributes(a0)
    rts

FlyingBattleshipOrbitingShooter_SelfTileAttributesByFrame:
    .2byte  0x26C0,0x26C9 /* selected by frame bit 1 */

FlyingBattleshipOrbitingShooter_ApplyChildMotion:
    move.w  FlyingBattleshipOrbitingShooter_SceneYOffset(a5), d1
    bsr.opt  FlyingBattleshipOrbitingShooter_AddSceneCameraOffset
    move.w  d1, recScreenY(a5)
    rts
/*
 * The ranked shooters use a fixed $100 bias, not the orbit controller's +$06.
 * @input A5.l shooter record
 * @trash D0 D1
 * @effect writes integer Y=$100+$220-SceneCamera_PlaneA_Y modulo 65536;
 *         retains the Y fraction
 * @note No public CCR result; no allocation or hardware effects.
 */
FlyingBattleshipOrbitingShooter_ApplyVerticalOffset:
    move.w  #0x100, d1
    bsr.opt  FlyingBattleshipOrbitingShooter_AddSceneCameraOffset
    move.w  d1, recScreenY(a5)
    rts
/*
 * Convert a ship-relative bias without writing a record.
 * @input D1.w Y bias; incoming high word retained
 * @output D1.w bias+$220-SceneCamera_PlaneA_Y modulo 65536
 * @trash D0
 * @effect no memory writes
 * @note CCR follows the final word ADD, not a validity result.
 */
FlyingBattleshipOrbitingShooter_AddSceneCameraOffset:
    move.w  SceneCamera_PlaneA_Y.w, d0
    subi.w  #0x220, d0
    eori.w  #0xFFFF, d0
    addq.w  #0x1, d0
    add.w  d0, d1
    rts
