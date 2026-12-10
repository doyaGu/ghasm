/* MODULE OWNERSHIP */
/* @module dice_palace_vortex_base $0446F6 $044E80 */
/* @region m68k_code vortex_base_update $0446F6 $0447BA */
/* @region pointer_table vortex_base_encounter_phase_table $0447BA $0447E6 */
/* @region m68k_code vortex_base_opening_and_target_selection_phases $0447E6 $044892 */
/* @region structured_data vortex_base_target_flash_timer_by_difficulty $044892 $04489A */
/* @region m68k_code vortex_base_target_flash_and_volley_setup_phases $04489A $044924 */
/* @region structured_data vortex_base_spawn_interval_by_difficulty $044924 $04492C */
/* @region m68k_code vortex_base_volley_resolution_and_teardown_phases $04492C $044978 */
/* @region pointer_table vortex_base_target_mover_route_phase_table $044978 $044984 */
/* @region m68k_code vortex_base_target_mover_route_phases $044984 $044A12 */
/* @region pointer_table vortex_base_defeat_homing_phase_table $044A12 $044A22 */
/* @region m68k_code vortex_base_defeat_homing_phases $044A22 $044B5A */
/* @region structured_data vortex_base_target_formation $044B5A $044B76 */
/* @region m68k_code vortex_base_target_selection_helpers $044B76 $044C40 */
/* @region structured_data vortex_base_target_orders $044C40 $044CA6 */
/* @region m68k_code vortex_base_target_angle_helpers $044CA6 $044D06 */
/* @region structured_data vortex_base_step_budget_by_difficulty $044D06 $044D0E */
/* @region m68k_code vortex_base_motion_and_display_helpers $044D0E $044E3A */
/* @region structured_data vortex_base_palette_patches $044E3A $044E46 */
/* @region m68k_code vortex_base_spawn_type0100 $044E46 $044E80 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScriptStep_DirectionalOrb16Frames $05647C */
/* @external CosineTable $0297FC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PlaneA_InitializeHScrollRowsFromCamera $03A79A */
/* @external Random_Next $003630 */
/* @external SineTable $02977C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* END MODULE OWNERSHIP */
/*
 * Vortex Base: target-order preview, paced mover volley and core-defeat return.
 * Dice Palace encounter $08 installs the fixed root; seven displayed targets
 * supply short-record links for both child routes. Motion is integrated later
 * by the shared engine. Defeat converts targets and the homing child into
 * paired radial emitters; player loss returns without stamping the board.
 * Child visual identities and two unread scratch writes remain bounded unknowns.
 */

    .section .rom.dice_palace_vortex_base,"ax",@progbits
    .global VortexBase_Update
    .global VortexBaseTargetMover_Update
    .global VortexBaseDefeatHomingProjectile_Update

    .extern Angle_FromDeltaXY
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScriptStep_DirectionalOrb16Frames
    .extern CosineTable
    .extern SoundCommandQueue_Enqueue
    .extern Random_Next
    .extern PlaneA_InitializeHScrollRowsFromCamera
    .extern DicePalaceEncounter_ReturnToBoard
    .extern FindFreeRecord_D400
    .extern SineTable

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/banner_modes.inc"

/*
 * @input A5.l Vortex Base root record, installed at C980 by board phase $44
 * @trash D0 D1 D2 D7 A0 A1 A2 A5
 * @preserve D3 D4 D5 D6 A3 A4 A6
 * @effect advances target selection, volley, defeat, or board-return state
 * Writes current palette line 1 colours 8..10 before unchecked phase dispatch.
 * Phase/difficulty must be aligned table offsets; D400 spawns do not clear slots.
 * Negative vitality preempts even phase zero. Nonzero active masks reject an
 * invalid/disabled selected player before that; zero bypasses only this gate.
 * Board conversion clears the tail; later phases reuse it. A5 is restored to
 * C980 by order selection. Normal returns commit only preterminal board slots;
 * abort sets suppression. SP balanced, CCR internal; sound is a RAM queue.
 * @evidence Confirmed
 */
VortexBase_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  VortexBase_RunEncounter
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  VortexBase_CheckPlayer1Active
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  VortexBase_ReturnAfterPlayerLoss
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  VortexBase_RunEncounter
    bra.opt  VortexBase_ReturnAfterPlayerLoss
VortexBase_CheckPlayer1Active:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  VortexBase_RunEncounter
VortexBase_ReturnAfterPlayerLoss:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
VortexBase_RunEncounter:
    move.w  recVitality(a5), d0
    bpl.opt  VortexBase_UpdatePaletteFlash
    move.w  #VortexBasePhase_WaitForDefeatChild, vortexBaseState(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recVitality(a5)
    move.w  #VortexBaseDefeatOrderOffset, vortexBaseSelectedOrderOffset(a5)
    jsr  FindFreeRecord_D400.l
    beq.opt  VortexBase_InstallDefeatHomingProjectile
    movea.w  #VortexBaseDefeatHomingFallbackRecord, a0
VortexBase_InstallDefeatHomingProjectile:
    move.w  #ObjectSelector_VortexBaseDefeatHomingProjectile, recType(a0)
    move.w  #VortexBaseDefeatPhase_Initialize, vortexBaseState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  #VortexBaseFloorY, recScreenY(a0)
VortexBase_UpdatePaletteFlash:
    cmpi.w  #VortexBasePhase_WaitForDefeatChild, vortexBaseState(a5)
    bpl.opt  VortexBase_UseBrightPalette
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  VortexBase_UseDimPalette
VortexBase_UseBrightPalette:
    subq.w  #0x1, vortexBasePaletteFlashTimer(a5)
    bpl.opt  VortexBase_UseDimPalette
    move.w  #0x3, vortexBasePaletteFlashTimer(a5)
    movea.l  #VortexBase_PalettePatchBright, a0
    bra.opt  VortexBase_WritePaletteAndDispatch
VortexBase_UseDimPalette:
    movea.l  #VortexBase_PalettePatchDim, a0
VortexBase_WritePaletteAndDispatch:
    bsr.w  VortexBase_WritePalettePatch
    movea.w  vortexBaseState(a5), a0
    movea.l  VortexBase_EncounterPhaseTable(pc, a0.w), a0
    jmp  (a0)

VortexBase_EncounterPhaseTable:
    .4byte  VortexBase_InitializeArena /* phase $00 */
    .4byte  VortexBase_WaitForOpeningBanner /* phase $04 */
    .4byte  VortexBase_WaitBeforeTargetSequence /* phase $08 */
    .4byte  VortexBase_SelectNextTarget /* phase $0C */
    .4byte  VortexBase_FlashSelectedTarget /* phase $10 */
    .4byte  VortexBase_BeginVolleyDelay /* phase $14 */
    .4byte  VortexBase_InitializeVolley /* phase $18 */
    .4byte  VortexBase_SpawnVolley /* phase $1C */
    .4byte  VortexBase_WaitForVolleyResolutionAndPatrol /* phase $20 */
    .4byte  VortexBase_WaitForDefeatChild /* phase $24 */
    .4byte  VortexBase_ReturnAfterDefeatDelay /* phase $28 */

VortexBase_InitializeArena:
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #RecControl_ApplyMotionX, recRenderState(a5)
    move.l  #RecBounds(-16, 64, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #VortexBaseInitialVitality, recVitality(a5)
    move.w  #0x0, vortexBasePaletteFlashTimer(a5)
    move.w  #VortexBaseCenterX, recScreenX(a5)
    move.w  #VortexBaseFloorY, recScreenY(a5)
    bsr.w  VortexBase_BuildTargetFormation
    bsr.w  VortexBase_InitializeFixedArenaRecords
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    jmp  PlaneA_InitializeHScrollRowsFromCamera.l
VortexBase_WaitForOpeningBanner:
    cmpi.w  #BannerMode_Idle, BannerMode.w
    bne.opt  VortexBase_WaitForOpeningBannerReturn
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #DicePalaceEncounterControllerRecord, BannerBossRecord.w
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
VortexBase_WaitForOpeningBannerReturn:
    rts
VortexBase_WaitBeforeTargetSequence:
    /* Board conversion seeds +$4E=0; subsequent volleys seed $40 (65 calls). */
    subq.w  #0x1, vortexBasePhaseTimer(a5)
    bpl.opt  VortexBase_WaitBeforeTargetSequenceReturn
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #VortexBase_OrderPhase_First, vortexBaseOrderPhaseOffset(a5)
    move.w  #0x0, vortexBaseOrderCursor(a5)
    bra.w  VortexBase_SelectTargetOrderFromRandom
VortexBase_WaitBeforeTargetSequenceReturn:
    rts
VortexBase_SelectNextTarget:
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    bsr.w  VortexBaseMover_SelectNextTargetWithStepBudget
    movea.l  #VortexBase_TargetFlashTimerByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), vortexBasePhaseTimer(a5)
    cmpi.w  #VortexBasePhase_BeginVolleyDelay, vortexBaseState(a5)
    bpl.opt  VortexBase_SelectNextTargetReturn
    move.b  #0xa6, d0
    jmp  SoundCommandQueue_Enqueue.l
VortexBase_SelectNextTargetReturn:
    rts

/* DifficultySetting is an even WORD-table byte offset $00/$02/$04/$06.
 * Decrement before testing: these flash seeds expire after 17/13/9/5 calls. */
VortexBase_TargetFlashTimerByDifficulty:
    .2byte  0x0010,0x000C,0x0008,0x0004

VortexBase_FlashSelectedTarget:
    movea.w  vortexBaseMoverTargetRecord(a5), a0
    subq.w  #0x1, vortexBasePhaseTimer(a5)
    bpl.opt  VortexBase_ShowSelectedTarget
    move.w  #VortexBaseTargetTileAttributes, recTileAttributes(a0)
    subq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    rts
VortexBase_ShowSelectedTarget:
    move.w  #VortexBaseFlashingTargetTileAttributes, recTileAttributes(a0)
    rts
VortexBase_BeginVolleyDelay:
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #VortexBaseVolleyDelayTimerSeed, vortexBasePhaseTimer(a5)
    rts
VortexBase_InitializeVolley:
    subq.w  #0x1, vortexBasePhaseTimer(a5)
    bpl.opt  VortexBase_InitializeVolleyReturn
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    /* +$48 masks the last preview step budget to 4/C; no consumer of that value is known. */
    addq.w  #0x4, 0x48(a5)
    andi.w  #0xc, 0x48(a5) /* masked scratch; no consumer before its next typed write */
    move.w  #VortexBaseVolleyAttemptCount-1, vortexBaseVolleyRemaining(a5)
    move.w  #VortexBaseFirstSpawnTimerSeed, vortexBaseVolleySpawnTimer(a5)
    /* Not a live-child count: retirements subtract, final spawn adds one. */
    move.w  #0xffff, vortexBaseVolleyCompletionCounter(a5)
VortexBase_InitializeVolleyReturn:
    rts
VortexBase_SpawnVolley:
    subq.w  #0x1, vortexBaseVolleySpawnTimer(a5)
    bpl.opt  VortexBase_SpawnVolleyReturn
    movea.l  #VortexBase_SpawnIntervalByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), vortexBaseVolleySpawnTimer(a5)
    bsr.w  VortexBase_SpawnTargetMover
    subq.w  #0x1, vortexBaseVolleyRemaining(a5)
    bpl.opt  VortexBase_SpawnVolleyReturn
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    addq.w  #0x1, vortexBaseVolleyCompletionCounter(a5)
    move.w  #0x100, vortexBasePhaseTimer(a5)
VortexBase_SpawnVolleyReturn:
    rts

/* Reload seeds, so successive spawn attempts are 5/4/3/3 updates apart. */
VortexBase_SpawnIntervalByDifficulty:
    .2byte  0x0004,0x0003,0x0002,0x0002

VortexBase_WaitForVolleyResolutionAndPatrol:
    /* +$4E=$100 above is not a timeout here. Only a negative counter restarts. */
    move.w  vortexBaseVolleyCompletionCounter(a5), d0
    bpl.opt  VortexBase_PatrolAndWriteHScroll
    move.w  #VortexBasePhase_WaitBeforeTargetSequence, vortexBaseState(a5)
    move.w  #VortexBaseBetweenOrdersTimerSeed, vortexBasePhaseTimer(a5)
VortexBase_PatrolAndWriteHScroll:
    bra.w  VortexBase_PatrolHorizontallyAndWriteHScroll
VortexBase_WaitForDefeatChild:
    move.w  #0x4, ScreenShakeXCountdown.w
    rts
VortexBase_ReturnAfterDefeatDelay:
    subq.w  #0x1, vortexBaseDefeatReturnTimer(a5)
    bpl.opt  VortexBase_ReturnAfterDefeatDelayReturn
    jsr  DicePalaceEncounter_ReturnToBoard.l
VortexBase_ReturnAfterDefeatDelayReturn:
    rts
/*
 * @input A5.l Vortex Base target-mover record
 * @trash D0 D1 D2 A0 A1
 * @preserve D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @effect follows the selected target order and signals volley completion on retirement
 * Clean phase/cursors/motion are supplied by scheduler-cleared storage, not
 * this constructor. The root's selected order is read on each target lookup.
 * Root phase $24+ retires without decrementing the counter. Normal phase $08
 * decrements once under scheduler clearing, not once per arbitrary call.
 * SP balanced, CCR internal; no sound/port writes or position integration.
 * @evidence Confirmed
 */
VortexBaseTargetMover_Update:
    cmpi.w  #VortexBasePhase_WaitForDefeatChild, VortexBaseControllerState.w
    bmi.opt  VortexBaseTargetMover_Dispatch
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
VortexBaseTargetMover_Dispatch:
    movea.w  vortexBaseState(a5), a0
    movea.l  VortexBaseTargetMover_RoutePhaseTable(pc, a0.w), a0
    jmp  (a0)

VortexBaseTargetMover_RoutePhaseTable:
    .4byte  VortexBaseTargetMover_Initialize /* phase $00 */
    .4byte  VortexBaseTargetMover_FollowOrder /* phase $04 */
    .4byte  VortexBaseTargetMover_RetireAndSignalCompletion /* phase $08 */

VortexBaseTargetMover_Initialize:
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionX+RecControl_ApplyMotionY, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-6, 6, -6, 6), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.w  #0x4, recDamage(a5)
    move.w  #VortexBaseUnassignedTargetLink, vortexBaseMoverTargetRecord(a5)
    bsr.w  VortexBaseMover_SelectNextTargetWithStepBudget
    bsr.w  VortexBaseMover_SetAppearanceFromAngle
    bra.w  VortexBaseMover_LoadStepBudget
VortexBaseTargetMover_FollowOrder:
    bsr.w  VortexBaseMover_AccelerateTowardTarget
    bsr.w  VortexBaseMover_IsStrictlyWithinEightPixelsOfTarget
    bpl.opt  VortexBaseTargetMover_FollowOrderReturn
    movea.w  vortexBaseMoverTargetRecord(a5), a0
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    /* +$4E is cleared on target arrival; no child-side reader is established. */
    move.w  #0x0, 0x4e(a5)
    bsr.w  VortexBaseMover_SelectNextTargetWithStepBudget
    bsr.w  VortexBaseMover_SetAppearanceFromAngle
    bra.w  VortexBaseMover_LoadStepBudget
VortexBaseTargetMover_FollowOrderReturn:
    rts
VortexBaseTargetMover_RetireAndSignalCompletion:
    move.w  #RecControl_Retire, recRenderState(a5)
    subq.w  #0x1, VortexBaseVolleyCompletionCounter.w
    rts
/*
 * @input A5.l Vortex Base defeat-homing record
 * @trash D0 D1 D2 A0 A1
 * @preserve D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @effect visits the target formation, converts targets, and advances the root return phase
 * Root selects order 4, which visits all seven targets once. Target conversions
 * request five radial children without clearing other target fields. Root
 * arrival converts this record (nine children), sets C980 phase $28/timer $20.
 * Every-fourth-frame trail allocation failure skips sound CE; motion is external.
 * SP balanced, CCR internal. The fixed fallback DFA0 is only partially written.
 * @evidence Confirmed
 */
VortexBaseDefeatHomingProjectile_Update:
    movea.w  vortexBaseState(a5), a0
    movea.l  VortexBaseDefeatHomingProjectile_DefeatPhaseTable(pc, a0.w), a0
    jmp  (a0)

VortexBaseDefeatHomingProjectile_DefeatPhaseTable:
    .4byte  VortexBaseDefeatHomingProjectile_Initialize /* phase $00 */
    .4byte  VortexBaseDefeatHomingProjectile_VisitTargets /* phase $04 */
    .4byte  VortexBaseDefeatHomingProjectile_TargetRoot /* phase $08 */
    .4byte  VortexBaseDefeatHomingProjectile_ReturnToRoot /* phase $0C */

VortexBaseDefeatHomingProjectile_Initialize:
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #RecControl_ApplyMotionX+RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #VortexBaseDefeatStepTimerSeed, vortexBaseMoverStepTimer(a5)
    move.w  #VortexBaseUnassignedTargetLink, vortexBaseMoverTargetRecord(a5)
    move.w  #0x0, vortexBaseOrderCursor(a5)
    move.w  #VortexBase_OrderPhase_First, vortexBaseOrderPhaseOffset(a5)
    bra.w  VortexBaseMover_SelectNextTarget
VortexBaseDefeatHomingProjectile_VisitTargets:
    bsr.w  VortexBase_SpawnDefeatHomingEffect
    bsr.w  VortexBaseMover_AccelerateTowardTarget
    bsr.w  VortexBaseMover_IsStrictlyWithinEightPixelsOfTarget
    bpl.opt  VortexBaseDefeatHomingProjectile_VisitTargetsReturn
    movea.w  vortexBaseMoverTargetRecord(a5), a0
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    /* +$4E is cleared on target arrival; no child-side reader is established. */
    move.w  #0x0, 0x4e(a5)
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a0)
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a0)
    move.w  #0x4, PairedRadialEmitter_LastChildIndex(a0)
    move.w  #0x20, PairedRadialEmitter_AngleStep(a0)
    bsr.w  VortexBaseMover_SelectNextTarget
    move.w  #VortexBaseDefeatStepTimerSeed, vortexBaseMoverStepTimer(a5)
VortexBaseDefeatHomingProjectile_VisitTargetsReturn:
    rts
VortexBaseDefeatHomingProjectile_TargetRoot:
    bsr.w  VortexBase_SpawnDefeatHomingEffect
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    move.w  #VortexBaseDefeatStepTimerSeed, vortexBaseMoverStepTimer(a5)
    move.w  #DicePalaceEncounterControllerRecord, vortexBaseMoverTargetRecord(a5)
    bsr.w  VortexBaseMover_AimAtTarget
    rts
VortexBaseDefeatHomingProjectile_ReturnToRoot:
    bsr.w  VortexBase_SpawnDefeatHomingEffect
    bsr.w  VortexBaseMover_AccelerateTowardTarget
    bsr.w  VortexBaseMover_IsStrictlyWithinEightPixelsOfTarget
    bpl.opt  VortexBaseDefeatHomingProjectile_ReturnToRootReturn
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  VortexBaseControllerX.w, recScreenX(a5)
    move.w  VortexBaseControllerY.w, recScreenY(a5)
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    move.w  #RecState_Init, recState(a5) /* shared emitter does not dispatch on this word */
    move.w  #0x60, PairedRadialEmitter_AnglePhase(a5)
    move.w  #0x8, PairedRadialEmitter_LastChildIndex(a5)
    move.w  #0x10, PairedRadialEmitter_AngleStep(a5)
    move.w  #VortexBasePhase_ReturnAfterDefeatDelay, VortexBaseControllerState.w
    move.w  #VortexBaseDefeatReturnTimerSeed, VortexBaseControllerDefeatReturnTimer.w
VortexBaseDefeatHomingProjectile_ReturnToRootReturn:
    rts
VortexBase_BuildTargetFormation:
    /* Inactive selectors still publish/render; fields not assigned here survive. */
    movea.w  #VortexBaseTargetRecords, a0
    move.w  #VortexBaseTargetCount-1, d7
    movea.l  #VortexBase_TargetX, a1
    movea.l  #VortexBase_TargetY, a2
    moveq  #0, d0
VortexBase_BuildTargetFormationLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #VortexBaseTargetTileAttributes, recTileAttributes(a0)
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a0)
    move.w  (a1, d0.w), recScreenX(a0)
    move.w  (a2, d0.w), recScreenY(a0)
    addq.w  #0x2, d0
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, VortexBase_BuildTargetFormationLoop
    rts

VortexBase_TargetX:
    .2byte  0x0120,0x0096,0x01AA,0x0096,0x01AA,0x0096,0x01AA
VortexBase_TargetY:
    .2byte  0x00B0,0x00B0,0x00B0,0x00E0,0x00E0,0x0110,0x0110

/*
 * @input A5.l fixed C980 root; RandomState high WORD before advancing RNG
 * @output A5.l fixed C980 root; D7.w $FFFF
 * @trash D0 D7 A5
 * @effect writes one selected-order offset and advances RandomState once
 * DBRA seed zero deliberately makes the A5+=2 step run only once.
 * SP balanced, CCR internal; no sound/port writes.
 */
VortexBase_SelectTargetOrderFromRandom:
    move.w  #0x0, d7
VortexBase_SelectTargetOrderFromRandomOnce:
    move.w  RandomState.w, d0
    andi.w  #VortexBaseTargetOrderPointerMask, d0
    move.w  d0, vortexBaseSelectedOrderOffset(a5)
    move.l  d7, -(a7)
    jsr  Random_Next.l
    move.l  (a7)+, d7
    adda.w  #0x2, a5
    dbra  d7, VortexBase_SelectTargetOrderFromRandomOnce
    movea.w  #DicePalaceEncounterControllerRecord, a5
    rts
VortexBase_SpawnTargetMover:
    move.w  recScreenX(a5), d1
    move.w  #VortexBaseFloorY, d2
    bra.w  VortexBase_SpawnTargetMoverWithPosition
/*
 * @input D1.w spawn X; D2.w spawn Y; A5.l root (preserved)
 * @trash D0 A0
 * @preserve D1 D2
 * @effect attempts one D400 install (selector/X/Y only), queues B6 on frame&3==0
 * Sound precedes allocation, including failure. No phase/cursor/motion clear,
 * no counter compensation. CCR internal, SP balanced; queue is RAM, not a port.
 */
VortexBase_SpawnTargetMoverWithPosition:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  VortexBase_AllocateTargetMover
    move.b  #0xb6, d0
    jsr  SoundCommandQueue_Enqueue.l
VortexBase_AllocateTargetMover:
    jsr  FindFreeRecord_D400.l
    bne.opt  VortexBase_SpawnTargetMoverReturn
    move.w  #ObjectSelector_VortexBaseTargetMover, recType(a0)
    move.w  d1, recScreenX(a0)
    move.w  d2, recScreenY(a0)
VortexBase_SpawnTargetMoverReturn:
    rts
VortexBaseMover_SelectNextTargetWithStepBudget:
    bsr.w  VortexBaseMover_LoadStepBudget
/*
 * @input A5.l root/mover/defeat record with valid order cursor and phase
 * @trash D0 D1 D2 A0
 * @effect consumes root-selected order bytes, installs target link/angle or advances phase
 * The root choice is live, not copied to children. Equal current links are
 * skipped; bit-6 termination sets +$50=2 and advances +$04 by four immediately.
 * The reset-cursor branch requires +$50 to stay below 2 after adding 2, so it is
 * not reached from clean zero. No second selected-order WORD is read normally.
 * SP balanced, CCR internal; malformed cursors/links have no bounds guard.
 */
VortexBaseMover_SelectNextTarget:
    moveq  #0, d1
    movea.w  #VortexBaseControllerSelectedOrderOffset, a0
    move.w  vortexBaseOrderPhaseOffset(a5), d0
    move.w  (a0, d0.w), d0
    movea.l  #VortexBase_TargetOrders, a0
    movea.l  (a0, d0.w), a0
    move.w  vortexBaseOrderCursor(a5), d0
    addq.w  #0x1, vortexBaseOrderCursor(a5)
    move.b  (a0, d0.w), d1
    btst  #VortexBaseTargetOrderEndBit, d1
    bne.opt  VortexBaseMover_FinishTargetOrder
    movea.l  #VortexBase_TargetRecordPointers, a0
    move.w  (a0, d1.w), d1
    cmp.w  vortexBaseMoverTargetRecord(a5), d1
    beq.opt  VortexBaseMover_SelectNextTarget
    move.w  d1, vortexBaseMoverTargetRecord(a5)
    bra.w  VortexBaseMover_AimAtTarget
VortexBaseMover_FinishTargetOrder:
    addq.w  #VortexBase_OrderPhase_Stride, vortexBaseOrderPhaseOffset(a5)
    cmpi.w  #VortexBase_OrderPhase_Stride, vortexBaseOrderPhaseOffset(a5)
    bpl.opt  VortexBaseMover_AdvanceToRetirementPhaseAfterOrder
    move.w  #0x0, vortexBaseOrderCursor(a5)
    bra.opt  VortexBaseMover_SelectNextTarget
VortexBaseMover_AdvanceToRetirementPhaseAfterOrder:
    addq.w  #VortexBasePhase_Stride, vortexBaseState(a5)
    rts

/*
 * Eight pointer-table entries selected by vortexBaseSelectedOrderOffset. The
 * eighth deliberately aliases order 0. Bytes 0/2/.../C index the target-record
 * word table; bit 6 ends the run.
 */
VortexBase_TargetOrders:
    .4byte  VortexBase_TargetOrder0
    .4byte  VortexBase_TargetOrder1
    .4byte  VortexBase_TargetOrder2
    .4byte  VortexBase_TargetOrder3
    .4byte  VortexBase_TargetOrder4
    .4byte  VortexBase_TargetOrder5
    .4byte  VortexBase_TargetOrder6
    .4byte  VortexBase_TargetOrder0
VortexBase_TargetOrder0:
    .byte  0x00,0x02,0x06,0x0A,0x0C,0x08,0x04,0x00,VortexBaseTargetOrderEnd,0x00
VortexBase_TargetOrder1:
    .byte  0x00,0x0C,0x06,0x08,0x0A,0x00,VortexBaseTargetOrderEnd,0x00
VortexBase_TargetOrder2:
    .byte  0x00,0x02,0x08,0x06,0x0C,0x0A,0x04,VortexBaseTargetOrderEnd
VortexBase_TargetOrder3:
    .byte  0x00,0x0A,0x0C,0x00,0x06,0x08,0x00,VortexBaseTargetOrderEnd
VortexBase_TargetOrder4:
    .byte  0x00,0x0A,0x06,0x02,0x0C,0x08,0x04,VortexBaseTargetOrderEnd
VortexBase_TargetOrder5:
    .byte  0x00,0x0C,0x0A,0x00,VortexBaseTargetOrderEnd,0x00
VortexBase_TargetOrder6:
    .byte  0x00,0x04,0x08,0x06,0x0A,0x0C,VortexBaseTargetOrderEnd,0x00
/* Indexed by each even target-order byte. */
VortexBase_TargetRecordPointers:
    .2byte  VortexBaseTargetRecords
    .2byte  VortexBaseTargetRecords+VortexBaseTargetRecordStride
    .2byte  VortexBaseTargetRecords+2*VortexBaseTargetRecordStride
    .2byte  VortexBaseTargetRecords+3*VortexBaseTargetRecordStride
    .2byte  VortexBaseTargetRecords+4*VortexBaseTargetRecordStride
    .2byte  VortexBaseTargetRecords+5*VortexBaseTargetRecordStride
    .2byte  VortexBaseTargetRecords+6*VortexBaseTargetRecordStride

VortexBaseMover_AimAtTarget:
    movea.w  vortexBaseMoverTargetRecord(a5), a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #VortexBaseHeadingIndexMask, d2
    move.w  d2, vortexBaseMoverTargetAngle(a5)
    rts
VortexBaseMover_SetAppearanceFromAngle:
    /* Sixteen 8-byte duration/descriptor rows, starting at the first descriptor.
       Copy six descriptor bytes only; the duration WORD is not interpreted. */
    move.w  vortexBaseMoverTargetAngle(a5), d0
    subi.w  #0xfff8, d0
    asr.w  #0x2, d0
    andi.l  #0x3c, d0
    asl.w  #0x1, d0
    addi.l  #AppearanceScriptStep_DirectionalOrb16Frames, d0
    movea.l  d0, a0
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0), recSingleSpriteOffsets(a5)
    rts
VortexBaseMover_LoadStepBudget:
    movea.l  #VortexBaseMover_StepBudgetByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), vortexBaseMoverStepTimer(a5)
    rts

/* Signed Q14 words add directly to 16.16 motion: peak acceleration is 1/4 px.
 * These seeds allow 17/25/33/33 acceleration calls, not that many pixels. */
VortexBaseMover_StepBudgetByDifficulty:
    .2byte  0x0010,0x0018,0x0020,0x0020

/*
 * @input A5.l mover/defeat; +$4C even heading byte index $00..$1FE
 * @trash D0 D1 D2 A0 A1
 * @effect adds sign-extended Q14 samples to 16.16 motion while +$48 is nonnegative
 * Timer zero still accelerates then becomes $FFFF. Position is not updated here.
 * SP balanced, CCR internal; no queue/hardware writes.
 */
VortexBaseMover_AccelerateTowardTarget:
    move.w  vortexBaseMoverTargetAngle(a5), d2
    move.w  vortexBaseMoverStepTimer(a5), d0
    bmi.opt  VortexBaseMover_AccelerateTowardTargetReturn
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    add.l  d0, recMotionY(a5)
    add.l  d1, recMotionX(a5)
    subq.w  #0x1, vortexBaseMoverStepTimer(a5)
VortexBaseMover_AccelerateTowardTargetReturn:
    rts
/*
 * @input A5.l record; +$4A valid short-record pointer
 * @output CCR N=1 iff both wrapped WORD deltas have magnitude strictly below 8
 * @trash D0 D1 A0
 * @effect none; integer positions only, no fractional-distance test
 * BPL consumes N, not a signed relational condition. Other CCR bits are internal.
 * SP balanced; no queue/hardware writes.
 */
VortexBaseMover_IsStrictlyWithinEightPixelsOfTarget:
    movea.w  vortexBaseMoverTargetRecord(a5), a0
    move.w  recScreenX(a0), d0
    move.w  recScreenY(a0), d1
    sub.w  recScreenX(a5), d0
    bpl.opt  VortexBaseMover_CheckTargetYDistance
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
VortexBaseMover_CheckTargetYDistance:
    cmpi.w  #VortexBaseTargetArrivalExtent, d0
    bpl.opt  VortexBaseMover_TargetDistanceResult
    sub.w  recScreenY(a5), d1
    bpl.opt  VortexBaseMover_CompareTargetYDistance
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
VortexBaseMover_CompareTargetYDistance:
    cmpi.w  #VortexBaseTargetArrivalExtent, d1
VortexBaseMover_TargetDistanceResult:
    rts
VortexBase_PatrolHorizontallyAndWriteHScroll:
    bsr.opt  VortexBase_PatrolHorizontally
    bra.opt  VortexBase_WriteHScrollRows
VortexBase_PatrolHorizontally:
    /* Reverse after moving: left overshoots to $DF; right reaches $160. No clamp. */
    move.w  vortexBasePatrolDirection(a5), d0
    bne.opt  VortexBase_PatrolRight
    subq.w  #0x1, recScreenX(a5)
    cmpi.w  #VortexBasePatrolLeftBoundary, recScreenX(a5)
    bpl.opt  VortexBase_PatrolReturn
    move.w  #VortexBasePatrol_Right, vortexBasePatrolDirection(a5)
    rts
VortexBase_PatrolRight:
    addq.w  #0x1, recScreenX(a5)
    cmpi.w  #VortexBasePatrolRightBoundary, recScreenX(a5)
    bmi.opt  VortexBase_PatrolReturn
    move.w  #VortexBasePatrol_Left, vortexBasePatrolDirection(a5)
VortexBase_PatrolReturn:
    rts
/*
 * @input A5.l root; integer X
 * @trash D0 D7 A0
 * @effect writes six Plane-A WORD rows E6C0..E760, stride $20, value X-$120
 * Plane-B words and other rows survive. SP balanced, CCR internal; no DMA/port.
 */
VortexBase_WriteHScrollRows:
    move.w  recScreenX(a5), d0
    addi.w  #-VortexBaseCenterX, d0
    movea.l  #VortexBasePlaneAHScrollRows, a0
    move.w  #VortexBaseHScrollRowCount-1, d7
VortexBase_WriteHScrollRowsLoop:
    move.w  d0, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, VortexBase_WriteHScrollRowsLoop
    rts
VortexBase_InitializeFixedArenaRecords:
    movea.w  #VortexBaseFixedArenaRecords, a0
    moveq  #1, d7
VortexBase_InitializeFixedArenaRecordsLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-32, 127, -128, 127), recSecondaryBoundsLocalTop(a0)
    move.w  #VortexBaseFloorY, recScreenY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, VortexBase_InitializeFixedArenaRecordsLoop
    move.w  #0xa0, VortexBaseLeftSolidRecord+recScreenX
    move.w  #0x1a0, VortexBaseRightSolidRecord+recScreenX
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(0, 127, -128, 127), recPrimaryBoundsLocalTop(a0)
    move.w  #VortexBaseFloorY, recScreenY(a0)
    move.w  #VortexBaseCenterX, recScreenX(a0)
    rts
/*
 * @input A0.l three native colour WORDs (dim or bright patch)
 * @output A0.l input+6; A1.l $FFFFE336; D7.w $FFFF
 * @trash A0 A1 D7
 * @effect writes current palette E330..E335 only, no target mirror or CRAM/port
 * SP balanced, CCR internal; the shared palette uploader submits it later.
 */
VortexBase_WritePalettePatch:
    movea.l  #VortexBasePalettePatchDestination, a1
    move.w  #VortexBasePalettePatchColorCount-1, d7
VortexBase_WritePalettePatchLoop:
    move.w  (a0)+, (a1)+
    dbra  d7, VortexBase_WritePalettePatchLoop
    rts

VortexBase_PalettePatchDim:
    .2byte  0x06CE,0x00AE,0x006E
VortexBase_PalettePatchBright:
    .2byte  0x0EEE,0x06EE,0x00CE

VortexBase_SpawnDefeatHomingEffect:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  VortexBase_SpawnDefeatHomingEffectReturn
    jsr  FindFreeRecord_D400.l
    bne.opt  VortexBase_SpawnDefeatHomingEffectReturn
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.b  #0xce, d0
    jmp  SoundCommandQueue_Enqueue.l
VortexBase_SpawnDefeatHomingEffectReturn:
    rts
