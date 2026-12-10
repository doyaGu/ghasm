/* MODULE OWNERSHIP */
/* @module item_bug $01A64C $01ABC8 */
/* @region m68k_code ItemBug_Update $01A64C $01A656 */
/* @region pointer_table ItemBug_PhaseTable $01A656 $01A66A */
/* @region m68k_code ItemBug_Initialize $01A66A $01A6E2 */
/* @region m68k_code ItemBug_TrackPickupTriggers $01A6E2 $01A77E */
/* @region m68k_code ItemBug_DescendAfterCollision $01A77E $01A806 */
/* @region m68k_code ItemBug_BeginPickupTransition $01A806 $01A82E */
/* @region m68k_code ItemBug_WaitPickupTransition $01A82E $01A836 */
/* @region m68k_code ItemBug_UpdateVerticalMotion $01A836 $01A854 */
/* @region m68k_code ItemBug_BeginLaunchedTransition $01A854 $01A8A6 */
/* @region m68k_code ItemBug_MoveTowardTransitionTarget $01A8A6 $01A8CE */
/* @region m68k_code ItemBug_ApplyHorizontalPlacement $01A8CE $01A8F6 */
/* @region m68k_code ItemBug_SpawnReleasedPickup $01A8F6 $01A93E */
/* @region structured_data ItemBug_RandomPickupSelectorTable $01A93E $01A946 */
/* @region m68k_code UndergroundMineItemBugVariant_Update $01A946 $01A950 */
/* @region pointer_table UndergroundMineItemBugVariant_PhaseTable $01A950 $01A964 */
/* @region m68k_code UndergroundMineItemBugVariant_Phases $01A964 $01ABC8 */
/* @external MapCollision_QueryPointPreserveCoordinates $00B94A */
/* @external ItemBug_DefaultAnimation $0E1000 */
/* @external ItemBug_TriggeredAnimation $0E108C */
/* @external PlayfieldBoundary_QueryVerticalPriority $00C31C */
/* @external Random_Next $003630 */
/* END MODULE OWNERSHIP */
/*
 * Item Bug pickup carriers: ordinary camera-linked and Underground Mine
 * screen-relative variants. Both share bob/return motion and a four-slot
 * allocator; damage descent hands the parent to the orbiting-child emitter.
 * The community name is descriptive, not a recovered official proper name.
 */

    .section .rom.item_bug,"ax",@progbits

    .global ItemBug_Update
    .global FindFreeRecord_C800
    .global UndergroundMineItemBugVariant_Update

    .extern MapCollision_QueryPointPreserveCoordinates
    .extern PlayfieldBoundary_QueryVerticalPriority
    .extern ItemBug_DefaultAnimation
    .extern ItemBug_TriggeredAnimation
    .extern Random_Next

    .include "../../gnu/game_ram.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/item_bug_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ ItemBug_Phase, recState
    .equ ItemBug_TransitionTimer, 0x48
    /* BTST/BSET use the high byte; CLR.W resets both bytes. Normal triggers
     * latch one attempt per player even on allocation failure; forced launch
     * records these bits without checking whether they were already set. */
    .equ ItemBug_ReleaseAttemptLatches, 0x4A
    .equ ItemBug_HealthPickupMode, 0x4C
    .equ ItemBug_ReturnTargetX, 0x4E
    .equ ItemBug_BobDisplacementAccumulator, 0x50
    /* Conversion-only WORD clear; no reader of this view is established. */
    .equ ItemBug_EmitterConversionClearWord, 0x5E

    .equ ItemBug_PhaseInitialize, 0x00
    .equ ItemBug_PhaseTrackTriggers, 0x04
    .equ ItemBug_PhaseDescendAfterCollision, 0x08
    .equ ItemBug_PhaseWaitTransition, 0x0C
    .equ ItemBug_PhaseMoveTowardReturnTarget, 0x10
    .equ ItemBug_DefaultScreenX, 0x0080
    .equ ItemBug_InitialVitality, 0x0014
    .equ ItemBug_InitialVerticalVelocity, 0x10000
    .equ ItemBug_RightwardHorizontalVelocity, 0x10000
    .equ ItemBug_LeftwardHorizontalVelocity, 0xFFFF0000 /* @numeric: Q16.16 leftward velocity (-1.0 px/frame), not RAM */
    .equ ItemBug_DescentAcceleration, 0x4000
    .equ ItemBug_DescentVelocityCap, 0x70000
    .equ ItemBug_LaunchedHorizontalVelocity, 0x40000
    .equ ItemBug_HorizontalVelocityStep, 0x20000
    .equ ItemBug_VerticalMotionStep, 0x6000
    .equ ItemBug_StandardRenderState, RecControl_RenderMovingTimedPackedCameraCulled
    .equ ItemBug_UndergroundMineRenderState, 0xEE00
    .equ ItemBug_StandardPickupRenderState, RecControl_RenderMovingCameraCulled
    .equ ItemBug_UndergroundMinePickupRenderState, RecControl_RenderMovingCulled
    .equ ItemBug_UndergroundMinePickupPlacementFlag, 0x0001
    .equ ItemBug_ChildXOffset, 0x0004
    .equ ItemBug_PlayerPickupHalfWidth, 0x0008
    .equ ItemBug_PlayerPickupRange, 0x0010
    .equ ItemBug_ProbeYOffset, 0x0008
    .equ ItemBug_RandomPickupMask, 0x0006
    .equ ItemBug_TransitionTimerSeed, 0x0010
    .equ ItemBug_HealthRecoveryAmount, 0x0014
    /* Both word-timed animations use tile base $480 and common VRAM $B000
     * art at tiles $59E..$5BB; they are not an Item Bug-specific tile upload. */

/*
 * Ordinary placed/scripted carrier. Init falls through tracking in this call.
 * @input A5.l record with phase WORD 0/4/8/$C/$10; init parameter bit 2
 *        chooses health, bit 15 retains constructor X and selects leftward
 * @input retained XY fractions/priority/policy/links; phase-local latch byte,
 *        bob accumulator LONG, transition timer WORD and return X WORD
 * @input active-player BYTE/player X WORDs, initialized map/playfield and PRNG
 * @trash A0 A1 D0 D1 D2 D4 D5
 * @effect writes own phase/render/collision/motion or deferred $0070 handoff;
 *         may construct one C800 pickup and advance PRNG state for a weapon
 * @note A2..A6/D3/D6/D7 preserved, balanced stack; no public CCR or queues/ports.
 *       No local vitality/death test. Failed release retains player latches;
 *       reset does not reset bob accumulator/Y motion. Released child phase,
 *       XY fractions and collision fields survive. Health +50 is recovery,
 *       not a delay; weapon release does not write that word.
 */
ItemBug_Update:
    move.w  ItemBug_Phase(a5), d0
    movea.l  ItemBug_PhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Five LONG pointers, indexed by the phase's WORD byte offset.
 */

ItemBug_PhaseTable:
    .4byte  ItemBug_Initialize /* phase $00 */
    .4byte  ItemBug_TrackPickupTriggers /* phase $04 */
    .4byte  ItemBug_DescendAfterCollision /* phase $08 */
    .4byte  ItemBug_WaitPickupTransition /* phase $0C */
    .4byte  ItemBug_MoveTowardTransitionTarget /* phase $10 */

/*
 * Initialize selector $0144 from its placement flags. Bit $0004 selects a
 * Vitality-Up pickup; otherwise a weapon component is chosen randomly. Bit
 * $8000 retains constructor X and selects leftward motion; clear forces X=$80.
 */
ItemBug_Initialize:
    move.w  ItemBug_PlacementFlags(a5), d0
    andi.w  #ItemBug_HealthPickupFlag, d0
    move.w  d0, ItemBug_HealthPickupMode(a5)
    andi.w  #ItemBug_KeepConfiguredXFlag, ItemBug_PlacementFlags(a5)
    bne.opt  ItemBug_KeepConfiguredHorizontalPlacement
    move.w  #ItemBug_DefaultScreenX, recScreenX(a5)
ItemBug_KeepConfiguredHorizontalPlacement:
    move.w  #ItemBug_StandardRenderState, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.w  #ItemBug_InitialVitality, recVitality(a5)
    move.w  #0x480|VDP_TilePriority, recTileAttributes(a5)
    bsr.w  ItemBug_ApplyHorizontalPlacement
    move.l  #ItemBug_InitialVerticalVelocity, recMotionY(a5)
    clr.w  ItemBug_ReleaseAttemptLatches(a5)
    clr.l  ItemBug_BobDisplacementAccumulator(a5)
    move.b  #(1<<SolidFace_TopBit), recSolidSideMask(a5)
ItemBug_ResetAppearanceAndTracking:
    /* Reset motion X/appearance/phase/status, then track in this same call.
     * Player latches and LONG bob accumulator/Y motion remain, including
     * failed release attempts. */
    move.l  #ItemBug_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bsr.w  ItemBug_ApplyHorizontalPlacement
    clr.b  recCollisionStatus(a5)
    move.w  #ItemBug_PhaseTrackTriggers, ItemBug_Phase(a5)

ItemBug_TrackPickupTriggers:
    /* Damage-list-0 contact takes precedence over list 2 and player proximity. */
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.opt  ItemBug_EnterDescentAfterDamageContact
    bclr  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  ItemBug_CheckPlayerPickupProximity
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.w  ItemBug_BeginLaunchedTransition
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.opt  ItemBug_CheckSecondaryCollisionTrigger
    bset  #ActivePlayer1Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.w  ItemBug_BeginPickupTransition
ItemBug_CheckSecondaryCollisionTrigger:
    btst  #CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    beq.opt  ItemBug_CheckPlayerPickupProximity
    bset  #ActivePlayer2Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.w  ItemBug_BeginPickupTransition
ItemBug_CheckPlayerPickupProximity:
    /* X-only wrapped interval: -8 <= playerX-carrierX <= +7; no Y test. */
    move.w  recScreenX(a5), d0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ItemBug_CheckPlayerTwoPickupProximity
    move.w  Player1ScreenX.w, d1
    sub.w  d0, d1
    addq.w  #ItemBug_PlayerPickupHalfWidth, d1
    cmpi.w  #ItemBug_PlayerPickupRange, d1
    bcc.opt  ItemBug_CheckPlayerTwoPickupProximity
    bset  #ActivePlayer1Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.w  ItemBug_BeginPickupTransition
ItemBug_CheckPlayerTwoPickupProximity:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ItemBug_AdvanceVerticalMotion
    move.w  Player2ScreenX.w, d1
    sub.w  d0, d1
    addq.w  #ItemBug_PlayerPickupHalfWidth, d1
    cmpi.w  #ItemBug_PlayerPickupRange, d1
    bcc.opt  ItemBug_AdvanceVerticalMotion
    bset  #ActivePlayer2Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.w  ItemBug_BeginPickupTransition
ItemBug_AdvanceVerticalMotion:
    bra.w  ItemBug_UpdateVerticalMotion
ItemBug_EnterDescentAfterDamageContact:
    move.w  #ItemBug_PhaseDescendAfterCollision, ItemBug_Phase(a5)

ItemBug_DescendAfterCollision:
    /* Solid top contact, center or lower map/playfield probes end descent.
     * Signed BLT caps the post-add velocity at +7; emitter init is next dispatch. */
    addi.l  #ItemBug_DescentAcceleration, recMotionY(a5)
    cmpi.l  #ItemBug_DescentVelocityCap, recMotionY(a5)
    blt.opt  ItemBug_CheckDescentCollision
    move.l  #ItemBug_DescentVelocityCap, recMotionY(a5)
ItemBug_CheckDescentCollision:
    btst  #CollisionStatus_SolidSubjectBit, recCollisionStatus(a5)
    beq.opt  ItemBug_ProbeDescentCollision
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  ItemBug_ConvertAfterDescentCollision
ItemBug_ProbeDescentCollision:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPointPreserveCoordinates
    bne.opt  ItemBug_ConvertAfterDescentCollision
/*
 * The map is clear; reject a point that reaches an active Y playfield edge.
 */
    jsr  PlayfieldBoundary_QueryVerticalPriority
    tst.w  d2
    bne.opt  ItemBug_ConvertAfterDescentCollision
    addq.w  #ItemBug_ProbeYOffset, d1
    jsr  MapCollision_QueryPointPreserveCoordinates
    bne.opt  ItemBug_ConvertAfterDescentCollision
/*
 * Repeat at the lower probe point.
 */
    jsr  PlayfieldBoundary_QueryVerticalPriority
    tst.w  d2
    beq.opt  ItemBug_ReturnAfterDescentProbe
ItemBug_ConvertAfterDescentCollision:
    move.w  #ObjectSelector_OrbitingChildEmitter, recType(a5)
    clr.w  ItemBug_Phase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  ItemBug_EmitterConversionClearWord(a5)
    bsr.w  FindFreeRecord_C800
    bne.opt  ItemBug_ReturnAfterDescentProbe
    bsr.w  ItemBug_SpawnReleasedPickup
ItemBug_ReturnAfterDescentProbe:
    rts

ItemBug_BeginPickupTransition:
    /* Failure restores flight but does not undo the already-set player latch.
     * Seed $10 falls through decrement here: sixteen calls including this one.
     * Reset uses equality-to-zero, not negative underflow. */
    move.l  #ItemBug_TriggeredAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    bsr.w  FindFreeRecord_C800
    bne.w  ItemBug_ResetAppearanceAndTracking
    bsr.w  ItemBug_SpawnReleasedPickup
    move.w  #ItemBug_TransitionTimerSeed, ItemBug_TransitionTimer(a5)
    move.w  #ItemBug_PhaseWaitTransition, ItemBug_Phase(a5)

ItemBug_WaitPickupTransition:
    subq.w  #0x1, ItemBug_TransitionTimer(a5)
    beq.w  ItemBug_ResetAppearanceAndTracking

ItemBug_UpdateVerticalMotion:
    /* Integrate a private LONG displacement, then steer Y velocity toward zero
     * displacement. Engine motion separately integrates actual screen Y. */
    move.l  #ItemBug_VerticalMotionStep, d1
    move.l  recMotionY(a5), d0
    add.l  d0, ItemBug_BobDisplacementAccumulator(a5)
    bmi.opt  ItemBug_IncreaseVerticalMotion
    sub.l  d1, recMotionY(a5)
    rts
ItemBug_IncreaseVerticalMotion:
    add.l  d1, recMotionY(a5)
    rts

ItemBug_BeginLaunchedTransition:
    /* Attack-tag route records owners without testing old latches, so this
     * forced release may repeat; unlike proximity it is not one-shot per player. */
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.opt  ItemBug_CheckSecondaryLaunchTrigger
    bset  #ActivePlayer1Bit, ItemBug_ReleaseAttemptLatches(a5)
ItemBug_CheckSecondaryLaunchTrigger:
    btst  #CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    beq.opt  ItemBug_PrepareLaunchedAppearance
    bset  #ActivePlayer2Bit, ItemBug_ReleaseAttemptLatches(a5)
ItemBug_PrepareLaunchedAppearance:
    move.l  #ItemBug_TriggeredAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #ItemBug_LaunchedHorizontalVelocity, recMotionX(a5)
    move.w  recScreenX(a5), ItemBug_ReturnTargetX(a5)
    bsr.w  FindFreeRecord_C800
    bne.w  ItemBug_ResetAppearanceAndTracking
    bsr.opt  ItemBug_SpawnReleasedPickup
    move.w  #ItemBug_TransitionTimerSeed, ItemBug_TransitionTimer(a5)
    move.w  #ItemBug_PhaseMoveTowardReturnTarget, ItemBug_Phase(a5)

ItemBug_MoveTowardTransitionTarget:
    subq.w  #0x1, ItemBug_TransitionTimer(a5)
    beq.w  ItemBug_ResetAppearanceAndTracking
    bsr.s  ItemBug_UpdateVerticalMotion
ItemBug_AdjustHorizontalVelocityTowardReturnTarget:
    /* Unsigned WORD X comparison; equality selects the subtract branch.
     * This accelerates toward captured X, without clamping either velocity. */
    move.l  #ItemBug_HorizontalVelocityStep, d1
    move.w  recScreenX(a5), d0
    cmp.w  ItemBug_ReturnTargetX(a5), d0
    bcs.opt  ItemBug_IncreaseHorizontalVelocity
    sub.l  d1, recMotionX(a5)
    rts
ItemBug_IncreaseHorizontalVelocity:
    add.l  d1, recMotionX(a5)
    rts

ItemBug_ApplyHorizontalPlacement:
    tst.w  ItemBug_PlacementFlags(a5)
    bmi.opt  ItemBug_ApplyLeftwardPlacement
    move.l  #ItemBug_RightwardHorizontalVelocity, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
ItemBug_ApplyLeftwardPlacement:
    move.l  #ItemBug_LeftwardHorizontalVelocity, recMotionX(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

ItemBug_SpawnReleasedPickup:
    /* A0 is an already-found slot. No initialization/phase dispatch here.
     * Both routes retain fractions and phase; only health seeds recovery. */
    tst.w  ItemBug_HealthPickupMode(a5)
    beq.opt  ItemBug_SelectRandomPickupSelector
    move.w  #ObjectSelector_RecordHealthPickup, recType(a0)
    move.w  #ItemBug_HealthRecoveryAmount, PlayerHealthPickup_RecoveryAmount(a0)
    bra.opt  ItemBug_InitializeReleasedPickupRecord
ItemBug_SelectRandomPickupSelector:
    jsr  Random_Next.l
    andi.w  #ItemBug_RandomPickupMask, d0
    move.w  ItemBug_RandomPickupSelectorTable(pc, d0.w), recType(a0)
ItemBug_InitializeReleasedPickupRecord:
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    addq.w  #ItemBug_ChildXOffset, recScreenX(a0)
    move.w  #ItemBug_StandardPickupRenderState, recRenderState(a0)
    clr.w  recObjectParameter(a0)
    rts

/*
 * Four weapon selectors; PRNG low WORD & 6 is their two-byte row offset.
 */
ItemBug_RandomPickupSelectorTable:
    .2byte  ObjectSelector_ForcePickup
    .2byte  ObjectSelector_LightningPickup
    .2byte  ObjectSelector_ChaserPickup
    .2byte  ObjectSelector_FlamePickup

/*
 * Mine-scripted carrier: same release/bob/return contract as the ordinary form,
 * but screen-relative render and only a lower-point terrain/playfield probe.
 * @input A5.l record with phase WORD 0/4/8/$C/$10; constructor parameter
 *        $8000/$8004 and integer XY; phase is not cleared by its producer
 * @input retained fractions/priority/policy/secondary bounds/solid mask;
 *        phase-local latches, bob accumulator LONG, timer WORD and return X
 * @input active-player BYTE/player X WORDs, initialized map/playfield and PRNG
 * @trash A0 A1 D0 D1 D2 D4 D5
 * @effect own lifecycle or deferred $0070 handoff; C800 child and optional PRNG
 * @note A2..A6/D3/D6/D7 preserved, balanced stack; no public CCR or queues/ports.
 *       Child render $8E00 initially omits camera linkage; parameter 1 has no
 *       reader in the shared pickup handler. Failure retains latches; this
 *       owner never tests vitality. Secondary bounds/solid mask are not reset.
 */
UndergroundMineItemBugVariant_Update:
    move.w  ItemBug_Phase(a5), d0
    movea.l  UndergroundMineItemBugVariant_PhaseTable(pc, d0.w), a0
    jmp  (a0)

/*
 * ItemBug_Phase is maintained as byte offsets
 * $00/$04/$08/$0C/$10.
 */
UndergroundMineItemBugVariant_PhaseTable:
    .4byte  UndergroundMineItemBugVariant_Initialize /* phase $00 */
    .4byte  UndergroundMineItemBugVariant_TrackPickupTriggers /* phase $04 */
    .4byte  UndergroundMineItemBugVariant_DescendAfterCollision /* phase $08 */
    .4byte  UndergroundMineItemBugVariant_WaitPickupTransition /* phase $0C */
    .4byte  UndergroundMineItemBugVariant_MoveTowardTransitionTarget /* phase $10 */

UndergroundMineItemBugVariant_Initialize:
    move.w  ItemBug_PlacementFlags(a5), d0
    andi.w  #ItemBug_HealthPickupFlag, d0
    move.w  d0, ItemBug_HealthPickupMode(a5)
    andi.w  #ItemBug_KeepConfiguredXFlag, ItemBug_PlacementFlags(a5)
    bne.opt  UndergroundMineItemBugVariant_KeepConfiguredHorizontalPlacement
    move.w  #ItemBug_DefaultScreenX, recScreenX(a5)
UndergroundMineItemBugVariant_KeepConfiguredHorizontalPlacement:
    move.w  #ItemBug_UndergroundMineRenderState, recRenderState(a5)
    move.b  #(1<<CollisionList0Bit|1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #ItemBug_InitialVitality, recVitality(a5)
    move.w  #0x480|VDP_TilePriority, recTileAttributes(a5)
    bsr.w  ItemBug_ApplyHorizontalPlacement
    move.l  #ItemBug_InitialVerticalVelocity, recMotionY(a5)
    clr.w  ItemBug_ReleaseAttemptLatches(a5)
    clr.l  ItemBug_BobDisplacementAccumulator(a5)
UndergroundMineItemBugVariant_ResetAppearanceAndTracking:
    move.l  #ItemBug_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bsr.w  ItemBug_ApplyHorizontalPlacement
    clr.b  recCollisionStatus(a5)
    move.w  #ItemBug_PhaseTrackTriggers, ItemBug_Phase(a5)
UndergroundMineItemBugVariant_TrackPickupTriggers:
    bclr  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a5)
    bne.opt  UndergroundMineItemBugVariant_EnterDescentAfterDamageContact
    bclr  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  UndergroundMineItemBugVariant_CheckPlayerPickupProximity
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.w  UndergroundMineItemBugVariant_BeginLaunchedTransition
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.opt  UndergroundMineItemBugVariant_CheckSecondaryCollisionTrigger
    bset  #ActivePlayer1Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.w  UndergroundMineItemBugVariant_BeginPickupTransition
UndergroundMineItemBugVariant_CheckSecondaryCollisionTrigger:
    btst  #CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    beq.opt  UndergroundMineItemBugVariant_CheckPlayerPickupProximity
    bset  #ActivePlayer2Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.w  UndergroundMineItemBugVariant_BeginPickupTransition
UndergroundMineItemBugVariant_CheckPlayerPickupProximity:
    move.w  recScreenX(a5), d0
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  UndergroundMineItemBugVariant_CheckPlayerTwoPickupProximity
    move.w  Player1ScreenX.w, d1
    sub.w  d0, d1
    addq.w  #ItemBug_PlayerPickupHalfWidth, d1
    cmpi.w  #ItemBug_PlayerPickupRange, d1
    bcc.opt  UndergroundMineItemBugVariant_CheckPlayerTwoPickupProximity
    bset  #ActivePlayer1Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.opt  UndergroundMineItemBugVariant_BeginPickupTransition
UndergroundMineItemBugVariant_CheckPlayerTwoPickupProximity:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  UndergroundMineItemBugVariant_AdvanceVerticalMotion
    move.w  Player2ScreenX.w, d1
    sub.w  d0, d1
    addq.w  #ItemBug_PlayerPickupHalfWidth, d1
    cmpi.w  #ItemBug_PlayerPickupRange, d1
    bcc.opt  UndergroundMineItemBugVariant_AdvanceVerticalMotion
    bset  #ActivePlayer2Bit, ItemBug_ReleaseAttemptLatches(a5)
    beq.opt  UndergroundMineItemBugVariant_BeginPickupTransition
UndergroundMineItemBugVariant_AdvanceVerticalMotion:
    bra.w  ItemBug_UpdateVerticalMotion
UndergroundMineItemBugVariant_EnterDescentAfterDamageContact:
    move.w  #ItemBug_PhaseDescendAfterCollision, ItemBug_Phase(a5)
UndergroundMineItemBugVariant_DescendAfterCollision:
    addi.l  #ItemBug_DescentAcceleration, recMotionY(a5)
    cmpi.l  #ItemBug_DescentVelocityCap, recMotionY(a5)
    blt.opt  UndergroundMineItemBugVariant_CheckDescentVelocityCap
    move.l  #ItemBug_DescentVelocityCap, recMotionY(a5)
UndergroundMineItemBugVariant_CheckDescentVelocityCap:
    /* Unlike ordinary form: no solid-status or center-point probe. */
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #ItemBug_ProbeYOffset, d1
    jsr  MapCollision_QueryPointPreserveCoordinates.l
    bne.opt  UndergroundMineItemBugVariant_ConvertAfterDescentCollision
    jsr  PlayfieldBoundary_QueryVerticalPriority.l
    tst.w  d2
    beq.opt  UndergroundMineItemBugVariant_ReturnAfterDescentProbe
UndergroundMineItemBugVariant_ConvertAfterDescentCollision:
    move.w  #ObjectSelector_OrbitingChildEmitter, recType(a5)
    clr.w  ItemBug_Phase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  ItemBug_EmitterConversionClearWord(a5)
    bsr.w  FindFreeRecord_C800
    bne.opt  UndergroundMineItemBugVariant_ReturnAfterDescentProbe
    bsr.w  UndergroundMineItemBugVariant_SpawnReleasedPickup
UndergroundMineItemBugVariant_ReturnAfterDescentProbe:
    rts
UndergroundMineItemBugVariant_BeginPickupTransition:
    move.l  #ItemBug_TriggeredAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    bsr.w  FindFreeRecord_C800
    bne.w  UndergroundMineItemBugVariant_ResetAppearanceAndTracking
    bsr.opt  UndergroundMineItemBugVariant_SpawnReleasedPickup
    move.w  #ItemBug_TransitionTimerSeed, ItemBug_TransitionTimer(a5)
    move.w  #ItemBug_PhaseWaitTransition, ItemBug_Phase(a5)
UndergroundMineItemBugVariant_WaitPickupTransition:
    subq.w  #0x1, ItemBug_TransitionTimer(a5)
    beq.w  UndergroundMineItemBugVariant_ResetAppearanceAndTracking
    bra.w  ItemBug_UpdateVerticalMotion
UndergroundMineItemBugVariant_BeginLaunchedTransition:
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.opt  UndergroundMineItemBugVariant_CheckSecondaryLaunchTrigger
    bset  #ActivePlayer1Bit, ItemBug_ReleaseAttemptLatches(a5)
UndergroundMineItemBugVariant_CheckSecondaryLaunchTrigger:
    btst  #CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    beq.opt  UndergroundMineItemBugVariant_PrepareLaunchedAppearance
    bset  #ActivePlayer2Bit, ItemBug_ReleaseAttemptLatches(a5)
UndergroundMineItemBugVariant_PrepareLaunchedAppearance:
    move.l  #ItemBug_TriggeredAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #ItemBug_LaunchedHorizontalVelocity, recMotionX(a5)
    move.w  recScreenX(a5), ItemBug_ReturnTargetX(a5)
    bsr.opt  FindFreeRecord_C800
    bne.w  UndergroundMineItemBugVariant_ResetAppearanceAndTracking
    bsr.opt  UndergroundMineItemBugVariant_SpawnReleasedPickup
    move.w  #ItemBug_TransitionTimerSeed, ItemBug_TransitionTimer(a5)
    move.w  #ItemBug_PhaseMoveTowardReturnTarget, ItemBug_Phase(a5)
UndergroundMineItemBugVariant_MoveTowardTransitionTarget:
    subq.w  #0x1, ItemBug_TransitionTimer(a5)
    beq.w  UndergroundMineItemBugVariant_ResetAppearanceAndTracking
    bsr.w  ItemBug_UpdateVerticalMotion
    bra.w  ItemBug_AdjustHorizontalVelocityTowardReturnTarget
UndergroundMineItemBugVariant_SpawnReleasedPickup:
    tst.w  ItemBug_HealthPickupMode(a5)
    beq.opt  UndergroundMineItemBugVariant_SelectRandomPickupSelector
    move.w  #ObjectSelector_RecordHealthPickup, recType(a0)
    move.w  #ItemBug_HealthRecoveryAmount, PlayerHealthPickup_RecoveryAmount(a0)
    bra.opt  UndergroundMineItemBugVariant_InitializeReleasedPickupRecord
UndergroundMineItemBugVariant_SelectRandomPickupSelector:
    jsr  Random_Next.l
    andi.w  #ItemBug_RandomPickupMask, d0
    lea.l  ItemBug_RandomPickupSelectorTable(pc), a1
    move.w  (a1, d0.w), recType(a0)
UndergroundMineItemBugVariant_InitializeReleasedPickupRecord:
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addq.w  #ItemBug_ChildXOffset, recScreenX(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    move.w  #ItemBug_UndergroundMinePickupRenderState, recRenderState(a0)
    move.w  #ItemBug_UndergroundMinePickupPlacementFlag, recObjectParameter(a0)
    rts
/*
 * Read-only first-free search of C800/C860/C8C0/C920. C980 is excluded.
 * @output A0.l first selector-zero slot on success, C980 endpoint on failure
 * @output A1.l C980 endpoint on either path
 * @output CCR Z=1 success, Z=0 exhaustion; N/V/C=0, X preserved
 * @trash A0 A1
 * @effect no memory writes: does not clear or reserve the returned record
 * @note All D registers/A2..A6 preserved; balanced stack; no queues/ports.
 */
FindFreeRecord_C800:
    lea.l  MainObjectPoolStart.w, a0
    lea.l  MainObjectPoolC800End.w, a1
FindFreeRecord_C800_ProbeNextRecord:
    tst.w  recType(a0)
    beq.opt  FindFreeRecord_C800_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.l  a1, a0
    bcs.s  FindFreeRecord_C800_ProbeNextRecord
    andi.b  #0xfb, ccr
FindFreeRecord_C800_Return:
    rts
