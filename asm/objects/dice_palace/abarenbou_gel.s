/* MODULE OWNERSHIP */
/* @module dice_palace_abarenbou_gel $04841A $048BDA */
/* @region m68k_code abarenbou_gel_update $04841A $04850E */
/* @region pointer_table abarenbou_gel_encounter_phase_dispatch $04850E $048526 */
/* @region m68k_code abarenbou_gel_encounter_lifecycle $048526 $048722 */
/* @region m68k_code abarenbou_gel_roll_cycle_count $048722 $048740 */
/* @region structured_data abarenbou_gel_cycle_count_by_running_rank $048740 $048750 */
/* @region m68k_code abarenbou_gel_body_init $048750 $04876E */
/* @region m68k_code abarenbou_gel_place_segments $04876E $0487A2 */
/* @region m68k_code abarenbou_gel_tail_animation $0487A2 $0487BC */
/* @region m68k_code abarenbou_gel_scroll_helpers $0487BC $048872 */
/* @region pointer_table abarenbou_gel_motion_phase_dispatch $048872 $048886 */
/* @region m68k_code abarenbou_gel_motion_phase_handlers $048886 $048970 */
/* @region m68k_code abarenbou_gel_hscroll_writer $048970 $0489D2 */
/* @region m68k_code abarenbou_gel_defeat_debris $0489D2 $048A24 */
/* @region m68k_code abarenbou_gel_palette_pulse $048A24 $048A50 */
/* @region structured_data abarenbou_gel_palette_data $048A50 $048A70 */
/* @region m68k_code abarenbou_gel_spawned_body_update $048A70 $048A7A */
/* @region pointer_table abarenbou_gel_spawned_body_phase_dispatch $048A7A $048A86 */
/* @region m68k_code abarenbou_gel_spawned_body_phase00 $048A86 $048ACA */
/* @region m68k_code abarenbou_gel_spawned_body_phase04 $048ACA $048B10 */
/* @region m68k_code abarenbou_gel_spawned_body_place_segments $048B10 $048B68 */
/* @region structured_data abarenbou_gel_spawned_body_timer_by_running_rank $048B68 $048B78 */
/* @region m68k_code abarenbou_gel_spawned_body_phase08 $048B78 $048BDA */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace encounter $1C: Gel root, deformation/scroll output, passive body
 * records, launched C9E0 body and defeat return. Root and child share the body
 * constructor, so their complete lifecycles and local tables stay together.
 * The encounter loader owns resources; shared board return owns retirement.
 */

    .section .rom.dice_palace_abarenbou_gel,"ax",@progbits

    .global AbarenbouGel_Update
    .global AbarenbouGelSpawnedBody_Update

    .extern AwardScore
    .extern AppearanceScript_BurstPal0Flicker
    .extern FindFreeRecord_D400
    .extern RequestSoundCAEveryEighthFrame
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/banner_modes.inc"

    /* Scene-local deformation buffers and fixed body views. The backwards
     * V-scroll writer can reach $93FE before the nominal $9400 buffer. */
    .equ CompletionAppearance_AppearanceScript, 0x48
    .equ AbarenbouGel_VScrollWorkBuffer, -0x6C00
    .equ AbarenbouGel_PlaneBLineScrollBase, -0x1BFE
    .equ AbarenbouGel_CurrentBodyColors, CurrentPaletteBuffer+0x02
    .equ AbarenbouGel_TargetBodyColors, TargetPaletteBuffer+0x02
    .equ AbarenbouGel_CurrentPulseColors, CurrentPaletteBuffer+0x16
    .equ AbarenbouGel_TargetPulseColors, TargetPaletteBuffer+0x16
    .equ AbarenbouGelBodyRecordPool_ScreenX, AbarenbouGelBodyRecordPool+recScreenX
    .equ AbarenbouGelBodyRecordPool_ScreenY, AbarenbouGelBodyRecordPool+recScreenY
    .equ AbarenbouGelBodyRecord1_ScreenX, AbarenbouGelBodyRecord1+recScreenX
    .equ AbarenbouGelBodyRecord1_ScreenY, AbarenbouGelBodyRecord1+recScreenY
    .equ AbarenbouGelBodyRecord2_ScreenX, AbarenbouGelBodyRecord2+recScreenX
    .equ AbarenbouGelBodyRecord2_ScreenY, AbarenbouGelBodyRecord2+recScreenY
    .equ AbarenbouGelBodyRecord2_TileAttributes, AbarenbouGelBodyRecord2+recTileAttributes

/*
 * C980 root of encounter $1C. Phase offsets $00/$04/$08/$0C/$10/$14 select
 * intro, body construction, oscillation, launch, landing and defeat. The
 * independent motion offsets $00/$04/$08/$0C/$10 deform both scroll streams.
 * @input A5.l C980 root; valid phase offsets, RunningRank even $00..$0E,
 * arena coordinates for the unchecked backwards scroll writers; valid board
 * slots and selected player for the common return/launch services
 * @trash A0 A1 A2 D0 D1 D2 D3 D5 D6 D7
 * @effect selected-player loss returns with stamp suppression before any
 * palette/frame work (zero mask bypasses). Active calls tick +$5C, pulse four
 * current/target colours, clamp integer X and run the hit-palette gate BEFORE
 * the banner or phase handler. Negative vitality credits packed BCD $8888,
 * disables buffered/per-line scrolling and runs the first defeat tick now.
 * Owns passive DE80/DEE0/DF40, partially constructs C9E0 and D400 appearances,
 * writes scroll RAM and VDP cache, and queues $B5/$CA. No direct hardware/RNG
 * write. Return service retires encounter records and commits the board cell.
 * Fields not explicitly stored survive constructors; SP balanced, CCR internal.
 * @evidence Confirmed
 */
AbarenbouGel_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  AbarenbouGel_RunActiveEncounterFrame
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  AbarenbouGel_CheckPlayerOneMask
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  AbarenbouGel_AbortWhenEncounterPlayerGone
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  AbarenbouGel_RunActiveEncounterFrame
    bra.opt  AbarenbouGel_AbortWhenEncounterPlayerGone
AbarenbouGel_CheckPlayerOneMask:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  AbarenbouGel_RunActiveEncounterFrame
AbarenbouGel_AbortWhenEncounterPlayerGone:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
AbarenbouGel_RunActiveEncounterFrame:
    addq.w  #0x1, abarenbouGelPrivateFrameCounter(a5)
    bsr.w  AbarenbouGel_PulsePaletteFromFrame
    cmpi.w  #0xb0, recScreenX(a5)
    bpl.opt  AbarenbouGel_ClampScreenXRight
    move.w  #0xb2, recScreenX(a5)
AbarenbouGel_ClampScreenXRight:
    cmpi.w  #0x190, recScreenX(a5)
    bmi.opt  AbarenbouGel_UpdatePaletteFlashPhase
    move.w  #0x18e, recScreenX(a5)
AbarenbouGel_UpdatePaletteFlashPhase:
    /* A hit arms flash only while the signed timer is negative. Active timers
     * decrement and copy NORMAL colours even when collision bit 5 is set. */
    tst.w  abarenbouGelPaletteFlashTimer(a5)
    bpl.opt  AbarenbouGel_LoadNormalPalette
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  AbarenbouGel_CheckDefeat
    move.w  #0x2, abarenbouGelPaletteFlashTimer(a5)
    movea.l  #AbarenbouGel_PaletteFlash, a0
    bra.opt  AbarenbouGel_CopyPaletteFrame
AbarenbouGel_LoadNormalPalette:
    subq.w  #0x1, abarenbouGelPaletteFlashTimer(a5)
    movea.l  #AbarenbouGel_PaletteNormal, a0
AbarenbouGel_CopyPaletteFrame:
    movea.w  #AbarenbouGel_CurrentBodyColors, a1
    movea.w  #AbarenbouGel_TargetBodyColors, a2
    move.w  #0x3, d7
AbarenbouGel_CopyPaletteWordLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, AbarenbouGel_CopyPaletteWordLoop
AbarenbouGel_CheckDefeat:
    move.w  recVitality(a5), d0
    bpl.opt  AbarenbouGel_DispatchPhase
    move.l  #0x8888, d0 /* 8,888 pts (BCD) */
    jsr  AwardScore.l
    move.w  #AbarenbouGel_Phase_DefeatTailAndReturn, AbarenbouGel_LifecyclePhase(a5)
    moveq  #0, d0
    move.b  d0, recCollisionMembership(a5)
    move.w  d0, recVitality(a5)
    move.w  d0, HIntModeTableOffset.w
    move.w  d0, HIntSetupPhase.w
    move.b  d0, VdpRegisterCache_ScrollModeValue.w
    move.w  d0, AbarenbouGel_PlaneBLineScrollBase.w
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.w  #0x100, abarenbouGelReturnTimer(a5)
AbarenbouGel_DispatchPhase:
    movea.w  AbarenbouGel_LifecyclePhase(a5), a0
    movea.l  AbarenbouGel_EncounterPhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

AbarenbouGel_EncounterPhaseDispatchTable:
    .4byte  AbarenbouGel_InitializeEncounter /* phase $00 */
    .4byte  AbarenbouGel_StartBodyAndScroll /* phase $04 */
    .4byte  AbarenbouGel_WaitForPhaseCycle /* phase $08 */
    .4byte  AbarenbouGel_LaunchSpawnedBody /* phase $0C */
    .4byte  AbarenbouGel_DescendAndSettle /* phase $10 */
    .4byte  AbarenbouGel_DefeatTailAndReturn /* phase $14 */

AbarenbouGel_InitializeEncounter:
    tst.w  BannerMode.w
    bne.opt  AbarenbouGel_WaitForBannerRelease
    addq.w  #0x4, AbarenbouGel_LifecyclePhase(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0xd0, recScreenX(a5)
    move.w  #0x150, recScreenY(a5)
    move.l  #RecBounds(-1, 1, -32, 32), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-1, 1, -32, 32), recPrimaryBoundsLocalTop(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.w  #0xdb5, recVitality(a5)
    move.w  #AbarenbouGel_MotionPhase_AdvancePhaseUntilWrap, AbarenbouGel_MotionPhase(a5)
    move.l  #0xffff0000, abarenbouGelPhasePosition(a5)
    move.l  #0x0, abarenbouGelPhaseVelocity(a5)
    move.w  #AbarenbouGel_PhaseDirection_Left, abarenbouGelPhaseDirection(a5)
    move.w  #HIntMode_VScrollPlaneBBuffered, HIntModeTableOffset.w
    move.w  #HIntSetup_InstallPhase, HIntSetupPhase.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    bset  #SceneScroll_ExternalHorizontalBufferBit, PlaneB_ScrollControlFlags.w
    move.b  #0xb5, d0
    jsr  SoundCommandQueue_Enqueue.l
AbarenbouGel_WaitForBannerRelease:
    rts
AbarenbouGel_StartBodyAndScroll:
    /* Check the motion phase before advancing it; wrap builds NEXT call. */
    move.w  #0x2, ScreenShakeXCountdown.w
    tst.w  AbarenbouGel_MotionPhase(a5)
    bne.opt  AbarenbouGel_UpdateBodyAndScroll
    addq.w  #0x4, AbarenbouGel_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    movea.w  #AbarenbouGelBodyRecordPool, a0
    bsr.w  AbarenbouGel_InitBodySegment
    movea.w  #AbarenbouGelBodyRecord1, a0
    bsr.w  AbarenbouGel_InitBodySegment
    movea.w  #AbarenbouGelBodyRecord2, a0
    bsr.w  AbarenbouGel_InitBodySegment
    move.w  #0x301|VDP_TilePriority, recTileAttributes(a0)
    bsr.w  AbarenbouGel_RollPhaseCycleCounter
AbarenbouGel_UpdateBodyAndScroll:
    bsr.w  AbarenbouGel_UpdateScroll
    bra.w  AbarenbouGel_PlaceBodySegments
AbarenbouGel_WaitForPhaseCycle:
    tst.w  abarenbouGelPhaseCycleCounter(a5)
    bpl.opt  AbarenbouGel_WaitForPhaseCycleUpdate
    addq.w  #0x4, AbarenbouGel_LifecyclePhase(a5)
    move.w  #AbarenbouGel_MotionPhase_AcceleratePhaseToUpperLimit, AbarenbouGel_MotionPhase(a5)
AbarenbouGel_WaitForPhaseCycleUpdate:
    bsr.w  AbarenbouGel_UpdateScroll
    bra.w  AbarenbouGel_PlaceBodySegments
AbarenbouGel_LaunchSpawnedBody:
    /* One launch attempt per cycle. An occupied C9E0 suppresses the child;
     * adjacent slots are not checked. Its phase/fractions/scratch survive. */
    cmpi.w  #AbarenbouGel_MotionPhase_RewindPhaseUntilApex, AbarenbouGel_MotionPhase(a5)
    bne.w  AbarenbouGel_UpdateScrollAfterLaunch
    addq.w  #0x4, AbarenbouGel_LifecyclePhase(a5)
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.l  #0x12000, d1
    move.l  #0xfffe6000, d2
    move.w  #AbarenbouGel_PhaseDirection_Right, abarenbouGelPhaseDirection(a5)
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  AbarenbouGel_ApplyLaunchDirection
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
    move.l  #0xfffe6000, d1
    move.l  #0x14000, d2
    move.w  #AbarenbouGel_PhaseDirection_Left, abarenbouGelPhaseDirection(a5)
AbarenbouGel_ApplyLaunchDirection:
    /* Both distance-test paths join here: $40 does not change the launch. */
    cmpi.w  #0x40, d0
    bpl.w  AbarenbouGel_StoreLaunchVelocity
AbarenbouGel_StoreLaunchVelocity:
    move.l  d1, recMotionX(a5)
    tst.w  DifficultySetting.w
    beq.opt  AbarenbouGel_SelectLaunchVerticalVelocity
    btst  #0x3, RandomState_Byte1.w
    bne.opt  AbarenbouGel_SelectLaunchVerticalVelocity
    move.l  #-0x58000, recMotionY(a5)
    bra.opt  AbarenbouGel_TrySpawnLaunchedBody
AbarenbouGel_SelectLaunchVerticalVelocity:
    move.l  #-0x38000, recMotionY(a5)
AbarenbouGel_TrySpawnLaunchedBody:
    tst.w  AbarenbouGelSpawnedBodyRecord
    bne.opt  AbarenbouGel_UpdateScrollAfterLaunch
    movea.w  #AbarenbouGelSpawnedBodyRecord, a0
    move.w  #ObjectSelector_AbarenbouGelSpawnedBody, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    move.l  d2, recMotionX(a0)
    move.l  #-0x38000, recMotionY(a0)
AbarenbouGel_UpdateScrollAfterLaunch:
    bsr.w  AbarenbouGel_UpdateScroll
    bra.w  AbarenbouGel_PlaceBodySegments
AbarenbouGel_DescendAndSettle:
    addi.l  #0x4000, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  AbarenbouGel_UpdateScrollDuringDescent
    cmpi.w  #0x150, recScreenY(a5)
    bmi.opt  AbarenbouGel_UpdateScrollDuringDescent
    move.w  #0x150, recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    subq.w  #0x8, AbarenbouGel_LifecyclePhase(a5)
    bsr.opt  AbarenbouGel_RollPhaseCycleCounter
AbarenbouGel_UpdateScrollDuringDescent:
    bsr.w  AbarenbouGel_UpdateScroll
    bra.opt  AbarenbouGel_PlaceBodySegments
AbarenbouGel_DefeatTailAndReturn:
    subq.w  #0x2, AbarenbouGelBodyRecordPool_ScreenY
    subq.w  #0x2, AbarenbouGelBodyRecord1_ScreenY
    subq.w  #0x2, AbarenbouGelBodyRecord2_ScreenY
    move.w  #0xa, ScreenShakeXCountdown.w
    subq.w  #0x1, abarenbouGelReturnTimer(a5)
    bpl.opt  AbarenbouGel_AnimateDefeatTail
    jsr  DicePalaceEncounter_ReturnToBoard.l
    rts
AbarenbouGel_AnimateDefeatTail:
    bsr.w  AbarenbouGel_SpawnDefeatDebris
    bra.w  AbarenbouGel_SetTailAnimation
AbarenbouGel_RollPhaseCycleCounter:
    movea.l  #AbarenbouGel_CycleCountByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), abarenbouGelPhaseCycleCounter(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    add.w  d0, abarenbouGelPhaseCycleCounter(a5)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
AbarenbouGel_CycleCountByRunningRank:
    .2byte  0x0008,0x0007,0x0005,0x0004,0x0003,0x0002,0x0001,0x0000

AbarenbouGel_InitBodySegment:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x300|VDP_TilePriority, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    rts
AbarenbouGel_PlaceBodySegments:
    /* Projection uses signed LOW word after >>8, not a long multiply. The
     * resulting tail offset overwrites only each hitbox's top BYTE. */
    move.l  abarenbouGelPhasePosition(a5), d1
    asr.l  #0x8, d1
    move.w  #0x30, d2
    muls.w  d2, d1
    asr.l  #0x8, d1
    move.w  recScreenY(a5), d0
    subi.w  #0x5c, d0
    add.w  d1, d0
    move.w  d0, AbarenbouGelBodyRecordPool_ScreenY
    move.w  d0, AbarenbouGelBodyRecord1_ScreenY
    addi.w  #0xa, d0
    move.w  d0, AbarenbouGelBodyRecord2_ScreenY
    sub.w  recScreenY(a5), d0
    move.b  d0, recSecondaryBoundsLocalTop(a5)
    move.b  d0, recPrimaryBoundsLocalTop(a5)
AbarenbouGel_SetTailAnimation:
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  AbarenbouGel_SetTailAnimationAlternateFrame
    move.w  #0x302|VDP_TilePriority, AbarenbouGelBodyRecord2_TileAttributes
    rts
AbarenbouGel_SetTailAnimationAlternateFrame:
    move.w  #0x301|VDP_TilePriority, AbarenbouGelBodyRecord2_TileAttributes
    rts
AbarenbouGel_UpdateScroll:
    /* First reset 64 V-scroll words, then overwrite backwards. D3 is the
     * doubled row countdown for Plane B; a negative result retains all
     * horizontal rows and body X. Each H-scroll value occupies two lines. */
    bsr.opt  AbarenbouGel_WriteScrollBuffer9400
    bsr.w  AbarenbouGel_WriteScrollBufferE402
    rts
AbarenbouGel_WriteScrollBuffer9400:
    bsr.opt  AbarenbouGel_ResetScrollBuffer9400
    bsr.opt  AbarenbouGel_AdvancePhase
    move.w  recScreenY(a5), d0
    subi.w  #0x80, d0
    asr.w  #0x1, d0
    move.w  d0, d5
    asr.w  #0x1, d5
    andi.w  #0xfffe, d0
    addi.w  #AbarenbouGel_VScrollWorkBuffer, d0
    movea.w  d0, a0
    move.w  abarenbouGelPhasePosition(a5), d0
    bmi.opt  AbarenbouGel_BuildScrollBuffer9400
    bne.opt  AbarenbouGel_ApplyPhasePositionToScrollRows
    move.w  #0x1f, d5
AbarenbouGel_ApplyPhasePositionToScrollRows:
    mulu.w  #0x20, d0
    sub.w  d0, d5
    bpl.opt  AbarenbouGel_BuildScrollBuffer9400
    move.w  #0xffff, d3
    bra.opt  AbarenbouGel_CompleteScrollBuffer9400
AbarenbouGel_BuildScrollBuffer9400:
    move.w  d5, d3
    asl.w  #0x1, d3
    moveq  #0, d6
    move.w  #0xfff0, d6
    sub.w  recScreenY(a5), d6
    move.l  abarenbouGelPhasePosition(a5), d7
    asl.l  #0x2, d7
AbarenbouGel_WriteScrollBuffer9400Row:
    swap  d6
    sub.l  d7, d6
    swap  d6
    move.w  d6, -(a0)
    dbra  d5, AbarenbouGel_WriteScrollBuffer9400Row
AbarenbouGel_CompleteScrollBuffer9400:
    rts
AbarenbouGel_ResetScrollBuffer9400:
    movea.w  #AbarenbouGel_VScrollWorkBuffer, a0
    move.w  #0x80, d0
    move.w  #0x3f, d7
AbarenbouGel_ResetScrollBuffer9400Row:
    move.w  d0, (a0)+
    subq.w  #0x4, d0
    dbra  d7, AbarenbouGel_ResetScrollBuffer9400Row
    rts
AbarenbouGel_AdvancePhase:
    bsr.opt  AbarenbouGel_DispatchMotionPhase
    move.l  #0x8000, d0
    sub.l  abarenbouGelPhasePosition(a5), d0
    asr.l  #0x4, d0
    btst  #AbarenbouGel_PhaseDirection_LeftBit, abarenbouGelPhaseDirectionByte(a5)
    bne.opt  AbarenbouGel_StoreSignedScrollDelta
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
AbarenbouGel_StoreSignedScrollDelta:
    move.l  d0, abarenbouGelScrollDelta(a5)
    rts
AbarenbouGel_DispatchMotionPhase:
    movea.w  AbarenbouGel_MotionPhase(a5), a0
    movea.l  AbarenbouGel_MotionPhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

AbarenbouGel_MotionPhaseDispatchTable:
    .4byte  AbarenbouGel_AcceleratePhaseToBoundary /* phase $00 */
    .4byte  AbarenbouGel_AcceleratePhaseToUpperLimit /* phase $04 */
    .4byte  AbarenbouGel_RewindPhaseUntilApex /* phase $08 */
    .4byte  AbarenbouGel_AdvancePhaseUntilLanding /* phase $0C */
    .4byte  AbarenbouGel_AdvancePhaseUntilWrap /* phase $10 */

AbarenbouGel_AcceleratePhaseToBoundary:
    /* Reverse above 0.5, or 1.5 with solid-contact bit 4. Keep overshoot;
     * zero cycle count underflows to -1 for the outer machine's NEXT call. */
    addi.l  #0x200, abarenbouGelPhaseVelocity(a5)
    move.l  abarenbouGelPhaseVelocity(a5), d0
    add.l  d0, abarenbouGelPhasePosition(a5)
    btst  #0x7, abarenbouGelPhaseVelocity(a5)
    bne.opt  AbarenbouGel_ReturnFromAcceleratingPhase
    btst  #SolidContact_TargetTopBit, recSolidContactFlags(a5)
    beq.opt  AbarenbouGel_CheckContactPhaseLimit
    cmpi.l  #0x18000, abarenbouGelPhasePosition(a5)
    bra.opt  AbarenbouGel_CheckPhaseLimit
AbarenbouGel_CheckContactPhaseLimit:
    cmpi.l  #0x8000, abarenbouGelPhasePosition(a5)
AbarenbouGel_CheckPhaseLimit:
    bmi.opt  AbarenbouGel_ReturnFromAcceleratingPhase
    move.l  #0xffffe800, abarenbouGelPhaseVelocity(a5)
    eori.w  #AbarenbouGel_PhaseDirection_Left, abarenbouGelPhaseDirection(a5)
    subq.w  #0x1, abarenbouGelPhaseCycleCounter(a5)
AbarenbouGel_ReturnFromAcceleratingPhase:
    rts
AbarenbouGel_AcceleratePhaseToUpperLimit:
    addi.l  #0x200, abarenbouGelPhaseVelocity(a5)
    move.l  abarenbouGelPhaseVelocity(a5), d0
    add.l  d0, abarenbouGelPhasePosition(a5)
    btst  #0x7, abarenbouGelPhaseVelocity(a5)
    bne.opt  AbarenbouGel_ReturnFromUpperLimitPhase
    cmpi.l  #0x14000, abarenbouGelPhasePosition(a5)
    bmi.opt  AbarenbouGel_ReturnFromUpperLimitPhase
    addq.w  #0x4, AbarenbouGel_MotionPhase(a5)
    move.l  #0x14000, abarenbouGelPhasePosition(a5)
AbarenbouGel_ReturnFromUpperLimitPhase:
    rts
AbarenbouGel_RewindPhaseUntilApex:
    /* Rewind by 1/8 while airborne; only exact zero holds position. Apex is
     * the sign of full VY, not an integer-Y or contact test. */
    cmpi.l  #0x0, abarenbouGelPhasePosition(a5)
    beq.opt  AbarenbouGel_CheckApexTransition
    subi.l  #0x2000, abarenbouGelPhasePosition(a5)
AbarenbouGel_CheckApexTransition:
    btst  #0x7, recMotionY(a5)
    bne.opt  AbarenbouGel_KeepPhaseUntilApex
    addq.w  #0x4, AbarenbouGel_MotionPhase(a5)
AbarenbouGel_KeepPhaseUntilApex:
    rts
AbarenbouGel_AdvancePhaseUntilLanding:
    /* Landing clears full VY in the outer state before reaching this helper. */
    addi.l  #0x800, abarenbouGelPhasePosition(a5)
    tst.l  recMotionY(a5)
    bne.opt  AbarenbouGel_KeepPhaseUntilLanding
    move.w  #AbarenbouGel_MotionPhase_AcceleratePhaseToBoundary, AbarenbouGel_MotionPhase(a5)
    move.l  #0x14000, abarenbouGelPhasePosition(a5)
    move.l  #0xffffdc00, abarenbouGelPhaseVelocity(a5)
    eori.w  #AbarenbouGel_PhaseDirection_Left, abarenbouGelPhaseDirection(a5)
AbarenbouGel_KeepPhaseUntilLanding:
    rts
AbarenbouGel_AdvancePhaseUntilWrap:
    /* Intro adds 1/64 from -1.0: exact zero ends it after 64 calls. */
    addi.l  #0x400, abarenbouGelPhasePosition(a5)
    bne.opt  AbarenbouGel_ResetPhaseAfterWrap
    move.w  #AbarenbouGel_MotionPhase_AcceleratePhaseToBoundary, AbarenbouGel_MotionPhase(a5)
AbarenbouGel_ResetPhaseAfterWrap:
    rts
AbarenbouGel_WriteScrollBufferE402:
    move.w  d3, d3
    bmi.opt  AbarenbouGel_CompleteScrollBufferE402
    move.w  recScreenY(a5), d0
    subi.w  #0x7e, d0
    asl.w  #0x2, d0
    andi.w  #0xfffc, d0
    addi.w  #AbarenbouGel_PlaneBLineScrollBase, d0
    movea.w  d0, a0
    move.w  #0xffd0, d0
    add.w  recScreenX(a5), d0
    swap  d0
    andi.w  #0x0, d0
    moveq  #0, d1
    move.l  abarenbouGelScrollDelta(a5), d2
AbarenbouGel_WriteScrollBufferE402Row:
    add.l  d2, d1
    add.l  d1, d0
    swap  d0
    move.w  d0, (a0)
    suba.w  #0x4, a0
    move.w  d0, (a0)
    suba.w  #0x4, a0
    swap  d0
    dbra  d3, AbarenbouGel_WriteScrollBufferE402Row
    asl.l  #0x4, d1
    swap  d1
    add.w  recScreenX(a5), d1
    subq.w  #0x7, d1
    move.w  d1, AbarenbouGelBodyRecordPool_ScreenX
    addq.w  #0x7, d1
    move.w  d1, AbarenbouGelBodyRecord2_ScreenX
    addq.w  #0x7, d1
    move.w  d1, AbarenbouGelBodyRecord1_ScreenX
AbarenbouGel_CompleteScrollBufferE402:
    rts
AbarenbouGel_SpawnDefeatDebris:
    /* Sound cadence is independent of allocation. Constructor retains phase,
     * XY fractions, VX and other record fields; only VY is replaced. */
    jsr  RequestSoundCAEveryEighthFrame.l
    jsr  FindFreeRecord_D400.l
    bne.opt  AbarenbouGel_SpawnDefeatDebris_ReturnAfterAllocationFailure
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.l  #-0x4000, recMotionY(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    move.w  recScreenX(a5), d1
    subi.w  #0x20, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x7f, d0
    move.w  recScreenY(a5), d1
    subi.w  #0x68, d1
    add.w  d1, d0
    move.w  d0, recScreenY(a0)
AbarenbouGel_SpawnDefeatDebris_ReturnAfterAllocationFailure:
    rts
AbarenbouGel_PulsePaletteFromFrame:
    movea.l  #AbarenbouGel_PalettePulseA, a0
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  AbarenbouGel_PulsePalette_CopySelectedFrame
    adda.l  #0x8, a0
AbarenbouGel_PulsePalette_CopySelectedFrame:
    movea.w  #AbarenbouGel_CurrentPulseColors, a1
    movea.w  #AbarenbouGel_TargetPulseColors, a2
    move.w  #0x3, d7
AbarenbouGel_PulsePalette_CopyWordLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, AbarenbouGel_PulsePalette_CopyWordLoop
    rts

/* Four editable four-colour frames: pulse bit 3 set/clear, normal, hit flash.
 * Pulse writes colours B..E; normal/flash writes 1..4, both current and target.
 * @developer_asset assets/source/palettes/standalone/abarenbou_gel_palette_frames.json $048A50 $048A70
 */
AbarenbouGel_PalettePulseA:
    .incbin "../../../assets/generated/palettes/abarenbou_gel_palette_frames.bin",0x00,0x10
AbarenbouGel_PaletteNormal:
    .incbin "../../../assets/generated/palettes/abarenbou_gel_palette_frames.bin",0x10,0x08
AbarenbouGel_PaletteFlash:
    .incbin "../../../assets/generated/palettes/abarenbou_gel_palette_frames.bin",0x18,0x08

/*
 * The root launches this fixed C9E0 record. Offsets $00/$04/$08 initialize,
 * fall, then count down/blink. Its three neighbours are overwritten without
 * occupancy checks and retire with it; no completion signal reaches the root.
 * @input A5.l C9E0 record plus three adjacent $60-byte records; phase 0/4/8;
 * RunningRank is an even word-table offset $00..$0E
 * @trash A0 A1 A2 D0 D1 D2
 * @effect +$4000 gravity until nonnegative VY and integer Y >= $142; stop
 * full motion and save integer X without snapping Y or clearing fractions.
 * The final 24 nonnegative countdown values blink via X=$200/saved X.
 * On signed expiry restore X, set selector $0354/phase 0 and retire the three
 * neighbours (even empty slots), retaining other fields for the impact owner.
 * Tiles $300..$302 come from the Gel overlay; $4C2..$4D1 from common art.
 * No palette/queue/hardware/RNG write; SP balanced, CCR internal.
 * @evidence Confirmed
 */
AbarenbouGelSpawnedBody_Update:
    movea.w  AbarenbouGelSpawnedBody_LifecyclePhase(a5), a0
    movea.l  AbarenbouGelSpawnedBody_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

AbarenbouGelSpawnedBody_PhaseDispatchTable:
    .4byte  AbarenbouGelSpawnedBody_InitializeSegments /* phase $00 */
    .4byte  AbarenbouGelSpawnedBody_FallAndStartCountdown /* phase $04 */
    .4byte  AbarenbouGelSpawnedBody_CountdownAndRelease /* phase $08 */

AbarenbouGelSpawnedBody_InitializeSegments:
    addq.w  #0x4, AbarenbouGelSpawnedBody_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x4C2|VDP_TilePriority, recTileAttributes(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.b  #0x20, recRenderPriorityBucket(a5)
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    bsr.w  AbarenbouGel_InitBodySegment
    lea.l  ObjectRecordSize(a0), a0
    bsr.w  AbarenbouGel_InitBodySegment
    lea.l  ObjectRecordSize(a0), a0
    bsr.w  AbarenbouGel_InitBodySegment
    move.w  #0x301|VDP_TilePriority, recTileAttributes(a0)
    rts
AbarenbouGelSpawnedBody_FallAndStartCountdown:
    addi.l  #0x4000, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  AbarenbouGelSpawnedBody_PlaceSegments
    cmpi.w  #0x142, recScreenY(a5)
    bmi.opt  AbarenbouGelSpawnedBody_PlaceSegments
    addq.w  #0x4, AbarenbouGelSpawnedBody_LifecyclePhase(a5)
    movea.l  #AbarenbouGelSpawnedBody_TimerByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), abarenbouGelSpawnedBodyCountdown(a5)
    move.w  recScreenX(a5), abarenbouGelSpawnedBodySavedX(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
AbarenbouGelSpawnedBody_PlaceSegments:
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    movea.w  a0, a1
    lea.l  ObjectRecordSize(a1), a1
    movea.w  a1, a2
    lea.l  ObjectRecordSize(a2), a2
    move.w  SceneFrameCounter.w, d1
    move.w  d1, d2
    asr.w  #0x2, d1
    andi.w  #0x3, d1
    asr.w  #0x3, d2
    andi.w  #0x1, d2
    move.w  recScreenX(a5), d0
    addq.w  #0x7, d0
    move.w  d0, recScreenX(a0)
    subq.w  #0x7, d0
    move.w  d0, recScreenX(a2)
    subq.w  #0x7, d0
    move.w  d0, recScreenX(a1)
    move.w  recScreenY(a5), d0
    subq.w  #0x6, d0
    add.w  d1, d0
    move.w  d0, recScreenY(a0)
    move.w  d0, recScreenY(a1)
    move.w  recScreenY(a5), d0
    addq.w  #0x4, d0
    sub.w  d2, d0
    move.w  d0, recScreenY(a2)
    rts

/*
 * Indexed by RunningRank, the dynamic running-rank offset.
 */
AbarenbouGelSpawnedBody_TimerByRunningRank:
    .2byte  0x0040,0x003C,0x0038,0x0030,0x0028,0x0020,0x001C,0x0018

AbarenbouGelSpawnedBody_CountdownAndRelease:
    subq.w  #0x1, abarenbouGelSpawnedBodyCountdown(a5)
    bpl.opt  AbarenbouGelSpawnedBody_CountdownActive
    move.w  #AbarenbouGelSpawnedBodyReleaseSelector, recType(a5)
    move.w  #AbarenbouGelSpawnedBody_Phase_InitializeSegments, AbarenbouGelSpawnedBody_LifecyclePhase(a5)
    move.w  abarenbouGelSpawnedBodySavedX(a5), recScreenX(a5)
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    rts
AbarenbouGelSpawnedBody_CountdownActive:
    cmpi.w  #0x18, abarenbouGelSpawnedBodyCountdown(a5)
    bpl.opt  AbarenbouGelSpawnedBody_PlaceAfterBlinkUpdate
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  AbarenbouGelSpawnedBody_RestoreSavedXDuringBlink
    move.w  #0x200, recScreenX(a5)
    bra.w  AbarenbouGelSpawnedBody_PlaceSegments
AbarenbouGelSpawnedBody_RestoreSavedXDuringBlink:
    move.w  abarenbouGelSpawnedBodySavedX(a5), recScreenX(a5)
AbarenbouGelSpawnedBody_PlaceAfterBlinkUpdate:
    bra.w  AbarenbouGelSpawnedBody_PlaceSegments
