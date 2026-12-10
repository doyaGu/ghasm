/* MODULE OWNERSHIP */
/* @module final_stage_encounter_sequence $04FB72 $050EA0 */
/* @region m68k_code command_interpreter_controller_dispatch $04FB72 $04FB82 */
/* @region pointer_table command_interpreter_controller_phase_offsets $04FB82 $04FBBA */
/* @region m68k_code command_interpreter_controller_initialize_scene $04FBBA $04FBD6 */
/* @region m68k_code command_interpreter_controller_clear_stage_records $04FBD6 $04FBEA */
/* @region m68k_code command_interpreter_controller_wait_opening_threshold $04FBEA $04FC12 */
/* @region m68k_code command_interpreter_controller_wait_scene_flag $04FC12 $04FC28 */
/* @region m68k_code command_interpreter_controller_start_opening_stream $04FC28 $04FC56 */
/* @region m68k_code command_interpreter_controller_begin_spawn_thresholds $04FC56 $04FC5E */
/* @region m68k_code command_interpreter_controller_emit_threshold_spawn $04FC5E $04FCC6 */
/* @region structured_data command_interpreter_controller_spawn_thresholds $04FCC6 $04FCEC */
/* @region m68k_code command_interpreter_controller_wait_primary_sequence $04FCEC $04FD02 */
/* @region m68k_code command_interpreter_controller_wait_midpoint_threshold $04FD02 $04FD2A */
/* @region m68k_code command_interpreter_controller_wait_midpoint_flag $04FD2A $04FD40 */
/* @region m68k_code command_interpreter_controller_wait_mid_encounter_slot $04FD40 $04FD5A */
/* @region m68k_code command_interpreter_controller_start_mid_encounter $04FD5A $04FD7C */
/* @region m68k_code command_interpreter_controller_wait_late_threshold $04FD7C $04FDA4 */
/* @region m68k_code command_interpreter_controller_queue_font_decode $04FDA4 $04FDC8 */
/* @region structured_data command_stream_font_decode $04FDC8 $04FDD2 */
/* @region m68k_code command_interpreter_controller_wait_font_decode $04FDD2 $04FDEC */
/* @region m68k_code command_interpreter_controller_emit_scaled_font_widths $04FDEC $04FE30 */
/* @region m68k_code command_interpreter_controller_start_late_encounter $04FE30 $04FE6C */
/* @region m68k_code command_interpreter_controller_wait_arena_threshold $04FE6C $04FE98 */
/* @region m68k_code command_interpreter_controller_activate_arena_backdrop $04FE98 $04FEDC */
/* @region m68k_code command_interpreter_controller_wait_backdrop_duration $04FEDC $04FEF0 */
/* @region m68k_code command_interpreter_controller_start_backdrop_stream $04FEF0 $04FF1E */
/* @region m68k_code command_interpreter_controller_wait_backdrop_stream $04FF1E $04FF32 */
/* @region m68k_code command_interpreter_controller_complete_backdrop $04FF32 $04FF68 */
/* @region m68k_code command_interpreter_controller_wait_final_threshold $04FF68 $04FF9A */
/* @region m68k_code command_interpreter_controller_wait_final_slot $04FF9A $04FFA8 */
/* @region m68k_code command_interpreter_controller_start_final_stream $04FFA8 $04FFC8 */
/* @region m68k_code command_interpreter_controller_queue_final_transfers $04FFC8 $04FFFC */
/* @region m68k_code command_interpreter_controller_hold_final $04FFFC $04FFFE */
/* @region m68k_code command_interpreter_controller_initialize_record_pools $04FFFE $050008 */
/* @region m68k_code command_interpreter_controller_initialize_record_pools_alternate $050008 $050012 */
/* @region m68k_code command_record_pool_initialize_slots $050012 $050052 */
/* @region m68k_code command_record_pool_initialize_anchor_record $050052 $050090 */
/* @region structured_data command_record_pool_initial_slot_descriptors $050090 $0500B8 */
/* @region m68k_code command_record_pool_reset_fixed_slot $0500B8 $0500DA */
/* @region m68k_code command_interpreter_controller_run_stream_preserve_context $0500DA $0500E6 */
/* @region m68k_code command_record_pool_retire_except_selector_pair $0500E6 $0500F0 */
/* @region m68k_code command_interpreter_controller_queue_fixed_transfers $0500F0 $050122 */
/* @region m68k_code command_record_pool_apply_variants $050122 $050182 */
/* @region m68k_code command_record_pool_apply_anchor_variant $050182 $05019E */
/* @region structured_data command_record_pool_variant_phase_values $05019E $0501BE */
/* @region structured_data command_record_pool_anchor_phase_values $0501BE $0501C6 */
/* @region structured_data command_record_pool_slot_selector_table $0501C6 $0501CE */
/* @region m68k_code command_list_multi_phase_sprite_dispatch $0501CE $0501DE */
/* @region pointer_table command_list_multi_phase_sprite_phase_offsets $0501DE $05022C */
/* @region m68k_code command_list_multi_phase_sprite_initialize $05022C $050250 */
/* @region m68k_code companion_advance_mapping $050250 $050272 */
/* @region m68k_code companion_wait_cycle $050272 $050280 */
/* @region m68k_code companion_begin_secondary $050280 $0502A0 */
/* @region m68k_code companion_begin_tertiary $0502A0 $0502C2 */
/* @region m68k_code companion_repeat_or_finish $0502C2 $0502F0 */
/* @region m68k_code companion_hold_tertiary $0502F0 $05030A */
/* @region m68k_code companion_reset_cycle $05030A $050318 */
/* @region m68k_code companion_begin_pulse $050318 $050332 */
/* @region m68k_code companion_return_pulse $050332 $050354 */
/* @region m68k_code companion_repeat_pulse $050354 $050376 */
/* @region m68k_code companion_spawn $050376 $0503B6 */
/* @region m68k_code companion_move_in $0503B6 $0503E4 */
/* @region m68k_code companion_pause $0503E4 $0503F8 */
/* @region m68k_code companion_flash $0503F8 $050420 */
/* @region m68k_code companion_move_out $050420 $050446 */
/* @region m68k_code companion_move_back $050446 $050488 */
/* @region m68k_code companion_queue_transition $050488 $0504AE */
/* @region m68k_code companion_wait_transition $0504AE $0504B8 */
/* @region m68k_code companion_begin_trans_pulse $0504B8 $0504D6 */
/* @region m68k_code companion_flicker_transition $0504D6 $05051A */
/* @region m68k_code companion_queue_second_trans $05051A $05053A */
/* @region m68k_code companion_queue_third_trans $05053A $050560 */
/* @region m68k_code companion_restart $050560 $050570 */
/* @region m68k_code companion_signal_aux_record $050570 $05058E */
/* @region m68k_code companion_request_bounce_exit $05058E $0505A6 */
/* @region m68k_code companion_advance_bounce_x $0505A6 $0505C0 */
/* @region m68k_code companion_queue_final_pulse $0505C0 $0505E0 */
/* @region m68k_code companion_reset_final_cycle $0505E0 $0505EE */
/* @region m68k_code companion_release_endpoints $0505EE $05065E */
/* @region m68k_code companion_center_endpoint $05065E $050688 */
/* @region m68k_code companion_descend_endpoint $050688 $0506AE */
/* @region m68k_code companion_land_endpoint $0506AE $0506EA */
/* @region m68k_code companion_clear_scene_latch $0506EA $050710 */
/* @region m68k_code companion_spawn_impact_child $050710 $050748 */
/* @region m68k_code companion_idle_after_impact $050748 $05074A */
/* @region m68k_code companion_queue_impact_sound $05074A $05076A */
/* @region m68k_code companion_expand_impact $05076A $0507C4 */
/* @region m68k_code companion_emit_particle_trail $0507C4 $050828 */
/* @region m68k_code command_object_set_word14_by_frame_bit3 $050828 $050842 */
/* @region m68k_code command_list_descending_sprite_dispatch $050842 $050852 */
/* @region pointer_table command_list_descending_sprite_phase_offsets $050852 $05087A */
/* @region m68k_code command_list_descending_sprite_initialize $05087A $05089C */
/* @region m68k_code leaping_advance_mapping $05089C $0508BC */
/* @region m68k_code leaping_wait_cycle $0508BC $0508CA */
/* @region m68k_code leaping_begin_descent $0508CA $0508E2 */
/* @region m68k_code leaping_hold_descent $0508E2 $0508FC */
/* @region m68k_code leaping_hold_descent_anim $0508FC $0508FE */
/* @region m68k_code leaping_begin_long_active $0508FE $050916 */
/* @region m68k_code leaping_reset_cycle $050916 $050924 */
/* @region m68k_code leaping_begin_active_hold $050924 $050936 */
/* @region m68k_code leaping_idle_before_launch $050936 $050938 */
/* @region m68k_code leaping_apply_horiz_step $050938 $05093E */
/* @region m68k_code leaping_begin_fall $05093E $050962 */
/* @region m68k_code leaping_apply_fall_vel $050962 $050992 */
/* @region m68k_code leaping_apply_fall_gravity $050992 $0509B0 */
/* @region m68k_code leaping_settle_on_ground $0509B0 $0509EE */
/* @region m68k_code leaping_timed_ground_hold $0509EE $050A0E */
/* @region m68k_code leaping_clear_horiz_flip $050A0E $050A28 */
/* @region m68k_code leaping_launch_away $050A28 $050A52 */
/* @region m68k_code command_list_threshold_landing_sprite_dispatch $050A52 $050A62 */
/* @region pointer_table command_list_threshold_landing_sprite_phase_offsets $050A62 $050A7E */
/* @region m68k_code command_list_threshold_landing_sprite_initialize $050A7E $050AA0 */
/* @region m68k_code bouncing_select_alt_mapping $050AA0 $050AD4 */
/* @region m68k_code bouncing_wait_cycle $050AD4 $050AE2 */
/* @region m68k_code bouncing_begin_landing $050AE2 $050AFA */
/* @region m68k_code bouncing_reset_cycle $050AFA $050B08 */
/* @region m68k_code bouncing_begin_thresh_approach $050B08 $050B1C */
/* @region m68k_code bouncing_idle_before_thresh $050B1C $050B1E */
/* @region m68k_code bouncing_begin_thresh_cross $050B1E $050B32 */
/* @region m68k_code bouncing_idle_before_descent $050B32 $050B34 */
/* @region m68k_code bouncing_begin_descent $050B34 $050B4C */
/* @region m68k_code bouncing_track_threshold $050B4C $050B8E */
/* @region m68k_code bouncing_timed_descent $050B8E $050BAE */
/* @region m68k_code bouncing_apply_landing_vel $050BAE $050BE4 */
/* @region m68k_code bouncing_bounce_at_floor $050BE4 $050C04 */
/* @region m68k_code command_list_timed_animation_exit_dispatch $050C04 $050C14 */
/* @region pointer_table command_list_timed_animation_exit_phase_offsets $050C14 $050C2C */
/* @region m68k_code command_list_timed_animation_exit_initialize $050C2C $050C4E */
/* @region m68k_code cached_exit_advance_mapping $050C4E $050C6E */
/* @region m68k_code cached_exit_wait_cycle $050C6E $050C7C */
/* @region m68k_code cached_exit_begin_anim $050C7C $050C94 */
/* @region m68k_code cached_exit_reset_cycle $050C94 $050CA2 */
/* @region m68k_code cached_exit_begin_alt_anim $050CA2 $050CB4 */
/* @region m68k_code cached_exit_idle_before_alt $050CB4 $050CB6 */
/* @region m68k_code cached_exit_repeat_alt_anim $050CB6 $050CC8 */
/* @region m68k_code cached_exit_idle_before_final $050CC8 $050CCA */
/* @region m68k_code cached_exit_mark_final_phase $050CCA $050CEC */
/* @region m68k_code cached_exit_begin_final_anim $050CEC $050D06 */
/* @region m68k_code cached_exit_move_left $050D06 $050D20 */
/* @region m68k_code command_list_linked_pair_exit_dispatch $050D20 $050D30 */
/* @region pointer_table command_list_linked_pair_exit_phase_offsets $050D30 $050D48 */
/* @region m68k_code command_list_linked_pair_exit_initialize $050D48 $050D6A */
/* @region m68k_code paired_exit_advance_mapping $050D6A $050D8A */
/* @region m68k_code paired_exit_wait_cycle $050D8A $050D98 */
/* @region m68k_code paired_exit_begin_linked $050D98 $050DB0 */
/* @region m68k_code paired_exit_reset_cycle $050DB0 $050DBE */
/* @region m68k_code paired_exit_begin_link_pulse $050DBE $050DD0 */
/* @region m68k_code paired_exit_idle_before_link $050DD0 $050DD2 */
/* @region m68k_code paired_exit_repeat_link_pulse $050DD2 $050DE4 */
/* @region m68k_code paired_exit_idle_before_motion $050DE4 $050DE6 */
/* @region m68k_code paired_exit_start_motion $050DE6 $050E08 */
/* @region m68k_code paired_exit_reverse_facing $050E08 $050E2E */
/* @region m68k_code paired_exit_move_out $050E2E $050E56 */
/* @region structured_data command_stream_arena_backdrop_tiles $050E56 $050EA0 */
/* @external CommandSpawnList_Apply $051808 */
/* @external AppearanceScript_SmokePuffPal3Short $0564FC */
/* @external CommandStream_Setup $002478 */
/* @external FindFreeRecord_CE00 $055F6A */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external PlacementSpawnCycleController_FindFreeRecord $032282 */
/* @external CommandScene_SpawnSevenScrollBands $050F02 */
/* @external PackedSpriteFrame_SharedPacked_164 $0E0B10 */
/* @external CommandListMultiPhaseSprite_InitialAnimation $0E23DE */
/* @external CommandListMultiPhaseSprite_SecondaryLoopAnimation $0E2422 */
/* @external CommandListMultiPhaseSprite_PulseAnimation $0E24F6 */
/* @external CommandListMultiPhaseSprite_TransitionAnimation $0E25CA */
/* @external SharedCommandCompanionDuckBattalion_LaunchFrame $0E2846 */
/* @external BannerMessageList_DuckBattalion $039AF0 */
/* @external BannerMessageList_FinalStagePinkLobster $039B04 */
/* @external BannerMessageList_FinalStageOrange $039B1C */
/* @external BannerMessageList_FinalStageBlackFly $039B30 */
/* @external BannerMessageList_FinalStageGreen $039B44 */
/* @external SharedCommandDescendingLinkedCombat_InitialAnimation $0E26D2 */
/* @external SharedCommandDescendingLinkedCombat_ActiveAnimation $0E26FA */
/* @external CommandListDescendingSprite_DescentAnimation $0E26E6 */
/* @external PackedSpriteAnimation_SharedGreenNeutralDescent $0E1C6C */
/* @external PackedSpriteAnimation_SharedGreenDescendLaunch $0E1D60 */
/* @external PackedSpriteAnimation_SharedGreenLandingFall $0E1C46 */
/* @external PackedSpriteAnimation_SharedGreenIdleHold $0E1CA8 */
/* @external CommandListThresholdLandingSprite_InitialAnimation $0E270E */
/* @external CommandListThresholdLandingSprite_LandingAnimation $0E2722 */
/* @external CommandListThresholdLandingSprite_AlternateAnimation $0E2746 */
/* @external CommandListThresholdLandingSprite_CrossingAnimation $0E275A */
/* @external SharedBlackBeatCommandLanding_LaunchAnimation $0E23B0 */
/* @external CommandListLinkedPairExit_InitialAnimation $0E27AC */
/* @external CommandListLinkedPairExit_ActiveAnimation $0E277E */
/* @external CommandListLinkedPairExit_LinkPulseAnimation $0E27DC */
/* @external CommandListLinkedPairExit_LinkClearAnimation $0E27F0 */
/* @external SharedWordTimedSpriteMapping_Entry $0BFB06 */
/* @external SharedWordTimedSpriteMapping_Idle $0C0022 */
/* @external SharedWordTimedSpriteMapping_Approach $0C007E */
/* @external SharedWordTimedSpriteMapping_Rise $0C00DA */
/* @external SharedWordTimedSpriteMapping_Alternate $0C01F6 */
/* @external SharedWordTimedSpriteMapping_Final $0BFB62 */
/* @external SharedStoryCommandPostDefeat_StaticPoseAnimation $0E5FD8 */
/* @external SharedCommandPostDefeat_LandingPreLaunchAnimation $0E6072 */
/* @external CommandListMultiPhaseSprite_DescendingImpactAnimation $0E6104 */
/* @external CommandListMultiPhaseSprite_ImpactExpansionAnimation $0E61F0 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external CommandSpawnList_Opening $051828 */
/* @external CommandSpawnList_MidEncounter $05183C */
/* @external CommandSpawnList_LateEncounter $051868 */
/* @external TileResampler_EmitCurrentWidth $0206D4 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external CommandStream_ArenaBackdropTiles_VRAM6C00 $0F5988 */
/* @external SharedDicePalaceArenaBackdropTiles $0F52FA */
/* @external CommandStream_ArenaBackdropTiles_VRAM8040 $0F63BA */
/* @external SharedSevenForceOpeningStoryTiles_SetD $0F105A */
/* @external CommandStream_BackdropTiles_VRAM86C0 $0F234C */
/* @external CommandStream_OpeningTiles_VRAM8000 $0F9960 */
/* @external CommandStream_LateEncounterTiles_VRAM8000 $0F6B0C */
/* @external TileBitstream_CompressedBankA_01 $0643CE */
/* @external CommandInterpreterController_FontDecodeTileBitstream $0FA154 */
/* END MODULE OWNERSHIP */
/*
 * Final Stage's default-route encounter sequence, installed at fixed C980.
 * Camera/banner gates hand off Duck Battalion, Pink Lobster, the Orange-banner
 * linked arena controller, Black Fly and Green. The stage later replaces C980
 * with Golden Silver. Four fixed scene actors and a cached A800 actor supply
 * inter-encounter choreography; their visual identities remain structural.
 * Native phase tables and resource lists belong to this scene, not to the
 * shared command interpreter. Birth/reset is partial; motion, mapping and
 * collision fields survive unless their producer explicitly replaces them.
 */

    .section .rom.final_stage_encounter_sequence,"ax",@progbits

    .global FinalStageSceneRecords_RetireExceptSelectorPair
    .global CommandStream_OpeningTiles
    .global FinalStageEncounterSequence_InitializeRecordPools
    .global FinalStageSceneRecords_ApplyVariantA
    .global CommandStream_LateEncounterTiles
    .global CommandStream_ArenaBackdropTiles
    .global CommandStream_BackdropTiles
    .global FinalStageSceneRecords_ApplyVariantC
    .global FinalStageCompanionChoreography_Update
    .global FinalStageLeapingActor_Update
    .global FinalStageBouncingActor_Update
    .global FinalStageCachedExitActor_Update
    .global FinalStagePairedExitActor_Update
    .global FinalStageEncounterSequence_Update

    .extern CommandSpawnList_Apply
    .extern AppearanceScript_SmokePuffPal3Short
    .extern CommandStream_Setup
    .extern FindFreeRecord_CE00
    .extern FindFreeRecord_D400
    .extern PlacementSpawnCycleController_FindFreeRecord
    .extern CommandScene_SpawnSevenScrollBands
    .extern PackedSpriteFrame_SharedPacked_164
    .extern CommandListMultiPhaseSprite_InitialAnimation
    .extern CommandListMultiPhaseSprite_SecondaryLoopAnimation
    .extern CommandListMultiPhaseSprite_PulseAnimation
    .extern CommandListMultiPhaseSprite_TransitionAnimation
    .extern SharedCommandCompanionDuckBattalion_LaunchFrame
    .extern BannerMessageList_DuckBattalion
    .extern BannerMessageList_FinalStagePinkLobster
    .extern BannerMessageList_FinalStageOrange
    .extern BannerMessageList_FinalStageBlackFly
    .extern BannerMessageList_FinalStageGreen
    .extern SharedCommandDescendingLinkedCombat_InitialAnimation
    .extern SharedCommandDescendingLinkedCombat_ActiveAnimation
    .extern CommandListDescendingSprite_DescentAnimation
    .extern PackedSpriteAnimation_SharedGreenNeutralDescent
    .extern PackedSpriteAnimation_SharedGreenDescendLaunch
    .extern PackedSpriteAnimation_SharedGreenLandingFall
    .extern PackedSpriteAnimation_SharedGreenIdleHold
    .extern CommandListThresholdLandingSprite_InitialAnimation
    .extern CommandListThresholdLandingSprite_LandingAnimation
    .extern CommandListThresholdLandingSprite_AlternateAnimation
    .extern CommandListThresholdLandingSprite_CrossingAnimation
    .extern SharedBlackBeatCommandLanding_LaunchAnimation
    .extern CommandListLinkedPairExit_InitialAnimation
    .extern CommandListLinkedPairExit_ActiveAnimation
    .extern CommandListLinkedPairExit_LinkPulseAnimation
    .extern CommandListLinkedPairExit_LinkClearAnimation
    .extern SharedWordTimedSpriteMapping_Entry
    .extern SharedWordTimedSpriteMapping_Idle
    .extern SharedWordTimedSpriteMapping_Approach
    .extern SharedWordTimedSpriteMapping_Rise
    .extern SharedWordTimedSpriteMapping_Alternate
    .extern SharedWordTimedSpriteMapping_Final
    .extern SharedStoryCommandPostDefeat_StaticPoseAnimation
    .extern SharedCommandPostDefeat_LandingPreLaunchAnimation
    .extern CommandListMultiPhaseSprite_DescendingImpactAnimation
    .extern CommandListMultiPhaseSprite_ImpactExpansionAnimation
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern CommandSpawnList_Opening
    .extern CommandSpawnList_MidEncounter
    .extern CommandSpawnList_LateEncounter
    .extern TileResampler_EmitCurrentWidth
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern CommandStream_ArenaBackdropTiles_VRAM6C00
    .extern SharedDicePalaceArenaBackdropTiles
    .extern CommandStream_ArenaBackdropTiles_VRAM8040
    .extern SharedSevenForceOpeningStoryTiles_SetD
    .extern CommandStream_BackdropTiles_VRAM86C0
    .extern CommandStream_OpeningTiles_VRAM8000
    .extern CommandStream_LateEncounterTiles_VRAM8000
    .extern TileBitstream_CompressedBankA_01
    .extern CommandInterpreterController_FontDecodeTileBitstream

    .include "../../gnu/game_ram.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/tile_resampler.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/stages/final_stage.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/game_vdp.inc"

    /* Byte lock is shared by the variant writer and final-motion states. */
    .equ FinalStageSceneActor_VariantLock, recObjectParameter
    .equ ActorVariant_Unlocked, 0
    .equ ActorVariant_Locked, 1

    .equ FinalStageCompanionChoreography_PhaseTimer, 0x48
    .equ FinalStageCompanionChoreography_RepeatCount, 0x4A
    .equ FinalStageLeapingActor_PhaseTimer, 0x48
    .equ FinalStageBouncingActor_PhaseTimer, 0x48
    .equ FinalStageCachedExitActor_PhaseTimer, 0x48
    .equ FinalStagePairedExitActor_PhaseTimer, 0x48
    .equ FinalStageEncounterSequence_SpawnThresholdCursor, 0x4C
    .equ FinalStageEncounterSequence_PhaseTimer, 0x48
    .equ FinalStageEncounterSequence_FontResampleVramCursor, 0x48
    .equ FinalStageEncounterSequence_FontResampleWidth, 0x4A

    .equ FinalStageSceneActor_IdleRenderState, RecControl_RenderEnabled|RecControl_PackedMapping|RecControl_TimedMapping|(1<<RecRenderPosition_SuppressShakeBit)

/*
 * @input A5.l fixed C980 controller, phase $00..$36 in steps of 2
 * @input D7.w successful-spawn cap minus one for phase $16's mid spawn list
 * @trash A0 A1 A2 A3 A4 A6 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect camera/banner/event gates select encounters and actor phases, partially
 *         construct fixed/pool records, publish pending resource lists, resample
 *         sixteen font widths and append final metatile DMA rows. Phase $02
 *         briefly writes Golden Silver, then sweeps from this very record:
 *         zero keep-selectors replace it with the no-op selector and retirement.
 *         Delegated resampling may write VDP ports; no sound/queue capacity guard.
 * @note A5/stack preserved; CCR not a result. Phase $00 skips $02; native stage
 *       transition installs Golden Silver independently. Pending-list writers
 *       assume serialization; N-only timer/camera gates retain WORD wrap.
 *       Opening constructor and late bitstream setup overwrite D7 before spawn.
 */

FinalStageEncounterSequence_Update:
/*
 * The object state is always even and therefore directly indexes word entries.
 */
    move.w  recState(a5), d0
    movea.w  FinalStageEncounterSequence_PhaseOffsets(pc, d0.w), a0
/*
 * Each table word is signed relative to the fixed anchor at ROM $04FBBA.
 */
    adda.l  #FinalStageEncounterSequence_InitializeScene, a0
    jmp  (a0)

FinalStageEncounterSequence_PhaseOffsets:
    .2byte  FinalStageEncounterSequence_InitializeScene-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_ClearStageRecords-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForOpeningThreshold-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForSceneFlag-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_StartOpeningStream-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_BeginSpawnThresholds-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_EmitThresholdSpawn-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForPrimarySequence-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForMidpointThreshold-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForMidpointFlag-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForMidEncounterSlot-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_StartMidEncounter-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForLateThreshold-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_QueueFontDecode-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForFontDecode-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_EmitScaledFontWidths-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_StartLateEncounter-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForArenaThreshold-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_ActivateArenaBackdrop-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForBackdropDuration-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_StartBackdropStream-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForBackdropStream-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_CompleteBackdrop-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForFinalThreshold-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_WaitForFinalSlot-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_StartFinalStream-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_QueueFinalTransfers-FinalStageEncounterSequence_InitializeScene
    .2byte  FinalStageEncounterSequence_HoldFinal-FinalStageEncounterSequence_InitializeScene
    .if .-FinalStageEncounterSequence_PhaseOffsets != 0x36+2
        .error "encounter sequence requires word phase offsets $00..$36"
    .endif

/*
 * Phase $00
 */
FinalStageEncounterSequence_InitializeScene:
    addq.w  #0x4, recState(a5)
    clr.w  0x5E(a5) /* @numeric: constructor-only spare WORD; no local reader. */
    bsr.w  FinalStageEncounterSequence_InitializeRecordPools
    bsr.w  FinalStageSceneRecords_ApplyVariantA
    movea.l  #CommandSpawnList_Opening, a1
    bsr.w  CommandSpawnList_Apply
FinalStageEncounterSequence_Return:
    rts

/*
 * Phase $02
 */
FinalStageEncounterSequence_ClearStageRecords:
    move.w  #ObjectSelector_GoldenSilver, recType(a5)
    clr.w  recState(a5)
    movea.w  a5, a0
    clr.w  d0
    move.w  d0, d1
    jmp  RetireNonmatchingRecordsInAllPools.l

/*
 * Phase $04
 */
FinalStageEncounterSequence_WaitForOpeningThreshold:
    cmpi.w  #0x2D0, MapCamera_PlaneA_X.w
    bmi.opt  FinalStageEncounterSequence_WaitForOpeningThreshold_Return
    addq.w  #0x2, recState(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_BeginMessage, BannerMode.w
    move.l  #BannerMessageList_DuckBattalion, BannerMessageListCursor.w
    bsr.w  FinalStageSceneRecords_ApplyVariantB
FinalStageEncounterSequence_WaitForOpeningThreshold_Return:
    rts

/*
 * Phase $06
 */
FinalStageEncounterSequence_WaitForSceneFlag:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    move.w  #ObjectSelector_DuckBattalion, d0
    bra.w  FinalStageSceneRecords_ResetFixedSlot

/*
 * Wait while the shared object slot at $FFFFCB60 is active.
 */
FinalStageEncounterSequence_StartOpeningStream:
    tst.w  (FinalStageSceneRecords_Encounter+recType).w
    bne.opt  FinalStageEncounterSequence_StartOpeningStream_Return
/*
 * Clear the banner handshake and begin actor 0's companion entrance.
 */
    addq.w  #0x2, recState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #0x16, (FinalStageSceneRecords_Actor0+recState).w
/*
 * Schedule CommandStream_OpeningTiles through the persistent command-stream engine.
 */
    movea.l  #CommandStream_OpeningTiles, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
FinalStageEncounterSequence_StartOpeningStream_Return:
    rts

/*
 * Phase $0A advances immediately, clears the threshold-table cursor, and falls through into state $0C logic.
 */
FinalStageEncounterSequence_BeginSpawnThresholds:
    addq.w  #0x2, recState(a5)
    clr.w  FinalStageEncounterSequence_SpawnThresholdCursor(a5)

/*
 * Phase $0C uses the threshold-table cursor as a byte index into threshold/coordinate pairs.
 */
FinalStageEncounterSequence_EmitThresholdSpawn:
    cmpi.w  #0x870, MapCamera_PlaneA_X.w
    bmi.opt  FinalStageEncounterSequence_EmitThresholdSpawn_CheckNext
    addq.w  #0x2, recState(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_LabelAt114A0Begin, BannerMode.w
    bra.w  CommandScene_SpawnSevenScrollBands
FinalStageEncounterSequence_EmitThresholdSpawn_CheckNext:
    movea.l  #FinalStageEncounterSequence_SpawnThresholds, a1
    move.w  FinalStageEncounterSequence_SpawnThresholdCursor(a5), d1
    move.w  (a1, d1.w), d2
    sub.w  MapCamera_PlaneA_X.w, d2
    bpl.opt  FinalStageEncounterSequence_EmitThresholdSpawn_Return
    addq.w  #0x4, FinalStageEncounterSequence_SpawnThresholdCursor(a5)
    addi.w  #0x1D0, d2
    jsr  PlacementSpawnCycleController_FindFreeRecord.l
    bne.opt  FinalStageEncounterSequence_EmitThresholdSpawn_Return
    addq.w  #0x2, d1
    move.w  (a1, d1.w), d3
    move.w  d3, d4
    lsr.w  #0x8, d3
    addi.w  #ObjectSelector_CommandSceneHorizontalHazard, d3
    move.w  d3, recType(a0)
    andi.w  #0xFF, d4
    addi.w  #0x80, d4
    move.w  d4, recScreenY(a0)
    move.w  d2, recScreenX(a0)
FinalStageEncounterSequence_EmitThresholdSpawn_Return:
    rts

/*
 * Nine (camera X threshold, selector delta byte : Y-minus-$80 byte) rows.
 * A threshold is spent BEFORE allocation: failure skips that spawn forever.
 * X is threshold-camera+$1D0; only selector and integer XY are written.
 * The $7FFF sentinel is not reached on the native camera<$870 route.
 */

FinalStageEncounterSequence_SpawnThresholds:
    .2byte  0x0420,((ObjectSelector_DescendingHeavyBody-ObjectSelector_CommandSceneHorizontalHazard)<<8)|(0x100-0x80)
    .2byte  0x04E6,(0xF4-0x80)
    .2byte  0x0560,((ObjectSelector_HeavyBodyDifficultyDrop-ObjectSelector_CommandSceneHorizontalHazard)<<8)|(0xC0-0x80)
    .2byte  0x059B,(0xF4-0x80)
    .2byte  0x0610,(0xF4-0x80)
    .2byte  0x067A,(0xF4-0x80)
    .2byte  0x06F0,(0xF4-0x80)
    .2byte  0x0714,((ObjectSelector_HeavyBodyRandomDrop-ObjectSelector_CommandSceneHorizontalHazard)<<8)|(0x100-0x80)
    .2byte  0x0740,(0xF4-0x80)
    .2byte  0x7FFF

/*
 * Phase $0E
 */
FinalStageEncounterSequence_WaitForPrimarySequence:
    cmpi.w  #0xC, ScenePrimarySequenceStep.w
    bmi.opt  FinalStageEncounterSequence_WaitForPrimarySequence_Return
    addq.w  #0x2, recState(a5)
    bclr  #SceneEvent_FixedCameraBit, SceneEventFlags.w
FinalStageEncounterSequence_WaitForPrimarySequence_Return:
    rts

/*
 * Phase $10
 */
FinalStageEncounterSequence_WaitForMidpointThreshold:
    cmpi.w  #0xA60, MapCamera_PlaneA_X.w
    bmi.opt  FinalStageEncounterSequence_WaitForMidpointThreshold_Return
    addq.w  #0x2, recState(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_FinalStagePinkLobster, BannerMessageListCursor.w
    bsr.w  FinalStageSceneRecords_ApplyVariantB
FinalStageEncounterSequence_WaitForMidpointThreshold_Return:
    rts

/*
 * Phase $12
 */
FinalStageEncounterSequence_WaitForMidpointFlag:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    move.w  #ObjectSelector_PinkLobster, d0
    bra.w  FinalStageSceneRecords_ResetFixedSlot

/*
 * Phase $14
 */
FinalStageEncounterSequence_WaitForMidEncounterSlot:
    tst.w  (FinalStageSceneRecords_Encounter+recType).w
    bne.opt  FinalStageEncounterSequence_WaitForMidEncounterSlot_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x40, FinalStageEncounterSequence_PhaseTimer(a5)
    move.w  #0x30, (FinalStageSceneRecords_Actor0+recState).w
FinalStageEncounterSequence_WaitForMidEncounterSlot_Return:
    rts

/*
 * Phase $16
 */
FinalStageEncounterSequence_StartMidEncounter:
    subq.w  #0x1, FinalStageEncounterSequence_PhaseTimer(a5)
    bpl.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
    movea.l  #CommandSpawnList_MidEncounter, a1
    bra.w  CommandSpawnList_Apply

/*
 * Phase $18
 */
FinalStageEncounterSequence_WaitForLateThreshold:
    cmpi.w  #0xF50, MapCamera_PlaneA_X.w
    bmi.opt  FinalStageEncounterSequence_WaitForLateThreshold_Return
    addq.w  #0x2, recState(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_FinalStageOrange, BannerMessageListCursor.w
    bsr.w  FinalStageSceneRecords_ApplyVariantB
FinalStageEncounterSequence_WaitForLateThreshold_Return:
    rts

/*
 * Phase $1A waits for flag 7 at SceneEventFlags, then schedules the adjacent command list.
 */
/*
 * Queue the opcode-$02 resource decode, then advance to the latch wait.
 * The stream expands `$0FA154` into the `$9000` source used by the width
 * resampler below; CommandStream_Setup raises CommandInterpreterControl.
 */
FinalStageEncounterSequence_QueueFontDecode:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    movea.l  #CommandStream_FontDecode, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    rts

CommandStream_FontDecode:
/*
 * decode 4bpp tiles to RAM; 16 tiles / 512 packed bytes
 * source $0FA154..$0FA26C, destination RAM $FFFF9000
 */
    .2byte  CommandOpcode_BitstreamToRam
    .4byte  CommandInterpreterController_FontDecodeTileBitstream
    .2byte  0x9000

    .2byte  CommandList_End

/*
 * Phase $1C
 */
/* Completion latch: do not emit scaled widths until the queued decode clears. */
FinalStageEncounterSequence_WaitForFontDecode:
    tst.w  CommandInterpreterControl.w
    bne.opt  FinalStageEncounterSequence_WaitForFontDecode_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x7000, FinalStageEncounterSequence_FontResampleVramCursor(a5)
    move.w  #0x1F, FinalStageEncounterSequence_FontResampleWidth(a5)
FinalStageEncounterSequence_WaitForFontDecode_Return:
    rts

/*
 * Phase $1E
 */
/* Decode completion owns $9000..$91FF until all widths 31..16 are emitted.
 * $9200 is the immediate descriptor; shared $9800..$9A01 staging is released
 * before return. Slots advance $200 even when widths 24..17 emit only $120
 * and width 16 emits $80; A4's actual return is deliberately ignored.
 * A5 is preserved around the resampler; other working GP follow its contract.
 * The final width decrement resets the fixed A800 record. */
FinalStageEncounterSequence_EmitScaledFontWidths:
    movea.w  FinalStageEncounterSequence_FontResampleVramCursor(a5), a4
    move.w  FinalStageEncounterSequence_FontResampleWidth(a5), TileResampler_CurrentWidth.w
    movea.w  #FinalStageEncounterSequence_FontDescriptor, a0
    movea.w  #FinalStageEncounterSequence_FontSource, a1
    movem.l  a5, -(a7)
    jsr  TileResampler_EmitCurrentWidth.l
    movem.l  (a7)+, a5
    addi.w  #0x200, FinalStageEncounterSequence_FontResampleVramCursor(a5)
    subq.w  #0x1, FinalStageEncounterSequence_FontResampleWidth(a5)
    cmpi.w  #0x10, FinalStageEncounterSequence_FontResampleWidth(a5)
    bpl.opt  FinalStageEncounterSequence_WaitForFontDecode_Return
    addq.w  #0x2, recState(a5)
    move.w  #ObjectSelector_LinkedArenaCombatPhaseController, d0
    movea.w  #AuxiliaryObjectRecord, a0
    bra.w  FinalStageSceneRecords_ResetSlotFields

/*
 * Wait until the shared object slot at $FFFFA800 becomes inactive.
 */
FinalStageEncounterSequence_StartLateEncounter:
    tst.w  AuxiliaryObjectRecord.w
    bne.w  FinalStageEncounterSequence_Return
/*
 * Release the banner latch and request actor 0's bouncing-actor exit sequence.
 */
    addq.w  #0x2, recState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
    move.w  #0x32, (FinalStageSceneRecords_Actor0+recState).w
/*
 * Schedule CommandStream_LateEncounterTiles, preserving the caller's object/context pointer.
 */
    movea.l  #CommandStream_LateEncounterTiles, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
/*
 * Tail-transfer to CommandSpawnList_Apply with the third spawn list.
 */
    movea.l  #CommandSpawnList_LateEncounter, a1
    bra.w  CommandSpawnList_Apply

/*
 * Wait until the word at MapCamera_PlaneA_X reaches at least $1280.
 */
FinalStageEncounterSequence_WaitForArenaThreshold:
    cmpi.w  #0x1280, MapCamera_PlaneA_X.w
    bmi.w  FinalStageEncounterSequence_Return
/*
 * Announce Black Fly and publish its backdrop tiles.
 */
    addq.w  #0x2, recState(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_FinalStageBlackFly, BannerMessageListCursor.w
/*
 * Select CommandStream_ArenaBackdropTiles and tail-transfer to the shared setup wrapper.
 */
    movea.l  #CommandStream_ArenaBackdropTiles, a0
    bra.w  FinalStageEncounterSequence_RunStreamPreserveContext

/*
 * Phase $24
 */
FinalStageEncounterSequence_ActivateArenaBackdrop:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x80, FinalStageEncounterSequence_PhaseTimer(a5)
    movea.w  #FinalStageSceneRecords_BackdropContact, a0
    move.w  #ObjectSelector_PassiveDisplayRecord, recType(a0)
    move.w  #1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a0)
    move.l  #RecBounds(-32, 2, -96, 96), recSecondaryBoundsLocalTop(a0)
    move.w  #0x120, recScreenX(a0)
    move.w  #0x140, recScreenY(a0)
    rts

/*
 * Phase $26
 */
FinalStageEncounterSequence_WaitForBackdropDuration:
    subq.w  #0x1, FinalStageEncounterSequence_PhaseTimer(a5)
    bpl.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    move.w  #ObjectSelector_MuzzleEscortController, d0
    bra.w  FinalStageSceneRecords_ResetFixedSlot

/*
 * Wait while the shared object slot at $FFFFCB60 is active.
 */
FinalStageEncounterSequence_StartBackdropStream:
    tst.w  (FinalStageSceneRecords_Encounter+recType).w
    bne.opt  FinalStageEncounterSequence_StartBackdropStream_Return
/*
 * Advance state and initialize the backdrop-stream delay timer.
 */
    addq.w  #0x2, recState(a5)
    move.w  #0xE0, FinalStageEncounterSequence_PhaseTimer(a5)
/*
 * Schedule CommandStream_BackdropTiles through the persistent command-stream engine.
 */
    movea.l  #CommandStream_BackdropTiles, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    move.w  #0x26, (FinalStageSceneRecords_Actor0+recState).w
FinalStageEncounterSequence_StartBackdropStream_Return:
    rts

/*
 * Phase $2A
 */
FinalStageEncounterSequence_WaitForBackdropStream:
    subq.w  #0x1, FinalStageEncounterSequence_PhaseTimer(a5)
    bpl.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    rts

/*
 * Phase $2C
 */
FinalStageEncounterSequence_CompleteBackdrop:
    cmpi.w  #0x2C, ScenePrimarySequenceStep.w
    bmi.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    movea.w  #FinalStageSceneRecords_BackdropContact, a0
    move.w  #RecControl_CameraLinked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #BannerMode_LabelAt188E8Begin, BannerMode.w
    move.w  #0x10, ScreenShakeXCountdown.w
    move.b  #0xA6, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #ObjectSelector_LinkedCombatController, d0
    bra.w  FinalStageSceneRecords_ResetFixedSlot

/*
 * Phase $2E
 */
FinalStageEncounterSequence_WaitForFinalThreshold:
    cmpi.w  #0x13F0, MapCamera_PlaneA_X.w
    bmi.opt  FinalStageEncounterSequence_WaitForFinalThreshold_Return
    addq.w  #0x2, recState(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageList_FinalStageGreen, BannerMessageListCursor.w
    bsr.w  FinalStageSceneRecords_ApplyVariantB
    movea.w  #FinalStageSceneRecords_BackdropContact, a0
    move.w  #RecControl_Retire, recRenderState(a0)
FinalStageEncounterSequence_WaitForFinalThreshold_Return:
    rts

/*
 * Phase $30
 */
FinalStageEncounterSequence_WaitForFinalSlot:
    tst.w  (FinalStageSceneRecords_Encounter+recType).w
    bne.opt  FinalStageEncounterSequence_WaitForFinalSlot_Return
    addq.w  #0x2, recState(a5)
FinalStageEncounterSequence_WaitForFinalSlot_Return:
    rts

/*
 * Advance the caller's state and initialize the final-stream delay timer.
 */
FinalStageEncounterSequence_StartFinalStream:
    addq.w  #0x2, recState(a5)
    move.w  #0x20, FinalStageEncounterSequence_PhaseTimer(a5)
/*
 * Schedule CommandStream_FinalTiles through the persistent command-stream engine.
 */
    movea.l  #CommandStream_FinalTiles, a0
/*
 * CommandStream_Setup may clobber a5, so preserve the caller's object/context pointer.
 */
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    rts

/*
 * Phase $34
 */
FinalStageEncounterSequence_QueueFinalTransfers:
    subq.w  #0x1, FinalStageEncounterSequence_PhaseTimer(a5)
    bpl.w  FinalStageEncounterSequence_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x3A, (FinalStageSceneRecords_Actor0+recState).w
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #BannerMode_LabelAt188E8Draw, BannerMode.w
    move.w  #0x170, BannerGlyphX.w
    move.w  #0x100, BannerGlyphY.w
    move.w  #0x7FFF, BannerTimer.w
    bra.w  FinalStageEncounterSequence_QueueFixed4x4Transfers

/*
 * Final state $36 handler selected by FinalStageEncounterSequence_Update.
 */
FinalStageEncounterSequence_HoldFinal:
    rts

/*
 * Confirmed call from state $00: initialize four records, then tail-transfer to the $FFFFA800 record initializer.
 */
FinalStageEncounterSequence_InitializeRecordPools:
    moveq  #3, d7
    bsr.opt  FinalStageSceneRecords_InitializeSlots
    bra.opt  FinalStageSceneRecords_InitializeAnchorRecord

/*
 * Alternate byte-distinct entry with the same observed call sequence; no confirmed static caller yet.
 */
FinalStageEncounterSequence_InitializeRecordPoolsAlternate:
    moveq  #3, d7
    bsr.opt  FinalStageSceneRecords_InitializeSlots
    bra.opt  FinalStageSceneRecords_InitializeAnchorRecord

/*
 * Initialize d7+1 records at $FFFFC9E0 with stride $60 from the packed table at $050090.
 */
FinalStageSceneRecords_InitializeSlots:
    movea.w  #FinalStageSceneRecords_Actor0, a0
    movea.l  #FinalStageSceneRecords_InitialSlotDescriptors, a1
    moveq  #0, d0
/*
 * Per-record body: clear runtime fields and copy one 10-byte initialization tuple.
 */
FinalStageSceneRecords_InitializeSlotLoop:
    move.w  #FinalStageSceneActor_IdleRenderState, recRenderState(a0)
    move.b  d0, recRenderPriorityBucket(a0)
    move.w  d0, recState(a0)
    move.w  d0, recWordMappingTimer(a0)
    move.w  (a1)+, recTileAttributes(a0)
    move.l  (a1)+, recMappingFrame(a0)
    move.w  (a1)+, recScreenX(a0)
    move.w  (a1)+, recType(a0)
    move.w  #0x158, recScreenY(a0)
    clr.b  FinalStageSceneActor_VariantLock(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, FinalStageSceneRecords_InitializeSlotLoop
    rts

/*
 * Initialize the fixed object record at $FFFFA800; d0 supplies its initial phase state.
 */
FinalStageSceneRecords_InitializeAnchorRecord:
    movea.w  #AuxiliaryObjectRecord, a0
/*
 * A800 uses cached tiles; old cache-extension words +$DC/+$E0 survive birth.
 */
    move.w  #ObjectSelector_FinalStageCachedExitActor, recType(a0)
    move.w  #FinalStageSceneActor_IdleRenderState, recRenderState(a0)
    move.w  #AuxiliarySpriteCache_HighTileBase|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a0)
    move.w  d0, recState(a0)
    move.l  #SharedWordTimedSpriteMapping_Entry, recMappingFrame(a0)
    move.w  d0, recWordMappingTimer(a0)
    move.w  #AuxiliarySpriteCache_HighVram, recCachedTileDestination(a0)
    move.w  #0x168, recScreenX(a0)
    move.w  #0x150, recScreenY(a0)
    move.b  #ActorVariant_Unlocked, FinalStageSceneActor_VariantLock(a0)
    rts

/*
 * Four tuples: tile attributes.w, packed animation.l, integer screen X.w,
 * selector.w. Constructor supplies shared Y=$158 and clears phase/timer/lock/
 * priority only; coordinate fractions, motion and collision state survive.
 */

FinalStageSceneRecords_InitialSlotDescriptors:
    .2byte  0x8300
    .4byte  CommandListMultiPhaseSprite_InitialAnimation
    .2byte  0x0120,ObjectSelector_FinalStageCompanionChoreography
    .2byte  0x8B00
    .4byte  SharedCommandDescendingLinkedCombat_InitialAnimation
    .2byte  0x01B6,ObjectSelector_FinalStageLeapingActor
    .2byte  0x8300
    .4byte  CommandListThresholdLandingSprite_InitialAnimation
    .2byte  0x00E0,ObjectSelector_FinalStageBouncingActor
    .2byte  0x8B00
    .4byte  CommandListLinkedPairExit_ActiveAnimation
    .2byte  0x00AC,ObjectSelector_FinalStagePairedExitActor

/*
 * Full entry selects the fixed record at $FFFFCB60.
 */
FinalStageSceneRecords_ResetFixedSlot:
    movea.w  #FinalStageSceneRecords_Encounter, a0
/*
 * Shared partial reset: selector, phase, render, collision membership, vitality
 * and full XY velocity only. Mapping, positions, fractions and other fields stay.
 */
FinalStageSceneRecords_ResetSlotFields:
    move.w  d0, recType(a0)
    moveq  #0, d0
    move.w  d0, recState(a0)
    move.w  d0, recRenderState(a0)
    move.b  d0, recCollisionMembership(a0)
    move.w  d0, recVitality(a0)
    move.l  d0, recMotionX(a0)
    move.l  d0, recMotionY(a0)
    rts

/*
 * Run CommandStream_Setup while preserving the state-machine context pointer in a5.
 */
FinalStageEncounterSequence_RunStreamPreserveContext:
    move.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movea.l  (a7)+, a5
    rts

/*
 * @input D0.w first selector to preserve
 * @input D1.w second selector to preserve
 * @output A0.l C980 after the final fixed-pool scan
 * @trash A0
 * @effect replaces nonmatching live selectors with the no-op selector and writes
 *         retired render state in CBC0..DFA0 and A800/C800. No queue/port write.
 * @note Other GP/stack preserved; final CMPA leaves NZVC=$4, X unchanged.
 *       Pool alignment/bounds are assumed; selected records are not cleared yet.
 */
FinalStageSceneRecords_RetireExceptSelectorPair:
    movea.w  #FinalStageSceneRecords_RetirementSuffix, a0
    jmp  RetireNonmatchingRecordsInAllPools.l

/*
 * Submit three fixed RAM source and destination-word pairs through VdpDmaQueue_Append4x4BlockWithShadow.
 */
FinalStageEncounterSequence_QueueFixed4x4Transfers:
    move.w  #GameVram_PlaneA+0x658, d1
    move.l  #FinalStageEncounterSequence_FinalMetatileA, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0x858, d1
    move.l  #FinalStageEncounterSequence_FinalMetatileB, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    move.w  #GameVram_PlaneA+0xA58, d1
    move.l  #FinalStageEncounterSequence_FinalMetatileC, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts

/*
 * Four entry stubs select byte offsets 0, 2, 4, or 6 and first update the fixed $FFFFA800 record.
 */
FinalStageSceneRecords_ApplyVariantA:
    moveq  #0, d0
    bsr.opt  FinalStageSceneRecords_ApplyAnchorVariant
    bra.opt  FinalStageSceneRecords_ApplyVariantCommon
FinalStageSceneRecords_ApplyVariantB:
    moveq  #2, d0
    bsr.opt  FinalStageSceneRecords_ApplyAnchorVariant
    bra.opt  FinalStageSceneRecords_ApplyVariantCommon
/*
 * @trash A0 A1 A2 D0 D1 D7
 * @effect requests variant C on A800 and four scene actors whose lock is zero
 *         and selector matches. Only phase WORDs change; no timer reset or
 *         allocation, sound, queue or hardware writes. Skips retain row index.
 * @note Other GP/stack preserved; CCR not a result. Returns D7.w=$FFFF.
 */
FinalStageSceneRecords_ApplyVariantC:
    moveq  #4, d0
    bsr.opt  FinalStageSceneRecords_ApplyAnchorVariant
    bra.opt  FinalStageSceneRecords_ApplyVariantCommon
FinalStageSceneRecords_ApplyVariantD:
    moveq  #6, d0
    bsr.opt  FinalStageSceneRecords_ApplyAnchorVariant
/*
 * Walk C9E0/CA40/CAA0/CB00. A locked or replaced actor is skipped without
 * advancing the phase-row index: later eligible actors then use an earlier row.
 * This is the original behavior, not four independent row lookups.
 */
FinalStageSceneRecords_ApplyVariantCommon:
    movea.w  #FinalStageSceneRecords_Actor0, a0
    movea.l  #FinalStageSceneRecords_VariantPhaseValues, a1
    movea.l  #FinalStageSceneRecords_SlotSelectorTable, a2
    move.w  #0x3, d7
FinalStageSceneRecords_ApplyVariantLoop:
    tst.b  FinalStageSceneActor_VariantLock(a0)
    bne.opt  FinalStageSceneRecords_AdvanceSlot
    move.w  recType(a0), d1
    cmp.w  (a2), d1
    bne.opt  FinalStageSceneRecords_AdvanceSlot
    move.w  (a1, d0.w), recState(a0)
    addq.w  #0x8, d0
FinalStageSceneRecords_AdvanceSlot:
    lea.l  ObjectRecordSize(a0), a0
    adda.l  #0x2, a2
    dbra  d7, FinalStageSceneRecords_ApplyVariantLoop
    rts

/*
 * If the fixed $FFFFA800 record has a zero object parameter and selector $03D4,
 * select its phase value by the caller's even byte offset.
 */
FinalStageSceneRecords_ApplyAnchorVariant:
    movea.w  #AuxiliaryObjectRecord, a0
    tst.b  FinalStageSceneActor_VariantLock(a0)
    bne.opt  FinalStageSceneRecords_ApplyAnchorVariant_Return
    cmpi.w  #ObjectSelector_FinalStageCachedExitActor, recType(a0)
    bne.opt  FinalStageSceneRecords_ApplyAnchorVariant_Return
    move.w  FinalStageSceneRecords_AnchorPhaseValues(pc, d0.w), recState(a0)
FinalStageSceneRecords_ApplyAnchorVariant_Return:
    rts

/*
 * Four rows of variant A/B/C/D phase WORDs. Row index counts eligible actors,
 * not physical slots; see the skip rule above.
 */

FinalStageSceneRecords_VariantPhaseValues:
    .2byte  0x0000,0x0006,0x000C,0x0010 /* record 0 */
    .2byte  0x0000,0x0006,0x000C,0x0010 /* record 1 */
    .2byte  0x0000,0x0006,0x000A,0x000E /* record 2 */
    .2byte  0x0000,0x0006,0x000A,0x000E /* record 3 */

/*
 * A800 variant A/B/C/D phases; independent of the four-row index.
 */

FinalStageSceneRecords_AnchorPhaseValues:
    .2byte  0x0000,0x0006,0x000A,0x000E

/*
 * Expected selectors for physical actor slots 0..3, even when a row is skipped.
 */

FinalStageSceneRecords_SlotSelectorTable:
    .2byte  ObjectSelector_FinalStageCompanionChoreography,ObjectSelector_FinalStageLeapingActor
    .2byte  ObjectSelector_FinalStageBouncingActor,ObjectSelector_FinalStagePairedExitActor

/*
 * @input A5.l actor 0 at C9E0, phase $00..$4C in steps of 2
 * @trash A0 A1 A2 D0 D1 D7
 * @effect own phase/mapping/timers/pose/velocity; drives other fixed actor phases
 *         and DE80 companion XY/facing/priority; partial CE00 marker and D400
 *         appearance births, sound requests and scene/banner latch writes.
 * @note Other GP/stack preserved; CCR not a result. RandomState is sampled, not
 *       advanced. WORD velocity seeds retain fractions; engine applies motion
 *       on the next eligible pass. $46 holds and $4C emits until stage cleanup;
 *       no local retirement. Allocation failure leaves earlier births intact.
 */
FinalStageCompanionChoreography_Update:
    move.w  recState(a5), d0
    movea.w  FinalStageCompanionChoreography_PhaseOffsets(pc, d0.w), a0
    adda.l  #FinalStageCompanionChoreography_Initialize, a0
    jmp  (a0)

    .equ CompanionPhase_Init, 0x00
    .equ CompanionPhase_AdvanceMap, 0x02
    .equ CompanionPhase_WaitCycle, 0x04
    .equ CompanionPhase_SecondLoop, 0x06
    .equ CompanionPhase_ThirdLoop, 0x08
    .equ CompanionPhase_RepeatOrEnd, 0x0A
    .equ CompanionPhase_HoldThirdMap, 0x0C
    .equ CompanionPhase_ResetCycle, 0x0E
    .equ CompanionPhase_BeginPulse, 0x10
    .equ CompanionPhase_ReturnPulse, 0x12
    .equ CompanionPhase_RepeatPulse, 0x14
    .equ CompanionPhase_Spawn, 0x16
    .equ CompanionPhase_MoveIn, 0x18
    .equ CompanionPhase_Pause, 0x1A
    .equ CompanionPhase_Flash, 0x1C
    .equ CompanionPhase_MoveOut, 0x1E
    .equ CompanionPhase_MoveBack, 0x20
    .equ CompanionPhase_QueueTrans, 0x22
    .equ CompanionPhase_WaitTrans, 0x24
    .equ CompanionPhase_TransPulse, 0x26
    .equ CompanionPhase_FlickerTrans, 0x28
    .equ CompanionPhase_QueueTrans2, 0x2A
    .equ CompanionPhase_QueueTrans3, 0x2C
    .equ CompanionPhase_Restart, 0x2E
    .equ CompanionPhase_SignalAux, 0x30
    .equ CompanionPhase_BounceExit, 0x32
    .equ CompanionPhase_AdvanceBounceX, 0x34
    .equ CompanionPhase_FinalPulse, 0x36
    .equ CompanionPhase_ResetFinal, 0x38
    .equ CompanionPhase_ReleaseMarkers, 0x3A
    .equ CompanionPhase_CenterEnd, 0x3C
    .equ CompanionPhase_DescendEnd, 0x3E
    .equ CompanionPhase_LandEnd, 0x40
    .equ CompanionPhase_ClearLatch, 0x42
    .equ CompanionPhase_SpawnImpact, 0x44
    .equ CompanionPhase_PostImpact, 0x46
    .equ CompanionPhase_ImpactSound, 0x48
    .equ CompanionPhase_ExpandImpact, 0x4A
    .equ CompanionPhase_EmitTrail, 0x4C
FinalStageCompanionChoreography_PhaseOffsets:
    .2byte  FinalStageCompanionChoreography_Initialize-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_AdvanceMapping-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_WaitForCycle-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_BeginSecondaryLoop-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_BeginTertiaryLoop-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_RepeatOrFinish-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_HoldTertiaryMapping-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_ResetCycle-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_BeginPulse-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_ReturnPulse-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_RepeatPulse-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_SpawnCompanion-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_MoveCompanionIn-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_PauseCompanion-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_FlashCompanion-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_MoveCompanionOut-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_MoveCompanionBack-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_QueueTransition-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_WaitForTransition-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_BeginTransitionPulse-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_FlickerTransition-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_QueueSecondTransition-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_QueueThirdTransition-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_RestartFromCompanion-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_SignalAuxiliaryRecord-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_RequestBouncingActorExit-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_AdvanceBouncingActorX-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_QueueFinalPulse-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_ResetFinalCycle-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_ReleaseEndpointMarkers-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_CenterEndpoint-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_DescendEndpoint-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_LandEndpoint-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_ClearSceneLatch-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_SpawnImpactChild-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_IdleAfterImpact-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_QueueImpactSound-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_ExpandImpact-FinalStageCompanionChoreography_Initialize
    .2byte  FinalStageCompanionChoreography_EmitParticleTrail-FinalStageCompanionChoreography_Initialize
    .if .-FinalStageCompanionChoreography_PhaseOffsets != 0x4C+2
        .error "companion choreography requires word phase offsets $00..$4C"
    .endif

/*
 * Phase $00
 */
FinalStageCompanionChoreography_Initialize:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_InitialAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7F, d0
    addi.w  #0x100, d0
    move.w  d0, FinalStageCompanionChoreography_PhaseTimer(a5)
FinalStageCompanionChoreography_Return:
    rts

/*
 * Phase $02
 */
FinalStageCompanionChoreography_AdvanceMapping:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_SecondaryLoopAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x20, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $04
 */
FinalStageCompanionChoreography_WaitForCycle:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_Return
    subq.w  #0x4, recState(a5)
    rts

/*
 * Phase $06
 */
FinalStageCompanionChoreography_BeginSecondaryLoop:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_SecondaryLoopAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x20, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x3, FinalStageCompanionChoreography_RepeatCount(a5)
    rts

/*
 * Phase $08
 */
FinalStageCompanionChoreography_BeginTertiaryLoop:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x1C, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #CommandListMultiPhaseSprite_InitialAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Phase $0A
 */
FinalStageCompanionChoreography_RepeatOrFinish:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_Return
    subq.w  #0x1, FinalStageCompanionChoreography_RepeatCount(a5)
    bpl.opt  FinalStageCompanionChoreography_RepeatPulseSetup
    clr.w  recState(a5)
    rts
FinalStageCompanionChoreography_RepeatPulseSetup:
    subq.w  #0x4, recState(a5)
    move.w  #0x20, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #CommandListMultiPhaseSprite_SecondaryLoopAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $0C
 */
FinalStageCompanionChoreography_HoldTertiaryMapping:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_PulseAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x80, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $0E
 */
FinalStageCompanionChoreography_ResetCycle:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    clr.w  recState(a5)
    rts

/*
 * Phase $10
 */
FinalStageCompanionChoreography_BeginPulse:
    addq.w  #0x2, recState(a5)
    move.w  #0x18, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #CommandListMultiPhaseSprite_PulseAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Phase $12
 */
FinalStageCompanionChoreography_ReturnPulse:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x18, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #CommandListMultiPhaseSprite_InitialAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Phase $14
 */
FinalStageCompanionChoreography_RepeatPulse:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    subq.w  #0x2, recState(a5)
    move.w  #0x18, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #CommandListMultiPhaseSprite_PulseAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Phase $16
 */
FinalStageCompanionChoreography_SpawnCompanion:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    movea.w  #FinalStageSceneRecords_Companion, a0
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderPacked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x300|VDP_TilePriority, recTileAttributes(a0)
    move.l  #SharedCommandCompanionDuckBattalion_LaunchFrame, recMappingFrame(a0)
    move.w  #0x70, recScreenX(a0)
    clr.b  recRenderPriorityBucket(a0)
    clr.w  recState(a0)
    clr.b  recCollisionMembership(a0)
    rts

/*
 * Phase $18
 */
FinalStageCompanionChoreography_MoveCompanionIn:
    movea.w  #FinalStageSceneRecords_Companion, a0
    bsr.w  FinalStageSceneActor_SetScreenYByFrameBit
    addq.w  #0x1, recScreenX(a0)
    cmpi.w  #0xC4, recScreenX(a0)
    bmi.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x20, FinalStageCompanionChoreography_PhaseTimer(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    move.w  #0x15C, recScreenY(a0)
    rts

/*
 * Phase $1A
 */
FinalStageCompanionChoreography_PauseCompanion:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x40, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $1C
 */
FinalStageCompanionChoreography_FlashCompanion:
    movea.w  #FinalStageSceneRecords_Companion, a0
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bsr.w  FinalStageSceneActor_SetScreenYByConditionCodes
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x2, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.b  #0x4, (FinalStageSceneRecords_Actor3+recRenderPriorityBucket).w
    rts

/*
 * Phase $1E
 */
FinalStageCompanionChoreography_MoveCompanionOut:
    movea.w  #FinalStageSceneRecords_Companion, a0
    bsr.w  FinalStageSceneActor_SetScreenYByFrameBit
    subq.w  #0x4, recScreenX(a0)
    cmpi.w  #0x94, recScreenX(a0)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    clr.b  recRenderPriorityBucket(a0)
    rts

/*
 * Phase $20
 */
FinalStageCompanionChoreography_MoveCompanionBack:
    movea.w  #FinalStageSceneRecords_Companion, a0
    bsr.w  FinalStageSceneActor_SetScreenYByFrameBit
    addq.w  #0x4, recScreenX(a0)
    cmpi.w  #0xC4, recScreenX(a0)
    bmi.w  FinalStageCompanionChoreography_Return
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a0)
    move.b  #0x4, recRenderPriorityBucket(a0)
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_RepeatCompanionReturn
    addq.w  #0x2, recState(a5)
    move.w  #0x15C, recScreenY(a0)
    move.w  #0x40, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts
FinalStageCompanionChoreography_RepeatCompanionReturn:
    subq.w  #0x2, recState(a5)
    rts

/*
 * Phase $22
 */
FinalStageCompanionChoreography_QueueTransition:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_TransitionAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0xA0, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x12, (FinalStageSceneRecords_Actor3+recState).w
    rts

/*
 * Phase $24
 */
FinalStageCompanionChoreography_WaitForTransition:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bmi.w  FinalStageSceneRecords_ApplyVariantA
FinalStageCompanionChoreography_WaitReturn:
    rts

/*
 * Phase $26
 */
FinalStageCompanionChoreography_BeginTransitionPulse:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_PulseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x30, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x6, (FinalStageSceneRecords_Actor1+recState).w
    rts

/*
 * Phase $28
 */
FinalStageCompanionChoreography_FlickerTransition:
    bsr.opt  FinalStageCompanionChoreography_UpdateTransitionFlicker
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_WaitReturn
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x20, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x158, recScreenY(a5)
    rts
FinalStageCompanionChoreography_UpdateTransitionFlicker:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  FinalStageCompanionChoreography_UseLowerTransitionPosition
    move.w  #0x158, recScreenY(a5)
    rts
FinalStageCompanionChoreography_UseLowerTransitionPosition:
    move.w  #0x15C, recScreenY(a5)
    rts

/*
 * Phase $2A
 */
FinalStageCompanionChoreography_QueueSecondTransition:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_WaitReturn
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_TransitionAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x40, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $2C
 */
FinalStageCompanionChoreography_QueueThirdTransition:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_WaitReturn
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_TransitionAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x50, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x14, (FinalStageSceneRecords_Actor1+recState).w
    rts

/*
 * Phase $2E
 */
FinalStageCompanionChoreography_RestartFromCompanion:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_WaitReturn
    move.w  #CompanionPhase_SecondLoop, recState(a5)
    rts

/*
 * Phase $30
 */
FinalStageCompanionChoreography_SignalAuxiliaryRecord:
    subq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_TransitionAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x80, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x12, (AuxiliaryObjectRecord+recState).w
    rts

/*
 * Phase $32
 */
FinalStageCompanionChoreography_RequestBouncingActorExit:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_PulseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x12, (FinalStageSceneRecords_Actor2+recState).w
    rts

/*
 * Phase $34
 */
FinalStageCompanionChoreography_AdvanceBouncingActorX:
    addq.w  #0x1, (FinalStageSceneRecords_Actor2+recScreenX).w
    cmpi.w  #0x100, (FinalStageSceneRecords_Actor2+recScreenX).w
    bmi.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0xB0, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $36
 */
FinalStageCompanionChoreography_QueueFinalPulse:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_TransitionAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x40, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $38
 */
FinalStageCompanionChoreography_ResetFinalCycle:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    clr.w  recState(a5)
    rts

/*
 * Phase $3A
 */
FinalStageCompanionChoreography_ReleaseEndpointMarkers:
    cmpi.w  #0x34, ScenePrimarySequenceStep.w
    bmi.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x350|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.l  #SharedCommandPostDefeat_LandingPreLaunchAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x150, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  BannerMode.w
    move.w  #0x5C, d1
    bsr.opt  FinalStageCompanionChoreography_SpawnEndpointMarker
    move.w  #0x1E8, d1
FinalStageCompanionChoreography_SpawnEndpointMarker:
    jsr  FindFreeRecord_CE00.l
    bne.w  FinalStageCompanionChoreography_Return
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_RenderPacked|RecControl_CameraLinked, recRenderState(a0)
    clr.w  recTileAttributes(a0)
    move.l  #PackedSpriteFrame_SharedPacked_164, recMappingFrame(a0)
    move.w  d1, recScreenX(a0)
    move.w  #0x160, recScreenY(a0)
    rts

/*
 * Phase $3C
 */
FinalStageCompanionChoreography_CenterEndpoint:
    move.w  FinalStageSceneRecords_PlaneBVScrollSample.w, d0
    subi.w  #0x100, d0
    asr.w  #0x1, d0
    move.w  #0x150, d1
    sub.w  d0, d1
    move.w  d1, recScreenY(a5)
    cmpi.w  #0x38, ScenePrimarySequenceStep.w
    bmi.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x40, FinalStageCompanionChoreography_PhaseTimer(a5)
    rts

/*
 * Phase $3E
 */
FinalStageCompanionChoreography_DescendEndpoint:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_DescendingImpactAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x4, recMotionX(a5)
    move.w  #0xFFFD, recMotionY(a5)
    rts

/*
 * Phase $40
 */
FinalStageCompanionChoreography_LandEndpoint:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  FinalStageCompanionChoreography_Return
    cmpi.w  #0x140, recScreenY(a5)
    bmi.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x10, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.w  #0x140, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.l  #SharedCommandPostDefeat_LandingPreLaunchAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $42
 */
FinalStageCompanionChoreography_ClearSceneLatch:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x60, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #SharedStoryCommandPostDefeat_StaticPoseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    rts

/*
 * Phase $44
 */
FinalStageCompanionChoreography_SpawnImpactChild:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.w  FinalStageCompanionChoreography_Return
    addq.w  #0x2, recState(a5)
    move.b  #0xC3, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  #FinalStageSceneRecords_Companion, a0
    move.w  #ObjectSelector_FourRecordOrbitController, recType(a0)
    clr.w  recRenderState(a0)
    clr.w  recState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subq.w  #0x8, recScreenY(a0)
    rts

/*
 * Phase $46
 */
FinalStageCompanionChoreography_IdleAfterImpact:
    rts

/*
 * Phase $48
 */
FinalStageCompanionChoreography_QueueImpactSound:
    addq.w  #0x2, recState(a5)
    move.w  #0x100, FinalStageCompanionChoreography_PhaseTimer(a5)
    move.l  #CommandListMultiPhaseSprite_DescendingImpactAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xA5, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Phase $4A
 */
FinalStageCompanionChoreography_ExpandImpact:
    subq.w  #0x1, FinalStageCompanionChoreography_PhaseTimer(a5)
    bpl.opt  FinalStageCompanionChoreography_UpdateImpactFlicker
    addq.w  #0x2, recState(a5)
    move.l  #CommandListMultiPhaseSprite_ImpactExpansionAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.w  #0x140, recScreenY(a5)
    rts
FinalStageCompanionChoreography_UpdateImpactFlicker:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  FinalStageCompanionChoreography_ClearImpactDisplayBit
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    bra.opt  FinalStageCompanionChoreography_UpdateImpactVerticalFlicker
FinalStageCompanionChoreography_ClearImpactDisplayBit:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
FinalStageCompanionChoreography_UpdateImpactVerticalFlicker:
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  FinalStageCompanionChoreography_UseLowerImpactPosition
    move.w  #0x140, recScreenY(a5)
    rts
FinalStageCompanionChoreography_UseLowerImpactPosition:
    move.w  #0x143, recScreenY(a5)
    rts

/*
 * Phase $4C
 */
FinalStageCompanionChoreography_EmitParticleTrail:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  FinalStageCompanionChoreography_UpdateTrailPriority
    jsr  FindFreeRecord_D400.l
    bne.opt  FinalStageCompanionChoreography_UpdateTrailPriority
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_SmokePuffPal3Short, AppearanceRecord_ScriptCursor(a0)
    move.w  RandomState.w, d0
    andi.w  #0xF, d0
    subq.w  #0x8, d0
    add.w  recScreenX(a5), d0
    move.w  d0, recScreenX(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x8, d0
    add.w  recScreenY(a5), d0
    move.w  d0, recScreenY(a0)
    move.w  #0xFFFF, recMotionY(a0)
FinalStageCompanionChoreography_UpdateTrailPriority:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  FinalStageCompanionChoreography_UseHighTrailPriority
    clr.b  recRenderPriorityBucket(a5)
    rts
FinalStageCompanionChoreography_UseHighTrailPriority:
    move.b  #0xC0, recRenderPriorityBucket(a5)
    rts

/*
 * Select object word $14 as $015C or $015F from input bit 3 at $00A001.
 */
FinalStageSceneActor_SetScreenYByFrameBit:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
/*
 * Alternate entry consumes the caller's Z; subsequent MOVE replaces CCR.
 */
FinalStageSceneActor_SetScreenYByConditionCodes:
    bne.opt  FinalStageSceneActor_UseAlternateScreenY
    move.w  #0x15C, recScreenY(a0)
    rts
FinalStageSceneActor_UseAlternateScreenY:
    move.w  #0x15F, recScreenY(a0)
    rts

/*
 * @input A5.l actor 1 at CA40, phase $00..$26 in steps of 2
 * @trash A0 D0
 * @effect own animation/timer/phase/variant lock/facing, integer landing Y and
 *         full launch velocities; later phases add gravity, not position.
 * @note Other GP/stack preserved; CCR not a result. No allocation/queue/port
 *       writes. Native exit uses engine culling; reaching the second landing at
 *       $26 advances unchecked to $28 beyond this table. Do not force that
 *       path on a resident actor. Natural cull timing is not proved here.
 */
FinalStageLeapingActor_Update:
    move.w  recState(a5), d0
    movea.w  FinalStageLeapingActor_PhaseOffsets(pc, d0.w), a0
    adda.l  #FinalStageLeapingActor_Initialize, a0
    jmp  (a0)

FinalStageLeapingActor_PhaseOffsets:
    .2byte  FinalStageLeapingActor_Initialize-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_AdvanceMapping-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_WaitForCycle-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_BeginDescent-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_HoldDescent-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_HoldDescentAnimation-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_BeginLongActiveAnimation-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_ResetCycle-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_BeginActiveHold-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_IdleBeforeLaunch-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_ApplyHorizontalStep-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_ApplyFallVelocity-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_ApplyFallGravity-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_SettleOnGround-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_TimedGroundHold-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_ClearHorizontalFlip-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_BeginFall-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_LaunchAway-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_ApplyFallGravity-FinalStageLeapingActor_Initialize
    .2byte  FinalStageLeapingActor_SettleOnGround-FinalStageLeapingActor_Initialize
    .if .-FinalStageLeapingActor_PhaseOffsets != 0x26+2
        .error "leaping actor requires word phase offsets $00..$26; $28 is outside"
    .endif

/*
 * Phase $00
 */
FinalStageLeapingActor_Initialize:
    addq.w  #0x2, recState(a5)
    move.l  #SharedCommandDescendingLinkedCombat_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7F, d0
    addi.w  #0x80, d0
    move.w  d0, FinalStageLeapingActor_PhaseTimer(a5)
FinalStageLeapingActor_Return:
    rts

/*
 * Phase $02
 */
FinalStageLeapingActor_AdvanceMapping:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.opt  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #SharedCommandDescendingLinkedCombat_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x4, FinalStageLeapingActor_PhaseTimer(a5)
    rts

/*
 * Phase $04
 */
FinalStageLeapingActor_WaitForCycle:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.opt  FinalStageLeapingActor_Return
    subq.w  #0x4, recState(a5)
    rts

/*
 * Phase $06
 */
FinalStageLeapingActor_BeginDescent:
    addq.w  #0x2, recState(a5)
    move.l  #SharedCommandDescendingLinkedCombat_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x140, FinalStageLeapingActor_PhaseTimer(a5)
    rts

/*
 * Phase $08
 */
FinalStageLeapingActor_HoldDescent:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.opt  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListDescendingSprite_DescentAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $0A
 */
FinalStageLeapingActor_HoldDescentAnimation:
    rts

/*
 * Phase $0C
 */
FinalStageLeapingActor_BeginLongActiveAnimation:
    addq.w  #0x2, recState(a5)
    move.l  #SharedCommandDescendingLinkedCombat_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x180, FinalStageLeapingActor_PhaseTimer(a5)
    rts

/*
 * Phase $0E
 */
FinalStageLeapingActor_ResetCycle:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.opt  FinalStageLeapingActor_Return
    clr.w  recState(a5)
    rts

/*
 * Phase $10
 */
FinalStageLeapingActor_BeginActiveHold:
    addq.w  #0x2, recState(a5)
    move.l  #SharedCommandDescendingLinkedCombat_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $12
 */
FinalStageLeapingActor_IdleBeforeLaunch:
    rts

/*
 * Phase $14
 */
FinalStageLeapingActor_ApplyHorizontalStep:
    subi.w  #0x10, recScreenX(a5)

/*
 * Phase $20
 */
FinalStageLeapingActor_BeginFall:
    move.b  #ActorVariant_Locked, FinalStageSceneActor_VariantLock(a5)
    addq.w  #0x2, recState(a5)
    move.w  #0x336|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.l  #PackedSpriteAnimation_SharedGreenNeutralDescent, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x14, FinalStageLeapingActor_PhaseTimer(a5)
    rts

/*
 * Phase $16
 */
FinalStageLeapingActor_ApplyFallVelocity:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.w  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #PackedSpriteAnimation_SharedGreenDescendLaunch, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #RecControl_RenderMovingTimedPacked|RecControl_CullOutsideExtendedBounds|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a5)
    move.l  #-0x54000, recMotionX(a5)
    move.l  #-0x48000, recMotionY(a5)
    rts

/*
 * Phase $18, $24
 */
FinalStageLeapingActor_ApplyFallGravity:
    addi.l  #0x3C00, recMotionY(a5)
    bmi.w  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #PackedSpriteAnimation_SharedGreenLandingFall, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $1A, $26
 */
FinalStageLeapingActor_SettleOnGround:
    addi.l  #0x3C00, recMotionY(a5)
    cmpi.w  #0x158, recScreenY(a5)
    bmi.w  FinalStageLeapingActor_Return
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    addq.w  #0x2, recState(a5)
    move.w  #0x158, recScreenY(a5)
    move.l  #PackedSpriteAnimation_SharedGreenNeutralDescent, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x30, FinalStageLeapingActor_PhaseTimer(a5)
    rts

/*
 * Phase $1C
 */
FinalStageLeapingActor_TimedGroundHold:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.w  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x20, FinalStageLeapingActor_PhaseTimer(a5)
    move.l  #PackedSpriteAnimation_SharedGreenIdleHold, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $1E
 */
FinalStageLeapingActor_ClearHorizontalFlip:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.w  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.w  #0x18, FinalStageLeapingActor_PhaseTimer(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts

/*
 * Phase $22
 */
FinalStageLeapingActor_LaunchAway:
    subq.w  #0x1, FinalStageLeapingActor_PhaseTimer(a5)
    bpl.w  FinalStageLeapingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #PackedSpriteAnimation_SharedGreenDescendLaunch, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #-0x6A000, recMotionX(a5)
    move.l  #-0x32000, recMotionY(a5)
    rts

/*
 * @input A5.l actor 2 at CAA0, phase $00..$1A in steps of 2
 * @trash A0 D0
 * @effect own animation/timer/phase/lock/pose and full launch velocities;
 *         $1A reloads upward velocity at the floor without clamping Y or exiting.
 * @note Other GP/stack preserved; CCR not a result. Motion is engine-owned;
 *       cull-enabled launch leaves retirement to that engine service.
 *       No allocation/sound/queue/port writes; natural cull timing unproved.
 */
FinalStageBouncingActor_Update:
    move.w  recState(a5), d0
    movea.w  FinalStageBouncingActor_PhaseOffsets(pc, d0.w), a0
    adda.l  #FinalStageBouncingActor_Initialize, a0
    jmp  (a0)

FinalStageBouncingActor_PhaseOffsets:
    .2byte  FinalStageBouncingActor_Initialize-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_SelectAlternateMapping-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_WaitForCycle-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_BeginLanding-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_ResetCycle-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_BeginThresholdApproach-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_IdleBeforeThreshold-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_BeginThresholdCrossing-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_IdleBeforeDescent-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_BeginDescent-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_TrackThreshold-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_TimedDescent-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_ApplyLandingVelocity-FinalStageBouncingActor_Initialize
    .2byte  FinalStageBouncingActor_BounceAtFloor-FinalStageBouncingActor_Initialize
    .if .-FinalStageBouncingActor_PhaseOffsets != 0x1A+2
        .error "bouncing actor requires word phase offsets $00..$1A"
    .endif

/*
 * Phase $00
 */
FinalStageBouncingActor_Initialize:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  RandomState.w, d0
    andi.w  #0x3F, d0
    addi.w  #0xA0, d0
    move.w  d0, FinalStageBouncingActor_PhaseTimer(a5)
FinalStageBouncingActor_Return:
    rts

/*
 * Phase $02
 */
FinalStageBouncingActor_SelectAlternateMapping:
    subq.w  #0x1, FinalStageBouncingActor_PhaseTimer(a5)
    bpl.opt  FinalStageBouncingActor_Return
    addq.w  #0x2, recState(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x30, FinalStageBouncingActor_PhaseTimer(a5)
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  FinalStageBouncingActor_UseAlternateMapping
    move.l  #CommandListThresholdLandingSprite_LandingAnimation, recMappingFrame(a5)
    rts
FinalStageBouncingActor_UseAlternateMapping:
    move.l  #CommandListThresholdLandingSprite_AlternateAnimation, recMappingFrame(a5)
    rts

/*
 * Phase $04
 */
FinalStageBouncingActor_WaitForCycle:
    subq.w  #0x1, FinalStageBouncingActor_PhaseTimer(a5)
    bpl.opt  FinalStageBouncingActor_Return
    subq.w  #0x4, recState(a5)
    rts

/*
 * Phase $06
 */
FinalStageBouncingActor_BeginLanding:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_LandingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x90, FinalStageBouncingActor_PhaseTimer(a5)
    rts

/*
 * Phase $08
 */
FinalStageBouncingActor_ResetCycle:
    subq.w  #0x1, FinalStageBouncingActor_PhaseTimer(a5)
    bpl.opt  FinalStageBouncingActor_Return
    clr.w  recState(a5)
    rts

/*
 * Phase $0A
 */
FinalStageBouncingActor_BeginThresholdApproach:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_InitialAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Phase $0C
 */
FinalStageBouncingActor_IdleBeforeThreshold:
    rts

/*
 * Phase $0E
 */
FinalStageBouncingActor_BeginThresholdCrossing:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_CrossingAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts

/*
 * Phase $10
 */
FinalStageBouncingActor_IdleBeforeDescent:
    rts

/*
 * Phase $12
 */
FinalStageBouncingActor_BeginDescent:
    move.b  #ActorVariant_Locked, FinalStageSceneActor_VariantLock(a5)
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $14
 */
FinalStageBouncingActor_TrackThreshold:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  FinalStageBouncingActor_UseLowerPosition
    move.w  #0x158, recScreenY(a5)
    bra.opt  FinalStageBouncingActor_CheckHorizontalThreshold
FinalStageBouncingActor_UseLowerPosition:
    move.w  #0x15A, recScreenY(a5)
FinalStageBouncingActor_CheckHorizontalThreshold:
    cmpi.w  #0x100, recScreenX(a5)
    bmi.w  FinalStageBouncingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_LandingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x60, FinalStageBouncingActor_PhaseTimer(a5)
    move.w  #0x158, recScreenY(a5)
    rts

/*
 * Phase $16
 */
FinalStageBouncingActor_TimedDescent:
    subq.w  #0x1, FinalStageBouncingActor_PhaseTimer(a5)
    bpl.w  FinalStageBouncingActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListThresholdLandingSprite_LandingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x60, FinalStageBouncingActor_PhaseTimer(a5)
    rts

/*
 * Phase $18
 */
FinalStageBouncingActor_ApplyLandingVelocity:
    subq.w  #0x1, FinalStageBouncingActor_PhaseTimer(a5)
    bpl.w  FinalStageBouncingActor_Return
    addq.w  #0x2, recState(a5)
    move.w  #RecControl_RenderMovingTimedPacked|RecControl_CullOutsideExtendedBounds, recRenderState(a5)
    move.w  #0x400|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.l  #SharedBlackBeatCommandLanding_LaunchAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #-0x28000, recMotionX(a5)
    move.l  #-0x38000, recMotionY(a5)
    rts

/*
 * Phase $1A
 */
FinalStageBouncingActor_BounceAtFloor:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  FinalStageBouncingActor_Return
    cmpi.w  #0x158, recScreenY(a5)
    bmi.w  FinalStageBouncingActor_Return
    move.l  #-0x38000, recMotionY(a5)
    rts

/*
 * @input A5.l fixed A800 cached actor, phase $00..$16 in steps of 2
 * @trash A0 D0
 * @effect own phase/animation/timer/facing, incrementing BYTE variant lock;
 *         final state subtracts Q16.16 1.5 from X and retires below integer $70.
 * @note Other GP/stack preserved; CCR not a result. No direct queue/port writes;
 *       cached renderer owns tile uploads. Cache extension and lock wrap remain.
 */
FinalStageCachedExitActor_Update:
    move.w  recState(a5), d0
    movea.w  FinalStageCachedExitActor_PhaseOffsets(pc, d0.w), a0
    adda.l  #FinalStageCachedExitActor_Initialize, a0
    jmp  (a0)

FinalStageCachedExitActor_PhaseOffsets:
    .2byte  FinalStageCachedExitActor_Initialize-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_AdvanceMapping-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_WaitForCycle-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_BeginExitAnimation-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_ResetCycle-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_BeginAlternateAnimation-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_IdleBeforeAlternate-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_RepeatAlternateAnimation-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_IdleBeforeFinal-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_MarkFinalPhase-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_BeginFinalAnimation-FinalStageCachedExitActor_Initialize
    .2byte  FinalStageCachedExitActor_ExitLeft-FinalStageCachedExitActor_Initialize
    .if .-FinalStageCachedExitActor_PhaseOffsets != 0x16+2
        .error "cached exit actor requires word phase offsets $00..$16"
    .endif

/*
 * Phase $00
 */
FinalStageCachedExitActor_Initialize:
    addq.w  #0x2, recState(a5)
    move.l  #SharedWordTimedSpriteMapping_Idle, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  RandomState.w, d0
    andi.w  #0xFF, d0
    addi.w  #0x20, d0
    move.w  d0, FinalStageCachedExitActor_PhaseTimer(a5)
FinalStageCachedExitActor_Return:
    rts

/*
 * Phase $02
 */
FinalStageCachedExitActor_AdvanceMapping:
    subq.w  #0x1, FinalStageCachedExitActor_PhaseTimer(a5)
    bpl.opt  FinalStageCachedExitActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #SharedWordTimedSpriteMapping_Approach, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x100, FinalStageCachedExitActor_PhaseTimer(a5)
    rts

/*
 * Phase $04
 */
FinalStageCachedExitActor_WaitForCycle:
    subq.w  #0x1, FinalStageCachedExitActor_PhaseTimer(a5)
    bpl.opt  FinalStageCachedExitActor_Return
    subq.w  #0x4, recState(a5)
    rts

/*
 * Phase $06
 */
FinalStageCachedExitActor_BeginExitAnimation:
    addq.w  #0x2, recState(a5)
    move.l  #SharedWordTimedSpriteMapping_Rise, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x80, FinalStageCachedExitActor_PhaseTimer(a5)
    rts

/*
 * Phase $08
 */
FinalStageCachedExitActor_ResetCycle:
    subq.w  #0x1, FinalStageCachedExitActor_PhaseTimer(a5)
    bpl.opt  FinalStageCachedExitActor_Return
    clr.w  recState(a5)
    rts

/*
 * Phase $0A
 */
FinalStageCachedExitActor_BeginAlternateAnimation:
    addq.w  #0x2, recState(a5)
    move.l  #SharedWordTimedSpriteMapping_Alternate, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $0C
 */
FinalStageCachedExitActor_IdleBeforeAlternate:
    rts

/*
 * Phase $0E
 */
FinalStageCachedExitActor_RepeatAlternateAnimation:
    addq.w  #0x2, recState(a5)
    move.l  #SharedWordTimedSpriteMapping_Alternate, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $10
 */
FinalStageCachedExitActor_IdleBeforeFinal:
    rts

/*
 * Phase $12
 */
FinalStageCachedExitActor_MarkFinalPhase:
    addq.b  #0x1, FinalStageSceneActor_VariantLock(a5)
    addq.w  #0x2, recState(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #SharedWordTimedSpriteMapping_Approach, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x40, FinalStageCachedExitActor_PhaseTimer(a5)
    rts

/*
 * Phase $14
 */
FinalStageCachedExitActor_BeginFinalAnimation:
    subq.w  #0x1, FinalStageCachedExitActor_PhaseTimer(a5)
    bpl.w  FinalStageCachedExitActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #SharedWordTimedSpriteMapping_Final, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $16
 */
FinalStageCachedExitActor_ExitLeft:
    subi.l  #0x18000, recScreenX(a5)
    cmpi.w  #0x70, recScreenX(a5)
    bpl.w  FinalStageCachedExitActor_Return
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts

/*
 * @input A5.l actor 3 at CB00, phase $00..$16 in steps of 2; DE80 companion exists
 * @trash A0 D0
 * @effect own phase/animation/timer/incrementing BYTE lock; shared pair facing;
 *         integer X steps -1/-2, companion frame-bit Y, both retire below own $60.
 * @note Other GP/stack preserved; CCR not a result. Coordinate fractions survive;
 *       companion selector/liveness is unchecked. No allocation/queue/port writes.
 */
FinalStagePairedExitActor_Update:
    move.w  recState(a5), d0
    movea.w  FinalStagePairedExitActor_PhaseOffsets(pc, d0.w), a0
    adda.l  #FinalStagePairedExitActor_Initialize, a0
    jmp  (a0)

FinalStagePairedExitActor_PhaseOffsets:
    .2byte  FinalStagePairedExitActor_Initialize-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_AdvanceMapping-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_WaitForCycle-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_BeginLinkedExit-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_ResetCycle-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_BeginLinkPulse-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_IdleBeforeLink-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_RepeatLinkPulse-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_IdleBeforeMotion-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_StartLinkedMotion-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_ReversePairFacing-FinalStagePairedExitActor_Initialize
    .2byte  FinalStagePairedExitActor_ExitLinkedPair-FinalStagePairedExitActor_Initialize
    .if .-FinalStagePairedExitActor_PhaseOffsets != 0x16+2
        .error "paired exit actor requires word phase offsets $00..$16"
    .endif

/*
 * Phase $00
 */
FinalStagePairedExitActor_Initialize:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  RandomState.w, d0
    andi.w  #0xFF, d0
    addi.w  #0x20, d0
    move.w  d0, FinalStagePairedExitActor_PhaseTimer(a5)
FinalStagePairedExitActor_Return:
    rts

/*
 * Phase $02
 */
FinalStagePairedExitActor_AdvanceMapping:
    subq.w  #0x1, FinalStagePairedExitActor_PhaseTimer(a5)
    bpl.opt  FinalStagePairedExitActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x100, FinalStagePairedExitActor_PhaseTimer(a5)
    rts

/*
 * Phase $04
 */
FinalStagePairedExitActor_WaitForCycle:
    subq.w  #0x1, FinalStagePairedExitActor_PhaseTimer(a5)
    bpl.opt  FinalStagePairedExitActor_Return
    subq.w  #0x4, recState(a5)
    rts

/*
 * Phase $06
 */
FinalStagePairedExitActor_BeginLinkedExit:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0xC0, FinalStagePairedExitActor_PhaseTimer(a5)
    rts

/*
 * Phase $08
 */
FinalStagePairedExitActor_ResetCycle:
    subq.w  #0x1, FinalStagePairedExitActor_PhaseTimer(a5)
    bpl.opt  FinalStagePairedExitActor_Return
    clr.w  recState(a5)
    rts

/*
 * Phase $0A
 */
FinalStagePairedExitActor_BeginLinkPulse:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_LinkPulseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $0C
 */
FinalStagePairedExitActor_IdleBeforeLink:
    rts

/*
 * Phase $0E
 */
FinalStagePairedExitActor_RepeatLinkPulse:
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_LinkPulseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Phase $10
 */
FinalStagePairedExitActor_IdleBeforeMotion:
    rts

/*
 * Phase $12
 */
FinalStagePairedExitActor_StartLinkedMotion:
    addq.b  #0x1, FinalStageSceneActor_VariantLock(a5)
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_ActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bclr  #VDP_TileHFlipHighByteBit, (FinalStageSceneRecords_Companion+recTileAttributes).w
    move.w  #0x40, FinalStagePairedExitActor_PhaseTimer(a5)
    rts

/*
 * Phase $14
 */
FinalStagePairedExitActor_ReversePairFacing:
    subq.w  #0x1, FinalStagePairedExitActor_PhaseTimer(a5)
    bpl.w  FinalStagePairedExitActor_Return
    addq.w  #0x2, recState(a5)
    move.l  #CommandListLinkedPairExit_LinkClearAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bset  #VDP_TileHFlipHighByteBit, (FinalStageSceneRecords_Companion+recTileAttributes).w
    rts

/*
 * Phase $16
 */
FinalStagePairedExitActor_ExitLinkedPair:
    movea.w  #FinalStageSceneRecords_Companion, a0
    subq.w  #0x1, recScreenX(a5)
    subq.w  #0x2, recScreenX(a0)
    bsr.w  FinalStageSceneActor_SetScreenYByFrameBit
    cmpi.w  #0x60, recScreenX(a5)
    bpl.w  FinalStagePairedExitActor_Return
    bset  #RecControl_RetireBit, recRenderState(a5)
    bset  #RecControl_RetireBit, recRenderState(a0)
    rts

CommandStream_ArenaBackdropTiles:
/*
 * decode 4bpp tiles to VRAM; 126 tiles / 4032 packed bytes
 * source $0F5988..$0F63BA, destination VRAM $6C00
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  CommandStream_ArenaBackdropTiles_VRAM6C00
    .2byte  0x6C00

/*
 * decode 4bpp tiles to VRAM; 36 tiles / 1152 packed bytes
 * source $0F52FA..$0F5532, destination VRAM $7BC0
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedDicePalaceArenaBackdropTiles
    .2byte  0x7BC0

/*
 * decode 4bpp tiles to VRAM; 4 tiles / 128 packed bytes
 * source $0F63BA..$0F640C, destination VRAM $8040
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  CommandStream_ArenaBackdropTiles_VRAM8040
    .2byte  0x8040

    .2byte  CommandList_End

CommandStream_BackdropTiles:
/*
 * decode 4bpp tiles to VRAM; 244 tiles / 7808 packed bytes
 * source $0F105A..$0F234C, destination VRAM $6840
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedSevenForceOpeningStoryTiles_SetD
    .2byte  0x6840

/*
 * decode 4bpp tiles to VRAM; 74 tiles / 2368 packed bytes
 * source $0F234C..$0F2836, destination VRAM $86C0
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  CommandStream_BackdropTiles_VRAM86C0
    .2byte  0x86C0

    .2byte  CommandList_End

CommandStream_OpeningTiles:
/*
 * decode 4bpp tiles to VRAM; 18 tiles / 576 packed bytes
 * source $0F9960..$0F9ADC, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  CommandStream_OpeningTiles_VRAM8000
    .2byte  0x8000

    .2byte  CommandList_End

CommandStream_LateEncounterTiles:
/*
 * decode 4bpp tiles to VRAM; 56 tiles / 1792 packed bytes
 * source $0F6B0C..$0F6EFC, destination VRAM $8000
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  CommandStream_LateEncounterTiles_VRAM8000
    .2byte  0x8000

    .2byte  CommandList_End

CommandStream_FinalTiles:
/*
 * decode 4bpp tiles to VRAM; 200 tiles / 6400 packed bytes
 * source $0643CE..$0654C6, destination VRAM $6A00
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  TileBitstream_CompressedBankA_01
    .2byte  0x6A00

    .2byte  CommandList_End
