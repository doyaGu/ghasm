/* MODULE OWNERSHIP */
/* @module stage5_barrel_objects $0588C2 $058B3A */
/* @region m68k_code stage5_exploding_barrel_update $0588C2 $058934 */
/* @region m68k_code stage5_barrel_disguise_soldier_dispatch $058934 $05895E */
/* @region pointer_table stage5_barrel_disguise_soldier_phase_table $05895E $058976 */
/* @region m68k_code stage5_barrel_disguise_soldier_phase_handlers $058976 $058AA4 */
/* @region m68k_code stage5_exploding_barrel_blast $058AA4 $058B3A */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external CosineTable $0297FC */
/* @external ObjectRecord_MarkForRetirement $058C8A */
/* @external Stage5Barrel_Frame $0E2AB6 */
/* @external PackedSpriteAnimation_PackedBankA_44 $0DF2D0 */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external ConfiguredRadialChildEmitter_EmitChildren $057E46 */
/* END MODULE OWNERSHIP */
/*
 * Stage 5 places destructible explosive barrels throughout the advance. A
 * second selector pairs a Soldier record with a fixed barrel-shell record:
 * the shell rises to expose the walking Soldier, then drops while he waits.
 *
 * Both objects use the same packed barrel frame. Word $48 is a blast lifetime
 * in the destructible barrel and an action timer in the disguised Soldier.
 */

    .section .rom.stage5_barrel_objects,"ax",@progbits

    .global Stage5ExplodingBarrel_Update
    .global Stage5BarrelDisguiseSoldier_Update

    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .extern AppearanceScript_BurstPal0Flicker
    .extern Stage5Barrel_Frame
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PackedSpriteAnimation_PackedBankA_44
    .extern ConfiguredRadialChildEmitter_EmitChildren
    .extern ObjectRecord_MarkForRetirement

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"

    .equ Stage5ExplodingBarrel_LifecyclePhase, recState
    .equ Stage5BarrelDisguiseSoldier_LifecyclePhase, recState
    .equ Stage5BarrelDisguiseSoldier_BarrelYOffset, 0x4A
    .equ Stage5ExplodingBarrel_BlastLifetime, recAngle
    .equ Stage5BarrelDisguiseSoldier_ActionTimer, recAngle

    .equ Stage5ExplodingBarrel_PhaseInitialize, 0x00
    .equ Stage5ExplodingBarrel_PhaseActive, 0x04
    .equ Stage5ExplodingBarrel_PhaseBlast, 0x08
    .equ Stage5ExplodingBarrel_PhaseStep, RecordHandlerEntrySize
    .equ Stage5ExplodingBarrel_LeftRetireBoundaryX, 0x0080
    .equ Stage5ExplodingBarrel_InitialVitality, 0x50
    .equ Stage5ExplodingBarrel_RenderState, RecControl_RenderEnabled | RecControl_PackedMapping | RecControl_CameraLinked

    .equ BarrelSold_Phase_Init, 0x00
    .equ BarrelSold_Phase_Entry, 0x04
    .equ Stage5BarrelDisguiseSoldier_PhaseRaiseBarrel, 0x08
    .equ BarrelSold_Phase_Walk, 0x0C
    .equ Stage5BarrelDisguiseSoldier_PhaseLowerBarrel, 0x10
    .equ BarrelSold_Phase_Hide, 0x14
    .equ Stage5BarrelDisguiseSoldier_PhaseStep, RecordHandlerEntrySize
    .equ BarrelSold_RetireLeftX, 0x0070
    .equ Stage5BarrelDisguiseSoldier_RightEdgeEntryX, 0x014E
    .equ BarrelSold_RaisedOffY, 0xFFEE
    .equ BarrelSold_HiddenOffY, 0xFFFC
    .equ Stage5BarrelDisguiseSoldier_StartY, 0x140
    .equ Stage5BarrelDisguiseSoldier_BarrelXInset, 0x4
    .equ Stage5BarrelDisguiseSoldier_WalkMotionX, 0xFFFEC000
    .equ Stage5BarrelDisguiseSoldier_WalkFrames, 0x60
    .equ BarrelSold_HideFrames, 0x100
    .equ Stage5BarrelDisguiseSoldier_RenderState, RecControl_RenderEnabled | RecControl_PackedMapping | RecControl_TimedMapping | RecControl_ApplyMotionX | RecControl_CameraLinked
    .equ Stage5BarrelDisguiseSoldier_TileAttributes, 0x300|VDP_TileHFlip
    .equ Stage5BarrelDisguiseSoldier_RenderPriority, 0xB0
    .equ Stage5BarrelShell_RenderState, RecControl_RenderEnabled | RecControl_PackedMapping

    /* Scene-local $60-byte slot owned by this pair while Stage 5 is active. */
    .equ Stage5BarrelDisguiseSoldier_BarrelRecord, ObjectPoolDE80Start+0x120
    .equ BarrelSold_BarrelRender, Stage5BarrelDisguiseSoldier_BarrelRecord+recRenderState

    .equ Stage5Barrel_TileAttributes, 0x280
    .equ Stage5Barrel_CollisionMembership, (1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList5Bit)
    .equ Stage5Barrel_SecondaryBounds, RecBounds(-20, 8, -24, 24)
    .equ Stage5ExplodingBarrel_PrimaryBounds, RecBounds(-20, 16, -28, 28)
    .equ Stage5BarrelShell_PrimaryBounds, RecBounds(-20, 16, -16, 16)
    .equ Stage5Barrel_SolidSideMask, 0x8D
    .equ Stage5Barrel_RenderPriority, 0xA4

    .equ Stage5ExplodingBarrel_BlastSoundCommand, 0xC5
    .equ Stage5ExplodingBarrel_BlastScreenShakeFrames, 0x10
    .equ Stage5ExplodingBarrel_BlastLifetimeFrames, 0x3
    .equ Stage5ExplodingBarrel_BlastContactDamage, 0x168
    .equ ExpBarrel_BlastMemb, (1<<CollisionList1Bit)
    .equ Stage5ExplodingBarrel_BlastCollisionPolicy, 0x20
    .equ Stage5ExplodingBarrel_BlastBounds, RecBounds(-120, 120, -120, 120)
    .equ Stage5ExplodingBarrel_Burst0_Angle, 0x0
    .equ Stage5ExplodingBarrel_Burst0_AngleStep, 0x1E0
    .equ Stage5ExplodingBarrel_Burst0_VelocityScale, 0x18
    .equ Stage5ExplodingBarrel_Burst0_LastChildIndex, 0x8
    .equ Stage5ExplodingBarrel_Burst1_Angle, 0x1F0
    .equ Stage5ExplodingBarrel_Burst1_VelocityScale, 0x10
    .equ Stage5ExplodingBarrel_Burst1_LastChildIndex, 0x7
    .equ Stage5ExplodingBarrel_Burst2_Angle, 0x0
    .equ Stage5ExplodingBarrel_Burst2_AngleStep, 0x1C0
    .equ Stage5ExplodingBarrel_Burst2_VelocityScale, 0x8
    .equ Stage5ExplodingBarrel_Burst2_LastChildIndex, 0x4

    .equ BarrelSoldAnim_Hidden, PackedSpriteAnimation_PackedBankA_59
    .equ Stage5BarrelDisguiseSoldier_WalkAnimation, PackedSpriteAnimation_PackedBankA_44
    .equ ExpBarrel_FragScript, AppearanceScript_BurstPal0Flicker

/*
 * @input A5.l Stage 5 exploding-barrel record
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2
 * @effect stamps a solid barrel; negative vitality installs a three-tick
 *         damaging blast, queues sound C5 and shake, and attempts 9/8/5 radial
 *         children, including D400 reclaim. No score, DMA or direct ports.
 * @note Phases $00/$04/$08; A5/SP preserved, CCR path-dependent. Initializer
 *       returns before boundary/vitality checks. Blast ignores X and vitality.
 *       Nonzero phases other than $08 take the active path, not a table guard.
 * @evidence Confirmed
 */
Stage5ExplodingBarrel_Update:
    tst.w  Stage5ExplodingBarrel_LifecyclePhase(a5)
    bne.opt  Stage5ExplodingBarrel_UpdateActive
    addq.w  #Stage5ExplodingBarrel_PhaseStep, Stage5ExplodingBarrel_LifecyclePhase(a5)
    move.w  #Stage5ExplodingBarrel_RenderState, recRenderState(a5)
    move.w  #Stage5Barrel_TileAttributes, recTileAttributes(a5)
    move.l  #Stage5Barrel_Frame, recMappingFrame(a5)
    move.b  #Stage5Barrel_CollisionMembership, recCollisionMembership(a5)
    move.l  #Stage5Barrel_SecondaryBounds, recSecondaryBoundsLocalTop(a5)
    move.l  #Stage5ExplodingBarrel_PrimaryBounds, recPrimaryBoundsLocalTop(a5)
    move.b  #Stage5Barrel_SolidSideMask, recSolidSideMask(a5)
    move.b  #Stage5Barrel_RenderPriority, recRenderPriorityBucket(a5)
    move.w  #Stage5ExplodingBarrel_InitialVitality, recVitality(a5)
    rts
/*
 * BeginBlast publishes collision, followed by three more surviving calls
 * (timer 2, 1, 0). The fourth subsequent call retires at -1 before publication.
 * Collision precedes handlers in the NEXT pipeline, giving four blast passes.
 * Boundary removal wins over a defeated active barrel's blast.
 */
Stage5ExplodingBarrel_UpdateActive:
    cmpi.w  #Stage5ExplodingBarrel_PhaseBlast, Stage5ExplodingBarrel_LifecyclePhase(a5)
    beq.opt  Stage5ExplodingBarrel_UpdateBlast
    cmpi.w  #Stage5ExplodingBarrel_LeftRetireBoundaryX, recScreenX(a5)
    bmi.w  ObjectRecord_MarkForRetirement
    tst.w  recVitality(a5)
    bmi.w  Stage5ExplodingBarrel_BeginBlast
    rts
Stage5ExplodingBarrel_UpdateBlast:
    subq.w  #0x1, Stage5ExplodingBarrel_BlastLifetime(a5)
    bmi.w  ObjectRecord_MarkForRetirement
    rts

/*
 * @input A5.l barrel-disguise Soldier record; $FFFFDFA0 is its barrel shell
 * @trash D0 A0
 * @effect stamps the Soldier and fixed passive shell without allocating or
 *         clearing DFA0; updates shell pose/motion, loops exposed/concealed
 *         walking and retires both by replacing their render controls
 * @note Phases $00..$14 in steps of four. A5/SP preserved, no public CCR or
 *       vitality/score/drop route. Initialization retains old motion, mapping
 *       timer, fractions and shell phase/policy/vitality. No queues or ports.
 * @evidence Confirmed
 */
Stage5BarrelDisguiseSoldier_Update:
    tst.w  Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
    beq.opt  Stage5BarrelDisguiseSoldier_DispatchLifecyclePhase
    cmpi.w  #BarrelSold_RetireLeftX, recScreenX(a5)
    bpl.opt  Stage5BarrelDisguiseSoldier_DispatchLifecyclePhase
Stage5BarrelDisguiseSoldier_RetirePair:
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #RecControl_Retire, BarrelSold_BarrelRender.w
    rts
Stage5BarrelDisguiseSoldier_DispatchLifecyclePhase:
    movea.w  Stage5BarrelDisguiseSoldier_LifecyclePhase(a5), a0
    movea.l  Stage5BarrelDisguiseSoldier_PhaseTable(pc, a0.w), a0
    jmp  (a0)

Stage5BarrelDisguiseSoldier_PhaseTable:
    .4byte  Stage5BarrelDisguiseSoldier_InitializePair /* $00 */
    .4byte  Stage5BarrelDisguiseSoldier_WaitForRightEdgeEntry /* $04 */
    .4byte  Stage5BarrelDisguiseSoldier_RaiseBarrel /* $08 */
    .4byte  Stage5BarrelDisguiseSoldier_WalkLeftExposed /* $0C */
    .4byte  Stage5BarrelDisguiseSoldier_LowerBarrel /* $10 */
    .4byte  Stage5BarrelDisguiseSoldier_WaitConcealed /* $14 */

Stage5BarrelDisguiseSoldier_InitializePair:
    /* Fixed shell overwrite is unconditional. Its pose is not synchronized
     * until phase $04; normal placement clears the Soldier, not this shell. */
    addq.w  #Stage5BarrelDisguiseSoldier_PhaseStep, Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
    move.w  #Stage5BarrelDisguiseSoldier_RenderState, recRenderState(a5)
    move.w  #Stage5BarrelDisguiseSoldier_TileAttributes, recTileAttributes(a5)
    move.l  #BarrelSoldAnim_Hidden, recMappingFrame(a5)
    move.b  #Stage5BarrelDisguiseSoldier_RenderPriority, recRenderPriorityBucket(a5)
    move.w  #Stage5BarrelDisguiseSoldier_StartY, recScreenY(a5)
    move.w  #BarrelSold_HiddenOffY, Stage5BarrelDisguiseSoldier_BarrelYOffset(a5)
    movea.w  #Stage5BarrelDisguiseSoldier_BarrelRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #Stage5BarrelShell_RenderState, recRenderState(a0)
    move.w  #Stage5Barrel_TileAttributes, recTileAttributes(a0)
    move.l  #Stage5Barrel_Frame, recMappingFrame(a0)
    move.b  #Stage5Barrel_CollisionMembership, recCollisionMembership(a0)
    move.l  #Stage5Barrel_SecondaryBounds, recSecondaryBoundsLocalTop(a0)
    move.l  #Stage5BarrelShell_PrimaryBounds, recPrimaryBoundsLocalTop(a0)
    move.b  #Stage5Barrel_SolidSideMask, recSolidSideMask(a0)
    move.b  #Stage5Barrel_RenderPriority, recRenderPriorityBucket(a0)
    rts
Stage5BarrelDisguiseSoldier_WaitForRightEdgeEntry:
    bsr.w  Stage5BarrelDisguiseSoldier_SyncBarrelShell
    cmpi.w  #Stage5BarrelDisguiseSoldier_RightEdgeEntryX, recScreenX(a5)
    bpl.opt  Stage5BarrelDisguiseSoldier_WaitForRightEdgeEntry_Return
    addq.w  #Stage5BarrelDisguiseSoldier_PhaseStep, Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
Stage5BarrelDisguiseSoldier_WaitForRightEdgeEntry_Return:
    rts
Stage5BarrelDisguiseSoldier_RaiseBarrel:
    /* Copy old offset first: the shell reaches -18 on the following call. */
    bsr.opt  Stage5BarrelDisguiseSoldier_SyncBarrelShell
    subq.w  #0x1, Stage5BarrelDisguiseSoldier_BarrelYOffset(a5)
    cmpi.w  #BarrelSold_RaisedOffY, Stage5BarrelDisguiseSoldier_BarrelYOffset(a5)
    bne.opt  Stage5BarrelDisguiseSoldier_RaiseBarrel_Return
    addq.w  #Stage5BarrelDisguiseSoldier_PhaseStep, Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
    move.l  #Stage5BarrelDisguiseSoldier_WalkAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #Stage5BarrelDisguiseSoldier_WalkMotionX, recMotionX(a5)
    move.w  #Stage5BarrelDisguiseSoldier_WalkFrames, Stage5BarrelDisguiseSoldier_ActionTimer(a5)
Stage5BarrelDisguiseSoldier_RaiseBarrel_Return:
    rts
Stage5BarrelDisguiseSoldier_WalkLeftExposed:
    /* $60 survives 96 decrements; the 97th changes phase and stops motion.
     * The shell keeps the pre-stop velocity for the next collision pass. */
    bsr.opt  Stage5BarrelDisguiseSoldier_SyncBarrelShell
    subq.w  #0x1, Stage5BarrelDisguiseSoldier_ActionTimer(a5)
    bpl.opt  Stage5BarrelDisguiseSoldier_WalkLeftExposed_Return
    addq.w  #Stage5BarrelDisguiseSoldier_PhaseStep, Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #BarrelSoldAnim_Hidden, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #BarrelSold_HideFrames, Stage5BarrelDisguiseSoldier_ActionTimer(a5)
Stage5BarrelDisguiseSoldier_WalkLeftExposed_Return:
    rts
Stage5BarrelDisguiseSoldier_LowerBarrel:
    /* Lowering takes 14 calls and does not tick the already-installed wait. */
    bsr.opt  Stage5BarrelDisguiseSoldier_SyncBarrelShell
    addq.w  #0x1, Stage5BarrelDisguiseSoldier_BarrelYOffset(a5)
    cmpi.w  #BarrelSold_HiddenOffY, Stage5BarrelDisguiseSoldier_BarrelYOffset(a5)
    bne.opt  Stage5BarrelDisguiseSoldier_LowerBarrel_Return
    addq.w  #Stage5BarrelDisguiseSoldier_PhaseStep, Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
Stage5BarrelDisguiseSoldier_LowerBarrel_Return:
    rts
Stage5BarrelDisguiseSoldier_WaitConcealed:
    /* $100 gives 257 calls before the next raise. */
    bsr.opt  Stage5BarrelDisguiseSoldier_SyncBarrelShell
    subq.w  #0x1, Stage5BarrelDisguiseSoldier_ActionTimer(a5)
    bpl.opt  Stage5BarrelDisguiseSoldier_WaitConcealed_Return
    move.w  #Stage5BarrelDisguiseSoldier_PhaseRaiseBarrel, Stage5BarrelDisguiseSoldier_LifecyclePhase(a5)
Stage5BarrelDisguiseSoldier_WaitConcealed_Return:
    rts
/* Passive $0010 still participates in publication/collision/rendering. Its
 * $C000 control has neither motion nor camera-link flags: the next pipeline's
 * motion pass advances only the Soldier. Velocity is copied for solid-contact
 * transport, not integrated into its own position. Fractions remain untouched. */
Stage5BarrelDisguiseSoldier_SyncBarrelShell:
    movea.w  #Stage5BarrelDisguiseSoldier_BarrelRecord, a0
    move.w  recScreenX(a5), recScreenX(a0)
    subq.w  #Stage5BarrelDisguiseSoldier_BarrelXInset, recScreenX(a0)
    move.w  recScreenY(a5), d0
    add.w  Stage5BarrelDisguiseSoldier_BarrelYOffset(a5), d0
    move.w  d0, recScreenY(a0)
    move.l  recMotionX(a5), recMotionX(a0)
    rts

/*
 * Turn the barrel into a short-lived damaging blast. This caller enters the
 * configured radial helper directly with registers; it does not create a
 * selector-$0214 input record. D7 is the last child index for DBRA, so the
 * three bursts attempt 9, 8, and 5 $00F8 appearance children. Their scripts
 * retire them; the barrel's own blast timer retires the source record. No
 * rollback joins the bursts. Reclaim can replace A1 with the cleared-slot end
 * and D1 with zero; subsequent calls reset angles/scales but do not restore
 * the sine pointer. Preserve that shared-helper behavior, not an ideal fan.
 */
Stage5ExplodingBarrel_BeginBlast:
    move.b  #Stage5ExplodingBarrel_BlastSoundCommand, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #Stage5ExplodingBarrel_BlastScreenShakeFrames, ScreenShakeXCountdown.w
    addq.w  #Stage5ExplodingBarrel_PhaseStep, Stage5ExplodingBarrel_LifecyclePhase(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #ExpBarrel_BlastMemb, recCollisionMembership(a5)
    move.b  #Stage5ExplodingBarrel_BlastCollisionPolicy, recCollisionPolicy(a5)
    move.l  #Stage5ExplodingBarrel_BlastBounds, recSecondaryBoundsLocalTop(a5)
    move.w  #Stage5ExplodingBarrel_BlastContactDamage, recDamage(a5)
    move.w  #Stage5ExplodingBarrel_BlastLifetimeFrames, Stage5ExplodingBarrel_BlastLifetime(a5)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    moveq  #Stage5ExplodingBarrel_Burst0_Angle, d1
    move.w  #Stage5ExplodingBarrel_Burst0_AngleStep, d2
    move.w  #Stage5ExplodingBarrel_Burst0_VelocityScale, d3
    move.w  #Stage5ExplodingBarrel_Burst0_VelocityScale, d4
    move.l  #ExpBarrel_FragScript, d5
    move.w  #TrigWave_OffsetMask, d6
    move.w  #Stage5ExplodingBarrel_Burst0_LastChildIndex, d7
    jsr  ConfiguredRadialChildEmitter_EmitChildren.l
    move.w  #Stage5ExplodingBarrel_Burst1_Angle, d1
    move.w  #Stage5ExplodingBarrel_Burst1_VelocityScale, d3
    move.w  #Stage5ExplodingBarrel_Burst1_VelocityScale, d4
    move.w  #Stage5ExplodingBarrel_Burst1_LastChildIndex, d7
    jsr  ConfiguredRadialChildEmitter_EmitChildren.l
    moveq  #Stage5ExplodingBarrel_Burst2_Angle, d1
    move.w  #Stage5ExplodingBarrel_Burst2_AngleStep, d2
    move.w  #Stage5ExplodingBarrel_Burst2_VelocityScale, d3
    move.w  #Stage5ExplodingBarrel_Burst2_VelocityScale, d4
    move.w  #Stage5ExplodingBarrel_Burst2_LastChildIndex, d7
    jmp  ConfiguredRadialChildEmitter_EmitChildren.l
