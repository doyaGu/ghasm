/* MODULE OWNERSHIP */
/* @module child_formation_landing_controller $058B3A $058CCC */
/* @region m68k_code child_formation_landing_controller_update $058B3A $058B56 */
/* @region pointer_table child_formation_landing_controller_lifecycle_table $058B56 $058B62 */
/* @region m68k_code child_formation_landing_controller_initialization_and_spawn $058B62 $058C24 */
/* @region m68k_code child_formation_landing_controller_landing_wait $058C24 $058C4C */
/* @region m68k_code child_formation_landing_controller_gravity_landing $058C4C $058C8A */
/* @region m68k_code object_record_mark_for_retirement $058C8A $058C92 */
/* @region m68k_code child_formation_landing_controller_defeat_conversion $058C92 $058CCC */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SharedRecordUpdate_ReturnWithoutTransition $0584AC */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpawnRisingDropVariant $05861C */
/* END MODULE OWNERSHIP */
/*
 * Stage 5 solid landing stack: a placed leader may allocate a column of
 * independent records, then each settles when support returns or Y reaches
 * the roadway. Defeat converts a record to the shared burst and may release
 * a variant-$0A drop. The single-sprite body has no confirmed character name.
 */

    .section .rom.child_formation_landing_controller,"ax",@progbits

    .global ChildFormationLandingController_Update
    .global ObjectRecord_MarkForRetirement

    .extern AwardScore
    .extern SoundCommandQueue_Enqueue
    .extern FindFreeRecord_D400
    .extern SharedRecordUpdate_ReturnWithoutTransition
    .extern SpawnRisingDropVariant

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/child_formation_landing_parameters.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ ChildLand_Phase, recState
    .equ ChildLand_Profile, recObjectParameter
    .equ ChildLand_ProfileHi, recObjectParameter
    /* Word enabled flag is installed here and consumed through its low byte. */
    .equ ChildLand_DropEnabled, 0x58
    .equ ChildLand_DropFlags, ChildLand_DropEnabled+1
    .equ ChildLand_PhaseInit, 0x00
    .equ ChildLand_PhaseSupp, 0x04
    .equ ChildLand_PhaseFall, 0x08
    .equ ChildLand_PhaseStep, RecordHandlerEntrySize
    .equ ChildLand_RetireX, 0x80
    .equ ChildLand_FloorY, 0x144
    .equ ChildLand_LeaderShiftX, 0x40
    .equ ChildLand_TightStepX, 0x10
    .equ ChildLand_StepY, 0x18
    .equ ChildLand_InitVitality, 0x27F
    .equ ChildLand_GravityStep, 0x3C00
    .equ ChildLand_DefeatScore, 0x1993
    .equ ChildLand_LandSound, 0xD0
    .equ ChildLand_ShakeFrames, 0x8
    .equ ChildLand_InitRender, RecControl_RenderEnabled | RecControl_ApplyMotionY | RecControl_CameraLinked
    .equ ChildLand_TileAttr, 0x280|VDP_TilePalette1
    .equ ChildLand_CollMask, (1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList5Bit)
    .equ ChildLand_Bounds, RecBounds(-12, 12, -16, 16)
    .equ ChildLand_BasePrio, 0xA4
    .equ ChildLand_PrioStep, 0x4
    .equ ChildLand_DropBit, 0
    .equ ChildLand_DropOff, 0
    .equ ChildLand_DropOn, 1
    .equ ChildLand_DropVariant, 0xA
    .equ ChildLand_DefeatOffY, 0x10
    .equ ChildLand_DefeatOffX, 0x6

/*
 * Boundary retirement precedes vitality and phase, including on first entry.
 * Children are not linked: each has its own support, vitality and defeat path.
 * @input A5.l record; phase $00/$04/$08, positioned with nonnegative vitality
 *         for construction, plus the spawn profile
 * @trash D0 D1 D2 D3 D7 A0 A1
 * @effect stamps one body, optionally births D400 children; updates Y motion,
 *         queues landing sound/shake, credits defeat BCD score and converts A5
 *         to $02F4; optional defeat drop uses C800. No direct hardware writes.
 * @note A5 and SP preserved; no public CCR. Allocated children retain phase,
 *       vitality, fractions and motion until their own constructor runs.
 */
ChildFormationLandingController_Update:
    cmpi.w  #ChildLand_RetireX, recScreenX(a5)
    bmi.w  ObjectRecord_MarkForRetirement
    tst.w  recVitality(a5)
    bmi.w  ChildFormationLandingController_BeginDefeatBurst
    movea.w  ChildLand_Phase(a5), a0
    movea.l  ChildFormationLandingController_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * $00 constructs; $04 holds while supported; $08 falls until support or floor.
 */

ChildFormationLandingController_LifecyclePhaseTable:
    .4byte  ChildFormationLandingController_InitializeAndSpawnChildren /* phase $00 */
    .4byte  ChildFormationLandingController_UpdateSupported /* phase $04 */
    .4byte  ChildFormationLandingController_UpdateFalling /* phase $08 */

/*
 * Decode the spawn-profile word, stamp this record, and optionally allocate
 * child records that use the same selector with SuppressChildSpawn set. $0F00
 * is a 4x4 single-sprite size/link word, not a packed-mapping pointer. Drop
 * eligibility does not change the sprite. Sign-set profiles return before
 * assigning leader Y/priority or applying the horizontal shift.
 */
ChildFormationLandingController_InitializeAndSpawnChildren:
    addq.w  #ChildLand_PhaseStep, ChildLand_Phase(a5)
    move.w  #ChildLand_InitRender, recRenderState(a5)
    move.w  #ChildLand_TileAttr, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.b  #ChildLand_CollMask, recCollisionMembership(a5)
    move.l  #ChildLand_Bounds, recSecondaryBoundsLocalTop(a5)
    move.l  #ChildLand_Bounds, recPrimaryBoundsLocalTop(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.w  #ChildLand_InitVitality, recVitality(a5)
    move.w  #ChildLand_DropOff, ChildLand_DropEnabled(a5)
    bclr  #ChildFormationLandingFlag_DefeatDropHighByteBit, ChildLand_ProfileHi(a5)
    beq.opt  ChildFormationLandingController_PrepareChildRecordSpawn
    move.w  #ChildLand_DropOn, ChildLand_DropEnabled(a5)
ChildFormationLandingController_PrepareChildRecordSpawn:
    move.w  ChildLand_Profile(a5), d7
    bmi.opt  ChildFormationLandingController_InitializationComplete
    bclr  #ChildFormationLandingFlag_ShiftLeaderXBit, d7
    beq.opt  ChildFormationLandingController_ConfigureChildSpawn
    addi.w  #ChildLand_LeaderShiftX, recScreenX(a5)
ChildFormationLandingController_ConfigureChildSpawn:
    move.b  #ChildLand_BasePrio, recRenderPriorityBucket(a5)
    move.b  #ChildLand_BasePrio, d2
    move.w  #ChildLand_FloorY, recScreenY(a5)
    move.w  recScreenY(a5), d1
    move.w  recScreenX(a5), d3
ChildFormationLandingController_SpawnChildRecords:
    jsr  FindFreeRecord_D400.l
    bne.opt  ChildFormationLandingController_InitializationComplete
    move.w  #ObjectSelector_ChildFormationLandingController, recType(a0)
    btst  #ChildFormationLandingFlag_TightSpacingHighByteBit, ChildLand_ProfileHi(a5)
    beq.opt  ChildFormationLandingController_StoreChildPosition
    subi.w  #ChildLand_TightStepX, d3
ChildFormationLandingController_StoreChildPosition:
    move.w  d3, recScreenX(a0)
    subi.w  #ChildLand_StepY, d1
    move.w  d1, recScreenY(a0)
    subq.w  #ChildLand_PrioStep, d2
    move.b  d2, recRenderPriorityBucket(a0)
    move.w  #ChildFormationLandingProfile_LeaderOnly, ChildLand_Profile(a0)
    dbra  d7, ChildFormationLandingController_SpawnChildRecords
    move.w  #ChildFormationLandingProfile_LeaderOnlyWithDefeatDrop, ChildLand_Profile(a0)
ChildFormationLandingController_InitializationComplete:
    rts

/* Target-bottom contact is the supporting record/subject underneath this
 * stack member, not the subject's ordinary on-ground bit. WORD floor clamps
 * preserve the fraction and, in this phase, the old vertical motion too. */
ChildFormationLandingController_UpdateSupported:
    cmpi.w  #ChildLand_FloorY, recScreenY(a5)
    bpl.opt  ChildFormationLandingController_ClampToLandingSurface
    btst  #SolidContact_TargetBottomBit, recSolidContactFlags(a5)
    bne.opt  ChildFormationLandingController_AwaitLandingContact
    addq.w  #ChildLand_PhaseStep, ChildLand_Phase(a5)
ChildFormationLandingController_AwaitLandingContact:
    rts
ChildFormationLandingController_ClampToLandingSurface:
    move.w  #ChildLand_FloorY, recScreenY(a5)
    move.b  #ChildLand_BasePrio, recRenderPriorityBucket(a5)
    rts

ChildFormationLandingController_UpdateFalling:
    addi.l  #ChildLand_GravityStep, recMotionY(a5)
    btst  #SolidContact_TargetBottomBit, recSolidContactFlags(a5)
    bne.opt  ChildFormationLandingController_CompleteLanding
    cmpi.w  #ChildLand_FloorY, recScreenY(a5)
    bmi.w  SharedRecordUpdate_ReturnWithoutTransition
    move.w  #ChildLand_FloorY, recScreenY(a5)
ChildFormationLandingController_CompleteLanding:
    subq.w  #ChildLand_PhaseStep, ChildLand_Phase(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #ChildLand_ShakeFrames, ScreenShakeXCountdown.w
    move.b  #ChildLand_LandSound, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Mark the active object for retirement by the shared object/render pass.
 * Does not clear the selector/record or retire any child; the scheduler clears
 * the base record after this handler returns.
 * @input A5.l active object record
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect replaces recRenderState with RecControl_Retire
 * @note All GP registers, X and SP preserved; NZVC=0 from the WORD store.
 * @evidence Confirmed
 */
ObjectRecord_MarkForRetirement:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

/* The optional drop samples the already-adjusted integer position. A5's
 * burst setup runs on its next dispatch; it owns the later sound and waves. */
ChildFormationLandingController_BeginDefeatBurst:
    move.l  #ChildLand_DefeatScore, d0
    jsr  AwardScore.l
    move.w  #ChildLand_ShakeFrames, ScreenShakeXCountdown.w
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
/*
 * Convert this record in place to ObjectSelector_SevenChildBurstSetup.
 */
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a5)
    move.w  #ChildLand_PhaseInit, ChildLand_Phase(a5)
    addi.w  #ChildLand_DefeatOffY, recScreenY(a5)
    subq.w  #ChildLand_DefeatOffX, recScreenX(a5)
    moveq  #ChildLand_DropVariant, d7
    btst  #ChildLand_DropBit, ChildLand_DropFlags(a5)
    bne.w  SpawnRisingDropVariant
    rts
