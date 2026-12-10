/* MODULE OWNERSHIP */
/* @module homing_and_impact_projectiles $056FBA $057574 */
/* @region m68k_code homing_projectile_update $056FBA $056FCC */
/* @region pointer_table homing_projectile_lifecycle_table $056FCC $056FD4 */
/* @region m68k_code homing_projectile_lifecycle $056FD4 $05716C */
/* @region structured_data homing_turn_rate_by_difficulty $05716C $05717C */
/* @region m68k_code impact_damage_sprite_update $05717C $057186 */
/* @region pointer_table impact_damage_sprite_lifecycle_table $057186 $05718E */
/* @region m68k_code impact_damage_sprite_lifecycle $05718E $0571CC */
/* @region pointer_table orbiting_impact_burst_lifecycle_table $0571CC $0571D8 */
/* @region m68k_code falling_impact_burst_update $0571D8 $0571E2 */
/* @region pointer_table falling_impact_burst_lifecycle_table $0571E2 $0571F2 */
/* @region m68k_code falling_impact_burst_lifecycle $0571F2 $0573F2 */
/* @region pointer_table impact_projectile_lifecycle_table $0573F2 $0573FA */
/* @region m68k_code impact_projectile_lifecycle $0573FA $0574CA */
/* @region pointer_table trajectory_impact_fragment_lifecycle_table $0574CA $0574D6 */
/* @region m68k_code trajectory_impact_fragment_lifecycle $0574D6 $057574 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external AppearanceScript_PulseFlareLoop $0566DE */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external ImpactDamageSprite_PackedAnimation $0E13F4 */
/* @external PickTargetPlayerByRecordAddress $029F04 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* END MODULE OWNERSHIP */
/*
 * HomingProjectile steers toward its linked target with a running-rank-keyed
 * turn-rate table, then converts to a scripted effect. ImpactDamageSprite,
 * orbit/falling impact bursts, ImpactProjectile, and trajectory fragments own
 * their own phase tables and in-place terrain/impact appearance handoffs.
 * These are record roles, not inferred visual identities.
 * All update entries preserve A5 and return no public CCR result. Record
 * motion/render passes run outside these handlers; a retirement flag leaves
 * clearing to the scheduler. Phase-table offsets are bytes, not state numbers.
 */

    .section .rom.homing_and_impact_projectiles,"ax",@progbits

    .global FallingImpactBurst_Update
    .global HomingProjectile_Update
    .global ImpactDamageSprite_Update
    .global OrbitingImpactBurst_Update
    .global ImpactProjectile_Update
    .global TrajectoryImpactFragment_Update

    .extern Angle_FromDeltaXY
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_BurstPal3
    .extern AppearanceScript_PulseFlareLoop
    .extern AwardScore
    .extern FindFreeRecord_D400
    .extern MapCollision_QueryPoint
    .extern ImpactDamageSprite_PackedAnimation
    .extern PickTargetPlayerByRecordAddress
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .extern SineCycleLong
    .extern CosineCycleLong

    .include "../../gnu/shared_routines.inc"

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/homing_projectile_fields.inc"
    .include "../../gnu/objects/orbit_waveform_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/sprite_list_animation_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ HomingProj_SpawnMask, 0x0007
    .equ HomingProj_DefEffType, 0x0100
    .equ HomingProj_VarEffType, 0x01DC
    .equ HomingProjectile_DefeatScore, 0x0002
    .equ HomingProjectile_DefeatSoundCommand, 0x00CE
    .equ HomingProjectile_TurnAngleMask, 0x01FE
    .equ HomingProjectile_HalfTurnThreshold, 0x0100
    .equ HomingProj_WrapAngle, 0xFF00
    .equ ImpactDamageSprite_LifecyclePhase, 0x04
    .equ OrbitingImpactBurst_LifecyclePhase, 0x04
    .equ FallingImpactBurst_LifecyclePhase, OrbitingImpactBurst_LifecyclePhase
    .equ ImpactBurst_LifecyclePhase, OrbitingImpactBurst_LifecyclePhase
    .equ FallingImpactBurst_OrbitChild0Record, 0x48
    .equ FallingImpactBurst_OrbitChild1Record, 0x4A
    .equ FallingImpactBurst_OrbitChild2Record, 0x4C
    .equ FallingImpactBurst_OrbitChild3Record, 0x4E
    .equ FallingImpactBurst_OrbitLifetime, 0x58
    .equ ImpactProjectile_LifecyclePhase, 0x04
    /* ImpactProjectile_LifecyclePhaseTable entries, by handler. */
    .equ ImpactProjectile_Phase_Initialize, 0x00
    .equ ImpactProj_PhaseTrack, 0x04
    .equ TrajFrag_Phase, 0x04
    /* TrajectoryImpactFragment_LifecyclePhaseTable entries, by handler. */
    .equ TrajFrag_PhaseInit, 0x00
    .equ TrajFrag_PhaseDescend, 0x04
    .equ TrajFrag_PhaseRise, 0x08
    .equ TrajFrag_ModeOrScript, 0x48
    .equ TrajFrag_InitMode, TrajFrag_ModeOrScript
    .equ TrajFrag_ImpactScript, TrajFrag_ModeOrScript
    .equ TrajFrag_ImpactLife, 0x4E
    .equ ChildBurst_AppearanceScript, 0x48
    .equ OrbitChild_AppearanceScript, 0x48
    .equ ImpactProj_Script, 0x48

/*
 * Pinky Roader ($0138) and mine ($01F4) supply an aligned short-table angle,
 * homing timer and variant. Offsets 0/4 install/run; install chooses the target
 * itself, replacing any producer-supplied +$4C. Motion follows the old angle
 * before rank-dependent steering; timer zero still permits one last adjustment.
 * Every eighth frame attempts a $0100/$01DC trail child, without blocking on a
 * full pool. Scene gate $808C >= 0, contact, terrain bit 3 or negative vitality
 * converts in place to AppearanceScript_BurstPal3; only vitality defeat scores.
 * Conversion one's-complements Y motion, preserves X, and queues $CE.
 * @input A5.l record with phase 0/4, angle even $000..$1FE, timer and variant
 * @trash D0 D1 D2 D7 A0 A1
 * @effect updates motion/angle, allocates trail, credits score/HUD or retypes A5
 */
HomingProjectile_Update:
    move.w  ObjectPoolRetirementCountdown.w, d0
    bpl.w  HomingProjectile_ConvertToDefeatEffect
    movea.w  HomingProjectile_LifecyclePhase(a5), a0
    movea.l  HomingProjectile_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

HomingProjectile_LifecyclePhaseTable:
    .4byte  HomingProjectile_InitializeHomingProjectile /* lifecycle offset $00 */
    .4byte  HomingProjectile_HomeAndRetire /* lifecycle offset $04 */

HomingProjectile_InitializeHomingProjectile:
    addq.w  #0x4, HomingProjectile_LifecyclePhase(a5)
    move.w  HomingProjectile_Variant(a5), d7
    bne.opt  HomingProjectile_SelectVariantAppearance
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    bra.opt  HomingProjectile_InstallCommonHomingProperties
HomingProjectile_SelectVariantAppearance:
    move.w  #RecControl_RenderMovingCulled, recRenderState(a5)
HomingProjectile_InstallCommonHomingProperties:
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x6A0|VDP_TilePalette3, recTileAttributes(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  #0xa, recVitality(a5)
    move.w  #0xa, recDamage(a5)
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  a0, HomingProjectile_TargetRecord(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-2, 1, -2, 2), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 7, -8, 8), recPrimaryBoundsLocalTop(a5)
    rts
HomingProjectile_HomeAndRetire:
    move.w  SceneFrameCounter.w, d1
    andi.w  #HomingProj_SpawnMask, d1
    bne.opt  HomingProjectile_CheckVitalityAndTerrain
    jsr  FindFreeRecord_D400(pc)
    bne.opt  HomingProjectile_CheckVitalityAndTerrain
    move.w  HomingProjectile_Variant(a5), d7
    bne.opt  HomingProjectile_SelectVariantEffectRecord
    move.w  #HomingProj_DefEffType, recType(a0)
    bra.opt  HomingProjectile_InstallEffectRecord
HomingProjectile_SelectVariantEffectRecord:
    move.w  #HomingProj_VarEffType, recType(a0)
HomingProjectile_InstallEffectRecord:
    move.l  #AppearanceScript_SparkPal0Fade, ChildBurst_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
HomingProjectile_CheckVitalityAndTerrain:
    move.w  recVitality(a5), d0
    bpl.opt  HomingProjectile_CheckTerrainCollision
    moveq  #HomingProjectile_DefeatScore, d0
    jsr  AwardScore.l
    bra.opt  HomingProjectile_ConvertToDefeatEffect
HomingProjectile_CheckTerrainCollision:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  HomingProjectile_ConvertToDefeatEffect
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    btst  #0x3, d2
    beq.opt  HomingProjectile_AdjustHomingAngle
HomingProjectile_ConvertToDefeatEffect:
    clr.w  HomingProjectile_LifecyclePhase(a5)
    move.w  #HomingProj_DefEffType, recType(a5)
    move.l  #AppearanceScript_BurstPal3, HomingProjectile_DefeatAppearanceScript(a5)
    clr.b  recCollisionMembership(a5)
    move.l  recMotionY(a5), d1
    eori.l  #0xffffffff, d1
    move.l  d1, recMotionY(a5)
    move.b  #HomingProjectile_DefeatSoundCommand, d0
    jmp  SoundCommandQueue_Enqueue.l
HomingProjectile_AdjustHomingAngle:
    move.w  HomingProjectile_HomingTimer(a5), d0
    bmi.w  HomingProjectile_HomingUpdateReturn
    subq.w  #0x1, HomingProjectile_HomingTimer(a5)
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  HomingProjectile_AimAngle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    movea.w  HomingProjectile_TargetRecord(a5), a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    movea.l  #HomingProjectile_TurnStepByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), d0
    asr.w  #0x7, d2
    andi.w  #HomingProjectile_TurnAngleMask, d2
    sub.w  HomingProjectile_AimAngle(a5), d2
    bmi.opt  HomingProjectile_CheckWrappedTurnDifference
    cmpi.w  #HomingProjectile_HalfTurnThreshold, d2
    bpl.opt  HomingProjectile_TurnAngleBackward
HomingProjectile_TurnAngleForward:
    add.w  d0, HomingProjectile_AimAngle(a5)
    andi.w  #HomingProjectile_TurnAngleMask, HomingProjectile_AimAngle(a5)
    rts
HomingProjectile_CheckWrappedTurnDifference:
    cmpi.w  #HomingProj_WrapAngle, d2
    bmi.opt  HomingProjectile_TurnAngleForward
HomingProjectile_TurnAngleBackward:
    sub.w  d0, HomingProjectile_AimAngle(a5)
    andi.w  #HomingProjectile_TurnAngleMask, HomingProjectile_AimAngle(a5)
HomingProjectile_HomingUpdateReturn:
    rts

/*
 * Eight word turn steps indexed by RunningRank's even byte offset $00..$0E.
 * These are angle-byte-index steps, not a table indexed by DifficultySetting.
 */
HomingProjectile_TurnStepByRunningRank:
    .2byte  0x0004,0x0004,0x0006,0x0008,0x000A,0x000E,0x0010,0x0014

/*
 * Registry selector $0094 has no established maintained-source constructor.
 * Offsets 0/4 select install/no-op. The shipped installer increments by ONE,
 * not four: another dispatch at phase 1 attempts an odd-address longword fetch
 * (MC68000 address error). It also seeds mapping timing from incoming
 * D0, which dispatch does not initialize. Neither anomaly is silently repaired.
 * A valid phase-4 record merely renders/culls under the common engine.
 * @input A5.l record with byte phase offset 0 or 4
 * @input D0.w initial mapping timer
 * @trash D0 A0
 * @effect installs packed animation/damage; phase 0 is not a safe repeat lifecycle
 * @evidence Structural; active construction and intended phase repair unknown
 */
ImpactDamageSprite_Update:
    movea.w  ImpactDamageSprite_LifecyclePhase(a5), a0
    movea.l  ImpactDamageSprite_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

ImpactDamageSprite_LifecyclePhaseTable:
    .4byte  ImpactDamageSprite_InitializeRender /* lifecycle offset $00 */
    .4byte  ImpactDamageSprite_RemainActive /* lifecycle offset $04 */

ImpactDamageSprite_InitializeRender:
    addq.w  #0x1, ImpactDamageSprite_LifecyclePhase(a5)
    move.l  #ImpactDamageSprite_PackedAnimation, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x480|VDP_TilePalette3, recTileAttributes(a5)
    move.w  d0, recWordMappingTimer(a5)
    move.w  #0xa, recDamage(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    rts
ImpactDamageSprite_RemainActive:
    rts
/*
 * Smash Daisaku/arena/Black Beat conversions enter phase 0. Offsets 0/4/8
 * allocate, begin, then update the orbit. Four D400 $00F8 children form a
 * contiguous prefix; first failure retires, later failure keeps that prefix.
 * A $21 countdown permits 33 position ticks, including the begin tick. Null
 * pointers stop the scan; a zero child selector retires only the parent. No
 * generation/type guard exists, and parent teardown does not retire children.
 * @input A5.l impact record with valid phase offset and position
 * @trash D0 D1 D2 D7 A0 A1 A2 A3
 * @effect allocates script children, positions two radius-24/two radius-12 orbits,
 *         publishes screen shake, queues $C5, or marks parent retired
 */
OrbitingImpactBurst_Update:
    movea.w  OrbitingImpactBurst_LifecyclePhase(a5), a0
    movea.l  OrbitingImpactBurst_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

OrbitingImpactBurst_LifecyclePhaseTable:
    .4byte  ImpactBurst_InitializeAndSpawnOrbitChildren /* lifecycle offset $00 */
    .4byte  ImpactBurst_BeginChildOrbit /* lifecycle offset $04 */
    .4byte  ImpactBurst_AnimateChildOrbit /* lifecycle offset $08 */

/*
 * Flying Battleship/melee variants supply launch motion. Offsets 0/4 install
 * and fly; impact advances to offsets 8/$0C of the shared orbit lifecycle.
 * Flight adds $2000 Y motion. Contact bit 6 or nonzero terrain triggers impact,
 * except terrain classes $30..$37 while rising. Policy bit 4 enables the wider
 * secondary collision view. The orbit child/teardown contract above is shared.
 * @input A5.l record with phase 0/4/8/$0C and producer-supplied launch motion
 * @trash D0 D1 D2 D7 A0 A1 A2 A3
 * @effect flies/probes terrain or enters the shared impact orbit/retirement path
 */
FallingImpactBurst_Update:
    movea.w  FallingImpactBurst_LifecyclePhase(a5), a0
    movea.l  FallingImpactBurst_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

FallingImpactBurst_LifecyclePhaseTable:
    .4byte  FallingImpactBurst_Initialize /* lifecycle offset $00 */
    .4byte  FallingImpactBurst_TrackImpact /* lifecycle offset $04 */
    .4byte  ImpactBurst_BeginChildOrbit /* lifecycle offset $08 */
    .4byte  ImpactBurst_AnimateChildOrbit /* lifecycle offset $0C */

FallingImpactBurst_Initialize:
    addq.w  #0x4, FallingImpactBurst_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x5BC|VDP_TilePalette3, recTileAttributes(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
FallingImpactBurst_TrackImpact:
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    beq.opt  FallingImpactBurst_CheckImpactCollision
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a5)
FallingImpactBurst_CheckImpactCollision:
    btst  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    bne.opt  ImpactBurst_InitializeAndSpawnOrbitChildren
    addi.l  #0x2000, recMotionY(a5)
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  FallingImpactBurst_ContinueFlight
    cmpi.w  #0x30, d2
    bmi.opt  ImpactBurst_InitializeAndSpawnOrbitChildren
    cmpi.w  #0x38, d2
    bpl.opt  ImpactBurst_InitializeAndSpawnOrbitChildren
    move.w  recMotionY(a5), d0
    bpl.opt  ImpactBurst_InitializeAndSpawnOrbitChildren
FallingImpactBurst_ContinueFlight:
    rts
/* Impact transition shared by $0354 and $0098: snap X to an 8-pixel
 * boundary, enter the child-emission phase, then try four D400 allocations
 * for OrbitChildAppearance children. Their pointers are recorded at parent
 * +$48..+$4E for the later orbit update; a first-allocation failure retires
 * the parent, while a partial batch continues with the children already
 * installed.
 */
ImpactBurst_InitializeAndSpawnOrbitChildren:
    move.w  #0x11, recDamage(a5)
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  recScreenX(a5), d0
    andi.w  #0xfff8, d0
    move.w  d0, recScreenX(a5)
    addq.w  #0x4, ImpactBurst_LifecyclePhase(a5)
    move.w  #RecControl_ApplyMotionY|RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    move.l  #-0x10000, recMotionY(a5)
    move.b  #(1<<CollisionList1Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-16, 15, -28, 28), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-16, 15, -28, 28), recPrimaryBoundsLocalTop(a5)
    moveq  #0, d0
    move.w  d0, FallingImpactBurst_OrbitChild0Record(a5)
    move.w  d0, FallingImpactBurst_OrbitChild1Record(a5)
    move.w  d0, FallingImpactBurst_OrbitChild2Record(a5)
    move.w  d0, FallingImpactBurst_OrbitChild3Record(a5)
    move.w  #0x3, d7
    movea.w  a5, a1
    adda.w  #0x48, a1
ImpactBurst_AllocateOrbitChild:
    jsr  FindFreeRecord_D400(pc)
    bne.opt  ImpactBurst_HandleChildAllocationFailure
    move.w  #ObjectSelector_OrbitChildAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, OrbitChild_AppearanceScript(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  a0, (a1)+
    dbra  d7, ImpactBurst_AllocateOrbitChild
ImpactBurst_StartOrbitLifetime:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x21, FallingImpactBurst_OrbitLifetime(a5)
    rts
ImpactBurst_HandleChildAllocationFailure:
    cmpi.w  #0x3, d7
    bne.opt  ImpactBurst_StartOrbitLifetime
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
ImpactBurst_BeginChildOrbit:
    move.b  #(1<<CollisionList1Bit), recCollisionMembership(a5)
    addq.w  #0x4, ImpactBurst_LifecyclePhase(a5)
/* The begin phase falls through here. The inner pair uses the masked one's
 * complement of the outer angle, not arithmetic negation. Preserve authored
 * longword-cycle rounding and child-slot reuse behavior.
 */
ImpactBurst_AnimateChildOrbit:
    subq.w  #0x1, FallingImpactBurst_OrbitLifetime(a5)
    bmi.w  ImpactBurst_RetireAfterOrbitLifetime
    movea.l  #SineCycleLong, a1
    movea.l  #CosineCycleLong, a2
    movea.w  a5, a3
    adda.w  #FallingImpactBurst_OrbitChild0Record, a3
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x3, d0
    andi.w  #LongwordCycleIndexMask, d0
    moveq  #1, d7
ImpactBurst_PositionOuterOrbitChildren:
    move.w  (a3)+, d1
    beq.opt  ImpactBurst_StopOrbitScan
    movea.w  d1, a0
    tst.w  recType(a0)
    beq.opt  ImpactBurst_RetireAfterChildDeath
    move.l  (a1, d0.w), d1
    move.l  (a2, d0.w), d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    add.l  recScreenY(a5), d1
    add.l  recScreenX(a5), d2
    move.l  d1, recScreenY(a0)
    move.l  d2, recScreenX(a0)
    move.b  #0x94, recRenderPriorityBucket(a0)
    addi.w  #0x40, d0
    andi.w  #LongwordCycleIndexMask, d0
    dbra  d7, ImpactBurst_PositionOuterOrbitChildren
    eori.w  #0xffff, d0
    andi.w  #LongwordCycleIndexMask, d0
    moveq  #1, d7
ImpactBurst_PositionInnerOrbitChildren:
    move.w  (a3)+, d1
    beq.opt  ImpactBurst_StopOrbitScan
    movea.w  d1, a0
    tst.w  recType(a0)
    beq.opt  ImpactBurst_RetireAfterChildDeath
    move.l  (a1, d0.w), d1
    move.l  (a2, d0.w), d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    add.l  recScreenY(a5), d1
    add.l  recScreenX(a5), d2
    move.l  d1, recScreenY(a0)
    move.l  d2, recScreenX(a0)
    move.b  #0x90, recRenderPriorityBucket(a0)
    subi.w  #0x40, d0
    andi.w  #LongwordCycleIndexMask, d0
    dbra  d7, ImpactBurst_PositionInnerOrbitChildren
    rts
ImpactBurst_RetireAfterOrbitLifetime:
ImpactBurst_RetireAfterChildDeath:
    move.w  #RecControl_Retire, recRenderState(a5)
ImpactBurst_StopOrbitScan:
    rts
/*
 * Selector $0134 uses offsets 0/4 for install/flight; its producer is not
 * established. Terrain rules match FallingImpactBurst, without orbit children.
 * Impact aligns X to eight pixels, stops X motion, sets Y=-1 and converts to
 * GravityScriptAppearanceAlternate with AppearanceScript_BurstPal3 in phase 0;
 * that appearance handler owns the later script-end retirement.
 * @input A5.l record with phase 0/4, position and launch motion
 * @trash D0 D1 D2 A0
 * @effect adds $2000 gravity, probes terrain or converts to a gravity appearance
 * @evidence Structural; no maintained-source constructor established
 */
ImpactProjectile_Update:
    movea.w  ImpactProjectile_LifecyclePhase(a5), a0
    movea.l  ImpactProjectile_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

ImpactProjectile_LifecyclePhaseTable:
    .4byte  ImpactProjectile_Initialize /* lifecycle offset $00 */
    .4byte  ImpactProjectile_TrackTerrainImpact /* lifecycle offset $04 */

ImpactProjectile_Initialize:
    addq.w  #0x4, ImpactProjectile_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x5BC|VDP_TilePalette3, recTileAttributes(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  #0xa, recDamage(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
ImpactProjectile_TrackTerrainImpact:
    addi.l  #0x2000, recMotionY(a5)
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    beq.opt  ImpactProjectile_ReturnAfterTerrainProbe
    cmpi.w  #0x30, d2
    bmi.opt  ImpactProjectile_ConvertToImpactEffect
    cmpi.w  #0x38, d2
    bpl.opt  ImpactProjectile_ConvertToImpactEffect
    move.w  recMotionY(a5), d0
    bpl.opt  ImpactProjectile_ConvertToImpactEffect
    rts
ImpactProjectile_ConvertToImpactEffect:
    move.w  recScreenX(a5), d0
    andi.w  #0xfff8, d0
    move.w  d0, recScreenX(a5)
    move.w  #ImpactProjectile_Phase_Initialize, ImpactProjectile_LifecyclePhase(a5)
    move.w  #ObjectSelector_GravityScriptAppearanceAlternate, recType(a5)
    move.l  #AppearanceScript_BurstPal3, ImpactProj_Script(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    move.l  #-0x10000, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    move.b  #(1<<CollisionList1Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 11, -12, 12), recPrimaryBoundsLocalTop(a5)
ImpactProjectile_ReturnAfterTerrainProbe:
    rts
/*
 * Mine linked-pair constructor supplies launch motion and +$48 mode: zero
 * chooses descending phase 4, nonzero rising phase 8. Gravity is +/-$3800;
 * impact requires the velocity sign and Y >= $13F / Y < $B1 respectively.
 * Conversion replaces +$48 with AppearanceScript_PulseFlareLoop and gives $0220 its
 * whole-script +$4E lifetime $20 (not its per-frame timer). Motion is retained
 * but control flags become zero; the lifetime appearance runs stationary.
 * @input A5.l record with phase 0/4/8, mode and producer-supplied launch motion
 * @trash D0 A0
 * @effect updates trajectory or installs a bounded looping appearance; queues $CE
 */
TrajectoryImpactFragment_Update:
    movea.w  TrajFrag_Phase(a5), a0
    movea.l  TrajectoryImpactFragment_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

TrajectoryImpactFragment_LifecyclePhaseTable:
    .4byte  TrajectoryImpactFragment_Initialize /* lifecycle offset $00 */
    .4byte  TrajectoryImpactFragment_DescendToFloor /* lifecycle offset $04 */
    .4byte  TrajectoryImpactFragment_RiseToImpact /* lifecycle offset $08 */

TrajectoryImpactFragment_Initialize:
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x5BC|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  #0x9, recDamage(a5)
    move.w  TrajFrag_InitMode(a5), d0
    bne.opt  TrajectoryImpactFragment_SelectRisingTrajectory
    addq.w  #0x4, TrajFrag_Phase(a5)
    rts
TrajectoryImpactFragment_SelectRisingTrajectory:
    addq.w  #0x8, TrajFrag_Phase(a5)
TrajectoryImpactFragment_ContinueCurrentTrajectory:
    rts
TrajectoryImpactFragment_DescendToFloor:
    addi.l  #0x3800, recMotionY(a5)
    bmi.opt  TrajectoryImpactFragment_ContinueCurrentTrajectory
    cmpi.w  #0x13f, recScreenY(a5)
    bpl.opt  TrajectoryImpactFragment_EnterImpactAnimation
    rts
TrajectoryImpactFragment_RiseToImpact:
    subi.l  #0x3800, recMotionY(a5)
    bpl.opt  TrajectoryImpactFragment_ContinueCurrentTrajectory
    cmpi.w  #0xb1, recScreenY(a5)
    bmi.opt  TrajectoryImpactFragment_EnterImpactAnimation
    rts
TrajectoryImpactFragment_EnterImpactAnimation:
    move.w  #ObjectSelector_LifetimeScriptAppearance, recType(a5)
    move.l  #AppearanceScript_PulseFlareLoop, TrajFrag_ImpactScript(a5)
    move.w  #0x20, TrajFrag_ImpactLife(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #TrajFrag_PhaseInit, TrajFrag_Phase(a5)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
