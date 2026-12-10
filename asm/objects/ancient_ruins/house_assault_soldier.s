/* MODULE OWNERSHIP */
/* @module ancient_ruins_house_assault_soldier $02A3C4 $02A68A */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_Update $02A3C4 $02A416 */
/* @region pointer_table AncientRuinsHouseAssaultSoldier_PhaseTable $02A416 $02A436 */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_Initialize $02A436 $02A47C */
/* @region structured_data AncientRuinsHouseAssaultSoldier_InitialTables $02A47C $02A48C */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunRightAttack $02A48C $02A4FC */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunLeftAttack $02A4FC $02A538 */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunGuardPose $02A538 $02A552 */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunHouseBurning $02A552 $02A5BA */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunFallingPhase $02A5BA $02A5EC */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunLandingTransitionPhase $02A5EC $02A63A */
/* @region structured_data AncientRuinsHouseAssaultSoldier_SoldierVariantByAssaultVariant $02A63A $02A642 */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_RunHitReaction $02A642 $02A652 */
/* @region m68k_code AncientRuinsHouseAssaultSoldier_BeginLandingAfterHouseCollapse $02A652 $02A68A */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external MapCollision_SettleVerticalAtYOffset $029B82 */
/* @external MeleeGrabEnemy_Initialize $02B1DC */
/* @external PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_02 $0DFFAE */
/* @external PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_01 $0DF8C8 */
/* @external LandingTransition_SelectNextBehaviour $02AAE2 */
/* @external PackedSpriteAnimation_PackedBankA_46 $0DF468 */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external PackedSpriteAnimation_PackedBankA_51 $0DF6D4 */
/* @external PackedSpriteAnimation_PackedBankA_54 $0DFA3E */
/* @external PackedSpriteAnimation_PackedBankA_60 $0DFDA8 */
/* @external PackedSpriteAnimation_PackedBankA_67 $0E0108 */
/* END MODULE OWNERSHIP */
/*
 * Four house-assault Soldiers in the opening Ancient Ruins village. Selector
 * $00C4 (routine slot $31) owns their scene-specific poses and attacks while a
 * destructible house occupies fixed record C9E0.
 *
 * Placement variants $00/$02/$04/$06 select right attack, left attack, guard
 * pose, and house-burning particle phases. A collapsed house requests landing;
 * a missing ground response returns to falling. The same record converts to the shared
 * selector-$0048 Soldier lifecycle with variant $30 or $38.
 *
 * The object and allocated child use the shared screen-coordinate, 16.16
 * movement, vitality, renderer, and collision fields. Lifecycle phase, assault
 * variant, animation timers/indexes, linked-effect words, and saved phase use
 * the private aliases below. `House assault Soldier` is a scene-scoped
 * descriptive identity; it does not rename the cross-stage Soldier authority.
 */

    .section .rom.ancient_ruins_house_assault_soldier,"ax",@progbits

    .global AncientRuinsHouseAssaultSoldier_Update

    .extern FindFreeRecord_CE00
    .extern MapCollision_SettleVerticalAtYOffset
    .extern LandingTransition_SelectNextBehaviour
    .extern MeleeGrabEnemy_Initialize
    .extern PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_02
    .extern PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_01
    .extern PackedSpriteAnimation_PackedBankA_46
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern PackedSpriteAnimation_PackedBankA_51
    .extern PackedSpriteAnimation_PackedBankA_54
    .extern PackedSpriteAnimation_PackedBankA_60
    .extern PackedSpriteAnimation_PackedBankA_67

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/ancient_ruins.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ HouseSold_Phase, recState
    .equ HouseSold_Variant, recObjectParameter
    .equ AncientRuinsHouseAssaultSoldier_ActionTimer, 0x48
    .equ HouseSold_TimerOrCycle, 0x4A
    .equ HouseSold_PartAngleOff, 0x48
    .equ HouseSold_LinkedEffect, 0x58
    .equ HouseSold_SavedPhase, 0x5C
    .equ HouseSold_HouseSelector, FixedRecordC9E0+recType
    .equ HouseSold_HouseVitality, FixedRecordC9E0+recVitality

    .equ HouseSold_Phase_Init, 0x00
    .equ HouseSold_Phase_RightAtk, 0x04
    .equ HouseSold_Phase_LeftAtk, 0x08
    .equ HouseSold_Phase_Guard, 0x0C
    .equ HouseSold_Phase_Burning, 0x10
    .equ AncientRuinsHouseAssaultSoldier_PhaseFalling, 0x14
    .equ HouseSold_Phase_Landing, 0x18
    .equ HouseSold_Phase_HitReact, 0x1C

    .equ HouseSold_ActiveRender, RecControl_RenderEnabled | RecControl_PackedMapping | RecControl_TimedMapping | RecControl_CameraLinked | RecControl_CullOutsideExtendedBounds | RecControl_ApplyMotionX | RecControl_ApplyMotionY
    .equ HouseSold_BaseTileAttr, 0x0300
    .equ HouseSold_LeftTileAttr, 0x300|VDP_TileHFlip
    .equ HouseSold_GuardTileAttr, 0x300|VDP_TilePalette1|VDP_TileHFlip
    .equ HouseSold_RenderPrio, 0xA0
    .equ HouseSold_PrimaryBounds, RecBounds(-12, 14, -8, 8)
    .equ HouseSold_CollMemb, (1<<CollisionList2Bit)
    .equ HouseSold_HitRecovDelay, 0x0004
    .equ HouseSold_RightAtkDelay, 0x0040
    .equ HouseSold_RightAtkWin, 0x0028
    .equ HouseSold_LeftAtkDelay, 0x0030
    .equ HouseSold_LeftAtkWin, 0x0014
    .equ HouseSold_HitboxLife, 0x0006
    .equ HouseSold_RightHitboxX, 0x0020
    .equ AncientRuinsHouseAssaultSoldier_LeftHitboxOffsetX, 0xFFE0
    .equ HouseSold_HitboxOffsetY, 0x0000
    .equ AncientRuinsHouseAssaultSoldier_HitboxDamage, 0x0001
    .equ HouseSold_HitboxMemb, (1<<CollisionList1Bit|1<<CollisionList3Bit)
    .equ AncientRuinsHouseAssaultSoldier_HitboxBounds, RecBounds(-4, 3, -6, 6)
    .equ HouseSold_BurnPartDelay, 0x0004
    .equ HouseSold_PartCycleStep, 0x0004
    .equ HouseSold_PartCycleMask, 0x000C
    .equ HouseSold_PartOffsetX, 0x001A
    .equ HouseSold_PartOffsetY, 0xFFFC
    .equ AncientRuinsHouseAssaultSoldier_Gravity, 0x00004000
    .equ HouseSold_GroundProbeY, 0x0010
    .equ AncientRuinsHouseAssaultSoldier_LandingDelay, 0x0040

    .equ HouseSold_HitboxSel, ObjectSelector_ParentLinkedOffsetEffect
    .equ HouseSold_BurnPartSel, ObjectSelector_AirborneTerrainEffect
    .equ HouseSold_HouseTypeSel, ObjectSelector_AncientRuinsDestructibleHouse
    .equ HouseSold_SoldierSel, ObjectSelector_MeleeGrabEnemy

    /* Soldier mapping assets selected by the assault and transition phases. */
    .equ HouseSoldAnim_HitReact, PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_02
    .equ HouseSoldAnim_Burning, PackedSpriteAnimation_AncientRuinsHouseAssaultSoldier_01
    .equ HouseSoldAnim_Base, PackedSpriteAnimation_PackedBankA_48
    .equ HouseSoldAnim_RightAtk, PackedSpriteAnimation_PackedBankA_60
    .equ HouseSoldAnim_LeftAtk, PackedSpriteAnimation_PackedBankA_51
    .equ HouseSoldAnim_Guard, PackedSpriteAnimation_PackedBankA_54
    .equ HouseSoldAnim_LandImp, PackedSpriteAnimation_PackedBankA_67
    .equ HouseSoldAnim_LandRec, PackedSpriteAnimation_PackedBankA_46

/*
 * @input A5.l assault Soldier; aligned phase $00..$1C, variant $00/$02/$04/$06
 * @trash D0 D1 D2 D3 D4 D7 A0 A1
 * @effect updates assault/collision/animation; attempts linked attacks or
 *         airborne particles; negative vitality or landing converts A5 in place
 * @note A5/SP preserved; no public CCR, queues or direct ports. Vitality
 *       preempts initialization/recovery; damage-list contact preempts dispatch.
 *       House collapse requests landing but returns to the CURRENT role's
 *       remaining instructions. Child births retain phase and other fields.
 *       Shared Soldier initialization requires its valid difficulty/map domain.
 * @evidence Confirmed
 */
AncientRuinsHouseAssaultSoldier_Update:
    move.w  recVitality(a5), d0
    bpl.opt  AncientRuinsHouseAssaultSoldier_CheckHitReaction
    jmp  LandingTransition_SelectNextBehaviour.l
AncientRuinsHouseAssaultSoldier_CheckHitReaction:
    cmpi.w  #HouseSold_Phase_HitReact, HouseSold_Phase(a5)
    beq.opt  AncientRuinsHouseAssaultSoldier_DispatchCurrentPhase
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  AncientRuinsHouseAssaultSoldier_DispatchCurrentPhase
/*
 * When recCollisionStatus bit 5 becomes set, save the current phase and enter
 * the short hit-reaction phase.
 */
    move.w  HouseSold_Phase(a5), HouseSold_SavedPhase(a5)
    move.w  #HouseSold_Phase_HitReact, HouseSold_Phase(a5)
    move.w  #HouseSold_HitRecovDelay, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
    move.w  #0x0, HouseSold_TimerOrCycle(a5)
    move.l  #HouseSoldAnim_HitReact, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
AncientRuinsHouseAssaultSoldier_DispatchCurrentPhase:
    movea.w  HouseSold_Phase(a5), a0
    movea.l  AncientRuinsHouseAssaultSoldier_PhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Eight longword phase targets indexed by HouseSold_Phase.
 */

AncientRuinsHouseAssaultSoldier_PhaseTable:
    .4byte  AncientRuinsHouseAssaultSoldier_Initialize
    .4byte  AncientRuinsHouseAssaultSoldier_RunRightAttack
    .4byte  AncientRuinsHouseAssaultSoldier_RunLeftAttack
    .4byte  AncientRuinsHouseAssaultSoldier_RunGuardPose
    .4byte  AncientRuinsHouseAssaultSoldier_RunHouseBurning
    .4byte  AncientRuinsHouseAssaultSoldier_RunFallingPhase
    .4byte  AncientRuinsHouseAssaultSoldier_RunLandingTransitionPhase
    .4byte  AncientRuinsHouseAssaultSoldier_RunHitReaction

/*
 * Use assault variant $00/$02/$04/$06 to select the opening pose/action and
 * initial vitality.
 */
AncientRuinsHouseAssaultSoldier_Initialize:
    move.w  HouseSold_Variant(a5), d0
    movea.l  #AncientRuinsHouseAssaultSoldier_InitialPhaseByVariant, a0
    move.w  (a0, d0.w), HouseSold_Phase(a5)
    movea.l  #AncientRuinsHouseAssaultSoldier_InitialVitalityByVariant, a0
    move.w  (a0, d0.w), recVitality(a5)
    move.l  #HouseSoldAnim_Base, recMappingFrame(a5)
    move.w  #HouseSold_ActiveRender, recRenderState(a5)
    move.w  #HouseSold_BaseTileAttr, recTileAttributes(a5)
    move.b  #HouseSold_RenderPrio, recRenderPriorityBucket(a5)
    move.l  #HouseSold_PrimaryBounds, recPrimaryBoundsLocalTop(a5)
    move.b  #HouseSold_CollMemb, recCollisionMembership(a5)
    rts

/*
 * Initial phase and vitality indexed by assault variant.
 */

AncientRuinsHouseAssaultSoldier_InitialPhaseByVariant:
    .2byte  HouseSold_Phase_RightAtk, HouseSold_Phase_LeftAtk
    .2byte  HouseSold_Phase_Guard, HouseSold_Phase_Burning

AncientRuinsHouseAssaultSoldier_InitialVitalityByVariant:
    .2byte  0x0000,0x0000,0x0000,0x0020

AncientRuinsHouseAssaultSoldier_RunRightAttack:
    bsr.w  AncientRuinsHouseAssaultSoldier_BeginLandingAfterHouseCollapse
    subq.w  #0x1, HouseSold_TimerOrCycle(a5)
    bpl.opt  AncientRuinsHouseAssaultSoldier_CheckRightAttackWindow
    move.w  #HouseSold_RightAtkDelay, HouseSold_TimerOrCycle(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #HouseSoldAnim_RightAtk, recMappingFrame(a5)
AncientRuinsHouseAssaultSoldier_CheckRightAttackWindow:
    cmpi.w  #HouseSold_RightAtkWin, HouseSold_TimerOrCycle(a5)
    bne.opt  AncientRuinsHouseAssaultSoldier_Return

AncientRuinsHouseAssaultSoldier_SpawnAttackHitbox:
/*
 * Allocate the short-lived one-damage attack hitbox and link it back to its
 * Soldier through HouseSold_LinkedEffect.
 */
    jsr  FindFreeRecord_CE00.l
    bne.opt  AncientRuinsHouseAssaultSoldier_Return
    move.w  #HouseSold_HitboxLife, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  #HouseSold_RightHitboxX, ParentLinkedOffsetEffect_OffsetX(a0)
    move.w  #HouseSold_HitboxOffsetY, ParentLinkedOffsetEffect_OffsetY(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, HouseSold_LinkedEffect(a5)
    move.w  #HouseSold_HitboxSel, recType(a0)
    move.w  #AncientRuinsHouseAssaultSoldier_HitboxDamage, recDamage(a0)
    move.b  #HouseSold_HitboxMemb, recCollisionMembership(a0)
    move.l  #AncientRuinsHouseAssaultSoldier_HitboxBounds, recSecondaryBoundsLocalTop(a0)
    move.l  #AncientRuinsHouseAssaultSoldier_HitboxBounds, recPrimaryBoundsLocalTop(a0)
AncientRuinsHouseAssaultSoldier_Return:
    rts

AncientRuinsHouseAssaultSoldier_RunLeftAttack:
    bsr.w  AncientRuinsHouseAssaultSoldier_BeginLandingAfterHouseCollapse
    move.w  #HouseSold_LeftTileAttr, recTileAttributes(a5)
    subq.w  #0x1, HouseSold_TimerOrCycle(a5)
    bpl.opt  AncientRuinsHouseAssaultSoldier_CheckLeftAttackWindow
    move.w  #HouseSold_LeftAtkDelay, HouseSold_TimerOrCycle(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #HouseSoldAnim_LeftAtk, recMappingFrame(a5)
AncientRuinsHouseAssaultSoldier_CheckLeftAttackWindow:
    cmpi.w  #HouseSold_LeftAtkWin, HouseSold_TimerOrCycle(a5)
    bne.opt  AncientRuinsHouseAssaultSoldier_ReturnFromLeftAttack
    bsr.opt  AncientRuinsHouseAssaultSoldier_SpawnAttackHitbox
/* No success guard: full CE00 leaves A0=D400, and this write still occurs. */
    move.w  #AncientRuinsHouseAssaultSoldier_LeftHitboxOffsetX, ParentLinkedOffsetEffect_OffsetX(a0)
AncientRuinsHouseAssaultSoldier_ReturnFromLeftAttack:
    rts

AncientRuinsHouseAssaultSoldier_RunGuardPose:
    bsr.w  AncientRuinsHouseAssaultSoldier_BeginLandingAfterHouseCollapse
    move.w  #HouseSold_GuardTileAttr, recTileAttributes(a5)
    move.l  #HouseSoldAnim_Guard, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

AncientRuinsHouseAssaultSoldier_RunHouseBurning:
    bsr.w  AncientRuinsHouseAssaultSoldier_BeginLandingAfterHouseCollapse
    move.l  #HouseSoldAnim_Burning, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    subq.w  #0x1, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
    bpl.opt  AncientRuinsHouseAssaultSoldier_ReturnFromHouseBurning
    move.w  #HouseSold_BurnPartDelay, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
    jsr  FindFreeRecord_CE00.l
    bne.opt  AncientRuinsHouseAssaultSoldier_ReturnFromHouseBurning
/*
 * Allocate the cycling particle used by the house-burning pose and position it
 * toward the house, 26 pixels to the Soldier's right.
 */
    move.w  #HouseSold_BurnPartSel, recType(a0)
    move.w  HouseSold_TimerOrCycle(a5), d0
    addq.w  #HouseSold_PartCycleStep, d0
    andi.w  #HouseSold_PartCycleMask, d0
    move.w  d0, HouseSold_TimerOrCycle(a5)
    cmpi.w  #HouseSold_PartCycleMask, d0
    bne.opt  AncientRuinsHouseAssaultSoldier_NormalizeBurningParticlePhase
    move.w  #HouseSold_PartCycleStep, d0
AncientRuinsHouseAssaultSoldier_NormalizeBurningParticlePhase:
    subq.w  #HouseSold_PartCycleStep, d0
    move.w  d0, HouseSold_PartAngleOff(a0)
    move.w  recScreenX(a5), d0
    addi.w  #HouseSold_PartOffsetX, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), d0
    addi.w  #HouseSold_PartOffsetY, d0
    move.w  d0, recScreenY(a0)
AncientRuinsHouseAssaultSoldier_ReturnFromHouseBurning:
    rts

AncientRuinsHouseAssaultSoldier_RunFallingPhase:
    addi.l  #AncientRuinsHouseAssaultSoldier_Gravity, recMotionY(a5)
    move.w  #HouseSold_GroundProbeY, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.opt  AncientRuinsHouseAssaultSoldier_ReturnFromFallingPhase
    move.w  #HouseSold_Phase_Landing, HouseSold_Phase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #HouseSoldAnim_LandImp, recMappingFrame(a5)
    move.w  #AncientRuinsHouseAssaultSoldier_LandingDelay, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
AncientRuinsHouseAssaultSoldier_ReturnFromFallingPhase:
    rts

AncientRuinsHouseAssaultSoldier_RunLandingTransitionPhase:
    move.w  #HouseSold_GroundProbeY, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    bne.opt  AncientRuinsHouseAssaultSoldier_UpdateLandingCountdown
    move.w  #AncientRuinsHouseAssaultSoldier_PhaseFalling, HouseSold_Phase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #HouseSoldAnim_LandRec, recMappingFrame(a5)
    rts
AncientRuinsHouseAssaultSoldier_UpdateLandingCountdown:
    subq.w  #0x1, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
    bpl.opt  AncientRuinsHouseAssaultSoldier_ReturnFromLandingTransition
/*
 * After countdown expiry, convert this record to selector $0048 and
 * tail-call its shared initializer.
 */
    move.w  #HouseSold_SoldierSel, recType(a5)
    move.w  #HouseSold_Phase_Init, HouseSold_Phase(a5)
    movea.l  #AncientRuinsHouseAssaultSoldier_SoldierVariantByAssaultVariant, a0
    move.w  HouseSold_Variant(a5), d0
    move.w  (a0, d0.w), HouseSold_Variant(a5)
    jmp  MeleeGrabEnemy_Initialize.l
AncientRuinsHouseAssaultSoldier_ReturnFromLandingTransition:
    rts

/*
 * Shared Soldier variants used after the house-collapse landing transition.
 */

AncientRuinsHouseAssaultSoldier_SoldierVariantByAssaultVariant:
    .2byte  0x0030,0x0030,0x0038,0x0030

AncientRuinsHouseAssaultSoldier_RunHitReaction:
    subq.w  #0x1, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
    bpl.opt  AncientRuinsHouseAssaultSoldier_ReturnFromHitReaction
/*
 * Restore HouseSold_SavedPhase when the hit
 * reaction timer expires.
 */
    move.w  HouseSold_SavedPhase(a5), HouseSold_Phase(a5)
AncientRuinsHouseAssaultSoldier_ReturnFromHitReaction:
    rts

/*
 * When fixed record C9E0 is an Ancient Ruins destructible house with negative
 * vitality, force this Soldier into the landing-transition phase ($18).
 */
AncientRuinsHouseAssaultSoldier_BeginLandingAfterHouseCollapse:
    cmpi.w  #HouseSold_Phase_Landing, HouseSold_Phase(a5)
    beq.opt  AncientRuinsHouseAssaultSoldier_ReturnFromHouseCollapseCheck
    cmpi.w  #HouseSold_HouseTypeSel, HouseSold_HouseSelector.w
    bne.opt  AncientRuinsHouseAssaultSoldier_ReturnFromHouseCollapseCheck
    move.w  HouseSold_HouseVitality.w, d0
    bpl.opt  AncientRuinsHouseAssaultSoldier_ReturnFromHouseCollapseCheck
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #HouseSoldAnim_Base, recMappingFrame(a5)
    move.w  #HouseSold_Phase_Landing, HouseSold_Phase(a5)
    move.w  #AncientRuinsHouseAssaultSoldier_LandingDelay, AncientRuinsHouseAssaultSoldier_ActionTimer(a5)
AncientRuinsHouseAssaultSoldier_ReturnFromHouseCollapseCheck:
    rts
