/* MODULE OWNERSHIP */
/* @module underground_mine_encounter_scheduler $0332B8 $03566C */
/* @region m68k_code underground_mine_encounter_scheduler_entry $0332B8 $0332C2 */
/* @region pointer_table underground_mine_encounter_main_phase_table $0332C2 $03330A */
/* @region m68k_code underground_mine_encounter_main_phases $03330A $0335BC */
/* @region structured_data underground_mine_encounter_intro_resources $0335BC $0335DE */
/* @region m68k_code underground_mine_encounter_wave_spawn_helpers $0335DE $03364E */
/* @region structured_data underground_mine_encounter_motion_offsets $03364E $033666 */
/* @region m68k_code underground_mine_encounter_motion_spawn_helpers $033666 $0336BE */
/* @region pointer_table underground_mine_encounter_horizontal_exit_phase_table $0336BE $0336CA */
/* @region m68k_code underground_mine_encounter_horizontal_exit_phases $0336CA $033742 */
/* @region pointer_table underground_mine_encounter_vertical_exit_phase_table $033742 $03374E */
/* @region m68k_code underground_mine_encounter_vertical_exit_phases $03374E $0337BA */
/* @region pointer_table underground_mine_encounter_segment_sequence_phase_table $0337BA $0337D6 */
/* @region m68k_code underground_mine_encounter_segment_sequence_phases $0337D6 $033950 */
/* @region structured_data underground_mine_encounter_segment_layout $033950 $033A6E */
/* @region m68k_code underground_mine_encounter_layout_installers $033A6E $033B20 */
/* @region pointer_table mine_encounter_horizontal_attacker_lifecycle_phase_table $033B20 $033B60 */
/* @region m68k_code mine_encounter_horizontal_attacker_initial_phase $033B60 $033BC0 */
/* @region structured_data mine_encounter_horizontal_attacker_spawn_positions $033BC0 $033BC8 */
/* @region m68k_code mine_encounter_horizontal_attacker_lifecycle_phases $033BC8 $03418C */
/* @region structured_data mine_encounter_muzzle_offset_x $03418C $0341B4 */
/* @region m68k_code mine_encounter_muzzle_setup_helpers $0341B4 $03435A */
/* @region structured_data mine_encounter_attack_branch_offsets $03435A $03438A */
/* @region m68k_code mine_encounter_vertical_attacker_entry $03438A $0343D6 */
/* @region pointer_table mine_encounter_vertical_attacker_lifecycle_phase_table $0343D6 $0343FE */
/* @region m68k_code mine_encounter_vertical_attacker_initial_phase $0343FE $034448 */
/* @region structured_data mine_encounter_vertical_attacker_spawn_x $034448 $034450 */
/* @region m68k_code mine_encounter_vertical_attacker_lifecycle_phases $034450 $03485C */
/* @region pointer_table mine_encounter_segment_formation_lifecycle_phase_table $03485C $0348B8 */
/* @region m68k_code mine_encounter_segment_formation_setup $0348B8 $0348FE */
/* @region structured_data mine_encounter_segment_formation_variant_phases $0348FE $034946 */
/* @region m68k_code mine_encounter_segment_formation_behavior_phases $034946 $034B2E */
/* @region structured_data mine_encounter_health_animation_data $034B2E $034B42 */
/* @region m68k_code mine_encounter_segment_formation_late_phases $034B42 $0350BC */
/* @region structured_data mine_encounter_difficulty_spawn_masks $0350BC $0350CC */
/* @region m68k_code mine_encounter_falling_debris_entry $0350CC $0351A0 */
/* @region pointer_table mine_encounter_linked_pair_lifecycle_phase_table $0351A0 $0351A8 */
/* @region m68k_code mine_encounter_linked_pair_lifecycle_phases $0351A8 $035262 */
/* @region structured_data mine_encounter_linked_pair_spawn_x $035262 $035286 */
/* @region m68k_code mine_encounter_linked_pair_active_phase $035286 $03533E */
/* @region structured_data mine_encounter_linked_pair_velocity_seeds $03533E $035366 */
/* @region m68k_code mine_encounter_linked_pair_spawn_helpers $035366 $0353A4 */
/* @region structured_data mine_encounter_linked_pair_homing_birth_parameters $0353A4 $0353B4 */
/* @region m68k_code mine_encounter_linked_pair_defeat_and_linked_display_entry $0353B4 $0353F4 */
/* @region pointer_table mine_encounter_linked_display_lifecycle_phase_table $0353F4 $0353FC */
/* @region m68k_code mine_encounter_linked_display_lifecycle_phases $0353FC $03550A */
/* @region structured_data mine_encounter_linked_display_difficulty_delays $03550A $035522 */
/* @region m68k_code mine_encounter_linked_display_active_phase $035522 $0355C0 */
/* @region structured_data mine_encounter_linked_display_spawn_offsets_x $0355C0 $0355CC */
/* @region m68k_code mine_encounter_linked_display_phase_update $0355CC $03566C */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external AwardScore $0035D6 */
/* @external CommandStream_Setup $002478 */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecord_C800 $01ABAC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MeleeGrabEnemy_RollReactionChance $02D018 */
/* @external PlacementSpawnCycleController_FindFreeRecordFromPoolCursor $032288 */
/* @external TargetingLaunchSupport_AllocateAndPlaceAtMuzzle $02A822 */
/* @external TargetingLaunchSupport_FaceTargetWithVerticalFold $02A84E */
/* @external TargetingLaunchSupport_FaceTarget $02A6A8 */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_12 $0E08EE */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_06 $0E166E */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_10 $0E16DA */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_04 $0DFFFA */
/* @external PackedSpriteAnimation_UndergroundMineEncounterScheduler_01 $0E0334 */
/* @external PackedSpriteAnimation_PackedBankA_52 $0DF81A */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_05 $0E0340 */
/* @external PackedSpriteAnimation_PackedBankA_62 $0DFF4E */
/* @external PackedSpriteAnimation_PackedBankA_61 $0DFE3E */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_03 $0DFFD6 */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_01 $0DF508 */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external SpriteAnimation_SmashDaisakuCached_06 $0CFF2C */
/* @external SpriteAnimation_SmashDaisakuCached_09 $0D013C */
/* @external SpriteAnimation_SmashDaisakuCached_07 $0CFF98 */
/* @external SpriteAnimation_SmashDaisakuCached_08 $0D00CC */
/* @external SpriteAnimation_SmashDaisakuCached_11 $0D0314 */
/* @external PackedSpriteAnimation_PackedBankA_51 $0DF6D4 */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_11 $0E1734 */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_07 $0E1682 */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_08 $0E1696 */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_09 $0E16A4 */
/* @external PackedSpriteFrame_PackedBankA_132 $0DF4CC */
/* @external PackedSpriteFrame_UndergroundMineEncounterScheduler_02 $0DF69C */
/* @external PackedSpriteFrame_PackedBankA_137 $0E031C */
/* @external PackedSpriteFrame_PackedBankA_133 $0DF4E4 */
/* @external PackedSpriteFrame_PackedBankA_134 $0DF684 */
/* @external PackedSpriteAnimation_PackedBankA_56 $0DFC34 */
/* @external PackedSpriteAnimation_PackedBankA_50 $0DF620 */
/* @external PackedSpriteAnimation_PackedBankA_58 $0DFC6E */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external PickTargetPlayerByRecordAddress $029F04 */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external TargetingLaunchSupport_AimAndPlaceDefaultPrecision $02A836 */
/* @external SharedSevenForceOpeningStoryTiles_SetA $0EE508 */
/* @external SharedSevenForceOpeningStoryTiles_SetB $0EF73C */
/* @external SharedSevenForceOpeningStoryTiles_SetC $0F0F5C */
/* @external SharedSevenForceOpeningStoryTiles_SetD $0F105A */
/* @external TargetingLaunchSupport_StandardDirectionPoses $02AD16 */
/* @external TargetingLaunchSupport_MineSoldierDirectionPoses $02ADE6 */
/* @external TargetingLaunchSupport_MineSoldierMuzzleOffsets $02AE06 */
/* @external TargetingLaunchSupport_StandardMuzzleOffsets $02AD56 */
/* @external BannerMessageList_SevenForce $039950 */
/* END MODULE OWNERSHIP */
/*
 * Underground Mine's fixed encounter schedule and its shared Soldier helpers.
 * C980 schedules horizontal/vertical waves and eight terminated layouts, then
 * becomes Seven Force in place. Soldier, falling-debris and linked-pair/display
 * handlers share aiming, camera, muzzle and defeat tails in this owner.
 * Births are partial writes; fixed companions are overwritten without allocation
 * or lifetime checks. WORD position/velocity writes retain their fractions.
 * Common rendering, cull and appearance services consume the resulting records.
 * The native phase/variant/rank offsets are unchecked. Soldier identities are
 * resource-rooted; formation variants and linked displays have no narrower
 * confirmed scene identity. Two vertical setup helpers have no static root.
 */

    .section .rom.underground_mine_encounter_scheduler,"ax",@progbits

    .global UndergroundMineEncounter_CreateSevenForceHandoffAtC980
    .global UndergroundMineEncounter_Update
    .global MineEncounterFormationSoldier_SpawnProjectileIfDue
    .global MineEncounterHorizontalSoldier_Update
    .global MineEncounterVerticalSoldier_Update
    .global MineEncounterFormationSoldier_Update
    .global MineEncounterFallingDebris_Update
    .global MineEncounterLinkedPair_Update
    .global MineEncounterLinkedDisplay_Update

    .extern AppearanceScript_BurstPal0
    .extern AwardScore
    .extern CommandStream_Setup
    .extern DeltaToNearerPlayer
    .extern FindFreeRecord_C800
    .extern FindFreeRecord_D400
    .extern MeleeGrabEnemy_RollReactionChance
    .extern PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    .extern TargetingLaunchSupport_AllocateAndPlaceAtMuzzle
    .extern TargetingLaunchSupport_FaceTargetWithVerticalFold
    .extern TargetingLaunchSupport_FaceTarget
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_12
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_06
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_10
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_04
    .extern PackedSpriteAnimation_UndergroundMineEncounterScheduler_01
    .extern PackedSpriteAnimation_PackedBankA_52
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_05
    .extern PackedSpriteAnimation_PackedBankA_62
    .extern PackedSpriteAnimation_PackedBankA_61
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_03
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_01
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern SpriteAnimation_SmashDaisakuCached_06
    .extern SpriteAnimation_SmashDaisakuCached_09
    .extern SpriteAnimation_SmashDaisakuCached_07
    .extern SpriteAnimation_SmashDaisakuCached_08
    .extern SpriteAnimation_SmashDaisakuCached_11
    .extern PackedSpriteAnimation_PackedBankA_51
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_11
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_07
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_08
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_09
    .extern PackedSpriteFrame_PackedBankA_132
    .extern PackedSpriteFrame_UndergroundMineEncounterScheduler_02
    .extern PackedSpriteFrame_PackedBankA_137
    .extern PackedSpriteFrame_PackedBankA_133
    .extern PackedSpriteFrame_PackedBankA_134
    .extern PackedSpriteAnimation_PackedBankA_56
    .extern PackedSpriteAnimation_PackedBankA_50
    .extern PackedSpriteAnimation_PackedBankA_58
    .extern PaletteFade_SetTargetAndStep
    .extern PickTargetPlayerByFrameBit
    .extern PickTargetPlayerByRecordAddress
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern TargetingLaunchSupport_AimAndPlaceDefaultPrecision
    .extern SharedSevenForceOpeningStoryTiles_SetA
    .extern SharedSevenForceOpeningStoryTiles_SetB
    .extern SharedSevenForceOpeningStoryTiles_SetC
    .extern SharedSevenForceOpeningStoryTiles_SetD
    .extern TargetingLaunchSupport_StandardDirectionPoses
    .extern TargetingLaunchSupport_MineSoldierDirectionPoses
    .extern TargetingLaunchSupport_MineSoldierMuzzleOffsets
    .extern TargetingLaunchSupport_StandardMuzzleOffsets
    .extern BannerMessageList_SevenForce

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/underground_mine.inc"
    .include "../../gnu/objects/record_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/placement_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/item_bug_fields.inc"
    .include "../../gnu/objects/homing_projectile_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/banner_modes.inc"

    .equ UndergroundMineEncounter_ControllerPhase, 0x04
    /* UndergroundMineEncounter_ControllerPhaseTable entries, by handler. */
    .equ MineCtrl_Phase_WaitEvent, 0x00
    .equ MineCtrl_Phase_CamSetup, 0x04
    .equ MineCtrl_Phase_Activate, 0x08
    .equ MineCtrl_Phase_SpawnWave1, 0x0C
    .equ MineCtrl_Phase_RelWave1, 0x10
    .equ MineCtrl_Phase_HorizExit, 0x14
    .equ MineCtrl_Phase_HDelayW2, 0x18
    .equ MineCtrl_Phase_HPrepW2, 0x1C
    .equ MineCtrl_Phase_HW2Delay, 0x20
    .equ MineCtrl_Phase_SpawnWave2, 0x24
    .equ MineCtrl_Phase_VertExit, 0x28
    .equ MineCtrl_Phase_VDelayW2, 0x2C
    .equ MineCtrl_Phase_VPrepW2, 0x30
    .equ MineCtrl_Phase_VW2Delay, 0x34
    .equ MineCtrl_Phase_SpawnFinal, 0x38
    .equ MineCtrl_Phase_RunSegSeq, 0x3C
    .equ MineCtrl_Phase_WaitLast, 0x40
    .equ MineCtrl_Phase_SevenForce, 0x44
    .equ MineCtrl_PhaseTimer, 0x48
    .equ UndergroundMineEncounter_CameraDirection, 0x4A
    .equ UndergroundMineEncounter_RoutePhase, 0x4C
    .equ MineCtrl_TransScratch, 0x58
    .equ MineCtrl_TransTail, 0x5C
    .equ MineEncounterSoldier_LifecyclePhase, 0x04
    /* MineEncounterVerticalSoldier_LifecyclePhaseTable entries, by handler. */
    .equ MineVSold_Phase_Init, 0x00
    .equ MineVSold_Phase_Patrol, 0x04
    .equ MineVSold_Phase_MoveLeft, 0x08
    .equ MineVSold_Phase_MoveRight, 0x0C
    .equ MineVSold_Phase_Recover, 0x10
    .equ MineVSold_Phase_AimFire, 0x14
    .equ MineVSold_Phase_Cooldown, 0x18
    .equ MineVSold_Phase_DriftDown, 0x1C
    .equ MineVSold_Phase_DriftUp, 0x20
    .equ MineVSold_Phase_TopBounce, 0x24
    /* MineEncounterHorizontalSoldier_LifecyclePhaseTable entries, by handler. */
    .equ MineHSold_Phase_Init, 0x00
    .equ MineHSold_Phase_Patrol, 0x04
    .equ MineHSold_Phase_MoveUp, 0x08
    .equ MineHSold_Phase_MoveDown, 0x0C
    .equ MineHSold_Phase_Recover, 0x10
    .equ MineHSold_Phase_AimFire, 0x14
    .equ MineHSold_Phase_Cooldown, 0x18
    .equ MineHSold_Phase_DriftLD, 0x1C
    .equ MineHSold_Phase_DriftLU, 0x20
    .equ MineHSold_Phase_LeftBnc, 0x24
    .equ MineHSold_Phase_TrailDown, 0x28
    .equ MineHSold_Phase_TrailUp, 0x2C
    .equ MineHSold_Phase_GroundPat, 0x30
    .equ MineHSold_Phase_CeilPat, 0x34
    .equ MineHSold_Phase_GroundRec, 0x38
    .equ MineHSold_Phase_CeilRec, 0x3C
    .equ MineEncounterSoldier_ActionTimer, 0x48
    .equ MineEncounterSoldier_SeedOrAnimationPhase, 0x50
    .equ MineEncounterSoldier_WanderDirection, 0x52
    .equ MineEncounterSoldier_AttackSeed, 0x54
    .equ MineEncounterSoldier_AttackPhase, 0x56
    .equ MineEncounterSoldier_AttachedRecord, 0x58
    .equ MineEncounterSoldier_LinkedRecord, 0x5A
    .equ MineEncounterSoldier_StatusFlags, 0x5E
    .equ MineSold_SweepingBit, 4 /* set by the sweep, bounce and charge entries; damage contact is ignored */
    /* Encoded as bit 8 in btst/bclr #8 on memory (68000 mod-8 = high-byte bit 0): skips defeat guard while set. */
    .equ MineSold_DefeatGuardBit, 8
    /* SeedOrAnimationPhase cadence masks: 32-frame wander re-roll and 8-frame attack poll. */
    .equ MineSold_WanderMask, 0x1F
    .equ MineSold_AttackPollMask, 0x07
    /* Wave/route/palette/variant/display local coded constants. */
    .equ MineWave_None, 0x00
    .equ MineRoute_Phase_Start, 0x00
    .equ MineForm_Var_IdleReturn, 0x00
    .equ MineForm_Var_FinalDefeat, 0x04
    .equ MineForm_BobToggleMask, 0x01
    .equ MinePalFade_Normal, 0x00
    .equ MinePalFade_Peak, 0x05
    .equ MineHoming_VariantTrail, 0x01
    .equ MineDisp_Phase_Ready, 0x00
    .equ MineDisp_ActiveSignBit, 7
    .equ MineHSold_AtkColCount, 8
    .equ MineHSold_AtkOffBytes, 2
    .equ MineHSold_AtkRowBytes, MineHSold_AtkColCount*MineHSold_AtkOffBytes
    .equ MineHSold_AtkRowCount, 3
    .equ MineEncounterMuzzlePair_AnglePhase, 0x48
    .equ MineEncounterFormationSoldier_LifecyclePhase, 0x04
    /* MineEncounterFormationSoldier_LifecyclePhaseTable entries, by handler. */
    .equ MineForm_Phase_InitVar, 0x00
    .equ MineForm_Phase_Approach04, 0x04
    .equ MineForm_Phase_AimTarget, 0x08
    .equ MineForm_Phase_EndAtkCyc, 0x0C
    .equ MineForm_Phase_SpawnProj, 0x10
    .equ MineForm_Phase_ScrollDeb, 0x14
    .equ MineForm_Phase_BobAnchor, 0x18
    .equ MineForm_Phase_ScrollNext, 0x1C
    .equ MineForm_Phase_FadeIn, 0x20
    .equ MineForm_Phase_FadeOut, 0x24
    .equ MineForm_Phase_PanFinal, 0x28
    .equ MineForm_Phase_RelCamera, 0x2C
    .equ MineForm_Phase_DebrisPan, 0x30
    .equ MineForm_Phase_ScreenY, 0x34
    .equ MineForm_Phase_HealthAnim, 0x38
    .equ MineForm_Phase_BobHeight, 0x3C
    .equ MineForm_Phase_DefeatInit, 0x40
    .equ MineForm_Phase_DefeatFall, 0x44
    .equ MineForm_Phase_DefeatEnd, 0x48
    .equ MineForm_Phase_Approach4C, 0x4C
    .equ MineForm_Phase_RepRise, 0x50
    .equ MineForm_Phase_RepFire, 0x54
    .equ MineForm_Phase_RepReset, 0x58
    /* The segment walker stores world-space anchors; the update derives
     * screen coordinates from these fields whenever the camera moves. */
    .equ MineEncounterFormationSoldier_WorldXAnchor, 0x48
    .equ MineEncounterFormationSoldier_WorldYAnchor, 0x4A
    .equ MineForm_EncounterVar, 0x4C
    .equ MineForm_AnimOrCycleTimer, 0x4E
    .equ MineForm_LayoutTileAttr, 0x0E
    /* Phase-local views of the two timing unions.  Each alias is used only
     * where the surrounding phase proves the value's current role. */
    .equ MineEncounterFormationSoldier_ApproachTimer, 0x4E
    .equ MineForm_AtkCycleTimer, 0x4E
    .equ MineEncounterFormationSoldier_BobDirection, 0x4E
    .equ MineForm_ScrollTimer, 0x4E
    .equ MineEncounterFormationSoldier_PanTimer, 0x4E
    .equ MineEncounterFormationSoldier_AimTimer, 0x50
    .equ MineForm_BobOffsetX, 0x50
    .equ MineForm_RepRiseTimer, 0x50
    .equ MineForm_RepFireTimer, 0x50
    .equ MineForm_RepResetTimer, 0x50
    .equ MineForm_VitalityLow, recVitality + 1
    .equ MineEncounterFallingDebris_LifecyclePhase, 0x04
    .equ MineEncounterFallingDebris_GravityStep, 0x48
    .equ MineEncounterFallingDebris_AnimationTimer, 0x4C
    .equ MineEncounterLinkedPair_LifecyclePhase, 0x04
    /* MineEncounterLinkedPair_LifecyclePhaseTable entries, by handler. */
    .equ MineLinkPair_Phase_Init, 0x00
    .equ MineEncounterLinkedPair_Phase_ChaseAndSpawn, 0x04
    .equ MineEncounterLinkedPair_SpawnDelay, 0x4A
    .equ MineLinkPair_ModeOrAnchor, 0x48
    .equ MineEncounterLinkedPair_Variant, 0x58
    .equ MineEncounterLinkedPair_LinkedRecord, 0x5A
    .equ MineEncounterLinkedDisplay_LifecyclePhase, 0x04
    .equ MineEncounterLinkedDisplay_DefeatEffectTimer, 0x48
    .equ MineEncounterLinkedDisplay_InitialDelay, 0x4A
    .equ MineEncounterLinkedDisplay_DisplayPhase, 0x4C
    .equ MineEncounterLinkedDisplay_DisplayTimer, 0x4E
    .equ MineEncounterLinkedPair_PlacementOption, FixedRecordC9E0+PlacementParameter
    .equ MineEncounterLinkedDisplay_FixedRecord, -0x2D80 /* D280; four slots */
    .equ MineEncounter_FormationGuideRecord, -0x2060 /* DFA0 */
    .equ MineLinkDisp_RecRender, FixedRecordC9E0+recRenderState
    .equ MineLinkDisp_RecMapping, FixedRecordC9E0+recMappingFrame
    .equ MineLinkDisp_RecTileAttr, FixedRecordC9E0+recTileAttributes
    .equ MineLinkDisp_RecScreenX, FixedRecordC9E0+recScreenX
    .equ MineLinkDisp_RecScreenY, FixedRecordC9E0+recScreenY
    .equ MineEncounterLinkedDisplay_FixedRecordDamage, FixedRecordC9E0+recDamage
    .equ MineLinkDisp_RecPriority, FixedRecordC9E0+recRenderPriorityBucket
    .equ MineLinkDisp_RecCollMemb, FixedRecordC9E0+recCollisionMembership
    .equ MineLinkDisp_RecPriBounds, FixedRecordC9E0+recPrimaryBoundsLocalTop
    .equ MineLinkDisp_RecSecBounds, FixedRecordC9E0+recSecondaryBoundsLocalTop
    /* Sprite assets selected by the mine encounter's object lifecycles. */
    .equ MineFrame_SoldDispInit, PackedSpriteFrame_UndergroundMineEncounterScheduler_06
    .equ MineFrame_SoldDispDefeat, PackedSpriteFrame_UndergroundMineEncounterScheduler_10
    .equ MineEncounter_SoldierTrail_DriftMappingFrame, PackedSpriteFrame_UndergroundMineEncounterScheduler_04
    .equ MineEncounter_Soldier_PatrolMappingAnimation, PackedSpriteAnimation_UndergroundMineEncounterScheduler_01
    .equ MineAnim_SoldVertRecov, PackedSpriteAnimation_PackedBankA_52
    .equ MineEncounter_Soldier_AimingMappingFrame, PackedSpriteFrame_UndergroundMineEncounterScheduler_05
    .equ MineAnim_SoldVertCharge, PackedSpriteAnimation_PackedBankA_62
    .equ MineAnim_SoldVertExit, PackedSpriteAnimation_PackedBankA_61
    .equ MineEncounter_Soldier_DefeatMappingFrame, PackedSpriteFrame_UndergroundMineEncounterScheduler_03
    .equ MineFrame_FormApproach, PackedSpriteFrame_UndergroundMineEncounterScheduler_01
    .equ MineAnim_FormIdle, PackedSpriteAnimation_PackedBankA_48
    .equ MineAnim_FormScrollDebris, SpriteAnimation_SmashDaisakuCached_06
    .equ MineAnim_FormCamRelease, SpriteAnimation_SmashDaisakuCached_09
    .equ MineAnim_FormDefeatDebris, SpriteAnimation_SmashDaisakuCached_07
    .equ MineAnim_FormDefeatFall, SpriteAnimation_SmashDaisakuCached_08
    .equ MineAnim_FormDefeatSettle, SpriteAnimation_SmashDaisakuCached_11
    .equ MineAnim_FormDefeatRise, PackedSpriteAnimation_PackedBankA_51
    .equ MineAnim_FormDefeatReset, PackedSpriteAnimation_PackedBankA_59
    .equ MineFrame_DispCompanion, PackedSpriteFrame_UndergroundMineEncounterScheduler_11
    .equ MineFrame_DispFixedInit, PackedSpriteFrame_UndergroundMineEncounterScheduler_12
    .equ MineFrame_MuzzleVar0, MineFrame_SoldDispInit
    .equ MineFrame_MuzzleVar1, PackedSpriteFrame_UndergroundMineEncounterScheduler_07
    .equ MineFrame_MuzzleVar2, PackedSpriteFrame_UndergroundMineEncounterScheduler_08
    .equ MineFrame_MuzzleVar3, PackedSpriteFrame_UndergroundMineEncounterScheduler_09
    .equ MineFrame_MuzzleVar4, MineFrame_SoldDispDefeat
    .equ MineFrame_FormHp0, PackedSpriteFrame_PackedBankA_132
    .equ MineFrame_FormHp1, PackedSpriteFrame_UndergroundMineEncounterScheduler_02
    .equ MineFrame_FormHp2, PackedSpriteFrame_PackedBankA_137
    .equ MineFrame_FormHp3, PackedSpriteFrame_PackedBankA_133
    .equ MineFrame_FormHp4, PackedSpriteFrame_PackedBankA_134
    .equ MineAnim_FormVar0Init, MineAnim_FormIdle
    .equ MineAnim_FormVar1Init, PackedSpriteAnimation_PackedBankA_56
    .equ MineAnim_FormVar2Init, MineAnim_FormDefeatDebris
    .equ MineAnim_FormVar3Init, PackedSpriteAnimation_PackedBankA_50
    .equ MineAnim_FormVar4Init, PackedSpriteAnimation_PackedBankA_50
    .equ MineAnim_FormVar5Init, MineAnim_FormIdle
    .equ MineAnim_FormVar6Init, MineAnim_FormIdle
    .equ MineAnim_FormVar7Init, MineAnim_FormDefeatReset
    .equ MineAnim_FormVar8Init, PackedSpriteAnimation_PackedBankA_58
/* @input A5.l C980 encounter record; phase $00..$44 in four-byte steps
 * @trash A0 A1 A2 D0 D1 D2 D3 D6 D7
 * @effect advances waves/layouts, rewrites fixed/pool records, controls map
 *         velocity and Mine handshake/exit flags; attempts Item Bugs; queues DA;
 *         final handoff writes banner/boss selector and executes tile commands
 * @note A5 and SP preserved; CCR path-dependent, no status result. Timers
 *       decrement through zero: seed $40 expires on call 65, $600 on 1537.
 *       No allocator clears records. No direct VDP submission except the final
 *       command consumer; rank $00..$0E and difficulty $00/$02/$04/$06 are native.
 */
UndergroundMineEncounter_Update:
    movea.w  UndergroundMineEncounter_ControllerPhase(a5), a0
    movea.l  UndergroundMineEncounter_ControllerPhaseTable(pc, a0.w), a0
    jmp  (a0)

UndergroundMineEncounter_ControllerPhaseTable:
    .4byte  UndergroundMineEncounterWaitForSceneEvent /* phase $00 */
    .4byte  UndergroundMineEncounterStartCameraSetup /* phase $04 */
    .4byte  UndergroundMineEncounterActivateMine /* phase $08 */
    .4byte  UndergroundMineEncounterSpawnFirstWave /* phase $0C */
    .4byte  UndergroundMineEncounterReleaseFirstWave /* phase $10 */
    .4byte  UndergroundMineEncounterHorizontalExit /* phase $14 */
    .4byte  UndergroundMineEncounterDelayBeforeSecondWave /* phase $18 */
    .4byte  UndergroundMineEncounterPrepareSecondWave /* phase $1C */
    .4byte  UndergroundMineEncounterSecondWaveDelay /* phase $20 */
    .4byte  UndergroundMineEncounterSpawnSecondWave /* phase $24 */
    .4byte  UndergroundMineEncounterVerticalExit /* phase $28 */
    .4byte  UndergroundMineEncounterDelayBeforeSecondWave /* phase $2C */
    .4byte  UndergroundMineEncounterPrepareSecondWave /* phase $30 */
    .4byte  UndergroundMineEncounterSecondWaveDelay /* phase $34 */
    .4byte  UndergroundMineEncounterSpawnFinalWave /* phase $38 */
    .4byte  UndergroundMineEncounterRunSegmentSequence /* phase $3C */
    .4byte  UndergroundMineEncounter_WaitForLastEncounter /* phase $40 */
    .4byte  UndergroundMineEncounter_BeginSevenForce /* phase $44 */

UndergroundMineEncounterWaitForSceneEvent:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  UndergroundMineEncounterWaitForSceneEvent_StillWaiting
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #0x40, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterWaitForSceneEvent_StillWaiting:
    rts
UndergroundMineEncounterStartCameraSetup:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterStartCameraSetup_TimerActive
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
    move.w  #0x100, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterStartCameraSetup_TimerActive:
    rts
UndergroundMineEncounterActivateMine:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterActivateMine_TimerActive
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #MineWave_None, UndergroundMine_SoldierWaveFlags.w
    move.w  #0x600, MineCtrl_PhaseTimer(a5)
    move.w  #VDP_TilePriority, UndergroundMine_AppearanceTileAttributes.w
UndergroundMineEncounterActivateMine_TimerActive:
    rts
UndergroundMineEncounterSpawnFirstWave:
    cmpi.w  #0x300, MineCtrl_PhaseTimer(a5)
    bne.opt  UndergroundMineEncounterSpawnFirstWave_NotInitialMarker
    move.w  #0x228, FixedRecordC9E0.w
    move.w  #0x0, MineEncounterLinkedPair_PlacementOption.w
UndergroundMineEncounterSpawnFirstWave_NotInitialMarker:
    cmpi.w  #0x100, MineCtrl_PhaseTimer(a5)
    bne.opt  UndergroundMineEncounterSpawnFirstWave_NotSpawnMarker
    bsr.w  UndergroundMineEncounter_SpawnItemBugVariant8000
UndergroundMineEncounterSpawnFirstWave_NotSpawnMarker:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterSpawnFirstWave_TimerActive
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
    move.w  #0x40, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterSpawnFirstWave_TimerActive:
    movea.l  #UndergroundMineEncounter_MotionOffsetPattern, a2
    bra.w  UndergroundMineEncounter_SpawnHorizontalSoldierEvery32Frames
UndergroundMineEncounterReleaseFirstWave:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterReleaseFirstWave_TimerActive
    bsr.w  UndergroundMineEncounter_SpawnItemBugVariant8000
    move.b  #0xda, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #0x0, UndergroundMineEncounter_CameraDirection(a5)
    move.w  #MineRoute_Phase_Start, UndergroundMineEncounter_RoutePhase(a5)
UndergroundMineEncounterReleaseFirstWave_TimerActive:
    movea.l  #UndergroundMineEncounter_MotionOffsetPattern, a2
    bra.w  UndergroundMineEncounter_SpawnHorizontalSoldierEvery32Frames
UndergroundMineEncounterHorizontalExit:
    bsr.w  UndergroundMineEncounter_DispatchHorizontalExitPhase
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  UndergroundMineEncounterHorizontalExit_NoAuxiliarySpawn
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  UndergroundMineEncounterHorizontalExit_NoAuxiliarySpawn
    movea.w  #FixedRecordC9E0+0x300, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  UndergroundMineEncounterHorizontalExit_NoAuxiliarySpawn
    movea.l  #UndergroundMineEncounter_MotionOffsetPattern, a2
    bra.w  UndergroundMineEncounter_InitializeHorizontalSoldierFromMotionScript
UndergroundMineEncounterHorizontalExit_NoAuxiliarySpawn:
    rts
UndergroundMineEncounterDelayBeforeSecondWave:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterDelayBeforeSecondWave_TimerActive
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    bset  #UndergroundMine_ForceSoldierDefeatBit, UndergroundMine_SoldierWaveFlags.w
    move.w  #0x40, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterDelayBeforeSecondWave_TimerActive:
    rts
UndergroundMineEncounterPrepareSecondWave:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterPrepareSecondWave_TimerActive
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #MineWave_None, UndergroundMine_SoldierWaveFlags.w
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
    move.w  #0x80, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterPrepareSecondWave_TimerActive:
    rts
UndergroundMineEncounterSecondWaveDelay:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterSecondWaveDelay_TimerActive
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #0x600, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterSecondWaveDelay_TimerActive:
    rts
UndergroundMineEncounterSpawnSecondWave:
    cmpi.w  #0x400, MineCtrl_PhaseTimer(a5)
    beq.opt  UndergroundMineEncounterSpawnSecondWave_WaveMarker
    cmpi.w  #0x300, MineCtrl_PhaseTimer(a5)
    beq.opt  UndergroundMineEncounterSpawnSecondWave_WaveMarker
    cmpi.w  #0x200, MineCtrl_PhaseTimer(a5)
    bne.opt  UndergroundMineEncounterSpawnSecondWave_AdvanceTimer
UndergroundMineEncounterSpawnSecondWave_WaveMarker:
    move.w  #ObjectSelector_MineEncounterLinkedDisplay, MineEncounterLinkedDisplay_FixedRecord.w
UndergroundMineEncounterSpawnSecondWave_AdvanceTimer:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterSpawnSecondWave_TimerActive
    move.b  #0xda, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
    move.w  #0x0, UndergroundMineEncounter_CameraDirection(a5)
    move.w  #MineRoute_Phase_Start, UndergroundMineEncounter_RoutePhase(a5)
UndergroundMineEncounterSpawnSecondWave_TimerActive:
    bra.w  UndergroundMineEncounter_SpawnVerticalSoldierEvery64Frames
UndergroundMineEncounterVerticalExit:
    bsr.w  UndergroundMineEncounter_DispatchVerticalExitPhase
    bra.w  UndergroundMineEncounter_SpawnVerticalSoldierEvery64Frames
UndergroundMineEncounterSpawnFinalWave:
    cmpi.w  #0x200, MineCtrl_PhaseTimer(a5)
    bne.opt  UndergroundMineEncounterSpawnFinalWave_NotResetMarker
    move.w  #0x228, FixedRecordC9E0.w
    move.w  #0x0, MineEncounterLinkedPair_PlacementOption.w
UndergroundMineEncounterSpawnFinalWave_NotResetMarker:
    cmpi.w  #0x500, MineCtrl_PhaseTimer(a5)
    bne.opt  UndergroundMineEncounterSpawnFinalWave_NotVariant8004Marker
    bsr.w  UndergroundMineEncounter_SpawnItemBugVariant8004
UndergroundMineEncounterSpawnFinalWave_NotVariant8004Marker:
    cmpi.w  #0x80, MineCtrl_PhaseTimer(a5)
    bne.opt  UndergroundMineEncounterSpawnFinalWave_NotVariant8000Marker
    bsr.w  UndergroundMineEncounter_SpawnItemBugVariant8000
UndergroundMineEncounterSpawnFinalWave_NotVariant8000Marker:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounterSpawnFinalWave_TimerActive
    move.b  #0xda, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
    move.w  #0x40, MineCtrl_PhaseTimer(a5)
    move.w  #MineRoute_Phase_Start, UndergroundMineEncounter_RoutePhase(a5)
UndergroundMineEncounterSpawnFinalWave_TimerActive:
    movea.l  #UndergroundMineEncounter_MotionOffsetPattern, a2
    bra.w  UndergroundMineEncounter_SpawnHorizontalSoldierEvery32Frames
UndergroundMineEncounterRunSegmentSequence:
    bsr.w  UndergroundMineEncounter_DispatchSegmentSequencePhase
    movea.l  #UndergroundMineEncounter_MotionOffsetPattern, a2
    bra.w  UndergroundMineEncounter_SpawnHorizontalSoldierByRunningRank
/*
 * Installs the type-$01C8 controller directly in rendered record $FFFFC980 at
 * phase $44.  The Underground Mine alternate loader uses this entry to skip the
 * earlier encounter phases while retaining the controller's ending sequence.
 * @trash A0 A1 A5 D7
 * @output A5.l fixed C980 record
 * @effect writes selector/phase/timer only and attempts a weapon Item Bug;
 *         skips the last-encounter wait without stopping camera or setting route
 * @note no input; all other C980 fields retained. NZVC=$0, X from allocator;
 *       the final positive timer store is not Item Bug allocation status.
 */
UndergroundMineEncounter_CreateSevenForceHandoffAtC980:
    movea.w  #FixedRecordC980, a5
    move.w  #ObjectSelector_UndergroundMineEncounter, recType(a5)
    move.w  #MineCtrl_Phase_SevenForce, UndergroundMineEncounter_ControllerPhase(a5)
    bsr.w  UndergroundMineEncounter_SpawnItemBugVariant8000
    bra.opt  UndergroundMineEncounterWaitForLastEncounter_StartTimer
/*
 * The final ordinary encounter owns auxiliary selector
 * ObjectSelector_MineEncounterFormationSoldier. Once it retires,
 * stop the map camera and release the Mine scene controller's handshake.
 */
UndergroundMineEncounter_WaitForLastEncounter:
    cmpi.w  #ObjectSelector_MineEncounterFormationSoldier, AuxiliaryObjectRecord.w
    beq.opt  UndergroundMineEncounterWaitForLastEncounter_Return
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.l  #0x0, MapCamera_PlaneA_VelocityX.w
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
UndergroundMineEncounterWaitForLastEncounter_StartTimer:
    move.w  #0x40, MineCtrl_PhaseTimer(a5)
UndergroundMineEncounterWaitForLastEncounter_Return:
    rts
/*
 * After 65 eligible calls from seed $40, reuse this fixed record as Seven Force. This is an
 * in-place type transition: the boss is not spawned through a free-record
 * allocator. Selector/private fields change BEFORE CommandStream_Setup executes;
 * this same update does not dispatch Seven Force. Common motion/render/contact
 * and position fields survive. Only the listed private words and vitality clear.
 */
UndergroundMineEncounter_BeginSevenForce:
    subq.w  #0x1, MineCtrl_PhaseTimer(a5)
    bpl.opt  UndergroundMineEncounter_BeginSevenForce_TimerActive
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_SevenForce, BannerMessageListCursor.w
    move.w  #ObjectSelector_SevenForce, recType(a5)
    moveq  #0, d0
    move.w  d0, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  d0, MineCtrl_PhaseTimer(a5)
    move.w  d0, UndergroundMineEncounter_CameraDirection(a5)
    move.w  d0, UndergroundMineEncounter_RoutePhase(a5)
    move.w  d0, MineForm_AnimOrCycleTimer(a5)
    move.w  d0, MineEncounterSoldier_SeedOrAnimationPhase(a5)
    move.w  d0, MineEncounterSoldier_WanderDirection(a5)
    move.w  d0, MineEncounterSoldier_AttackSeed(a5)
    move.w  d0, MineEncounterSoldier_AttackPhase(a5)
    move.w  d0, MineCtrl_TransScratch(a5)
    move.w  d0, MineEncounterSoldier_LinkedRecord(a5)
    move.w  d0, MineCtrl_TransTail(a5)
    move.w  d0, MineEncounterSoldier_StatusFlags(a5)
    move.w  d0, recVitality(a5)
    movea.l  #SevenForce_ResourceCommandList, a0
    move.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movea.l  (a7)+, a5
UndergroundMineEncounter_BeginSevenForce_TimerActive:
    rts

/*
 * Seven Force reuses four physical tile streams also consumed by the attract
 * demo/opening story, but lays them out as one boss-specific VRAM sheet.  The
 * resulting tile-index ranges are $200-$2FF, $300-$3C3, $0B9-$0C4, and
 * $0C5-$1B8 respectively.
 */
SevenForce_ResourceCommandList:
    .2byte  0x0003
    .4byte  SharedSevenForceOpeningStoryTiles_SetA
    .2byte  0x4000
    .2byte  0x0003
    .4byte  SharedSevenForceOpeningStoryTiles_SetB
    .2byte  0x6000
    .2byte  0x0003
    .4byte  SharedSevenForceOpeningStoryTiles_SetC
    .2byte  0x1720
    .2byte  0x0003
    .4byte  SharedSevenForceOpeningStoryTiles_SetD
    .2byte  0x18A0
    .2byte  0xFFFF

/*
 * A2 points at four motion choices.  The primary entry gates the spawn with
 * the RunningRank-indexed frame mask at $033656; the alternate entry uses a
 * fixed 32-frame cadence.
 */
UndergroundMineEncounter_SpawnHorizontalSoldierByRunningRank:
    move.w  SceneFrameCounter.w, d1
    movea.l  #UndergroundMineEncounter_SpawnFrameMasksByRunningRank, a0
    move.w  RunningRank.w, d0
    and.w  (a0, d0.w), d1
    bne.opt  UndergroundMineEncounter_SpawnHorizontalSoldier_Return
    bra.opt  UndergroundMineEncounter_SpawnHorizontalSoldier_CadenceDue
UndergroundMineEncounter_SpawnHorizontalSoldierEvery32Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    bne.opt  UndergroundMineEncounter_SpawnHorizontalSoldier_Return
UndergroundMineEncounter_SpawnHorizontalSoldier_CadenceDue:
    movea.w  #FixedRecordC9E0+0x240, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  UndergroundMineEncounter_SpawnHorizontalSoldier_Return
/*
 * A0 is the allocated object record and A2 is the caller's motion table.
 * Attach its paired display record at A0+$300 without checking that slot.
 * RandomState & 6 selects the $00/$10/$20/$10 attack-row offset, not motion.
 * Selector, option and child display/link writes leave body phase/motion intact;
 * child priority is retained until the parent update replaces it.
 */
UndergroundMineEncounter_InitializeHorizontalSoldierFromMotionScript:
    move.w  #ObjectSelector_MineEncounterHorizontalSoldier, recType(a0)
    movea.w  a0, a1
    adda.w  #0x300, a1
    move.w  #ObjectSelector_InactiveRecord, recType(a1)
    move.w  #RecControl_RenderPacked, recRenderState(a1)
    move.l  #MineFrame_SoldDispInit, recMappingFrame(a1)
    move.w  #0x6C8|VDP_TilePriority, recTileAttributes(a1)
    move.w  #0x0, recWordMappingTimer(a1)
    move.w  a1, MineEncounterSoldier_LinkedRecord(a0)
    move.w  RandomState.w, d0
    andi.w  #0x6, d0
    move.w  (a2, d0.w), PlacementParameter(a0)
UndergroundMineEncounter_SpawnHorizontalSoldier_Return:
    rts

/*
 * Four attack-row byte offsets sampled by the horizontal birth helper.
 */
UndergroundMineEncounter_MotionOffsetPattern:
    .2byte  0x0000
    .2byte  MineEncounterHorizontalSoldier_AttackRow10-MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets
    .2byte  MineEncounterHorizontalSoldier_AttackRow20-MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets
    .2byte  MineEncounterHorizontalSoldier_AttackRow10-MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets
UndergroundMineEncounter_SpawnFrameMasksByRunningRank:
    .2byte  0x01FF
    .2byte  0x00FF
    .2byte  0x007F
    .2byte  0x003F
    .2byte  0x003F
    .2byte  0x001F
    .2byte  0x000F
    .2byte  0x000F

/*
 * Every 64 frames, allocate a MineEncounterVerticalSoldier and attach its display record at
 * A0+$300.  The pool helper starts searching at $FFFFCC80.
 */
UndergroundMineEncounter_SpawnVerticalSoldierEvery64Frames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.opt  UndergroundMineEncounter_SpawnVerticalSoldier_NotDueOrUnavailable
    movea.w  #FixedRecordC9E0+0x2A0, a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  UndergroundMineEncounter_SpawnVerticalSoldier_NotDueOrUnavailable
    move.w  #ObjectSelector_MineEncounterVerticalSoldier, recType(a0)
    movea.w  a0, a1
    adda.w  #0x300, a1
    move.w  #ObjectSelector_InactiveRecord, recType(a1)
    move.w  #RecControl_RenderPacked, recRenderState(a1)
    move.l  #MineFrame_SoldDispInit, recMappingFrame(a1)
    move.b  #0xac, recRenderPriorityBucket(a1)
    move.w  #0x6C8|VDP_TilePriority, recTileAttributes(a1)
    move.w  #0x0, recWordMappingTimer(a1)
    move.w  a1, MineEncounterSoldier_LinkedRecord(a0)
UndergroundMineEncounter_SpawnVerticalSoldier_NotDueOrUnavailable:
    rts
UndergroundMineEncounter_DispatchHorizontalExitPhase:
    movea.w  UndergroundMineEncounter_RoutePhase(a5), a0
    movea.l  UndergroundMineEncounter_HorizontalExitPhaseTable(pc, a0.w), a0
    jmp  (a0)

UndergroundMineEncounter_HorizontalExitPhaseTable:
    .4byte  UndergroundMineEncounter_HorizontalExit_InstallLayout /* phase $00 */
    .4byte  UndergroundMineEncounter_HorizontalExit_OscillateCamera /* phase $04 */
    .4byte  UndergroundMineEncounter_HorizontalExit_FinishCameraMove /* phase $08 */

UndergroundMineEncounter_HorizontalExit_InstallLayout:
    addq.w  #0x4, UndergroundMineEncounter_RoutePhase(a5)
    movea.l  #UndergroundMineEncounter_HorizontalExitSegmentLayout, a0
    moveq  #0, d0
    move.w  #0x120, d1
    bra.w  UndergroundMineEncounter_InstallSegmentLayoutAtDE80
UndergroundMineEncounter_HorizontalExit_OscillateCamera:
    move.w  #0x7a0, d0
    move.w  #0x720, d1
    bsr.w  UndergroundMineEncounter_OscillatePlaneACameraX
    bra.w  UndergroundMineEncounter_AdvanceRoutePhaseWhenDE80RecordsClear
UndergroundMineEncounter_HorizontalExit_FinishCameraMove:
    bset  #UndergroundMine_SoldierBoundaryExitBit, UndergroundMine_SoldierWaveFlags.w
    cmpi.l  #-0x40000, MapCamera_PlaneA_VelocityX.w
    bmi.opt  UndergroundMineEncounter_HorizontalExit_VelocityAtLowerLimit
    subi.l  #0x800, MapCamera_PlaneA_VelocityX.w
UndergroundMineEncounter_HorizontalExit_VelocityAtLowerLimit:
    cmpi.w  #0x640, MapCamera_PlaneA_X.w
    bpl.opt  UndergroundMineEncounter_HorizontalExit_CameraPastTarget
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #0x100, MineCtrl_PhaseTimer(a5)
    move.l  #0x0, MapCamera_PlaneA_VelocityX.w
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
    move.w  #0x228, FixedRecordC9E0.w
    move.w  #0x2, MineEncounterLinkedPair_PlacementOption.w
UndergroundMineEncounter_HorizontalExit_CameraPastTarget:
    rts
UndergroundMineEncounter_DispatchVerticalExitPhase:
    movea.w  UndergroundMineEncounter_RoutePhase(a5), a0
    movea.l  UndergroundMineEncounter_VerticalExitPhaseTable(pc, a0.w), a0
    jmp  (a0)

UndergroundMineEncounter_VerticalExitPhaseTable:
    .4byte  UndergroundMineEncounter_VerticalExit_InstallLayout /* phase $00 */
    .4byte  UndergroundMineEncounter_VerticalExit_OscillateCamera /* phase $04 */
    .4byte  UndergroundMineEncounter_VerticalExit_FinishCameraMove /* phase $08 */

UndergroundMineEncounter_VerticalExit_InstallLayout:
    addq.w  #0x4, UndergroundMineEncounter_RoutePhase(a5)
    movea.l  #UndergroundMineEncounter_VerticalExitSegmentLayout, a0
    move.w  #0xf0, d0
    moveq  #0, d1
    bra.w  UndergroundMineEncounter_InstallSegmentLayoutAtDE80
UndergroundMineEncounter_VerticalExit_OscillateCamera:
    move.w  #0x380, d0
    move.w  #0x370, d1
    bsr.w  UndergroundMineEncounter_OscillatePlaneACameraY
    bra.w  UndergroundMineEncounter_AdvanceRoutePhaseWhenDE80RecordsClear
UndergroundMineEncounter_VerticalExit_FinishCameraMove:
    bset  #UndergroundMine_SoldierBoundaryExitBit, UndergroundMine_SoldierWaveFlags.w
    cmpi.l  #-0x40000, MapCamera_PlaneA_VelocityY.w
    bmi.opt  UndergroundMineEncounter_VerticalExit_VelocityAtLowerLimit
    subi.l  #0x800, MapCamera_PlaneA_VelocityY.w
UndergroundMineEncounter_VerticalExit_VelocityAtLowerLimit:
    cmpi.w  #0x200, MapCamera_PlaneA_Y.w
    bpl.opt  UndergroundMineEncounter_VerticalExit_CameraPastTarget
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    move.w  #0x80, MineCtrl_PhaseTimer(a5)
    move.l  #0x0, MapCamera_PlaneA_VelocityY.w
    move.w  #UndergroundMine_RouteModeTailsOrEagle, UndergroundMine_RouteModeOffset.w
UndergroundMineEncounter_VerticalExit_CameraPastTarget:
    rts
UndergroundMineEncounter_DispatchSegmentSequencePhase:
    movea.w  UndergroundMineEncounter_RoutePhase(a5), a0
    movea.l  UndergroundMineEncounter_SegmentSequencePhaseTable(pc, a0.w), a0
    jmp  (a0)

UndergroundMineEncounter_SegmentSequencePhaseTable:
    .4byte  UndergroundMineEncounter_SegmentSequence_InstallFirstLayout /* phase $00 */
    .4byte  UndergroundMineEncounter_SegmentSequence_OscillateFirstGap /* phase $04 */
    .4byte  UndergroundMineEncounter_SegmentSequence_InstallSecondLayout /* phase $08 */
    .4byte  UndergroundMineEncounter_SegmentSequence_OscillateSecondGap /* phase $0C */
    .4byte  UndergroundMineEncounter_SegmentSequence_InstallThirdLayout /* phase $10 */
    .4byte  UndergroundMineEncounter_SegmentSequence_OscillateThirdGap /* phase $14 */
    .4byte  UndergroundMineEncounter_SegmentSequence_InstallFinalLayouts /* phase $18 */

UndergroundMineEncounter_SegmentSequence_InstallFirstLayout:
    addq.w  #0x4, UndergroundMineEncounter_RoutePhase(a5)
    movea.l  #UndergroundMineEncounter_SegmentSequenceLayout_First, a0
    bsr.w  UndergroundMineEncounter_InstallDefaultSegmentLayout
UndergroundMineEncounter_SegmentSequence_OscillateFirstGap:
    move.w  #0x11a0, d0
    move.w  #0x1180, d1
    bsr.opt  UndergroundMineEncounter_OscillatePlaneACameraX
    bra.w  UndergroundMineEncounter_AdvanceRoutePhaseWhenDE80RecordsClear
UndergroundMineEncounter_SegmentSequence_InstallSecondLayout:
    addq.w  #0x4, UndergroundMineEncounter_RoutePhase(a5)
    movea.l  #UndergroundMineEncounter_SegmentSequenceLayout_Second, a0
    bsr.w  UndergroundMineEncounter_InstallDefaultSegmentLayout
UndergroundMineEncounter_SegmentSequence_OscillateSecondGap:
    move.w  #0x12a0, d0
    move.w  #0x1280, d1
    bsr.opt  UndergroundMineEncounter_OscillatePlaneACameraX
    bra.w  UndergroundMineEncounter_AdvanceRoutePhaseWhenDE80RecordsClear
UndergroundMineEncounter_SegmentSequence_InstallThirdLayout:
    addq.w  #0x4, UndergroundMineEncounter_RoutePhase(a5)
    movea.l  #UndergroundMineEncounter_SegmentSequenceLayout_Third, a0
    bsr.w  UndergroundMineEncounter_InstallDefaultSegmentLayout
UndergroundMineEncounter_SegmentSequence_OscillateThirdGap:
    move.w  #0x13a0, d0
    move.w  #0x1380, d1
    bsr.opt  UndergroundMineEncounter_OscillatePlaneACameraX
    bra.w  UndergroundMineEncounter_AdvanceRoutePhaseWhenDE80RecordsClear
UndergroundMineEncounter_SegmentSequence_InstallFinalLayouts:
    addq.w  #0x4, UndergroundMineEncounter_ControllerPhase(a5)
    bset  #UndergroundMine_SoldierBoundaryExitBit, UndergroundMine_SoldierWaveFlags.w
    movea.l  #UndergroundMineEncounter_SegmentSequenceLayout_FinalEncounter, a0
    moveq  #0, d0
    move.w  #0x120, d1
    movea.w  #AuxiliaryObjectRecord, a1
    move.w  #AuxiliarySpriteCache_LowVram, recCachedTileDestination(a1)
    bsr.w  UndergroundMineEncounter_InstallSegmentLayoutAtA1
    movea.l  #UndergroundMineEncounter_SegmentSequenceLayout_FinalSupport, a0
    bra.w  UndergroundMineEncounter_InstallDefaultSegmentLayout
/*
 * Oscillate Plane A camera X between caller bounds D1/D0, using field $4A as
 * direction and asymmetric acceleration limits.
 */
UndergroundMineEncounter_OscillatePlaneACameraX:
    move.w  UndergroundMineEncounter_CameraDirection(a5), d2
    bne.opt  UndergroundMineEncounter_OscillatePlaneACameraX_ReverseDirection
    cmp.w  MapCamera_PlaneA_X.w, d0
    bpl.opt  UndergroundMineEncounter_OscillatePlaneACameraX_WithinUpperBound
    move.w  #0x2, UndergroundMineEncounter_CameraDirection(a5)
UndergroundMineEncounter_OscillatePlaneACameraX_WithinUpperBound:
    cmpi.l  #0x22000, MapCamera_PlaneA_VelocityX.w
    bpl.opt  UndergroundMineEncounter_OscillatePlaneACameraX_PositiveVelocityCapped
    addi.l  #0x1000, MapCamera_PlaneA_VelocityX.w
UndergroundMineEncounter_OscillatePlaneACameraX_PositiveVelocityCapped:
    rts
UndergroundMineEncounter_OscillatePlaneACameraX_ReverseDirection:
    cmp.w  MapCamera_PlaneA_X.w, d1
    bmi.opt  UndergroundMineEncounter_OscillatePlaneACameraX_WithinLowerBound
    move.w  #0x0, UndergroundMineEncounter_CameraDirection(a5)
UndergroundMineEncounter_OscillatePlaneACameraX_WithinLowerBound:
    cmpi.l  #-0x18000, MapCamera_PlaneA_VelocityX.w
    bmi.opt  UndergroundMineEncounter_OscillatePlaneACameraX_NegativeVelocityCapped
    subi.l  #0x800, MapCamera_PlaneA_VelocityX.w
UndergroundMineEncounter_OscillatePlaneACameraX_NegativeVelocityCapped:
    rts
UndergroundMineEncounter_OscillatePlaneACameraY:
    move.w  UndergroundMineEncounter_CameraDirection(a5), d2
    bne.opt  UndergroundMineEncounter_OscillatePlaneACameraY_ReverseDirection
    cmp.w  MapCamera_PlaneA_Y.w, d0
    bpl.opt  UndergroundMineEncounter_OscillatePlaneACameraY_WithinUpperBound
    move.w  #0x2, UndergroundMineEncounter_CameraDirection(a5)
UndergroundMineEncounter_OscillatePlaneACameraY_WithinUpperBound:
    cmpi.l  #0x22000, MapCamera_PlaneA_VelocityY.w
    bpl.opt  UndergroundMineEncounter_OscillatePlaneACameraY_PositiveVelocityCapped
    addi.l  #0x1000, MapCamera_PlaneA_VelocityY.w
UndergroundMineEncounter_OscillatePlaneACameraY_PositiveVelocityCapped:
    rts
UndergroundMineEncounter_OscillatePlaneACameraY_ReverseDirection:
    cmp.w  MapCamera_PlaneA_Y.w, d1
    bmi.opt  UndergroundMineEncounter_OscillatePlaneACameraY_WithinLowerBound
    move.w  #0x0, UndergroundMineEncounter_CameraDirection(a5)
UndergroundMineEncounter_OscillatePlaneACameraY_WithinLowerBound:
    cmpi.l  #-0x18000, MapCamera_PlaneA_VelocityY.w
    bmi.opt  UndergroundMineEncounter_OscillatePlaneACameraY_NegativeVelocityCapped
    subi.l  #0x800, MapCamera_PlaneA_VelocityY.w
UndergroundMineEncounter_OscillatePlaneACameraY_NegativeVelocityCapped:
    rts
UndergroundMineEncounter_InstallDefaultSegmentLayout:
    moveq  #0, d0
    move.w  #0x120, d1
/*
 * A0 walks WORD rows (worldX, worldY, variant offset, tile flags, vitality),
 * terminated by worldX=$FFFF. D0/D1 supply integer screen XY. Writes selector,
 * phase and those five fields only, without allocation/capacity/clear checks.
 * DE80 layouts overwrite consecutive slots; final battle uses D100..D3A0.
 */
UndergroundMineEncounter_InstallSegmentLayoutAtDE80:
    movea.w  #ObjectPoolDE80Start, a1
UndergroundMineEncounter_InstallSegmentLayoutAtA1:
    move.w  (a0)+, d2
    cmpi.w  #0xffff, d2
    beq.opt  UndergroundMineEncounter_InstallSegmentLayout_LayoutTerminatorReached
    move.w  d2, MineEncounterFormationSoldier_WorldXAnchor(a1)
    move.w  (a0)+, MineEncounterFormationSoldier_WorldYAnchor(a1)
    move.w  (a0)+, MineForm_EncounterVar(a1)
    move.w  (a0)+, MineForm_LayoutTileAttr(a1)
    move.w  (a0)+, recVitality(a1)
    move.w  d0, recScreenX(a1)
    move.w  d1, recScreenY(a1)
    move.w  #ObjectSelector_MineEncounterFormationSoldier, recType(a1)
    move.w  #MineForm_Phase_InitVar, MineEncounterFormationSoldier_LifecyclePhase(a1)
    lea.l  ObjectRecordSize(a1), a1
    bra.opt  UndergroundMineEncounter_InstallSegmentLayoutAtA1
UndergroundMineEncounter_InstallSegmentLayout_LayoutTerminatorReached:
    rts
UndergroundMineEncounter_InstallSegmentLayoutAtD100:
    moveq  #0, d0
    move.w  #0x120, d1
    movea.w  #ObjectPoolCE00Start+0x300, a1
    bra.opt  UndergroundMineEncounter_InstallSegmentLayoutAtA1

/*
 * segment layout records consumed from a0 by $033904.
 */
UndergroundMineEncounter_HorizontalExitSegmentLayout:
    .2byte  0x08DA
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0B00
    .2byte  0x0028
    .2byte  0x091A
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x2B00
    .2byte  0x0050
    .2byte  0x095A
    .2byte  0x0000
    .2byte  0x000E
    .2byte  0x0B00
    .2byte  0x0028
    .2byte  0xFFFF
UndergroundMineEncounter_VerticalExitSegmentLayout:
    .2byte  0x0000
    .2byte  0x04C8
    .2byte  0x0002
    .2byte  0x2B00
    .2byte  0x0050
    .2byte  0x0000
    .2byte  0x04E0
    .2byte  0x0002
    .2byte  0x2B00
    .2byte  0x0028
    .2byte  0x0000
    .2byte  0x0500
    .2byte  0x0002
    .2byte  0x2B00
    .2byte  0x0028
    .2byte  0xFFFF
UndergroundMineEncounter_SegmentSequenceLayout_First:
    .2byte  0x12D8
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0B00
    .2byte  0x0050
    .2byte  0x1318
    .2byte  0x0000
    .2byte  0x000E
    .2byte  0x0B00
    .2byte  0x0028
    .2byte  0x1358
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x2B00
    .2byte  0x0028
    .2byte  0xFFFF
UndergroundMineEncounter_SegmentSequenceLayout_Second:
    .2byte  0x13D8
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x2B00
    .2byte  0x0050
    .2byte  0x1418
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0B00
    .2byte  0x0028
    .2byte  0x1458
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0B00
    .2byte  0x0028
    .2byte  0xFFFF
UndergroundMineEncounter_SegmentSequenceLayout_Third:
    .2byte  0x14D8
    .2byte  0x0000
    .2byte  0x000E
    .2byte  0x0B00
    .2byte  0x003C
    .2byte  0x1518
    .2byte  0x0000
    .2byte  0x0010
    .2byte  0x2B00
    .2byte  0x0078
    .2byte  0x1558
    .2byte  0x0000
    .2byte  0x000E
    .2byte  0x0B00
    .2byte  0x003C
    .2byte  0xFFFF
UndergroundMineEncounter_SegmentSequenceLayout_FinalEncounter:
    .2byte  0x16E0
    .2byte  0x0008
    .2byte  0x0004
    .2byte  0x0801
    .2byte  0x0300
    .2byte  0xFFFF
UndergroundMineEncounter_SegmentSequenceLayout_FinalSupport:
    .2byte  0x15D8
    .2byte  0x0000
    .2byte  0x0008
    .2byte  0x0B00
    .2byte  0x0000
    .2byte  0x1610
    .2byte  0x0000
    .2byte  0x0006
    .2byte  0x0300
    .2byte  0x0000
    .2byte  0x1658
    .2byte  0x0000
    .2byte  0x0008
    .2byte  0x0B00
    .2byte  0x0000
    .2byte  0xFFFF
UndergroundMineEncounter_SegmentSequenceLayout_FinalBattle:
    .2byte  0x16BC
    .2byte  0x011C
    .2byte  0x000A
    .2byte  0x0300
    .2byte  0x00A0
    .2byte  0x16D8
    .2byte  0x0128
    .2byte  0x000A
    .2byte  0x0300
    .2byte  0x008C
    .2byte  0x16E4
    .2byte  0x0120
    .2byte  0x0006
    .2byte  0x0B00
    .2byte  0x00A0
    .2byte  0x16A0
    .2byte  0x00DE
    .2byte  0x000C
    .2byte  0x8B00
    .2byte  0x0008
    .2byte  0x1680
    .2byte  0x00E8
    .2byte  0x000C
    .2byte  0x8B00
    .2byte  0x0000
    .2byte  0x1668
    .2byte  0x011C
    .2byte  0x000C
    .2byte  0x0300
    .2byte  0x0004
    .2byte  0x16C0
    .2byte  0x00DE
    .2byte  0x000C
    .2byte  0x0300
    .2byte  0x0010
    .2byte  0x167C
    .2byte  0x0138
    .2byte  0x000C
    .2byte  0x8B00
    .2byte  0x000C
    .2byte  0xFFFF

/*
 * Advance the controller route phase only after all four DE80-pool records have
 * cleared their type words.
 */
UndergroundMineEncounter_AdvanceRoutePhaseWhenDE80RecordsClear:
    movea.l  #ObjectPoolDE80Start, a0
    move.w  #0x3, d7
UndergroundMineEncounter_CheckDE80PoolRecordLoop:
    cmpi.w  #ObjectSelector_EmptyRecord, recType(a0)
    bne.opt  UndergroundMineEncounter_DE80PoolRecordStillActive
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, UndergroundMineEncounter_CheckDE80PoolRecordLoop
    addq.w  #0x4, UndergroundMineEncounter_RoutePhase(a5)
UndergroundMineEncounter_DE80PoolRecordStillActive:
    rts
UndergroundMineEncounter_SpawnItemBugVariant8004:
    move.w  #(ItemBug_KeepConfiguredXFlag+ItemBug_HealthPickupFlag), d7
    bra.opt  UndergroundMineEncounter_SpawnItemBugVariant
UndergroundMineEncounter_SpawnItemBugVariant8000:
    move.w  #ItemBug_KeepConfiguredXFlag, d7
UndergroundMineEncounter_SpawnItemBugVariant:
    jsr  FindFreeRecord_C800.l
    bne.opt  UndergroundMineEncounter_SpawnItemBug_Complete
    move.w  #ObjectSelector_UndergroundMineItemBugVariant, recType(a0)
    move.w  d7, ItemBug_PlacementFlags(a0)
    move.w  #0x1c0, recScreenX(a0)
    move.w  #0x110, recScreenY(a0)
UndergroundMineEncounter_SpawnItemBug_Complete:
    rts
/*
 * @input A5.l horizontal-pattern Mine encounter Soldier record
 * @trash A0 A1 A2 A6 D0 D1 D2 D3 D5 D6 D7
 * @effect advances patrol, aimed fire, vertical passes, contact charge, defeat, and retirement
 * @evidence Confirmed
 *
 * @note phase $00..$3C in steps of four, placement $00/$10/$20; +5A is an
 *       unchecked sign-extended companion pointer. A5/SP preserved; CCR has no
 *       status meaning. Priority writes precede even phase-zero initialization.
 *       Scene forced defeat returns before dispatch; negative vitality instead
 *       awards 352 to each active player and runs the new drift phase this call.
 *       Guard BTST #8 on memory tests high-byte bit 0; patrol clears it,
 *       conversion does not set it. Partial child failure can leave the prior
 *       phase/motion in the vertical-exit setup. Shared renderer/cull handles
 *       EC00/CE00; normal boundary retirement marks both records $1000.
 */
MineEncounterHorizontalSoldier_Update:
    addq.w  #0x1, MineEncounterSoldier_SeedOrAnimationPhase(a5)
    movea.w  MineEncounterSoldier_LinkedRecord(a5), a6
    move.w  MineEncounterSoldier_SeedOrAnimationPhase(a5), d0
    asl.w  #0x2, d0
    andi.w  #0xc, d0
    addi.w  #0xa0, d0
    move.b  d0, recRenderPriorityBucket(a5)
    subq.w  #0x4, d0
    move.b  d0, recRenderPriorityBucket(a6)
    btst  #MineSold_DefeatGuardBit, MineEncounterSoldier_StatusFlags(a5)
    bne.opt  MineEncounterHorizontalSoldier_CheckContactAfterDefeatGuard
    btst  #UndergroundMine_ForceSoldierDefeatBit, UndergroundMine_SoldierWaveFlags.w
    bne.w  MineEncounterHorizontalSoldier_ConvertToDefeatedForm
    move.w  recVitality(a5), d0
    bpl.opt  MineEncounterHorizontalSoldier_CheckContactAfterDefeatGuard
    bsr.w  MineEncounterHorizontalSoldier_AwardScoreAndConvertToDefeatedForm
    bra.opt  MineEncounterHorizontalSoldier_DispatchLifecyclePhaseAfterFrame
MineEncounterHorizontalSoldier_CheckContactAfterDefeatGuard:
    btst  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    bne.opt  MineEncounterHorizontalSoldier_DispatchLifecyclePhaseAfterFrame
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  MineEncounterHorizontalSoldier_DispatchLifecyclePhaseAfterFrame
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalCharge
MineEncounterHorizontalSoldier_DispatchLifecyclePhaseAfterFrame:
    movea.w  MineEncounterSoldier_LifecyclePhase(a5), a0
    movea.l  MineEncounterHorizontalSoldier_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MineEncounterHorizontalSoldier_LifecyclePhaseTable:
    .4byte  MineEncounterHorizontalSoldier_Initialize /* phase $00 */
    .4byte  MineEncounterHorizontalSoldier_PatrolAndChooseAttack /* phase $04 */
    .4byte  MineEncounterHorizontalSoldier_MoveUpToAttackHeight /* phase $08 */
    .4byte  MineEncounterHorizontalSoldier_MoveDownToAttackHeight /* phase $0C */
    .4byte  MineEncounterHorizontalSoldier_RecoverAfterVerticalPass /* phase $10 */
    .4byte  MineEncounterHorizontalSoldier_AimAndFire /* phase $14 */
    .4byte  MineEncounterHorizontalSoldier_AttackCooldown /* phase $18 */
    .4byte  MineEncounterHorizontalSoldier_DriftLeftAndDown /* phase $1C */
    .4byte  MineEncounterHorizontalSoldier_DriftLeftAndUp /* phase $20 */
    .4byte  MineEncounterHorizontalSoldier_BounceAtLeftBoundary /* phase $24 */
    .4byte  MineEncounterHorizontalSoldier_SpawnTrailThenDriftDown /* phase $28 */
    .4byte  MineEncounterHorizontalSoldier_SpawnTrailThenDriftUp /* phase $2C */
    .4byte  MineEncounterHorizontalSoldier_MoveDownToGroundAndPatrol /* phase $30 */
    .4byte  MineEncounterHorizontalSoldier_MoveUpToCeilingAndPatrol /* phase $34 */
    .4byte  MineEncounterHorizontalSoldier_MoveDownToGroundAndRecover /* phase $38 */
    .4byte  MineEncounterHorizontalSoldier_MoveUpToCeilingAndRecover /* phase $3C */

MineEncounterHorizontalSoldier_Initialize:
    move.w  #0x300|VDP_TilePriority, recTileAttributes(a5)
    move.w  RandomState.w, d0
    move.w  d0, MineEncounterSoldier_SeedOrAnimationPhase(a5)
    add.w  SceneFrameCounter.w, d0
    move.w  d0, MineEncounterSoldier_AttackPhase(a5)
    move.b  RandomState.w, d0
    andi.w  #0xf, d0
    addi.w  #0x10, d0
    move.w  d0, recVitality(a5)
    move.b  RandomState_Byte2.w, d0
    andi.w  #0xf, d0
    move.w  d0, MineEncounterSoldier_AttackSeed(a5)
    move.w  RandomState.w, d0
    move.w  d0, d1
    asr.w  #0x4, d1
    andi.w  #0x2, d0
    andi.w  #0x2, d1
    movea.l  #MineEncounterHorizontalSoldier_SpawnPositionXByVariant, a0
    movea.l  #MineEncounterHorizontalSoldier_SpawnPositionYByVariant, a1
    move.w  (a0, d0.w), recScreenX(a5)
    move.w  (a1, d1.w), recScreenY(a5)
    bsr.w  MineEncounterHorizontalSoldier_InitializeFacingAndEnterPatrol
    rts
/* Independent random bits select one X and one Y WORD; not executable code. */
MineEncounterHorizontalSoldier_SpawnPositionXByVariant:
    .2byte  0x01C0, 0x0080
MineEncounterHorizontalSoldier_SpawnPositionYByVariant:
    .2byte  0x013F, 0x00B1
MineEncounterHorizontalSoldier_UnusedSpawnTableReturn:
    rts
MineEncounterHorizontalSoldier_PatrolAndChooseAttack:
    btst  #UndergroundMine_SoldierBoundaryExitBit, UndergroundMine_SoldierWaveFlags.w
    beq.opt  MineEncounterHorizontalSoldier_PatrolBoundaryClear
    bsr.w  MineEncounterHorizontalSoldier_EnterBoundaryBounce
    move.w  #0x0, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_PatrolBoundaryClear:
    bsr.w  MineEncounterHorizontalSoldier_UpdateHorizontalWander
    bsr.w  MineEncounterHorizontalSoldier_ChooseAttackByNearestPlayer
    move.w  #0x0, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_MoveUpToAttackHeight:
    bsr.w  MineEncounterHorizontalSoldier_SteerHorizontalVelocity
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_KeepAttackHeightFacing
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
MineEncounterHorizontalSoldier_KeepAttackHeightFacing:
    subi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0xb9, recScreenY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_KeepAscendingMuzzle
    move.l  #0x0, recMotionY(a5)
    move.w  #0xb1, recScreenY(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalPassRecovery
MineEncounterHorizontalSoldier_KeepAscendingMuzzle:
    move.w  #0x4, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_MoveDownToAttackHeight:
    bsr.w  MineEncounterHorizontalSoldier_SteerHorizontalVelocity
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_KeepDescendingFacing
    bclr  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
MineEncounterHorizontalSoldier_KeepDescendingFacing:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0x137, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_KeepDescendingMuzzle
    move.l  #0x0, recMotionY(a5)
    move.w  #0x13f, recScreenY(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalPassRecovery
MineEncounterHorizontalSoldier_KeepDescendingMuzzle:
    move.w  #0x4, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_RecoverAfterVerticalPass:
    bsr.w  MineEncounterHorizontalSoldier_SteerHorizontalVelocity
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueVerticalRecovery
    bsr.w  MineEncounterHorizontalSoldier_EnterPatrol
MineEncounterHorizontalSoldier_ContinueVerticalRecovery:
    move.w  #0x2, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_AimAndFire:
    bsr.w  MineEncounterHorizontalSoldier_SteerHorizontalVelocity
    jsr  PickTargetPlayerByRecordAddress.l
    movea.l  #TargetingLaunchSupport_MineSoldierDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_MineSoldierMuzzleOffsets, a2
    move.w  #0x1a0, d7
    jsr  TargetingLaunchSupport_FaceTargetWithVerticalFold.l
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueAimAndFire
    move.w  #0x10, MineEncounterSoldier_ActionTimer(a5)
    addq.w  #0x4, MineEncounterSoldier_LifecyclePhase(a5)
    jsr  TargetingLaunchSupport_AllocateAndPlaceAtMuzzle.l
MineEncounterHorizontalSoldier_ContinueAimAndFire:
    move.w  #0x0, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_AttackCooldown:
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueAttackCooldown
    bsr.w  MineEncounterHorizontalSoldier_EnterPatrol
MineEncounterHorizontalSoldier_ContinueAttackCooldown:
    move.w  #0x0, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_SpawnTrailThenDriftDown:
    bsr.w  MineEncounterHorizontalSoldier_SpawnTrailDebrisEveryFourFrames
MineEncounterHorizontalSoldier_DriftLeftAndDown:
    subi.l  #0x8000, recMotionX(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueDownwardTrailDrift
    move.l  #MineEncounter_SoldierTrail_DriftMappingFrame, recMappingFrame(a5)
MineEncounterHorizontalSoldier_ContinueDownwardTrailDrift:
    addi.l  #0x2000, recMotionY(a5)
    rts
MineEncounterHorizontalSoldier_SpawnTrailThenDriftUp:
    bsr.w  MineEncounterHorizontalSoldier_SpawnTrailDebrisEveryFourFrames
MineEncounterHorizontalSoldier_DriftLeftAndUp:
    subi.l  #0x8000, recMotionX(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ContinueUpwardTrailDrift
    move.l  #MineEncounter_SoldierTrail_DriftMappingFrame, recMappingFrame(a5)
MineEncounterHorizontalSoldier_ContinueUpwardTrailDrift:
    subi.l  #0x2000, recMotionY(a5)
    rts
MineEncounterHorizontalSoldier_BounceAtLeftBoundary:
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueBoundaryDrift
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #RecControl_Retire, recRenderState(a6)
    rts
MineEncounterHorizontalSoldier_ContinueBoundaryDrift:
    subi.l  #0x2000, recMotionX(a5)
    move.w  #0x0, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterHorizontalSoldier_MoveDownToGroundAndPatrol:
    bsr.w  MineEncounterHorizontalSoldier_SteerHorizontalVelocity
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ContinueGroundPatrol
    cmpi.w  #0x13d, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ContinueGroundPatrol
    move.l  #0x0, recMotionY(a5)
    move.w  #0x13f, recScreenY(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterPatrol
MineEncounterHorizontalSoldier_ContinueGroundPatrol:
    bra.w  MineEncounterMuzzlePair_SetMuzzleY0148
MineEncounterHorizontalSoldier_MoveUpToCeilingAndPatrol:
    bsr.w  MineEncounterHorizontalSoldier_SteerHorizontalVelocity
    subi.l  #0x4000, recMotionY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueCeilingPatrol
    cmpi.w  #0xb3, recScreenY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueCeilingPatrol
    move.l  #0x0, recMotionY(a5)
    move.w  #0xb1, recScreenY(a5)
    bsr.opt  MineEncounterHorizontalSoldier_EnterPatrol
MineEncounterHorizontalSoldier_ContinueCeilingPatrol:
    bra.w  MineEncounterMuzzlePair_SetMuzzleY00A8
MineEncounterHorizontalSoldier_MoveDownToGroundAndRecover:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ContinueGroundRecovery
    cmpi.w  #0x13d, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ContinueGroundRecovery
    move.l  #0x0, recMotionY(a5)
    move.w  #0x13f, recScreenY(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalPassRecovery
MineEncounterHorizontalSoldier_ContinueGroundRecovery:
    bra.w  MineEncounterMuzzlePair_SetMuzzleY0148
MineEncounterHorizontalSoldier_MoveUpToCeilingAndRecover:
    subi.l  #0x4000, recMotionY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueCeilingRecovery
    cmpi.w  #0xb3, recScreenY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ContinueCeilingRecovery
    move.l  #0x0, recMotionY(a5)
    move.w  #0xb1, recScreenY(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalPassRecovery
MineEncounterHorizontalSoldier_ContinueCeilingRecovery:
    bra.w  MineEncounterMuzzlePair_SetMuzzleY00A8
MineEncounterHorizontalSoldier_InitializeFacingAndEnterPatrol:
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  MineEncounterHorizontalSoldier_EnterPatrolWithFacing
    ori.w  #VDP_TileVFlip, recTileAttributes(a5)
    bra.opt  MineEncounterHorizontalSoldier_EnterPatrol
MineEncounterHorizontalSoldier_EnterPatrolWithFacing:
    andi.w  #VDP_TileVFlipClearMask, recTileAttributes(a5)
MineEncounterHorizontalSoldier_EnterPatrol:
    move.w  #MineHSold_Phase_Patrol, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x20, d0
    move.w  d0, MineEncounterSoldier_ActionTimer(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineEncounter_Soldier_PatrolMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MineEncounterSoldier_AttachedRecord(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    bclr  #MineSold_DefeatGuardBit, MineEncounterSoldier_StatusFlags(a5)
    bclr  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    rts
MineEncounterHorizontalSoldier_EnterVerticalSweep:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineEncounter_Soldier_PatrolMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    bset  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_SelectAscendingVerticalPass
    move.w  #MineHSold_Phase_MoveUp, MineEncounterSoldier_LifecyclePhase(a5)
    rts
MineEncounterHorizontalSoldier_SelectAscendingVerticalPass:
    move.w  #MineHSold_Phase_MoveDown, MineEncounterSoldier_LifecyclePhase(a5)
    rts
MineEncounterHorizontalSoldier_EnterVerticalPassRecovery:
    move.w  #0xc, MineEncounterSoldier_ActionTimer(a5)
    move.w  #MineHSold_Phase_Recover, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_ApplyMotionX, recRenderState(a5)
    move.l  #MineAnim_SoldVertRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MineEncounterSoldier_AttachedRecord(a5)
    bclr  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
MineEncounterHorizontalSoldier_EnterAimingAttack:
    move.w  #0x3c, MineEncounterSoldier_ActionTimer(a5)
    move.w  #MineHSold_Phase_AimFire, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionX, recRenderState(a5)
    move.l  #MineEncounter_Soldier_AimingMappingFrame, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bclr  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
MineEncounterHorizontalSoldier_EnterBoundaryBounce:
    move.w  #MineHSold_Phase_LeftBnc, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_ApplyMotionX, recRenderState(a5)
    move.l  #MineEncounter_Soldier_PatrolMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MineEncounterSoldier_AttachedRecord(a5)
    bset  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
MineEncounterHorizontalSoldier_EnterVerticalCharge:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineAnim_SoldVertCharge, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MineEncounterSoldier_AttachedRecord(a5)
    bset  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_SelectAscendingVerticalCharge
    move.w  #MineHSold_Phase_GroundPat, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #-0x20000, recMotionY(a5)
    rts
MineEncounterHorizontalSoldier_SelectAscendingVerticalCharge:
    move.w  #MineHSold_Phase_CeilPat, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #0x20000, recMotionY(a5)
    rts
MineEncounterHorizontalSoldier_EnterVerticalExitSweep:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineAnim_SoldVertExit, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bset  #MineSold_SweepingBit, MineEncounterSoldier_StatusFlags(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    btst  #0x7, recMotionX(a5)
    bne.opt  MineEncounterHorizontalSoldier_FlipAttachedChildForNegativeVelocity
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  MineEncounterHorizontalSoldier_SpawnVerticalExitChild
MineEncounterHorizontalSoldier_FlipAttachedChildForNegativeVelocity:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
MineEncounterHorizontalSoldier_SpawnVerticalExitChild:
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterHorizontalSoldier_ContinueVerticalExitWithoutChild
    move.w  #0x40, ParentLinkedOffsetEffect_Lifetime(a0)
    move.w  a5, ParentLinkedOffsetEffect_ParentRecord(a0)
    move.w  a0, MineEncounterSoldier_AttachedRecord(a5)
    move.w  #ObjectSelector_ParentLinkedOffsetEffect, recType(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-4, 3, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.w  #0x4, recDamage(a0)
    move.w  #0x0, ParentLinkedOffsetEffect_OffsetX(a0)
    move.w  #0x0, ParentLinkedOffsetEffect_OffsetY(a0)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_StartDescendingVerticalExit
    move.w  #MineHSold_Phase_GroundRec, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #-0x60000, recMotionY(a5)
    rts
MineEncounterHorizontalSoldier_StartDescendingVerticalExit:
    move.w  #MineHSold_Phase_CeilRec, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #0x60000, recMotionY(a5)
MineEncounterHorizontalSoldier_ContinueVerticalExitWithoutChild:
    rts
MineEncounterHorizontalSoldier_AwardScoreAndConvertToDefeatedForm:
    move.l  #0x160, d0 /* 160 pts (BCD) */
    jsr  AwardScore.l
MineEncounterHorizontalSoldier_ConvertToDefeatedForm:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recVitality(a5)
    move.w  #RecControl_RenderMovingPackedCulled, recRenderState(a5)
    move.l  #MineEncounter_Soldier_DefeatMappingFrame, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x2, recMotionX(a5)
    move.w  #0x0, MineEncounterSoldier_AttachedRecord(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.opt  MineEncounterHorizontalSoldier_ConvertToDefeatWithSound
    move.w  #ObjectSelector_RandomRadialSpreadEmitter, recType(a6)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ConvertToDefeatWithUpwardBurst
    move.w  #MineHSold_Phase_DriftLD, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #-0x60000, recMotionY(a5)
    move.w  #0x120, MineEncounterMuzzlePair_AnglePhase(a6)
    rts
MineEncounterHorizontalSoldier_ConvertToDefeatWithUpwardBurst:
    move.w  #MineHSold_Phase_DriftLU, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #0x60000, recMotionY(a5)
    move.w  #0xe0, MineEncounterMuzzlePair_AnglePhase(a6)
    rts
MineEncounterHorizontalSoldier_ConvertToDefeatWithSound:
    move.b  #0xc6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #RecControl_Retire, recRenderState(a6)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ConvertToDefeatWithDownwardBurst
    move.w  #MineHSold_Phase_TrailDown, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #-0x60000, recMotionY(a5)
    rts
MineEncounterHorizontalSoldier_ConvertToDefeatWithDownwardBurst:
    move.w  #MineHSold_Phase_TrailUp, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #0x60000, recMotionY(a5)
    rts
MineEncounterMuzzlePair_ConfigureMuzzleFromParent:
/*
 * D0 is an even variant index. Position the linked object in A6 relative
 * to parent A5, mirror both offsets with the parent's facing flags, select
 * the matching animation descriptor, and inherit its render attributes.
 */
    movea.l  #MineEncounterMuzzlePair_MuzzleOffsetsX, a0
    move.w  (a0, d0.w), d2
    move.w  recScreenX(a5), d1
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MineEncounterMuzzlePair_ContinueMuzzleXPlacement
    eori.w  #0xffff, d2
    addq.w  #0x1, d2
MineEncounterMuzzlePair_ContinueMuzzleXPlacement:
    add.w  d2, d1
    move.w  d1, recScreenX(a6)
    movea.l  #MineEncounterMuzzlePair_MuzzleOffsetsY, a0
    move.w  (a0, d0.w), d2
    move.w  recScreenY(a5), d1
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MineEncounterMuzzlePair_ContinueMuzzleYPlacement
    eori.w  #0xffff, d2
    addq.w  #0x1, d2
MineEncounterMuzzlePair_ContinueMuzzleYPlacement:
    add.w  d2, d1
    move.w  d1, recScreenY(a6)
    movea.l  #MineEncounterMuzzlePair_MuzzleAnimationDescriptors, a0
    asl.w  #0x1, d0
    move.l  (a0, d0.w), recMappingFrame(a6)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TilePriority|VDP_TileFlipMask, d0
    andi.w  #VDP_TileIndexMask, recTileAttributes(a6)
    or.w  d0, recTileAttributes(a6)
    rts

/*
 * X muzzle offset; negated when the facing bit $0E.3 is set.
 */
MineEncounterMuzzlePair_MuzzleOffsetsX:
    .2byte  0x0008
    .2byte  0x0008
    .2byte  0x0008
    .2byte  0x0008
    .2byte  0x0004
/*
 * Y muzzle offset; negated when vertical mirror bit $0E.4 is set.
 */
MineEncounterMuzzlePair_MuzzleOffsetsY:
    .2byte  0x0009
    .2byte  0x0009
    .2byte  0x0009
    .2byte  0x0009
    .2byte  0x000D
/*
 * Five long animation descriptors copied to linked-object field $08.
 */
MineEncounterMuzzlePair_MuzzleAnimationDescriptors:
    .4byte  MineFrame_MuzzleVar0
    .4byte  MineFrame_MuzzleVar1
    .4byte  MineFrame_MuzzleVar2
    .4byte  MineFrame_MuzzleVar3
    .4byte  MineFrame_MuzzleVar4

/*
 * Set the linked record in A6 to the lower fixed Y position, then share the
 * parent-relative X, display flags and animation setup below.
 */
MineEncounterMuzzlePair_SetMuzzleY0148:
    move.w  #0x148, recScreenY(a6)
    bra.opt  MineEncounterMuzzlePair_ConfigureFixedMuzzleTail
/*
 * Upper fixed-Y entry into the same linked-record setup tail.
 */
MineEncounterMuzzlePair_SetMuzzleY00A8:
    move.w  #0xa8, recScreenY(a6)
MineEncounterMuzzlePair_ConfigureFixedMuzzleTail:
    move.w  #0x8, d2
    move.w  recScreenX(a5), d1
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  MineEncounterMuzzlePair_ContinueFixedMuzzlePlacement
    eori.w  #0xffff, d2
    addq.w  #0x1, d2
MineEncounterMuzzlePair_ContinueFixedMuzzlePlacement:
    add.w  d2, d1
    move.w  d1, recScreenX(a6)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TilePriority|VDP_TileFlipMask, d0
    andi.w  #VDP_TileIndexMask, recTileAttributes(a6)
    or.w  d0, recTileAttributes(a6)
    move.l  #MineFrame_SoldDispInit, recMappingFrame(a6)
    rts
MineEncounterHorizontalSoldier_UpdateHorizontalWander:
    move.w  MineEncounterSoldier_SeedOrAnimationPhase(a5), d0
    andi.w  #MineSold_WanderMask, d0
    bne.opt  MineEncounterHorizontalSoldier_ApplyHorizontalWanderDirection
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, MineEncounterSoldier_WanderDirection(a5)
MineEncounterHorizontalSoldier_ApplyHorizontalWanderDirection:
    move.w  MineEncounterSoldier_WanderDirection(a5), d0
    beq.opt  MineEncounterHorizontalSoldier_ApplyRightwardWanderDirection
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  MineEncounterHorizontalSoldier_ClampLeftwardWanderSpeed
    move.l  #0x40000, recMotionX(a5)
    rts
MineEncounterHorizontalSoldier_ClampLeftwardWanderSpeed:
    btst  #0x7, recMotionX(a5)
    beq.opt  MineEncounterHorizontalSoldier_AccelerateLeftwardWander
    cmpi.l  #-0x20000, recMotionX(a5)
    bmi.opt  MineEncounterHorizontalSoldier_FinishLeftwardWander
MineEncounterHorizontalSoldier_AccelerateLeftwardWander:
    subi.l  #0x2000, recMotionX(a5)
MineEncounterHorizontalSoldier_FinishLeftwardWander:
    rts
MineEncounterHorizontalSoldier_ApplyRightwardWanderDirection:
    cmpi.w  #0x1c0, recScreenX(a5)
    bmi.opt  MineEncounterHorizontalSoldier_ClampRightwardWanderSpeed
    move.l  #-0x40000, recMotionX(a5)
    rts
MineEncounterHorizontalSoldier_ClampRightwardWanderSpeed:
    btst  #0x7, recMotionX(a5)
    bne.opt  MineEncounterHorizontalSoldier_AccelerateRightwardWander
    cmpi.l  #0x20000, recMotionX(a5)
    bpl.opt  MineEncounterHorizontalSoldier_FinishRightwardWander
MineEncounterHorizontalSoldier_AccelerateRightwardWander:
    addi.l  #0x2000, recMotionX(a5)
MineEncounterHorizontalSoldier_FinishRightwardWander:
    rts
MineEncounterHorizontalSoldier_SteerHorizontalVelocity:
    /* Step toward zero by $800; zero selects the negative step. No clamp. */
    btst  #0x7, recMotionX(a5)
    bne.opt  MineEncounterHorizontalSoldier_AccelerateHorizontalPositive
    subi.l  #0x800, recMotionX(a5)
    rts
MineEncounterHorizontalSoldier_AccelerateHorizontalPositive:
    addi.l  #0x800, recMotionX(a5)
    rts
MineEncounterHorizontalSoldier_AttackChoiceNoOp:
    rts
MineEncounterHorizontalSoldier_TryAimingAttack:
    move.w  #0x10, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MineEncounterHorizontalSoldier_EnterAimingAttack
    rts
MineEncounterHorizontalSoldier_TrySweepInsideVerticalBand:
    move.w  #0x80, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcs.opt  MineEncounterHorizontalSoldier_AttackChoiceNoVerticalSweep
    move.w  d5, d5
    bmi.opt  MineEncounterHorizontalSoldier_AttackChoiceCheckNegativeDelta
    cmpi.w  #0x40, d5
    bmi.w  MineEncounterHorizontalSoldier_EnterVerticalSweep
    rts
MineEncounterHorizontalSoldier_AttackChoiceCheckNegativeDelta:
    cmpi.w  #0xffc0, d5
    bpl.w  MineEncounterHorizontalSoldier_EnterVerticalSweep
MineEncounterHorizontalSoldier_AttackChoiceNoVerticalSweep:
    rts
MineEncounterHorizontalSoldier_TrySweepOutsideVerticalBand:
    move.w  #0x80, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcs.opt  MineEncounterHorizontalSoldier_AttackChoiceSecondRollRejected
    move.w  d5, d5
    bmi.opt  MineEncounterHorizontalSoldier_AttackChoiceCheckNegativeDeltaAlternate
    cmpi.w  #0x40, d5
    bpl.w  MineEncounterHorizontalSoldier_EnterVerticalSweep
    rts
MineEncounterHorizontalSoldier_AttackChoiceCheckNegativeDeltaAlternate:
    cmpi.w  #0xffc0, d5
    bmi.w  MineEncounterHorizontalSoldier_EnterVerticalSweep
MineEncounterHorizontalSoldier_AttackChoiceSecondRollRejected:
    rts
MineEncounterHorizontalSoldier_TryVerticalExitSweep:
    move.w  #0x66, d6
    jsr  MeleeGrabEnemy_RollReactionChance.l
    bcc.w  MineEncounterHorizontalSoldier_EnterVerticalExitSweep
    rts
MineEncounterHorizontalSoldier_ChooseAttackByNearestPlayer:
    move.w  MineEncounterSoldier_SeedOrAnimationPhase(a5), d0
    andi.w  #MineSold_AttackPollMask, d0
    bne.opt  MineEncounterHorizontalSoldier_AttackChoiceNoOp
    jsr  DeltaToNearerPlayer.l
    move.w  d0, d3
    andi.w  #0x7fe0, d3
    cmpi.w  #0x100, d3
    bpl.w  MineEncounterHorizontalSoldier_AttackChoiceNoOp
    asr.w  #0x4, d3
    add.w  PlacementParameter(a5), d3
    andi.w  #0xfffe, d3
    movea.l  #MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets, a0
    move.w  (a0, d3.w), d3
    andi.l  #0xffff, d3
    addi.l  #MineEncounterHorizontalSoldier_AttackChoiceNoOp, d3
    movea.l  d3, a0
    jmp  (a0)

/*
 * Births select rows $00/$10/$20; admitted masked X delta below $100 yields
 * even byte columns $00..$0E. $FFFE aligns but does not bound arbitrary rows.
 * The reader zero-extends each WORD before adding AttackChoiceNoOp.
 * D5 is the selected player's signed Y delta, supplied by DeltaToNearerPlayer.
 * Chance rolls sample the same PRNG byte with rank speed and +54 bias; no advance.
 */
MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets:
    .2byte  MineEncounterHorizontalSoldier_TrySweepInsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TryAimingAttack-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepOutsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TryAimingAttack-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TryAimingAttack-MineEncounterHorizontalSoldier_AttackChoiceNoOp
MineEncounterHorizontalSoldier_AttackRow10:
    .2byte  MineEncounterHorizontalSoldier_TryAimingAttack-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TryAimingAttack-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepOutsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepInsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepInsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
MineEncounterHorizontalSoldier_AttackRow20:
    .2byte  MineEncounterHorizontalSoldier_TryVerticalExitSweep-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TryVerticalExitSweep-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepOutsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepOutsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_AttackChoiceNoOp-MineEncounterHorizontalSoldier_AttackChoiceNoOp
    .2byte  MineEncounterHorizontalSoldier_TrySweepOutsideVerticalBand-MineEncounterHorizontalSoldier_AttackChoiceNoOp

    .if (MineEncounterHorizontalSoldier_AttackRow10 - MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets) != MineHSold_AtkRowBytes
    .error "Mine attack row $00 requires eight WORD offsets"
    .endif
    .if (MineEncounterHorizontalSoldier_AttackRow20 - MineEncounterHorizontalSoldier_AttackRow10) != MineHSold_AtkRowBytes
    .error "Mine attack row $10 requires eight WORD offsets"
    .endif
    .if (. - MineEncounterHorizontalSoldier_AttackRow20) != MineHSold_AtkRowBytes
    .error "Mine attack row $20 requires eight WORD offsets"
    .endif
    .if (. - MineEncounterHorizontalSoldier_AttackChoiceJumpOffsets) != MineHSold_AtkRowCount*MineHSold_AtkRowBytes
    .error "Mine attack table requires three rows"
    .endif

/*
 * @input A5.l vertical-pattern Mine encounter Soldier record; +$5A links its muzzle display
 * @trash A0 A1 A2 A6 D0 D1 D2 D3 D5 D6 D7
 * @effect patrols vertically, aims at a player, fires selector $01A0, then handles defeat/retirement
 * @evidence Confirmed
 *
 * @note native phase $00..$24, step four. A5/SP preserved; CCR path-dependent.
 *       Forced defeat returns before facing/dispatch; vitality defeat awards 352
 *       and dispatches drift immediately. Target-picker fallback need not be
 *       alive. Patrol expiry enters aiming but does not place the muzzle then.
 *       X approach phases borrow the H-Soldier recovery setup (E800, no Y motion)
 *       rather than the unrooted local EC00 helper. Defeat Y changes integer
 *       only; X becomes +/-6.0, then both drift phases accelerate upward.
 */
MineEncounterVerticalSoldier_Update:
    addq.w  #0x1, MineEncounterSoldier_SeedOrAnimationPhase(a5)
    movea.w  MineEncounterSoldier_LinkedRecord(a5), a6
    btst  #MineSold_DefeatGuardBit, MineEncounterSoldier_StatusFlags(a5)
    bne.opt  MineEncounterVerticalSoldier_UpdateFacingBeforeLifecyclePhaseDispatch
    btst  #UndergroundMine_ForceSoldierDefeatBit, UndergroundMine_SoldierWaveFlags.w
    bne.w  MineEncounterVerticalSoldier_ConvertToDefeatedForm
    move.w  recVitality(a5), d0
    bpl.opt  MineEncounterVerticalSoldier_UpdateFacingBeforeLifecyclePhaseDispatch
    bsr.w  MineEncounterVerticalSoldier_AwardScoreAndConvertToDefeatedForm
MineEncounterVerticalSoldier_UpdateFacingBeforeLifecyclePhaseDispatch:
    cmpi.w  #0x100, recScreenX(a5)
    bpl.opt  MineEncounterVerticalSoldier_SetRightFacing
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  MineEncounterVerticalSoldier_DispatchLifecyclePhaseAfterFacing
MineEncounterVerticalSoldier_SetRightFacing:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
MineEncounterVerticalSoldier_DispatchLifecyclePhaseAfterFacing:
    movea.w  MineEncounterSoldier_LifecyclePhase(a5), a0
    movea.l  MineEncounterVerticalSoldier_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MineEncounterVerticalSoldier_LifecyclePhaseTable:
    .4byte  MineEncounterVerticalSoldier_Initialize /* phase $00 */
    .4byte  MineEncounterVerticalSoldier_PatrolAndChooseAttack /* phase $04 */
    .4byte  MineEncounterVerticalSoldier_MoveLeftToAttackHeight /* phase $08 */
    .4byte  MineEncounterVerticalSoldier_MoveRightToAttackHeight /* phase $0C */
    .4byte  MineEncounterVerticalSoldier_RecoverAfterVerticalPass /* phase $10 */
    .4byte  MineEncounterVerticalSoldier_AimAndFire /* phase $14 */
    .4byte  MineEncounterVerticalSoldier_AttackCooldown /* phase $18 */
    .4byte  MineEncounterVerticalSoldier_DriftDownAndSpawnTrail /* phase $1C */
    .4byte  MineEncounterVerticalSoldier_DriftUpAndSpawnTrail /* phase $20 */
    .4byte  MineEncounterVerticalSoldier_BounceAtTopBoundary /* phase $24 */

MineEncounterVerticalSoldier_Initialize:
    move.w  #0x300|VDP_TilePriority, recTileAttributes(a5)
    move.w  RandomState.w, d0
    move.w  d0, MineEncounterSoldier_SeedOrAnimationPhase(a5)
    add.w  SceneFrameCounter.w, d0
    move.w  d0, MineEncounterSoldier_AttackPhase(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
    move.w  RandomState.w, d0
    move.w  d0, d1
    asr.w  #0x4, d1
    andi.w  #0x2, d0
    andi.w  #0x2, d1
    movea.l  #MineEncounterVerticalSoldier_SpawnPositionXByVariant, a0
    movea.l  #MineEncounterVerticalSoldier_SpawnPositionYByVariant, a1
    move.w  (a0, d0.w), recScreenX(a5)
    move.w  (a1, d1.w), recScreenY(a5)
    bsr.w  MineEncounterVerticalSoldier_EnterPatrol
    rts

/*
 * spawn X; the Y table follows at $03444C.
 */
MineEncounterVerticalSoldier_SpawnPositionXByVariant:
    .2byte  0x00C4
    .2byte  0x017C
MineEncounterVerticalSoldier_SpawnPositionYByVariant:
    .2byte  0x0080
    .2byte  0x01B0

MineEncounterVerticalSoldier_PatrolAndChooseAttack:
    btst  #UndergroundMine_SoldierBoundaryExitBit, UndergroundMine_SoldierWaveFlags.w
    beq.opt  MineEncounterVerticalSoldier_ContinuePatrolAfterBoundaryCheck
    bsr.w  MineEncounterVerticalSoldier_EnterBoundaryBounce
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_ContinuePatrolAfterBoundaryCheck:
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bmi.w  MineEncounterVerticalSoldier_PatrolTimerExpired
    bsr.w  MineEncounterVerticalSoldier_UpdateVerticalWander
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_MoveLeftToAttackHeight:
    bsr.w  MineEncounterVerticalSoldier_SteerVerticalVelocity
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  MineEncounterVerticalSoldier_ApplyLeftApproachMotion
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
MineEncounterVerticalSoldier_ApplyLeftApproachMotion:
    subi.l  #0x4000, recMotionX(a5)
    cmpi.w  #0xb9, recScreenX(a5)
    bpl.opt  MineEncounterVerticalSoldier_ContinueLeftApproachMuzzleSetup
    move.l  #0x0, recMotionX(a5)
    move.w  #0xb1, recScreenX(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalPassRecovery
MineEncounterVerticalSoldier_ContinueLeftApproachMuzzleSetup:
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_MoveRightToAttackHeight:
    bsr.w  MineEncounterVerticalSoldier_SteerVerticalVelocity
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  MineEncounterVerticalSoldier_ApplyRightApproachMotion
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
MineEncounterVerticalSoldier_ApplyRightApproachMotion:
    addi.l  #0x4000, recMotionX(a5)
    cmpi.w  #0x168, recScreenX(a5)
    bmi.opt  MineEncounterVerticalSoldier_ContinueRightApproachMuzzleSetup
    move.l  #0x0, recMotionX(a5)
    move.w  #0x13f, recScreenX(a5)
    bsr.w  MineEncounterHorizontalSoldier_EnterVerticalPassRecovery
MineEncounterVerticalSoldier_ContinueRightApproachMuzzleSetup:
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_RecoverAfterVerticalPass:
    bsr.w  MineEncounterVerticalSoldier_SteerVerticalVelocity
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bpl.opt  MineEncounterVerticalSoldier_ContinueVerticalRecoveryMuzzleSetup
    bsr.w  MineEncounterVerticalSoldier_EnterPatrol
MineEncounterVerticalSoldier_ContinueVerticalRecoveryMuzzleSetup:
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_AimAndFire:
    bsr.w  MineEncounterVerticalSoldier_SteerVerticalVelocity
    jsr  PickTargetPlayerByRecordAddress.l
    movea.l  #TargetingLaunchSupport_MineSoldierDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_MineSoldierMuzzleOffsets, a2
    move.w  #0x1a0, d7
    jsr  TargetingLaunchSupport_FaceTargetWithVerticalFold.l
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bpl.opt  MineEncounterVerticalSoldier_ContinueAimAndFireMuzzleSetup
    move.w  #0x10, MineEncounterSoldier_ActionTimer(a5)
    addq.w  #0x4, MineEncounterSoldier_LifecyclePhase(a5)
    jsr  TargetingLaunchSupport_AllocateAndPlaceAtMuzzle.l
MineEncounterVerticalSoldier_ContinueAimAndFireMuzzleSetup:
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_AttackCooldown:
    subq.w  #0x1, MineEncounterSoldier_ActionTimer(a5)
    bpl.opt  MineEncounterVerticalSoldier_ContinueAttackCooldownMuzzleSetup
    bsr.opt  MineEncounterVerticalSoldier_EnterPatrol
MineEncounterVerticalSoldier_ContinueAttackCooldownMuzzleSetup:
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_DriftDownAndSpawnTrail:
    subi.l  #0x8000, recMotionY(a5)
    addi.l  #0x2000, recMotionX(a5)
    rts
MineEncounterVerticalSoldier_DriftUpAndSpawnTrail:
    subi.l  #0x8000, recMotionY(a5)
    subi.l  #0x2000, recMotionX(a5)
    rts
MineEncounterVerticalSoldier_BounceAtTopBoundary:
    cmpi.w  #0x80, recScreenY(a5)
    bpl.opt  MineEncounterVerticalSoldier_ContinueTopBoundaryDriftMuzzleSetup
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #RecControl_Retire, recRenderState(a6)
    rts
MineEncounterVerticalSoldier_ContinueTopBoundaryDriftMuzzleSetup:
    subi.l  #0x2000, recMotionY(a5)
    move.w  #0x6, d0
    bra.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
MineEncounterVerticalSoldier_EnterPatrol:
    move.w  #MineVSold_Phase_Patrol, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x20, d0
    move.w  d0, MineEncounterSoldier_ActionTimer(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineEncounter_Soldier_PatrolMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x0, MineEncounterSoldier_AttachedRecord(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
/* No maintained caller/table reaches this alternate approach installer. */
MineEncounterVerticalSoldier_UnrootedEnterApproach:
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineEncounter_Soldier_PatrolMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterVerticalSoldier_SelectRightApproachByY
    move.w  #MineVSold_Phase_MoveLeft, MineEncounterSoldier_LifecyclePhase(a5)
    rts
MineEncounterVerticalSoldier_SelectRightApproachByY:
    move.w  #MineVSold_Phase_MoveRight, MineEncounterSoldier_LifecyclePhase(a5)
    rts
/* Retained alternate recovery; active approach phases use the H-Soldier helper. */
MineEncounterVerticalSoldier_UnrootedEnterRecovery:
    move.w  #0xc, MineEncounterSoldier_ActionTimer(a5)
    move.w  #MineVSold_Phase_Recover, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineAnim_SoldVertRecov, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
MineEncounterVerticalSoldier_EnterAimingAttack:
    move.w  #0x3c, MineEncounterSoldier_ActionTimer(a5)
    move.w  #MineVSold_Phase_AimFire, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #MineEncounter_Soldier_AimingMappingFrame, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
MineEncounterVerticalSoldier_EnterBoundaryBounce:
    move.w  #MineVSold_Phase_TopBounce, MineEncounterSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #MineEncounter_Soldier_PatrolMappingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #RecBounds(-12, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList4Bit), recCollisionMembership(a5)
    rts
MineEncounterVerticalSoldier_AwardScoreAndConvertToDefeatedForm:
    move.l  #0x160, d0 /* 160 pts (BCD) */
    jsr  AwardScore.l
MineEncounterVerticalSoldier_ConvertToDefeatedForm:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recVitality(a5)
    move.w  #RecControl_RenderMovingPackedCulled, recRenderState(a5)
    move.l  #MineEncounter_Soldier_DefeatMappingFrame, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x2, recMotionY(a5)
    move.w  #ObjectSelector_RandomRadialSpreadEmitter, recType(a6)
    cmpi.w  #0x120, recScreenX(a5)
    bmi.opt  MineEncounterVerticalSoldier_EnterDefeatDriftUpPhase
    move.w  #MineVSold_Phase_DriftDown, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #-0x60000, recMotionX(a5)
    move.w  #0x160, MineEncounterMuzzlePair_AnglePhase(a6)
    rts
MineEncounterVerticalSoldier_EnterDefeatDriftUpPhase:
    move.w  #MineVSold_Phase_DriftUp, MineEncounterSoldier_LifecyclePhase(a5)
    move.l  #0x60000, recMotionX(a5)
    move.w  #0x1a0, MineEncounterMuzzlePair_AnglePhase(a6)
    rts
MineEncounterVerticalSoldier_PatrolTimerExpired:
    bra.w  MineEncounterVerticalSoldier_EnterAimingAttack
MineEncounterVerticalSoldier_UpdateVerticalWander:
    move.w  MineEncounterSoldier_SeedOrAnimationPhase(a5), d0
    andi.w  #MineSold_WanderMask, d0
    bne.opt  MineEncounterVerticalSoldier_ApplyVerticalWanderDirection
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, MineEncounterSoldier_WanderDirection(a5)
MineEncounterVerticalSoldier_ApplyVerticalWanderDirection:
    move.w  MineEncounterSoldier_WanderDirection(a5), d0
    beq.opt  MineEncounterVerticalSoldier_ApplyUpwardWanderDirection
    cmpi.w  #0x90, recScreenY(a5)
    bpl.opt  MineEncounterVerticalSoldier_ClampDownwardWanderSpeed
    move.l  #0x40000, recMotionY(a5)
    rts
MineEncounterVerticalSoldier_ClampDownwardWanderSpeed:
    btst  #0x7, recMotionY(a5)
    beq.opt  MineEncounterVerticalSoldier_AccelerateDownwardWander
    cmpi.l  #-0x20000, recMotionY(a5)
    bmi.opt  MineEncounterVerticalSoldier_FinishDownwardWander
MineEncounterVerticalSoldier_AccelerateDownwardWander:
    subi.l  #0x2000, recMotionY(a5)
MineEncounterVerticalSoldier_FinishDownwardWander:
    rts
MineEncounterVerticalSoldier_ApplyUpwardWanderDirection:
    cmpi.w  #0x160, recScreenY(a5)
    bmi.opt  MineEncounterVerticalSoldier_ClampUpwardWanderSpeed
    move.l  #-0x40000, recMotionY(a5)
    rts
MineEncounterVerticalSoldier_ClampUpwardWanderSpeed:
    btst  #0x7, recMotionY(a5)
    bne.opt  MineEncounterVerticalSoldier_AccelerateUpwardWander
    cmpi.l  #0x20000, recMotionY(a5)
    bpl.opt  MineEncounterVerticalSoldier_FinishUpwardWander
MineEncounterVerticalSoldier_AccelerateUpwardWander:
    addi.l  #0x2000, recMotionY(a5)
MineEncounterVerticalSoldier_FinishUpwardWander:
    rts
MineEncounterVerticalSoldier_SteerVerticalVelocity:
    /* Same cross-axis steering as the horizontal Soldier, not acceleration
     * along the current direction. Sign-tested full velocity wraps normally. */
    btst  #0x7, recMotionY(a5)
    bne.opt  MineEncounterVerticalSoldier_AccelerateVerticalPositive
    subi.l  #0x800, recMotionY(a5)
    rts
MineEncounterVerticalSoldier_AccelerateVerticalPositive:
    addi.l  #0x800, recMotionY(a5)
    rts
/*
 * Every fourth frame, spawn a MaskedScriptAppearance record at the source position.
 */
MineEncounterHorizontalSoldier_SpawnTrailDebrisEveryFourFrames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  MineEncounterHorizontalSoldier_SpawnTrailDebris_Complete
    move.l  #AppearanceScript_BurstPal0, d1
    move.w  #0x0, d2
    move.w  #0x0, d3
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterHorizontalSoldier_SpawnTrailDebris_Complete
    move.w  #ObjectSelector_MaskedScriptAppearance, recType(a0)
    move.l  d1, AppearanceRecord_ScriptCursor(a0)
    add.w  recScreenX(a5), d2
    move.w  d2, recScreenX(a0)
    add.w  recScreenY(a5), d3
    move.w  d3, recScreenY(a0)
MineEncounterHorizontalSoldier_SpawnTrailDebris_Complete:
    rts
/*
 * @input A5.l Mine formation Soldier record; +$4C is an even variant-table offset
 * @trash A0 A1 A2 D0 D1 D2 D3 D5 D6 D7
 * @effect runs layout-driven Soldier attacks, scene choreography, defeat conversion, and reset
 * @evidence Confirmed
 *
 * @note native phase $00..$58 step four, variant $00..$10 step two; unchecked.
 *       A5/SP preserved; CCR has no result convention. Negative vitality of
 *       variant 4 converts CE00..D3A0 peers, then executes defeat phase $40 in
 *       this call. Other variants become SevenChildBurstEmitter, not free slots.
 *       Phases $40/$44/$48 retire the final encounter at camera X $17C0.
 *       Variant $0E instead enters the separate $4C/$50/$54/$58 attack loop;
 *       it is not the final encounter's post-defeat recovery. Allocation failure
 *       spends the homing attempt; nonzero anchor Y branches into reset early
 *       after writing XY to a still-empty slot. Resource/camera/palette effects
 *       are scene-local; palette service updates buffers, VBlank submits them.
 */
MineEncounterFormationSoldier_Update:
    move.w  recVitality(a5), d0
    bpl.opt  MineEncounterFormationSoldier_DispatchLifecyclePhase
    cmpi.w  #MineForm_Var_FinalDefeat, MineForm_EncounterVar(a5)
    bne.opt  MineEncounterFormationSoldier_RetireNonFinalVariant
    bsr.w  MineEncounterFormationSoldier_ConvertPoolRecordsToDebris
    move.w  #MineForm_Phase_DefeatInit, MineEncounterFormationSoldier_LifecyclePhase(a5)
    bra.opt  MineEncounterFormationSoldier_DispatchLifecyclePhase
MineEncounterFormationSoldier_RetireNonFinalVariant:
    move.w  #ObjectSelector_SevenChildBurstEmitter, recType(a5)
    move.w  #ObjectSelector_MaskedScriptAppearance, SevenChildBurstEmitter_ChildSelector(a5)
    move.w  #0x60, SevenChildBurstEmitter_AnglePhase(a5)
    move.w  #0x0, SevenChildBurstEmitter_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
MineEncounterFormationSoldier_DispatchLifecyclePhase:
    movea.w  MineEncounterFormationSoldier_LifecyclePhase(a5), a0
    movea.l  MineEncounterFormationSoldier_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MineEncounterFormationSoldier_LifecyclePhaseTable:
    .4byte  MineEncounterFormationSoldier_InitializeVariant /* phase $00 */
    .4byte  MineEncounterFormationSoldier_ApproachWorldAnchor /* phase $04 */
    .4byte  MineEncounterFormationSoldier_AimAtTarget /* phase $08 */
    .4byte  MineEncounterFormationSoldier_CompleteAttackCycle /* phase $0C */
    .4byte  MineEncounterFormationSoldier_SpawnProjectile /* phase $10 */
    .4byte  MineEncounterFormationSoldier_ScrollCameraAndSpawnDebris /* phase $14 */
    .4byte  MineEncounterFormationSoldier_BobAtAnchor /* phase $18 */
    .4byte  MineEncounterFormationSoldier_ScrollCameraToNextPhase /* phase $1C */
    .4byte  MineEncounterFormationSoldier_FadePaletteIn /* phase $20 */
    .4byte  MineEncounterFormationSoldier_FadePaletteOut /* phase $24 */
    .4byte  MineEncounterFormationSoldier_PanCameraToFinalEncounter /* phase $28 */
    .4byte  MineEncounterFormationSoldier_ReleaseCameraAfterPan /* phase $2C */
    .4byte  MineEncounterFormationSoldier_SpawnDebrisAndPanCamera /* phase $30 */
    .4byte  MineEncounterFormationSoldier_UpdateScreenYAnchor /* phase $34 */
    .4byte  MineEncounterFormationSoldier_PlayHealthAnimation /* phase $38 */
    .4byte  MineEncounterFormationSoldier_BobAtStoredHeight /* phase $3C */
    .4byte  MineEncounterFormationSoldier_EnterDefeatFall /* phase $40 */
    .4byte  MineEncounterFormationSoldier_FallAfterDefeat /* phase $44 */
    .4byte  MineEncounterFormationSoldier_CompleteDefeatTransition /* phase $48 */
    .4byte  MineEncounterFormationSoldier_ApproachWorldAnchor /* phase $4C */
    .4byte  MineEncounterFormationSoldier_RepeatingShooterRise /* phase $50 */
    .4byte  MineEncounterFormationSoldier_RepeatingShooterFire /* phase $54 */
    .4byte  MineEncounterFormationSoldier_RepeatingShooterReset /* phase $58 */

MineEncounterFormationSoldier_InitializeVariant:
    move.b  #0xd0, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  MineForm_EncounterVar(a5), d0
    movea.l  #MineEncounterFormationSoldier_InitialLifecyclePhaseByVariant, a0
    move.w  (a0, d0.w), MineEncounterFormationSoldier_LifecyclePhase(a5)
    movea.l  #MineEncounterFormationSoldier_PhaseSeedByVariant, a0
    move.w  (a0, d0.w), MineEncounterFormationSoldier_ApproachTimer(a5)
    movea.l  #MineEncounterFormationSoldier_AnimationDescriptorByVariant, a0
    asl.w  #0x1, d0
    move.l  (a0, d0.w), recMappingFrame(a5)
    move.l  #RecBounds(-12, 12, -12, 12), recPrimaryBoundsLocalTop(a5)
    rts

/*
 * Nine even variant offsets index initial phase, the phase-local +4E seed,
 * and a mapping pointer. Seeds are timers for approach/scroll, directions for
 * bobbing, and otherwise unused here; not a universal animation counter.
 */
MineEncounterFormationSoldier_InitialLifecyclePhaseByVariant:
    .2byte  0x0004
    .2byte  0x0010
    .2byte  0x0014
    .2byte  0x0018
    .2byte  0x0018
    .2byte  0x0034
    .2byte  0x0038
    .2byte  0x004C
    .2byte  0x0004
MineEncounterFormationSoldier_PhaseSeedByVariant:
    .2byte  0x0100
    .2byte  0x0080
    .2byte  0x0120
    .2byte  0x0000
    .2byte  0x0001
    .2byte  0x0000
    .2byte  0x0000
    .2byte  0x0180
    .2byte  0x0140
MineEncounterFormationSoldier_AnimationDescriptorByVariant:
    .4byte  MineAnim_FormVar0Init
    .4byte  MineAnim_FormVar1Init
    .4byte  MineAnim_FormVar2Init
    .4byte  MineAnim_FormVar3Init
    .4byte  MineAnim_FormVar4Init
    .4byte  MineAnim_FormVar5Init
    .4byte  MineAnim_FormVar6Init
    .4byte  MineAnim_FormVar7Init
    .4byte  MineAnim_FormVar8Init

MineEncounterFormationSoldier_ApproachWorldAnchor:
    cmpi.w  #0x120, recScreenY(a5)
    beq.opt  MineEncounterFormationSoldier_ApproachAnchorCountdown
    addq.w  #0x1, recScreenY(a5)
MineEncounterFormationSoldier_ApproachAnchorCountdown:
    bsr.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    subq.w  #0x1, MineEncounterFormationSoldier_ApproachTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueApproachAnchor
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.l  #MineFrame_FormApproach, recMappingFrame(a5)
    move.w  #0x3c, MineEncounterFormationSoldier_AimTimer(a5)
MineEncounterFormationSoldier_ContinueApproachAnchor:
    rts
MineEncounterFormationSoldier_AimAtTarget:
    cmpi.w  #0x118, recScreenY(a5)
    beq.opt  MineEncounterFormationSoldier_ContinueTargetAim
    subq.w  #0x1, recScreenY(a5)
MineEncounterFormationSoldier_ContinueTargetAim:
    bsr.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    jsr  PickTargetPlayerByRecordAddress.l
    movea.l  #TargetingLaunchSupport_StandardDirectionPoses, a1
    movea.l  #TargetingLaunchSupport_StandardMuzzleOffsets, a2
    move.w  #0x1a0, d7
    subq.w  #0x1, MineEncounterFormationSoldier_AimTimer(a5)
    bmi.opt  MineEncounterFormationSoldier_BeginAttackCycle
    jmp  TargetingLaunchSupport_FaceTarget.l
MineEncounterFormationSoldier_BeginAttackCycle:
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #0x10, MineForm_AtkCycleTimer(a5)
    jmp  TargetingLaunchSupport_AimAndPlaceDefaultPrecision.l
MineEncounterFormationSoldier_CompleteAttackCycle:
    bsr.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    subq.w  #0x1, MineForm_AtkCycleTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueAttackCycle
    cmpi.w  #MineForm_Var_IdleReturn, MineForm_EncounterVar(a5)
    beq.opt  MineEncounterFormationSoldier_ReturnToIdleAfterAttack
    subq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #0x1, MineEncounterFormationSoldier_AimTimer(a5)
    rts
MineEncounterFormationSoldier_ReturnToIdleAfterAttack:
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    subq.w  #0x8, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.l  #MineAnim_FormIdle, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  RandomState.w, d0
    andi.w  #0x1f, d0
    addi.w  #0x20, d0
    move.w  d0, MineEncounterFormationSoldier_ApproachTimer(a5)
    jmp  Random_Next.l
MineEncounterFormationSoldier_ContinueAttackCycle:
    rts
MineEncounterFormationSoldier_SpawnProjectile:
    bsr.w  MineEncounterFormationSoldier_UpdateScreenYFromWorldY
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
/* Shared with Flying Battleship boarding: attempt on (global frame & $F)==0.
 * @input A5.l source record with integer XY
 * @trash A0 D0
 * @effect partial LifetimeEffect birth at X+8,Y, motion +0.5/-0.625, lifetime
 *         $10, phase 1; no clear, sound, RNG or hardware write
 * @note A5/SP preserved. Success CCR follows the final X+8 WORD addition;
 *       not-due/full Z=0. CCR is not allocation status. Membership, contact,
 *       size/link and position fractions survive; phase 1 skips the effect
 *       reader's default initialization.
 */
MineEncounterFormationSoldier_SpawnProjectileIfDue:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  MineEncounterFormationSoldier_ProjectileSpawnNotDue
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterFormationSoldier_ProjectileSpawnNotDue
    move.w  #0x7d8, recTileAttributes(a0)
    move.w  #ObjectSelector_LifetimeEffect, recType(a0)
    move.w  #0x1, LifetimeEffect_LifecyclePhase(a0)
    move.w  #RecControl_RenderMoving, recRenderState(a0)
    move.w  #0x0, recMappingFrame(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteXOffset(a0)
    move.w  #0x10, LifetimeEffect_Lifetime(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #0x8000, recMotionX(a0)
    move.l  #-0xa000, recMotionY(a0)
    addq.w  #0x8, recScreenX(a0)
MineEncounterFormationSoldier_ProjectileSpawnNotDue:
    rts
MineEncounterFormationSoldier_BobAtAnchor:
    move.b  #0xa0, recRenderPriorityBucket(a5)
    bsr.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    addi.l  #0x1000, recMotionY(a5)
    bmi.opt  MineEncounterFormationSoldier_ContinueVerticalBob
    cmpi.w  #0x118, recScreenY(a5)
    bmi.opt  MineEncounterFormationSoldier_ContinueVerticalBob
    move.l  #-0x8000, recMotionY(a5)
    move.w  #0x118, recScreenY(a5)
    eori.w  #MineForm_BobToggleMask, MineEncounterFormationSoldier_BobDirection(a5)
MineEncounterFormationSoldier_ContinueVerticalBob:
    move.w  MineEncounterFormationSoldier_BobDirection(a5), d0
    bne.opt  MineEncounterFormationSoldier_AlternateBobDirection
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subq.w  #0x1, MineForm_BobOffsetX(a5)
    bra.opt  MineEncounterFormationSoldier_ApplyBobOffset
MineEncounterFormationSoldier_AlternateBobDirection:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    addq.w  #0x1, MineForm_BobOffsetX(a5)
MineEncounterFormationSoldier_ApplyBobOffset:
    move.w  recScreenX(a5), d0
    add.w  MineForm_BobOffsetX(a5), d0
    move.w  d0, recScreenX(a5)
    move.l  recScreenY(a5), d0
    add.l  recMotionY(a5), d0
    move.l  d0, recScreenY(a5)
    rts
MineEncounterFormationSoldier_UpdateScreenYAnchor:
    move.b  MineForm_VitalityLow(a5), recRenderPriorityBucket(a5)
    move.w  MineEncounterFormationSoldier_WorldYAnchor(a5), recScreenY(a5)
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_PlayHealthAnimation:
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.b  #0x84, recRenderPriorityBucket(a5)
    move.w  MineEncounterFormationSoldier_WorldYAnchor(a5), recScreenY(a5)
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    movea.l  #MineEncounterFormationSoldier_HealthAnimationByVitality, a0
    move.w  recVitality(a5), d0
    move.l  (a0, d0.w), recMappingFrame(a5)
    rts

/*
 * Vitality is an unchecked BYTE OFFSET 0/4/8/12/16, not an ordinal 0..4.
 * FinalBattle support rows authored at variant $0C supply those multiples.
 */
MineEncounterFormationSoldier_HealthAnimationByVitality:
    .4byte  MineFrame_FormHp0
    .4byte  MineFrame_FormHp1
    .4byte  MineFrame_FormHp2
    .4byte  MineFrame_FormHp3
    .4byte  MineFrame_FormHp4

MineEncounterFormationSoldier_BobAtStoredHeight:
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x1, d0
    andi.w  #0x1, d0
    add.w  MineEncounterFormationSoldier_WorldYAnchor(a5), d0
    move.w  d0, recScreenY(a5)
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_ScrollCameraAndSpawnDebris:
    move.w  #0x11a, recScreenY(a5)
    subq.w  #0x1, MineForm_ScrollTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueCameraScroll
    addq.w  #0x8, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.b  #0x90, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.l  #MineAnim_FormScrollDebris, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
MineEncounterFormationSoldier_ContinueCameraScroll:
    move.w  #0x14a0, d0
    move.w  #0x1498, d1
    jsr  UndergroundMineEncounter_OscillatePlaneACameraX.l
    bsr.w  MineEncounterFormationSoldier_SpawnDebrisEveryFourFrames
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_ScrollCameraToNextPhase:
    cmpi.l  #0x20000, MapCamera_PlaneA_VelocityX.w
    bpl.opt  MineEncounterFormationSoldier_ContinueCameraAdvance
    addi.l  #0x2000, MapCamera_PlaneA_VelocityX.w
MineEncounterFormationSoldier_ContinueCameraAdvance:
    cmpi.w  #0x1760, MapCamera_PlaneA_X.w
    bmi.opt  MineEncounterFormationSoldier_ContinueFinalBattleDebris
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.l  #0x0, MapCamera_PlaneA_VelocityX.w
    move.w  #MinePalFade_Normal, PaletteEffectLine0Value.w
    move.w  #0x0, PaletteEffectLine1Value.w
    move.w  #0x0, PaletteEffectLine2Value.w
    move.w  #0x0, PaletteEffectLine3Value.w
    move.w  #RecControl_Retire, ObjectPoolDE80Start+recRenderState.w
    move.w  #RecControl_Retire, ObjectPoolDE80Start+ObjectRecordSize+recRenderState.w
    move.w  #RecControl_Retire, ObjectPoolDE80Start+2*ObjectRecordSize+recRenderState.w
MineEncounterFormationSoldier_ContinueFinalBattleDebris:
    bsr.w  MineEncounterFormationSoldier_SpawnDebrisEveryFourFrames
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_FadePaletteIn:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  MineEncounterFormationSoldier_ApplyPaletteFadeIn
    move.b  #0xc8, d0
    jsr  SoundCommandQueue_Enqueue.l
    addi.w  #0x1, PaletteEffectLine0Value.w
    addi.w  #0x1, PaletteEffectLine1Value.w
    addi.w  #0x1, PaletteEffectLine2Value.w
    addi.w  #0x1, PaletteEffectLine3Value.w
MineEncounterFormationSoldier_ApplyPaletteFadeIn:
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    jsr  PaletteFade_SetTargetAndStep.l
    cmpi.w  #MinePalFade_Peak, PaletteEffectLine0Value.w
    bne.opt  MineEncounterFormationSoldier_ContinuePaletteFadeIn
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    addi.w  #0x200, MapCamera_PlaneA_Y.w
    move.l  #-0x40000, MapCamera_PlaneA_VelocityX.w
    movea.l  #UndergroundMineEncounter_SegmentSequenceLayout_FinalBattle, a0
    jmp  UndergroundMineEncounter_InstallSegmentLayoutAtD100.l
MineEncounterFormationSoldier_ContinuePaletteFadeIn:
    rts
MineEncounterFormationSoldier_FadePaletteOut:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  MineEncounterFormationSoldier_ApplyPaletteFadeOut
    move.b  #0xc8, d0
    jsr  SoundCommandQueue_Enqueue.l
    subi.w  #0x1, PaletteEffectLine0Value.w
    subi.w  #0x1, PaletteEffectLine1Value.w
    subi.w  #0x1, PaletteEffectLine2Value.w
    subi.w  #0x1, PaletteEffectLine3Value.w
MineEncounterFormationSoldier_ApplyPaletteFadeOut:
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    jsr  PaletteFade_SetTargetAndStep.l
    cmpi.w  #MinePalFade_Normal, PaletteEffectLine0Value.w
    bne.opt  MineEncounterFormationSoldier_ContinuePaletteFadeOut
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #0x100, MineEncounterFormationSoldier_PanTimer(a5)
    move.b  #0xda, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  #MineEncounter_FormationGuideRecord, a0
    move.w  #ObjectSelector_MultiPartFormationApproachGuide, recType(a0)
    move.w  #RecState_Init, recState(a0)
MineEncounterFormationSoldier_ContinuePaletteFadeOut:
    rts
MineEncounterFormationSoldier_PanCameraToFinalEncounter:
    subq.w  #0x1, MineEncounterFormationSoldier_PanTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueFinalEncounterCameraPan
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #0x80, MineEncounterFormationSoldier_PanTimer(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
MineEncounterFormationSoldier_ContinueFinalEncounterCameraPan:
    move.w  #0x15a0, d0
    move.w  #0x159e, d1
    jsr  UndergroundMineEncounter_OscillatePlaneACameraX.l
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_ReleaseCameraAfterPan:
    subq.w  #0x1, MineEncounterFormationSoldier_PanTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueCameraRelease
    move.l  #MineAnim_FormCamRelease, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x100, MineEncounterFormationSoldier_PanTimer(a5)
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
MineEncounterFormationSoldier_ContinueCameraRelease:
    move.w  #0x1540, d0
    move.w  #0x1548, d1
    jsr  UndergroundMineEncounter_OscillatePlaneACameraX.l
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_SpawnDebrisAndPanCamera:
    subq.w  #0x1, MineEncounterFormationSoldier_PanTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueDebrisCadence
    move.l  #MineAnim_FormDefeatDebris, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x80, MineEncounterFormationSoldier_PanTimer(a5)
    subq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    bra.opt  MineEncounterFormationSoldier_SpawnScheduledFallingDebris
MineEncounterFormationSoldier_ContinueDebrisCadence:
    move.w  MineEncounterFormationSoldier_PanTimer(a5), d0
    andi.w  #0x1f, d0
    bne.opt  MineEncounterFormationSoldier_SpawnScheduledFallingDebris
    move.l  #MineAnim_FormCamRelease, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
MineEncounterFormationSoldier_SpawnScheduledFallingDebris:
    bsr.w  MineEncounterFormationSoldier_SpawnFallingDebrisByDifficulty
MineEncounterFormationSoldier_UpdateCameraDuringDefeat:
    move.w  #0x1560, d0
    move.w  #0x1568, d1
    jsr  UndergroundMineEncounter_OscillatePlaneACameraX.l
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_EnterDefeatFall:
/* Disable collision, seed -4.25 Y and cue DF. This entry sweeps the camera;
 * per-call trail attempts begin in phase $44, not this setup. */
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #0x0, recVitality(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_ApplyMotionY, recRenderState(a5)
    move.l  #MineAnim_FormDefeatFall, recMappingFrame(a5)
    move.l  #-0x44000, recMotionY(a5)
    ori.w  #VDP_TilePriority, recTileAttributes(a5)
    move.b  #0xdf, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.opt  MineEncounterFormationSoldier_UpdateCameraDuringDefeat
MineEncounterFormationSoldier_FallAfterDefeat:
    addi.l  #0x2000, recMotionY(a5)
    bne.opt  MineEncounterFormationSoldier_ContinueDefeatFall
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.l  #MineAnim_FormDefeatSettle, recMappingFrame(a5)
MineEncounterFormationSoldier_ContinueDefeatFall:
    bsr.w  MineEncounterFormationSoldier_SpawnTrailDebris
    bra.opt  MineEncounterFormationSoldier_UpdateCameraDuringDefeat
MineEncounterFormationSoldier_CompleteDefeatTransition:
    addi.l  #0x400, MapCamera_PlaneA_VelocityX.w
    cmpi.w  #0x17c0, MapCamera_PlaneA_X.w
    bmi.opt  MineEncounterFormationSoldier_ContinueDefeatCameraSweep
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #RecControl_Retire, MineEncounter_FormationGuideRecord+recRenderState.w
    jsr  UndergroundMineEncounter_SpawnItemBugVariant8004.l
MineEncounterFormationSoldier_ContinueDefeatCameraSweep:
    bsr.w  MineEncounterFormationSoldier_SpawnTrailDebris
    bra.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
MineEncounterFormationSoldier_RepeatingShooterRise:
    /* +50's rise countdown survives birth/approach; it is not seeded here. */
    cmpi.w  #0x118, recScreenY(a5)
    beq.opt  MineEncounterFormationSoldier_ContinueDefeatRise
    subq.w  #0x1, recScreenY(a5)
MineEncounterFormationSoldier_ContinueDefeatRise:
    bsr.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    subq.w  #0x2, MineForm_RepRiseTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueDefeatRiseTimer
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.l  #MineAnim_FormDefeatRise, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x20, MineForm_RepRiseTimer(a5)
MineEncounterFormationSoldier_ContinueDefeatRiseTimer:
    rts
MineEncounterFormationSoldier_RepeatingShooterFire:
/* Variant $0E's seed $20 permits 33 calls, with one attempt when post-decrement
 * timer is $0C. Nonzero anchor Y enters RepeatingShooterReset immediately after an
 * XY-only write into the empty candidate, spending a second decrement. */
    bsr.w  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    subq.w  #0x1, MineForm_RepFireTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_CheckDefeatChildSpawn
    addq.w  #0x4, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #0x20, MineForm_RepFireTimer(a5)
    rts
MineEncounterFormationSoldier_CheckDefeatChildSpawn:
    cmpi.w  #0xc, MineForm_RepFireTimer(a5)
    bne.opt  MineEncounterFormationSoldier_ContinueDefeatEffect
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterFormationSoldier_ContinueDefeatEffect
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x8, recScreenY(a0)
    movea.w  a0, a1
    cmpi.w  #0x0, MineEncounterFormationSoldier_WorldYAnchor(a5)
    bne.opt  MineEncounterFormationSoldier_RepeatingShooterReset
    move.w  #ObjectSelector_MineEncounterHomingProjectile, recType(a1)
    move.w  #0x60, HomingProjectile_AimAngle(a1)
    move.w  #0x80, HomingProjectile_HomingTimer(a1)
    move.w  #MineHoming_VariantTrail, HomingProjectile_Variant(a1)
MineEncounterFormationSoldier_ContinueDefeatEffect:
    rts
MineEncounterFormationSoldier_RepeatingShooterReset:
    bsr.opt  MineEncounterFormationSoldier_UpdateScreenXFromWorldX
    subq.w  #0x1, MineForm_RepResetTimer(a5)
    bpl.opt  MineEncounterFormationSoldier_ContinueDefeatReset
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    subi.w  #0xc, MineEncounterFormationSoldier_LifecyclePhase(a5)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a5)
    move.l  #MineAnim_FormDefeatReset, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    jsr  Random_Next.l
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x20, d0
    move.w  d0, MineEncounterFormationSoldier_ApproachTimer(a5)
MineEncounterFormationSoldier_ContinueDefeatReset:
    rts
MineEncounterFormationSoldier_UpdateScreenXFromWorldX:
/*
 * Field $48 is the object's retained world X anchor; field $10 is its
 * camera-relative screen X coordinate.
 */
    move.w  MineEncounterFormationSoldier_WorldXAnchor(a5), d0
    sub.w  MapCamera_PlaneA_X.w, d0
    move.w  d0, recScreenX(a5)
    rts
MineEncounterFormationSoldier_UpdateScreenYFromWorldY:
/*
 * Vertical counterpart using world Y anchor $4A and camera Y MapCamera_PlaneA_Y.
 */
    move.w  MineEncounterFormationSoldier_WorldYAnchor(a5), d0
    sub.w  MapCamera_PlaneA_Y.w, d0
    move.w  d0, recScreenY(a5)
    rts
MineEncounterFormationSoldier_SpawnDebrisEveryFourFrames:
    /* X uses NOT.L then ADDQ.W: low-word carry does NOT reach the high word.
     * This differs from the full longword negation in the per-call trail. */
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  MineEncounterFormationSoldier_SpawnDebrisSoundCadence
    move.b  #0xcf, d0
    jsr  SoundCommandQueue_Enqueue.l
MineEncounterFormationSoldier_SpawnDebrisSoundCadence:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  MineEncounterFormationSoldier_CompleteDebrisSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterFormationSoldier_CompleteDebrisSpawn
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecControl_RenderMoving, RenderOverrideRecord_RenderState(a0)
    move.l  #-0x10000, recMotionY(a0)
    move.l  MapCamera_PlaneA_VelocityX.w, d0
    eori.l  #0xffffffff, d0
    addq.w  #0x1, d0
    move.l  d0, recMotionX(a0)
    move.w  MineEncounterFormationSoldier_WorldXAnchor(a5), d0
    sub.w  MapCamera_PlaneA_X.w, d0
    subi.w  #0x100, d0
    move.w  RandomState.w, d1
    andi.w  #0x7f, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.w  #0x12c, d0
    move.b  RandomState.w, d1
    andi.w  #0x7, d1
    sub.w  d1, d0
    move.w  d0, recScreenY(a0)
MineEncounterFormationSoldier_CompleteDebrisSpawn:
    rts
MineEncounterFormationSoldier_SpawnTrailDebris:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  MineEncounterFormationSoldier_SpawnTrailDebrisPayload
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
MineEncounterFormationSoldier_SpawnTrailDebrisPayload:
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterFormationSoldier_CompleteTrailDebrisSpawn
    move.w  #ObjectSelector_MaskedScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  MineEncounterFormationSoldier_WorldXAnchor(a5), d0
    sub.w  MapCamera_PlaneA_X.w, d0
    move.w  RandomState.w, d1
    andi.w  #0x7f, d1
    add.w  d1, d0
    move.w  d0, recScreenX(a0)
    move.w  #0x12c, d0
    move.b  RandomState.w, d1
    andi.w  #0x3f, d1
    sub.w  d1, d0
    move.w  d0, recScreenY(a0)
    move.l  MapCamera_PlaneA_VelocityX.w, d0
    eori.l  #0xffffffff, d0
    addi.l  #0x1, d0
    subi.l  #0x40000, d0
    move.l  d0, recMotionX(a0)
    cmpi.w  #0x10c, recScreenY(a0)
    bpl.opt  MineEncounterFormationSoldier_SelectDebrisVerticalVelocity
    move.l  #-0x4000, recMotionY(a0)
    rts
MineEncounterFormationSoldier_SelectDebrisVerticalVelocity:
    move.l  #0x4000, recMotionY(a0)
MineEncounterFormationSoldier_CompleteTrailDebrisSpawn:
    rts
MineEncounterFormationSoldier_ConvertPoolRecordsToDebris:
    movea.w  #ObjectPoolCE00Start, a0
MineEncounterFormationSoldier_NextPoolRecord:
    cmpi.w  #ObjectSelector_MineEncounterFormationSoldier, recType(a0)
    bne.opt  MineEncounterFormationSoldier_AdvancePoolRecord
    move.w  #ObjectSelector_RenderOverrideScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a0)
    move.w  #RecControl_RenderMoving, RenderOverrideRecord_RenderState(a0)
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.w  #0xfffe, recMotionX(a0)
MineEncounterFormationSoldier_AdvancePoolRecord:
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #ObjectPoolD400Start, a0
    bmi.opt  MineEncounterFormationSoldier_NextPoolRecord
    rts
MineEncounterFormationSoldier_SpawnFallingDebrisByDifficulty:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  MineEncounterFormationSoldier_DifficultyDebrisSpawnReturn
    jsr  FindFreeRecord_D400.l
    bne.opt  MineEncounterFormationSoldier_DifficultyDebrisSpawnReturn
    move.w  #ObjectSelector_MineEncounterFallingDebris, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x8, recScreenY(a0)
    movea.l  #MineEncounterFormationSoldier_DebrisSpawnMaskByRank, a1
    move.w  RunningRank.w, d0
    move.w  (a1, d0.w), d0
    move.w  RandomState.w, d1
    and.w  d0, d1
    move.w  #0x1, d0
    sub.w  d1, d0
    move.w  d0, recMotionX(a0)
    btst  #0x7, RandomState.w
    bne.opt  MineEncounterFormationSoldier_ChooseDebrisGravityDirection
    move.w  #0x300|VDP_TilePriority|VDP_TileVFlip|VDP_TileHFlip, recTileAttributes(a0)
    move.l  #-0x1000, MineEncounterFallingDebris_GravityStep(a0)
    move.l  #0x18000, recMotionY(a0)
    rts
MineEncounterFormationSoldier_ChooseDebrisGravityDirection:
    move.w  #0x300|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a0)
    move.l  #0x1000, MineEncounterFallingDebris_GravityStep(a0)
    move.l  #-0x18000, recMotionY(a0)
MineEncounterFormationSoldier_DifficultyDebrisSpawnReturn:
    rts

/*
 * RunningRank selects a mask for RandomState's X-speed choice, not cadence.
 * Birth cadence is always global frame & $F. WORD X speed retains fraction.
 */
MineEncounterFormationSoldier_DebrisSpawnMaskByRank:
    .2byte  0x0003
    .2byte  0x0003
    .2byte  0x0003
    .2byte  0x0007
    .2byte  0x0007
    .2byte  0x0007
    .2byte  0x0007
    .2byte  0x000F

/* @input A5.l falling Soldier debris; phase zero installs, any nonzero active
 * @trash A0 A1 D0
 * @effect installs CE00 display/damage 4, applies full-long gravity step;
 *         boundary/negative vitality converts in place to scripted appearance
 * @note A5/SP preserved; CCR path-dependent. Birth does not clear vitality;
 *       negative vitality preempts setup and awards 2 to each active player.
 *       Active Y below $B0 or at/above $140 replaces only Y velocity integer
 *       with +1/-1, then converts. Seed $18 changes frame on call 25, not 24.
 *       Conversion cues C5 and clears phase/render/membership, retaining motion
 *       and fractions. It hands off to the appearance reader, not a free slot.
 */
MineEncounterFallingDebris_Update:
    move.w  recVitality(a5), d0
    bmi.opt  MineEncounterFallingDebris_AwardScoreOnDefeat
    move.w  MineEncounterFallingDebris_LifecyclePhase(a5), d0
    bne.opt  MineEncounterFallingDebris_AdvanceActiveDebris
    addq.w  #0x1, MineEncounterFallingDebris_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPackedCulled, recRenderState(a5)
    move.l  #MineEncounter_Soldier_DefeatMappingFrame, recMappingFrame(a5)
    move.w  #0x18, MineEncounterFallingDebris_AnimationTimer(a5)
    move.w  #0x4, recDamage(a5)
    move.l  #RecBounds(-8, 7, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-8, 7, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    rts
MineEncounterFallingDebris_AdvanceActiveDebris:
    cmpi.w  #0x140, recScreenY(a5)
    bpl.opt  MineEncounterFallingDebris_ClampAtLowerScreenBoundary
    cmpi.w  #0xb0, recScreenY(a5)
    bmi.opt  MineEncounterFallingDebris_ClampAtUpperScreenBoundary
    subq.w  #0x1, MineEncounterFallingDebris_AnimationTimer(a5)
    bpl.opt  MineEncounterFallingDebris_ApplyGravityStep
    move.l  #MineEncounter_SoldierTrail_DriftMappingFrame, recMappingFrame(a5)
MineEncounterFallingDebris_ApplyGravityStep:
    move.l  recMotionY(a5), d0
    add.l  MineEncounterFallingDebris_GravityStep(a5), d0
    move.l  d0, recMotionY(a5)
    rts
MineEncounterFallingDebris_ClampAtUpperScreenBoundary:
    move.w  #0x1, recMotionY(a5)
    bra.opt  MineEncounterFallingDebris_RetireAsGenericEffect
MineEncounterFallingDebris_ClampAtLowerScreenBoundary:
    move.w  #0xffff, recMotionY(a5)
    bra.opt  MineEncounterFallingDebris_RetireAsGenericEffect
MineEncounterFallingDebris_AwardScoreOnDefeat:
    moveq  #2, d0 /* 2 pts (BCD) */
    jsr  AwardScore.l
MineEncounterFallingDebris_RetireAsGenericEffect:
    move.b  #0xc5, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
    move.l  #AppearanceScript_BurstPal0, AppearanceRecord_ScriptCursor(a5)
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x0, MineEncounterFallingDebris_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    rts
/* @input A5.l fixed C9E0 linked-pair root; phase 0/4, placement option 0/nonzero
 * @trash A0 A1 A2 A6 D0 D1 D2 D3
 * @effect installs body/unchecked adjacent display, spawns impact/homing shots;
 *         vitality defeat awards $540 and converts root to radial emitter
 * @note A5/SP preserved; CCR path-dependent. Birth selects +/-1 X integer,
 *       retaining fraction/Y motion; +58 is even offset 0/2. At X outside
 *       $84..$1BB both records retire. Timer expiry attempts every subsequent
 *       call until a slot is found: only success reloads. Adjacent child state,
 *       position fractions, collision and mapping timer are not cleared.
 *       Homing births store target then its install phase repicks; impact mode
 *       reloads 24/16/8/8, homing mode 64/48/32/30 by native difficulty.
 */
MineEncounterLinkedPair_Update:
    movea.w  MineEncounterLinkedPair_LinkedRecord(a5), a6
    move.w  recVitality(a5), d0
    bmi.w  MineEncounterLinkedPair_HandleDefeat
    movea.w  MineEncounterLinkedPair_LifecyclePhase(a5), a0
    movea.l  MineEncounterLinkedPair_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MineEncounterLinkedPair_LifecyclePhaseTable:
    .4byte  MineEncounterLinkedPair_InitializeLinkedPair /* phase $00 */
    .4byte  MineEncounterLinkedPair_ChaseAndSpawn /* phase $04 */

MineEncounterLinkedPair_InitializeLinkedPair:
    addq.w  #0x4, MineEncounterLinkedPair_LifecyclePhase(a5)
    move.w  #0x6A0|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x500, recMappingFrame(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.b  #0x90, recRenderPriorityBucket(a5)
    move.w  #0x96, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-2, 16, -8, 8), recPrimaryBoundsLocalTop(a5)
    move.w  RunningRank.w, d0
    movea.l  #MineEncounterLinkedPair_SpawnDelayByRunningRank, a0
    move.w  (a0, d0.w), MineEncounterLinkedPair_SpawnDelay(a5)
    movea.w  a5, a6
    adda.w  #ObjectRecordSize, a6
    move.w  #ObjectSelector_InactiveRecord, recType(a6)
    move.w  #RecControl_RenderPacked, recRenderState(a6)
    move.l  #MineFrame_SoldDispDefeat, recMappingFrame(a6)
    move.w  #0x6C8|VDP_TilePriority, recTileAttributes(a6)
    move.b  #0x80, recRenderPriorityBucket(a6)
    move.w  a6, MineEncounterLinkedPair_LinkedRecord(a5)
    move.w  RandomState.w, d0
    andi.w  #0x6, d0
    movea.l  #MineEncounterLinkedPair_SpawnPositionXByVariant, a0
    move.w  (a0, d0.w), recScreenX(a5)
    movea.l  #MineEncounterLinkedPair_SpawnPositionYByVariant, a0
    move.w  (a0, d0.w), recScreenY(a5)
    cmpi.w  #0x4, d0
    bmi.opt  MineEncounterLinkedPair_SelectVariantMotionMode
    ori.w  #VDP_TileVFlip, recTileAttributes(a5)
MineEncounterLinkedPair_SelectVariantMotionMode:
    move.w  d0, d1
    andi.w  #0x2, d0
    movea.l  #MineEncounterLinkedPair_VelocityModeByVariant, a0
    move.w  (a0, d0.w), recMotionX(a5)
    andi.w  #0x4, d1
    asr.w  #0x1, d1
    move.w  d1, MineEncounterLinkedPair_Variant(a5)
    rts

/*
 * spawn X; Y at $03526A and a longword pair at $035272 follow.
 */
MineEncounterLinkedPair_SpawnPositionXByVariant:
    .2byte  0x0088
    .2byte  0x01B8
    .2byte  0x0088
    .2byte  0x01B8
MineEncounterLinkedPair_SpawnPositionYByVariant:
    .2byte  0x013B
    .2byte  0x013B
    .2byte  0x00B4
    .2byte  0x00B4
MineEncounterLinkedPair_VelocityModeByVariant:
    .2byte  0x0001, 0xFFFF
MineEncounterLinkedPair_SpawnDelayByRunningRank:
    .2byte  0x0080
    .2byte  0x0070
    .2byte  0x0060
    .2byte  0x0050
    .2byte  0x0040
    .2byte  0x0030
    .2byte  0x0020
    .2byte  0x0018

MineEncounterLinkedPair_ChaseAndSpawn:
    cmpi.w  #0x84, recScreenX(a5)
    bmi.opt  MineEncounterLinkedPair_HideLinkedPairOutsideBounds
    cmpi.w  #0x1bc, recScreenX(a5)
    bpl.opt  MineEncounterLinkedPair_HideLinkedPairOutsideBounds
    move.w  #0x8, d0
    bsr.w  MineEncounterMuzzlePair_ConfigureMuzzleFromParent
    subq.w  #0x1, MineEncounterLinkedPair_SpawnDelay(a5)
    bmi.opt  MineEncounterLinkedPair_SpawnAttackChildAfterDelay
    rts
MineEncounterLinkedPair_HideLinkedPairOutsideBounds:
    move.w  #RecControl_Retire, recRenderState(a5)
    move.w  #RecControl_Retire, recRenderState(a6)
    rts
MineEncounterLinkedPair_SpawnAttackChildAfterDelay:
    jsr  PickTargetPlayerByFrameBit.l
    movea.w  a0, a2
    jsr  FindFreeRecord_D400.l
    bne.w  MineEncounterLinkedPair_SpawnReturn
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.w  MineEncounterLinkedPair_Variant(a5), d3
    move.w  PlacementParameter(a5), d0
    bne.w  MineEncounterLinkedPair_InitializeSpawnedAttackChild
    move.w  #ObjectSelector_TrajectoryImpactFragment, recType(a0)
    move.b  RandomState.w, d0
    andi.w  #0x8, d0
    asl.w  #0x1, d3
    add.w  d3, d0
    movea.l  #MineEncounterLinkedPair_VelocitySeedsY, a1
    move.l  (a1, d0.w), recMotionY(a0)
    move.w  RandomState.w, d0
    andi.w  #0xc, d0
    movea.l  #MineEncounterLinkedPair_VelocitySeedsX, a1
    move.l  (a1, d0.w), recMotionX(a0)
    move.w  DifficultySetting.w, d0
    movea.l  #MineEncounterLinkedPair_ImpactReloadByDifficulty, a1
    move.w  (a1, d0.w), MineEncounterLinkedPair_SpawnDelay(a5)
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    bne.opt  MineEncounterLinkedPair_SetAlternateChildMode
    move.w  #0x0, MineLinkPair_ModeOrAnchor(a0)
    rts
MineEncounterLinkedPair_SetAlternateChildMode:
    move.w  #0x2, MineLinkPair_ModeOrAnchor(a0)
    rts

/*
 * $1C velocity; $18 at $03534E, $4A words at $03535E.
 */
MineEncounterLinkedPair_VelocitySeedsY:
    .4byte  0xFFFC0000
    .4byte  0x00040000
    .4byte  0xFFFA4000
    .4byte  0x0005C000
MineEncounterLinkedPair_VelocitySeedsX:
    .4byte  0xFFFE0000
    .4byte  0xFFFF0000
    .4byte  0x00010000
    .4byte  0x00020000
MineEncounterLinkedPair_ImpactReloadByDifficulty:
    /* Impact-shot SUCCESS reloads the parent spawn timer; not child motion. */
    .2byte  0x0018, 0x0010, 0x0008, 0x0008

MineEncounterLinkedPair_InitializeSpawnedAttackChild:
    move.w  #ObjectSelector_MineEncounterHomingProjectile, recType(a0)
    movea.l  #MineEncounterLinkedPair_HomingAngleByVariant, a1
    move.w  (a1, d3.w), HomingProjectile_AimAngle(a0)
    movea.l  #MineEncounterLinkedPair_HomingVelocityYByVariant, a1
    move.w  (a1, d3.w), recMotionY(a0)
    move.w  #0xc0, HomingProjectile_HomingTimer(a0)
    /* The updater's install phase selects a target again; retain this write. */
    move.w  a2, HomingProjectile_TargetRecord(a0)
    move.w  #MineHoming_VariantTrail, HomingProjectile_Variant(a0)
    move.w  DifficultySetting.w, d0
    movea.l  #MineEncounterLinkedPair_HomingReloadByDifficulty, a1
    move.w  (a1, d0.w), MineEncounterLinkedPair_SpawnDelay(a5)
MineEncounterLinkedPair_SpawnReturn:
    rts
/* +58 is even offset 0/2; Y writes replace the integer only. */
MineEncounterLinkedPair_HomingAngleByVariant:
    .2byte  0x0180, 0x0080
MineEncounterLinkedPair_HomingVelocityYByVariant:
    .2byte  0xFFFE, 0x0002
MineEncounterLinkedPair_HomingReloadByDifficulty:
    .2byte  0x0040, 0x0030, 0x0020, 0x001E
MineEncounterLinkedPair_HandleDefeat:
    move.l  #0x540, d0 /* 540 pts (BCD) */
    jsr  AwardScore.l
    move.w  #RecControl_Retire, recRenderState(a6)
    move.w  #ObjectSelector_RandomRadialSpreadEmitter, recType(a5)
    move.w  #MineLinkPair_Phase_Init, MineEncounterLinkedPair_LifecyclePhase(a5)
    cmpi.w  #0x100, recScreenY(a5)
    bmi.opt  MineEncounterLinkedPair_SetUpperDefeatTransitionAnchor
    move.w  #0x160, MineLinkPair_ModeOrAnchor(a5)
    rts
MineEncounterLinkedPair_SetUpperDefeatTransitionAnchor:
    move.w  #0xa0, MineLinkPair_ModeOrAnchor(a5)
    rts
/* @input A5.l D280 linked-display root; phase 0/4, room for four consecutive slots
 * @output A5.l restored input root after the native two-iteration slot walk
 * @trash A0 A1 A2 D0 D1 D7
 * @effect installs two damageable single sprites and two packed companions;
 *         reuses C9E0 as their shared collision/display strip. Defeat awards
 *         $4300 then hands both bodies to radial emitters and retires displays
 * @note A5 restored after the constructor's four-slot walk; SP balanced, CCR
 *       path-dependent. No child allocation/type guard or phase clear. Both
 *       body vitality words are checked. Outside Y $84..$163 all five retire.
 *       +4C is an idle countdown (test is HIGH-byte bit 7), +4E a $40 active
 *       countdown: active window lasts 65 calls; global parity chooses tile/Y.
 *       Shared strip Y=0 during idle. Native rank selects initial idle delay;
 *       the fixed strip's phase, fractions, velocity and collision policy survive.
 */
MineEncounterLinkedDisplay_Update:
    movea.w  MineEncounterLinkedDisplay_LifecyclePhase(a5), a0
    movea.l  MineEncounterLinkedDisplay_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

MineEncounterLinkedDisplay_LifecyclePhaseTable:
    .4byte  MineEncounterLinkedDisplay_InitializeLinkedRecords /* phase $00 */
    .4byte  MineEncounterLinkedDisplay_UpdateLinkedDisplay /* phase $04 */

MineEncounterLinkedDisplay_InitializeLinkedRecords:
    addq.w  #0x4, MineEncounterLinkedDisplay_LifecyclePhase(a5)
    move.w  #0x1, d7
    movea.l  #MineEncounterLinkedDisplay_InitialDelayByRunningRank, a0
    move.w  RunningRank.w, d0
    move.w  (a0, d0.w), MineEncounterLinkedDisplay_InitialDelay(a5)
    move.w  #MineDisp_Phase_Ready, MineEncounterLinkedDisplay_DisplayPhase(a5)
    move.w  #0x40, MineEncounterLinkedDisplay_DisplayTimer(a5)
    move.w  #0xcc, recScreenX(a5)
MineEncounterLinkedDisplay_InitializeLinkedRecordPair:
    move.w  #ObjectSelector_InactiveRecord, recType(a5)
    move.w  #0x6A0|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #0x500, recMappingFrame(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteXOffset(a5)
    move.b  #0x90, recRenderPriorityBucket(a5)
    move.w  #0xdc, recVitality(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    move.l  #RecBounds(4, 24, -16, 8), recPrimaryBoundsLocalTop(a5)
    btst  #0x0, d7
    bne.opt  MineEncounterLinkedDisplay_InitializePairCompanionRecord
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
MineEncounterLinkedDisplay_InitializePairCompanionRecord:
    lea.l  ObjectRecordSize(a5), a5
    move.w  #ObjectSelector_InactiveRecord, recType(a5)
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.l  #MineFrame_DispCompanion, recMappingFrame(a5)
    move.w  #0x6C8|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    btst  #0x0, d7
    bne.opt  MineEncounterLinkedDisplay_AdvanceLinkedRecordPairLoop
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
MineEncounterLinkedDisplay_AdvanceLinkedRecordPairLoop:
    lea.l  ObjectRecordSize(a5), a5
    dbra  d7, MineEncounterLinkedDisplay_InitializeLinkedRecordPair
    suba.w  #0x180, a5
    move.w  #ObjectSelector_MineEncounterLinkedDisplay, recType(a5)
    movea.l  #MineEncounterLinkedDisplay_InitialDisplayMotion, a0
    move.w  RandomState.w, d0
    andi.w  #0x2, d0
    move.w  (a0, d0.w), recScreenY(a5)
    addq.w  #0x4, d0
    move.w  (a0, d0.w), recMotionY(a5)
    move.w  #0x10, FixedRecordC9E0.w
    move.w  #0x480|VDP_TilePriority, MineLinkDisp_RecTileAttr.w
    move.l  #MineFrame_DispFixedInit, MineLinkDisp_RecMapping.w
    move.w  #RecControl_RenderPacked, MineLinkDisp_RecRender.w
    move.b  #0x90, MineLinkDisp_RecPriority.w
    move.b  #(1<<CollisionList1Bit|1<<CollisionList2Bit|1<<CollisionList3Bit), MineLinkDisp_RecCollMemb.w
    move.l  #0xfe02b050, MineLinkDisp_RecSecBounds.w
    move.l  #0xf808a060, MineLinkDisp_RecPriBounds.w
    move.w  #0x120, MineLinkDisp_RecScreenX.w
    move.w  #0x10, MineEncounterLinkedDisplay_FixedRecordDamage.w
    rts

/*
 * RunningRank's even offset $00..$0E picks the idle delay saved at +4A.
 */
MineEncounterLinkedDisplay_InitialDelayByRunningRank:
    .2byte  0x01FF
    .2byte  0x00FF
    .2byte  0x0080
    .2byte  0x0060
    .2byte  0x0040
    .2byte  0x0028
    .2byte  0x0024
    .2byte  0x0020
MineEncounterLinkedDisplay_InitialDisplayMotion:
    .2byte  0x0160
    .2byte  0x0160
    .2byte  0xFFFF
    .2byte  0xFFFF

MineEncounterLinkedDisplay_UpdateLinkedDisplay:
    move.w  recVitality(a5), d0
    bmi.w  MineEncounterLinkedDisplay_HandleDefeat
    movea.w  a5, a0
    adda.w  #0xc0, a0
    move.w  recVitality(a0), d0
    bmi.w  MineEncounterLinkedDisplay_HandleDefeat
    cmpi.w  #0x164, recScreenY(a5)
    bpl.opt  MineEncounterLinkedDisplay_HideLinkedDisplayRecords
    cmpi.w  #0x84, recScreenY(a5)
    bmi.opt  MineEncounterLinkedDisplay_HideLinkedDisplayRecords
    bsr.opt  MineEncounterLinkedDisplay_PositionThreeLinkedRecords
    bsr.opt  MineEncounterLinkedDisplay_UpdateDisplayPhase
    rts
MineEncounterLinkedDisplay_HideLinkedDisplayRecords:
    move.w  #RecControl_Retire, recRenderState(a5)
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    move.w  #RecControl_Retire, MineLinkDisp_RecRender.w
    rts
MineEncounterLinkedDisplay_PositionThreeLinkedRecords:
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    movea.l  #MineEncounterLinkedDisplay_LinkedRecordOffsetsX, a1
    movea.l  #MineEncounterLinkedDisplay_LinkedRecordOffsetsY, a2
    move.w  #0x2, d7
    moveq  #0, d0
MineEncounterLinkedDisplay_PositionLinkedRecordLoop:
    move.w  (a1, d0.w), d1
    add.w  recScreenX(a5), d1
    move.w  d1, recScreenX(a0)
    move.w  (a2, d0.w), d1
    add.w  recScreenY(a5), d1
    move.w  d1, recScreenY(a0)
    addq.w  #0x2, d0
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, MineEncounterLinkedDisplay_PositionLinkedRecordLoop
    rts

/*
 * X offsets added to $10; the Y offsets follow at $0355C6.
 */
MineEncounterLinkedDisplay_LinkedRecordOffsetsX:
    .2byte  0x0000
    .2byte  0x00A8
    .2byte  0x00A8
MineEncounterLinkedDisplay_LinkedRecordOffsetsY:
    .2byte  0x000C
    .2byte  0x0000
    .2byte  0x000C

/*
 * Idle pretests sign of +4C's HIGH byte, then decrements: seed n gives n+1
 * hidden calls. Active decrements +4E; expiry reloads idle but still draws this
 * call. Parity chooses tile flags 8480/E480 and root Y/root Y-1.
 */
MineEncounterLinkedDisplay_UpdateDisplayPhase:
    btst  #MineDisp_ActiveSignBit, MineEncounterLinkedDisplay_DisplayPhase(a5)
    bne.opt  MineEncounterLinkedDisplay_UpdateActiveDisplayPhase
    subq.w  #0x1, MineEncounterLinkedDisplay_DisplayPhase(a5)
    move.w  #0x0, MineLinkDisp_RecScreenY.w
    rts
MineEncounterLinkedDisplay_UpdateActiveDisplayPhase:
    subq.w  #0x1, MineEncounterLinkedDisplay_DisplayTimer(a5)
    bpl.opt  MineEncounterLinkedDisplay_ApplyDisplayPhaseFrame
    move.w  MineEncounterLinkedDisplay_InitialDelay(a5), MineEncounterLinkedDisplay_DisplayPhase(a5)
    move.w  #0x40, MineEncounterLinkedDisplay_DisplayTimer(a5)
MineEncounterLinkedDisplay_ApplyDisplayPhaseFrame:
    move.w  recScreenY(a5), d1
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  MineEncounterLinkedDisplay_ApplyDisplayPhaseAlternateFrame
    move.w  #0x480|VDP_TilePriority, MineLinkDisp_RecTileAttr.w
    bclr  #VDP_TileVFlipHighByteBit, MineLinkDisp_RecTileAttr.w
    move.w  d1, MineLinkDisp_RecScreenY.w
    rts
MineEncounterLinkedDisplay_ApplyDisplayPhaseAlternateFrame:
    move.w  #0x480|VDP_TilePriority|VDP_TilePalette3, MineLinkDisp_RecTileAttr.w
    bset  #VDP_TileVFlipHighByteBit, MineLinkDisp_RecTileAttr.w
    subq.w  #0x1, d1
    move.w  d1, MineLinkDisp_RecScreenY.w
    rts
MineEncounterLinkedDisplay_HandleDefeat:
    move.l  #0x4300, d0 /* 4,300 pts (BCD) */
    jsr  AwardScore.l
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #ObjectSelector_RandomRadialSpreadEmitter, recType(a5)
    move.w  #ObjectSelector_RandomRadialSpreadEmitter, recType(a0)
    move.w  #0x0, MineEncounterLinkedDisplay_DefeatEffectTimer(a5)
    move.w  #0x100, MineEncounterLinkedDisplay_DefeatEffectTimer(a0)
    lea.l  ObjectRecordSize(a0), a0
    move.w  #RecControl_Retire, recRenderState(a0)
    move.w  #RecControl_Retire, MineLinkDisp_RecRender.w
    rts

/*
 * End of the shared encounter/Soldier owner.
 */
