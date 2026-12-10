/* MODULE OWNERSHIP */
/* @module dice_palace_black_beat_stepper $03AC62 $03D4B2 */
/* @region m68k_code bbs_update_entry $03AC62 $03AD0E */
/* @region pointer_table bbs_formation_phase_table $03AD0E $03AE9A */
/* @region m68k_code bbs_entry_and_attack_phases $03AE9A $03B54C */
/* @region structured_data black_beat_stepper_palettecommandlist $03B54C $03B556 */
/* @region m68k_code bbs_defeat_breakup_trail_setup $03B556 $03B6A0 */
/* @region structured_data black_beat_stepper_trailoffsetsx $03B6A0 $03B6BE */
/* @region m68k_code bbs_defeat_body_bounce_seq $03B6BE $03C694 */
/* @region structured_data black_beat_stepper_attack_phase_by_pattern $03C694 $03C69C */
/* @region m68k_code black_beat_stepper_pose_convergence $03C69C $03C88A */
/* @region structured_data black_beat_stepper_flashpalettepointers $03C88A $03C8D0 */
/* @region m68k_code black_beat_stepper_animated_quadrant_tiles $03C8D0 $03C9B0 */
/* @region structured_data black_beat_stepper_spritebaseattributes $03C9B0 $03C9C0 */
/* @region m68k_code black_beat_stepper_update_companion_animation $03C9C0 $03C9DA */
/* @region pointer_table bbs_companion_anim_phase_table $03C9DA $03C9F6 */
/* @region m68k_code bbs_companion_select_frame $03C9F6 $03CA0A */
/* @region structured_data black_beat_stepper_companion_animation_frame_mappings $03CA0A $03CA12 */
/* @region m68k_code bbs_companion_anim_selectors $03CA12 $03CADE */
/* @region structured_data black_beat_stepper_attackscript $03CADE $03CB36 */
/* @region m68k_code red_fireball_update $03CB36 $03CB82 */
/* @region pointer_table red_fireball_phase_table $03CB82 $03CBA6 */
/* @region m68k_code red_fireball_initialize $03CBA6 $03CBFE */
/* @region structured_data red_fireball_lane_tables $03CBFE $03CC16 */
/* @region m68k_code red_fireball_movement_phases $03CC16 $03CDAE */
/* @region structured_data red_fireball_animation $03CDAE $03CDB6 */
/* @region m68k_code green_cutter_update $03CDB6 $03CDD6 */
/* @region pointer_table green_cutter_phase_table $03CDD6 $03CDE2 */
/* @region m68k_code green_cutter_initialize $03CDE2 $03CE36 */
/* @region structured_data green_cutter_corner_tables $03CE36 $03CE46 */
/* @region m68k_code green_cutter_movement_phases $03CE46 $03CF3A */
/* @region pointer_table yellow_laser_emitter_phase_table $03CF3A $03CF46 */
/* @region m68k_code yellow_laser_emitter_initialize $03CF46 $03CF74 */
/* @region structured_data yellow_laser_emitter_lane_tables $03CF74 $03CF84 */
/* @region m68k_code yellow_laser_emitter_fire $03CF84 $03D054 */
/* @region structured_data yellow_laser_bolt_offsets $03D054 $03D064 */
/* @region m68k_code yellow_laser_bolt_update $03D064 $03D0BA */
/* @region pointer_table blue_cracker_phase_table $03D0BA $03D0C2 */
/* @region m68k_code blue_cracker_initialize $03D0C2 $03D16A */
/* @region structured_data blue_cracker_lane_tables $03D16A $03D17A */
/* @region m68k_code blue_cracker_countdown_and_explosion $03D17A $03D3EA */
/* @region structured_data black_beat_stepper_rank_attack_timer_bias $03D3EA $03D3FA */
/* @region m68k_code black_beat_stepper_copy_fade_palette $03D3FA $03D428 */
/* @region structured_data black_beat_stepper_fade_palette_in $03D428 $03D448 */
/* @region m68k_code black_beat_stepper_apply_formation_offsets $03D448 $03D4B2 */
/* @external Angle_FromDeltaXY $003202 */
/* @external AwardScore $0035D6 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_ImpactFlashPal0Fast $0565F6 */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external AppearanceScript_FontSparkleOnce $0566BC */
/* @external BannerMessageList_BlackBeatStepper $039A54 */
/* @external CommandStream_Setup $002478 */
/* @external CommandStream_LateEncounterTiles_VRAM8000 $0F6B0C */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MoveRecordsWithLeader $043906 */
/* @external PlayerSelect_PlacePlayer0Record $00F074 */
/* @external PlayerSelect_PlacePlayer1Record $00F098 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external BlackBeatStepper_DefeatedBodyFinalBounceAnimation $0E22C0 */
/* @external BlackBeatStepper_DefeatedBodyIntermediateBounceAnimation $0E22F0 */
/* @external SharedBlackBeatCommandLanding_LaunchAnimation $0E23B0 */
/* @external BlackBeatStepper_DetachedPartLaunchAnimation $0E2320 */
/* @external BlackBeatStepper_DetachedPartPreparationAnimation $0E233A */
/* @external BlackBeatStepper_DetachedPartLandingAnimation $0E236A */
/* @external BlackBeatStepper_DetachedPartImpactAnimation $0E23C4 */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace's final Black Beat Stepper encounter, four authored weapons,
 * formation/presentation helpers and the detached stage-clear record.
 * Weapon identities follow the boss announcement and script selector chain.
 * Root formation and weapon records reuse tail fields by phase; constructors
 * retain every unassigned field. Shared effect/appearance tails have callers
 * outside this encounter. The detached visible part remains structural.
 */

    .section .rom.dice_palace_black_beat_stepper,"ax",@progbits

    .global RandomOffsetEffectRecord_SpawnNearCurrentRecord
    .global ImpactTrailRecord_SpawnEveryEightFramesNearPosition
    .global SharedAlternatingWeaponAppearance_Update
    .global BlackBeatStepper_Update
    .global BlackBeatStepperRedFireball_Update
    .global BlackBeatStepperGreenCutter_Update
    .global BlackBeatStepperYellowLaserEmitter_Update
    .global BlackBeatStepperYellowLaserBolt_Update
    .global BlackBeatStepperBlueCracker_Update
    .global BlackBeatStepperStageClearDebris_Update

    .extern Angle_FromDeltaXY
    .extern AwardScore
    .extern CommandStream_Setup
    .extern CommandStream_LateEncounterTiles_VRAM8000
    .extern FindFreeRecord_D400
    .extern MoveRecordsWithLeader
    .extern PlayerSelect_PlacePlayer0Record
    .extern PlayerSelect_PlacePlayer1Record
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .extern VdpDmaQueue_Append4x4Block
    .extern BannerMessageList_BlackBeatStepper
    .extern AppearanceScript_BurstPal0
    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_ImpactFlashPal0Fast
    .extern AppearanceScript_BurstPal3
    .extern AppearanceScript_FontSparkleOnce
    .extern BlackBeatStepper_DefeatedBodyFinalBounceAnimation
    .extern BlackBeatStepper_DefeatedBodyIntermediateBounceAnimation
    .extern SharedBlackBeatCommandLanding_LaunchAnimation
    .extern BlackBeatStepper_DetachedPartLaunchAnimation
    .extern BlackBeatStepper_DetachedPartPreparationAnimation
    .extern BlackBeatStepper_DetachedPartLandingAnimation
    .extern BlackBeatStepper_DetachedPartImpactAnimation

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/record_fields.inc"
#include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"

    /* Black Beat Stepper's fixed arena scratch and child-record views. */
    .equ BlackBeatStepperTransitionCompleteFlags, SceneWorkspace8000+0x44
    .equ BlackBeatStepperTransition_CompleteBit, 7    /* set by the transition marker when it finishes */
    .equ BlackBeatStepperTransitionResult, SceneWorkspace8000+0x48
    .equ BlackBeatStepperTransitionRecordPhase, SceneWorkspace8000+0x4E
    .equ BlackBeatStepperSceneTileAttributeMask, SceneWorkspace8000+0x8A
    /* Phase union: pose radius/angle targets or paired palette colors. */
    .equ BlackBeatStepperPhaseScratch0, SceneWorkspace8000+0x1210
    .equ BlackBeatStepperPhaseScratch1, SceneWorkspace8000+0x1212
    .equ BlackBeatStepperPhaseScratch2, SceneWorkspace8000+0x1214
    .equ BlackBeatStepperPhaseScratch3, SceneWorkspace8000+0x1216
    .equ BlackBeatStepperPoseCompletionAngle, SceneWorkspace8000+0x1218
    .equ BlackBeatStepperQuadrant0Direction, SceneWorkspace8000+0x121C
    .equ BlackBeatStepperQuadrant1Direction, SceneWorkspace8000+0x121E
    .equ BlackBeatStepperQuadrant2Direction, SceneWorkspace8000+0x1220
    .equ BlackBeatStepperQuadrant3Direction, SceneWorkspace8000+0x1222
    .equ BlackBeatStepperQuadrant0TilePhase, SceneWorkspace8000+0x1224
    .equ BlackBeatStepperQuadrant1TilePhase, SceneWorkspace8000+0x1226
    .equ BlackBeatStepperQuadrant2TilePhase, SceneWorkspace8000+0x1228
    .equ BlackBeatStepperQuadrant3TilePhase, SceneWorkspace8000+0x122A
    .equ BlackBeatStepperFormationOriginX, ObjectPoolDE80Start+0x130
    .equ BlackBeatStepperFormationOriginY, ObjectPoolDE80Start+0x134

    .equ BlackBeatStepperFormationARecordBase, 0xC9E0
    .equ BlackBeatStepperFormationBRecordBase, 0xCCE0
    .equ BlackBeatStepperFormationACenterRecord, 0xDFA0
    .equ BlackBeatStepperFormationAAnchorRecord, 0xCC80
    .equ BlackBeatStepperFormationBAnchorRecord, 0xCF80
    .equ BlackBeatStepperFormationAOffsetX, FixedRecordC9E0+0x48
    .equ BlackBeatStepperFormationAOffsetY, FixedRecordC9E0+0x4C
    .equ BlackBeatStepperFormationBOffsetX, FixedRecordC9E0+0x348
    .equ BlackBeatStepperFormationBOffsetY, FixedRecordC9E0+0x34C
    .equ BbsFormA_AnchorTileAttr, FixedRecordC9E0+0x2AE
    .equ BlackBeatStepperFormationAAnchorSizeAndLink, FixedRecordC9E0+0x2A8
    .equ BlackBeatStepperFormationAAnchorOffsets, FixedRecordC9E0+0x2AA
    .equ BlackBeatStepperFormationAAnchorX, FixedRecordC9E0+0x2B0
    .equ BlackBeatStepperFormationAAnchorY, FixedRecordC9E0+0x2B4
    .equ BbsFormB_AnchorTileAttr, ObjectPoolCE00Start+0x18E
    .equ BlackBeatStepperFormationBAnchorSizeAndLink, ObjectPoolCE00Start+0x188
    .equ BlackBeatStepperFormationBAnchorOffsets, ObjectPoolCE00Start+0x18A

    /* Formation offsets are full 16.16 accumulators. The anchor writer reads
     * their INTEGER words; this is not the appearance-cursor view of +$48. */
    .equ BlackBeatStepperFormationOffsetX, 0x48
    .equ BlackBeatStepperFormationOffsetY, 0x4C
    /* AttackSweepPhase 32-step cycle: bit 4 selects decreasing angle step, low 4 bits index half-cycle. */
    .equ BbsSweep_Reset, 0x00
    .equ BbsSweep_HalfMask, 0x0F
    .equ BbsSweep_CycleMask, 0x1F
    .equ BbsSweep_DecreaseBit, 4
    /* FlashPalettePhase: steps every 4 frames, wraps at 5 longword entries ($14) or sign bit 7. */
    .equ BbsPal_Reset, 0x00
    .equ BbsPal_StepMask, 0x03
    .equ BbsPal_TableEnd, 0x14
    .equ BbsPal_TableIdxMask, 0x1C
    .equ BbsPal_SignByteBit, 7
    /* ControlFlags, Quadrant tile bank phases, transition/debris/completion constants. */
    .equ BbsCtrl_Idle, 0x00
    .equ BbsQuad_Phase_Bank0, 0x00
    .equ BbsQuad_Phase_Bank2, 0x04
    .equ BbsTrans_Phase_Init, 0x00
    .equ BbsDebris_Phase_Bounce, 0x00
    .equ BbsComplete_DoneBit, 0

/*
 * @input A5.l Black Beat Stepper root record
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D4 D5 D6 D7
 * @preserve A4 A5 A6
 * @effect advances entry, scripted attacks, defeat, or Dice Palace stage-clear state
 * Fixed C980 root; aligned phase offset $00..$188, valid script and anchor.
 * Partial fixed-record births retain unassigned fields. No ordinary board
 * return: detached DE80 publishes completion then requests global clear.
 * Writes formation/transition scratch, mirrored palettes, H-int scroll table,
 * camera and DMA/sound queues. Pool/sound failure retains earlier effects;
 * DMA append is unchecked and requires 256 free queue bytes per map update.
 * Vitality <0 enters breakup only while render WORD bit15 is clear; collision
 * status bit5 may flash the palette. Native WORD N/wrap gates stay unchanged.
 * Other GP preserved, SP balanced; CCR internal. Engine integrates positions
 * and renders single/packed mappings; no direct VDP port writes here.
 * @evidence Confirmed
 */
BlackBeatStepper_Update:
    tst.w  blackBeatStepperState(a5)
    beq.w  BlackBeatStepper_DispatchLifecycleState
    tst.w  BlackBeatStepperHitFlashTimer.w
    bpl.opt  BlackBeatStepper_Update_RestoreNormalColors
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  BlackBeatStepper_Update_AfterHitFlash
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    bne.opt  BlackBeatStepper_Update_AfterHitFlash
    move.w  #0x2, BlackBeatStepperHitFlashTimer.w
    movea.l  #BlackBeatStepper_HitFlashPaletteColors, a0
    bsr.w  BlackBeatStepper_CopyHitPaletteToMirroredBuffers
    bra.opt  BlackBeatStepper_Update_AfterHitFlash
BlackBeatStepper_Update_RestoreNormalColors:
    subq.w  #0x1, BlackBeatStepperHitFlashTimer.w
    movea.l  #BlackBeatStepper_NormalPaletteColors, a0
    bsr.w  BlackBeatStepper_CopyHitPaletteToMirroredBuffers
BlackBeatStepper_Update_AfterHitFlash:
    move.w  recVitality(a5), d0
    bpl.opt  BlackBeatStepper_DispatchLifecycleState
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    bne.opt  BlackBeatStepper_DispatchLifecycleState
    move.l  #0x65816, d0 /* 65,816 pts (BCD) */
    jsr  AwardScore.l
    move.w  #BlackBeatStepperPhase_BreakApartAfterDefeat, blackBeatStepperState(a5)
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperBreakupRecordCursor(a5)
    move.w  #BlackBeatStepperCompanionPhase_DefeatFlicker, blackBeatStepperCompanionAnimation(a5)
    move.w  #0x0, recVitality(a5)
    movea.w  #FixedRecordC980, a0
    move.w  #0x10, d7
BlackBeatStepper_ClearBreakupRecords_CollisionMembershipLoop:
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, BlackBeatStepper_ClearBreakupRecords_CollisionMembershipLoop
    cmpi.w  #ObjectSelector_DicePalaceTurnController, BlackBeatStepperTransitionRecord.w
    bne.opt  BlackBeatStepper_DispatchLifecycleState
    move.w  #RecControl_Retire, (BlackBeatStepperTransitionRecord+recRenderState).w
BlackBeatStepper_DispatchLifecycleState:
    movea.w  blackBeatStepperState(a5), a0
    movea.l  BlackBeatStepper_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

BlackBeatStepper_LifecyclePhaseTable:
    .4byte  BlackBeatStepper_WaitForPalaceCompletionBanner /* state $00 */
    .4byte  BlackBeatStepper_PrepareTwoPlayerEntry /* state $04 */
    /*
     * States $08-$E4 are the formation-movement graph named by the low byte of
     * each AttackScript control word. Their numeric identity is useful data:
     * the script selects these values directly before the named weapon phase.
     */
    .4byte  BlackBeatStepper_FormationPhaseA_PrepareAnchorAAngleSweep /* state $08 */
    .4byte  BlackBeatStepper_FormationPhaseA_WaitForScriptAdvance /* state $0C */
    .4byte  BlackBeatStepper_FormationPhaseA_PrepareAnchorBAngleSweep /* state $10 */
    .4byte  BlackBeatStepper_FormationPhaseA_SelectDirectScriptMovement /* state $14 */
    .4byte  BlackBeatStepper_FormationPhaseA_CollapseFormationARadius /* state $18 */
    .4byte  BlackBeatStepper_FormationPhaseA_ConvergeFormationAAngularStep /* state $1C */
    .4byte  BlackBeatStepper_FormationPhaseA_WaitForFormationPhaseAdvance /* state $20 */
    .4byte  BlackBeatStepper_FormationPhaseA_InterpolateFormationBAnchorAndAngles /* state $24 */
    .4byte  BlackBeatStepper_FormationPhaseA_SelectDirectScriptAfterAnchorInterpolation /* state $28 */
    .4byte  BlackBeatStepper_FormationPhaseA_InterpolateFormationAAnchorAndAngles /* state $2C */
    .4byte  BlackBeatStepper_FormationPhaseA_AdvanceAfterCountdownAndUpdateQuadrants /* state $30 */
    .4byte  BlackBeatStepper_FormationPhaseA_CollapseFormationBRadius /* state $34 */
    .4byte  BlackBeatStepper_FormationPhaseA_RebuildFormationBRadiusAndSweep /* state $38 */
    .4byte  BlackBeatStepper_FormationPhaseA_SelectDirectScriptAfterRetraction /* state $3C */
    .4byte  BlackBeatStepper_FormationPhaseB_PrepareAnchorAAngleSweep /* state $40 */
    .4byte  BlackBeatStepper_FormationPhaseB_WaitForScriptAdvance /* state $44 */
    .4byte  BlackBeatStepper_FormationPhaseB_PrepareAnchorBAngleSweep /* state $48 */
    .4byte  BlackBeatStepper_FormationPhaseB_SelectDirectScriptMovement /* state $4C */
    .4byte  BlackBeatStepper_FormationPhaseB_CollapseFormationARadius /* state $50 */
    .4byte  BlackBeatStepper_FormationPhaseB_RebuildFormationARadiusAndSweep /* state $54 */
    .4byte  BlackBeatStepper_FormationPhaseB_WaitForFormationPhaseAdvance /* state $58 */
    .4byte  BlackBeatStepper_FormationPhaseB_InterpolateFormationBAnchorAndAngles /* state $5C */
    .4byte  BlackBeatStepper_FormationPhaseB_SelectDirectScriptAfterAnchorInterpolation /* state $60 */
    .4byte  BlackBeatStepper_FormationPhaseB_InterpolateFormationAAnchorAndAngles /* state $64 */
    .4byte  BlackBeatStepper_FormationPhaseB_AdvanceAfterCountdownAndUpdateQuadrants /* state $68 */
    .4byte  BlackBeatStepper_FormationPhaseB_CollapseFormationBRadius /* state $6C */
    .4byte  BlackBeatStepper_FormationPhaseB_RebuildFormationBRadiusAndSweep /* state $70 */
    .4byte  BlackBeatStepper_FormationPhaseB_SelectDirectScriptAfterRetraction /* state $74 */
    .4byte  BlackBeatStepper_FormationPhaseC_PrepareAnchorAAngleSweep /* state $78 */
    .4byte  BlackBeatStepper_FormationPhaseC_WaitForScriptAdvance /* state $7C */
    .4byte  BlackBeatStepper_FormationPhaseC_PrepareAnchorBAngleSweep /* state $80 */
    .4byte  BlackBeatStepper_FormationPhaseC_SelectDirectScriptMovement /* state $84 */
    .4byte  BlackBeatStepper_FormationPhaseC_CollapseFormationARadius /* state $88 */
    .4byte  BlackBeatStepper_FormationPhaseC_ConvergeFormationAAngularStep /* state $8C */
    .4byte  BlackBeatStepper_FormationPhaseC_WaitForFormationPhaseAdvance /* state $90 */
    .4byte  BlackBeatStepper_FormationPhaseC_InterpolateFormationBAnchorAndAngles /* state $94 */
    .4byte  BlackBeatStepper_FormationPhaseC_SelectDirectScriptAfterAnchorInterpolation /* state $98 */
    .4byte  BlackBeatStepper_FormationPhaseC_InterpolateFormationAAnchorAndAngles /* state $9C */
    .4byte  BlackBeatStepper_FormationPhaseC_AdvanceAfterCountdownAndUpdateQuadrants /* state $A0 */
    .4byte  BlackBeatStepper_FormationPhaseC_CollapseFormationBRadius /* state $A4 */
    .4byte  BlackBeatStepper_FormationPhaseC_RebuildFormationBRadiusAndSweep /* state $A8 */
    .4byte  BlackBeatStepper_FormationPhaseC_SelectDirectScriptAfterRetraction /* state $AC */
    .4byte  BlackBeatStepper_FormationPhaseD_PrepareAnchorAAngleSweep /* state $B0 */
    .4byte  BlackBeatStepper_FormationPhaseD_WaitForScriptAdvance /* state $B4 */
    .4byte  BlackBeatStepper_FormationPhaseD_PrepareAnchorBAngleSweep /* state $B8 */
    .4byte  BlackBeatStepper_FormationPhaseD_SelectDirectScriptMovement /* state $BC */
    .4byte  BlackBeatStepper_FormationPhaseD_CollapseFormationARadius /* state $C0 */
    .4byte  BlackBeatStepper_FormationPhaseD_RebuildFormationARadiusAndSweep /* state $C4 */
    .4byte  BlackBeatStepper_FormationPhaseD_WaitForFormationPhaseAdvance /* state $C8 */
    .4byte  BlackBeatStepper_FormationPhaseD_InterpolateFormationBAnchorAndAngles /* state $CC */
    .4byte  BlackBeatStepper_FormationPhaseD_SelectDirectScriptAfterAnchorInterpolation /* state $D0 */
    .4byte  BlackBeatStepper_FormationPhaseD_InterpolateFormationAAnchorAndAngles /* state $D4 */
    .4byte  BlackBeatStepper_FormationPhaseD_AdvanceAfterCountdownAndUpdateQuadrants /* state $D8 */
    .4byte  BlackBeatStepper_FormationPhaseD_CollapseFormationBRadius /* state $DC */
    .4byte  BlackBeatStepper_FormationPhaseD_RebuildFormationBRadiusAndSweep /* state $E0 */
    .4byte  BlackBeatStepper_FormationPhaseD_SelectDirectScriptAfterRetraction /* state $E4 */
    /* Transition marker, scripted movement, then four named weapon phases. */
    .4byte  BlackBeatStepper_LaunchTransitionMarker /* state $E8 */
    .4byte  BlackBeatStepper_WaitForTransitionMarker /* state $EC */
    .4byte  BlackBeatStepper_RunScriptedMovement /* state $F0 */
    .4byte  BlackBeatStepper_RunScriptedMovement /* state $F4 */
    .4byte  BlackBeatStepper_BeginRedFireballAttack /* state $F8 */
    .4byte  BlackBeatStepper_SpawnRedFireballs /* state $FC */
    .4byte  BlackBeatStepper_EndRedFireballAttack /* state $100 */
    .4byte  BlackBeatStepper_BeginGreenCutterAttack /* state $104 */
    .4byte  BlackBeatStepper_SpawnGreenCutters /* state $108 */
    .4byte  BlackBeatStepper_EndGreenCutterAttack /* state $10C */
    .4byte  BlackBeatStepper_BeginYellowLaserAttack /* state $110 */
    .4byte  BlackBeatStepper_EndYellowLaserAttack /* state $114 */
    .4byte  BlackBeatStepper_BeginBlueCrackerAttack /* state $118 */
    .4byte  BlackBeatStepper_EndBlueCrackerAttack /* state $11C */
    .4byte  BlackBeatStepper_BeginBossAnnouncementAfterDelay /* state $120 */
    .4byte  BlackBeatStepper_WaitForBossAnnouncement /* state $124 */
    .4byte  BlackBeatStepper_BeginArenaReveal /* state $128 */
    .4byte  BlackBeatStepper_ContinueArenaReveal /* state $12C */
    .4byte  BlackBeatStepper_InitializeBattle /* state $130 */
    .4byte  BlackBeatStepper_FinishBattleEntryPose /* state $134 */
    .4byte  BlackBeatStepper_BeginAttackCycleAfterEntryDelay /* state $138 */
    .4byte  BlackBeatStepper_BreakApartAfterDefeat /* state $13C */
    .4byte  BlackBeatStepper_WaitAfterDefeatBreakup /* state $140 */
    .4byte  BlackBeatStepper_LaunchDefeatedBodyWithTrail /* state $144 */
    .4byte  BlackBeatStepper_ReenterDefeatedBodyFromAbove /* state $148 */
    .4byte  BlackBeatStepper_BounceAndAdvanceDefeatSequence /* state $14C: landing starts closing banner on entry to $150 */
    .4byte  BlackBeatStepper_BounceAndAdvanceDefeatSequence /* state $150 */
    .4byte  BlackBeatStepper_LandAndAdvanceDefeatSequence /* state $154 */
    .4byte  BlackBeatStepper_WaitBeforeDetachedPartSequence /* state $158 */
    .4byte  BlackBeatStepper_EmitSmokeBeforeDetachedPartLaunch /* state $15C */
    .4byte  BlackBeatStepper_EmitSmokeUntilDetachedPartLaunch /* state $160 */
    .4byte  BlackBeatStepper_LaunchDetachedPart /* state $164 */
    .4byte  BlackBeatStepper_WaitForDetachedPartLanding /* state $168 */
    .4byte  BlackBeatStepper_WaitForContactThenRelaunch /* state $16C */
    .4byte  BlackBeatStepper_BounceAndAdvanceDefeatSequence /* state $170 */
    .4byte  BlackBeatStepper_LandAndAdvanceDefeatSequence /* state $174 */
    .4byte  BlackBeatStepper_WaitForContactOrArmDebrisDrop /* state $178 */
    .4byte  BlackBeatStepper_WaitForContactOrReleaseStageClearDebris /* state $17C */
    .4byte  BlackBeatStepper_WaitForContactThenRelaunch /* state $180 */
    .4byte  BlackBeatStepper_BounceAndAdvanceDefeatSequence /* state $184 */
    .4byte  BlackBeatStepper_LandAndAdvanceDefeatSequence /* state $188: loops to $180 */

BlackBeatStepper_WaitForPalaceCompletionBanner:
    tst.w  BannerMode.w
    bne.opt  BlackBeatStepper_WaitForPalaceCompletionBanner_Hold
    move.w  #0x866, (CurrentPaletteBuffer+0x52).w
    move.w  #0x866, (TargetPaletteBuffer+0x52).w
    move.w  #0xcaa, (CurrentPaletteBuffer+0x54).w
    move.w  #0xcaa, (TargetPaletteBuffer+0x54).w
    move.w  #0x422, (CurrentPaletteBuffer+0x56).w
    move.w  #0x422, (TargetPaletteBuffer+0x56).w
    move.w  #0x0, BlackBeatStepperHitFlashTimer.w
    move.w  #BbsSweep_Reset, BlackBeatStepperAttackSweepPhase.w
    move.w  #BbsCtrl_Idle, BlackBeatStepperControlFlags.w
    move.w  #0xa0, SceneCamera_PlaneB_X.w
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  BlackBeatStepper_WaitForPalaceCompletionBanner_SinglePlayerEntry
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x60, blackBeatStepperPhaseTimer(a5)
    rts
BlackBeatStepper_WaitForPalaceCompletionBanner_SinglePlayerEntry:
    move.w  #BlackBeatStepperPhase_BeginBossAnnouncementAfterDelay, blackBeatStepperState(a5)
    move.w  #0x40, blackBeatStepperPhaseTimer(a5)
BlackBeatStepper_WaitForPalaceCompletionBanner_Hold:
    rts
BlackBeatStepper_PrepareTwoPlayerEntry:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  BlackBeatStepper_PrepareTwoPlayerEntry_UpdateDelay
    jsr  FindFreeRecord_D400.l
    bne.opt  BlackBeatStepper_PrepareTwoPlayerEntry_UpdateDelay
    move.w  #ObjectSelector_OrbitingRing, recType(a0)
    move.w  #0xc0, dicePalacePlacementMarkerX(a0)
    move.w  #0x120, dicePalacePlacementMarkerY(a0)
    move.w  #0x1, dicePalacePlacementMarkerXScaleShift(a0)
    move.w  #0x2, dicePalacePlacementMarkerYScaleShift(a0)
BlackBeatStepper_PrepareTwoPlayerEntry_UpdateDelay:
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_PrepareTwoPlayerEntry_Hold
    move.w  #BlackBeatStepperPhase_BeginBossAnnouncementAfterDelay, blackBeatStepperState(a5)
    move.w  #0x20, blackBeatStepperPhaseTimer(a5)
    move.w  #0xc0, d0
    move.w  #0x120, d1
    move.w  #0x0, d2
    move.l  a5, -(a7)
    cmpi.w  #Player1Record, DicePalaceActivePlayerRecord.w
    beq.opt  BlackBeatStepper_PrepareTwoPlayerEntry_PlacePlayer1
    jsr  PlayerSelect_PlacePlayer0Record.l
    movea.l  (a7)+, a5
    rts
BlackBeatStepper_PrepareTwoPlayerEntry_PlacePlayer1:
    jsr  PlayerSelect_PlacePlayer1Record.l
    movea.l  (a7)+, a5
BlackBeatStepper_PrepareTwoPlayerEntry_Hold:
    rts
BlackBeatStepper_BeginBossAnnouncementAfterDelay:
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_BeginBossAnnouncement_HoldDelay
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_BlackBeatStepper, BannerMessageListCursor.w
    move.b  #Sound_FadeOut, DeferredSoundCommand.w
    move.w  #0x40, DeferredSoundDelay.w
BlackBeatStepper_BeginBossAnnouncement_HoldDelay:
    rts
BlackBeatStepper_WaitForBossAnnouncement:
    tst.w  BannerMode.w
    bne.opt  BlackBeatStepper_WaitForBossAnnouncement_Continue
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
BlackBeatStepper_WaitForBossAnnouncement_Continue:
    rts
BlackBeatStepper_ContinueArenaReveal:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  BlackBeatStepper_ContinueArenaReveal_ContinueTimer
    move.b  #0xd4, d0
    jsr  SoundCommandQueue_Enqueue.l
BlackBeatStepper_ContinueArenaReveal_ContinueTimer:
    move.w  #0x2, ScreenShakeXCountdown.w
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_ContinueArenaReveal_UpdateHardware
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    clr.w  HIntModeTableOffset.w /* HIntMode_Disabled */
    clr.w  HIntSetupPhase.w
BlackBeatStepper_ContinueArenaReveal_UpdateHardware:
    bsr.w  BlackBeatStepper_FillHIntScrollTable9600
    bra.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks
BlackBeatStepper_InitializeBattle:
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    move.w  #0x1951, recVitality(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.l  #RecBounds(-28, 22, -32, 32), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-36, 36, -48, 48), recPrimaryBoundsLocalTop(a5)
    move.w  #BlackBeatStepperCompanionPhase_MappedFrames, blackBeatStepperCompanionAnimation(a5)
    move.w  #0x1, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x1, BlackBeatStepperQuadrant1Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant2Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant3Direction.w
    move.w  #BbsQuad_Phase_Bank0, BlackBeatStepperQuadrant0TilePhase.w
    move.w  #BbsQuad_Phase_Bank0, BlackBeatStepperQuadrant1TilePhase.w
    move.w  #BbsQuad_Phase_Bank2, BlackBeatStepperQuadrant2TilePhase.w
    move.w  #BbsQuad_Phase_Bank2, BlackBeatStepperQuadrant3TilePhase.w
    bsr.w  BlackBeatStepper_InitializeFormationRecords
    move.w  #FixedRecordC980, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0x164, recScreenX(a5)
    move.w  #0xf3, recScreenY(a5)
    move.w  #0x4, blackBeatStepperScriptOffset(a5)
    move.w  #0x6c, blackBeatStepperFormationAAngle(a5)
    move.w  #0x94, blackBeatStepperFormationBAngle(a5)
    move.w  #0xffdb, BlackBeatStepperFormationAOffsetX.w
    move.w  #0x1e, BlackBeatStepperFormationAOffsetY.w
    move.w  #0x8, BlackBeatStepperFormationARadius.w
    move.w  #0x1a0, BlackBeatStepperFormationAAngularStep.w
    move.w  #0x25, BlackBeatStepperFormationBOffsetX.w
    move.w  #0x1e, BlackBeatStepperFormationBOffsetY.w
    move.w  #0x8, BlackBeatStepperFormationBRadius.w
    move.w  #0x60, BlackBeatStepperFormationBAngularStep.w
    move.w  #0x20, BlackBeatStepperAttackTimer.w
    move.w  #BlackBeatStepperCompanionPhase_TimedPose, blackBeatStepperCompanionAnimation(a5)
    move.w  #0x18, BlackBeatStepperCompanionAnimationTimer.w
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_FinishBattleEntryPose:
    addq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    subq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    cmpi.w  #0x10, BlackBeatStepperFormationBAngularStep.w
    bne.w  BlackBeatStepper_RunFormationAndPresentationUpdate
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x20, blackBeatStepperEntryDelay(a5)
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0x142, BlackBeatStepperFormationAAnchorX.w
    move.w  #0x144, BlackBeatStepperFormationAAnchorY.w
    move.b  #0x90, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #0xa6, d0
    jsr  SoundCommandQueue_Enqueue.l
    bclr  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bclr  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_BeginAttackCycleAfterEntryDelay:
    subq.w  #0x1, blackBeatStepperEntryDelay(a5)
    bpl.w  BlackBeatStepper_RunFormationAndPresentationUpdate
    move.w  #BlackBeatStepperPhase_LaunchTransitionMarker, blackBeatStepperState(a5)
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
/*
 * Fill the H-int table at $FFFF9600 with a descending prefix followed by the
 * current Plane B Y value. Both loops write before testing the endpoint:
 * timer176..173 emits 228..225 words, beyond the nominal 224-word table.
 * The authored reveal domain is timer -1..176; retain that initial overshoot.
 * @input A5.l root with reveal timer -1..176
 * @trash A0 D0 D1
 * @preserve A1 A2 A3 A4 A5 A6 D2 D3 D4 D5 D6 D7
 * @effect fills RAM scroll words $9600..$97C8; no direct hardware submission
 * @evidence Confirmed
 */
BlackBeatStepper_FillHIntScrollTable9600:
    movea.w  #SceneWorkspace8000+0x1600, a0
    move.w  blackBeatStepperPhaseTimer(a5), d0
    move.w  blackBeatStepperPhaseTimer(a5), d1
    addi.w  #0x33, d1
    asl.w  #0x1, d1
    addi.w  #0x9600, d1
BlackBeatStepper_FillHIntScrollTable_DescendingPrefixLoop:
    subq.w  #0x1, d0
    move.w  d0, (a0)+
    cmpa.w  d1, a0
    bmi.opt  BlackBeatStepper_FillHIntScrollTable_DescendingPrefixLoop
    move.w  SceneCamera_PlaneB_Y.w, d0
BlackBeatStepper_FillHIntScrollTable_PlaneBHoldLoop:
    move.w  d0, (a0)+
    cmpa.w  #SceneWorkspace8000+0x17C0, a0
    bmi.opt  BlackBeatStepper_FillHIntScrollTable_PlaneBHoldLoop
    rts
BlackBeatStepper_BeginArenaReveal:
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0xb0, blackBeatStepperPhaseTimer(a5)
    move.w  #0xfd5b, SceneCamera_PlaneB_X.w
    move.w  #0xffcc, SceneCamera_PlaneB_Y.w
    move.w  #HIntMode_VScrollPlaneB, HIntModeTableOffset.w
    move.w  #HIntSetup_InstallPhase, HIntSetupPhase.w
    move.w  #0x0, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant1Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant2Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant3Direction.w
    move.w  #BbsQuad_Phase_Bank2, BlackBeatStepperQuadrant0TilePhase.w
    move.w  #BbsQuad_Phase_Bank2, BlackBeatStepperQuadrant1TilePhase.w
    move.w  #BbsQuad_Phase_Bank2, BlackBeatStepperQuadrant2TilePhase.w
    move.w  #BbsQuad_Phase_Bank2, BlackBeatStepperQuadrant3TilePhase.w
    bsr.opt  BlackBeatStepper_FillHIntScrollTable9600
    bra.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks
BlackBeatStepper_RunFormationAndPresentationUpdate:
    bsr.w  BlackBeatStepper_UpdateCompanionAnimation
    bsr.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks
    bsr.w  BlackBeatStepper_UpdatePlaneBCameraFromController
    bsr.w  BlackBeatStepper_UpdateFormationPositions
    move.w  #0x10, d7
    bra.w  BlackBeatStepper_ApplyFormationOffsetsToRecords
/*
 * Launch the fixed-record transition marker used between script positions.
 * Its completion bit at $FFFF8044 releases the movement/attack selection.
 */
BlackBeatStepper_LaunchTransitionMarker:
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_LaunchTransitionMarker_ContinueFormationUpdate
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    bsr.w  BlackBeatStepper_InitializeTransitionMarkerRecord
BlackBeatStepper_LaunchTransitionMarker_ContinueFormationUpdate:
    bra.opt  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_WaitForTransitionMarker:
    btst  #BlackBeatStepperTransition_CompleteBit, BlackBeatStepperTransitionCompleteFlags.w
    beq.opt  BlackBeatStepper_WaitForTransitionMarker_ContinueFormationUpdate
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    bclr  #BlackBeatStepperTransition_CompleteBit, BlackBeatStepperTransitionCompleteFlags.w
    move.w  BlackBeatStepperTransitionCompleteFlags.w, BlackBeatStepperTransitionResult.w
    move.w  #0x10, BlackBeatStepperAttackTimer.w
BlackBeatStepper_WaitForTransitionMarker_ContinueFormationUpdate:
    bra.opt  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_RunScriptedMovement:
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_RunScriptedMovement_ContinueFormationUpdate
    bsr.w  BlackBeatStepper_SelectDirectPhaseFromAttackScript
BlackBeatStepper_RunScriptedMovement_ContinueFormationUpdate:
    bra.opt  BlackBeatStepper_RunFormationAndPresentationUpdate
/*
 * Update the paired attack-script angles and publish their current sweep limits
 * at $FFFF9204/$FFFF9206 while script flag bit 8 is set.
 */
BlackBeatStepper_UpdateAttackScriptSweep:
    movea.l  #BlackBeatStepper_AttackScript, a1
    move.w  blackBeatStepperScriptOffset(a5), d0
    move.l  (a1, d0.w), d0
    btst  #0x8, d0
    beq.opt  BlackBeatStepper_UpdateAttackScriptSweep_NoSweep
    move.w  #0x10, d1
    move.w  #0x1f0, d2
    subq.w  #0x1, BlackBeatStepperAttackSweepPhase.w
    andi.w  #BbsSweep_CycleMask, BlackBeatStepperAttackSweepPhase.w
    move.w  BlackBeatStepperAttackSweepPhase.w, d0
    btst  #BbsSweep_DecreaseBit, d0
    bne.opt  BlackBeatStepper_UpdateAttackScriptSweep_DecreasingAngleStep
    addq.w  #0x2, blackBeatStepperFormationAAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationAAngle(a5)
    subq.w  #0x2, blackBeatStepperFormationBAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationBAngle(a5)
    andi.w  #BbsSweep_HalfMask, d0
    asl.w  #0x1, d0
    add.w  d0, d1
    sub.w  d0, d2
    bra.opt  BlackBeatStepper_UpdateAttackScriptSweep_StoreSweepLimits
BlackBeatStepper_UpdateAttackScriptSweep_DecreasingAngleStep:
    subq.w  #0x2, blackBeatStepperFormationAAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationAAngle(a5)
    addq.w  #0x2, blackBeatStepperFormationBAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationBAngle(a5)
    eori.w  #BbsSweep_CycleMask, d0
    addq.w  #0x1, d0
    andi.w  #BbsSweep_CycleMask, d0
    asl.w  #0x1, d0
    add.w  d0, d1
    sub.w  d0, d2
BlackBeatStepper_UpdateAttackScriptSweep_StoreSweepLimits:
    move.w  d1, BlackBeatStepperFormationBAngularStep.w
    move.w  d2, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_UpdateAttackScriptSweep_NoSweep:
    rts
/*
 * The four weapon phases below are selected directly by BlackBeatStepper_AttackPhaseByWeaponPattern.
 * Each begin state arms the formation flash; its active state creates the
 * named weapon selector; the end state returns to scripted movement only after
 * the optional sweep completes.
 */
BlackBeatStepper_BeginRedFireballAttack:
    bsr.opt  BlackBeatStepper_UpdateAttackScriptSweep
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_RedFireballAttack_UpdateCompanion
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x20, BlackBeatStepperAttackTimer.w
BlackBeatStepper_RedFireballAttack_UpdateCompanion:
    movea.w  #CurrentPaletteBuffer+0x36, a0
    move.w  #0x2e, d0
    bsr.w  BlackBeatStepper_WriteFlashingPaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_SpawnRedFireballs:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    move.w  BlackBeatStepperAttackTimer.w, d0
    andi.w  #0x3, d0
    bne.opt  BlackBeatStepper_SpawnRedFireballs_AdvanceTimer
    bsr.w  BlackBeatStepper_SpawnRedFireballForCurrentLane
BlackBeatStepper_SpawnRedFireballs_AdvanceTimer:
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_RedFireballAttack_UpdateCompanion
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x170, d0
    bsr.w  BlackBeatStepper_SetRankAdjustedAttackTimer
    bra.opt  BlackBeatStepper_RedFireballAttack_UpdateCompanion
BlackBeatStepper_EndRedFireballAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_RedFireballAttack_UpdateCompanion
    tst.w  BlackBeatStepperAttackSweepPhase.w
    bne.opt  BlackBeatStepper_RedFireballAttack_UpdateCompanion
    bclr  #BlackBeatStepperControl_AttackActiveBit, BlackBeatStepperControlFlags.w
    move.w  #BlackBeatStepperPhase_LaunchTransitionMarker, blackBeatStepperState(a5)
    move.w  #BbsSweep_Reset, BlackBeatStepperAttackSweepPhase.w
    move.w  #0x40, BlackBeatStepperAttackTimer.w
    move.w  #0x38, BlackBeatStepperCompanionAnimationTimer.w
    move.w  #BlackBeatStepperCompanionPhase_TimedPose, blackBeatStepperCompanionAnimation(a5)
    movea.w  #CurrentPaletteBuffer+0x36, a0
    move.w  #0x2e, d0
    bsr.w  BlackBeatStepper_WritePaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_BeginGreenCutterAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_GreenCutterAttack_UpdateCompanion
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x30, BlackBeatStepperAttackTimer.w
BlackBeatStepper_GreenCutterAttack_UpdateCompanion:
    movea.w  #CurrentPaletteBuffer+0x3A, a0
    move.w  #0x4c0, d0
    bsr.w  BlackBeatStepper_WriteFlashingPaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_SpawnGreenCutters:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    move.w  BlackBeatStepperAttackTimer.w, d0
    andi.w  #0x3, d0
    bne.opt  BlackBeatStepper_SpawnGreenCutters_AdvanceTimer
    bsr.w  BlackBeatStepper_SpawnGreenCutterForCurrentLane
BlackBeatStepper_SpawnGreenCutters_AdvanceTimer:
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_GreenCutterAttack_UpdateCompanion
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0xa0, d0
    bsr.w  BlackBeatStepper_SetRankAdjustedAttackTimer
    bra.opt  BlackBeatStepper_GreenCutterAttack_UpdateCompanion
BlackBeatStepper_EndGreenCutterAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_GreenCutterAttack_UpdateCompanion
    tst.w  BlackBeatStepperAttackSweepPhase.w
    bne.opt  BlackBeatStepper_GreenCutterAttack_UpdateCompanion
    bclr  #BlackBeatStepperControl_AttackActiveBit, BlackBeatStepperControlFlags.w
    move.w  #BlackBeatStepperPhase_LaunchTransitionMarker, blackBeatStepperState(a5)
    move.w  #BbsSweep_Reset, BlackBeatStepperAttackSweepPhase.w
    move.w  #0x40, BlackBeatStepperAttackTimer.w
    move.w  #0x38, BlackBeatStepperCompanionAnimationTimer.w
    move.w  #BlackBeatStepperCompanionPhase_TimedPose, blackBeatStepperCompanionAnimation(a5)
    movea.w  #CurrentPaletteBuffer+0x3A, a0
    move.w  #0x4c0, d0
    bsr.w  BlackBeatStepper_WritePaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_BeginYellowLaserAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    bsr.w  BlackBeatStepper_SpawnFourYellowLaserEmitters
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x78, d0
    bsr.w  BlackBeatStepper_SetRankAdjustedAttackTimer
BlackBeatStepper_YellowLaserAttack_UpdateCompanion:
    movea.w  #CurrentPaletteBuffer+0x38, a0
    move.w  #0xce, d0
    bsr.w  BlackBeatStepper_WriteFlashingPaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_EndYellowLaserAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_YellowLaserAttack_UpdateCompanion
    tst.w  BlackBeatStepperAttackSweepPhase.w
    bne.opt  BlackBeatStepper_YellowLaserAttack_UpdateCompanion
    bclr  #BlackBeatStepperControl_AttackActiveBit, BlackBeatStepperControlFlags.w
    move.w  #BlackBeatStepperPhase_LaunchTransitionMarker, blackBeatStepperState(a5)
    move.w  #BbsSweep_Reset, BlackBeatStepperAttackSweepPhase.w
    move.w  #0x40, BlackBeatStepperAttackTimer.w
    move.w  #0x38, BlackBeatStepperCompanionAnimationTimer.w
    move.w  #BlackBeatStepperCompanionPhase_TimedPose, blackBeatStepperCompanionAnimation(a5)
    movea.w  #CurrentPaletteBuffer+0x38, a0
    move.w  #0xce, d0
    bsr.w  BlackBeatStepper_WritePaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_BeginBlueCrackerAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    bsr.w  BlackBeatStepper_SpawnFourBlueCrackers
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x60, d0
    bsr.w  BlackBeatStepper_SetRankAdjustedAttackTimer
BlackBeatStepper_BlueCrackerAttack_UpdateCompanion:
    movea.w  #CurrentPaletteBuffer+0x20, a0
    move.w  #0xe60, d0
    bsr.w  BlackBeatStepper_WriteFlashingPaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_EndBlueCrackerAttack:
    bsr.w  BlackBeatStepper_UpdateAttackScriptSweep
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_BlueCrackerAttack_UpdateCompanion
    tst.w  BlackBeatStepperAttackSweepPhase.w
    bne.opt  BlackBeatStepper_BlueCrackerAttack_UpdateCompanion
    bclr  #BlackBeatStepperControl_AttackActiveBit, BlackBeatStepperControlFlags.w
    move.w  #BlackBeatStepperPhase_LaunchTransitionMarker, blackBeatStepperState(a5)
    move.w  #BbsSweep_Reset, BlackBeatStepperAttackSweepPhase.w
    move.w  #0x40, BlackBeatStepperAttackTimer.w
    move.w  #0x38, BlackBeatStepperCompanionAnimationTimer.w
    move.w  #BlackBeatStepperCompanionPhase_TimedPose, blackBeatStepperCompanionAnimation(a5)
    movea.w  #CurrentPaletteBuffer+0x20, a0
    move.w  #0xe60, d0
    bsr.w  BlackBeatStepper_WritePaletteWordPair
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_BreakApartAfterDefeat:
    bsr.w  BlackBeatStepper_WriteFlashingPaletteAccents
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.w  BlackBeatStepper_BreakApartAfterDefeat_ContinueEffects
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.b  #0xbe, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  blackBeatStepperBreakupRecordCursor(a5), a0
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecState_Init, recState(a0)
    adda.w  #0x300, a0
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecState_Init, recState(a0)
    subi.w  #0x60, blackBeatStepperBreakupRecordCursor(a5)
    cmpi.w  #FixedRecordC980, blackBeatStepperBreakupRecordCursor(a5)
    bne.opt  BlackBeatStepper_BreakApartAfterDefeat_ContinueEffects
    move.b  #Sound_FadeOut, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x80, blackBeatStepperPhaseTimer(a5)
    move.w  #VDP_TilePriority, BlackBeatStepperSceneTileAttributeMask.w
    move.w  #0x0, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant1Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant2Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant3Direction.w
    movea.l  #BlackBeatStepper_DefeatTileUploadCommandList, a0
    move.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movea.l  (a7)+, a5
BlackBeatStepper_BreakApartAfterDefeat_ContinueEffects:
    bsr.w  BlackBeatStepper_UpdateCompanionAnimation
    bra.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks

/*
 * One eight-byte command record plus terminator, run through the
 * persistent interpreter: replaces the battle tiles at VRAM $6000 with the
 * existing editable defeated-body set. Child mapping consumers keep that base.
 */
BlackBeatStepper_DefeatTileUploadCommandList:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  CommandStream_LateEncounterTiles_VRAM8000
    .2byte  0x6000
    .2byte  CommandList_End

BlackBeatStepper_WaitAfterDefeatBreakup:
    bsr.w  BlackBeatStepper_WriteFlashingPaletteAccents
    move.w  #0x8, ScreenShakeXCountdown.w
    move.w  #0x8, ScreenShakeYCountdown.w
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_WaitAfterDefeatBreakup_ContinueEffects
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0xa0, SceneCamera_PlaneB_X.w
    movea.w  #BlackBeatStepperFormationARecordBase, a0
    moveq  #ObjectSelector_EmptyRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jsr  RetireNonmatchingRecordsInAllPools.l
    move.b  #0x9b, d0
    jmp  SoundCommandQueue_Enqueue.l
BlackBeatStepper_WaitAfterDefeatBreakup_ContinueEffects:
    bsr.w  RandomOffsetEffectRecord_SpawnNearCurrentRecord
    bsr.w  BlackBeatStepper_UpdateCompanionAnimation
    bra.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks
/*
 * Turn the stable companion palette back on, launch the defeated body above
 * the arena, and seed the two mirrored ScriptedAppearance trail runs.
 */
BlackBeatStepper_LaunchDefeatedBodyWithTrail:
    bsr.w  BlackBeatStepper_WriteStablePaletteAccents
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x16, ScreenShakeXCountdown.w
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x300|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.l  #SharedBlackBeatCommandLanding_LaunchAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    move.b  #0x4, recRenderPriorityBucket(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  BlackBeatStepper_LaunchDefeatedBodyWithTrail_UseFastRightwardVelocity
    move.l  #0x4000, recMotionX(a5)
    bra.opt  BlackBeatStepper_LaunchDefeatedBodyWithTrail_InitializeTrail
BlackBeatStepper_LaunchDefeatedBodyWithTrail_UseFastRightwardVelocity:
    move.l  #0x18000, recMotionX(a5)
BlackBeatStepper_LaunchDefeatedBodyWithTrail_InitializeTrail:
    move.l  #-0x43500, recMotionY(a5)
    movea.w  #BlackBeatStepperFormationARecordBase, a0
    movea.l  #BlackBeatStepper_TrailVelocityX, a1
    movea.l  #BlackBeatStepper_TrailVelocityY, a2
    move.w  #0xe, d7
    bsr.opt  BlackBeatStepper_InitializePositiveTrailRecords
    movea.l  #BlackBeatStepper_TrailVelocityX+5, a1
    movea.l  #BlackBeatStepper_TrailVelocityY+5, a2
    move.w  #0x9, d7
    bra.opt  BlackBeatStepper_InitializeMirroredTrailRecords
/*
 * Initialize the positive-X half of the ScriptedAppearance trail records.
 */
BlackBeatStepper_InitializePositiveTrailRecords:
    bsr.opt  BlackBeatStepper_InitializeTrailRecord
    moveq  #0, d0
    move.b  (a1)+, d0
    ext.w  d0
    ext.l  d0
    swap  d0
    move.l  d0, recMotionX(a0)
    move.b  (a2)+, d0
    ext.w  d0
    ext.l  d0
    swap  d0
    andi.w  #0x0, d0
    move.l  d0, recMotionY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, BlackBeatStepper_InitializePositiveTrailRecords
    rts
BlackBeatStepper_InitializeMirroredTrailRecords:
    bsr.opt  BlackBeatStepper_InitializeTrailRecord
    moveq  #0, d0
    move.b  (a1)+, d0
    ext.w  d0
    ext.l  d0
    swap  d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionX(a0)
    move.b  (a2)+, d0
    ext.w  d0
    ext.l  d0
    swap  d0
    andi.w  #0x0, d0
    move.l  d0, recMotionY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, BlackBeatStepper_InitializeMirroredTrailRecords
    rts
BlackBeatStepper_InitializeTrailRecord:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    rts

/*
 * Signed INTEGER X/Y velocity seeds for fifteen first-run records and ten
 * mirrored records starting at row5. The second pass negates X; Y is shared.
 * MOVEQ before X makes its fraction zero. Y reuses that register before
 * EXT/SWAP and explicitly clears its fraction; neither loop writes positions.
 */
BlackBeatStepper_TrailVelocityX:
    .byte  0x00,0x00,0x00,0x00,0x00,0x02,0x02,0x02,0x02,0x04,0x04,0x04,0x06,0x06,0x08
BlackBeatStepper_TrailVelocityY:
    .byte  0xF8,0xFC,0x00,0x04,0x08,0xFA,0xFE,0x02,0x06,0xFC,0x00,0x04,0xFE,0x02,0x00

/* Reposition the body above the arena once the launch leaves the screen. */
BlackBeatStepper_ReenterDefeatedBodyFromAbove:
    cmpi.w  #0x20, recScreenY(a5)
    bpl.opt  BlackBeatStepper_ReenterDefeatedBodyFromAbove_ReentryNotTriggered
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.l  #0x8000, recMotionX(a5)
    move.w  #0x152, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    move.l  #0x30000, recMotionY(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-16, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
BlackBeatStepper_ReenterDefeatedBodyFromAbove_ReentryNotTriggered:
    rts
/*
 * Shared floor-bounce step used by the post-defeat passes. The first landing
 * advances $14C to $150 and starts the closing banner on that same call.
 */
BlackBeatStepper_BounceAndAdvanceDefeatSequence:
    cmpi.w  #0x1a0, recScreenX(a5)
    bmi.opt  BlackBeatStepper_BounceAndAdvanceDefeatSequence_AfterHorizontalClamp
    move.w  #0x1a0, recScreenX(a5)
BlackBeatStepper_BounceAndAdvanceDefeatSequence_AfterHorizontalClamp:
    addi.l  #0x4000, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  BlackBeatStepper_BounceAndAdvanceDefeatSequence_ContinuePhysics
    cmpi.w  #0x13c, recScreenY(a5)
    bmi.opt  BlackBeatStepper_BounceAndAdvanceDefeatSequence_ContinuePhysics
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #-0x20000, recMotionY(a5)
    cmpi.w  #BlackBeatStepperPhase_BounceAndAdvanceDefeatSequence_State150, blackBeatStepperState(a5)
    bne.opt  BlackBeatStepper_BounceAndAdvanceDefeatSequence_ContinuePhysics
    move.w  #BannerMode_StageClearBegin, BannerMode.w
BlackBeatStepper_BounceAndAdvanceDefeatSequence_ContinuePhysics:
    rts
/*
 * Finish a bounce, stop the body, select its next packed animation, and
 * advance. The final $188 pass loops back to the contact wait at $180.
 */
BlackBeatStepper_LandAndAdvanceDefeatSequence:
    cmpi.w  #0x1a0, recScreenX(a5)
    bmi.opt  BlackBeatStepper_LandAndAdvanceDefeatSequence_AfterHorizontalClamp
    move.w  #0x1a0, recScreenX(a5)
BlackBeatStepper_LandAndAdvanceDefeatSequence_AfterHorizontalClamp:
    addi.l  #0x4000, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.opt  BlackBeatStepper_LandAndAdvanceDefeatSequence_ContinuePhysics
    cmpi.w  #0x13c, recScreenY(a5)
    bmi.opt  BlackBeatStepper_LandAndAdvanceDefeatSequence_ContinuePhysics
    move.w  #0x80, blackBeatStepperPhaseTimer(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    cmpi.w  #BlackBeatStepperPhase_LandAndAdvanceDefeatSequence_State188, blackBeatStepperState(a5)
    bne.opt  BlackBeatStepper_LandAndAdvanceDefeatSequence_AdvanceIntermediateBounce
    move.w  #BlackBeatStepperPhase_WaitForContactThenRelaunch_State180, blackBeatStepperState(a5)
    move.l  #BlackBeatStepper_DefeatedBodyIntermediateBounceAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    rts
BlackBeatStepper_LandAndAdvanceDefeatSequence_AdvanceIntermediateBounce:
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #BlackBeatStepper_DefeatedBodyFinalBounceAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
BlackBeatStepper_LandAndAdvanceDefeatSequence_ContinuePhysics:
    rts
/* Hold the landed pose, then construct the detached fixed record at $DE80.
 * Tile683 is the common one-tile upload at VRAM D060, not the defeat bank.
 */
BlackBeatStepper_WaitBeforeDetachedPartSequence:
    cmpi.w  #0x28, blackBeatStepperPhaseTimer(a5)
    bne.opt  BlackBeatStepper_WaitBeforeDetachedPartSequence_TickTimer
    move.l  #BlackBeatStepper_DetachedPartPreparationAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
BlackBeatStepper_WaitBeforeDetachedPartSequence_TickTimer:
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_WaitBeforeDetachedPartSequence_DetachTimerPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #BlackBeatStepper_DetachedPartLaunchAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    move.w  #0x20, blackBeatStepperPhaseTimer(a5)
    movea.w  #BlackBeatStepperDetachedPartRecord, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.w  #0x683|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x0, recRenderPriorityBucket(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0xffea, recScreenX(a0)
    addi.w  #0xfffc, recScreenY(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
BlackBeatStepper_WaitBeforeDetachedPartSequence_DetachTimerPending:
    rts
/* Emit tracked smoke for the first fixed delay after detaching the part. */
BlackBeatStepper_EmitSmokeBeforeDetachedPartLaunch:
    bsr.w  ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_EmitSmokeBeforeDetachedPartLaunch_DelayPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x20, blackBeatStepperPhaseTimer(a5)
BlackBeatStepper_EmitSmokeBeforeDetachedPartLaunch_DelayPending:
    rts
/* Continue the tracked smoke until the short launch delay expires. */
BlackBeatStepper_EmitSmokeUntilDetachedPartLaunch:
    bsr.w  ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_EmitSmokeUntilDetachedPartLaunch_DelayPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
BlackBeatStepper_EmitSmokeUntilDetachedPartLaunch_DelayPending:
    rts
/* Five increments from the retained -1 timer throw the part up and left. */
BlackBeatStepper_LaunchDetachedPart:
    bsr.w  ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition
    addq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    cmpi.w  #0x4, blackBeatStepperPhaseTimer(a5)
    bne.opt  BlackBeatStepper_LaunchDetachedPart_LaunchDelayPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #BlackBeatStepper_DetachedPartImpactAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    movea.w  #BlackBeatStepperDetachedPartRecord, a0
    move.l  #-0xc000, recMotionX(a0)
    move.l  #-0x4c000, recMotionY(a0)
BlackBeatStepper_LaunchDetachedPart_LaunchDelayPending:
    rts
/*
 * Apply gravity to the detached part. On landing, replace the second fixed
 * record with generic selector $0354 at the impact point and park the part.
 */
BlackBeatStepper_WaitForDetachedPartLanding:
    bsr.w  ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition
    movea.w  #BlackBeatStepperDetachedPartRecord, a0
    movea.w  #BlackBeatStepperImpactRecord, a1
    addi.l  #0x2000, recMotionY(a0)
    cmpi.w  #0x148, recScreenY(a0)
    bmi.opt  BlackBeatStepper_WaitForDetachedPartLanding_LandingPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #BlackBeatStepper_DetachedPartLandingAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    move.l  #0x0, recMotionY(a0)
    move.l  #0x0, recMotionX(a0)
    move.w  #ObjectSelector_OrbitingImpactBurst, recType(a1)
    move.w  #RecState_Init, recState(a1)
    move.w  recScreenX(a0), recScreenX(a1)
    move.w  recScreenY(a0), recScreenY(a1)
    subi.w  #0x8, recScreenY(a1)
    move.w  #0x1d0, recScreenX(a0)
BlackBeatStepper_WaitForDetachedPartLanding_LandingPending:
    rts
/*
 * Record flag $22.5 is the contact handshake consumed here. Relaunch the body
 * when it arrives; this body is reused by states $16C and $180.
 */
BlackBeatStepper_WaitForContactThenRelaunch:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  BlackBeatStepper_WaitForContactThenRelaunch_ContactPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #SharedBlackBeatCommandLanding_LaunchAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    move.l  #0x4000, recMotionX(a5)
    move.l  #-0x18000, recMotionY(a5)
BlackBeatStepper_WaitForContactThenRelaunch_ContactPending:
    rts
/*
 * Wait for another contact or, after the pose timer, move the detached part
 * back under the body and arm the final debris-release delay.
 */
BlackBeatStepper_WaitForContactOrArmDebrisDrop:
    cmpi.w  #0x28, blackBeatStepperPhaseTimer(a5)
    bne.opt  BlackBeatStepper_WaitForContactOrArmDebrisDrop_AfterPoseTimerCheck
    move.l  #BlackBeatStepper_DetachedPartPreparationAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
BlackBeatStepper_WaitForContactOrArmDebrisDrop_AfterPoseTimerCheck:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  BlackBeatStepper_WaitForContactOrArmDebrisDrop_ContinueTimer
BlackBeatStepper_WaitForContactOrArmDebrisDrop_ContactDetected:
    move.w  #BlackBeatStepperPhase_BounceAndAdvanceDefeatSequence_State170, blackBeatStepperState(a5)
    move.l  #SharedBlackBeatCommandLanding_LaunchAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    move.l  #0x4000, recMotionX(a5)
    move.l  #-0x28000, recMotionY(a5)
    movea.w  #BlackBeatStepperDetachedPartRecord, a0
    move.w  #0x1d0, recScreenX(a0)
    rts
BlackBeatStepper_WaitForContactOrArmDebrisDrop_ContinueTimer:
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_WaitForContactOrArmDebrisDrop_ContactAndTimerPending
    move.l  #BlackBeatStepper_DetachedPartLaunchAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x40, blackBeatStepperPhaseTimer(a5)
    movea.w  #BlackBeatStepperDetachedPartRecord, a0
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0xffea, recScreenX(a0)
    addi.w  #0xfffc, recScreenY(a0)
BlackBeatStepper_WaitForContactOrArmDebrisDrop_ContactAndTimerPending:
    rts
/*
 * Keep emitting smoke while contact may restart the bounce. If the delay wins,
 * convert the detached record to selector $0358; its landing publishes the
 * Dice Palace clear latch and its timer later requests the global stage clear.
 */
BlackBeatStepper_WaitForContactOrReleaseStageClearDebris:
    bsr.w  ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    bne.opt  BlackBeatStepper_WaitForContactOrArmDebrisDrop_ContactDetected
    subq.w  #0x1, blackBeatStepperPhaseTimer(a5)
    bpl.opt  BlackBeatStepper_WaitForContactOrReleaseStageClearDebris_DelayPending
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.l  #BlackBeatStepper_DetachedPartImpactAnimation, blackBeatStepperPackedAnimation(a5)
    move.w  #0x0, blackBeatStepperAnimationCursor(a5)
    movea.w  #BlackBeatStepperDetachedPartRecord, a0
    move.w  #ObjectSelector_BlackBeatStepperStageClearDebris, recType(a0)
    move.w  #BbsDebris_Phase_Bounce, blackBeatStepperStageClearDebrisState(a0)
    move.l  #-0xc000, recMotionX(a0)
    move.l  #-0x4c000, recMotionY(a0)
BlackBeatStepper_WaitForContactOrReleaseStageClearDebris_DelayPending:
    rts
/*
 * Restore four palette accents after the flashing breakup states.
 * @trash D0 A0-A2
 * @preserve D1-D7 A3-A6
 * @effect four scratch WORDs and current/target palette offsets $36/$3A/$38/$20
 * @note A2 holds WritePaletteWordPair across three JSRs and the final JMP;
 *       the writer preserves it. No CRAM upload here; upper SR/X unchanged.
*/
BlackBeatStepper_WriteStablePaletteAccents:
    move.w  #0x6, BlackBeatStepperPhaseScratch0.w
    move.w  #0x260, BlackBeatStepperPhaseScratch1.w
    move.w  #0x66, BlackBeatStepperPhaseScratch2.w
    move.w  #0x620, BlackBeatStepperPhaseScratch3.w
    movea.l  #BlackBeatStepper_WritePaletteWordPair, a2
    bra.opt  BlackBeatStepper_WritePaletteAccentWords
/*
 * Publish four current/target palette accents, flashing them to
 * $0222 when scene-frame bit 1 is set.
 * @trash D0 A0-A2
 * @preserve D1-D7 A3-A6
 * @effect four scratch WORDs and current/target palette offsets $36/$3A/$38/$20
 * @note A2 holds WriteFlashingPaletteWordPair through all four transfers.
 *       No CRAM upload here; upper SR/X unchanged, NZVC from last palette MOVE.
*/
BlackBeatStepper_WriteFlashingPaletteAccents:
    move.w  #0x2e, BlackBeatStepperPhaseScratch0.w
    move.w  #0x4c0, BlackBeatStepperPhaseScratch1.w
    move.w  #0xce, BlackBeatStepperPhaseScratch2.w
    move.w  #0xe60, BlackBeatStepperPhaseScratch3.w
    movea.l  #BlackBeatStepper_WriteFlashingPaletteWordPair, a2
BlackBeatStepper_WritePaletteAccentWords:
    movea.w  #CurrentPaletteBuffer+0x36, a0
    move.w  BlackBeatStepperPhaseScratch0.w, d0
    jsr  (a2)
    movea.w  #CurrentPaletteBuffer+0x3A, a0
    move.w  BlackBeatStepperPhaseScratch1.w, d0
    jsr  (a2)
    movea.w  #CurrentPaletteBuffer+0x38, a0
    move.w  BlackBeatStepperPhaseScratch2.w, d0
    jsr  (a2)
    movea.w  #CurrentPaletteBuffer+0x20, a0
    move.w  BlackBeatStepperPhaseScratch3.w, d0
    jmp  (a2)
BlackBeatStepper_FormationPhaseA_PrepareAnchorAAngleSweep:
    cmpi.w  #0x88, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseA_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseA_PrepareAnchorAAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseA_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    subq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_FormationPhaseA_PrepareAnchorAAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0xa4, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    moveq  #0, d1
    bra.w  BlackBeatStepper_AdvanceFormationAAnchorAngle
BlackBeatStepper_FormationPhaseA_WaitForScriptAdvance:
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseA_PrepareAnchorBAngleSweep:
    cmpi.w  #0x8a, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseA_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseA_PrepareAnchorBAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseA_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    subq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_FormationPhaseA_PrepareAnchorBAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    move.w  #0x6c, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    moveq  #0, d1
    bra.w  BlackBeatStepper_AdvanceFormationBAnchorAngle
BlackBeatStepper_FormationPhaseA_SelectDirectScriptMovement:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseA_CollapseFormationARadius:
    cmpi.w  #0x8, BlackBeatStepperFormationARadius.w
    bne.opt  BlackBeatStepper_FormationPhaseA_CollapseFormationARadius_ApplyQuadrantDirectionChange
    move.w  #0x0, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x1, BlackBeatStepperQuadrant2Direction.w
BlackBeatStepper_FormationPhaseA_CollapseFormationARadius_ApplyQuadrantDirectionChange:
    move.w  #0xffe2, BlackBeatStepperPhaseScratch0.w
    move.w  #0x98, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationAOffsetY&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose56_E8_9206_28
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a1
    moveq  #0, d1
    bra.w  BlackBeatStepper_CollapseFormationARadius
BlackBeatStepper_FormationPhaseA_ConvergeFormationAAngularStep:
    move.w  #0xf, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e4, BlackBeatStepperPhaseScratch1.w
    bsr.w  BlackBeatStepper_ConvergePose56_E8_9206_28
    bra.w  BlackBeatStepper_ConvergeFormationAAngularStep
BlackBeatStepper_FormationPhaseA_WaitForFormationPhaseAdvance:
    bsr.w  BlackBeatStepper_ConvergePose56_E8_9206_28
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseA_InterpolateFormationBAnchorAndAngles:
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0x8, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e8, BlackBeatStepperPhaseScratch1.w
    move.w  #0x18, BlackBeatStepperPhaseScratch2.w
    move.w  #0x6c, BlackBeatStepperPhaseScratch3.w
    move.w  #0x114, BlackBeatStepperPoseCompletionAngle.w
    moveq  #-1, d1
    moveq  #2, d2
    moveq  #-2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    moveq  #0, d6
    bra.w  BlackBeatStepper_InterpolateFormationBAnchorAndAngles
BlackBeatStepper_FormationPhaseA_SelectDirectScriptAfterAnchorInterpolation:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseA_InterpolateFormationAAnchorAndAngles:
    move.w  #BlackBeatStepperFormationBAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0xc, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e0, BlackBeatStepperPhaseScratch1.w
    move.w  #0x18, BlackBeatStepperPhaseScratch2.w
    move.w  #0xf4, BlackBeatStepperPhaseScratch3.w
    move.w  #0x88, BlackBeatStepperPoseCompletionAngle.w
    moveq  #1, d1
    moveq  #-2, d2
    moveq  #2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    moveq  #0, d6
    bra.w  BlackBeatStepper_InterpolateFormationAAnchorAndAngles
BlackBeatStepper_FormationPhaseA_AdvanceAfterCountdownAndUpdateQuadrants:
    bsr.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
    cmpi.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    bne.opt  BlackBeatStepper_FormationPhaseA_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange
    move.w  #0x0, BlackBeatStepperQuadrant2Direction.w
    move.w  #0x1, BlackBeatStepperQuadrant3Direction.w
BlackBeatStepper_FormationPhaseA_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange:
    rts
BlackBeatStepper_FormationPhaseA_CollapseFormationBRadius:
    move.w  #0xffdb, BlackBeatStepperPhaseScratch0.w
    move.w  #0x120, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationBOffsetX&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose54_E0_9204_1F0
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a1
    moveq  #0, d6
    bra.w  BlackBeatStepper_CollapseFormationBRadius
BlackBeatStepper_FormationPhaseA_RebuildFormationBRadiusAndSweep:
    bsr.w  BlackBeatStepper_ConvergePose54_E0_9204_1F0
    bra.w  BlackBeatStepper_RebuildFormationBRadiusAndSweep
BlackBeatStepper_FormationPhaseA_SelectDirectScriptAfterRetraction:
    bsr.w  BlackBeatStepper_ConvergePose54_E0_9204_1F0
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseB_PrepareAnchorAAngleSweep:
    cmpi.w  #0xee, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseB_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseB_PrepareAnchorAAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseB_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    subq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_FormationPhaseB_PrepareAnchorAAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0xfc, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    moveq  #0, d1
    bra.w  BlackBeatStepper_AdvanceFormationAAnchorAngle
BlackBeatStepper_FormationPhaseB_WaitForScriptAdvance:
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseB_PrepareAnchorBAngleSweep:
    cmpi.w  #0xf0, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseB_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseB_PrepareAnchorBAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseB_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    subq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_FormationPhaseB_PrepareAnchorBAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0xe0, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    moveq  #0, d1
    bra.w  BlackBeatStepper_AdvanceFormationBAnchorAngle
BlackBeatStepper_FormationPhaseB_SelectDirectScriptMovement:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseB_CollapseFormationARadius:
    cmpi.w  #0x8, BlackBeatStepperFormationARadius.w
    bne.opt  BlackBeatStepper_FormationPhaseB_CollapseFormationARadius_ApplyQuadrantDirectionChange
    move.w  #0x1, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant1Direction.w
BlackBeatStepper_FormationPhaseB_CollapseFormationARadius_ApplyQuadrantDirectionChange:
    move.w  #0x25, BlackBeatStepperPhaseScratch0.w
    move.w  #0x10c, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationAOffsetX&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose56_178_9206_20
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a1
    move.w  #0x1000, d1
    bra.w  BlackBeatStepper_CollapseFormationARadius
BlackBeatStepper_FormationPhaseB_RebuildFormationARadiusAndSweep:
    bsr.w  BlackBeatStepper_ConvergePose56_178_9206_20
    bra.w  BlackBeatStepper_RebuildFormationARadiusAndSweep
BlackBeatStepper_FormationPhaseB_WaitForFormationPhaseAdvance:
    bsr.w  BlackBeatStepper_ConvergePose56_178_9206_20
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseB_InterpolateFormationBAnchorAndAngles:
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0x8, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e8, BlackBeatStepperPhaseScratch1.w
    move.w  #0x18, BlackBeatStepperPhaseScratch2.w
    move.w  #0xec, BlackBeatStepperPhaseScratch3.w
    move.w  #0x194, BlackBeatStepperPoseCompletionAngle.w
    moveq  #-1, d1
    moveq  #2, d2
    moveq  #-2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    moveq  #0, d6
    bra.w  BlackBeatStepper_InterpolateFormationBAnchorAndAngles
BlackBeatStepper_FormationPhaseB_SelectDirectScriptAfterAnchorInterpolation:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseB_InterpolateFormationAAnchorAndAngles:
    move.w  #BlackBeatStepperFormationBAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0xf, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1d8, BlackBeatStepperPhaseScratch1.w
    move.w  #0x1c, BlackBeatStepperPhaseScratch2.w
    move.w  #0x168, BlackBeatStepperPhaseScratch3.w
    move.w  #0x11a, BlackBeatStepperPoseCompletionAngle.w
    moveq  #1, d1
    moveq  #-2, d2
    moveq  #2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    move.w  #0x1000, d6
    bra.w  BlackBeatStepper_InterpolateFormationAAnchorAndAngles
BlackBeatStepper_FormationPhaseB_AdvanceAfterCountdownAndUpdateQuadrants:
    bsr.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
    cmpi.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    bne.opt  BlackBeatStepper_FormationPhaseB_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange
    move.w  #0x0, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x1, BlackBeatStepperQuadrant2Direction.w
BlackBeatStepper_FormationPhaseB_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange:
    rts
BlackBeatStepper_FormationPhaseB_CollapseFormationBRadius:
    move.w  #0xffe2, BlackBeatStepperPhaseScratch0.w
    move.w  #0x194, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationBOffsetY&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose54_16C_9204_1F0
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a1
    move.w  #0x1000, d6
    bra.w  BlackBeatStepper_CollapseFormationBRadius
BlackBeatStepper_FormationPhaseB_RebuildFormationBRadiusAndSweep:
    bsr.w  BlackBeatStepper_ConvergePose54_16C_9204_1F0
    bra.w  BlackBeatStepper_RebuildFormationBRadiusAndSweep
BlackBeatStepper_FormationPhaseB_SelectDirectScriptAfterRetraction:
    bsr.w  BlackBeatStepper_ConvergePose54_16C_9204_1F0
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseC_PrepareAnchorAAngleSweep:
    cmpi.w  #0x188, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseC_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    addq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseC_PrepareAnchorAAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseC_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    subq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_FormationPhaseC_PrepareAnchorAAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0x1a4, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    move.w  #0x1000, d1
    bra.w  BlackBeatStepper_AdvanceFormationAAnchorAngle
BlackBeatStepper_FormationPhaseC_WaitForScriptAdvance:
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseC_PrepareAnchorBAngleSweep:
    cmpi.w  #0x18a, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseC_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    addq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseC_PrepareAnchorBAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseC_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    subq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_FormationPhaseC_PrepareAnchorBAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0x16c, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    move.w  #0x1000, d1
    bra.w  BlackBeatStepper_AdvanceFormationBAnchorAngle
BlackBeatStepper_FormationPhaseC_SelectDirectScriptMovement:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseC_CollapseFormationARadius:
    cmpi.w  #0x8, BlackBeatStepperFormationARadius.w
    bne.opt  BlackBeatStepper_FormationPhaseC_CollapseFormationARadius_ApplyQuadrantDirectionChange
    move.w  #0x1, BlackBeatStepperQuadrant1Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant3Direction.w
BlackBeatStepper_FormationPhaseC_CollapseFormationARadius_ApplyQuadrantDirectionChange:
    move.w  #0x1e, BlackBeatStepperPhaseScratch0.w
    move.w  #0x198, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationAOffsetY&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose56_1E8_9206_28
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a1
    move.w  #0x800, d1
    bra.w  BlackBeatStepper_CollapseFormationARadius
BlackBeatStepper_FormationPhaseC_ConvergeFormationAAngularStep:
    move.w  #0xf, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e4, BlackBeatStepperPhaseScratch1.w
    bsr.w  BlackBeatStepper_ConvergePose56_1E8_9206_28
    bra.w  BlackBeatStepper_ConvergeFormationAAngularStep
BlackBeatStepper_FormationPhaseC_WaitForFormationPhaseAdvance:
    bsr.w  BlackBeatStepper_ConvergePose56_1E8_9206_28
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseC_InterpolateFormationBAnchorAndAngles:
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0x8, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e8, BlackBeatStepperPhaseScratch1.w
    move.w  #0x18, BlackBeatStepperPhaseScratch2.w
    move.w  #0x16c, BlackBeatStepperPhaseScratch3.w
    move.w  #0x14, BlackBeatStepperPoseCompletionAngle.w
    moveq  #-1, d1
    moveq  #2, d2
    moveq  #-2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    move.w  #0x1000, d6
    bra.w  BlackBeatStepper_InterpolateFormationBAnchorAndAngles
BlackBeatStepper_FormationPhaseC_SelectDirectScriptAfterAnchorInterpolation:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseC_InterpolateFormationAAnchorAndAngles:
    move.w  #BlackBeatStepperFormationBAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0xc, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e0, BlackBeatStepperPhaseScratch1.w
    move.w  #0x18, BlackBeatStepperPhaseScratch2.w
    move.w  #0x1f4, BlackBeatStepperPhaseScratch3.w
    move.w  #0x188, BlackBeatStepperPoseCompletionAngle.w
    moveq  #1, d1
    moveq  #-2, d2
    moveq  #2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    move.w  #0x800, d6
    bra.w  BlackBeatStepper_InterpolateFormationAAnchorAndAngles
BlackBeatStepper_FormationPhaseC_AdvanceAfterCountdownAndUpdateQuadrants:
    bsr.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
    cmpi.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    bne.opt  BlackBeatStepper_FormationPhaseC_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange
    move.w  #0x1, BlackBeatStepperQuadrant0Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant1Direction.w
BlackBeatStepper_FormationPhaseC_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange:
    rts
BlackBeatStepper_FormationPhaseC_CollapseFormationBRadius:
    move.w  #0x25, BlackBeatStepperPhaseScratch0.w
    move.w  #0x20, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationBOffsetX&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose54_1E0_9204_1F0
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a1
    move.w  #0x800, d6
    bra.w  BlackBeatStepper_CollapseFormationBRadius
BlackBeatStepper_FormationPhaseC_RebuildFormationBRadiusAndSweep:
    bsr.w  BlackBeatStepper_ConvergePose54_1E0_9204_1F0
    bra.w  BlackBeatStepper_RebuildFormationBRadiusAndSweep
BlackBeatStepper_FormationPhaseC_SelectDirectScriptAfterRetraction:
    bsr.w  BlackBeatStepper_ConvergePose54_1E0_9204_1F0
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseD_PrepareAnchorAAngleSweep:
    cmpi.w  #0x1ee, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseD_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseD_PrepareAnchorAAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseD_PrepareAnchorAAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x4, BlackBeatStepperFormationAAngularStep.w
    subq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_FormationPhaseD_PrepareAnchorAAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0x1fc, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    move.w  #0x800, d1
    bra.w  BlackBeatStepper_AdvanceFormationAAnchorAngle
BlackBeatStepper_FormationPhaseD_WaitForScriptAdvance:
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseD_PrepareAnchorBAngleSweep:
    cmpi.w  #0x1f0, blackBeatStepperFormationAAngle(a5)
    bpl.opt  BlackBeatStepper_FormationPhaseD_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold
    subq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    bra.opt  BlackBeatStepper_FormationPhaseD_PrepareAnchorBAngleSweep_ApplyTargetAngles
BlackBeatStepper_FormationPhaseD_PrepareAnchorBAngleSweep_AngleAtOrAboveThreshold:
    addq.w  #0x4, BlackBeatStepperFormationBAngularStep.w
    subq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_FormationPhaseD_PrepareAnchorBAngleSweep_ApplyTargetAngles:
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
    move.w  #0x1e0, BlackBeatStepperPhaseScratch0.w
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    move.w  #0x800, d1
    bra.w  BlackBeatStepper_AdvanceFormationBAnchorAngle
BlackBeatStepper_FormationPhaseD_SelectDirectScriptMovement:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseD_CollapseFormationARadius:
    cmpi.w  #0x8, BlackBeatStepperFormationARadius.w
    bne.opt  BlackBeatStepper_FormationPhaseD_CollapseFormationARadius_ApplyQuadrantDirectionChange
    move.w  #0x0, BlackBeatStepperQuadrant2Direction.w
    move.w  #0x1, BlackBeatStepperQuadrant3Direction.w
BlackBeatStepper_FormationPhaseD_CollapseFormationARadius_ApplyQuadrantDirectionChange:
    move.w  #0xffdb, BlackBeatStepperPhaseScratch0.w
    move.w  #0xc, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationAOffsetX&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose56_78_9206_20
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a1
    moveq  #0, d1
    bra.w  BlackBeatStepper_CollapseFormationARadius
BlackBeatStepper_FormationPhaseD_RebuildFormationARadiusAndSweep:
    bsr.w  BlackBeatStepper_ConvergePose56_78_9206_20
    bra.w  BlackBeatStepper_RebuildFormationARadiusAndSweep
BlackBeatStepper_FormationPhaseD_WaitForFormationPhaseAdvance:
    bsr.w  BlackBeatStepper_ConvergePose56_78_9206_20
    bra.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
BlackBeatStepper_FormationPhaseD_InterpolateFormationBAnchorAndAngles:
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0x8, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1e8, BlackBeatStepperPhaseScratch1.w
    move.w  #0x18, BlackBeatStepperPhaseScratch2.w
    move.w  #0x1ec, BlackBeatStepperPhaseScratch3.w
    move.w  #0x94, BlackBeatStepperPoseCompletionAngle.w
    moveq  #-1, d1
    moveq  #2, d2
    moveq  #-2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_VerticalAnchorFrames, a0
    move.w  #0x800, d6
    bra.w  BlackBeatStepper_InterpolateFormationBAnchorAndAngles
BlackBeatStepper_FormationPhaseD_SelectDirectScriptAfterAnchorInterpolation:
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_FormationPhaseD_InterpolateFormationAAnchorAndAngles:
    move.w  #BlackBeatStepperFormationBAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    move.w  #0xf, BlackBeatStepperPhaseScratch0.w
    move.w  #0x1d8, BlackBeatStepperPhaseScratch1.w
    move.w  #0x1c, BlackBeatStepperPhaseScratch2.w
    move.w  #0x68, BlackBeatStepperPhaseScratch3.w
    move.w  #0x1a, BlackBeatStepperPoseCompletionAngle.w
    moveq  #1, d1
    moveq  #-2, d2
    moveq  #2, d3
    moveq  #-2, d4
    moveq  #2, d5
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a0
    moveq  #0, d6
    bra.w  BlackBeatStepper_InterpolateFormationAAnchorAndAngles
BlackBeatStepper_FormationPhaseD_AdvanceAfterCountdownAndUpdateQuadrants:
    bsr.w  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown
    cmpi.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    bne.opt  BlackBeatStepper_FormationPhaseD_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange
    move.w  #0x1, BlackBeatStepperQuadrant1Direction.w
    move.w  #0x0, BlackBeatStepperQuadrant3Direction.w
BlackBeatStepper_FormationPhaseD_AdvanceAfterCountdownAndUpdateQuadrants_ApplyQuadrantDirectionChange:
    rts
BlackBeatStepper_FormationPhaseD_CollapseFormationBRadius:
    move.w  #0x1e, BlackBeatStepperPhaseScratch0.w
    move.w  #0x94, BlackBeatStepperPhaseScratch1.w
    movea.w  #(BlackBeatStepperFormationBOffsetY&0xFFFF), a0
    bsr.w  BlackBeatStepper_ConvergePose54_6C_9204_1F0
    movea.l  #BlackBeatStepper_HorizontalAnchorFrames, a1
    moveq  #0, d6
    bra.w  BlackBeatStepper_CollapseFormationBRadius
BlackBeatStepper_FormationPhaseD_RebuildFormationBRadiusAndSweep:
    bsr.w  BlackBeatStepper_ConvergePose54_6C_9204_1F0
    bra.w  BlackBeatStepper_RebuildFormationBRadiusAndSweep
BlackBeatStepper_FormationPhaseD_SelectDirectScriptAfterRetraction:
    bsr.w  BlackBeatStepper_ConvergePose54_6C_9204_1F0
    bra.w  BlackBeatStepper_AdvancePhaseFromAttackScript
BlackBeatStepper_AdvanceFormationAAnchorAngle:
    move.w  #BlackBeatStepperFormationBAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    addq.w  #0x2, blackBeatStepperFormationAAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationAAngle(a5)
    subq.w  #0x2, blackBeatStepperFormationBAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationBAngle(a5)
    move.w  blackBeatStepperFormationAAngle(a5), d0
    cmp.w  BlackBeatStepperPhaseScratch0.w, d0
    bne.opt  BlackBeatStepper_AdvanceFormationAAnchorAngle_UpdateTileFrame
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x0, BlackBeatStepperAttackTimer.w
    move.w  (a0)+, BbsFormA_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorOffsets.w
    or.w  d1, BbsFormA_AnchorTileAttr.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_AdvanceFormationAAnchorAngle_UpdateTileFrame:
    adda.l  #0x6, a0
    move.w  (a0)+, BbsFormA_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorOffsets.w
    or.w  d1, BbsFormA_AnchorTileAttr.w
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
/*
 * Common tail for scripted movement: expire the shared timer, advance the
 * formation phase, refresh the CC80 script-driven position, then run the
 * normal per-frame tail.
 */
BlackBeatStepper_AdvanceFormationPhaseAfterCountdown:
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_AdvanceFormationPhaseAfterCountdown_RunFrameTail
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    movea.w  #BlackBeatStepperFormationAAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadNextAttackScriptPosition
BlackBeatStepper_AdvanceFormationPhaseAfterCountdown_RunFrameTail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_AdvanceFormationBAnchorAngle:
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    subq.w  #0x2, blackBeatStepperFormationAAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationAAngle(a5)
    addq.w  #0x2, blackBeatStepperFormationBAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationBAngle(a5)
    move.w  blackBeatStepperFormationAAngle(a5), d0
    cmp.w  BlackBeatStepperPhaseScratch0.w, d0
    bne.opt  BlackBeatStepper_AdvanceFormationBAnchorAngle_UpdateTileFrame
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x20, BlackBeatStepperAttackTimer.w
    move.w  (a0)+, BbsFormB_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorOffsets.w
    or.w  d1, BbsFormB_AnchorTileAttr.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadPreviousAttackScriptPosition
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_AdvanceFormationBAnchorAngle_UpdateTileFrame:
    adda.l  #0x6, a0
    move.w  (a0)+, BbsFormB_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorOffsets.w
    or.w  d1, BbsFormB_AnchorTileAttr.w
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_AdvancePhaseFromAttackScript:
    subq.w  #0x1, BlackBeatStepperAttackTimer.w
    bpl.opt  BlackBeatStepper_AdvancePhaseFromAttackScript_Tail
    bsr.w  BlackBeatStepper_SelectAttackPhaseFromScript
BlackBeatStepper_AdvancePhaseFromAttackScript_Tail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_CollapseFormationARadius:
    move.w  #BlackBeatStepperFormationBAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    subq.w  #0x1, BlackBeatStepperFormationARadius.w
    bpl.opt  BlackBeatStepper_CollapseFormationARadius_Tail
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  BlackBeatStepperPhaseScratch0.w, (a0)
    move.w  BlackBeatStepperPhaseScratch1.w, blackBeatStepperFormationAAngle(a5)
    move.w  #0x0, BlackBeatStepperFormationARadius.w
    move.w  #0x0, BlackBeatStepperFormationAAngularStep.w
    move.w  (a1)+, BbsFormA_AnchorTileAttr.w
    move.w  (a1)+, BlackBeatStepperFormationAAnchorSizeAndLink.w
    move.w  (a1)+, BlackBeatStepperFormationAAnchorOffsets.w
    or.w  d1, BbsFormA_AnchorTileAttr.w
BlackBeatStepper_CollapseFormationARadius_Tail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_ConvergeFormationAAngularStep:
    move.w  BlackBeatStepperFormationARadius.w, d0
    cmp.w  BlackBeatStepperPhaseScratch0.w, d0
    bpl.opt  BlackBeatStepper_ConvergeFormationAAngularStep_CheckCompletion
    addq.w  #0x1, BlackBeatStepperFormationARadius.w
BlackBeatStepper_ConvergeFormationAAngularStep_CheckCompletion:
    subq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    move.w  BlackBeatStepperFormationAAngularStep.w, d0
    cmp.w  BlackBeatStepperPhaseScratch1.w, d0
    bne.opt  BlackBeatStepper_ConvergeFormationAAngularStep_Tail
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x0, BlackBeatStepperAttackTimer.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadPreviousAttackScriptPosition
BlackBeatStepper_ConvergeFormationAAngularStep_Tail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_InterpolateFormationBAnchorAndAngles:
    move.w  BlackBeatStepperFormationARadius.w, d0
    cmp.w  BlackBeatStepperPhaseScratch0.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationBAnchor_RadiusAtTarget
    add.w  d1, BlackBeatStepperFormationARadius.w
BlackBeatStepper_InterpolateFormationBAnchor_RadiusAtTarget:
    move.w  BlackBeatStepperFormationAAngularStep.w, d0
    cmp.w  BlackBeatStepperPhaseScratch1.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationBAnchor_FormationAAngularStepAtTarget
    add.w  d2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_InterpolateFormationBAnchor_FormationAAngularStepAtTarget:
    move.w  BlackBeatStepperFormationBAngularStep.w, d0
    cmp.w  BlackBeatStepperPhaseScratch2.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationBAnchor_FormationBAngularStepAtTarget
    add.w  d3, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_InterpolateFormationBAnchor_FormationBAngularStepAtTarget:
    move.w  blackBeatStepperFormationAAngle(a5), d0
    cmp.w  BlackBeatStepperPhaseScratch3.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationBAnchor_FormationAAngleAtTarget
    add.w  d4, blackBeatStepperFormationAAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationAAngle(a5)
BlackBeatStepper_InterpolateFormationBAnchor_FormationAAngleAtTarget:
    add.w  d5, blackBeatStepperFormationBAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationBAngle(a5)
    move.w  blackBeatStepperFormationBAngle(a5), d0
    cmp.w  BlackBeatStepperPoseCompletionAngle.w, d0
    bne.opt  BlackBeatStepper_InterpolateFormationBAnchor_UpdateTileFrame
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  (a0)+, BbsFormB_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorOffsets.w
    or.w  d6, BbsFormB_AnchorTileAttr.w
    move.w  #0x20, BlackBeatStepperAttackTimer.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadPreviousAttackScriptPosition
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_InterpolateFormationBAnchor_UpdateTileFrame:
    adda.l  #0x6, a0
    move.w  (a0)+, BbsFormB_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationBAnchorOffsets.w
    or.w  d6, BbsFormB_AnchorTileAttr.w
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_InterpolateFormationAAnchorAndAngles:
    move.w  BlackBeatStepperFormationBRadius.w, d0
    cmp.w  BlackBeatStepperPhaseScratch0.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationAAnchor_RadiusAtTarget
    add.w  d1, BlackBeatStepperFormationBRadius.w
BlackBeatStepper_InterpolateFormationAAnchor_RadiusAtTarget:
    move.w  BlackBeatStepperFormationAAngularStep.w, d0
    cmp.w  BlackBeatStepperPhaseScratch1.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationAAnchor_FormationAAngularStepAtTarget
    add.w  d2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_InterpolateFormationAAnchor_FormationAAngularStepAtTarget:
    move.w  BlackBeatStepperFormationBAngularStep.w, d0
    cmp.w  BlackBeatStepperPhaseScratch2.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationAAnchor_FormationBAngularStepAtTarget
    add.w  d3, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_InterpolateFormationAAnchor_FormationBAngularStepAtTarget:
    move.w  blackBeatStepperFormationBAngle(a5), d0
    cmp.w  BlackBeatStepperPhaseScratch3.w, d0
    beq.opt  BlackBeatStepper_InterpolateFormationAAnchor_FormationBAngleAtTarget
    add.w  d4, blackBeatStepperFormationBAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationBAngle(a5)
BlackBeatStepper_InterpolateFormationAAnchor_FormationBAngleAtTarget:
    add.w  d5, blackBeatStepperFormationAAngle(a5)
    andi.w  #TrigWave_OffsetMask, blackBeatStepperFormationAAngle(a5)
    move.w  blackBeatStepperFormationAAngle(a5), d0
    cmp.w  BlackBeatStepperPoseCompletionAngle.w, d0
    bne.opt  BlackBeatStepper_InterpolateFormationAAnchor_UpdateTileFrame
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  (a0)+, BbsFormA_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorOffsets.w
    or.w  d6, BbsFormA_AnchorTileAttr.w
    move.w  #0x0, BlackBeatStepperAttackTimer.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadPreviousAttackScriptPosition
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_InterpolateFormationAAnchor_UpdateTileFrame:
    adda.l  #0x6, a0
    move.w  (a0)+, BbsFormA_AnchorTileAttr.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorSizeAndLink.w
    move.w  (a0)+, BlackBeatStepperFormationAAnchorOffsets.w
    or.w  d6, BbsFormA_AnchorTileAttr.w
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_CollapseFormationBRadius:
    move.w  #BlackBeatStepperFormationAAnchorRecord, blackBeatStepperActiveAnchorRecord(a5)
    subq.w  #0x1, BlackBeatStepperFormationBRadius.w
    bpl.opt  BlackBeatStepper_CollapseFormationBRadius_Tail
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  BlackBeatStepperPhaseScratch0.w, (a0)
    move.w  BlackBeatStepperPhaseScratch1.w, blackBeatStepperFormationBAngle(a5)
    move.w  #0x0, BlackBeatStepperFormationBRadius.w
    move.w  #0x0, BlackBeatStepperFormationBAngularStep.w
    move.w  (a1)+, BbsFormB_AnchorTileAttr.w
    move.w  (a1)+, BlackBeatStepperFormationBAnchorSizeAndLink.w
    move.w  (a1)+, BlackBeatStepperFormationBAnchorOffsets.w
    or.w  d6, BbsFormB_AnchorTileAttr.w
BlackBeatStepper_CollapseFormationBRadius_Tail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_RebuildFormationBRadiusAndSweep:
    cmpi.w  #0x8, BlackBeatStepperFormationBRadius.w
    bpl.opt  BlackBeatStepper_RebuildFormationBRadiusAndSweep_RadiusBelowLimit
    addq.w  #0x1, BlackBeatStepperFormationBRadius.w
BlackBeatStepper_RebuildFormationBRadiusAndSweep_RadiusBelowLimit:
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    cmpi.w  #0x10, BlackBeatStepperFormationBAngularStep.w
    bne.opt  BlackBeatStepper_RebuildFormationBRadiusAndSweep_Tail
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x20, BlackBeatStepperAttackTimer.w
    move.w  #0x8, BlackBeatStepperFormationBRadius.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadPreviousAttackScriptPosition
BlackBeatStepper_RebuildFormationBRadiusAndSweep_Tail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
BlackBeatStepper_RebuildFormationARadiusAndSweep:
    cmpi.w  #0xc, BlackBeatStepperFormationARadius.w
    beq.opt  BlackBeatStepper_RebuildFormationARadiusAndSweep_AngularStepAtTarget
    addq.w  #0x1, BlackBeatStepperFormationARadius.w
BlackBeatStepper_RebuildFormationARadiusAndSweep_AngularStepAtTarget:
    subq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
    cmpi.w  #0x1e8, BlackBeatStepperFormationAAngularStep.w
    bne.opt  BlackBeatStepper_RebuildFormationARadiusAndSweep_Tail
    addq.w  #BlackBeatStepperPhase_Stride, blackBeatStepperState(a5)
    move.w  #0x0, BlackBeatStepperAttackTimer.w
    bsr.w  BlackBeatStepper_TriggerShakeAndSoundA6
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bsr.w  BlackBeatStepper_LoadPreviousAttackScriptPosition
BlackBeatStepper_RebuildFormationARadiusAndSweep_Tail:
    bra.w  BlackBeatStepper_RunFormationAndPresentationUpdate
/*
 * Initialize the fixed C9E0/CCE0 record groups, the DFA0 center record, and the
 * CC80/CF80 anchor records used by the formation.
 */
BlackBeatStepper_InitializeFormationRecords:
    movea.w  #BlackBeatStepperFormationARecordBase, a0
    bsr.opt  BlackBeatStepper_InitializeEightFormationRecords
    movea.w  #BlackBeatStepperFormationBRecordBase, a0
    bsr.opt  BlackBeatStepper_InitializeEightFormationRecords
    movea.w  #BlackBeatStepperFormationACenterRecord, a0
    bsr.opt  BlackBeatStepper_InitializeCenterRecord
    movea.w  #BlackBeatStepperFormationAAnchorRecord, a0
    bsr.opt  BlackBeatStepper_ConfigureAnchorRecord
    movea.w  #BlackBeatStepperFormationBAnchorRecord, a0
    bra.opt  BlackBeatStepper_ConfigureAnchorRecord
BlackBeatStepper_InitializeEightFormationRecords:
    moveq  #0, d0
    move.w  #0x40, d1
    move.w  #0x7, d7
BlackBeatStepper_InitializeFormationRecordLoop:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x360, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    move.b  d1, recRenderPriorityBucket(a0)
    lea.l  ObjectRecordSize(a0), a0
    subq.w  #0x4, d1
    dbra  d7, BlackBeatStepper_InitializeFormationRecordLoop
    rts
BlackBeatStepper_InitializeCenterRecord:
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.b  #0x0, recRenderPriorityBucket(a0)
    move.w  #0x390|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x24, recSingleSpriteOffsets(a0)
    rts
BlackBeatStepper_ConfigureAnchorRecord:
    move.w  #0x370, recTileAttributes(a0)
    move.w  #SingleSprite_Size32x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center32x16, recSingleSpriteOffsets(a0)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recPrimaryBoundsLocalTop(a0)
    rts
/*
 * Initialize the fixed record at $FFFFDE80 as a DicePalaceTurnController and launch it
 * horizontally according to the controller's side of the scene.
 */
BlackBeatStepper_InitializeTransitionMarkerRecord:
    move.w  #BbsTrans_Phase_Init, BlackBeatStepperTransitionRecordPhase.w
    bclr  #BlackBeatStepperTransition_CompleteBit, BlackBeatStepperTransitionCompleteFlags.w
    movea.w  #BlackBeatStepperTransitionRecord, a0
    move.w  #ObjectSelector_DicePalaceTurnController, recType(a0)
    move.w  #RecState_Init, recState(a0)
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.w  recScreenX(a0), recScreenX(a0)
    move.w  recScreenY(a0), recScreenY(a0)
    move.l  #-0x20000, recMotionY(a0)
    move.w  #0x0, recAngle(a0)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  BlackBeatStepper_InitializeTransitionMarkerRecord_SetPositiveMotion
    move.l  #-0x28000, recMotionX(a0)
    rts
BlackBeatStepper_InitializeTransitionMarkerRecord_SetPositiveMotion:
    move.l  #0x28000, recMotionX(a0)
BlackBeatStepper_ReturnFromSharedUpdate:
    rts
/*
 * Recompute the two seven-record formation chains from their controller angles,
 * radii, and the engine sine tables.
 * Each link adds signed Q14*radius shifted left2 to the previous full 16.16
 * offset, with LONG wrap. This is a cumulative chain, not a radial fan.
 * @input A5.l fixed root, signed radii and WORD angle/step, writable fixed chains
 * @trash A0 A1 A2 A3 D0 D1 D2 D3 D5 D6 D7
 * @preserve A4 A5 A6 D4
 * @effect writes center integer XY and fourteen full formation-offset pairs
 * @evidence Confirmed
 */
BlackBeatStepper_UpdateFormationPositions:
    move.w  recScreenX(a5), BlackBeatStepperFormationOriginX.w
    move.w  recScreenY(a5), BlackBeatStepperFormationOriginY.w
    addi.w  #0xffe2, BlackBeatStepperFormationOriginY.w
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    movea.w  #BlackBeatStepperFormationARecordBase, a0
    movea.w  #BlackBeatStepperFormationARecordBase+ObjectRecordSize, a1
    move.w  blackBeatStepperFormationAAngle(a5), d0
    move.w  BlackBeatStepperFormationARadius.w, d1
    move.w  BlackBeatStepperFormationAAngularStep.w, d2
    bsr.opt  BlackBeatStepper_PositionSevenFormationRecords
    movea.w  #BlackBeatStepperFormationBRecordBase, a0
    movea.w  #BlackBeatStepperFormationBRecordBase+ObjectRecordSize, a1
    move.w  blackBeatStepperFormationBAngle(a5), d0
    move.w  BlackBeatStepperFormationBRadius.w, d1
    move.w  BlackBeatStepperFormationBAngularStep.w, d2
    bsr.opt  BlackBeatStepper_PositionSevenFormationRecords
    rts
BlackBeatStepper_PositionSevenFormationRecords:
    move.w  d2, d3
    asl.w  #0x2, d3
    sub.w  d3, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  #0x6, d7
BlackBeatStepper_PositionSevenFormationRecords_Loop:
    move.w  (a2, d0.w), d5
    move.w  (a3, d0.w), d6
    add.w  d2, d0
    andi.w  #0x1fe, d0
    muls.w  d1, d5
    muls.w  d1, d6
    asl.l  #0x2, d5
    asl.l  #0x2, d6
    add.l  BlackBeatStepperFormationOffsetX(a0), d6
    add.l  BlackBeatStepperFormationOffsetY(a0), d5
    move.l  d6, BlackBeatStepperFormationOffsetX(a1)
    move.l  d5, BlackBeatStepperFormationOffsetY(a1)
    lea.l  ObjectRecordSize(a0), a0
    lea.l  ObjectRecordSize(a1), a1
    dbra  d7, BlackBeatStepper_PositionSevenFormationRecords_Loop
    rts
/*
 * Load the preceding packed attack-script position into the record named by A0.
 */
BlackBeatStepper_LoadPreviousAttackScriptPosition:
    move.w  blackBeatStepperScriptOffset(a5), d0
    subq.w  #0x4, d0
    andi.w  #0x3c, d0
    bra.opt  BlackBeatStepper_DecodeAttackScriptPosition
/*
 * Advance to and load the next packed attack-script position into A0.
 */
BlackBeatStepper_LoadNextAttackScriptPosition:
    addq.w  #0x4, blackBeatStepperScriptOffset(a5)
    andi.w  #0x3c, blackBeatStepperScriptOffset(a5)
    move.w  blackBeatStepperScriptOffset(a5), d0
BlackBeatStepper_DecodeAttackScriptPosition:
    move.w  a0, blackBeatStepperActiveAnchorRecord(a5)
    movea.l  #BlackBeatStepper_AttackScript, a1
    move.l  (a1, d0.w), d0
    swap  d0
    move.w  d0, d1
    asr.w  #0x7, d0
    asl.w  #0x1, d1
    andi.w  #0x1fe, d0
    andi.w  #0x1fe, d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    rts
BlackBeatStepper_TriggerShakeAndSoundA6:
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.b  #0xa6, d0
    jmp  SoundCommandQueue_Enqueue.l
/*
 * Once $FFFF8048 expires, select one of the four attack phases encoded in script
 * bits 9-11 and initialize the associated duration fields.
 */
BlackBeatStepper_SelectAttackPhaseFromScript:
    subq.w  #0x2, BlackBeatStepperTransitionResult.w
    bpl.opt  BlackBeatStepper_SelectDirectPhaseFromAttackScript
    bset  #BlackBeatStepperControl_AttackActiveBit, BlackBeatStepperControlFlags.w
    move.w  #BbsSweep_Reset, BlackBeatStepperAttackSweepPhase.w
    movea.l  #BlackBeatStepper_AttackScript, a1
    move.w  blackBeatStepperScriptOffset(a5), d0
    move.l  (a1, d0.w), d0
    move.l  d0, d1
    andi.w  #0xe00, d0
    asr.w  #0x8, d0
    movea.l  #BlackBeatStepper_AttackPhaseByWeaponPattern, a0
    move.w  (a0, d0.w), blackBeatStepperState(a5)
    move.w  #0x40, BlackBeatStepperAttackTimer.w
    andi.w  #0xf000, d1
    asr.w  #0x8, d1
    asr.w  #0x3, d1
    move.w  d1, blackBeatStepperAttackLane(a5)
    move.w  #BlackBeatStepperCompanionPhase_MappedFrames, blackBeatStepperCompanionAnimation(a5)
    rts

/*
 * Bits 9-11 of the script control word select the named weapon phase.
 * The order is exact and independently agrees with each phase's spawned
 * selector and behavior.
 */
BlackBeatStepper_AttackPhaseByWeaponPattern:
    .2byte  BlackBeatStepperPhase_BeginRedFireballAttack
    .2byte  BlackBeatStepperPhase_BeginGreenCutterAttack
    .2byte  BlackBeatStepperPhase_BeginBlueCrackerAttack
    .2byte  BlackBeatStepperPhase_BeginYellowLaserAttack

/*
 * Select root phase +$04 and companion animation phase +$5A directly from
 * the script's movement byte and lane nibble. +$5A is not a duration.
 */
BlackBeatStepper_SelectDirectPhaseFromAttackScript:
    movea.l  #BlackBeatStepper_AttackScript, a1
    move.w  blackBeatStepperScriptOffset(a5), d0
    move.l  (a1, d0.w), d0
    move.l  d0, d1
    andi.w  #0xfc, d0
    move.w  d0, blackBeatStepperState(a5)
    andi.w  #0xf000, d1
    asr.w  #0x8, d1
    asr.w  #0x2, d1
    addq.w  #0x4, d1
    move.w  d1, blackBeatStepperCompanionAnimation(a5)
    rts
/*
 * Mirror the controller position into the Plane B camera coordinate system.
 */
BlackBeatStepper_UpdatePlaneBCameraFromController:
    move.w  recScreenX(a5), d0
    eori.w  #0xffff, d0
    subi.w  #0x140, d0
    move.w  d0, SceneCamera_PlaneB_X.w
    move.w  recScreenY(a5), d0
    eori.w  #0xffff, d0
    addi.w  #0xc0, d0
    move.w  d0, SceneCamera_PlaneB_Y.w
    rts
/*
 * Pose convergence helpers step one controller angle by four units and its
 * paired shared angle by two units toward fixed script poses.
 */
BlackBeatStepper_ConvergePose56_E8_9206_28:
    cmpi.w  #0xe8, blackBeatStepperFormationBAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose56_E8_9206_28_BFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationBAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationBAngle(a5)
BlackBeatStepper_ConvergePose56_E8_9206_28_BFormationAngleReached:
    cmpi.w  #0x28, BlackBeatStepperFormationBAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose56_E8_9206_28_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_ConvergePose56_E8_9206_28_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose54_E0_9204_1F0:
    cmpi.w  #0xe0, blackBeatStepperFormationAAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose54_E0_9204_1F0_AFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationAAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationAAngle(a5)
BlackBeatStepper_ConvergePose54_E0_9204_1F0_AFormationAngleReached:
    cmpi.w  #0x1f0, BlackBeatStepperFormationAAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose54_E0_9204_1F0_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_ConvergePose54_E0_9204_1F0_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose56_178_9206_20:
    cmpi.w  #0x178, blackBeatStepperFormationBAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose56_178_9206_20_BFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationBAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationBAngle(a5)
BlackBeatStepper_ConvergePose56_178_9206_20_BFormationAngleReached:
    cmpi.w  #0x20, BlackBeatStepperFormationBAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose56_178_9206_20_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_ConvergePose56_178_9206_20_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose54_16C_9204_1F0:
    cmpi.w  #0x16c, blackBeatStepperFormationAAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose54_16C_9204_1F0_AFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationAAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationAAngle(a5)
BlackBeatStepper_ConvergePose54_16C_9204_1F0_AFormationAngleReached:
    cmpi.w  #0x1f0, BlackBeatStepperFormationAAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose54_16C_9204_1F0_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_ConvergePose54_16C_9204_1F0_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose56_1E8_9206_28:
    cmpi.w  #0x1e8, blackBeatStepperFormationBAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose56_1E8_9206_28_BFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationBAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationBAngle(a5)
BlackBeatStepper_ConvergePose56_1E8_9206_28_BFormationAngleReached:
    cmpi.w  #0x28, BlackBeatStepperFormationBAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose56_1E8_9206_28_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_ConvergePose56_1E8_9206_28_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose54_1E0_9204_1F0:
    cmpi.w  #0x1e0, blackBeatStepperFormationAAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose54_1E0_9204_1F0_AFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationAAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationAAngle(a5)
BlackBeatStepper_ConvergePose54_1E0_9204_1F0_AFormationAngleReached:
    cmpi.w  #0x1f0, BlackBeatStepperFormationAAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose54_1E0_9204_1F0_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_ConvergePose54_1E0_9204_1F0_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose56_78_9206_20:
    cmpi.w  #0x78, blackBeatStepperFormationBAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose56_78_9206_20_BFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationBAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationBAngle(a5)
BlackBeatStepper_ConvergePose56_78_9206_20_BFormationAngleReached:
    cmpi.w  #0x20, BlackBeatStepperFormationBAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose56_78_9206_20_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationBAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationBAngularStep.w
BlackBeatStepper_ConvergePose56_78_9206_20_TargetAngleReached:
    rts
BlackBeatStepper_ConvergePose54_6C_9204_1F0:
    cmpi.w  #0x6c, blackBeatStepperFormationAAngle(a5)
    beq.opt  BlackBeatStepper_ConvergePose54_6C_9204_1F0_AFormationAngleReached
    addq.w  #0x4, blackBeatStepperFormationAAngle(a5)
    andi.w  #0x1fc, blackBeatStepperFormationAAngle(a5)
BlackBeatStepper_ConvergePose54_6C_9204_1F0_AFormationAngleReached:
    cmpi.w  #0x1f0, BlackBeatStepperFormationAAngularStep.w
    beq.opt  BlackBeatStepper_ConvergePose54_6C_9204_1F0_TargetAngleReached
    addq.w  #0x2, BlackBeatStepperFormationAAngularStep.w
    andi.w  #TrigWave_OffsetMask, BlackBeatStepperFormationAAngularStep.w
BlackBeatStepper_ConvergePose54_6C_9204_1F0_TargetAngleReached:
    rts
/* No maintained caller; counter ticks every call, publish only on phase&3=0.
 * @input fixed flash counter WORD and writable mirrored palette buffers
 * @trash A0 A1 A2 D0 D7
 * @preserve A3 A4 A5 A6 D1 D2 D3 D4 D5 D6
 * @effect counter and five colors in each buffer, no direct CRAM write
 * @evidence Structural
 */
BlackBeatStepper_UpdateFlashPalette:
    addq.w  #0x1, BlackBeatStepperFlashPalettePhase.w
    move.w  BlackBeatStepperFlashPalettePhase.w, d0
    andi.w  #BbsPal_StepMask, d0
    bne.opt  BlackBeatStepper_FlashPalette_Return
    btst  #BbsPal_SignByteBit, BlackBeatStepperFlashPalettePhase.w
    bne.opt  BlackBeatStepper_FlashPalette_ResetPhase
    cmpi.w  #BbsPal_TableEnd, BlackBeatStepperFlashPalettePhase.w
    bmi.opt  BlackBeatStepper_FlashPalette_LoadFrame
BlackBeatStepper_FlashPalette_ResetPhase:
    move.w  #BbsPal_Reset, BlackBeatStepperFlashPalettePhase.w
BlackBeatStepper_FlashPalette_LoadFrame:
    move.w  BlackBeatStepperFlashPalettePhase.w, d0
    andi.w  #BbsPal_TableIdxMask, d0
    movea.l  #BlackBeatStepper_FlashPalettePointers, a0
    movea.l  (a0, d0.w), a0
    moveq  #4, d7
    movea.l  #CurrentPaletteBuffer+0x24, a1
    movea.l  #TargetPaletteBuffer+0x24, a2
BlackBeatStepper_FlashPalette_CopyWordsLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, BlackBeatStepper_FlashPalette_CopyWordsLoop
BlackBeatStepper_FlashPalette_Return:
    rts

/*
 * This helper has no maintained caller. It advances its counter each call
 * and publishes five colors every fourth call. Phase20 or WORD bit15 resets
 * to row0; the bounded rows are 0/4/8/12/16. It is not a root hit-flash path.
 * Each row is copied to both palette buffers at line1 colors2..6.
 */
BlackBeatStepper_FlashPalettePointers:
    .4byte  BlackBeatStepper_FlashPaletteFrame0
    .4byte  BlackBeatStepper_FlashPaletteFrame1
    .4byte  BlackBeatStepper_FlashPaletteFrame2
    .4byte  BlackBeatStepper_FlashPaletteFrame3
    .4byte  BlackBeatStepper_FlashPaletteFrame4
/* Five editable five-color rotations, copied to mirrored line1 colors2..6.
 * @developer_asset assets/source/palettes/standalone/black_beat_stepper_flash_frames.json $03C89E $03C8D0
 */
BlackBeatStepper_FlashPaletteFrame0:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_flash_frames.bin",0,10
BlackBeatStepper_FlashPaletteFrame1:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_flash_frames.bin",10,10
BlackBeatStepper_FlashPaletteFrame2:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_flash_frames.bin",20,10
BlackBeatStepper_FlashPaletteFrame3:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_flash_frames.bin",30,10
BlackBeatStepper_FlashPaletteFrame4:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_flash_frames.bin",40,10

/*
 * Update one frame-selected 8x8 map quadrant as four 4x4 blocks. Sources are
 * RAM map words, not sprite patterns. OLD phase0/2/4 selects a source bank
 * before direction1 decreases the phase or other directions increase it.
 * Four unchecked appends emit sixteen DMA records (256 queue bytes) sourcing
 * 128 map bytes inside the loaded background definitions. No VDP port write.
 * @input authored phase0/2/4, loaded $3000..$38A0 maps, 256 free queue bytes
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect one quadrant phase and sixteen DMA queue records/cursor
 * @evidence Confirmed
 */
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_Frame0
    cmpi.w  #0x1, d0
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_Frame1
    cmpi.w  #0x2, d0
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_Frame2
    movea.w  #(BlackBeatStepperQuadrant3TilePhase&0xFFFF), a0
    movea.w  #(BlackBeatStepperQuadrant3Direction&0xFFFF), a2
    move.w  #0xe410, d1
    move.w  #0x140, d2
    bra.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ResolvePhaseOffset
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_Frame2:
    movea.w  #(BlackBeatStepperQuadrant2TilePhase&0xFFFF), a0
    movea.w  #(BlackBeatStepperQuadrant2Direction&0xFFFF), a2
    move.w  #0xe400, d1
    move.w  #0x100, d2
    bra.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ResolvePhaseOffset
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_Frame1:
    movea.w  #(BlackBeatStepperQuadrant1TilePhase&0xFFFF), a0
    movea.w  #(BlackBeatStepperQuadrant1Direction&0xFFFF), a2
    move.w  #0xe010, d1
    move.w  #0x40, d2
    bra.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ResolvePhaseOffset
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_Frame0:
    movea.w  #(BlackBeatStepperQuadrant0TilePhase&0xFFFF), a0
    movea.w  #(BlackBeatStepperQuadrant0Direction&0xFFFF), a2
    move.w  #0xe000, d1
    moveq  #0, d2
    bra.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ResolvePhaseOffset
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ResolvePhaseOffset:
    movea.l  #BlackBeatStepper_QuadrantMapBlockSources, a1
    cmpi.w  #0x0, (a0)
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_UpdatePhaseAndDirection
    cmpi.w  #0x2, (a0)
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ApplyPhaseTwoOffset
    addi.w  #0x400, d2
    bra.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_UpdatePhaseAndDirection
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ApplyPhaseTwoOffset:
    addi.w  #0x200, d2
    bra.w  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_UpdatePhaseAndDirection
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_UpdatePhaseAndDirection:
    cmpi.w  #0x1, (a2)
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ReversePhaseStep
    cmpi.w  #0x4, (a0)
    bpl.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_QueueBlocks
    addq.w  #0x2, (a0)
    bra.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_QueueBlocks
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_ReversePhaseStep:
    cmpi.w  #0x0, (a0)
    beq.opt  BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_QueueBlocks
    subq.w  #0x2, (a0)
BlackBeatStepper_QueueAnimatedQuadrantMapBlocks_QueueBlocks:
    move.l  (a1)+, d0
    add.w  d2, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  (a1)+, d0
    add.w  d2, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addi.w  #0x1f8, d1
    move.l  (a1)+, d0
    add.w  d2, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    move.l  (a1)+, d0
    add.w  d2, d0
    jmp  VdpDmaQueue_Append4x4Block.l

/*
 * Four contiguous 32-byte map blocks within the shared definitions at $3000.
 * Quadrant offsets 0/$40/$100/$140 and bank offsets 0/$200/$400 are added
 * to these RAM pointers. The highest read ends at $3700, within $3000..$38A0.
 */
BlackBeatStepper_QuadrantMapBlockSources:
    .4byte  0xFFFF3100
    .4byte  0xFFFF3120
    .4byte  0xFFFF3180
    .4byte  0xFFFF31A0

/*
 * Dispatch field $5A to update the DFA0 companion's animation word while the
 * hit-flash timer is negative. Nonnegative flash overrides the tile and pauses
 * the pose timer. TimedPose tests before decrement: seed24 changes on call26.
 * @input A5.l root, aligned companion phase0..24; fixed center record
 * @trash A0 A1 D0
 * @preserve A2 A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect companion tile attributes and timed-pose WORD; no motion integration
 * @evidence Confirmed
 */
BlackBeatStepper_UpdateCompanionAnimation:
    movea.w  #BlackBeatStepperFormationACenterRecord, a1
    tst.w  BlackBeatStepperHitFlashTimer.w
    bpl.w  BlackBeatStepper_UpdateCompanionAnimation_DefaultFrame
    move.w  SceneFrameCounter.w, d0
    movea.w  blackBeatStepperCompanionAnimation(a5), a0
    movea.l  BlackBeatStepper_CompanionAnimationPhaseTable(pc, a0.w), a0
    jmp  (a0)

BlackBeatStepper_CompanionAnimationPhaseTable:
    .4byte  BlackBeatStepper_CompanionAnimation_SelectMappedTileFrame /* state $00 */
    .4byte  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairA /* state $04 */
    .4byte  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairB /* state $08 */
    .4byte  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairC /* state $0C */
    .4byte  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairD /* state $10 */
    .4byte  BlackBeatStepper_CompanionAnimation_SelectTimedTileFrame /* state $14 */
    .4byte  BlackBeatStepper_CompanionAnimation_SelectBit2TilePair /* state $18 */

BlackBeatStepper_CompanionAnimation_SelectMappedTileFrame:
    movea.l  #BlackBeatStepper_CompanionAnimationFrameMappings, a0
    andi.w  #0x18, d0
    asr.w  #0x2, d0
    move.w  (a0, d0.w), recTileAttributes(a1)
    rts

/*
 * Animation words written to $0E of the companion in a1, selected by
 * bits 3-4 of d0.  They sit between state $00 and state $04 of the
 * table at $03C9DA, so only the reference site distinguishes them
 * from the fallthrough a linear decode sees.
 */
BlackBeatStepper_CompanionAnimationFrameMappings:
    .2byte  0xC3A8
    .2byte  0xC390
    .2byte  0xC3A8
    .2byte  0xCB90

BlackBeatStepper_CompanionAnimation_SelectBit4TilePairA:
    btst  #0x4, d0
    bne.opt  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairA_AlternateFrame
    move.w  #0x3D8|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairA_AlternateFrame:
    move.w  #0x3D8|VDP_TilePriority|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairB:
    btst  #0x4, d0
    bne.opt  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairB_AlternateFrame
    move.w  #0x3C0|VDP_TilePriority|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairB_AlternateFrame:
    move.w  #0x3CC|VDP_TilePriority|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairC:
    btst  #0x4, d0
    bne.opt  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairC_AlternateFrame
    move.w  #0x3B4|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairC_AlternateFrame:
    move.w  #0x3B4|VDP_TilePriority|VDP_TilePalette2|VDP_TileHFlip, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairD:
    btst  #0x4, d0
    bne.opt  BlackBeatStepper_CompanionAnimation_SelectBit4TilePairD_AlternateFrame
    move.w  #0x3C0|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit4TilePairD_AlternateFrame:
    move.w  #0x3CC|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectTimedTileFrame:
    move.w  BlackBeatStepperCompanionAnimationTimer.w, d0
    bmi.opt  BlackBeatStepper_CompanionAnimation_SelectTimedTileFrame_TimerExpired
    subq.w  #0x1, BlackBeatStepperCompanionAnimationTimer.w
    bne.w  BlackBeatStepper_CompanionAnimation_SelectTimedTileFrame_Standard
BlackBeatStepper_CompanionAnimation_SelectTimedTileFrame_Standard:
    move.w  #0x3E4|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectTimedTileFrame_TimerExpired:
    move.w  #0x3F0|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit2TilePair:
    btst  #0x2, d0
    bne.opt  BlackBeatStepper_CompanionAnimation_SelectBit2TilePair_AlternateFrame
    move.w  #0x39C|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_CompanionAnimation_SelectBit2TilePair_AlternateFrame:
    move.w  #0x3A8|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
BlackBeatStepper_UpdateCompanionAnimation_DefaultFrame:
    move.w  #0x39C|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a1)
    rts
/*
 * @input A0 current-palette WORD address in sign-extended work RAM
 * @input D0.w accent color
 * @output A1 sign-extended A0.w plus PaletteBuffer_TargetMirrorOffset
 * @preserve D0-D7 A0 A2-A6
 * @effect one WORD at A0 and its target-palette mirror; frame bit 1 selects $0222
 * @note A2 remains the caller's writer callback; upper SR/X unchanged.
 *       NZVC from final MOVE: supplied color, or $0 on the $0222 path.
 */
BlackBeatStepper_WriteFlashingPaletteWordPair:
    movea.w  a0, a1
    adda.w  #PaletteBuffer_TargetMirrorOffset, a1
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  BlackBeatStepper_WriteFlashingPaletteWordPair_DimmedFrame
    move.w  d0, (a0)
    move.w  d0, (a1)
    rts
BlackBeatStepper_WriteFlashingPaletteWordPair_DimmedFrame:
    move.w  #0x222, (a0)
    move.w  #0x222, (a1)
    rts
/*
 * @input A0 current-palette WORD address in sign-extended work RAM
 * @input D0.w accent color
 * @output A1 sign-extended A0.w plus PaletteBuffer_TargetMirrorOffset
 * @preserve D0-D7 A0 A2-A6
 * @effect copy D0.w to A0 and its target-palette mirror; no queue or port write
 * @note A2 remains the caller's writer callback; upper SR/X unchanged.
 *       Final NZVC from the color MOVE, not from address addition.
 */
BlackBeatStepper_WritePaletteWordPair:
    movea.w  a0, a1
    adda.w  #PaletteBuffer_TargetMirrorOffset, a1
    move.w  d0, (a0)
    move.w  d0, (a1)
    rts

/*
 * Sixteen entries move the two formation anchors around the arena. The high
 * word packs half of each even position: high byte *2 becomes X and low byte
 * *2 becomes Y after the signed shifts are masked to nine bits. Low word:
 *
 *   bits 2-7   direct movement-state identifier
 *   bit 8      animate the paired angular sweep during the weapon phase
 *   bits 9-11  weapon pattern (red, green, blue, yellow)
 *   bits 12-15 attack lane; also selects companion phase4/8/12/16
 *
 * The four lanes are consecutive quarters of the loop. Comments show the
 * decoded position, movement state, and weapon selected after the movement.
 */
BlackBeatStepper_AttackScript:
    BlackBeatStepperStep 0x186,0x144,BlackBeatStepperPhase_FormationPhaseD_InterpolateFormationAAnchorAndAngles,BlackBeatStepperWeapon_BlueCracker,0,0
    BlackBeatStepperStep 0x142,0x144,BlackBeatStepperPhase_FormationPhaseA_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_GreenCutter,0,1
    BlackBeatStepperStep 0xfe,0x144,BlackBeatStepperPhase_FormationPhaseA_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_YellowLaser,0,1
    BlackBeatStepperStep 0xba,0x144,BlackBeatStepperPhase_FormationPhaseA_CollapseFormationARadius,BlackBeatStepperWeapon_RedFireball,0,1
    BlackBeatStepperStep 0x9c,0x134,BlackBeatStepperPhase_FormationPhaseA_InterpolateFormationAAnchorAndAngles,BlackBeatStepperWeapon_BlueCracker,1,0
    BlackBeatStepperStep 0x9c,0x10e,BlackBeatStepperPhase_FormationPhaseB_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_GreenCutter,1,1
    BlackBeatStepperStep 0x9c,0xe8,BlackBeatStepperPhase_FormationPhaseB_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_YellowLaser,1,1
    BlackBeatStepperStep 0x9c,0xc2,BlackBeatStepperPhase_FormationPhaseB_CollapseFormationARadius,BlackBeatStepperWeapon_RedFireball,1,1
    BlackBeatStepperStep 0xba,0xb4,BlackBeatStepperPhase_FormationPhaseB_InterpolateFormationAAnchorAndAngles,BlackBeatStepperWeapon_BlueCracker,2,0
    BlackBeatStepperStep 0xfe,0xb4,BlackBeatStepperPhase_FormationPhaseC_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_GreenCutter,2,1
    BlackBeatStepperStep 0x142,0xb4,BlackBeatStepperPhase_FormationPhaseC_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_YellowLaser,2,1
    BlackBeatStepperStep 0x186,0xb4,BlackBeatStepperPhase_FormationPhaseC_CollapseFormationARadius,BlackBeatStepperWeapon_RedFireball,2,1
    BlackBeatStepperStep 0x1a4,0xc2,BlackBeatStepperPhase_FormationPhaseC_InterpolateFormationAAnchorAndAngles,BlackBeatStepperWeapon_BlueCracker,3,0
    BlackBeatStepperStep 0x1a4,0xe8,BlackBeatStepperPhase_FormationPhaseD_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_GreenCutter,3,1
    BlackBeatStepperStep 0x1a4,0x10e,BlackBeatStepperPhase_FormationPhaseD_PrepareAnchorAAngleSweep,BlackBeatStepperWeapon_YellowLaser,3,1
    BlackBeatStepperStep 0x1a4,0x134,BlackBeatStepperPhase_FormationPhaseD_CollapseFormationARadius,BlackBeatStepperWeapon_RedFireball,3,1
BlackBeatStepper_HorizontalAnchorFrames:
    SingleSpriteFrame 0x0370,0x0D00,-16,-8
    SingleSpriteFrame 0x0364,0x0E00,-16,-12
BlackBeatStepper_VerticalAnchorFrames:
    SingleSpriteFrame 0x0384,0x0700,-8,-16
    SingleSpriteFrame 0x0378,0x0B00,-12,-16

/*
 * Red Fireball follows the arena perimeter from one of four script lanes.
 * Acceleration/carry gates alternate with four counted turns: seed3 ends on
 * the fourth qualifying corner, not after three circuits. The entry point
 * tests retained delay before phase zero; positive delay hides render/control
 * and pauses dispatch. Sound/shake still run. Retirement converts THIS record
 * to a radial appearance; ordinary counted turns allocate a separate effect.
 * @input A5.l Red Fireball weapon, even lane offset 0/2/4/6 and valid phase
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * Fractions/initial motion/priority and unrelated fields remain retained.
 * Scheduler owns position integration; WORD N gates retain wrap. SP balanced,
 * CCR internal; sound/shake and pool RAM writes only, no direct hardware.
 * @effect advances perimeter flight, turn effects, sound cadence, or retirement
 * @evidence Confirmed
 */
BlackBeatStepperRedFireball_Update:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  BlackBeatStepperRedFireball_PlaySoundCadence
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
BlackBeatStepperRedFireball_PlaySoundCadence:
    move.w  #0x2, ScreenShakeXCountdown.w
    move.w  #0x2, ScreenShakeYCountdown.w
    cmpi.w  #0x0, blackBeatStepperRedEntryDelay(a5)
    beq.opt  BlackBeatStepperRedFireball_AdvanceFlightPhaseWhenTimerExpires
    bmi.opt  BlackBeatStepperRedFireball_AdvanceFlightPhaseWhenTimerExpires
    subq.w  #0x1, blackBeatStepperRedEntryDelay(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    rts
BlackBeatStepperRedFireball_AdvanceFlightPhaseWhenTimerExpires:
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    movea.w  blackBeatStepperWeaponState(a5), a0
    movea.l  BlackBeatStepperRedFireball_FlightPhaseTable(pc, a0.w), a0
    jmp  (a0)

BlackBeatStepperRedFireball_FlightPhaseTable:
    .4byte  BlackBeatStepperRedFireball_Initialize /* state $00 */
    .4byte  BlackBeatStepperRedFireball_ClimbFromLowerLeft /* state $04 */
    .4byte  BlackBeatStepperRedFireball_CrossUpperLaneLeft /* state $08 */
    .4byte  BlackBeatStepperRedFireball_CrossUpperLaneRight /* state $0C */
    .4byte  BlackBeatStepperRedFireball_ClimbFromUpperRight /* state $10 */
    .4byte  BlackBeatStepperRedFireball_DescendFromUpperRight /* state $14 */
    .4byte  BlackBeatStepperRedFireball_CrossLowerLaneRight /* state $18 */
    .4byte  BlackBeatStepperRedFireball_CrossLowerLaneLeft /* state $1C */
    .4byte  BlackBeatStepperRedFireball_DescendFromLowerLeft /* state $20 */

BlackBeatStepperRedFireball_Initialize:
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    move.w  #0x3, blackBeatStepperRedTurnBudget(a5)
    move.w  #0x20, blackBeatStepperRedEntryDelay(a5)
    movea.l  #BlackBeatStepperRedFireball_EntryPhaseByLane, a0
    movea.l  #BlackBeatStepperRedFireball_SpawnXByLane, a1
    movea.l  #BlackBeatStepperRedFireball_SpawnYByLane, a2
    move.w  blackBeatStepperWeaponLane(a5), d0
    move.w  (a0, d0.w), blackBeatStepperWeaponState(a5)
    move.w  (a1, d0.w), recScreenX(a5)
    move.w  (a2, d0.w), recScreenY(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x3, recDamage(a5)
    bra.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity

/*
 * Three parallel tables indexed by $48: the state written to $04 and
 * the X and Y written to $10 and $14.
 */
BlackBeatStepperRedFireball_EntryPhaseByLane:
    .2byte  BlackBeatStepperRedFireballPhase_ClimbFromLowerLeft
    .2byte  BlackBeatStepperRedFireballPhase_CrossUpperLaneRight
    .2byte  BlackBeatStepperRedFireballPhase_DescendFromUpperRight
    .2byte  BlackBeatStepperRedFireballPhase_CrossLowerLaneLeft
BlackBeatStepperRedFireball_SpawnXByLane:
    .2byte  0x00BA
    .2byte  0x0084
    .2byte  0x0186
    .2byte  0x01BC
BlackBeatStepperRedFireball_SpawnYByLane:
    .2byte  0x015C
    .2byte  0x00C3
    .2byte  0x009C
    .2byte  0x0135

BlackBeatStepperRedFireball_ClimbFromLowerLeft:
    subi.l  #0x1000, recMotionY(a5)
    cmpi.w  #0xc3, recScreenY(a5)
    bpl.opt  BlackBeatStepperRedFireball_ClimbFromLowerLeft_Tail
    move.w  #0xc3, recScreenY(a5)
    move.l  recMotionY(a5), recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
BlackBeatStepperRedFireball_ClimbFromLowerLeft_Tail:
    bra.w  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_CrossUpperLaneLeft:
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  BlackBeatStepperRedFireball_CrossUpperLaneLeft_Tail
    subq.w  #0x1, blackBeatStepperRedTurnBudget(a5)
    bmi.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    move.l  #0x0, recMotionX(a5)
    bra.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity
BlackBeatStepperRedFireball_CrossUpperLaneLeft_Tail:
    bra.w  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_CrossUpperLaneRight:
    addi.l  #0x1000, recMotionX(a5)
    cmpi.w  #0x186, recScreenX(a5)
    bmi.opt  BlackBeatStepperRedFireball_CrossUpperLaneRight_Tail
    move.w  #0x186, recScreenX(a5)
    move.l  recMotionX(a5), recMotionY(a5)
    eori.l  #0xffffffff, recMotionY(a5)
    addq.l  #0x1, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
BlackBeatStepperRedFireball_CrossUpperLaneRight_Tail:
    bra.w  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_ClimbFromUpperRight:
    cmpi.w  #0x98, recScreenY(a5)
    bpl.opt  BlackBeatStepperRedFireball_ClimbFromUpperRight_Tail
    subq.w  #0x1, blackBeatStepperRedTurnBudget(a5)
    bmi.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    move.l  #0x0, recMotionY(a5)
    bra.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity
BlackBeatStepperRedFireball_ClimbFromUpperRight_Tail:
    bra.w  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_DescendFromUpperRight:
    addi.l  #0x1000, recMotionY(a5)
    cmpi.w  #0x135, recScreenY(a5)
    bmi.opt  BlackBeatStepperRedFireball_DescendFromUpperRight_Tail
    move.w  #0x135, recScreenY(a5)
    move.l  recMotionY(a5), recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
BlackBeatStepperRedFireball_DescendFromUpperRight_Tail:
    bra.opt  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_CrossLowerLaneRight:
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  BlackBeatStepperRedFireball_CrossLowerLaneRight_Tail
    subq.w  #0x1, blackBeatStepperRedTurnBudget(a5)
    bmi.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    move.l  #0x0, recMotionX(a5)
    bra.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity
BlackBeatStepperRedFireball_CrossLowerLaneRight_Tail:
    bra.opt  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_CrossLowerLaneLeft:
    subi.l  #0x1000, recMotionX(a5)
    cmpi.w  #0xba, recScreenX(a5)
    bpl.opt  BlackBeatStepperRedFireball_CrossLowerLaneLeft_Tail
    move.w  #0xba, recScreenX(a5)
    move.l  recMotionX(a5), recMotionY(a5)
    eori.l  #0xffffffff, recMotionY(a5)
    addq.l  #0x1, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
BlackBeatStepperRedFireball_CrossLowerLaneLeft_Tail:
    bra.opt  SharedAlternatingWeaponAppearance_Update
BlackBeatStepperRedFireball_DescendFromLowerLeft:
    cmpi.w  #0x150, recScreenY(a5)
    bmi.opt  BlackBeatStepperRedFireball_DescendFromLowerLeft_Tail
    subq.w  #0x1, blackBeatStepperRedTurnBudget(a5)
    bmi.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    move.w  #BlackBeatStepperRedFireballPhase_ClimbFromLowerLeft, blackBeatStepperWeaponState(a5)
    move.l  #0x0, recMotionY(a5)
    bra.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity
BlackBeatStepperRedFireball_DescendFromLowerLeft_Tail:
    bra.w  SharedAlternatingWeaponAppearance_Update
/*
 * Shared renderer tail used by Red Fireball and selectors $0390/$0394.
 * Select one of four tile/flip words from frame bits 1/2 and alternate the
 * render-priority bucket 0/$B0 from bit 1; the table fixes palette 0 and
 * hardware priority rather than retaining the record's old attributes.
 * @input A5 object record
 * @trash D0 A0
 * @effect updates tile attributes +$0E and render-priority bucket +$20 only
 * @evidence Confirmed
 */
SharedAlternatingWeaponAppearance_Update:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x6, d0
    movea.l  #BlackBeatStepperRedFireball_AnimationByFrame, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  BlackBeatStepper_SetAlternatingRenderPriority
    move.b  #0x0, recRenderPriorityBucket(a5)
    rts
BlackBeatStepper_SetAlternatingRenderPriority:
    move.b  #0xb0, recRenderPriorityBucket(a5)
    rts

/*
 * The animation word written to $0E; the pair at $03CDB2 is the
 * variant taken when bit 1 of SceneFrameCounter_LowByte is set.
 */
BlackBeatStepperRedFireball_AnimationByFrame:
    .2byte  0x8572
    .2byte  0x857B
    .2byte  0x9572
    .2byte  0x957B

/*
 * Green Cutter advances to the next authored corner after route selection.
 * Seed3 permits three continuing arrivals; the fourth arrival retires it.
 * Select-next-corner emits before motion; the final arrival attempts an effect
 * after setting retire control. Arrival accepts raw integer delta [-5,+4] on
 * BOTH axes, retaining fraction words when integer XY is snapped to the corner.
 * @input A5.l Green Cutter, even lane offset and valid phase
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * Trig Q14 samples shifted left4 supply full 16.16 motion, no RNG advance.
 * Partial birth retains motion/fractions/priority. SP balanced; CCR internal;
 * sound/shake/pool effects, no direct hardware. WORD N keeps its native wrap.
 * @effect advances the corner route, turn effects, sound cadence, or retirement
 * @evidence Confirmed
 */
BlackBeatStepperGreenCutter_Update:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  BlackBeatStepperGreenCutter_PlaySoundCadence
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
BlackBeatStepperGreenCutter_PlaySoundCadence:
    movea.w  blackBeatStepperWeaponState(a5), a0
    movea.l  BlackBeatStepperGreenCutter_CornerTraversalPhaseTable(pc, a0.w), a0
    jmp  (a0)

BlackBeatStepperGreenCutter_CornerTraversalPhaseTable:
    .4byte  BlackBeatStepperGreenCutter_Initialize /* state $00 */
    .4byte  BlackBeatStepperGreenCutter_SelectNextCorner /* state $04 */
    .4byte  BlackBeatStepperGreenCutter_TravelToCorner /* state $08 */

BlackBeatStepperGreenCutter_Initialize:
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x38F|VDP_TilePriority, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    move.w  #0x3, blackBeatStepperGreenArrivalBudget(a5)
    movea.l  #BlackBeatStepperGreenCutter_CornerX, a1
    movea.l  #BlackBeatStepperGreenCutter_CornerY, a2
    move.w  blackBeatStepperWeaponLane(a5), d0
    move.w  (a1, d0.w), recScreenX(a5)
    move.w  (a2, d0.w), recScreenY(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-4, 4, -4, 4), recSecondaryBoundsLocalTop(a5)
    move.w  #0x2, recDamage(a5)
    rts

/*
 * Positions written to $10 and $14, indexed by $48.
 */
BlackBeatStepperGreenCutter_CornerX:
    .2byte  0x0142
    .2byte  0x0094
    .2byte  0x00FE
    .2byte  0x01AC
BlackBeatStepperGreenCutter_CornerY:
    .2byte  0x014C
    .2byte  0x010F
    .2byte  0x00AC
    .2byte  0x00E9

BlackBeatStepperGreenCutter_SelectNextCorner:
    move.w  #0x2, ScreenShakeXCountdown.w
    move.w  #0x2, ScreenShakeYCountdown.w
    bsr.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    movea.l  #BlackBeatStepperGreenCutter_CornerX, a1
    movea.l  #BlackBeatStepperGreenCutter_CornerY, a2
    addq.w  #0x2, blackBeatStepperWeaponLane(a5)
    andi.w  #BlackBeatStepperLane_Mask, blackBeatStepperWeaponLane(a5)
    move.w  blackBeatStepperWeaponLane(a5), d2
    move.w  (a1, d2.w), d0
    move.w  (a2, d2.w), d1
    move.w  d0, blackBeatStepperWeaponTargetX(a5)
    move.w  d1, blackBeatStepperWeaponTargetY(a5)
    sub.w  recScreenX(a5), d0
    sub.w  recScreenY(a5), d1
    jsr  Angle_FromDeltaXY.l
    asr.w  #0x7, d2
    andi.w  #TrigWave_OffsetMask, d2
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d2.w), d0
    move.w  (a1, d2.w), d1
    ext.l  d0
    ext.l  d1
    asl.l  #0x4, d0
    asl.l  #0x4, d1
    move.l  d0, recMotionY(a5)
    move.l  d1, recMotionX(a5)
    rts
BlackBeatStepperGreenCutter_TravelToCorner:
    move.w  recScreenX(a5), d0
    sub.w  blackBeatStepperWeaponTargetX(a5), d0
    bmi.opt  BlackBeatStepperGreenCutter_XDeltaNegative
    cmpi.w  #0x5, d0
    bpl.opt  BlackBeatStepperGreenCutter_TravelTail
    bra.opt  BlackBeatStepperGreenCutter_CheckYDelta
BlackBeatStepperGreenCutter_XDeltaNegative:
    cmpi.w  #0xfffb, d0
    bmi.opt  BlackBeatStepperGreenCutter_TravelTail
BlackBeatStepperGreenCutter_CheckYDelta:
    move.w  recScreenY(a5), d0
    sub.w  blackBeatStepperWeaponTargetY(a5), d0
    bmi.opt  BlackBeatStepperGreenCutter_YDeltaNegative
    cmpi.w  #0x5, d0
    bmi.opt  BlackBeatStepperGreenCutter_AtTarget
    rts
BlackBeatStepperGreenCutter_YDeltaNegative:
    cmpi.w  #0xfffb, d0
    bmi.opt  BlackBeatStepperGreenCutter_TravelTail
BlackBeatStepperGreenCutter_AtTarget:
    subq.w  #0x1, blackBeatStepperGreenArrivalBudget(a5)
    bpl.opt  BlackBeatStepperGreenCutter_ContinueTravelCycle
    move.w  #RecControl_Retire, recRenderState(a5)
    bra.w  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity
BlackBeatStepperGreenCutter_ContinueTravelCycle:
    subq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  blackBeatStepperWeaponTargetX(a5), recScreenX(a5)
    move.w  blackBeatStepperWeaponTargetY(a5), recScreenY(a5)
BlackBeatStepperGreenCutter_TravelTail:
    rts

/*
 * Yellow Laser creates four stationary emitters. Entry seed64 delays
 * dispatch for 65 update calls. Fire seed32 decrements first:
 * attempts at 28/24/.../0 (eight), then retires on call33. Failure consumes
 * that attempt. Sound uses GLOBAL frame&3, not the local fire timer.
 * Lane chooses emitter position and bolt INTEGER velocity, not XY offsets.
 * @input A5.l Yellow Laser emitter, even lane offset and valid phase
 * @trash A0 A1 A2 D0 D6
 * @preserve A3 A4 A5 A6 D1 D2 D3 D4 D5 D7
 * Neither emitter motion/render/priority nor child fractions/phase are cleared.
 * Bolt birth writes selector, integer XY, damage, membership, both INTEGER
 * motion words, descriptor/control/bounds; a nonzero stale motion fraction
 * survives even on the axis whose integer seed is zero. SP balanced, CCR
 * internal; queue/pool effects only, no direct VDP/DMA.
 * @effect advances emitter setup, delay, cardinal-bolt firing, or retirement
 * @evidence Confirmed
 */
BlackBeatStepperYellowLaserEmitter_Update:
    movea.w  blackBeatStepperWeaponState(a5), a0
    movea.l  BlackBeatStepperYellowLaserEmitter_FiringPhaseTable(pc, a0.w), a0
    jmp  (a0)

BlackBeatStepperYellowLaserEmitter_FiringPhaseTable:
    .4byte  BlackBeatStepperYellowLaserEmitter_Initialize /* state $00 */
    .4byte  BlackBeatStepperYellowLaserEmitter_Wait /* state $04 */
    .4byte  BlackBeatStepperYellowLaserEmitter_Fire /* state $08 */

BlackBeatStepperYellowLaserEmitter_Initialize:
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    movea.l  #BlackBeatStepperYellowLaserEmitter_XByLane, a0
    movea.l  #BlackBeatStepperYellowLaserEmitter_YByLane, a1
    move.w  blackBeatStepperWeaponLane(a5), d0
    move.w  (a0, d0.w), recScreenX(a5)
    move.w  (a1, d0.w), recScreenY(a5)
    move.w  #0x40, blackBeatStepperLaserEntryDelay(a5)
    move.w  #0x20, blackBeatStepperLaserFireTimer(a5)
    rts

/*
 * Positions written to $10 and $14, indexed by $48.
 */
BlackBeatStepperYellowLaserEmitter_XByLane:
    .2byte  0x00FE
    .2byte  0x0088
    .2byte  0x0142
    .2byte  0x01B8
BlackBeatStepperYellowLaserEmitter_YByLane:
    .2byte  0x0158
    .2byte  0x00E9
    .2byte  0x00A0
    .2byte  0x010F

BlackBeatStepperYellowLaserEmitter_Wait:
    subq.w  #0x1, blackBeatStepperLaserEntryDelay(a5)
    bpl.opt  BlackBeatStepperYellowLaserEmitter_ReturnFromDelay
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
BlackBeatStepperYellowLaserEmitter_ReturnFromDelay:
    rts
BlackBeatStepperYellowLaserEmitter_Fire:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  BlackBeatStepperYellowLaserEmitter_PlaySoundCadence
    move.b  #0xb6, d0
    jsr  SoundCommandQueue_Enqueue.l
BlackBeatStepperYellowLaserEmitter_PlaySoundCadence:
    subq.w  #0x1, blackBeatStepperLaserFireTimer(a5)
    bpl.opt  BlackBeatStepperYellowLaserEmitter_FireTimerActive
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
BlackBeatStepperYellowLaserEmitter_FireTimerActive:
    move.w  blackBeatStepperLaserFireTimer(a5), d0
    andi.w  #0x3, d0
    bne.w  BlackBeatStepperYellowLaserEmitter_FireTail
    movea.l  #BlackBeatStepperYellowLaserBolt_IntegerMotionXByLane, a1
    movea.l  #BlackBeatStepperYellowLaserBolt_IntegerMotionYByLane, a2
    move.w  blackBeatStepperWeaponLane(a5), d6
    jsr  FindFreeRecord_D400.l
    bne.opt  BlackBeatStepperYellowLaserEmitter_FireTail
    move.w  #ObjectSelector_BlackBeatStepperYellowLaserBolt, recType(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.w  #0x2, recDamage(a0)
    move.w  (a1, d6.w), recMotionX(a0)
    move.w  (a2, d6.w), recMotionY(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    btst  #BlackBeatStepperLane_HorizontalBit, blackBeatStepperWeaponLaneLowByte(a5)
    beq.opt  BlackBeatStepperYellowLaserEmitter_ApplyVerticalBoltAttributes
    move.w  #0x48A|VDP_TilePriority, recTileAttributes(a0)
    move.w  #SingleSprite_Size24x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-10, -2), recSingleSpriteOffsets(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX, recRenderState(a0)
    move.l  #RecBounds(-1, 1, -8, 8), recSecondaryBoundsLocalTop(a0)
    rts
BlackBeatStepperYellowLaserEmitter_ApplyVerticalBoltAttributes:
    move.w  #0x4AB|VDP_TilePriority, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x24, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-2, -10), recSingleSpriteOffsets(a0)
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionY, recRenderState(a0)
    move.l  #RecBounds(-8, 8, -1, 1), recSecondaryBoundsLocalTop(a0)
BlackBeatStepperYellowLaserEmitter_FireTail:
    rts

/* Four signed INTEGER velocity seeds. MOVE.W writes the high words of full
 * 16.16 motion; neither fractional word is assigned by the partial constructor. */
BlackBeatStepperYellowLaserBolt_IntegerMotionXByLane:
    .2byte  0x0000
    .2byte  0x0008
    .2byte  0x0000
    .2byte  0xFFF8
BlackBeatStepperYellowLaserBolt_IntegerMotionYByLane:
    .2byte  0xFFF8
    .2byte  0x0000
    .2byte  0x0008
    .2byte  0x0000

/* Retire a Yellow Laser bolt after it leaves the arena rectangle.
 * @input A5.l Yellow Laser bolt with scheduler-integrated position/motion
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * X-motion fraction is ignored when selecting the axis; integer X zero selects Y.
 * Negative axes retire strictly below left/top; nonnegative axes at/after
 * right/bottom. Retirement CONVERTS in place to $0100/0565F6, with new radial
 * motion; no retirement bit or sound. SP balanced; CCR internal, WORD N wraps.
 * @effect retires the bolt when its directed axis crosses the arena boundary
 * @evidence Confirmed
 */
BlackBeatStepperYellowLaserBolt_Update:
    move.w  recMotionX(a5), d0
    beq.opt  BlackBeatStepperYellowLaserBolt_VerticalDirectionDispatch
    btst  #0x7, recMotionX(a5)
    beq.opt  BlackBeatStepperYellowLaserBolt_PositiveHorizontalBounds
    cmpi.w  #0xa0, recScreenX(a5)
    bmi.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    rts
BlackBeatStepperYellowLaserBolt_PositiveHorizontalBounds:
    cmpi.w  #0x1a0, recScreenX(a5)
    bpl.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    rts
BlackBeatStepperYellowLaserBolt_VerticalDirectionDispatch:
    btst  #0x7, recMotionY(a5)
    beq.opt  BlackBeatStepperYellowLaserBolt_PositiveVerticalBounds
    cmpi.w  #0xc0, recScreenY(a5)
    bmi.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    rts
BlackBeatStepperYellowLaserBolt_PositiveVerticalBounds:
    cmpi.w  #0x140, recScreenY(a5)
    bpl.w  BlackBeatStepperWeapon_ConvertToRadialEffect
    rts

/*
 * Blue Cracker creates four lane records but suppresses the record matching
 * the current script lane. Active lanes install one motion axis only.
 * Seed64 enables membership $10 on decrement-to-zero, then explodes on the
 * following call (65). Earlier membership is retained, not explicitly off.
 * Explosion sets retire control and CE before an up-to-eight partial burst;
 * first allocation failure stops the loop without retry or rollback.
 * @input A5.l Blue Cracker, even lane offset and excluded lane from root
 * @trash A0 A1 A2 D0 D1 D2 D3 D7
 * @preserve A3 A4 A5 A6 D4 D5 D6
 * Fragment Q14 samples <<3 supply full motion at angle offsets $00..$1C0.
 * Active birth retains other-axis motion, fractions, membership and priority;
 * suppressed lane sets only retire control. SP balanced; CCR internal,
 * no direct hardware write. Sound/fragment capacity do not undo retirement.
 * @effect advances lane setup, damaging countdown, radial burst, or retirement
 * @evidence Confirmed
 */
BlackBeatStepperBlueCracker_Update:
    movea.w  blackBeatStepperWeaponState(a5), a0
    movea.l  BlackBeatStepperBlueCracker_DetonationPhaseTable(pc, a0.w), a0
    jmp  (a0)

BlackBeatStepperBlueCracker_DetonationPhaseTable:
    .4byte  BlackBeatStepperBlueCracker_Initialize /* state $00 */
    .4byte  BlackBeatStepperBlueCracker_CountDownAndExplode /* state $04 */

BlackBeatStepperBlueCracker_Initialize:
    move.w  blackBeatStepperWeaponLane(a5), d0
    cmp.w  blackBeatStepperExcludedWeaponLane(a5), d0
    bne.opt  BlackBeatStepperBlueCracker_InitializeActiveLane
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
BlackBeatStepperBlueCracker_InitializeActiveLane:
    addq.w  #BlackBeatStepperWeaponPhase_Stride, blackBeatStepperWeaponState(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.w  #0x5BC|VDP_TilePriority, recTileAttributes(a5)
    move.l  #RecBounds(-48, 48, -48, 48), recSecondaryBoundsLocalTop(a5)
    move.w  #0x12, recDamage(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    movea.l  #BlackBeatStepperBlueCracker_XByLane, a0
    movea.l  #BlackBeatStepperBlueCracker_YByLane, a1
    move.w  (a0, d0.w), recScreenX(a5)
    move.w  (a1, d0.w), recScreenY(a5)
    move.w  #0x40, blackBeatStepperCrackerFuseTimer(a5)
    btst  #BlackBeatStepperLane_HorizontalBit, blackBeatStepperWeaponLaneLowByte(a5)
    bne.opt  BlackBeatStepperBlueCracker_SelectHorizontalMotion
    btst  #BlackBeatStepperLane_OppositeSideBit, blackBeatStepperWeaponLaneLowByte(a5)
    bne.opt  BlackBeatStepperBlueCracker_SetPositiveVerticalMotion
    move.l  #-0xc000, recMotionY(a5)
    rts
BlackBeatStepperBlueCracker_SetPositiveVerticalMotion:
    move.l  #0xc000, recMotionY(a5)
    rts
BlackBeatStepperBlueCracker_SelectHorizontalMotion:
    btst  #BlackBeatStepperLane_OppositeSideBit, blackBeatStepperWeaponLaneLowByte(a5)
    bne.opt  BlackBeatStepperBlueCracker_SetNegativeHorizontalMotion
    move.l  #0xc000, recMotionX(a5)
    rts
BlackBeatStepperBlueCracker_SetNegativeHorizontalMotion:
    move.l  #-0xc000, recMotionX(a5)
    rts

/*
 * Positions written to $10 and $14.
 */
BlackBeatStepperBlueCracker_XByLane:
    .2byte  0x0186
    .2byte  0x008C
    .2byte  0x00BA
    .2byte  0x01B4
BlackBeatStepperBlueCracker_YByLane:
    .2byte  0x0154
    .2byte  0x0135
    .2byte  0x00A4
    .2byte  0x00C3

BlackBeatStepperBlueCracker_CountDownAndExplode:
    subq.w  #0x1, blackBeatStepperCrackerFuseTimer(a5)
    bne.opt  BlackBeatStepperBlueCracker_CheckFuseUnderflow
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
BlackBeatStepperBlueCracker_CheckFuseUnderflow:
    bpl.opt  BlackBeatStepperBlueCracker_ExplosionTail
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x10, ScreenShakeYCountdown.w
    move.w  #RecControl_Retire, recRenderState(a5)
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    moveq  #0, d1
    moveq  #7, d7
BlackBeatStepperBlueCracker_SpawnRadialFragments:
    jsr  FindFreeRecord_D400.l
    bne.opt  BlackBeatStepperBlueCracker_ExplosionTail
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, AppearanceRecord_ScriptCursor(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  (a1, d1.w), d2
    move.w  (a2, d1.w), d3
    ext.l  d2
    ext.l  d3
    asl.l  #0x3, d2
    asl.l  #0x3, d3
    move.l  d2, recMotionY(a0)
    move.l  d3, recMotionX(a0)
    addi.w  #0x40, d1
    dbra  d7, BlackBeatStepperBlueCracker_SpawnRadialFragments
BlackBeatStepperBlueCracker_ExplosionTail:
    rts
/*
 * Final detached debris for the Black Beat Stepper sequence. It emits smoke
 * around the retained tracked position, makes damped floor bounces, publishes the Dice Palace
 * scene-completion byte on landing, then requests the normal stage-clear path
 * after a fixed delay. The exact visible machine part remains Structural.
 * This is the terminal board-cell exit, not an ordinary encounter return:
 * neither the boss nor this child commits a board slot. The $C0 WORD delay
 * requests global clear on decrement 193; the scene latch is published first.
 * @input A5.l detached stage-clear debris record at DE80
 * @trash D0 D1 D2 A0
 * @effect publishes DicePalaceCompletionSignal and later StageClearRequestFlags.7
 * Smoke attempts use the retained tracked position once per eight frame words;
 * allocation/sound-queue exhaustion does not undo completion. No port/DMA write.
 * Other GP preserved, SP balanced, CCR internal; nonzero phases run the delay.
 * @evidence Confirmed
 */
BlackBeatStepperStageClearDebris_Update:
    bsr.w  ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition
    tst.w  blackBeatStepperStageClearDebrisState(a5)
    bne.opt  BlackBeatStepperStageClearDebris_DelayBeforeGlobalClear
    addi.l  #0x2000, recMotionY(a5)
    btst  #0x7, recMotionY(a5)
    bne.w  BlackBeatStepper_ReturnFromSharedUpdate
    cmpi.w  #0x144, recScreenY(a5)
    bmi.w  BlackBeatStepper_ReturnFromSharedUpdate
    move.b  #0xdc, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.l  recMotionY(a5), d0
    asr.l  #0x1, d0
    cmpi.l  #0x4000, d0
    bmi.opt  BlackBeatStepperStageClearDebris_BounceComplete
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionY(a5)
    cmpi.l  #0x1000, recMotionX(a5)
    bmi.w  BlackBeatStepper_ReturnFromSharedUpdate
    addi.l  #0xe00, recMotionX(a5)
    rts
BlackBeatStepperStageClearDebris_BounceComplete:
    addq.w  #0x4, blackBeatStepperStageClearDebrisState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0xc0, blackBeatStepperStageClearDebrisTimer(a5)
    bset  #BbsComplete_DoneBit, DicePalaceCompletionSignal.w
    rts
BlackBeatStepperStageClearDebris_DelayBeforeGlobalClear:
    subq.w  #0x1, blackBeatStepperStageClearDebrisTimer(a5)
    bpl.w  BlackBeatStepper_ReturnFromSharedUpdate
    bset  #StageClear_RequestBit, StageClearRequestFlags.w
    rts
/*
 * @input A5.l retired Red Fireball/Yellow bolt
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect clears phase/control/membership/motion, then converts same record
 * Radial initializer overwrites full motion after this clear. XY/fractions,
 * frame timer, damage/policy/scratch survive. No sound/allocation. SP balanced.
 */
BlackBeatStepperWeapon_ConvertToRadialEffect:
    moveq  #0, d0
    move.w  d0, AppearanceRecord_LifecyclePhase(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.b  d0, recCollisionMembership(a5)
    move.w  d0, recRenderState(a5)
    movea.w  a5, a0
    bra.opt  BlackBeatStepperRadialEffect_InitializeRandomRadialVelocityRecord
/*
 * Allocate a ScriptedAppearance record at the source position with a random radial
 * velocity sampled from the engine sine tables.
 * @input A5.l source; initialization tail instead takes A0.l destination
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect on success assigns selector/cursor/integer XY/full radial motion
 * Random WORD &$1E0 chooses sixteen Q14 samples, <<3; no RNG advance.
 * Partial child phase/control/fractions/frame timer remain retained. SP balanced.
 */
BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity:
    jsr  FindFreeRecord_D400.l
    bne.opt  BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity_AllocationFailed
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
/*
 * @input A0.l destination, including an in-place retired weapon
 * @trash A1 A2 D0 D1 D2
 * @preserve A0 A3 A4 A5 A6 D3 D4 D5 D6 D7
 * @effect installs radial appearance cursor and full Q14<<3 motion
 * No allocation or RNG advance. Phase/control/XY/fractions stay caller-owned.
 * SP balanced; CCR internal, no queue or hardware writes.
 */
BlackBeatStepperRadialEffect_InitializeRandomRadialVelocityRecord:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, AppearanceRecord_ScriptCursor(a0)
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  RandomState.w, d0
    andi.w  #0x1e0, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    ext.l  d1
    ext.l  d2
    asl.l  #0x3, d1
    asl.l  #0x3, d2
    move.l  d1, recMotionY(a0)
    move.l  d2, recMotionX(a0)
BlackBeatStepperRadialEffect_SpawnRandomRadialVelocity_AllocationFailed:
    rts
/*
 * Allocate a ScriptedAppearance record at a random point in the 64-by-64 box centered on A5.
 * @input A5 source object record
 * @trash D0 D1 A0
 * @effect may allocate and initialize one D400-pool record
 * High/low PRNG bytes give integer XY offsets [-32,+31] independently,
 * with WORD wrap; no RNG advance. Only selector/cursor/integer XY assigned,
 * all motion/fractions/phase retained. SP balanced, CCR internal; no queue/port.
 * @evidence Confirmed
 */
RandomOffsetEffectRecord_SpawnNearCurrentRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  RandomOffsetEffectRecord_SpawnNearCurrentRecord_AllocationFailed
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_ImpactFlashPal0Fast, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3f, d0
    move.w  recScreenX(a5), d1
    subi.w  #0x20, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x3f, d0
    move.w  recScreenY(a5), d1
    subi.w  #0x20, d1
    add.w  d1, d0
    move.w  d0, recScreenY(a0)
RandomOffsetEffectRecord_SpawnNearCurrentRecord_AllocationFailed:
    rts
/*
 * Wrapper using the detached part's cached global position, not A5's XY.
 * @input BlackBeatStepperDetachedPartX/Y WORD coordinates
 * @trash A0 D0 D1 D2
 * @effect forwards cached XY to the eight-frame partial effect producer
 * SP balanced; no RNG advance, queue or hardware writes.
 */
ImpactTrailRecord_SpawnEveryEightFramesNearTrackedPosition:
    move.w  BlackBeatStepperDetachedPartX.w, d1
    move.w  BlackBeatStepperDetachedPartY.w, d2
/*
 * At most once every eight frames, allocate a MaskedScriptAppearance record within a random
 * 16-by-16 box centered on (D1,D2).
 * @input D1.w center X
 * @input D2.w center Y
 * @trash A0 D0 D1 D2
 * @effect may allocate and initialize one D400-pool record
 * Successful offsets [-8,+7] alter the LOW words of D1/D2 (-8); high halves
 * survive. Gated/full-pool returns keep D1/D2 intact. High/low PRNG bytes are
 * sampled without advancing RNG. Only selector/cursor/integer XY assigned.
 * Motion/phase/fractions remain retained; SP balanced, CCR internal, no queue/port.
 * @evidence Confirmed
 */
ImpactTrailRecord_SpawnEveryEightFramesNearPosition:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  ImpactTrailRecord_SpawnEveryEightFramesNearPosition_AllocationSkipped
    jsr  FindFreeRecord_D400.l
    bne.opt  ImpactTrailRecord_SpawnEveryEightFramesNearPosition_AllocationSkipped
    move.w  #ObjectSelector_MaskedScriptAppearance, recType(a0)
    move.l  #AppearanceScript_FontSparkleOnce, AppearanceRecord_ScriptCursor(a0)
    move.b  RandomState.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0xf, d0
    subq.w  #0x8, d2
    add.w  d2, d0
    move.w  d0, recScreenY(a0)
ImpactTrailRecord_SpawnEveryEightFramesNearPosition_AllocationSkipped:
    rts
BlackBeatStepper_SpawnRedFireballForCurrentLane:
    move.w  #ObjectSelector_BlackBeatStepperRedFireball, d7
    bra.opt  SpawnBlackBeatStepperWeaponRecord_Initialize
BlackBeatStepper_SpawnGreenCutterForCurrentLane:
    move.w  #ObjectSelector_BlackBeatStepperGreenCutter, d7
/*
 * @input A5.l root; D7.w Red/Green selector; root lane is even byte offset
 * @trash A0 D0
 * @effect assigns only selector/lane in one free D400 record
 * No phase, delay, motion, fraction or appearance initialization; SP balanced.
 */
SpawnBlackBeatStepperWeaponRecord_Initialize:
    jsr  FindFreeRecord_D400.l
    bne.opt  SpawnBlackBeatStepperWeaponRecord_AllocationFailed
    move.w  d7, recType(a0)
    move.w  blackBeatStepperAttackLane(a5), blackBeatStepperWeaponLane(a0)
SpawnBlackBeatStepperWeaponRecord_AllocationFailed:
    rts
BlackBeatStepper_SpawnFourYellowLaserEmitters:
    move.w  #ObjectSelector_BlackBeatStepperYellowLaserEmitter, d6
    bra.opt  SpawnFourWeaponRecords_InitializeLoop
BlackBeatStepper_SpawnFourBlueCrackers:
    move.w  #ObjectSelector_BlackBeatStepperBlueCracker, d6
/*
 * @input A5.l root; D6.w Laser/Cracker selector
 * @trash A0 D0 D1 D7
 * @effect first-free partial construction of up to four lanes 0/2/4/6
 * Writes selector/lane/excluded lane only, including unused exclusion in Laser.
 * Stops on first allocation failure; created lanes stay. SP balanced, CCR internal.
 */
SpawnFourWeaponRecords_InitializeLoop:
    moveq  #0, d1
    move.w  #0x3, d7
SpawnFourWeaponRecords_NextRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  SpawnFourWeaponRecords_AllocationFailed
    move.w  d6, recType(a0)
    move.w  d1, blackBeatStepperWeaponLane(a0)
    move.w  blackBeatStepperAttackLane(a5), blackBeatStepperExcludedWeaponLane(a0)
    addq.w  #0x2, d1
    dbra  d7, SpawnFourWeaponRecords_NextRecord
SpawnFourWeaponRecords_AllocationFailed:
    rts
/*
 * Add the RunningRank-indexed bias to D0 and store the result in the shared
 * attack timer.
 * @input D0.w base duration; RunningRank even byte offset 0..14
 * @trash A0 D0 D1
 * @effect stores wrapped WORD base+bias, no bounds check or queue effect
 * SP balanced; CCR follows final MOVE.W. D0 high WORD survives.
 */
BlackBeatStepper_SetRankAdjustedAttackTimer:
    movea.l  #BlackBeatStepper_AttackTimerBiasByRank, a0
    move.w  RunningRank.w, d1
    add.w  (a0, d1.w), d0
    move.w  d0, BlackBeatStepperAttackTimer.w
    rts

/*
 * Added to the attack duration before it reaches BlackBeatStepperAttackTimer;
 * RunningRank is an even BYTE offset 0..14, not an ordinal or scroll value.
 */
BlackBeatStepper_AttackTimerBiasByRank:
    .2byte  0x0060
    .2byte  0x0050
    .2byte  0x0048
    .2byte  0x0040
    .2byte  0x0038
    .2byte  0x0018
    .2byte  0x000C
    .2byte  0x0000

/*
 * Copy eight source colors into two mirrored buffers: four at color1 and
 * four at color11. The sixteen stores do not consume sixteen source colors.
 * @input A0.l eight readable CRAM colors, writable mirrored buffers
 * @trash A0 A1 A2 D7
 * @preserve A3 A4 A5 A6 D0 D1 D2 D3 D4 D5 D6
 * @effect sixteen palette WORD stores, A0 advances16; no direct CRAM write
 * @evidence Confirmed
 */
BlackBeatStepper_CopyHitPaletteToMirroredBuffers:
    movea.l  #CurrentPaletteBuffer+0x2, a1
    movea.l  #TargetPaletteBuffer+0x2, a2
    moveq  #3, d7
BlackBeatStepper_CopyHitPaletteToMirroredBuffers_FirstBlockLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, BlackBeatStepper_CopyHitPaletteToMirroredBuffers_FirstBlockLoop
    movea.l  #CurrentPaletteBuffer+0x16, a1
    movea.l  #TargetPaletteBuffer+0x16, a2
    moveq  #3, d7
BlackBeatStepper_CopyHitPaletteToMirroredBuffers_SecondBlockLoop:
    move.w  (a0), (a1)+
    move.w  (a0)+, (a2)+
    dbra  d7, BlackBeatStepper_CopyHitPaletteToMirroredBuffers_SecondBlockLoop
    rts

/*
 * Editable eight-color normal/white-flash frames for mirrored colors1..4 and
 * 11..14. The update's countdown restores normal colors; these are not ramps.
 * @developer_asset assets/source/palettes/standalone/black_beat_stepper_hit_palette_frames.json $03D428 $03D448
 */
BlackBeatStepper_NormalPaletteColors:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_hit_palette_frames.bin",0,16
BlackBeatStepper_HitFlashPaletteColors:
    .incbin "../../../assets/generated/palettes/black_beat_stepper_hit_palette_frames.bin",16,16

/* Shared anchor when control0 is clear; otherwise script bit4 swaps the
 * independent X/Y anchors. Skip only the corresponding anchor coordinate.
 * @input A5.l first record, D7.w inclusive count, valid active anchor
 * @trash A0 A1 A2 D0 D1 D2 D3 D7
 * @preserve A3 A4 A5 A6 D4 D5 D6
 * @effect integer XY only; formation offsets and position fractions retained
 * @evidence Confirmed
 */
BlackBeatStepper_ApplyFormationOffsetsToRecords:
    btst  #BlackBeatStepperControl_AttackActiveBit, BlackBeatStepperControlFlags.w
    bne.opt  BlackBeatStepper_ApplyFormationOffsetsToRecords_SelectForwardAnchors
    jmp  MoveRecordsWithLeader.l
BlackBeatStepper_ApplyFormationOffsetsToRecords_SelectForwardAnchors:
    btst  #BlackBeatStepperScript_ReverseAnchorsBit, blackBeatStepperScriptOffsetLowByte(a5)
    bne.opt  BlackBeatStepper_ApplyFormationOffsetsToRecords_SelectReverseAnchors
    movea.w  #FixedRecordC980, a0
    movea.w  blackBeatStepperActiveAnchorRecord(a5), a1
    bra.opt  BlackBeatStepper_ApplyFormationOffsetsToRecords_ComputeAnchorOffsets
BlackBeatStepper_ApplyFormationOffsetsToRecords_SelectReverseAnchors:
    movea.w  #FixedRecordC980, a1
    movea.w  blackBeatStepperActiveAnchorRecord(a5), a0
BlackBeatStepper_ApplyFormationOffsetsToRecords_ComputeAnchorOffsets:
    move.w  recScreenX(a0), d0
    sub.w  BlackBeatStepperFormationOffsetX(a0), d0
    move.w  recScreenY(a1), d1
    sub.w  BlackBeatStepperFormationOffsetY(a1), d1
    movea.w  a5, a2
BlackBeatStepper_ApplyFormationOffsetsToRecords_RecordLoop:
    cmpa.w  a0, a2
    beq.opt  BlackBeatStepper_ApplyFormationOffsetsToRecords_SkipAnchorX
    move.w  d0, d2
    add.w  BlackBeatStepperFormationOffsetX(a2), d2
    move.w  d2, recScreenX(a2)
BlackBeatStepper_ApplyFormationOffsetsToRecords_SkipAnchorX:
    cmpa.w  a1, a2
    beq.opt  BlackBeatStepper_ApplyFormationOffsetsToRecords_SkipAnchorY
    move.w  d1, d3
    add.w  BlackBeatStepperFormationOffsetY(a2), d3
    move.w  d3, recScreenY(a2)
BlackBeatStepper_ApplyFormationOffsetsToRecords_SkipAnchorY:
    lea.l  ObjectRecordSize(a2), a2
    dbra  d7, BlackBeatStepper_ApplyFormationOffsetsToRecords_RecordLoop
    rts
