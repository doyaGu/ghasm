/* MODULE OWNERSHIP */
/* @module dice_palace_pit_and_curry_rice $0429F8 $043CDE */
/* @region m68k_code dice_palace_pit_update $0429F8 $042A40 */
/* @region pointer_table dice_palace_pit_lifecycle_phase_table $042A40 $042A5C */
/* @region m68k_code dice_palace_pit_lifecycle_phases00_18 $042A5C $042B16 */
/* @region structured_data dice_palace_pit_hazard_last_slot_index $042B16 $042B2A */
/* @region m68k_code dice_palace_pit_lifecycle_phases04_18 $042B2A $042C90 */
/* @region pointer_table dice_palace_pit_target_lifecycle_phase_table $042C90 $042C98 */
/* @region m68k_code dice_palace_pit_target_lifecycle_phases $042C98 $042CFE */
/* @region structured_data dice_palace_pit_target_launch_speeds $042CFE $042D02 */
/* @region m68k_code dice_palace_pit_target_bounce_lifecycle $042D02 $04305C */
/* @region pointer_table curry_rice_lifecycle_phase_table $04305C $0430CC */
/* @region m68k_code curry_rice_lifecycle_phases00_6c $0430CC $04356A */
/* @region structured_data curry_rice_angle_by_frame $04356A $04357A */
/* @region m68k_code curry_rice_lifecycle_phases48_5c $04357A $043A16 */
/* @region structured_data curry_rice_follower_pose_tables $043A16 $043A6A */
/* @region m68k_code curry_rice_select_lifecycle_phase_from_player_position $043A6A $043B0A */
/* @region structured_data curry_rice_rank_thresholds $043B0A $043B1A */
/* @region m68k_code curry_rice_lifecycle_phase_support $043B1A $043C6E */
/* @region structured_data curry_rice_animation_tables $043C6E $043C7A */
/* @region m68k_code curry_rice_particle_support $043C7A $043CDE */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_SmokePuffPal3Short $0564FC */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace Pit director/target row and the separate Curry Rice formation.
 * Pit breaks its five-record body into appearance fragments after targets clear.
 * Curry Rice controls fourteen polar followers, collision reactions and defeat.
 * Both roots return in place to the board; only Curry's normal return restores
 * the player's weapon-selection mode. Generic services own integration/SAT.
 * The exported anchor translator is shared with Swapping Reg and Stage 5.
 * One private reanchor gate has no known incoming route.
 */

    .section .rom.dice_palace_pit_and_curry_rice,"ax",@progbits

    .global MoveRecordsWithLeader
    .global DicePalacePitEncounter_Update
    .global DicePalacePitBouncingTarget_Update
    .global CurryRice_Update

    .extern AwardScore
    .extern FindFreeRecord_D400
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_SmokePuffPal3Short

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/objects/formation_translation_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_vdp.inc"

    .equ DicePalaceEncounterMovingRenderControl, RecControl_RenderEnabled+RecControl_ApplyMotionX+RecControl_ApplyMotionY
    .equ SolidContact_None, 0
    .equ CurryRice_FlickerBit, 0

/*
 * @input A5.l C980 Pit root; five body slots and up to six target slots writable
 *        phase $00..$18 by four, difficulty even $00..$06; board globals valid
 * @trash D0 D1 D5 D6 D7 A0 A1
 * @preserve D2-D4 A2-A6
 * @effect partial fixed-slot construction, patrol/body placement, breakup,
 *         score/sound/fragment allocation and common board conversion
 * @note Nonzero mask preempts invalid/disabled selection; zero bypasses only
 *       the gate. Unsuppressed return requires a preterminal slot. Timers exit
 *       on underflow; failed partner allocation retains a converted fragment
 *       and still awards its pair score/cue. No rollback or queue guard.
 *       Generic frame services integrate motion/publish contacts/SAT; no local
 *       ports. CCR internal, upper SR retained, SP balanced; A5 retained.
 * @evidence Confirmed
 */
DicePalacePitEncounter_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  DicePalacePit_DispatchLifecyclePhase
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  DicePalacePit_CheckActivePlayer1
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  DicePalacePit_SuppressBoardUpdate
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  DicePalacePit_DispatchLifecyclePhase
    bra.opt  DicePalacePit_SuppressBoardUpdate
DicePalacePit_CheckActivePlayer1:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  DicePalacePit_DispatchLifecyclePhase
DicePalacePit_SuppressBoardUpdate:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard(pc)
DicePalacePit_DispatchLifecyclePhase:
    movea.w  dicePalacePitState(a5), a0
    movea.l  DicePalacePit_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

DicePalacePit_LifecyclePhaseTable:
    .4byte  DicePalacePit_InitializeLinkedBody /* phase $00 */
    .4byte  DicePalacePit_WaitBannerAndSpawnTargets /* phase $04 */
    .4byte  DicePalacePit_PatrolUntilTargetsClear /* phase $08 */
    .4byte  DicePalacePit_ExplodeOuterPair /* phase $0C */
    .4byte  DicePalacePit_ExplodeInnerPair /* phase $10 */
    .4byte  DicePalacePit_ExplodeDirector /* phase $14 */
    .4byte  DicePalacePit_ReturnDelay /* phase $18 */

DicePalacePit_InitializeLinkedBody:
    addq.w  #0x4, dicePalacePitState(a5)
    movea.w  a5, a0
    move.w  #DicePalacePitBodyRecordCount-1, d7
DicePalacePit_InitializeLinkedBodyLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x330|VDP_TilePalette1, recTileAttributes(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a0)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-14, 14, -14, 14), recPrimaryBoundsLocalTop(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, DicePalacePit_InitializeLinkedBodyLoop
    move.w  #ObjectSelector_DicePalacePitEncounter, recType(a5)
    move.w  #DicePalaceEncounterMovingRenderControl, recRenderState(a5)
    move.b  #0x4, recRenderPriorityBucket(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #0x3f, dicePalacePitBodySpread(a5)
    move.w  #0x2320, DicePalacePitOuterUpperRecord+recTileAttributes.w
    move.w  #0x3320, DicePalacePitOuterLowerRecord+recTileAttributes.w
    rts
DicePalacePit_SpawnHazardRow:
    movea.w  #DicePalacePitTargetRow, a0
    movea.l  #DicePalacePit_HazardLastSlotIndexByDifficulty, a1
    move.w  DifficultySetting.w, d0
    move.w  (a1, d0.w), d7
    move.w  d7, dicePalacePitTargetDbraCount(a5)
    moveq  #0, d0
    movea.l  #DicePalacePit_SpawnColumns, a1
DicePalacePit_SpawnHazardRowLoop:
    move.w  #ObjectSelector_DicePalacePitBouncingTarget, recType(a0)
    move.w  #DicePalacePitBouncingTarget_Phase_EnterLaunchPhase, dicePalacePitTargetState(a0)
    move.w  (a1, d0.w), recScreenX(a0)
    move.w  #0x80, recScreenY(a0)
    addq.w  #0x2, d0
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, DicePalacePit_SpawnHazardRowLoop
    rts

/*
 * Indexed by DifficultySetting; DBRA terminal values 1/3/5/5 produce
 * 2/4/6/6 targets.
 */
DicePalacePit_HazardLastSlotIndexByDifficulty:
    .2byte  0x0001,0x0003,0x0005,0x0005
DicePalacePit_SpawnColumns:
    .2byte  0x0100,0x0140,0x00D0,0x0170,0x00B0,0x0190

DicePalacePit_WaitBannerAndSpawnTargets:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.opt  DicePalacePit_UpdateAfterBannerCheck
    addq.w  #0x4, dicePalacePitState(a5)
    bsr.opt  DicePalacePit_SpawnHazardRow
DicePalacePit_UpdateAfterBannerCheck:
    bra.w  DicePalacePitEncounter_UpdateLinkedBodyPositions
DicePalacePit_PatrolUntilTargetsClear:
    bsr.w  DicePalacePit_ReverseHorizontalVelocityAtBounds
    bsr.w  DicePalacePitEncounter_UpdateFollowerVerticalSpread
    bsr.w  DicePalacePitEncounter_UpdateLinkedBodyPositions
    bra.w  DicePalacePit_CheckHazardRowCleared
DicePalacePit_ExplodeOuterPair:
    subq.w  #0x1, dicePalacePitPhaseTimer(a5)
    bpl.opt  DicePalacePit_OuterExplosionTimerActive
    addq.w  #0x4, dicePalacePitState(a5)
    move.w  #0x10, dicePalacePitPhaseTimer(a5)
    movea.w  #DicePalacePitOuterUpperRecord, a0
    move.l  #-0x18000, d7
    bsr.w  DicePalacePit_ExplodeBodyPair
    movea.w  #DicePalacePitOuterLowerRecord, a0
    move.l  #0x18000, d7
    bsr.w  DicePalacePit_ExplodeBodyPair
DicePalacePit_OuterExplosionTimerActive:
    rts
DicePalacePit_ExplodeInnerPair:
    subq.w  #0x1, dicePalacePitPhaseTimer(a5)
    bpl.opt  DicePalacePit_InnerExplosionTimerActive
    addq.w  #0x4, dicePalacePitState(a5)
    move.w  #0x10, dicePalacePitPhaseTimer(a5)
    movea.w  #DicePalacePitInnerUpperRecord, a0
    move.l  #-0xc000, d7
    bsr.w  DicePalacePit_ExplodeBodyPair
    movea.w  #DicePalacePitInnerLowerRecord, a0
    move.l  #0xc000, d7
    bsr.w  DicePalacePit_ExplodeBodyPair
DicePalacePit_InnerExplosionTimerActive:
    rts
DicePalacePit_ExplodeDirector:
    subq.w  #0x1, dicePalacePitPhaseTimer(a5)
    bpl.opt  DicePalacePit_DirectorExplosionTimerActive
    addq.w  #0x4, dicePalacePitState(a5)
    move.w  #0x40, dicePalacePitPhaseTimer(a5)
    jsr  FindFreeRecord_D400.l
    bne.opt  DicePalacePit_HideDirector
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    moveq  #0, d7
    bsr.w  DicePalacePit_ExplodeBodyPair
DicePalacePit_HideDirector:
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
DicePalacePit_DirectorExplosionTimerActive:
    rts
DicePalacePit_ReturnDelay:
    subq.w  #0x1, dicePalacePitPhaseTimer(a5)
    bpl.opt  DicePalacePit_ReturnDelayActive
    jsr  DicePalaceEncounter_ReturnToBoard(pc)
DicePalacePit_ReturnDelayActive:
    rts
/*
 * @input A5.l writable Pit target, phase zero/four and retained row coordinates
 * @trash D0 A0 A1
 * @preserve D1-D7 A2-A6
 * @effect PRNG/partial render/contact initialization, flash/banner, boundary
 *         velocity words and in-place paired-radial conversion/score on defeat
 * @note Vitality is tested before phase zero; a negative reused value bypasses
 *       launch. Initial velocity writes only integer WORDs, not fractions or
 *       damage. Positive flash timer decrements without rechecking hits; at
 *       timer one the flash persists until the next update. No immediate cue
 *       on defeat; the shared emitter owns it. Generic services integrate and
 *       render. CCR internal, upper SR retained, SP balanced; no local ports.
 * @evidence Confirmed
 */
DicePalacePitBouncingTarget_Update:
    move.w  recVitality(a5), d0
    bpl.opt  DicePalacePitBouncingTarget_ProcessActiveTarget
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    move.w  #DicePalacePitBouncingTarget_Phase_EnterLaunchPhase, dicePalacePitTargetState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a5)
    move.w  #0x4, PairedRadialEmitter_LastChildIndex(a5)
    move.w  #0x8, PairedRadialEmitter_AngleStep(a5)
    move.l  #0x2590, d0 /* 2,590 pts (BCD) */
    jsr  AwardScore.l
    rts
DicePalacePitBouncingTarget_ProcessActiveTarget:
    move.w  dicePalacePitTargetHitFlashTimer(a5), d0
    beq.opt  DicePalacePitBouncingTarget_CheckCollisionFlash
    bmi.opt  DicePalacePitBouncingTarget_CheckCollisionFlash
    subq.w  #0x1, dicePalacePitTargetHitFlashTimer(a5)
    bra.opt  DicePalacePitBouncingTarget_DispatchLifecyclePhase
DicePalacePitBouncingTarget_CheckCollisionFlash:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  DicePalacePitBouncingTarget_SetNormalMapping
    move.w  #BannerMode_BossBarWaitForTarget, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.w  #0x310, recTileAttributes(a5)
    move.w  #0x6, dicePalacePitTargetHitFlashTimer(a5)
    bra.opt  DicePalacePitBouncingTarget_DispatchLifecyclePhase
DicePalacePitBouncingTarget_SetNormalMapping:
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
DicePalacePitBouncingTarget_DispatchLifecyclePhase:
    movea.w  dicePalacePitTargetState(a5), a0
    movea.l  DicePalacePitBouncingTarget_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

DicePalacePitBouncingTarget_LifecyclePhaseTable:
    .4byte  DicePalacePitBouncingTarget_EnterLaunchPhase /* phase $00 */
    .4byte  DicePalacePitBouncingTarget_TraverseAndBounce /* phase $04 */

DicePalacePitBouncingTarget_EnterLaunchPhase:
    jsr  Random_Next.l
    addq.w  #0x4, dicePalacePitTargetState(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    move.w  #DicePalaceEncounterMovingRenderControl, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.l  #RecBounds(-12, 12, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-14, 14, -14, 14), recPrimaryBoundsLocalTop(a5)
    movea.l  #DicePalacePitBouncingTarget_LaunchSpeeds, a0
    move.w  RandomState.w, d0
    andi.w  #0x2, d0
    move.w  (a0, d0.w), recMotionX(a5)
    move.w  #0xffff, recMotionY(a5)
    move.w  #0x17f, recVitality(a5)
    rts

/*
 * Indexed by bit 1 of the random word at RandomState.
 */
DicePalacePitBouncingTarget_LaunchSpeeds:
    .2byte  0x0001,0xFFFF

DicePalacePitBouncingTarget_TraverseAndBounce:
    bsr.w  DicePalacePitBouncingTarget_BounceWithinArena
    move.b  #SolidContact_None, recSolidContactFlags(a5)
    rts

/*
 * Copy the director's center into four linked body records. The outer pair
 * receives recMotionX and the full vertical spread at +$48; the inner pair
 * receives center X/Y and half the vertical spread, but no velocity copy.
 */
DicePalacePitEncounter_UpdateLinkedBodyPositions:
    move.w  recScreenY(a5), d7
    sub.w  dicePalacePitBodySpread(a5), d7
    move.w  d7, DicePalacePitOuterUpperRecord+recScreenY.w
    move.w  recScreenX(a5), DicePalacePitOuterUpperRecord+recScreenX.w
    move.l  recMotionX(a5), DicePalacePitOuterUpperRecord+recMotionX.w
    move.w  recScreenY(a5), d7
    add.w  dicePalacePitBodySpread(a5), d7
    move.w  d7, DicePalacePitOuterLowerRecord+recScreenY.w
    move.w  recScreenX(a5), DicePalacePitOuterLowerRecord+recScreenX.w
    move.l  recMotionX(a5), DicePalacePitOuterLowerRecord+recMotionX.w
    move.w  dicePalacePitBodySpread(a5), d0
    asr.w  #0x1, d0
    move.w  recScreenY(a5), d7
    sub.w  d0, d7
    move.w  d7, DicePalacePitInnerUpperRecord+recScreenY.w
    move.w  recScreenX(a5), DicePalacePitInnerUpperRecord+recScreenX.w
    move.w  recScreenY(a5), d7
    add.w  d0, d7
    move.w  d7, DicePalacePitInnerLowerRecord+recScreenY.w
    move.w  recScreenX(a5), DicePalacePitInnerLowerRecord+recScreenX.w
    rts
/*
 * Oscillate the vertical spread at +$48 between $0A and $40. Field +$4A records
 * which direction the spread is currently moving.
 */
DicePalacePitEncounter_UpdateFollowerVerticalSpread:
    move.w  dicePalacePitSpreadDirection(a5), d0
    beq.opt  DicePalacePit_UpdateSpreadTowardMinimum
    addq.w  #0x8, dicePalacePitBodySpread(a5)
    cmpi.w  #0x3f, dicePalacePitBodySpread(a5)
    bmi.opt  DicePalacePit_UpdateSpreadComplete
    move.w  #0x0, dicePalacePitSpreadDirection(a5)
    move.w  #0x40, dicePalacePitBodySpread(a5)
    rts
DicePalacePit_UpdateSpreadTowardMinimum:
    subq.w  #0x1, dicePalacePitBodySpread(a5)
    cmpi.w  #0xa, dicePalacePitBodySpread(a5)
    bpl.opt  DicePalacePit_UpdateSpreadComplete
    move.w  #0x2, dicePalacePitSpreadDirection(a5)
    move.w  #0xa, dicePalacePitBodySpread(a5)
DicePalacePit_UpdateSpreadComplete:
    rts
/*
 * Select velocity from the entry direction, then flip the direction at bounds.
 * The crossing update still has the old velocity; the next update reverses it.
 */
DicePalacePit_ReverseHorizontalVelocityAtBounds:
    move.w  dicePalacePitTravelDirection(a5), d0
    bne.opt  DicePalacePit_SetLeftwardMotion
    move.l  #0x8000, recMotionX(a5)
    cmpi.w  #0x170, recScreenX(a5)
    bmi.opt  DicePalacePit_HorizontalPatrolComplete
    move.w  #0x2, dicePalacePitTravelDirection(a5)
    rts
DicePalacePit_SetLeftwardMotion:
    move.l  #-0x8000, recMotionX(a5)
    cmpi.w  #0xd0, recScreenX(a5)
    bpl.opt  DicePalacePit_HorizontalPatrolComplete
    move.w  #0x0, dicePalacePitTravelDirection(a5)
DicePalacePit_HorizontalPatrolComplete:
    rts
DicePalacePit_CheckHazardRowCleared:
    move.w  dicePalacePitTargetDbraCount(a5), d7
    movea.w  #DicePalacePitTargetRow, a0
DicePalacePit_HazardRowScanLoop:
    cmpi.w  #ObjectSelector_DicePalacePitBouncingTarget, recType(a0)
    beq.opt  DicePalacePit_HazardRowScanComplete
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, DicePalacePit_HazardRowScanLoop
    addq.w  #0x4, dicePalacePitState(a5)
    move.w  #0x20, dicePalacePitPhaseTimer(a5)
    move.w  #0x0, dicePalacePitSpreadDirection(a5)
    move.l  #0x0, recMotionX(a5)
    movea.w  a5, a0
    move.w  #DicePalacePitBodyRecordCount-1, d7
DicePalacePit_ClearLinkedBodyCollisionLoop:
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, DicePalacePit_ClearLinkedBodyCollisionLoop
DicePalacePit_HazardRowScanComplete:
    rts
/*
 * Reflect integer velocity words, retaining fractions. Contact flags reverse
 * before numeric clamps; only numeric bottom/left/right crossings snap position.
 * @input A5 target; bounds comparisons use wrapped WORD N, not signed overflow
 * @preserve D0-D7 A0-A6
 * @effect X/Y integer words and velocity integer words; caller clears contacts
 * @note X retained, NZVC internal, upper SR retained and SP balanced; no ports.
 */
DicePalacePitBouncingTarget_BounceWithinArena:
    btst  #0x7, recMotionY(a5)
    beq.opt  DicePalacePitBouncingTarget_CheckBottomBoundary
    btst  #SolidContact_SubjectBelowBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtTopBoundary
    btst  #SolidContact_TargetTopBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtTopBoundary
    cmpi.w  #0xa8, recScreenY(a5)
    bpl.opt  DicePalacePitBouncingTarget_CheckBottomBoundary
DicePalacePitBouncingTarget_ReverseAtTopBoundary:
    move.w  #0x1, recMotionY(a5)
    bra.opt  DicePalacePitBouncingTarget_CheckHorizontalDirection
DicePalacePitBouncingTarget_CheckBottomBoundary:
    btst  #0x7, recMotionY(a5)
    bne.opt  DicePalacePitBouncingTarget_CheckHorizontalDirection
    btst  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtBottomBoundary
    btst  #SolidContact_TargetBottomBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtBottomBoundary
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  DicePalacePitBouncingTarget_CheckHorizontalDirection
    move.w  #0x140, recScreenY(a5)
DicePalacePitBouncingTarget_ReverseAtBottomBoundary:
    move.w  #0xffff, recMotionY(a5)
DicePalacePitBouncingTarget_CheckHorizontalDirection:
    btst  #0x7, recMotionX(a5)
    beq.opt  DicePalacePitBouncingTarget_CheckRightBoundary
    btst  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtLeftBoundary
    btst  #SolidContact_TargetLeftBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtLeftBoundary
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  DicePalacePitBouncingTarget_CheckRightBoundary
    move.w  #0x90, recScreenX(a5)
DicePalacePitBouncingTarget_ReverseAtLeftBoundary:
    move.w  #0x1, recMotionX(a5)
    rts
DicePalacePitBouncingTarget_CheckRightBoundary:
    btst  #0x7, recMotionX(a5)
    bne.opt  DicePalacePitBouncingTarget_BounceComplete
    btst  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtRightBoundary
    btst  #SolidContact_TargetRightBit, recSolidContactFlags(a5)
    bne.opt  DicePalacePitBouncingTarget_ReverseAtRightBoundary
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  DicePalacePitBouncingTarget_BounceComplete
    move.w  #0x1b0, recScreenX(a5)
DicePalacePitBouncingTarget_ReverseAtRightBoundary:
    move.w  #0xffff, recMotionX(a5)
DicePalacePitBouncingTarget_BounceComplete:
    rts
/*
 * Convert the body record at A0 into a type-$0100 fragment, optionally allocate
 * its opposite-moving partner, award score, shake the screen, and queue sound
 * $C5. D7 supplies the initial vertical velocity. A failed partner allocation
 * does not undo the first conversion or suppress score/sound.
 * @input A0 writable body; D7.l full 16.16 vertical velocity; A5 valid scorer
 * @trash D0 D5 D6 A0 A1
 * @preserve D1-D4 D7 A2-A6
 * @effect scripted fragments, score $4000, shake and sound queue
 * @note CCR internal, upper SR retained, SP balanced; no local hardware ports.
 */
DicePalacePit_ExplodeBodyPair:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  recScreenX(a0), d5
    move.w  recScreenY(a0), d6
    bsr.opt  DicePalacePit_InitExplosionFragment
    move.l  #-0x10000, recMotionX(a0)
    jsr  FindFreeRecord_D400.l
    bne.opt  DicePalacePit_FinishExplosionPair
    bsr.opt  DicePalacePit_InitExplosionFragment
    move.l  #0x10000, recMotionX(a0)
DicePalacePit_FinishExplosionPair:
    move.l  #0x4000, d0 /* 4,000 pts (BCD) */
    jsr  AwardScore.l
    move.b  #0xc5, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * Initialize A0 as a scripted-appearance type-$0100 explosion fragment at
 * D5/D6 with velocity D7.
 */
DicePalacePit_InitExplosionFragment:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.l  d7, recMotionY(a0)
    move.w  #0x0, AppearanceRecord_LifecyclePhase(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    move.w  d5, recScreenX(a0)
    move.w  d6, recScreenY(a0)
    rts
/*
 * @input A5.l C980 root plus fourteen writable fixed followers, phase $00..$6C
 *        by four; even rank $00..$0E, valid active player/board slots/anchor
 * @trash D0-D7 A0-A3
 * @preserve A4-A6
 * @effect weapon-mode save/clear, formation offsets/integer placement, shared
 *         vitality/reactions, score/sound/particles and normal board conversion
 * @note Nonzero masks preempt invalid/disabled selection; zero bypasses only
 *       that gate. Vitality/contact prepass also applies before phase-zero
 *       construction; retained negative vitality or contact may replace it.
 *       Normal return restores saved weapon mode after conversion; abort does
 *       not. Unsuppressed slots must be preterminal. No allocator rollback,
 *       queue guard or local ports; shared frame work integrates/render/publishes.
 *       Allocation does not clear slots: unassigned child phase/motion fields
 *       require scheduler-cleaned storage, not merely a zero selector.
 *       CCR internal, upper SR retained, SP balanced; A5 retained.
 * @evidence Confirmed
 */
CurryRice_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  CurryRice_UpdateFacingDisplay
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  CurryRice_CheckActivePlayer1
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  CurryRice_SuppressBoardUpdate
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  CurryRice_UpdateFacingDisplay
    bra.opt  CurryRice_SuppressBoardUpdate
CurryRice_CheckActivePlayer1:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  CurryRice_UpdateFacingDisplay
CurryRice_SuppressBoardUpdate:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
CurryRice_UpdateFacingDisplay:
    move.w  CurryRiceSharedDurability.w, d0
    beq.opt  CurryRice_CheckSharedDurability
    btst  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    bne.opt  CurryRice_SetFacingDisplayBit
    andi.w  #0xf7ff, CurryRiceUpperAnchorRecord+recTileAttributes.w
    bra.opt  CurryRice_CheckSharedDurability
CurryRice_SetFacingDisplayBit:
    ori.w  #0x800, CurryRiceUpperAnchorRecord+recTileAttributes.w
CurryRice_CheckSharedDurability:
    move.w  CurryRiceSharedDurability.w, d0
    bpl.opt  CurryRice_ProcessContactFlags
    moveq  #37, d0 /* 25 pts (BCD: 0x25) */
    jsr  AwardScore.l
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, CurryRiceSharedDurability.w
    move.w  #CurryRicePhase_DefeatFlicker, curryRiceState(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x118, recScreenY(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    move.w  #0x40, curryRicePhaseTimer(a5)
    move.w  #0x0, curryRiceFormationPhaseAngle(a5)
    movea.l  #CurryRice_NeutralFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    bra.opt  CurryRice_DispatchLifecyclePhase
CurryRice_ProcessContactFlags:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  CurryRice_CheckReactionFlag
    bsr.w  CurryRice_EnterDurabilityHitKnockbackPhaseAndDisableSideContacts
    move.b  #0xac, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.opt  CurryRice_DispatchLifecyclePhase
CurryRice_CheckReactionFlag:
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.opt  CurryRice_DispatchLifecyclePhase
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    bsr.w  CurryRice_EnterContactReactionGatePhaseAndDisableSideContacts
    bra.w  CurryRice_DispatchLifecyclePhase
CurryRice_DispatchLifecyclePhase:
    movea.w  curryRiceState(a5), a0
    movea.l  CurryRice_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

CurryRice_LifecyclePhaseTable:
    .4byte  CurryRice_InitializeFormationAndSaveWeaponMode /* phase $00 */
    .4byte  CurryRice_InitializeCombatFields /* phase $04 */
    .4byte  CurryRice_NeutralDecisionDelay /* phase $08 */
    .4byte  CurryRice_FormationPhaseSweepOut /* phase $0C */
    .4byte  CurryRice_FormationPhaseSweepBack /* phase $10 */
    .4byte  CurryRice_SetFacingBit /* phase $14 */
    .4byte  CurryRice_ClearFacingBit /* phase $18 */
    .4byte  CurryRice_BeginAirborneArc /* phase $1C */
    .4byte  CurryRice_AirbornePhase /* phase $20 */
    .4byte  CurryRice_DescendAndLand /* phase $24 */
    .4byte  CurryRice_LandingRecovery /* phase $28 */
    .4byte  CurryRice_Flag1ReactionGate /* phase $2C */
    .4byte  CurryRice_FirstReactionBounce /* phase $30 */
    .4byte  CurryRice_SecondReactionBounce /* phase $34 */
    .4byte  CurryRice_RecoveryDelay /* phase $38 */
    .4byte  CurryRice_DurabilityHitKnockback /* phase $3C */
    .4byte  CurryRice_BeginFollowerSweep /* phase $40 */
    .4byte  CurryRice_TimedFollowerSweep /* phase $44 */
    .4byte  CurryRice_DefeatFlicker /* phase $48 */
    .4byte  CurryRice_DefeatedLeaderFlight /* phase $4C */
    .4byte  CurryRice_ReturnDelay /* phase $50 */
    .4byte  CurryRice_InitialReanchor /* phase $54 */
    .4byte  CurryRice_WaitForBannerAndOscillate /* phase $58 */
    .4byte  CurryRice_NeutralOscillationAndSelect /* phase $5C */
    .4byte  CurryRice_HitRecoveryPhase /* phase $60 */
    .4byte  CurryRice_BeginFastRepeat /* phase $64 */
    .4byte  CurryRice_FastAirborneSpin /* phase $68 */
    .4byte  CurryRice_AdvanceDescentPhaseAngle /* phase $6C */

CurryRice_InitializeFormationAndSaveWeaponMode:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  playerWeaponSelectionMode(a0), curryRiceSavedWeaponSelectionMode(a5)
    move.w  #0x0, playerWeaponSelectionMode(a0)
    move.w  #CurryRicePhase_InitialReanchor, curryRiceState(a5)
    move.w  #0x170, recScreenX(a5)
    move.w  #0x118, recScreenY(a5)
    bsr.w  CurryRice_InitializeFormationRecords
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    movea.l  #CurryRice_NeutralFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    bsr.w  CurryRice_DriveFollowers
CurryRice_InitializeCombatFields:
    move.w  #0x0, curryRicePhaseTimer(a5)
    move.w  #0x169, CurryRiceSharedDurability.w
    move.w  #FixedRecordC9E0, BannerBossRecord.w
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
CurryRice_NeutralDecisionDelay:
    subq.w  #0x1, curryRicePhaseTimer(a5)
    bpl.opt  CurryRice_SelectNeutralPhaseDuringDelay
    addq.w  #0x4, curryRiceState(a5)
    move.w  #0xcda0, curryRiceFormationAnchorRecord(a5)
    movea.l  #CurryRice_NeutralFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    bra.w  CurryRice_DriveFollowers
CurryRice_SelectNeutralPhaseDuringDelay:
    bsr.w  CurryRice_SelectCombatPhaseFromPlayerPosition
    bra.w  CurryRice_DriveFollowers
CurryRice_FormationPhaseSweepOut:
    subi.w  #0x8, CurryRiceFollowerChain1Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain1Phase.w
    addi.w  #0x8, CurryRiceFollowerChain0Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain0Phase.w
    addi.w  #0x4, CurryRiceFollowerChain3Phase.w
    andi.w  #TrigWave_Mask4, CurryRiceFollowerChain3Phase.w
    subi.w  #0x4, CurryRiceFollowerChain2Phase.w
    andi.w  #TrigWave_Mask4, CurryRiceFollowerChain2Phase.w
    cmpi.w  #0x30, CurryRiceFollowerChain3Phase.w
    bne.opt  CurryRice_FormationSweepOutContinue
    addq.w  #0x4, curryRiceState(a5)
    move.w  #0xcec0, curryRiceFormationAnchorRecord(a5)
CurryRice_FormationSweepOutContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_FormationPhaseSweepBack:
    addi.w  #0x8, CurryRiceFollowerChain1Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain1Phase.w
    subi.w  #0x8, CurryRiceFollowerChain0Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain0Phase.w
    subi.w  #0x4, CurryRiceFollowerChain3Phase.w
    andi.w  #TrigWave_Mask4, CurryRiceFollowerChain3Phase.w
    addi.w  #0x4, CurryRiceFollowerChain2Phase.w
    andi.w  #TrigWave_Mask4, CurryRiceFollowerChain2Phase.w
    cmpi.w  #0x0, CurryRiceFollowerChain3Phase.w
    bne.opt  CurryRice_FormationSweepBackContinue
    move.w  #CurryRicePhase_NeutralDelay, curryRiceState(a5)
    move.w  #0x8, curryRicePhaseTimer(a5)
CurryRice_FormationSweepBackContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_ClearFacingBit:
    bclr  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    bra.opt  CurryRice_SetNeutralFormation
CurryRice_SetFacingBit:
    bset  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
CurryRice_SetNeutralFormation:
    move.w  #CurryRicePhase_NeutralDelay, curryRiceState(a5)
    move.w  #0x8, curryRicePhaseTimer(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    movea.l  #CurryRice_NeutralFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    bra.w  CurryRice_DriveFollowers
CurryRice_BeginAirborneArc:
    btst  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    bne.opt  CurryRice_SetRightwardAirborneMotion
    move.l  #-0x4000, recMotionX(a5)
    bra.opt  CurryRice_StartAirborneArc
CurryRice_SetRightwardAirborneMotion:
    move.l  #0x4000, recMotionX(a5)
CurryRice_StartAirborneArc:
    addq.w  #0x4, curryRiceState(a5)
    move.l  #-0x28000, recMotionY(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    movea.l  #CurryRice_AirborneFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    movea.w  #CurryRiceChain2RootRecord, a0
    bsr.w  CurryRice_SetSixRecordAttackMembership
    bra.w  CurryRice_DriveFollowers
CurryRice_BeginFastRepeat:
    /* $64 -> $68 through BeginAirborneArc; the common spin step then reaches
     * $6C, whose angle step falls through to the normal descent handler. */
    bsr.opt  CurryRice_BeginAirborneArc
    move.l  #-0x40000, recMotionY(a5)
    rts
CurryRice_FastAirborneSpin:
    addi.w  #0x10, curryRiceFormationPhaseAngle(a5)
    andi.w  #TrigWave_OffsetMask, curryRiceFormationPhaseAngle(a5)
CurryRice_AirbornePhase:
    addi.l  #0x4000, recMotionY(a5)
    addq.w  #0x6, CurryRiceFollowerChain1Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain1Phase.w
    subq.w  #0x8, CurryRiceFollowerChain0Phase.w
    andi.w  #TrigWave_Mask8, CurryRiceFollowerChain0Phase.w
    addi.w  #0x10, CurryRiceFollowerChain3Phase.w
    andi.w  #TrigWave_Mask16, CurryRiceFollowerChain3Phase.w
    subi.w  #0x10, CurryRiceFollowerChain2Phase.w
    andi.w  #TrigWave_Mask16, CurryRiceFollowerChain2Phase.w
    cmpi.w  #0xd0, CurryRiceFollowerChain3Phase.w
    bne.opt  CurryRice_AirborneSpinContinue
    addq.w  #0x4, curryRiceState(a5)
CurryRice_AirborneSpinContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_AdvanceDescentPhaseAngle:
    addi.w  #0x10, curryRiceFormationPhaseAngle(a5)
    andi.w  #TrigWave_OffsetMask, curryRiceFormationPhaseAngle(a5)
CurryRice_DescendAndLand:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  CurryRice_AirborneDescentContinue
    cmpi.w  #0x11e, recScreenY(a5)
    bmi.opt  CurryRice_AirborneDescentContinue
    move.b  #0xa0, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #CurryRicePhase_LandingRecovery, curryRiceState(a5)
    move.w  #0x0, curryRiceFormationPhaseAngle(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x12c, recScreenY(a5)
    move.w  #0x20, curryRicePhaseTimer(a5)
    movea.w  #CurryRiceChain2RootRecord, a0
    bsr.w  CurryRice_ClearSixRecordCollisionMembership
    movea.w  #CurryRiceChain3MiddleRecord, a0
    bsr.w  CurryRice_ClearSixRecordCollisionMembership
    movea.l  #CurryRice_LandingFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
CurryRice_AirborneDescentContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_LandingRecovery:
    cmpi.w  #0x180, CurryRiceFollowerChain1Phase.w
    beq.opt  CurryRice_LandingRecoveryTimer
    subq.w  #0x8, CurryRiceFollowerChain1Phase.w
    andi.w  #TrigWave_Mask4, CurryRiceFollowerChain1Phase.w
    addq.w  #0x8, CurryRiceFollowerChain0Phase.w
    andi.w  #TrigWave_Mask4, CurryRiceFollowerChain0Phase.w
CurryRice_LandingRecoveryTimer:
    subq.w  #0x1, curryRicePhaseTimer(a5)
    bpl.opt  CurryRice_LandingRecoveryContinue
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x118, recScreenY(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    bne.opt  CurryRice_ReturnToNeutralFormation
    move.w  #CurryRicePhase_BeginFastArc, curryRiceState(a5)
    movea.w  #CurryRiceChain2RootRecord, a0
    bsr.w  CurryRice_SetSixRecordAttackMembership
    bsr.w  CurryRice_SetLeaderAttackAttributes
    bra.w  CurryRice_DriveFollowers
CurryRice_ReturnToNeutralFormation:
    move.w  #CurryRicePhase_NeutralDelay, curryRiceState(a5)
    move.w  #0x8, curryRicePhaseTimer(a5)
    movea.l  #CurryRice_NeutralFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
CurryRice_LandingRecoveryContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_Flag1ReactionGate:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  CurryRice_FirstReactionBounceContinue
    addq.w  #0x4, curryRiceState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #-0x40000, recMotionY(a5)
CurryRice_FirstReactionBounceContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_FirstReactionBounce:
    bsr.w  CurryRice_StopHorizontalMovementAtBounds
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  CurryRice_FirstReactionBounceAnimate
    cmpi.w  #0x120, recScreenY(a5)
    bmi.opt  CurryRice_FirstReactionBounceAnimate
    move.b  #0xa0, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, curryRiceState(a5)
    move.w  #0x128, recScreenY(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.l  #-0x20000, recMotionY(a5)
    subi.w  #0x64, CurryRiceSharedDurability.w
CurryRice_FirstReactionBounceAnimate:
    addi.w  #0x10, curryRiceFormationPhaseAngle(a5)
    andi.w  #TrigWave_OffsetMask, curryRiceFormationPhaseAngle(a5)
    bra.w  CurryRice_DriveFollowers
CurryRice_SecondReactionBounce:
    bsr.w  CurryRice_StopHorizontalMovementAtBounds
    addi.l  #0x3400, recMotionY(a5)
    bmi.opt  CurryRice_SecondReactionBounceAnimate
    cmpi.w  #0x120, recScreenY(a5)
    bmi.opt  CurryRice_SecondReactionBounceAnimate
    move.b  #0xa0, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, curryRiceState(a5)
    move.w  #0x40, curryRicePhaseTimer(a5)
    move.w  #0x128, recScreenY(a5)
    move.w  #0x8, ScreenShakeXCountdown.w
    move.l  #0x0, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
CurryRice_SecondReactionBounceAnimate:
    addi.w  #0x8, curryRiceFormationPhaseAngle(a5)
    andi.w  #TrigWave_OffsetMask, curryRiceFormationPhaseAngle(a5)
    bra.w  CurryRice_DriveFollowers
CurryRice_HitRecoveryPhase:
    subq.w  #0x4, CurryRiceFollowerChain3Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain3Phase.w
    addq.w  #0x2, CurryRiceFollowerChain2Phase.w
    andi.w  #TrigWave_OffsetMask, CurryRiceFollowerChain2Phase.w
    addq.w  #0x8, curryRiceFormationPhaseAngle(a5)
    andi.w  #TrigWave_OffsetMask, curryRiceFormationPhaseAngle(a5)
CurryRice_RecoveryDelay:
    subq.w  #0x1, curryRicePhaseTimer(a5)
    bpl.opt  CurryRice_RecoveryDelayContinue
    move.w  #CurryRicePhase_Descent, curryRiceState(a5)
    movea.l  #CurryRice_LandingFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    move.w  #0x0, curryRiceFormationPhaseAngle(a5)
    move.l  #-0x28000, recMotionY(a5)
CurryRice_RecoveryDelayContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_DurabilityHitKnockback:
    eori.w  #0x800, CurryRiceUpperAnchorRecord+recTileAttributes.w
    bsr.w  CurryRice_StopHorizontalMovementAtBounds
    addi.l  #0x3400, recMotionY(a5)
    bmi.opt  CurryRice_DurabilityHitKnockbackContinue
    cmpi.w  #0x138, recScreenY(a5)
    bmi.opt  CurryRice_DurabilityHitKnockbackContinue
    move.w  #CurryRicePhase_HitRecovery, curryRiceState(a5)
    move.w  #0x20, curryRicePhaseTimer(a5)
    move.w  #0x138, recScreenY(a5)
    move.w  #0x16, ScreenShakeXCountdown.w
    move.l  #0x0, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    move.b  #0xa0, d0
    jsr  SoundCommandQueue_Enqueue.l
CurryRice_DurabilityHitKnockbackContinue:
    bra.w  CurryRice_DriveFollowers
CurryRice_BeginFollowerSweep:
    addq.w  #0x4, curryRiceState(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    move.w  #0x40, curryRicePhaseTimer(a5)
    move.w  #0x118, recScreenY(a5)
    movea.l  #CurryRice_SweepFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    movea.w  #CurryRiceChain0RootRecord, a0
    bsr.w  CurryRice_SetSixRecordAttackMembership
    bra.w  CurryRice_DriveFollowers
CurryRice_TimedFollowerSweep:
    subq.w  #0x1, curryRicePhaseTimer(a5)
    bpl.opt  CurryRice_UpdateTimedFollowerSweepPose
    move.w  #CurryRicePhase_Descent, curryRiceState(a5)
    move.w  #0x20, curryRicePhaseTimer(a5)
    movea.w  #CurryRiceChain0RootRecord, a0
    bsr.w  CurryRice_ClearSixRecordCollisionMembership
    bra.w  CurryRice_DriveFollowers
CurryRice_UpdateTimedFollowerSweepPose:
    movea.l  #CurryRice_AngleByFrame, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0xe, d0
    move.w  (a0, d0.w), d0
    move.w  d0, CurryRiceFollowerChain0Phase.w
    move.w  #0x1fe, d1
    sub.w  d0, d1
    move.w  d1, CurryRiceFollowerChain1Phase.w
    bra.w  CurryRice_DriveFollowers

/*
 * Indexed by the frame counter SceneFrameCounter doubled and masked to $E, so the
 * angle steps every frame and walks up to $80 and back down again - a
 * triangle sweep in time, not a per-stage constant.
 */
CurryRice_AngleByFrame:
    .2byte  0x0000,0x0020,0x0040,0x0060,0x0080,0x0060,0x0040,0x0020

CurryRice_DefeatFlicker:
    subq.w  #0x1, curryRicePhaseTimer(a5)
    bpl.opt  CurryRice_DefeatFlickerVisiblePhase
    move.b  #0xcf, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x8, ScreenShakeXCountdown.w
    addq.w  #0x4, curryRiceState(a5)
    move.l  #-0x50000, recMotionY(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x14, recDamage(a5)
    bsr.w  CurryRice_ConvertFollowersToExplosionFragments
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  CurryRice_SetDefeatFlightVelocityTowardCenter
    move.l  #-0x18000, recMotionX(a5)
    rts
CurryRice_SetDefeatFlightVelocityTowardCenter:
    move.l  #0x18000, recMotionX(a5)
    rts
CurryRice_DefeatFlickerVisiblePhase:
    btst  #CurryRice_FlickerBit, curryRicePhaseTimerLowByte(a5)
    beq.opt  CurryRice_DefeatFlickerGrounded
    move.w  #0x0, recScreenY(a5)
    bra.w  CurryRice_DriveFollowers
CurryRice_DefeatFlickerGrounded:
    move.w  #0x118, recScreenY(a5)
    bra.w  CurryRice_DriveFollowers
CurryRice_DefeatedLeaderFlight:
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.opt  CurryRice_BeginDefeatReturn
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  CurryRice_DefeatedLeaderFlightContinue
    cmpi.w  #0x148, recScreenY(a5)
    bmi.opt  CurryRice_DefeatedLeaderFlightContinue
CurryRice_BeginDefeatReturn:
    addq.w  #0x4, curryRiceState(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x80, curryRiceReturnTimer(a5)
    bra.w  CurryRice_SpawnDefeatRadialBurst
CurryRice_DefeatedLeaderFlightContinue:
    bsr.w  CurryRice_UpdateTwoFrameAnimation
    bra.w  CurryRice_SpawnPeriodicParticle
CurryRice_ReturnDelay:
    subq.w  #0x1, curryRiceReturnTimer(a5)
    bpl.opt  CurryRice_ReturnDelayContinue
    jsr  DicePalaceEncounter_ReturnToBoard.l
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  curryRiceSavedWeaponSelectionMode(a5), playerWeaponSelectionMode(a0)
CurryRice_ReturnDelayContinue:
    rts
CurryRice_InitialReanchor:
    /* The retained CMP does not clamp Y; follower placement preserves the
     * selected lower anchor's current integer position and all fractions. */
    addq.w  #0x4, curryRiceState(a5)
    move.w  #0x0, curryRiceOscillationDirection(a5)
    cmpi.w  #0x118, recScreenY(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    movea.l  #CurryRice_InitialFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    move.w  #0xcec0, curryRiceFormationAnchorRecord(a5)
    bra.w  CurryRice_DriveFollowers
CurryRice_NeutralOscillationAndSelect:
    bsr.w  CurryRice_SelectCombatPhaseFromPlayerPosition
    bra.opt  CurryRice_UpdateFormationOscillation
CurryRice_WaitForBannerAndOscillate:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.opt  CurryRice_UpdateFormationOscillation
    addq.w  #0x4, curryRiceState(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
CurryRice_UpdateFormationOscillation:
    move.w  #0x1fc, d7
    move.w  curryRiceOscillationDirection(a5), d0
    bne.opt  CurryRice_OscillateReverseDirection
    move.w  #0x8, d0
    move.w  #0xfffc, d1
    cmpi.w  #0x38, CurryRiceFollowerChain3Phase.w
    bne.opt  CurryRice_ApplyOscillationPhases
    move.w  #0x2, curryRiceOscillationDirection(a5)
    bra.opt  CurryRice_ApplyOscillationPhases
CurryRice_OscillateReverseDirection:
    move.w  #0xfff8, d0
    move.w  #0x4, d1
    cmpi.w  #0x0, CurryRiceFollowerChain3Phase.w
    bne.opt  CurryRice_ApplyOscillationPhases
    move.w  #0x0, curryRiceOscillationDirection(a5)
CurryRice_ApplyOscillationPhases:
    sub.w  d0, CurryRiceFollowerChain1Phase.w
    and.w  d7, CurryRiceFollowerChain1Phase.w
    sub.w  d0, CurryRiceFollowerChain0Phase.w
    and.w  d7, CurryRiceFollowerChain0Phase.w
    sub.w  d1, CurryRiceFollowerChain3Phase.w
    and.w  d7, CurryRiceFollowerChain3Phase.w
    sub.w  d1, CurryRiceFollowerChain2Phase.w
    and.w  d7, CurryRiceFollowerChain2Phase.w
    bra.w  CurryRice_DriveFollowers
/*
 * Initialize the three central records and twelve follower records that make up
 * the `$026C` formation, including their display and collision attributes.
 */
CurryRice_InitializeFormationRecords:
    movea.w  a5, a0
    move.w  #0x2, d7
CurryRice_InitializeCentralRecordLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x315, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CurryRice_InitializeCentralRecordLoop
    move.w  #ObjectSelector_CurryRice, recType(a5)
    move.w  #0x300, CurryRiceUpperAnchorRecord+recTileAttributes.w
    move.w  #0xe00, CurryRiceUpperAnchorRecord+recSingleSpriteSizeAndLink.w
    move.w  #0xf0f4, CurryRiceUpperAnchorRecord+recSingleSpriteOffsets.w
    move.w  #DicePalaceEncounterMovingRenderControl, recRenderState(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    move.b  #0xc, CurryRiceLowerAnchorRecord+recRenderPriorityBucket.w
    move.w  #0xb, d7
CurryRice_InitializeFollowerRecordLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x325, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    move.l  #RecBounds(-16, 16, -16, 16), recSecondaryBoundsLocalTop(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    move.w  #0x8, recDamage(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CurryRice_InitializeFollowerRecordLoop
    move.b  #0x14, d0
    move.b  d0, CurryRiceChain0RootRecord+recRenderPriorityBucket.w
    move.b  d0, CurryRiceChain0MiddleRecord+recRenderPriorityBucket.w
    move.b  d0, CurryRiceChain0TipRecord+recRenderPriorityBucket.w
    move.b  d0, CurryRiceChain2RootRecord+recRenderPriorityBucket.w
    move.b  d0, CurryRiceChain2MiddleRecord+recRenderPriorityBucket.w
    move.b  d0, CurryRiceChain2TipRecord+recRenderPriorityBucket.w
    move.w  #0x329, CurryRiceChain0TipRecord+recTileAttributes.w
    move.w  #0x800, CurryRiceChain0TipRecord+recSingleSpriteSizeAndLink.w
    move.w  #0xf4fc, CurryRiceChain0TipRecord+recSingleSpriteOffsets.w
    move.w  #0xb29, CurryRiceChain1TipRecord+recTileAttributes.w
    move.w  #0x800, CurryRiceChain1TipRecord+recSingleSpriteSizeAndLink.w
    move.w  #0xf4fc, CurryRiceChain1TipRecord+recSingleSpriteOffsets.w
    move.w  #0x329, CurryRiceChain2TipRecord+recTileAttributes.w
    move.w  #0x800, CurryRiceChain2TipRecord+recSingleSpriteSizeAndLink.w
    move.w  #0xf4fc, CurryRiceChain2TipRecord+recSingleSpriteOffsets.w
    move.w  #0xb29, CurryRiceChain3TipRecord+recTileAttributes.w
    move.w  #0x800, CurryRiceChain3TipRecord+recSingleSpriteSizeAndLink.w
    move.w  #0xf4fc, CurryRiceChain3TipRecord+recSingleSpriteOffsets.w
    move.l  #RecBounds(-32, 48, -2, 2), recPrimaryBoundsLocalTop(a5)
    rts
/*
 * Install the leader's attack damage, collision membership and secondary box.
 */
CurryRice_SetLeaderAttackAttributes:
    move.w  #0x14, recDamage(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 36, -16, 16), recSecondaryBoundsLocalTop(a5)
    rts
/* @input A5 C980 controller; fifteen writable records and valid short anchor
 * @trash D0-D7 A0-A3
 * @preserve A4-A6
 * @effect clear root offset longs, build fourteen 16.16 cumulative offsets,
 *         then translate integer coordinates without moving the anchor
 * @note Sine is read before facing mirrors cosine; only X is reflected.
 *       Chains 0/1 start at the root, 2/3 at the lower central follower.
 *       Fractions/motion survive translation. CCR internal; upper SR retained,
 *       SP balanced; no allocation/queues/ports. */
CurryRice_DriveFollowers:
    move.l  #0x0, curryRicePolarOffsetX(a5)
    move.l  #0x0, curryRicePolarOffsetY(a5)
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.w  curryRiceFormationPhaseAngle(a5), d5
    move.w  #0x1fe, d6
    movea.w  #CurryRiceUpperAnchorRecord, a0
    move.w  #0x48, d4
    bsr.w  CurryRice_SetRootFollowerPolarOffset
    movea.w  #CurryRiceLowerAnchorRecord, a0
    move.w  #0x60, d4
    bsr.w  CurryRice_SetRootFollowerPolarOffset
    movea.w  #CurryRiceChain0RootRecord, a0
    movea.w  a5, a1
    move.w  #0x50, d7
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    bsr.w  CurryRice_SetFollowerPolarOffset
    movea.w  #CurryRiceChain0MiddleRecord, a0
    movea.w  #CurryRiceChain0RootRecord, a1
    move.w  #0x30, d7
    bsr.w  CurryRice_SetFollowerOffsetUsingChain0Phase
    movea.w  #CurryRiceChain0TipRecord, a0
    movea.w  #CurryRiceChain0MiddleRecord, a1
    bsr.w  CurryRice_SetFollowerOffsetUsingChain0Phase
    movea.w  #CurryRiceChain1RootRecord, a0
    movea.w  a5, a1
    move.w  #0x50, d7
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    bsr.w  CurryRice_SetFollowerPolarOffset
    movea.w  #CurryRiceChain1MiddleRecord, a0
    movea.w  #CurryRiceChain1RootRecord, a1
    move.w  #0x30, d7
    bsr.w  CurryRice_SetFollowerOffsetUsingChain1Phase
    movea.w  #CurryRiceChain1TipRecord, a0
    movea.w  #CurryRiceChain1MiddleRecord, a1
    bsr.w  CurryRice_SetFollowerOffsetUsingChain1Phase
    movea.w  #CurryRiceChain2RootRecord, a0
    movea.w  #CurryRiceLowerAnchorRecord, a1
    move.w  #0x50, d7
    bsr.w  CurryRice_SetFollowerOffsetUsingChain2Phase
    movea.w  #CurryRiceChain2MiddleRecord, a0
    movea.w  #CurryRiceChain2RootRecord, a1
    move.w  #0x30, d7
    bsr.w  CurryRice_SetFollowerOffsetUsingChain2Phase
    movea.w  #CurryRiceChain2TipRecord, a0
    movea.w  #CurryRiceChain2MiddleRecord, a1
    bsr.w  CurryRice_SetFollowerOffsetUsingChain2Phase
    movea.w  #CurryRiceChain3RootRecord, a0
    movea.w  #CurryRiceLowerAnchorRecord, a1
    move.w  #0x50, d7
    bsr.w  CurryRice_SetFollowerOffsetUsingChain3Phase
    movea.w  #CurryRiceChain3MiddleRecord, a0
    movea.w  #CurryRiceChain3RootRecord, a1
    move.w  #0x30, d7
    bsr.w  CurryRice_SetFollowerOffsetUsingChain3Phase
    movea.w  #CurryRiceChain3TipRecord, a0
    movea.w  #CurryRiceChain3MiddleRecord, a1
    bsr.w  CurryRice_SetFollowerOffsetUsingChain3Phase
    move.w  #CurryRiceFormationRecordCount-1, d7
/*
 * @input A5.l short-addressable controller and contiguous writable $60-byte set
 * @input D7.w DBRA last record index (nonnegative); +$50 valid short anchor
 * @trash D0 D1 D2 D3 D7 A0
 * @preserve D4-D6 A1-A6
 * @effect integer X/Y = anchor integer position - anchor high-WORD offset
 *         + record high-WORD offset, at WORD width; anchor itself is untouched
 * @note A0 ends one slot past the set, low D7=$FFFF; coordinate fractions,
 *       offset longs and velocities survive. Anchor may lie outside the set.
 *       CCR/X internal, upper SR retained, SP balanced; no queue/port write.
 * @evidence Confirmed
 */
MoveRecordsWithLeader:
    .if GH_OPTIMIZE
    move.w  FormationTranslation_AnchorRecord(a5), d3
    movea.w  d3, a0
    .else
    movea.w  FormationTranslation_AnchorRecord(a5), a0
    .endif
    move.w  recScreenX(a0), d0
    sub.w  FormationTranslation_OffsetX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  FormationTranslation_OffsetY(a0), d1
    movea.w  a5, a0
CurryRice_MoveLinkedRecordsLoop:
    .if GH_OPTIMIZE
    cmp.w  a0, d3
    .else
    cmpa.w  FormationTranslation_AnchorRecord(a5), a0
    .endif
    beq.opt  CurryRice_MoveLinkedRecordsAdvance
    move.w  d0, d2
    .if GH_OPTIMIZE == 0
    move.w  d1, d3
    .endif
    add.w  FormationTranslation_OffsetX(a0), d2
    move.w  d2, recScreenX(a0)
    .if GH_OPTIMIZE
    move.w  d1, d2
    add.w  FormationTranslation_OffsetY(a0), d2
    move.w  d2, recScreenY(a0)
    .else
    add.w  FormationTranslation_OffsetY(a0), d3
    move.w  d3, recScreenY(a0)
    .endif
CurryRice_MoveLinkedRecordsAdvance:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CurryRice_MoveLinkedRecordsLoop
    rts
/*
 * Calculate a central follower's polar offset from its +$56 angle and D4's
 * Q14 sample multiplier, with no parent offset.
 * @input A0 follower; A2/A3 sine/cosine, D4.w multiplier, D5.w phase, D6.w mask=$1FE
 * @input A5 facing view; signed samples and radii multiply to full offset longs
 * @trash D0-D3
 * @preserve D4-D7 A0-A6
 * @effect follower offset X/Y; facing bit 0 set reflects cosine only
 * @note Q14 sample*multiplier is stored directly as 16.16, giving a quarter
 *       multiplier effective radius; there is no rescale or rounding step.
 * @note CCR/X from arithmetic/final Y MOVE; upper SR retained, SP balanced.
 */
CurryRice_SetRootFollowerPolarOffset:
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    and.w  d6, d0
    move.w  (a2, d0.w), d1
    btst  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    beq.opt  CurryRice_SetRootFollowerPolarOffset_AfterFacing
    addi.w  #0x100, d0
    and.w  d6, d0
CurryRice_SetRootFollowerPolarOffset_AfterFacing:
    move.w  (a3, d0.w), d2
    muls.w  d4, d1
    muls.w  d4, d2
    moveq  #0, d3
    add.l  d2, d3
    move.l  d3, curryRiceFollowerPolarOffsetX(a0)
    moveq  #0, d3
    add.l  d1, d3
    move.l  d3, curryRiceFollowerPolarOffsetY(a0)
    rts
CurryRice_SetFollowerOffsetUsingChain1Phase:
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    add.w  CurryRiceFollowerChain1Phase.w, d0
    bra.opt  CurryRice_SetFollowerPolarOffset
CurryRice_SetFollowerOffsetUsingChain0Phase:
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    add.w  CurryRiceFollowerChain0Phase.w, d0
    bra.opt  CurryRice_SetFollowerPolarOffset
CurryRice_SetFollowerOffsetUsingChain3Phase:
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    add.w  CurryRiceFollowerChain3Phase.w, d0
    bra.opt  CurryRice_SetFollowerPolarOffset
CurryRice_SetFollowerOffsetUsingChain2Phase:
    move.w  d5, d0
    add.w  curryRiceFollowerFormationAngle(a0), d0
    add.w  CurryRiceFollowerChain2Phase.w, d0
/*
 * Calculate A0's polar offset relative to parent A1. D0 is the phase-adjusted
 * angle, D7 is the link radius, and the results are stored at +$48/+4C.
 * @input A0 child, A1 parent with offset longs; A2/A3 sine/cosine; A5 facing
 * @input D0.w angle, D6.w mask=$1FE, D7.w signed Q14 sample multiplier
 * @trash D0-D3
 * @preserve D4-D7 A0-A6
 * @effect add signed sample*radius to parent offsets modulo 2^32
 * @note Sine precedes facing reflection of cosine. CCR/X internal, upper SR
 *       retained, SP balanced; positions/motion/queues/ports untouched.
 */
CurryRice_SetFollowerPolarOffset:
    and.w  d6, d0
    move.w  (a2, d0.w), d1
    btst  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    beq.opt  CurryRice_SetFollowerPolarOffset_AfterFacing
    addi.w  #0x100, d0
    and.w  d6, d0
CurryRice_SetFollowerPolarOffset_AfterFacing:
    move.w  (a3, d0.w), d2
    muls.w  d7, d1
    muls.w  d7, d2
    move.l  curryRiceFollowerPolarOffsetX(a1), d3
    add.l  d2, d3
    move.l  d3, curryRiceFollowerPolarOffsetX(a0)
    move.l  curryRiceFollowerPolarOffsetY(a1), d3
    add.l  d1, d3
    move.l  d3, curryRiceFollowerPolarOffsetY(a0)
    rts
/* @input A1 readable fourteen-byte pose row; fixed followers writable
 * @trash D0 D7 A0 A1
 * @preserve D1-D6 A2-A6
 * @effect clear four chain-phase WORDs, write each angle = pose byte*2
 * @note D0 upper byte on entry cannot leak through the $1FE mask; A1 advances
 *       fourteen bytes and A0 ends at CF20. Final NZVC from angle MOVE, X from
 *       shift; upper SR retained, SP balanced; no coordinate/velocity writes.
 * @note not inputs: D0 - after ASL.W #1, AND #$1FE keeps bits 1..8, all from the pose byte just loaded
 */
CurryRice_SetFollowerPoses:
    move.w  #0x0, CurryRiceFollowerChain0Phase.w
    move.w  #0x0, CurryRiceFollowerChain1Phase.w
    move.w  #0x0, CurryRiceFollowerChain2Phase.w
    move.w  #0x0, CurryRiceFollowerChain3Phase.w
    movea.w  #CurryRiceUpperAnchorRecord, a0
    move.w  #CurryRiceFollowerCount-1, d7
CurryRice_SetFollowerPosesLoop:
    move.b  (a1)+, d0
    asl.w  #0x1, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  d0, curryRiceFollowerFormationAngle(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CurryRice_SetFollowerPosesLoop
    rts

CurryRice_NeutralFollowerPose:
    .byte  0xC0,0x40,0x90,0x80,0x98,0xF0,0x00,0xE8,0x70,0x60,0x50,0x10,0x20,0x30
CurryRice_AirborneFollowerPose:
    .byte  0xC4,0x44,0x90,0xA0,0xB8,0xF0,0xE0,0xB8,0x70,0x60,0x00,0x10,0x10,0x10
CurryRice_LandingFollowerPose:
    .byte  0xC0,0x40,0x90,0x80,0xA0,0xF0,0x00,0xE0,0xF0,0x10,0x30,0x90,0x70,0x50
CurryRice_KnockbackFollowerPose:
    .byte  0xB0,0x60,0xA0,0x80,0x90,0xE0,0xB8,0xA0,0x80,0x78,0x70,0x68,0x68,0x80
CurryRice_SweepFollowerPose:
    .byte  0xC0,0x38,0xA0,0x60,0x60,0xE0,0xA0,0xA0,0x60,0x68,0x20,0x20,0x20,0x20
CurryRice_InitialFollowerPose:
    .byte  0xC0,0x40,0xA0,0xB0,0xC0,0xE0,0xD0,0xC0,0x60,0x50,0x40,0x20,0x30,0x40

/*
 * Choose the next combat phase from player/controller X separation, formation
 * facing, running rank, random state, and the player's Y relation to the lower
 * anchor.
 * @input A5 controller with valid active-player record and even rank $00..$0E
 * @trash D0 D1 A0
 * @preserve D2-D7 A1-A6
 * @effect phase selection and PRNG state; far-player paths do not roll
 * @note Near facing-left interval includes -96, facing-right excludes +96.
 *       Threshold equality selects; Y equality selects airborne. Comparisons
 *       use wrapped WORD N, not signed overflow. CCR internal, upper SR
 *       retained, SP balanced; no queues/ports or direct motion writes.
 */
CurryRice_SelectCombatPhaseFromPlayerPosition:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  recScreenX(a0), d0
    btst  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    bne.opt  CurryRice_SelectCombatPhase_FacingRight
    sub.w  recScreenX(a5), d0
    bmi.opt  CurryRice_SelectCombatPhase_FacingLeftBehind
    move.w  #CurryRicePhase_FaceRight, curryRiceState(a5)
    rts
CurryRice_SelectCombatPhase_FacingLeftBehind:
    cmpi.w  #0xffa0, d0
    bpl.opt  CurryRice_SelectCombatPhase_RollDecision
    rts
CurryRice_SelectCombatPhase_FacingRight:
    sub.w  recScreenX(a5), d0
    bpl.opt  CurryRice_SelectCombatPhase_FacingRightAhead
    move.w  #CurryRicePhase_FaceLeft, curryRiceState(a5)
    rts
CurryRice_SelectCombatPhase_FacingRightAhead:
    cmpi.w  #0x60, d0
    bmi.opt  CurryRice_SelectCombatPhase_RollDecision
    rts
/* No incoming route found from the three public selectors or shared entry. */
CurryRice_UnrootedReanchorGate:
    cmpi.w  #CurryRice_Phase_WaitForBannerAndOscillate, curryRiceState(a5)
    beq.opt  CurryRice_SelectCombatPhase_Return
    move.w  #CurryRicePhase_InitialReanchor, curryRiceState(a5)
CurryRice_SelectCombatPhase_Return:
    rts
CurryRice_SelectCombatPhase_RollDecision:
    jsr  Random_Next.l
    move.w  RandomState.w, d0
    add.w  SceneFrameCounter.w, d0
    andi.w  #0xff, d0
    movea.l  #CurryRice_RunningRankThresholds, a0
    move.w  RunningRank.w, d1
    move.w  (a0, d1.w), d1
    cmp.w  d0, d1
    bpl.opt  CurryRice_SelectCombatPhase_CheckPlayerHeight
    rts
CurryRice_SelectCombatPhase_CheckPlayerHeight:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  recScreenY(a0), d0
    cmp.w  CurryRiceLowerAnchorRecord+recScreenY.w, d0
    bpl.opt  CurryRice_SelectCombatPhase_SelectAirborne
    move.w  #CurryRicePhase_BeginSweep, curryRiceState(a5)
    rts
CurryRice_SelectCombatPhase_SelectAirborne:
    move.w  #CurryRicePhase_BeginArc, curryRiceState(a5)
    rts

/*
 * Indexed by the even RunningRank word. These thresholds gate the neutral
 * decision roll; they are not a stage-difficulty table.
 */
CurryRice_RunningRankThresholds:
    .2byte  0x0020,0x0038,0x004C,0x0060,0x0070,0x0090,0x00A0,0x00B0

/*
 * Disable contacts in the two six-record side groups, select the reaction gate,
 * restore the neutral follower pose, and update the formation immediately.
 */
CurryRice_EnterContactReactionGatePhaseAndDisableSideContacts:
    movea.w  #CurryRiceChain0RootRecord, a0
    bsr.w  CurryRice_ClearSixRecordCollisionMembership
    movea.w  #CurryRiceChain2RootRecord, a0
    bsr.w  CurryRice_ClearSixRecordCollisionMembership
    move.w  #CurryRicePhase_ContactGate, curryRiceState(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    movea.l  #CurryRice_NeutralFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    bra.w  CurryRice_DriveFollowers
/*
 * Stop horizontal movement and clamp X at the fixed $0090/$01B0 arena bounds.
 */
CurryRice_StopHorizontalMovementAtBounds:
    btst  #0x7, recMotionX(a5)
    beq.opt  CurryRice_StopHorizontalMovement_CheckRightBound
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  CurryRice_StopHorizontalMovement_WithinBounds
    move.l  #0x0, recMotionX(a5)
    move.w  #0x90, recScreenX(a5)
CurryRice_StopHorizontalMovement_WithinBounds:
    rts
CurryRice_StopHorizontalMovement_CheckRightBound:
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  CurryRice_StopHorizontalMovement_WithinBounds
    move.l  #0x0, recMotionX(a5)
    move.w  #0x1b0, recScreenX(a5)
    rts
/*
 * Reduce the shared durability word, disable contacts in both side groups, and
 * enter the durability-hit knockback phase with horizontal velocity selected by
 * the facing flag.
 */
CurryRice_EnterDurabilityHitKnockbackPhaseAndDisableSideContacts:
    subi.w  #0x28, CurryRiceSharedDurability.w
    movea.w  #CurryRiceChain0RootRecord, a0
    bsr.opt  CurryRice_ClearSixRecordCollisionMembership
    movea.w  #CurryRiceChain2RootRecord, a0
    bsr.opt  CurryRice_ClearSixRecordCollisionMembership
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #-0x20000, recMotionY(a5)
    btst  #CurryRiceFacing_MirroredBit, curryRiceFacingFlags(a5)
    bne.opt  CurryRice_SetLeftwardKnockback
    move.l  #0x40000, recMotionX(a5)
    bra.opt  CurryRice_CommitDurabilityHitKnockbackPhase
CurryRice_SetLeftwardKnockback:
    move.l  #-0x40000, recMotionX(a5)
CurryRice_CommitDurabilityHitKnockbackPhase:
    move.w  #CurryRicePhase_HitKnockback, curryRiceState(a5)
    move.w  a5, curryRiceFormationAnchorRecord(a5)
    move.w  #0x0, curryRiceFormationPhaseAngle(a5)
    movea.l  #CurryRice_KnockbackFollowerPose, a1
    bsr.w  CurryRice_SetFollowerPoses
    bra.w  CurryRice_DriveFollowers
/*
 * Clear collision membership in six consecutive records beginning at A0.
 */
CurryRice_ClearSixRecordCollisionMembership:
    moveq  #0, d0
    bra.opt  CurryRice_WriteSixRecordCollisionMembership
/*
 * Set collision membership to $10 in six consecutive records at A0.
 */
CurryRice_SetSixRecordAttackMembership:
    move.b  #0x10, d0
CurryRice_WriteSixRecordCollisionMembership:
    move.w  #CurryRiceSideGroupRecordCount-1, d7
CurryRice_WriteSixRecordCollisionMembershipLoop:
    move.b  d0, recCollisionMembership(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CurryRice_WriteSixRecordCollisionMembershipLoop
    rts
/*
 * Convert all fourteen formation records into scripted-appearance type-$0100
 * explosion fragments and shift the upper anchor down by $18 pixels.
 */
CurryRice_ConvertFollowersToExplosionFragments:
    move.w  #0x10, ScreenShakeXCountdown.w
    addi.w  #0x18, CurryRiceUpperAnchorRecord+recScreenY.w
    movea.w  #CurryRiceUpperAnchorRecord, a0
    move.w  #CurryRiceFollowerCount-1, d7
CurryRice_ConvertFollowerRecordsLoop:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.w  #0x0, AppearanceRecord_LifecyclePhase(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, CurryRice_ConvertFollowerRecordsLoop
    rts
/*
 * Select the leader's two-frame mapping and attribute words from the frame
 * counter: each size/tile pose lasts eight frames; horizontal flip changes
 * every sixteen frames. There is no mapping pointer in this direct-SAT view.
 */
CurryRice_UpdateTwoFrameAnimation:
    movea.l  #CurryRice_LeaderTileAttributes, a0
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    move.w  d0, d1
    andi.w  #0x2, d0
    andi.w  #0x4, d1
    move.w  (a0, d0.w), recTileAttributes(a5)
    move.w  d1, d1
    beq.opt  CurryRice_ApplyLeaderAnimationVariants
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
CurryRice_ApplyLeaderAnimationVariants:
    movea.l  #CurryRice_LeaderSizeAndLink, a0
    move.w  (a0, d0.w), recSingleSpriteSizeAndLink(a5)
    movea.l  #CurryRice_LeaderOffsets, a0
    move.w  (a0, d0.w), recSingleSpriteOffsets(a5)
    rts

/*
 * Indexed by the frame counter shifted right two and masked to bit 1. The
 * three adjacent two-word tables hold leader tile attributes, size/link, and
 * offsets for the two animation variants.
 */
CurryRice_LeaderTileAttributes:
    .2byte  0x0300,0x030C
CurryRice_LeaderSizeAndLink:
    .2byte  0x0E00,0x0A00
CurryRice_LeaderOffsets:
    .2byte  0xF0F4,0xF4F4

/*
 * Every fourth frame, allocate a scripted-appearance type-$0100 particle at
 * the leader position.
 */
CurryRice_SpawnPeriodicParticle:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  CurryRice_PeriodicParticleSpawnComplete
    jsr  FindFreeRecord_D400.l
    bne.opt  CurryRice_PeriodicParticleSpawnComplete
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Short, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
CurryRice_PeriodicParticleSpawnComplete:
    rts
/*
 * Allocate the paired-radial-emitter type-$008C defeat burst used after the
 * leader is removed.
 */
CurryRice_SpawnDefeatRadialBurst:
    move.w  #0x10, ScreenShakeXCountdown.w
    jsr  FindFreeRecord_D400.l
    bne.opt  CurryRice_DefeatRadialBurstSpawnComplete
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a0)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a0)
    move.w  #0x10, PairedRadialEmitter_LastChildIndex(a0)
    move.w  #0x8, PairedRadialEmitter_AngleStep(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
CurryRice_DefeatRadialBurstSpawnComplete:
    rts
