/* MODULE OWNERSHIP */
/* @module arena_trail_history_formation $049C2E $049F52 */
/* @region m68k_code trail_history_follower_update $049C2E $049C5C */
/* @region pointer_table trail_history_follower_phase_table $049C5C $049C70 */
/* @region m68k_code trail_history_follower_initialization_and_history_setup $049C70 $049DE0 */
/* @region structured_data trail_history_follower_animation_records $049DE0 $049DF8 */
/* @region structured_data trail_history_follower_spin_deceleration_by_difficulty $049DF8 $049E08 */
/* @region structured_data trail_history_follower_spin_velocity_by_difficulty $049E08 $049E18 */
/* @region m68k_code trail_history_follower_motion_and_orbit_phases $049E18 $049F52 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external TargetingMath_AimAtPlayerToAngle $04C11C */
/* @external OrbitingBank_AllocateFromFixedPool $04BF98 */
/* @external OrbitingInitializer_Record09 $04C57C */
/* @external OrbitingInitializer_Record0E $04C5EA */
/* @external OrbitingInitializer_Apply $04C4AC */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/* Spaceflight's default-flight return event creates one history writer,
 * six delayed followers and a linked display. The writer shifts pre-motion
 * XY/frame history before phase dispatch; followers retain position fractions.
 * The sixth frame read crosses the history into reset scratch. Normal flight
 * keeps that word zero; this owner has no guard for a different scratch profile.
 * Left retirement is cleared by the pool before later followers check type.
 */
    .section .rom.arena_trail_history_formation,"ax",@progbits
    .global TrailHistoryFollower_Update
    .extern FindFreeRecord_D400
    .extern TargetingMath_AimAtPlayerToAngle
    .extern OrbitingBank_AllocateFromFixedPool
    .extern OrbitingInitializer_Record09
    .extern OrbitingInitializer_Record0E
    .extern OrbitingInitializer_Apply
    .extern SineTable
    .extern CosineTable
    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/trail_history_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    /* Three 48-word streams: X, Y, and a byte offset into the frame records. */
    /* The sixth frame offset reads one word past HistoryFrame. Stage-entry
     * reset leaves it zero in the default-flight route: resource commands
     * write map RAM below $8000 or VRAM, and no live history/command writer
     * in that route reaches it. Logo, Seven Force's packed history, Final
     * Stage font decode and ground/alternate Plane-B use different profiles.
     * Do not extend a stream or clear this word here; both change original behavior.
     */
    .equ TrailHistoryFollower_HistoryX, 0x9000
    .equ TrailHistoryFollower_HistoryY, 0x9060
    .equ TrailHistoryFollower_HistoryFrame, 0x90C0
    .equ TrailHistoryFollower_HistoryTailOffset, 0x5C

/* @input A5.l selector $04DC record; nonzero +$06 marks a history writer
 * @effect writes pre-motion history, steers/animates the leader, or displays a follower
 * @trash A0 A1 A2 A3 D0 D1 D2 D5 D6 D7
 * @preserve A5
 * @note phase zero attempts six D400 followers then a fixed-pool display follower;
 *       failure retains the installed prefix. Mode-zero children only check parent
 *       selector equality, not retirement state or same-selector record reuse.
 *       Lifetime is not vitality: this owner has no collision/defeat conversion.
 *       Valid phases $00/$04/$08/$0C/$10; animation offsets $00/$06/$0C/$12.
 *       The sixth delay uses the following streams' heads for XY and reset-zero
 *       boundary scratch for its frame. Startup clears only 24 of 48 words.
 *       Leader integrates position directly; no queue/hardware; XNZVC may change.
 */
TrailHistoryFollower_Update:
    tst.w  TrailHistoryFollower_UpdateMode(a5)
    beq.opt  TrailHistoryFollower_CheckFollowerParentSelector
    bsr.w  TrailHistoryFollower_ShiftHistoryAndAppend
    bra.opt  TrailHistoryFollower_DispatchFollowerPhase
TrailHistoryFollower_CheckFollowerParentSelector:
    movea.w  TrailHistoryFollower_ParentRecord(a5), a0
    cmpi.w  #ObjectSelector_TrailHistoryFollower, recType(a0)
    beq.opt  TrailHistoryFollower_DispatchFollowerPhase
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
TrailHistoryFollower_DispatchFollowerPhase:
    movea.w  TrailHistoryFollower_FollowerPhase(a5), a0
    movea.l  TrailHistoryFollower_FollowerPhaseTable(pc, a0.w), a0
    jmp  (a0)

TrailHistoryFollower_FollowerPhaseTable:
    .4byte  TrailHistoryFollower_InitializeTrailHistory /* phase $00 */
    .4byte  TrailHistoryFollower_UpdateTrailFollower /* phase $04 */
    .4byte  TrailHistoryFollower_AnimateAndSteer /* phase $08 */
    .4byte  TrailHistoryFollower_RetireWhenOutsideArena /* phase $0C */
    .4byte  TrailHistoryFollower_FollowParentAndSetFlip /* phase $10 */

TrailHistoryFollower_InitializeTrailHistory:
    addq.w  #0x8, TrailHistoryFollower_FollowerPhase(a5)
    move.w  #0x140, TrailHistoryFollower_TrailLifetime(a5)
    move.w  #0x80, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.l  #0x10000, recMotionX(a5)
    movea.l  #OrbitingInitializer_Record09, a0
    moveq  #OrbitingInitStage_WithDamage, d7
    bsr.w  OrbitingInitializer_Apply
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    bsr.w  TrailHistoryFollower_ClearHistoryPrefixes
    moveq  #16, d5
    moveq  #5, d6
TrailHistoryFollower_SpawnHistoryFollowerRecord:
    jsr  FindFreeRecord_D400.l
    bne.w  TrailHistoryFollower_ReturnAfterFollowerAllocation
    movea.w  a0, a1
    move.w  #ObjectSelector_TrailHistoryFollower, recType(a1)
    move.w  #TrailHistoryFollower_FollowerPhase_UpdateTrailFollower, TrailHistoryFollower_FollowerPhase(a1)
    clr.w  TrailHistoryFollower_UpdateMode(a1)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a1)
    /* Offsets $10,$20,$30,$40,$50,$60 are unchecked. The sixth crosses
     * each 48-word stream; preserve those reads rather than extending it.
     */
    move.w  d5, TrailHistoryFollower_HistoryOffset(a1)
    move.w  a5, TrailHistoryFollower_ParentRecord(a1)
    movea.l  #OrbitingInitializer_Record09, a0
    moveq  #OrbitingInitStage_WithDamage, d7
    movem.l  a5, -(a7)
    movea.w  a1, a5
    bsr.w  OrbitingInitializer_Apply
    movem.l  (a7)+, a5
    move.w  #RecControl_RenderEnabled, recRenderState(a1)
    addi.w  #0x10, d5
    dbra  d6, TrailHistoryFollower_SpawnHistoryFollowerRecord
    jsr  OrbitingBank_AllocateFromFixedPool(pc)
    .if GH_OPTIMIZE
    bne.s  TrailHistoryFollower_ReturnAfterFollowerAllocation
    .else
    nop
    bne.w  TrailHistoryFollower_ReturnAfterFollowerAllocation
    .endif
    movea.w  a0, a1
    move.w  #ObjectSelector_TrailHistoryFollower, recType(a1)
    move.w  #TrailHistoryFollower_FollowerPhase_FollowParentAndSetFlip, TrailHistoryFollower_FollowerPhase(a1)
    clr.w  TrailHistoryFollower_UpdateMode(a1)
    move.w  d5, TrailHistoryFollower_HistoryOffset(a1)
    move.w  a5, TrailHistoryFollower_ParentRecord(a1)
    movea.l  #OrbitingInitializer_Record0E, a0
    moveq  #OrbitingInitStage_DisplayOnly, d7
    movem.l  a5, -(a7)
    movea.w  a1, a5
    bsr.w  OrbitingInitializer_Apply
    movem.l  (a7)+, a5
    move.w  #RecControl_RenderEnabled, recRenderState(a1)
    move.b  #0x80, recRenderPriorityBucket(a1)
TrailHistoryFollower_ReturnAfterFollowerAllocation:
    rts
/* Twelve longwords clear only bytes $00..$2F of each $60-byte history. */
TrailHistoryFollower_ClearHistoryPrefixes:
    movea.w  #TrailHistoryFollower_HistoryX, a0
    movea.w  #TrailHistoryFollower_HistoryY, a1
    movea.w  #TrailHistoryFollower_HistoryFrame, a2
    moveq  #0, d0
    move.w  #0xb, d7
TrailHistoryFollower_ClearHistoryBufferEntry:
    move.l  d0, (a0)+
    move.l  d0, (a1)+
    move.l  d0, (a2)+
    dbra  d7, TrailHistoryFollower_ClearHistoryBufferEntry
    rts
TrailHistoryFollower_UpdateTrailFollower:
    movea.w  #TrailHistoryFollower_HistoryX, a0
    adda.w  TrailHistoryFollower_HistoryOffset(a5), a0
    move.w  (a0), recScreenX(a5)
    movea.w  #TrailHistoryFollower_HistoryY, a0
    adda.w  TrailHistoryFollower_HistoryOffset(a5), a0
    move.w  (a0), recScreenY(a5)
    movea.w  #TrailHistoryFollower_HistoryFrame, a0
    adda.w  TrailHistoryFollower_HistoryOffset(a5), a0
    movea.w  (a0), a0
    adda.l  #TrailHistoryFollower_AnimationRecords, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recMappingFrame(a5)
    move.w  (a0)+, TrailHistoryFollower_SpriteOffsetPair(a5)
    rts
/* Move words $00..$5C to $02..$5E, descending, then append the current
 * integer XY and frame offset at zero. This runs BEFORE phase zero's clear
 * and before motion on every subsequent leader call, including retirement.
 */
TrailHistoryFollower_ShiftHistoryAndAppend:
    movea.w  #TrailHistoryFollower_HistoryX+TrailHistoryFollower_HistoryTailOffset, a0
    movea.w  #TrailHistoryFollower_HistoryY+TrailHistoryFollower_HistoryTailOffset, a1
    movea.w  #TrailHistoryFollower_HistoryFrame+TrailHistoryFollower_HistoryTailOffset, a2
    move.w  #0x2e, d7
TrailHistoryFollower_ShiftHistoryBufferEntry:
    move.w  (a0)+, d0
    move.w  d0, (a0)
    suba.w  #0x4, a0
    move.w  (a1)+, d0
    move.w  d0, (a1)
    suba.w  #0x4, a1
    move.w  (a2)+, d0
    move.w  d0, (a2)
    suba.w  #0x4, a2
    dbra  d7, TrailHistoryFollower_ShiftHistoryBufferEntry
    adda.w  #0x2, a0
    adda.w  #0x2, a1
    adda.w  #0x2, a2
    move.w  recScreenX(a5), (a0)
    move.w  recScreenY(a5), (a1)
    move.w  TrailHistoryFollower_AnimationOffset(a5), (a2)
    rts

/* Spaceflight_PrimaryResourceCommands installs SharedStage14Ending_ObjectTiles
 * at VRAM $6000 (tiles $300..$3B7). These four single-sprite frames cover
 * $340..$35C; Record0E's linked display covers $35D..$360 in the same atlas.
 */
TrailHistoryFollower_AnimationRecords:
    .2byte  0xE359,0x0500,0xF8F8 /* frame offset $00 */
    .2byte  0xE350,0x0A00,0xF4F4 /* frame offset $06 */
    .2byte  0xE340,0x0F00,0xF0F0 /* frame offset $0C */
    .2byte  0xE350,0x0A00,0xF4F4 /* frame offset $12 */
/* DifficultySetting 0/2/4/6 is doubled to a longword-table byte offset. */
TrailHistoryFollower_SpeedDecelerationByDifficulty:
    .4byte  0x00000800,0x00000C00,0x00001000,0x00001000
TrailHistoryFollower_SpeedReloadByDifficulty:
    .4byte  0x0002C000,0x00040000,0x00058000,0x00058000

TrailHistoryFollower_RetireWhenOutsideArena:
    cmpi.w  #0x60, recScreenX(a5)
    bpl.opt  TrailHistoryFollower_TickAnimationTimer
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
TrailHistoryFollower_AnimateAndSteer:
    subq.w  #0x1, TrailHistoryFollower_TrailLifetime(a5)
    bpl.opt  TrailHistoryFollower_TickAnimationTimer
    addq.w  #0x4, TrailHistoryFollower_FollowerPhase(a5)
TrailHistoryFollower_TickAnimationTimer:
    subq.w  #0x1, TrailHistoryFollower_AnimationTimer(a5)
    bpl.opt  TrailHistoryFollower_IntegrateSteeredPosition
    move.w  #0x8, TrailHistoryFollower_AnimationTimer(a5)
    addq.w  #0x6, TrailHistoryFollower_AnimationOffset(a5)
    cmpi.w  #0x13, TrailHistoryFollower_AnimationOffset(a5)
    bmi.opt  TrailHistoryFollower_LoadAnimationFrame
    move.w  #0x0, TrailHistoryFollower_AnimationOffset(a5)
TrailHistoryFollower_LoadAnimationFrame:
    movea.l  #TrailHistoryFollower_AnimationRecords, a0
    move.w  TrailHistoryFollower_AnimationOffset(a5), d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), recMappingFrame(a5)
    addq.w  #0x2, d0
    move.w  (a0, d0.w), TrailHistoryFollower_SpriteOffsetPair(a5)
/* No orbit centre: add sine/cosine times the integer speed directly to 16.16
 * position. A speed below $8000 after deceleration reloads; $8000 itself
 * remains and its zero integer word produces no displacement this call.
 * Startup retains speed, heading, animation timer/index and XY fractions.
 */
TrailHistoryFollower_IntegrateSteeredPosition:
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    movea.l  #TrailHistoryFollower_SpeedDecelerationByDifficulty, a2
    movea.l  #TrailHistoryFollower_SpeedReloadByDifficulty, a3
    move.w  DifficultySetting.w, d0
    asl.w  #0x1, d0
    move.l  (a2, d0.w), d1
    move.l  (a3, d0.w), d2
    sub.l  d1, TrailHistoryFollower_TravelSpeed(a5)
    cmpi.l  #0x8000, TrailHistoryFollower_TravelSpeed(a5)
    bpl.opt  TrailHistoryFollower_ApplySteeredPositionDelta
    move.l  d2, TrailHistoryFollower_TravelSpeed(a5)
TrailHistoryFollower_ApplySteeredPositionDelta:
    move.w  TrailHistoryFollower_HeadingAngle(a5), d0
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    muls.w  TrailHistoryFollower_TravelSpeed(a5), d1
    muls.w  TrailHistoryFollower_TravelSpeed(a5), d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    add.l  d1, recScreenY(a5)
    add.l  d2, recScreenX(a5)
    cmpi.w  #TrailHistoryFollower_FollowerPhase_RetireWhenOutsideArena, TrailHistoryFollower_FollowerPhase(a5)
    bmi.opt  TrailHistoryFollower_AimAtPlayerForHeading
    move.w  #0x100, d7
    bra.opt  TrailHistoryFollower_AdjustHeadingAngle
TrailHistoryFollower_AimAtPlayerForHeading:
    bsr.w  TargetingMath_AimAtPlayerToAngle
TrailHistoryFollower_AdjustHeadingAngle:
    sub.w  TrailHistoryFollower_HeadingAngle(a5), d7
    bmi.opt  TrailHistoryFollower_CheckWrappedHeadingAngle
    cmpi.w  #0x100, d7
    bpl.opt  TrailHistoryFollower_RetreatHeadingAngle
TrailHistoryFollower_AdvanceHeadingAngle:
    addq.w  #0x8, TrailHistoryFollower_HeadingAngle(a5)
    andi.w  #TrigWave_OffsetMask, TrailHistoryFollower_HeadingAngle(a5)
    rts
TrailHistoryFollower_CheckWrappedHeadingAngle:
    cmpi.w  #0xff00, d7
    bmi.opt  TrailHistoryFollower_AdvanceHeadingAngle
TrailHistoryFollower_RetreatHeadingAngle:
    subq.w  #0x8, TrailHistoryFollower_HeadingAngle(a5)
    andi.w  #TrigWave_OffsetMask, TrailHistoryFollower_HeadingAngle(a5)
    rts
TrailHistoryFollower_FollowParentAndSetFlip:
    movea.w  TrailHistoryFollower_ParentRecord(a5), a0
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    subi.w  #0xc, recScreenY(a5)
    move.w  TrailHistoryFollower_HeadingAngle(a0), d0
    addi.w  #0x80, d0
    andi.w  #0x1fe, d0
    cmpi.w  #0x100, d0
    bpl.opt  TrailHistoryFollower_ClearFollowerHorizontalFlip
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
TrailHistoryFollower_ClearFollowerHorizontalFlip:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
