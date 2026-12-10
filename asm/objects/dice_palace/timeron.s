/* MODULE OWNERSHIP */
/* @module dice_palace_timeron $0461D2 $0468BA */
/* @region m68k_code timeron_update $0461D2 $046270 */
/* @region pointer_table timeron_lifecycle_phase_dispatch_table $046270 $046280 */
/* @region m68k_code timeron_initialize $046280 $046300 */
/* @region m68k_code timeron_run_battle_phase $046300 $046398 */
/* @region pointer_table timeron_packed_frame_by_frame_phase $046398 $0463B8 */
/* @region m68k_code timeron_defeat_shake $0463B8 $0463EA */
/* @region m68k_code timeron_defeat_fly_away $0463EA $04640C */
/* @region m68k_code timeron_drift_toward_player $04640C $04647C */
/* @region structured_data timeron_drift_speed_by_difficulty $04647C $046484 */
/* @region m68k_code timeron_spawn_hazard_on_timer $046484 $0464BE */
/* @region m68k_code timeron_hscroll_helpers $0464BE $0464F8 */
/* @region m68k_code timeron_update_hit_palette $0464F8 $04655E */
/* @region m68k_code timeron_spawn_defeat_debris $04655E $0465B8 */
/* @region structured_data timeron_debris_velocities $0465B8 $0465C0 */
/* @region m68k_code timeron_hazard_update $0465C0 $0465CA */
/* @region pointer_table timeron_hazard_lifecycle_phase_dispatch_table $0465CA $0465E6 */
/* @region m68k_code timeron_hazard_initialize_and_bounce_phase $0465E6 $046614 */
/* @region m68k_code timeron_hazard_bounce_and_apex_retirement_phase $046614 $046674 */
/* @region m68k_code timeron_hazard_apex_retirement_phase $046674 $046690 */
/* @region m68k_code timeron_hazard_orbit_entry_phase $046690 $046726 */
/* @region m68k_code timeron_hazard_apex_approach_phase $046726 $046760 */
/* @region m68k_code timeron_hazard_orbit_phase $046760 $046784 */
/* @region m68k_code timeron_hazard_collapse_phase $046784 $0467B8 */
/* @region m68k_code timeron_hazard_build_bodies $0467B8 $0467E6 */
/* @region m68k_code timeron_hazard_orbit_bodies $0467E6 $04689C */
/* @region m68k_code timeron_hazard_retire_bodies $04689C $0468BA */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external Timeron_PackedFrame0 $0F4DBA */
/* @external Timeron_PackedFrame1 $0F4DF8 */
/* @external Timeron_PackedFrame2 $0F4E36 */
/* @external Timeron_PackedFrame3 $0F4E74 */
/* @external Timeron_PackedFrame4 $0F4EB2 */
/* @external Timeron_PackedFrame5 $0F4EF0 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external PlaneA_InitializeHScrollRowsFromCamera $03A79A */
/* @external AppearanceScriptStep_BurstPal0LargeTail $0563AC */
/* @external DicePalacePaletteFixup07_Colors $0418C2 */
/* END MODULE OWNERSHIP */
/*
 * Timeron core and reversible four-body hazards. The banner owner publishes
 * the fixed phase counter; root and hazards consume that same phase contract.
 * This owner keeps history, scroll/palette output, partial child construction
 * and defeat cleanup together. The encounter loader owns resources and the
 * shared board-return path owns the final retirement sweep.
 */

    .section .rom.dice_palace_timeron,"ax",@progbits

    .global Timeron_Update
    .global TimeronHazard_Update

    .extern AwardScore
    .extern FindFreeRecord_D400
    .extern Timeron_PackedFrame0
    .extern Timeron_PackedFrame1
    .extern Timeron_PackedFrame2
    .extern Timeron_PackedFrame3
    .extern Timeron_PackedFrame4
    .extern Timeron_PackedFrame5
    .extern AppearanceScript_BurstPal3
    .extern SineTable
    .extern CosineTable
    .extern RequestSoundCAEveryEighthFrame
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard
    .extern PlaneA_InitializeHScrollRowsFromCamera
    .extern AppearanceScriptStep_BurstPal0LargeTail
    .extern DicePalacePaletteFixup07_Colors

    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/game_vdp.inc"

/*
 * @input A5.l C980 root; valid phase and selected player/preterminal board slot
 * @trash A0 A1 A2 D0 D1 D2 D7
 * @preserve D3 D4 D5 D6 A3 A4 A5 A6
 * @effect nonzero masks reject disabled/invalid players before palette/dispatch.
 * Phase 0 ignores incoming negative vitality; later phases clear vitality,
 * membership and X motion, sweep nonzero descendants, award BCD $17705 and shake.
 * @note zero masks continue; CCR is not a public result
 * @evidence Confirmed
 */
Timeron_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  Timeron_Update_ProcessActivePlayer
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  Timeron_Update_CheckPlayerOneMask
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  Timeron_Update_ReturnInactivePlayer
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  Timeron_Update_ProcessActivePlayer
    bra.opt  Timeron_Update_ReturnInactivePlayer
Timeron_Update_CheckPlayerOneMask:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  Timeron_Update_ProcessActivePlayer
Timeron_Update_ReturnInactivePlayer:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
Timeron_Update_ProcessActivePlayer:
    bsr.w  Timeron_UpdateHitPalette
    tst.w  timeronLifecyclePhase(a5)
    beq.opt  Timeron_DispatchLifecyclePhase
    move.w  recVitality(a5), d0
    bpl.opt  Timeron_DispatchLifecyclePhase
    move.w  #0x40, timeronDefeatDelay(a5)
    move.w  recScreenY(a5), timeronDefeatBaseY(a5)
    move.w  #0x0, recVitality(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #TimeronLifecyclePhase_DefeatShake, timeronLifecyclePhase(a5)
    movea.w  #DicePalaceEncounterScratchRecords, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    move.l  #0x17705, d0 /* 17,705 pts (BCD) */
    jsr  AwardScore.l
Timeron_DispatchLifecyclePhase:
    movea.w  timeronLifecyclePhase(a5), a0
    movea.l  Timeron_LifecyclePhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

Timeron_LifecyclePhaseDispatchTable:
    .4byte  Timeron_Initialize /* initialize phase $00 */
    .4byte  Timeron_RunBattlePhase /* battle phase $04 */
    .4byte  Timeron_DefeatShake /* defeat-impact phase $08 */
    .4byte  Timeron_DefeatFlyAway /* defeat-flight phase $0C */

/*
 * Install core and fixed counter partially: neither counter phase nor root
 * motion is reset here. Counter setup waits for command completion before phase 4.
 */
Timeron_Initialize:
    addq.w  #DicePalace_PhaseStep, timeronLifecyclePhase(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  a5, BannerBossRecord.w
    move.w  #0x976, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-48, 48, -24, 24), recPrimaryBoundsLocalTop(a5)
    move.w  #0xc0, recScreenY(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #RecControl_RenderEnabled+RecControl_PackedMapping+RecControl_ApplyMotionX+RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.l  #Timeron_PackedFrame0, recMappingFrame(a5)
    move.w  #TimeronPositionHistoryBuffer, timeronHistoryCursor(a5)
    move.w  #0x60, timeronHazardSpawnDelay(a5)
    movea.w  #TimeronPhaseCounterRecord, a0
    move.w  #ObjectSelector_TimeronPhaseCounter, recType(a0)
    move.w  #0x7000, timeronPhaseCounterGlyphVramBase(a0)
    move.w  #0x0, timeronPhaseCounterPackedBcdValue(a0)
    move.w  #0x0, timeronPhaseCounterHoldTimer(a0)
    move.w  #0x10e, timeronPhaseCounterDisplayX(a0)
    move.w  #0xa8, timeronPhaseCounterDisplayY(a0)
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    jmp  PlaneA_InitializeHScrollRowsFromCamera.l
/*
 * Counter phase 0 does nothing, 4 clears X motion, C replays history; other
 * values take the forward path. The native 8/C cycle gives 500 stores then
 * 500 reverse reads at 50 updates per BCD step. History stores unmasked X;
 * valid screen X fits thirteen bits. No cursor or counter-domain guard exists.
 */
Timeron_RunBattlePhase:
    movea.w  #TimeronPhaseCounterRecord, a0
    move.w  timeronPhaseCounterDisplayPhase(a0), d0
    beq.w  Timeron_RunBattlePhase_FrameDone
    cmpi.w  #TimeronPhaseCounterDisplayPhase_Hold, d0
    beq.opt  Timeron_RunBattlePhase_HoldCounterPhase
    cmpi.w  #TimeronPhaseCounterDisplayPhase_CountDown, d0
    beq.opt  Timeron_RunBattlePhase_ReplayPackedHistory
    bsr.w  Timeron_SpawnHazardOnTimer
    bsr.w  Timeron_DriftTowardPlayer
    movea.l  #Timeron_PackedFrameByAnimationSlot, a0
    move.w  SceneFrameCounter.w, d0
    andi.w  #TimeronAnimationSlot_ByteOffsetMask, d0
    move.l  (a0, d0.w), recMappingFrame(a5)
    movea.w  timeronHistoryCursor(a5), a0
    move.w  recScreenX(a5), d1
    asl.w  #0x8, d0
    asl.w  #0x3, d0
    andi.w  #TimeronHistory_AnimationSlotMask, d0
    or.w  d0, d1
    move.w  d1, (a0)
    addq.w  #0x2, timeronHistoryCursor(a5)
    bra.w  Timeron_AdvancePlaneAHScrollBands
Timeron_RunBattlePhase_ReplayPackedHistory:
    move.w  #0x60, timeronHazardSpawnDelay(a5)
    move.l  #0x0, recMotionX(a5)
    subq.w  #0x2, timeronHistoryCursor(a5)
    movea.w  timeronHistoryCursor(a5), a0
    move.w  (a0), d0
    move.w  d0, d1
    andi.w  #TimeronHistory_XMask, d1
    move.w  d1, recScreenX(a5)
    asr.w  #0x8, d0
    asr.w  #0x3, d0
    andi.w  #TimeronAnimationSlot_ByteOffsetMask, d0
    movea.l  #Timeron_PackedFrameByAnimationSlot, a0
    move.l  (a0, d0.w), recMappingFrame(a5)
    bra.w  Timeron_ReversePlaneAHScrollBands
Timeron_RunBattlePhase_HoldCounterPhase:
    move.l  #0x0, recMotionX(a5)
Timeron_RunBattlePhase_FrameDone:
    rts

/*
 * Indexed by (SceneFrameCounter & $1C); the last two temporal slots deliberately
 * reuse authored frames 3 and 1. These slots are not lifecycle phases.
 */
Timeron_PackedFrameByAnimationSlot:
    .4byte  Timeron_PackedFrame0
    .4byte  Timeron_PackedFrame1
    .4byte  Timeron_PackedFrame2
    .4byte  Timeron_PackedFrame3
    .4byte  Timeron_PackedFrame4
    .4byte  Timeron_PackedFrame5
    .4byte  Timeron_PackedFrame3
    .4byte  Timeron_PackedFrame1

/*
 * Seed $40 decrements on the detection update too: 65 shake calls total.
 * Snap integer Y to base/base+4, retaining fraction; on expiry enable +2.5 Y
 * motion. Flight subtracts 1/16 per update, initially moving down.
 */
Timeron_DefeatShake:
    move.w  #0x4, ScreenShakeXCountdown.w
    move.w  timeronDefeatBaseY(a5), d1
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x4, d0
    beq.opt  Timeron_DefeatShake_ApplyBaseY
    add.w  d0, d1
Timeron_DefeatShake_ApplyBaseY:
    move.w  d1, recScreenY(a5)
    subq.w  #0x1, timeronDefeatDelay(a5)
    bpl.opt  Timeron_DefeatShake_FrameDone
    addq.w  #DicePalace_PhaseStep, timeronLifecyclePhase(a5)
    move.l  #0x28000, recMotionY(a5)
Timeron_DefeatShake_FrameDone:
    rts
/*
 * Keep shake active, attempt debris on even frames, then accelerate upward.
 * Return tests integer Y before the scheduler's motion pass. Allocation failure
 * does not delay flight; sound CA is independent of allocation.
 */
Timeron_DefeatFlyAway:
    move.w  #0x4, ScreenShakeXCountdown.w
    bsr.w  Timeron_SpawnDefeatDebris
    subi.l  #Timeron_FlightAccelerationY, recMotionY(a5)
    move.w  recScreenY(a5), d0
    bpl.opt  Timeron_DefeatFlyAway_FrameDone
    jsr  DicePalaceEncounter_ReturnToBoard.l
Timeron_DefeatFlyAway_FrameDone:
    rts
/*
 * @input A5.l core; Difficulty even 0/2/4/6, bounded X/velocity
 * @trash A0 D0 D1
 * @preserve D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect accelerate toward player, force inward outside [80,1C0); inner
 * thresholds stop later acceleration but never clamp or replace motion.
 * @note left at -$12000 still subtracts; right at +$12000 already stops
 * @note CCR is not a result
 * @evidence Confirmed
 */
Timeron_DriftTowardPlayer:
    movea.l  #Timeron_DriftAccelerationByDifficultySetting, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), d1
    andi.l  #0xffff, d1
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  recScreenX(a0), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  Timeron_DriftTowardPlayer_SelectRightwardMotion
    cmpi.w  #Timeron_DriftLeftLimit, recScreenX(a5)
    bmi.opt  Timeron_DriftTowardPlayer_AccelerateRight
    btst  #0x7, recMotionX(a5)
    beq.opt  Timeron_DriftTowardPlayer_AccelerateLeft
    cmpi.l  #-Timeron_DriftVelocityThreshold, recMotionX(a5)
    bmi.opt  Timeron_DriftTowardPlayer_FrameDone
Timeron_DriftTowardPlayer_AccelerateLeft:
    sub.l  d1, recMotionX(a5)
    rts
Timeron_DriftTowardPlayer_SelectRightwardMotion:
    cmpi.w  #Timeron_DriftRightLimit, recScreenX(a5)
    bpl.opt  Timeron_DriftTowardPlayer_AccelerateLeft
    btst  #0x7, recMotionX(a5)
    bne.opt  Timeron_DriftTowardPlayer_AccelerateRight
    cmpi.l  #Timeron_DriftVelocityThreshold, recMotionX(a5)
    bpl.opt  Timeron_DriftTowardPlayer_FrameDone
Timeron_DriftTowardPlayer_AccelerateRight:
    add.l  d1, recMotionX(a5)
Timeron_DriftTowardPlayer_FrameDone:
    rts

/*
 * Four WORD accelerations, indexed by the even DifficultySetting byte offset.
 */
Timeron_DriftAccelerationByDifficultySetting:
    .2byte  0x0800,0x1000,0x1800,0x1C00

/*
 * @input A5.l forward-phase core; WORD delay
 * @trash A0 D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect predecrement; negative attempts D400 install of selector/X/Y+30.
 * Success seeds $40+(current RandomState WORD&63), without advancing RNG.
 * @note failed allocation retains the negative timer; arbitrary prolonged
 * failure can wrap it nonnegative. No phase/motion/link fields are cleared.
 * @evidence Confirmed
 */
Timeron_SpawnHazardOnTimer:
    subq.w  #0x1, timeronHazardSpawnDelay(a5)
    bpl.opt  Timeron_SpawnHazardOnTimer_Return
    jsr  FindFreeRecord_D400.l
    bne.opt  Timeron_SpawnHazardOnTimer_Return
    move.w  #ObjectSelector_TimeronHazard, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x30, recScreenY(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x40, d0
    move.w  d0, timeronHazardSpawnDelay(a5)
Timeron_SpawnHazardOnTimer_Return:
    rts
Timeron_AdvancePlaneAHScrollBands:
    moveq  #1, d1
    moveq  #2, d2
    bra.opt  Timeron_UpdatePlaneAHScrollBands
Timeron_ReversePlaneAHScrollBands:
    moveq  #-1, d1
    moveq  #-2, d2
/*
 * @input D1.w upper +/-1, D2.w lower +/-2
 * @trash A0 D0 D7
 * @preserve D1 D2 D3 D4 D5 D6 A1 A2 A3 A4 A5 A6
 * @effect each band's first WORD supplies its new value, replicated to 14/7
 * Plane-A rows at E400..E5A0 / E5C0..E680, stride $20; B lanes retained
 * @note CCR is not a result
 * @evidence Confirmed
 */
Timeron_UpdatePlaneAHScrollBands:
    movea.l  #TimeronPlaneAHScrollRows, a0
    move.w  (a0), d0
    add.w  d1, d0
    moveq  #Timeron_HScrollUpperRowCount-1, d7
Timeron_UpdatePlaneAHScrollBands_UpperRowsLoop:
    move.w  d0, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, Timeron_UpdatePlaneAHScrollBands_UpperRowsLoop
    movea.l  #TimeronPlaneAHScrollLowerGroup, a0
    move.w  (a0), d0
    add.w  d2, d0
    moveq  #Timeron_HScrollLowerRowCount-1, d7
Timeron_UpdatePlaneAHScrollBands_LowerRowsLoop:
    move.w  d0, (a0)
    adda.w  #DicePalace_HScrollRowStride, a0
    dbra  d7, Timeron_UpdatePlaneAHScrollBands_LowerRowsLoop
    rts
/*
 * @input A5.l core; signed hit cooldown and damage-pass-2 status
 * @trash A0 A1 A2 D0 D7
 * @preserve D1 D2 D3 D4 D5 D6 A3 A4 A5 A6
 * @effect negative cooldown plus hit writes one flash update then seed 2;
 * next three calls restore four colors in both buffers and trailing $0040.
 * @note source is first four colors of fixup 07, copied at E300/E380 (not E302)
 * @note CCR is not a result
 * @evidence Confirmed
 */
Timeron_UpdateHitPalette:
    move.w  #0x3, d7
    movea.l  #TimeronHitPaletteBufferA, a1
    movea.l  #TimeronHitPaletteBufferB, a2
    move.w  timeronHitPaletteCooldown(a5), d0
    bmi.opt  Timeron_UpdateHitPalette_CheckDamageHit
    subq.w  #0x1, timeronHitPaletteCooldown(a5)
    bra.opt  Timeron_UpdateHitPalette_RestoreStageColors
Timeron_UpdateHitPalette_CheckDamageHit:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  Timeron_UpdateHitPalette_RestoreStageColors
    move.w  #0x2, timeronHitPaletteCooldown(a5)
    move.w  #0xeee, d0
Timeron_UpdateHitPalette_WriteFlashRamp:
    move.w  d0, (a1)+
    move.w  d0, (a2)+
    subi.w  #0x111, d0
    dbra  d7, Timeron_UpdateHitPalette_WriteFlashRamp
    move.w  d0, TimeronHitPaletteBufferBTrailingSlot.w
    move.w  d0, TimeronHitPaletteBufferATrailingSlot.w
    rts
Timeron_UpdateHitPalette_RestoreStageColors:
    movea.l  #DicePalacePaletteFixup07_Colors, a0
Timeron_UpdateHitPalette_RestoreColorPairLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, Timeron_UpdateHitPalette_RestoreColorPairLoop
    move.w  #0x40, TimeronHitPaletteBufferBTrailingSlot.w
    move.w  #0x40, TimeronHitPaletteBufferATrailingSlot.w
    rts
/*
 * @input A5.l flying core; frame cadence and allocator state
 * @trash A0 A1 D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A2 A3 A4 A5 A6
 * @effect sound CA every eighth frame independent of allocation; even frames
 * attempt appearance at integer Y+30, full Y motion +4 and signed low-magnitude
 * X motion $1000/$3000/-$1000/-$3000. Read RNG without advancing it.
 * @note the script begins at owning data step 0563AC, not the radius script;
 * phase/render/position fractions are retained. CCR is not a result
 * @evidence Confirmed
 */
Timeron_SpawnDefeatDebris:
    jsr  RequestSoundCAEveryEighthFrame.l
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  Timeron_SpawnDefeatDebris_FrameDone
    jsr  FindFreeRecord_D400.l
    bne.opt  Timeron_SpawnDefeatDebris_FrameDone
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScriptStep_BurstPal0LargeTail, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x30, recScreenY(a0)
    move.l  #0x40000, recMotionY(a0)
    movea.l  #TimeronDefeatDebrisHorizontalVelocities, a1
    move.w  RandomState.w, d0
    andi.w  #0x6, d0
    move.w  (a1, d0.w), d0
    ext.l  d0
    move.l  d0, recMotionX(a0)
Timeron_SpawnDefeatDebris_FrameDone:
    rts

/*
 * Indexed by two bits of the random word at RandomState.
 */
TimeronDefeatDebrisHorizontalVelocities:
    .2byte  0x1000,0x3000,0xF000,0xD000

/*
 * @input A5.l hazard; valid phase, motion and link-domain storage
 * @trash A0 A1 A2 A3 A4 D0 D4 D5 D6 D7
 * @preserve D1 D2 D3 A5 A6
 * @effect follows DE80 counter phases through bounce/orbit/reverse/apex;
 * only exact full motionY zero retires itself and nonzero body links.
 * @note no root-completion signal, damage gate, link-type or capacity checks
 * @evidence Confirmed
 */
TimeronHazard_Update:
    movea.w  timeronHazardLifecyclePhase(a5), a0
    movea.l  TimeronHazard_LifecyclePhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

TimeronHazard_LifecyclePhaseDispatchTable:
    .4byte  TimeronHazard_Initialize /* initialize phase $00 */
    .4byte  TimeronHazard_BouncePhase /* bounce phase $04 */
    .4byte  TimeronHazard_OrbitEntry /* orbit-entry phase $08 */
    .4byte  TimeronHazard_Orbit /* orbit phase $0C */
    .4byte  TimeronHazard_CollapseOrbit /* collapse phase $10 */
    .4byte  TimeronHazard_ApexApproach /* apex-approach phase $14 */
    .4byte  TimeronHazard_ApexRetire /* apex-retire phase $18 */

/*
 * Initialization is partial: motion, radius, angles and unfilled links survive.
 * Bounce falls through on this update; the counter hold gates Y motion. Linked
 * body appearance is installed later by OrbitBodies, not by allocation.
 */
TimeronHazard_Initialize:
    addq.w  #DicePalace_PhaseStep, timeronHazardLifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x306|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-2, 2, -2, 2), recPrimaryBoundsLocalTop(a5)
    bsr.w  TimeronHazard_BuildFourBodies
TimeronHazard_BouncePhase:
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  TimeronPhaseCounterRecord+timeronPhaseCounterDisplayPhase, d0
    cmpi.w  #TimeronPhaseCounterDisplayPhase_Hold, d0
    beq.w  TimeronHazard_FrameDone
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    cmpi.w  #TimeronPhaseCounterDisplayPhase_CountDown, d0
    beq.opt  TimeronHazard_BouncePhase_EnterApexRetirement
    addi.l  #TimeronHazard_Gravity, recMotionY(a5)
    cmpi.w  #TimeronHazard_FloorY, recScreenY(a5)
    bmi.w  TimeronHazard_FrameDone
    addq.w  #DicePalace_PhaseStep, timeronHazardLifecyclePhase(a5)
    move.l  recMotionY(a5), d0
    asr.l  #0x1, d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionY(a5)
    rts
TimeronHazard_BouncePhase_EnterApexRetirement:
    move.w  #TimeronHazardLifecyclePhase_ApexRetire, timeronHazardLifecyclePhase(a5)
    move.l  recMotionY(a5), d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionY(a5)
/* Fall through: reverse and add gravity on this same transition update. */
TimeronHazard_ApexRetire:
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    addi.l  #TimeronHazard_Gravity, recMotionY(a5)
    bne.w  TimeronHazard_FrameDone
    move.w  #RecControl_Retire, recRenderState(a5)
    bra.w  TimeronHazard_RetireLinkedBodies
TimeronHazard_OrbitEntry:
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  TimeronPhaseCounterRecord+timeronPhaseCounterDisplayPhase, d0
    cmpi.w  #TimeronPhaseCounterDisplayPhase_Hold, d0
    beq.w  TimeronHazard_FrameDone
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    cmpi.w  #TimeronPhaseCounterDisplayPhase_CountDown, d0
    beq.opt  TimeronHazard_OrbitEntry_EnterApexApproach
    addi.l  #TimeronHazard_Gravity, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.w  TimeronHazard_FrameDone
    cmpi.w  #TimeronHazard_FloorY, recScreenY(a5)
    bmi.w  TimeronHazard_FrameDone
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #DicePalace_PhaseStep, timeronHazardLifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #0x300|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #SingleSprite_Size24x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x16, recSingleSpriteOffsets(a5)
    move.l  recMotionY(a5), d0
    subi.l  #TimeronHazard_Gravity, d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, timeronHazardStoredMotionY(a5)
    move.w  #0x0, timeronHazardOrbitRadius(a5)
    rts
TimeronHazard_OrbitEntry_EnterApexApproach:
    move.w  #TimeronHazardLifecyclePhase_ApexApproach, timeronHazardLifecyclePhase(a5)
    move.l  recMotionY(a5), d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionY(a5)
/* Fall through; floor/velocity decisions use the pre-motion screen Y. */
TimeronHazard_ApexApproach:
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    addi.l  #TimeronHazard_Gravity, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  TimeronHazard_FrameDone
    cmpi.w  #TimeronHazard_FloorY, recScreenY(a5)
    bmi.opt  TimeronHazard_FrameDone
    addq.w  #DicePalace_PhaseStep, timeronHazardLifecyclePhase(a5)
    move.l  recMotionY(a5), d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    asl.l  #0x1, d0
    move.l  d0, recMotionY(a5)
    rts
TimeronHazard_Orbit:
    move.w  TimeronPhaseCounterRecord+timeronPhaseCounterDisplayPhase, d0
    cmpi.w  #TimeronPhaseCounterDisplayPhase_Hold, d0
    beq.opt  TimeronHazard_FrameDone
    cmpi.w  #TimeronPhaseCounterDisplayPhase_CountDown, d0
    beq.opt  TimeronHazard_Orbit_EnterCollapsePhase
    addq.w  #0x2, timeronHazardOrbitRadius(a5)
    addq.w  #0x2, timeronHazardOrbitPhase(a5)
    bra.opt  TimeronHazard_OrbitBodies
TimeronHazard_Orbit_EnterCollapsePhase:
    addq.w  #DicePalace_PhaseStep, timeronHazardLifecyclePhase(a5)
TimeronHazard_CollapseOrbit:
    /* No counter hold here. Radius 0 -> -2 resumes stored motion and hides bodies. */
    subq.w  #0x2, timeronHazardOrbitRadius(a5)
    bpl.opt  TimeronHazard_CollapseOrbit_UpdateBodyOrbit
    addq.w  #DicePalace_PhaseStep, timeronHazardLifecyclePhase(a5)
    move.l  timeronHazardStoredMotionY(a5), recMotionY(a5)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x306|VDP_TilePalette1, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
TimeronHazard_CollapseOrbit_UpdateBodyOrbit:
    subq.w  #0x2, timeronHazardOrbitPhase(a5)
    bra.opt  TimeronHazard_OrbitBodies
TimeronHazard_FrameDone:
    rts
/*
 * @input A5.l hazard; four zero link words before first install
 * @trash A0 A1 D0 D7
 * @preserve D1 D2 D3 D4 D5 D6 A2 A3 A4 A5 A6
 * @effect successful prefix installs passive selectors, secondary bounds and
 * damage 8; unfilled links and other child fields remain unchanged
 * @note allocation does not clear storage; CCR is not a success result
 * @evidence Confirmed
 */
TimeronHazard_BuildFourBodies:
    movea.w  a5, a1
    adda.w  #timeronHazardBodyRecordLinks, a1
    move.w  #TimeronHazard_BodyCount-1, d7
TimeronHazard_BuildFourBodies_AllocateNext:
    jsr  FindFreeRecord_D400.l
    bne.opt  TimeronHazard_BuildFourBodies_Done
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a0)
    move.w  #0x8, recDamage(a0)
    move.w  a0, (a1)+
    dbra  d7, TimeronHazard_BuildFourBodies_AllocateNext
TimeronHazard_BuildFourBodies_Done:
    rts
/*
 * @input A5.l hazard; nonzero links identify owned bodies
 * @trash A0 A1 A2 A3 A4 D0 D4 D5 D6 D7
 * @preserve D1 D2 D3 A5 A6
 * @effect radius [0,50) selects one of ten eight-byte appearance rows; durations
 * are skipped. Q14 offsets use half-radius and quarter-turn-separated WORD angles.
 * Negative/large radius clears render/membership but preserves links/positions.
 * @note integer coordinate writes retain fractions; CCR is not a result
 * @evidence Confirmed
 */
TimeronHazard_OrbitBodies:
    movea.l  #AppearanceScript_BurstPal3, a2
    movea.l  #SineTable, a3
    movea.l  #CosineTable, a4
    movea.w  a5, a1
    adda.w  #timeronHazardBodyRecordLinks, a1
    move.w  timeronHazardOrbitPhase(a5), d6
    asl.w  #0x4, d6
    andi.w  #TimeronHazard_AngleMask, d6
    move.w  #TimeronHazard_BodyCount-1, d7
TimeronHazard_OrbitBodies_NextBody:
    move.w  (a1)+, d0
    beq.opt  TimeronHazard_OrbitBodies_Advance
    movea.w  d0, a0
    move.w  timeronHazardOrbitRadius(a5), d0
    bmi.opt  TimeronHazard_OrbitBodies_HideBody
    cmpi.w  #TimeronHazard_VisibleRadiusLimit, d0
    bpl.opt  TimeronHazard_OrbitBodies_HideBody
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    andi.w  #0xfff8, d0
    addq.w  #0x2, d0
    move.w  (a2, d0.w), recTileAttributes(a0)
    addq.w  #0x2, d0
    move.w  (a2, d0.w), recSingleSpriteSizeAndLink(a0)
    addq.w  #0x2, d0
    move.w  (a2, d0.w), recSingleSpriteOffsets(a0)
    move.w  (a3, d6.w), d4
    move.w  (a4, d6.w), d5
    move.w  timeronHazardOrbitRadius(a5), d0
    asr.w  #0x1, d0
    muls.w  d0, d4
    muls.w  d0, d5
    asl.l  #0x2, d4
    asl.l  #0x2, d5
    swap  d4
    swap  d5
    add.w  recScreenX(a5), d5
    move.w  d5, recScreenX(a0)
    add.w  recScreenY(a5), d4
    move.w  timeronHazardOrbitRadius(a5), d0
    asr.w  #0x1, d0
    sub.w  d0, d4
    move.w  d4, recScreenY(a0)
TimeronHazard_OrbitBodies_Advance:
    addi.w  #TimeronHazard_BodyQuarterTurn, d6
    andi.w  #TimeronHazard_AngleMask, d6
    dbra  d7, TimeronHazard_OrbitBodies_NextBody
    rts
TimeronHazard_OrbitBodies_HideBody:
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    bra.opt  TimeronHazard_OrbitBodies_Advance
/*
 * @input A5.l hazard with valid zero-or-owned body links
 * @trash A0 A1 D0 D7
 * @preserve D1 D2 D3 D4 D5 D6 A2 A3 A4 A5 A6
 * @effect writes retirement only to nonzero links; no selector or range validation
 * @note shared scheduler clears them; CCR is not a result
 * @evidence Confirmed
 */
TimeronHazard_RetireLinkedBodies:
    movea.w  a5, a1
    adda.w  #timeronHazardBodyRecordLinks, a1
    move.w  #TimeronHazard_BodyCount-1, d7
TimeronHazard_RetireLinkedBodies_NextBody:
    move.w  (a1)+, d0
    beq.opt  TimeronHazard_RetireLinkedBodies_Advance
    movea.w  d0, a0
    move.w  #RecControl_Retire, recRenderState(a0)
TimeronHazard_RetireLinkedBodies_Advance:
    dbra  d7, TimeronHazard_RetireLinkedBodies_NextBody
    rts
