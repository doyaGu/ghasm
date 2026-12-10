/* MODULE OWNERSHIP */
/* @module ancient_ruins_destructible_house $037DC2 $0381B2 */
/* @region m68k_code AncientRuinsDestructibleHouse_Update $037DC2 $037DD8 */
/* @region pointer_table AncientRuinsDestructibleHouse_LifecycleTable $037DD8 $037E00 */
/* @region m68k_code AncientRuinsDestructibleHouse_Initialize $037E00 $037E38 */
/* @region m68k_code AncientRuinsDestructibleHouse_DamageMapSelection $037E38 $037E7C */
/* @region m68k_code AncientRuinsDestructibleHouse_InitializeFallingEmitter $037E7C $037EAE */
/* @region m68k_code AncientRuinsDestructibleHouse_RunFallingEmitter $037EAE $037F0A */
/* @region m68k_code AncientRuinsDestructibleHouse_InitializeAftermathEmitter $037F0A $037F42 */
/* @region m68k_code AncientRuinsDestructibleHouse_RunWideHouseCollapseEmitter $037F42 $037FA4 */
/* @region m68k_code AncientRuinsDestructibleHouse_InitializeWideHouseCollapseEmitter $037FA4 $037FDC */
/* @region m68k_code AncientRuinsDestructibleHouse_UpdateSharedEmitter $037FDC $0380B0 */
/* @region structured_data AncientRuinsDestructibleHouse_ChildVisualConstants $0380B0 $0380BC */
/* @region m68k_code AncientRuinsDestructibleHouse_QueueDamageMapUpdates $0380BC $03812A */
/* @region m68k_code AncientRuinsDestructibleHouse_QueueCollapsedMapUpdate $03812A $0381AA */
/* @region structured_data AncientRuinsDestructibleHouse_ForegroundVramDestinationByVariant $0381AA $0381B2 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external RandomEmitter_SpawnConfiguredRecord $0577BA */
/* @external RandomFallingEmitter_SpawnConfiguredRecord $057BC2 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SparkPal0Fade $056450 */
/* @external AppearanceScript_SmokePuffPal3Large $05652E */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* END MODULE OWNERSHIP */
/*
 * Destructible houses in the opening Ancient Ruins village. The four rooted
 * placements use selector $00B4 (routine slot $2D) and variants $00/$02/$04/$06.
 * Damage replaces foreground 4x4 map blocks in stages; destruction removes
 * collision, installs the collapsed map blocks, shakes the screen, and emits
 * debris/appearance children. The house itself is map-backed rather than a
 * conventional sprite object.
 *
 * Normal houses track damage stages; the wide house counts down automatically
 * without installing a hitbox. Collapsed houses keep emitting until the engine
 * culls their camera-linked record. Shared children own their own lifetimes.
 */

    .section .rom.ancient_ruins_destructible_house,"ax",@progbits

    .global AncientRuinsDestructibleHouse_Update

    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern FindFreeRecord_D400
    .extern RandomEmitter_SpawnConfiguredRecord
    .extern RandomFallingEmitter_SpawnConfiguredRecord
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SparkPal0Fade
    .extern AppearanceScript_SmokePuffPal3Large

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/banner_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/configured_random_emitter_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/ancient_ruins.inc"

    .equ RuinsHouse_Phase, recState
    .equ RuinsHouse_Variant, recObjectParameter
    .equ RuinsHouse_PhaseStep, RecordHandlerEntrySize
    .equ RuinsHouse_FlipSeed, 0x48
    .equ RuinsHouse_ChildScript, 0x48
    .equ RuinsHouse_WideCountdown, recVitality
    /* The house also uses the spawn interval as its collision-child timer and
     * the horizontal-speed word as its phase timer before emission. */
    .equ RuinsHouse_ChildTimer, RandomEmitter_SpawnInterval
    .equ RuinsHouse_PhaseTimer, RandomEmitter_VelocityX
    .equ RuinsHouse_PhaseInit, 0x00
    .equ RuinsHouse_PhaseDamage0, 0x04
    .equ RuinsHouse_PhaseDamage1, 0x08
    .equ RuinsHouse_PhaseDamage2, 0x0C
    .equ RuinsHouse_PhaseFallInit, 0x10
    .equ RuinsHouse_PhaseFallRun, 0x14
    .equ RuinsHouse_PhaseAfterInit, 0x18
    .equ RuinsHouse_PhaseAfterRun, 0x1C
    .equ RuinsHouse_PhaseWideInit, 0x20
    .equ RuinsHouse_PhaseWideRun, 0x24
    .equ RuinsHouse_InitVitality, 0x01E0
    .equ RuinsHouse_WideDelay, 0x0258
    .equ RuinsHouse_Dmg1Threshold, 0x0140
    .equ RuinsHouse_Dmg2Threshold, 0x00A0
    .equ RuinsHouse_FallChildType, ObjectSelector_GravityScriptAppearance
    .equ RuinsHouse_VisChildType, ObjectSelector_ScriptedAppearance
    .equ RuinsHouse_ImpactType, ObjectSelector_BannerImpactEffect
    .equ RuinsHouse_RenderState, RecControl_CameraLinked | RecControl_CullOutsideExtendedBounds
    .equ RuinsHouse_Bounds, RecBounds(-32, 15, -32, 32)
    .equ RuinsHouse_CollMask, (1<<CollisionList2Bit)
    .equ RuinsHouse_FallDelay, 0x00B4
    .equ RuinsHouse_FallShake, 0x0008
    .equ RuinsHouse_ImpactShake, 0x0004
    .equ RuinsHouse_CollapseShake, 0x0010
    .equ RuinsHouse_FragFrameMask, 0x0003
    .equ RuinsHouse_ImpactMask, 0x001F
    .equ RuinsHouse_DebrisDelay, 0x0003
    .equ RuinsHouse_DebrisRender, RecControl_RenderEnabled | RecControl_CameraLinked | RecControl_ApplyMotionX | RecControl_ApplyMotionY
    .equ RuinsHouse_DebrisLife, 0x0018
    .equ RuinsHouse_DebrisFlash, 0x0001
    .equ RuinsHouse_TileFlipMask, 0x1800
    /* Stage-expanded 4x4 foreground definitions, not collision-list RAM views. */
    .equ RuinsHouse_BlockDmgTop, SceneMap_ForegroundMetatileDefinitions+0x05A0
    .equ RuinsHouse_BlockDmg1R, SceneMap_ForegroundMetatileDefinitions+0x0800
    .equ RuinsHouse_BlockDmg2Mid, SceneMap_ForegroundMetatileDefinitions+0x05C0
    .equ RuinsHouse_BlockDmg2R, SceneMap_ForegroundMetatileDefinitions+0x05E0
    .equ RuinsHouse_BlockColTL, SceneMap_ForegroundMetatileDefinitions+0x0600
    .equ RuinsHouse_BlockColTM, SceneMap_ForegroundMetatileDefinitions
    .equ RuinsHouse_BlockColTR, SceneMap_ForegroundMetatileDefinitions+0x0620
    .equ RuinsHouse_BlockColBL, SceneMap_ForegroundMetatileDefinitions+0x0640
    .equ RuinsHouse_BlockColBM, SceneMap_ForegroundMetatileDefinitions+0x0660
    .equ RuinsHouse_BlockColBR, SceneMap_ForegroundMetatileDefinitions+0x0680
    .equ RuinsHouse_BlockColBytes, 0x0008
    .equ RuinsHouse_BlockRowBytes, 0x0200

/*
 * @input A5.l house; aligned phase $00..$24, variant $00/$02/$04/$06
 * @trash D0 D1 D2 D3 A0 A1
 * @effect stages foreground map/DMA updates, shakes camera, configures or emits
 *         D400 children; falling-child helper may queue sound CE
 * @note A5/SP preserved; no public CCR or direct ports. Seed WORD wraps before
 *       every dispatch without advancing PRNG. Wide vitality is a countdown,
 *       not an installed damage target. Aftermath has no private expiry.
 *       Allocators retain slots; partial writes and overlapping visual reads
 *       below are intentional preservation of native behavior. Queue capacity
 *       and table bounds rely on the stage/engine caller domain.
 * @evidence Confirmed
 * @note not inputs: D1 - every configured offset mask is below $100 ($7, $3, $0), so AND clears the caller's upper byte
 */
AncientRuinsDestructibleHouse_Update:
    subq.w  #0x1, RuinsHouse_FlipSeed(a5)
    move.w  RandomState.w, d0
    add.w  d0, RuinsHouse_FlipSeed(a5)
    movea.w  RuinsHouse_Phase(a5), a0
    movea.l  AncientRuinsDestructibleHouse_LifecycleTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Ten longword lifecycle targets indexed by RuinsHouse_Phase.
 */

AncientRuinsDestructibleHouse_LifecycleTable:
    .4byte  AncientRuinsDestructibleHouse_Initialize
    .4byte  AncientRuinsDestructibleHouse_EvaluateInitialDamage
    .4byte  AncientRuinsDestructibleHouse_EvaluateAfterFirstMapUpdate
    .4byte  AncientRuinsDestructibleHouse_EvaluateAfterSecondMapUpdate
    .4byte  AncientRuinsDestructibleHouse_InitializeFallingEmitter
    .4byte  AncientRuinsDestructibleHouse_RunFallingEmitter
    .4byte  AncientRuinsDestructibleHouse_InitializeAftermathEmitter
    .4byte  AncientRuinsDestructibleHouse_RunConfiguredEmitter
    .4byte  AncientRuinsDestructibleHouse_InitializeWideHouseCollapseEmitter
    .4byte  AncientRuinsDestructibleHouse_RunWideHouseCollapseEmitter

/*
 * Standard houses install a damage hitbox. Wide setup retains membership and
 * bounds: its native cleared fixed slot has neither, and vitality counts time.
 */
AncientRuinsDestructibleHouse_Initialize:
    move.w  #RuinsHouse_RenderState, recRenderState(a5)
    cmpi.w  #AncientRuinsHouseVariant_WideHouse, RuinsHouse_Variant(a5)
    beq.opt  AncientRuinsDestructibleHouse_InitializeWideHouseVariant
    addq.w  #RuinsHouse_PhaseStep, RuinsHouse_Phase(a5)
    move.w  #RuinsHouse_InitVitality, recVitality(a5)
    move.l  #RuinsHouse_Bounds, recPrimaryBoundsLocalTop(a5)
    move.b  #RuinsHouse_CollMask, recCollisionMembership(a5)
    rts
AncientRuinsDestructibleHouse_InitializeWideHouseVariant:
    move.w  #RuinsHouse_PhaseWideInit, RuinsHouse_Phase(a5)
    move.w  #RuinsHouse_WideDelay, RuinsHouse_WideCountdown(a5)
    rts

AncientRuinsDestructibleHouse_EvaluateInitialDamage:
    move.w  recVitality(a5), d0
    bpl.opt  AncientRuinsDestructibleHouse_SelectInitialDamageMap
    bra.w  AncientRuinsDestructibleHouse_BeginStandardCollapse
AncientRuinsDestructibleHouse_SelectInitialDamageMap:
    cmpi.w  #RuinsHouse_Dmg1Threshold, d0
    bpl.w  AncientRuinsDestructibleHouse_UpdateSharedEmitter
    cmpi.w  #RuinsHouse_Dmg2Threshold, d0
    bpl.w  AncientRuinsDestructibleHouse_QueueFirstDamageMapUpdate
    bra.w  AncientRuinsDestructibleHouse_QueueSecondDamageMapUpdate
AncientRuinsDestructibleHouse_EvaluateAfterFirstMapUpdate:
    move.w  recVitality(a5), d0
    bpl.opt  AncientRuinsDestructibleHouse_SelectSecondDamageMap
    bra.w  AncientRuinsDestructibleHouse_BeginStandardCollapse
AncientRuinsDestructibleHouse_SelectSecondDamageMap:
    cmpi.w  #RuinsHouse_Dmg2Threshold, d0
    bpl.w  AncientRuinsDestructibleHouse_UpdateSharedEmitter
    bra.w  AncientRuinsDestructibleHouse_QueueSecondDamageMapUpdate
AncientRuinsDestructibleHouse_EvaluateAfterSecondMapUpdate:
    move.w  recVitality(a5), d0
    bpl.w  AncientRuinsDestructibleHouse_UpdateSharedEmitter
    bra.w  AncientRuinsDestructibleHouse_BeginStandardCollapse

AncientRuinsDestructibleHouse_InitializeFallingEmitter:
    addq.w  #RuinsHouse_PhaseStep, RuinsHouse_Phase(a5)
    move.w  #0x2, RandomEmitter_SpawnInterval(a5)
    move.w  #0x1F, RandomEmitter_OffsetMaskX(a5)
    move.w  #0x7, RandomEmitter_OffsetMaskY(a5)
    move.w  #RuinsHouse_FallDelay, RuinsHouse_PhaseTimer(a5)
    move.l  #AppearanceScript_SparkPal0Fade, RandomEmitter_AppearanceScript(a5)
    move.w  #RuinsHouse_FallChildType, RandomEmitter_ChildSelector(a5)
    move.w  #0x0, RandomEmitter_SpawnCooldown(a5)
    rts

AncientRuinsDestructibleHouse_RunFallingEmitter:
    move.w  #RuinsHouse_FallShake, ScreenShakeXCountdown.w
    subq.w  #0x1, RuinsHouse_PhaseTimer(a5)
    bpl.opt  AncientRuinsDestructibleHouse_UpdateFallingEmitter
    addq.w  #RuinsHouse_PhaseStep, RuinsHouse_Phase(a5)
    rts
AncientRuinsDestructibleHouse_UpdateFallingEmitter:
    jsr  RandomFallingEmitter_SpawnConfiguredRecord.l
    move.w  SceneFrameCounter.w, d0
    andi.w  #RuinsHouse_FragFrameMask, d0
    bne.opt  AncientRuinsDestructibleHouse_ReturnFromFallingEmitter
/* Extra fragment writes only the Y integer motion word; old fractions survive. */
    jsr  FindFreeRecord_D400.l
    bne.opt  AncientRuinsDestructibleHouse_ReturnFromFallingEmitter
    move.w  #RuinsHouse_VisChildType, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, RuinsHouse_ChildScript(a0)
    move.b  RandomState.w, d0
    andi.w  #0x7, d0
    add.w  recScreenX(a5), d0
    subq.w  #0x4, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  #0xFFFC, recMotionY(a0)
AncientRuinsDestructibleHouse_ReturnFromFallingEmitter:
    rts

/* Persistent aftermath: configured-child cooldown only, no house lifetime. */
AncientRuinsDestructibleHouse_InitializeAftermathEmitter:
    addq.w  #RuinsHouse_PhaseStep, RuinsHouse_Phase(a5)
    move.w  #0x4, RandomEmitter_SpawnInterval(a5)
    move.w  #0xF, RandomEmitter_OffsetMaskX(a5)
    move.w  #0x0, RandomEmitter_OffsetMaskY(a5)
    move.w  #0x1, RandomEmitter_VelocityX(a5)
    move.w  #0xFFFE, RandomEmitter_VelocityY(a5)
    move.l  #AppearanceScript_SmokePuffPal3Large, RandomEmitter_AppearanceScript(a5)
    move.w  #RuinsHouse_VisChildType, RandomEmitter_ChildSelector(a5)
    move.w  #0x0, RandomEmitter_SpawnCooldown(a5)
    rts

AncientRuinsDestructibleHouse_RunWideHouseCollapseEmitter:
    move.w  #RuinsHouse_ImpactShake, ScreenShakeXCountdown.w
    move.w  SceneFrameCounter.w, d0
    andi.w  #RuinsHouse_ImpactMask, d0
    bne.opt  AncientRuinsDestructibleHouse_UpdateWideHouseCollapseEmitter
/*
 * During the wide-house collapse, allocate the shared gravity-bounce effect
 * at the lower-left impact position.
 */
    jsr  FindFreeRecord_D400.l
    bne.opt  AncientRuinsDestructibleHouse_UpdateWideHouseCollapseEmitter
    move.w  #RuinsHouse_ImpactType, recType(a0)
    move.w  #BannerImpactEffectVariant_GravityBounce, RuinsHouse_Variant(a0)
    move.w  #RuinsHouse_PhaseInit, RuinsHouse_Phase(a0)
    move.w  recScreenX(a5), d0
    subi.w  #0x10, d0
    move.w  d0, recScreenX(a0)
    move.w  recScreenY(a5), d0
    addi.w  #0x1A, d0
    move.w  d0, recScreenY(a0)
AncientRuinsDestructibleHouse_UpdateWideHouseCollapseEmitter:
    subq.w  #0x1, RuinsHouse_WideCountdown(a5)
    bpl.opt  AncientRuinsDestructibleHouse_RunConfiguredEmitter
    subi.w  #0x10, recScreenX(a5)
    addi.w  #0x18, recScreenY(a5)
    bra.w  AncientRuinsDestructibleHouse_BeginWideHouseCollapse
AncientRuinsDestructibleHouse_RunConfiguredEmitter:
    jmp  RandomEmitter_SpawnConfiguredRecord.l

AncientRuinsDestructibleHouse_InitializeWideHouseCollapseEmitter:
    addq.w  #RuinsHouse_PhaseStep, RuinsHouse_Phase(a5)
    move.w  #0x5, RandomEmitter_SpawnInterval(a5)
    move.w  #0x7, RandomEmitter_OffsetMaskX(a5)
    move.w  #0x3, RandomEmitter_OffsetMaskY(a5)
    move.w  #0x1, RandomEmitter_VelocityX(a5)
    move.w  #0xFFFE, RandomEmitter_VelocityY(a5)
    move.l  #AppearanceScript_BurstPal0, RandomEmitter_AppearanceScript(a5)
    move.w  #RuinsHouse_VisChildType, RandomEmitter_ChildSelector(a5)
    move.w  #0x0, RandomEmitter_SpawnCooldown(a5)
    rts

/*
 * Damage phases only: pre-test cooldown, then contact gate. Reload/shake happen
 * even on allocation failure; a load of three allows another attempt five
 * calls later. Negative cooldown waits indefinitely for list-2 subject contact.
 */
AncientRuinsDestructibleHouse_UpdateSharedEmitter:
    move.w  RuinsHouse_ChildTimer(a5), d0
    bmi.opt  AncientRuinsDestructibleHouse_TrySpawnCollisionChild
    subq.w  #0x1, RuinsHouse_ChildTimer(a5)
    rts
AncientRuinsDestructibleHouse_TrySpawnCollisionChild:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  AncientRuinsDestructibleHouse_ReturnFromSharedEmitter
    move.w  #RuinsHouse_DebrisDelay, RuinsHouse_ChildTimer(a5)
    move.w  #RuinsHouse_ImpactShake, ScreenShakeXCountdown.w
    jsr  FindFreeRecord_D400.l
    bne.opt  AncientRuinsDestructibleHouse_ReturnFromSharedEmitter
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  RandomState.w, d1
    asr.w  #0x2, d1
    andi.w  #0x7, d1
    move.w  recScreenY(a5), d0
    subi.w  #0x20, d0
    sub.w  d1, d0
    move.w  d0, recScreenY(a0)
    move.w  #ObjectSelector_FlashingGravityEffect, recType(a0)
    move.w  #RuinsHouse_DebrisRender, recRenderState(a0)
    move.w  #RuinsHouse_DebrisLife, FlashingGravityEffect_Lifetime(a0)
    move.w  #RuinsHouse_DebrisFlash, FlashingGravityEffect_FlashMask(a0)
    bra.opt  AncientRuinsDestructibleHouse_ConfigureSpawnedChild
AncientRuinsDestructibleHouse_ReturnFromSharedEmitter:
    rts
AncientRuinsDestructibleHouse_ConfigureSpawnedChild:
    move.b  RandomState_Byte2.w, d0
    andi.w  #0x2, d0
    movea.l  #AncientRuinsDestructibleHouse_ChildVisualConstants, a1
    move.w  (a1, d0.w), recTileAttributes(a0)
    movea.l  #AncientRuinsDestructibleHouse_ChildSpritePayloads, a1
    move.l  (a1, d0.w), recRenderPayload(a0)
    movea.l  #AncientRuinsDestructibleHouse_ChildSpriteOffsets, a1
    move.l  (a1, d0.w), recSingleSpriteOffsets(a0)
    move.w  RuinsHouse_FlipSeed(a5), d0
    andi.w  #RuinsHouse_TileFlipMask, d0
    or.w  d0, recTileAttributes(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x4, d0
    move.w  d0, recMotionY(a0)
    move.w  RandomState.w, recMotionXFraction(a0)
    move.b  RandomState_Byte2.w, d0
    bpl.opt  AncientRuinsDestructibleHouse_SetPositiveChildMotionX
    andi.w  #0x3, d0
    eori.w  #0xFFFF, d0
    move.w  d0, recMotionX(a0)
    rts
AncientRuinsDestructibleHouse_SetPositiveChildMotionX:
    andi.w  #0x3, d0
    move.w  d0, recMotionX(a0)
    rts

/*
 * WORD attributes and overlapping LONG payload/offset views, indexed 0 or 2.
 * Offset LONG at index 2 includes the next instruction word $3B7C and writes
 * the child's +$0C timer as well as sprite offsets. Do not pad/normalize it.
 */

AncientRuinsDestructibleHouse_ChildVisualConstants:
    .2byte  0x21FD,0x21FF
AncientRuinsDestructibleHouse_ChildSpritePayloads:
    .2byte  0x0400,0x0000
AncientRuinsDestructibleHouse_ChildSpriteOffsets:
    .2byte  0xF8FC,0xFCFC

AncientRuinsDestructibleHouse_QueueFirstDamageMapUpdate:
    move.w  #RuinsHouse_PhaseDamage1, RuinsHouse_Phase(a5)
    movea.l  #AncientRuinsDestructibleHouse_ForegroundVramDestinationByVariant, a0
    move.w  RuinsHouse_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.l  #RuinsHouse_BlockDmgTop, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockDmg1R, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
AncientRuinsDestructibleHouse_QueueSecondDamageMapUpdate:
    move.w  #RuinsHouse_PhaseDamage2, RuinsHouse_Phase(a5)
    movea.l  #AncientRuinsDestructibleHouse_ForegroundVramDestinationByVariant, a0
    move.w  RuinsHouse_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.l  #RuinsHouse_BlockDmgTop, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockDmg2Mid, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockDmg2R, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts

AncientRuinsDestructibleHouse_BeginWideHouseCollapse:
    move.w  #RuinsHouse_PhaseAfterInit, RuinsHouse_Phase(a5)
    bra.opt  AncientRuinsDestructibleHouse_QueueCollapsedMapUpdate
AncientRuinsDestructibleHouse_BeginStandardCollapse:
    move.w  #RuinsHouse_PhaseFallInit, RuinsHouse_Phase(a5)
    move.w  #RuinsHouse_CollapseShake, ScreenShakeXCountdown.w
AncientRuinsDestructibleHouse_QueueCollapsedMapUpdate:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    movea.l  #AncientRuinsDestructibleHouse_ForegroundVramDestinationByVariant, a0
    move.w  RuinsHouse_Variant(a5), d0
    move.w  (a0, d0.w), d1
    move.l  #RuinsHouse_BlockColTL, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockColTM, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockColTR, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    addi.w  #RuinsHouse_BlockRowBytes, d1
    move.l  #RuinsHouse_BlockColBR, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    subq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockColBM, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    subq.w  #RuinsHouse_BlockColBytes, d1
    move.l  #RuinsHouse_BlockColBL, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts

/*
 * Foreground VRAM/map destinations indexed by confirmed house variants
 * $00/$02/$04/$06. VdpDmaQueue_Append4x4BlockWithShadow mirrors every update
 * into the expanded foreground tile map as well as the VDP queue.
 */

AncientRuinsDestructibleHouse_ForegroundVramDestinationByVariant:
    .2byte  0xC458,0xC258,0xC050,0xC458
