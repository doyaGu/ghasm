/* MODULE OWNERSHIP */
/* @module shared_scene_display_system $020DDA $021900 */
/* @region m68k_code ending_display_phase_a_dispatch $020DDA $020DF4 */
/* @region pointer_table endingdisplay_phaseatable $020DF4 $020E14 */
/* @region m68k_code ending_display_phase_b_dispatch $020E14 $020E2E */
/* @region pointer_table endingdisplay_phasebtable $020E2E $020E4E */
/* @region m68k_code ending_display_phase_handlers $020E4E $020F10 */
/* @region pointer_table endingdisplay_a04_phase_table $020F10 $020F20 */
/* @region m68k_code ending_display_a04_phases $020F20 $020FAA */
/* @region pointer_table endingdisplay_b04_phase_table $020FAA $020FBA */
/* @region m68k_code ending_display_b04_phases $020FBA $021044 */
/* @region pointer_table endingdisplay_a08_phase_table $021044 $021054 */
/* @region m68k_code ending_display_a08_phases $021054 $02115A */
/* @region pointer_table endingdisplay_a0c_phase_table $02115A $02116A */
/* @region m68k_code ending_display_a0c_phases $02116A $02120A */
/* @region pointer_table endingdisplay_b0c_phase_table $02120A $02121A */
/* @region m68k_code ending_display_b0c_phases $02121A $0213D6 */
/* @region pointer_table endingdisplay_a14_phase_table $0213D6 $0213E6 */
/* @region m68k_code ending_display_a14_phases $0213E6 $021494 */
/* @region pointer_table endingdisplay_trackedrecordtable $021494 $0214A4 */
/* @region m68k_code ending_display_a18_phase_dispatch $0214A4 $0214B8 */
/* @region pointer_table endingdisplay_a18_phase_table $0214B8 $0214C4 */
/* @region m68k_code ending_display_a18_phases $0214C4 $0214FE */
/* @region pointer_table endingdisplay_a1c_phase_table $0214FE $02150E */
/* @region m68k_code ending_display_a1c_phase_helpers $02150E $02162A */
/* @region m68k_code ending_player_flyer_shared_helper $02162A $021638 */
/* @region m68k_code ending_camera_motion_phase_dispatch $021638 $021652 */
/* @region pointer_table ending_camera_motion_phase_table $021652 $021662 */
/* @region m68k_code ending_camera_motion_phase_handlers $021662 $0217F2 */
/* @region structured_data ending_camera_motion_phase_offsets $0217F2 $0217FE */
/* @region m68k_code ending_camera_motion_phases $0217FE $021900 */
/* @external ScriptedDisplay_DefaultApproachMappingAnimation $0D8160 */
/* @external ScriptedDisplay_AlternateApproachMappingAnimation $0DB4E4 */
/* @external ScriptedDisplay_DefaultIdleMappingAnimation $0D73B0 */
/* @external ScriptedDisplay_AlternateIdleMappingAnimation $0D9E5C */
/* @external ScriptedDisplay_DefaultActionMappingAnimation $0D8FCC */
/* @external ScriptedDisplay_AlternateActionMappingAnimation $0DB6E8 */
/* @external ScriptedDisplay_DefaultSettledMappingAnimation $0D7F58 */
/* @external ScriptedDisplay_AlternateSettledMappingAnimation $0DA03C */
/* @external ScriptedDisplay_DefaultDepartureMappingAnimation $0D7698 */
/* @external ScriptedDisplay_AlternateDepartureMappingAnimation $0DB020 */
/* @external ScriptedDisplay_A_HoverMappingAnimation $0D817C */
/* @external ScriptedDisplay_B_HoverMappingAnimation $0DB500 */
/* @external ScriptedDisplay_A_FinalPoseMappingAnimation $0D9014 */
/* @external ScriptedDisplay_B_FinalPoseMappingAnimation $0DB710 */
/* @external ScriptedDisplay_A_SecondPoseMappingAnimation $0D9034 */
/* @external ScriptedDisplay_B_PoseTransitionFinalMappingAnimation $0DB738 */
/* @external ScriptedDisplay_A_GravityDropInitialMappingAnimation $0D8F50 */
/* @external ScriptedDisplay_A_GravityDropApexMappingAnimation $0D8F58 */
/* @external ScriptedDisplay_B_GravityDropInitialMappingAnimation $0DAFF0 */
/* @external ScriptedDisplay_B_GravityDropApexMappingAnimation $0DAFB4 */
/* @external PackedSpriteAnimation_SharedSceneDisplaySystem_01 $0E1970 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Shared scripted player displays and angle-formation anchors. Attract,
 * story, final-stage transitions and ending supply distinct display roles;
 * the anchor's first three roles belong to attract and its fourth to ending.
 * Cached player graphics and packed anchor graphics use the shared renderer.
 */

    .section .rom.shared_scene_display_system,"ax",@progbits

    .global SharedScriptedPlayerDisplay_UpdateA
    .global EndingPlayerFlyer_SharedInitialize
    .global SharedScriptedPlayerDisplay_InitializeAlternateCache
    .global SharedSceneAnchor_Update
    .global SharedScriptedPlayerDisplay_UpdateB

    .extern ScriptedDisplay_DefaultApproachMappingAnimation
    .extern ScriptedDisplay_AlternateApproachMappingAnimation
    .extern ScriptedDisplay_DefaultIdleMappingAnimation
    .extern ScriptedDisplay_AlternateIdleMappingAnimation
    .extern ScriptedDisplay_DefaultActionMappingAnimation
    .extern ScriptedDisplay_AlternateActionMappingAnimation
    .extern ScriptedDisplay_DefaultSettledMappingAnimation
    .extern ScriptedDisplay_AlternateSettledMappingAnimation
    .extern ScriptedDisplay_DefaultDepartureMappingAnimation
    .extern ScriptedDisplay_AlternateDepartureMappingAnimation
    .extern ScriptedDisplay_A_HoverMappingAnimation
    .extern ScriptedDisplay_B_HoverMappingAnimation
    .extern ScriptedDisplay_A_FinalPoseMappingAnimation
    .extern ScriptedDisplay_B_FinalPoseMappingAnimation
    .extern ScriptedDisplay_A_SecondPoseMappingAnimation
    .extern ScriptedDisplay_B_PoseTransitionFinalMappingAnimation
    .extern ScriptedDisplay_A_GravityDropInitialMappingAnimation
    .extern ScriptedDisplay_A_GravityDropApexMappingAnimation
    .extern ScriptedDisplay_B_GravityDropInitialMappingAnimation
    .extern ScriptedDisplay_B_GravityDropApexMappingAnimation
    .extern PackedSpriteAnimation_SharedSceneDisplaySystem_01
    .extern SoundCommandQueue_Enqueue

    .include "../gnu/shared_routines.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/frontend.inc"
    .include "../gnu/game/ending_fields.inc"
    .include "../gnu/game/shared_scene_fields.inc"
    .equ ScriptedDisplay_StateSettled, 0x08
    .equ SceneAnchor_StateSettled, 0x08
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/angle_follow_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/hardware/vdp.inc"
    .include "../gnu/sound/sound_control.inc"

    /* Fixed record slots selected by StageSelectionOffset for the A14 tracker. */
    .equ ScriptedDisplay_TrackedRecord_SlotDFA0, ObjectPoolDE80Start+0x120
    .equ ScriptedDisplay_TrackedRecord_SlotDE80, ObjectPoolDE80Start
    .equ ScriptedDisplay_TrackedRecord_SlotDEE0, ObjectPoolDE80Start+0x60

/* Player byte timing reads the data owner's word storage through duration +3.
 * FF/FFFF hold; a stream change resets +C/+D, not the frame cache at +DC.
 * A/B entry bank and playerShotVariant are independent selectors. */
    .equ SceneAnchor_AttractMappingAnimation, PackedSpriteAnimation_SharedSceneDisplaySystem_01
    .equ AttractDescent_DialoguePhase, 0x4
    .equ SceneTransition_Completed, 0x4

/* Shared A player-script bank. Role changes clear phase only; both entries
 * share roles $14/$18/$1C, whose mapping/sound variant is playerShotVariant,
 * not this bank identity. Roles $0C/$14/$18/$1C alone gate on runtime bit 7.
 * @input A5 extended player record; role 0/4/8/C/10/14/18/1C, valid local phase
 * @trash D0 A0 A4
 * @effect Own phase/role-cache/motion/playback and selected render/cache fields;
 *         transition flags/phase, selected stage record integer position and
 *         sound queue bytes. No allocation, retirement, DMA or device writes.
 * @note A5 and other GP retained; SP/upper SR retained, CCR/X path-dependent.
 *       +DA destination and renderer-owned +DC/+E0 cache require player storage.
 *       Coordinate fractions, held input and unrelated extensions survive.
 */
SharedScriptedPlayerDisplay_UpdateA:
    move.w  scriptedDisplayRole(a5), d0
    cmp.w  scriptedDisplayRoleCache(a5), d0
    beq.opt  ScriptedDisplay_A_DispatchActiveVariant
    move.w  d0, scriptedDisplayRoleCache(a5)
    clr.w  recState(a5)
ScriptedDisplay_A_DispatchActiveVariant:
    movea.l  ScriptedDisplay_A_VariantDispatchTable(pc, d0.w), a0
    jmp  (a0)
ScriptedDisplay_A_VariantDispatchTable:
    .4byte  ScriptedDisplay_A_OscillatingHover,ScriptedDisplay_A04_PhaseDispatch,ScriptedDisplay_A08_PhaseDispatch,ScriptedDisplay_A0C_PhaseDispatch
    .4byte  ScriptedDisplay_A_GravityDrop,ScriptedDisplay_A14_PhaseDispatch,ScriptedDisplay_A18_PhaseDispatch,ScriptedDisplay_A1C_PhaseDispatch

/* Shared B player-script bank; its last three roles enter the A-bank states.
 * @input A5 extended player record; role 0/4/8/C/10/14/18/1C, valid local phase
 * @trash D0 A0 A4
 * @effect Own phase/role-cache/motion/playback and selected render/cache fields;
 *         transition flags/phase, selected stage record integer position and
 *         sound queue bytes. No allocation, retirement, DMA or device writes.
 * @note Same field/CCR/cache contract as the A entry, not a base-pool record.
 */
SharedScriptedPlayerDisplay_UpdateB:
    move.w  scriptedDisplayRole(a5), d0
    cmp.w  scriptedDisplayRoleCache(a5), d0
    beq.opt  ScriptedDisplay_B_DispatchActiveVariant
    move.w  d0, scriptedDisplayRoleCache(a5)
    clr.w  recState(a5)
ScriptedDisplay_B_DispatchActiveVariant:
    movea.l  ScriptedDisplay_B_VariantDispatchTable(pc, d0.w), a0
    jmp  (a0)
ScriptedDisplay_B_VariantDispatchTable:
    .4byte  ScriptedDisplay_B_OscillatingHover,ScriptedDisplay_B04_PhaseDispatch,ScriptedDisplay_B_PoseTransition,ScriptedDisplay_B0C_PhaseDispatch
    .4byte  ScriptedDisplay_B_GravityDrop,ScriptedDisplay_A14_PhaseDispatch,ScriptedDisplay_A18_PhaseDispatch,ScriptedDisplay_A1C_PhaseDispatch

ScriptedDisplay_A_OscillatingHover:
    move.w  recState(a5), d0
    bne.opt  ScriptedDisplay_A_OscillatingHover_UpdateDrift
    move.w  #RecState_Active, recState(a5)
    bsr.w  ScriptedDisplay_InitializeDefaultCache
    move.b  #0x88, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ScriptedDisplay_A_HoverMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x140, recScreenX(a5)
    move.w  #0x110, recScreenY(a5)
    move.l  #0x4000, recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x80, scriptedDisplayTimer(a5)
ScriptedDisplay_A_OscillatingHover_UpdateDrift:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bne.opt  ScriptedDisplay_A_OscillatingHover_FinishFrame
    move.w  #0x80, scriptedDisplayTimer(a5)
    neg.l  recMotionX(a5)
ScriptedDisplay_A_OscillatingHover_FinishFrame:
    rts
ScriptedDisplay_B_OscillatingHover:
    move.w  recState(a5), d0
    bne.opt  ScriptedDisplay_B_OscillatingHover_UpdateDrift
    move.w  #RecState_Active, recState(a5)
    bsr.w  SharedScriptedPlayerDisplay_InitializeAlternateCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ScriptedDisplay_B_HoverMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0xc0, recScreenX(a5)
    move.w  #0x118, recScreenY(a5)
    move.l  #0x6000, recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x60, scriptedDisplayTimer(a5)
ScriptedDisplay_B_OscillatingHover_UpdateDrift:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bne.opt  ScriptedDisplay_B_OscillatingHover_FinishFrame
    move.w  #0x60, scriptedDisplayTimer(a5)
    neg.l  recMotionX(a5)
ScriptedDisplay_B_OscillatingHover_FinishFrame:
    rts
ScriptedDisplay_A04_PhaseDispatch:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_A04_PhaseTable(pc, d0.w), a0
    jmp  (a0)
    .equ DisplayA04Phase_Init, 0x00
    .equ DisplayA04Phase_WaitDescent, 0x04
    .equ DisplayA04Phase_PoseHold, 0x08
    .equ DisplayA04Phase_FinalPose, 0x0C
ScriptedDisplay_A04_PhaseTable:
    .4byte  ScriptedDisplay_A04_InitializePhase
    .4byte  ScriptedDisplay_A04_WaitForAttractDescent
    .4byte  ScriptedDisplay_A04_PoseHoldPhase
    .4byte  ScriptedDisplay_A04_FinalPosePhase

ScriptedDisplay_A04_InitializePhase:
    move.w  #DisplayA04Phase_WaitDescent, recState(a5)
    bsr.w  ScriptedDisplay_InitializeDefaultCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #ScriptedDisplay_DefaultApproachMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x100, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.l  #0x20000, recMotionX(a5)
    clr.l  recMotionY(a5)
ScriptedDisplay_A04_WaitForAttractDescent:
    cmpi.w  #AttractDescent_DialoguePhase, GameStateAuxiliaryState.w
    bge.opt  ScriptedDisplay_A04_BeginPoseHoldPhase
    rts
ScriptedDisplay_A04_BeginPoseHoldPhase:
    move.w  #DisplayA04Phase_PoseHold, recState(a5)
    move.l  #ScriptedDisplay_DefaultIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    clr.l  recMotionX(a5)
    move.w  #0x20, scriptedDisplayTimer(a5)
ScriptedDisplay_A04_PoseHoldPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_A04_BeginFinalPosePhase
    rts
ScriptedDisplay_A04_BeginFinalPosePhase:
    move.w  #DisplayA04Phase_FinalPose, recState(a5)
    move.l  #ScriptedDisplay_A_FinalPoseMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
ScriptedDisplay_A04_FinalPosePhase:
    rts
ScriptedDisplay_B04_PhaseDispatch:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_B04_PhaseTable(pc, d0.w), a0
    jmp  (a0)
    .equ DisplayB04Phase_Init, 0x00
    .equ DisplayB04Phase_WaitDescent, 0x04
    .equ DisplayB04Phase_PoseHold, 0x08
    .equ DisplayB04Phase_FinalPose, 0x0C
ScriptedDisplay_B04_PhaseTable:
    .4byte  ScriptedDisplay_B04_InitializePhase
    .4byte  ScriptedDisplay_B04_WaitForAttractDescent
    .4byte  ScriptedDisplay_B04_PoseHoldPhase
    .4byte  ScriptedDisplay_B04_FinalPosePhase

ScriptedDisplay_B04_InitializePhase:
    move.w  #DisplayB04Phase_WaitDescent, recState(a5)
    bsr.w  SharedScriptedPlayerDisplay_InitializeAlternateCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.l  #ScriptedDisplay_AlternateApproachMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x70, recScreenX(a5)
    move.w  #0x108, recScreenY(a5)
    move.l  #0x20000, recMotionX(a5)
    clr.l  recMotionY(a5)
ScriptedDisplay_B04_WaitForAttractDescent:
    cmpi.w  #AttractDescent_DialoguePhase, GameStateAuxiliaryState.w
    bge.opt  ScriptedDisplay_B04_BeginPoseHoldPhase
    rts
ScriptedDisplay_B04_BeginPoseHoldPhase:
    move.w  #DisplayB04Phase_PoseHold, recState(a5)
    move.l  #ScriptedDisplay_AlternateIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    clr.l  recMotionX(a5)
    move.w  #0x20, scriptedDisplayTimer(a5)
ScriptedDisplay_B04_PoseHoldPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_B04_BeginFinalPosePhase
    rts
ScriptedDisplay_B04_BeginFinalPosePhase:
    move.w  #DisplayB04Phase_FinalPose, recState(a5)
    move.l  #ScriptedDisplay_B_FinalPoseMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
ScriptedDisplay_B04_FinalPosePhase:
    rts
/* The handler's byte-timer increment counters the renderer's decrement during
 * pose delays. The expiry tick still displays the OLD frame for one tick. */
ScriptedDisplay_A08_PhaseDispatch:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_A08_PhaseTable(pc, d0.w), a0
    jmp  (a0)
    .equ ScriptedDisplay_A08_Phase_Initialize, 0x00
    .equ ScriptedDisplay_A08_Phase_WaitFirstPose, 0x04
    .equ ScriptedDisplay_A08_Phase_WaitSecondPose, 0x08
    .equ ScriptedDisplay_A08_Phase_AnimateFinalPose, 0x0C
ScriptedDisplay_A08_PhaseTable:
    .4byte  ScriptedDisplay_A08_InitializePhase
    .4byte  ScriptedDisplay_A08_WaitFirstPosePhase
    .4byte  ScriptedDisplay_A08_WaitSecondPosePhase
    .4byte  ScriptedDisplay_A08_AnimateFinalPosePhase

ScriptedDisplay_A08_InitializePhase:
    move.w  #ScriptedDisplay_A08_Phase_WaitFirstPose, recState(a5)
    bsr.w  ScriptedDisplay_InitializeDefaultCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ScriptedDisplay_DefaultIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0xa8, recScreenX(a5)
    move.w  #0x118, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x80, scriptedDisplayTimer(a5)
ScriptedDisplay_A08_WaitFirstPosePhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_A08_BeginSecondPosePhase
    addq.b  #0x1, recByteMappingTimer(a5)
    rts
ScriptedDisplay_A08_BeginSecondPosePhase:
    addq.w  #0x4, recState(a5)
    move.l  #ScriptedDisplay_A_SecondPoseMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x80, scriptedDisplayTimer(a5)
ScriptedDisplay_A08_WaitSecondPosePhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_A08_BeginFinalPosePhase
    addq.b  #0x1, recByteMappingTimer(a5)
    rts
ScriptedDisplay_A08_BeginFinalPosePhase:
    addq.w  #0x4, recState(a5)
    move.l  #ScriptedDisplay_DefaultIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
ScriptedDisplay_A08_AnimateFinalPosePhase:
    addq.b  #0x1, recByteMappingTimer(a5)
    rts
ScriptedDisplay_B_PoseTransition:
    move.w  recState(a5), d0
    subq.w  #0x4, d0
    beq.opt  ScriptedDisplay_B_WaitForInitialPose
    bpl.opt  ScriptedDisplay_B_AnimateFinalPose
    move.w  #RecState_Active, recState(a5)
    bsr.w  SharedScriptedPlayerDisplay_InitializeAlternateCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ScriptedDisplay_AlternateIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x98, recScreenX(a5)
    move.w  #0xd8, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0xb0, scriptedDisplayTimer(a5)
ScriptedDisplay_B_WaitForInitialPose:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_B_BeginFinalPose
    addq.b  #0x1, recByteMappingTimer(a5)
    rts
ScriptedDisplay_B_BeginFinalPose:
    addq.w  #0x4, recState(a5)
    move.l  #ScriptedDisplay_B_PoseTransitionFinalMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
ScriptedDisplay_B_AnimateFinalPose:
    addq.b  #0x1, recByteMappingTimer(a5)
    rts
ScriptedDisplay_A0C_PhaseDispatch:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ScriptedDisplay_A0C_DispatchActivePhase
    rts
ScriptedDisplay_A0C_DispatchActivePhase:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_A0C_PhaseTable(pc, d0.w), a0
    jmp  (a0)
    .equ ScriptedDisplay_A0C_Phase_Initialize, 0x00
    .equ ScriptedDisplay_A0C_Phase_Approach, 0x04
    .equ ScriptedDisplay_A0C_Phase_WaitForEvent, 0x08
    .equ ScriptedDisplay_A0C_Phase_Exit, 0x0C
ScriptedDisplay_A0C_PhaseTable:
    .4byte  ScriptedDisplay_A0C_InitializePhase
    .4byte  ScriptedDisplay_A0C_ApproachPhase
    .4byte  ScriptedDisplay_A0C_WaitForEventPhase
    .4byte  ScriptedDisplay_A0C_ExitPhase

ScriptedDisplay_A0C_InitializePhase:
    move.w  #ScriptedDisplay_A0C_Phase_Approach, recState(a5)
    bsr.w  ScriptedDisplay_InitializeDefaultCache
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    bsr.w  ScriptedDisplay_SelectApproachMapping
    move.w  #0x70, recScreenX(a5)
    move.w  #0x140, recScreenY(a5)
    move.l  #0x18000, recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x60, scriptedDisplayTimer(a5)
ScriptedDisplay_A0C_ApproachPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_A0C_BeginEventWaitPhase
    rts
ScriptedDisplay_A0C_BeginEventWaitPhase:
    clr.b  SceneTransitionFlags.w
    move.w  #ScriptedDisplay_A0C_Phase_WaitForEvent, recState(a5)
    bsr.w  ScriptedDisplay_SelectIdleMapping
    clr.l  recMotionX(a5)
ScriptedDisplay_A0C_WaitForEventPhase:
    tst.b  SceneTransitionFlags.w
    bne.opt  ScriptedDisplay_A0C_BeginExitPhase
    rts
ScriptedDisplay_A0C_BeginExitPhase:
    move.w  #ScriptedDisplay_A0C_Phase_Exit, recState(a5)
    bsr.w  ScriptedDisplay_SelectApproachMapping
    move.l  #0x18000, recMotionX(a5)
    move.w  #0x100, scriptedDisplayTimer(a5)
ScriptedDisplay_A0C_ExitPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bpl.opt  ScriptedDisplay_A0C_ExitPhaseReturn
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
ScriptedDisplay_A0C_ExitPhaseReturn:
    rts
ScriptedDisplay_B0C_PhaseDispatch:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ScriptedDisplay_B0C_DispatchActivePhase
    rts
ScriptedDisplay_B0C_DispatchActivePhase:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_B0C_PhaseTable(pc, d0.w), a0
    jmp  (a0)
    .equ ScriptedDisplay_B0C_Phase_Initialize, 0x00
    .equ ScriptedDisplay_B0C_Phase_Approach, 0x04
    .equ ScriptedDisplay_B0C_Phase_WaitForEvent, 0x08
    .equ ScriptedDisplay_B0C_Phase_Exit, 0x0C
ScriptedDisplay_B0C_PhaseTable:
    .4byte  ScriptedDisplay_B0C_InitializePhase
    .4byte  ScriptedDisplay_B0C_ApproachPhase
    .4byte  ScriptedDisplay_B0C_WaitForEventPhase
    .4byte  ScriptedDisplay_B0C_ExitPhase

ScriptedDisplay_B0C_InitializePhase:
    move.w  #ScriptedDisplay_B0C_Phase_Approach, recState(a5)
    bsr.w  SharedScriptedPlayerDisplay_InitializeAlternateCache
    bset  #VDP_TilePriorityHighByteBit, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    bsr.w  ScriptedDisplay_SelectApproachMapping
    move.w  #0x50, recScreenX(a5)
    move.w  #0x140, recScreenY(a5)
    move.l  #0x18000, recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x60, scriptedDisplayTimer(a5)
ScriptedDisplay_B0C_ApproachPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_B0C_BeginEventWaitPhase
    rts
ScriptedDisplay_B0C_BeginEventWaitPhase:
    clr.b  SceneTransitionFlags.w
    move.w  #ScriptedDisplay_B0C_Phase_WaitForEvent, recState(a5)
    bsr.w  ScriptedDisplay_SelectIdleMapping
    clr.l  recMotionX(a5)
ScriptedDisplay_B0C_WaitForEventPhase:
    tst.b  SceneTransitionFlags.w
    bne.opt  ScriptedDisplay_B0C_BeginExitPhase
    rts
ScriptedDisplay_B0C_BeginExitPhase:
    move.w  #ScriptedDisplay_B0C_Phase_Exit, recState(a5)
    bsr.w  ScriptedDisplay_SelectApproachMapping
    move.l  #0x18000, recMotionX(a5)
    move.w  #0x100, scriptedDisplayTimer(a5)
ScriptedDisplay_B0C_ExitPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bpl.opt  ScriptedDisplay_B0C_ExitPhaseReturn
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
ScriptedDisplay_B0C_ExitPhaseReturn:
    rts
/* Initialized motion crosses zero without equalling it. Only an exact-zero
 * velocity selects the apex mapping; positive velocity selects the landing
 * check directly. The apex resource is not the ordinary ascent animation. */
ScriptedDisplay_A_GravityDrop:
    move.w  recState(a5), d0
    subq.w  #0x4, d0
    beq.opt  ScriptedDisplay_A_GravityDrop_UpdateVerticalMotion
    bpl.opt  ScriptedDisplay_A_GravityDrop_FinishFrame
    move.w  #RecState_Active, recState(a5)
    bsr.w  ScriptedDisplay_InitializeDefaultCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ScriptedDisplay_A_GravityDropInitialMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x170, recScreenX(a5)
    move.w  #0x180, recScreenY(a5)
    clr.l  recMotionX(a5)
    move.l  #-0x80000, recMotionY(a5)
ScriptedDisplay_A_GravityDrop_UpdateVerticalMotion:
    addi.l  #0x5000, recMotionY(a5)
    bmi.opt  ScriptedDisplay_A_GravityDrop_ContinueRising
    bne.opt  ScriptedDisplay_A_GravityDrop_CheckLandingHeight
    move.l  #ScriptedDisplay_A_GravityDropApexMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
ScriptedDisplay_A_GravityDrop_ContinueRising:
    rts
ScriptedDisplay_A_GravityDrop_CheckLandingHeight:
    cmpi.w  #0x120, recScreenY(a5)
    blt.s  ScriptedDisplay_A_GravityDrop_ContinueRising
    move.w  #0x120, recScreenY(a5)
    move.w  #ScriptedDisplay_StateSettled, recState(a5)
    move.l  #ScriptedDisplay_DefaultSettledMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    clr.l  recMotionY(a5)
ScriptedDisplay_A_GravityDrop_FinishFrame:
    rts
ScriptedDisplay_B_GravityDrop:
    move.w  recState(a5), d0
    subq.w  #0x4, d0
    beq.opt  ScriptedDisplay_B_GravityDrop_UpdateVerticalMotion
    bpl.opt  ScriptedDisplay_B_GravityDrop_FinishFrame
    move.w  #RecState_Active, recState(a5)
    bsr.w  SharedScriptedPlayerDisplay_InitializeAlternateCache
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #ScriptedDisplay_B_GravityDropInitialMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    move.w  #0x1a0, recScreenX(a5)
    move.w  #0x180, recScreenY(a5)
    clr.l  recMotionX(a5)
    move.l  #-0x80000, recMotionY(a5)
ScriptedDisplay_B_GravityDrop_UpdateVerticalMotion:
    addi.l  #0x5000, recMotionY(a5)
    bmi.opt  ScriptedDisplay_B_GravityDrop_ContinueRising
    bne.opt  ScriptedDisplay_B_GravityDrop_CheckLandingHeight
    move.l  #ScriptedDisplay_B_GravityDropApexMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
ScriptedDisplay_B_GravityDrop_ContinueRising:
    rts
ScriptedDisplay_B_GravityDrop_CheckLandingHeight:
    cmpi.w  #0x120, recScreenY(a5)
    blt.s  ScriptedDisplay_B_GravityDrop_ContinueRising
    move.w  #0x120, recScreenY(a5)
    move.w  #ScriptedDisplay_StateSettled, recState(a5)
    move.l  #ScriptedDisplay_AlternateSettledMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    clr.l  recMotionY(a5)
ScriptedDisplay_B_GravityDrop_FinishFrame:
    rts
/* Preserve the existing player cache and position. StageSelectionOffset picks
 * a fixed target whose integer origin is cleared after the action beat. */
ScriptedDisplay_A14_PhaseDispatch:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ScriptedDisplay_A14_DispatchActivePhase
    rts
ScriptedDisplay_A14_DispatchActivePhase:
    bsr.w  ScriptedDisplay_SelectTrackedRecord
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_A14_PhaseTable(pc, d0.w), a0
    jmp  (a0)
ScriptedDisplay_A14_PhaseTable:
    .4byte  ScriptedDisplay_A14_InitializePhase
    .4byte  ScriptedDisplay_A14_MoveTowardTrackedRecordPhase
    .4byte  ScriptedDisplay_A14_WaitForActionAnimationPhase
    .4byte  ScriptedDisplay_A14_CompletedPhase

ScriptedDisplay_A14_InitializePhase:
    addq.w  #0x4, recState(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    bsr.w  ScriptedDisplay_SelectApproachMapping
    clr.l  recMotionY(a5)
ScriptedDisplay_A14_MoveTowardTrackedRecordPhase:
    move.w  recScreenX(a4), d0
    subi.w  #0x1c, d0
    sub.w  recScreenX(a5), d0
    bmi.opt  ScriptedDisplay_A14_MoveLeftPhase
    cmpi.w  #0x2, d0
    bcs.opt  ScriptedDisplay_A14_ReachTrackedRecordPhase
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #0x1c000, recMotionX(a5)
    rts
ScriptedDisplay_A14_MoveLeftPhase:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #-0x1c000, recMotionX(a5)
    rts
ScriptedDisplay_A14_ReachTrackedRecordPhase:
    addq.w  #0x4, recState(a5)
    bsr.w  ScriptedDisplay_SelectActionMapping
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    clr.l  recMotionX(a5)
    move.w  #0x20, scriptedDisplayTimer(a5)
    move.b  #Sfx_Pickup, d0
    jsr  SoundCommandQueue_Enqueue.l
ScriptedDisplay_A14_WaitForActionAnimationPhase:
    subq.w  #0x1, scriptedDisplayTimer(a5)
    bmi.opt  ScriptedDisplay_A14_BeginCompletionPhase
    cmpi.b  #0x8, recByteMappingCursor(a5)
    blt.opt  ScriptedDisplay_A14_PhaseReturn
    clr.w  recScreenX(a4)
    clr.w  recScreenY(a4)
    rts
ScriptedDisplay_A14_BeginCompletionPhase:
    addq.w  #0x4, recState(a5)
    bsr.w  ScriptedDisplay_SelectSettledMapping
    bsr.w  ScriptedDisplay_PlayVariantSound
    move.w  #SceneTransition_Completed, SceneTransitionPhase.w
ScriptedDisplay_A14_CompletedPhase:
    clr.w  recScreenX(a4)
    clr.w  recScreenY(a4)
ScriptedDisplay_A14_PhaseReturn:
    rts
ScriptedDisplay_SelectTrackedRecord:
    move.w  StageSelectionOffset.w, d0
    movea.l  ScriptedDisplay_TrackedRecordTable(pc, d0.w), a4
    rts
ScriptedDisplay_TrackedRecordTable:
    .4byte  ScriptedDisplay_TrackedRecord_SlotDFA0,ScriptedDisplay_TrackedRecord_SlotDE80,ScriptedDisplay_TrackedRecord_SlotDEE0,ScriptedDisplay_TrackedRecord_SlotDE80

ScriptedDisplay_A18_PhaseDispatch:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ScriptedDisplay_A18_DispatchActivePhase
    rts
ScriptedDisplay_A18_DispatchActivePhase:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_A18_PhaseTable(pc, d0.w), a0
    jmp  (a0)
ScriptedDisplay_A18_PhaseTable:
    .4byte  ScriptedDisplay_A18_InitializePhase
    .4byte  ScriptedDisplay_A18_WaitForCompletionSignalPhase
    .4byte  ScriptedDisplay_A18_CompletedPhase

ScriptedDisplay_A18_InitializePhase:
    addq.w  #0x4, recState(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
ScriptedDisplay_A18_WaitForCompletionSignalPhase:
    tst.w  SceneTransitionPhase.w
    bne.opt  ScriptedDisplay_A18_BeginCompletionPosePhase
    rts
ScriptedDisplay_A18_BeginCompletionPosePhase:
    addq.w  #0x4, recState(a5)
    bsr.w  ScriptedDisplay_SelectSettledMapping
ScriptedDisplay_A18_CompletedPhase:
    rts
ScriptedDisplay_A1C_PhaseDispatch:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ScriptedDisplay_A1C_DispatchActivePhase
    rts
ScriptedDisplay_A1C_DispatchActivePhase:
    move.w  recState(a5), d0
    movea.l  ScriptedDisplay_A1C_PhaseTable(pc, d0.w), a0
    jmp  (a0)
ScriptedDisplay_A1C_PhaseTable:
    .4byte  ScriptedDisplay_A1C_InitializePhase
    .4byte  ScriptedDisplay_A1C_WaitForEventBitPhase
    .4byte  ScriptedDisplay_A1C_WaitForAnimationEndPhase
    .4byte  ScriptedDisplay_A1C_CompletedPhase

ScriptedDisplay_A1C_InitializePhase:
    addq.w  #0x4, recState(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    bsr.opt  ScriptedDisplay_SelectIdleMapping
ScriptedDisplay_A1C_WaitForEventBitPhase:
    btst  #SceneTransition_SecondaryEventCompleteBit, SceneTransitionFlags.w
    bne.opt  ScriptedDisplay_A1C_BeginAnimationWaitPhase
    rts
ScriptedDisplay_A1C_BeginAnimationWaitPhase:
    addq.w  #0x4, recState(a5)
    bsr.w  ScriptedDisplay_SelectDepartureMapping
ScriptedDisplay_A1C_WaitForAnimationEndPhase:
    /* Default ends on FFFF, alternate on 00FF. Both hold in the player's
     * signed byte timer; the next handler call returns to the idle resource. */
    tst.b  recByteMappingTimer(a5)
    bmi.opt  ScriptedDisplay_A1C_BeginTerminalPhase
    rts
ScriptedDisplay_A1C_BeginTerminalPhase:
    addq.w  #0x4, recState(a5)
    bsr.opt  ScriptedDisplay_SelectIdleMapping
ScriptedDisplay_A1C_CompletedPhase:
    rts
ScriptedDisplay_SelectApproachMapping:
    /* Each resource pair uses shot variant zero/nonzero, regardless of which
     * public A/B display entry reaches these shared terminal states. */
    tst.w  playerShotVariant(a5)
    bne.opt  ScriptedDisplay_UseAlternateApproachMapping
    move.l  #ScriptedDisplay_DefaultApproachMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_UseAlternateApproachMapping:
    move.l  #ScriptedDisplay_AlternateApproachMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_SelectIdleMapping:
    tst.w  playerShotVariant(a5)
    bne.opt  ScriptedDisplay_UseAlternateIdleMapping
    move.l  #ScriptedDisplay_DefaultIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_UseAlternateIdleMapping:
    move.l  #ScriptedDisplay_AlternateIdleMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_SelectActionMapping:
    tst.w  playerShotVariant(a5)
    bne.opt  ScriptedDisplay_UseAlternateActionMapping
    move.l  #ScriptedDisplay_DefaultActionMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_UseAlternateActionMapping:
    move.l  #ScriptedDisplay_AlternateActionMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_SelectSettledMapping:
    tst.w  playerShotVariant(a5)
    bne.opt  ScriptedDisplay_UseAlternateSettledMapping
    move.l  #ScriptedDisplay_DefaultSettledMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_UseAlternateSettledMapping:
    move.l  #ScriptedDisplay_AlternateSettledMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_SelectDepartureMapping:
    tst.w  playerShotVariant(a5)
    bne.opt  ScriptedDisplay_UseAlternateDepartureMapping
    move.l  #ScriptedDisplay_DefaultDepartureMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_UseAlternateDepartureMapping:
    move.l  #ScriptedDisplay_AlternateDepartureMappingAnimation, recMappingFrame(a5)
    clr.w  recByteMappingPlaybackState(a5)
    rts
ScriptedDisplay_PlayVariantSound:
    tst.w  playerShotVariant(a5)
    bne.opt  ScriptedDisplay_PlayAlternateVariantSound
    move.b  #0xa1, d0
    jmp  SoundCommandQueue_Enqueue.l
ScriptedDisplay_PlayAlternateVariantSound:
    move.b  #Dpcm_PlayerFixedShotVoice, d0
    jmp  SoundCommandQueue_Enqueue.l
/* Initialize the A-side profile only, not playback or renderer cache state.
 * @input A5 extended player record
 * @preserve D0-D7 A0-A6
 * @effect Tile attributes 45C0 and destination B800 only; no queue/device writes.
 * @note NZVC=8 from destination MOVE, X/upper SR retained; SP balanced.
 *       +C/+D, +DC and +E0 survive this helper. Prefix-only scene clears retain
 *       the cache extension, but clear the playback fields inside the prefix.
 */
ScriptedDisplay_InitializeDefaultCache:
    move.w  #0x4000|PlayerSpriteCache_Player1TileBase, recTileAttributes(a5)
    move.w  #PlayerSpriteCache_Player1Vram, recCachedTileDestination(a5)
    rts

/* Shared B-side/ending player cache profile. Byte-timed player rendering
 * combines record palette/flip attributes with cached offsets and uploads at BC00.
 * @input A5 extended player record (cache field +DA must exist)
 * @preserve D0-D7 A0-A6
 * @effect Own tile attributes 65E0 and cached destination BC00 only; no DMA/ports.
 * @note All GP retained; final NZVC=8, X and upper SR retained. Does not clear
 *       playback state, resolved-frame cache or cached source list.
 */

EndingPlayerFlyer_SharedInitialize:
SharedScriptedPlayerDisplay_InitializeAlternateCache:
    move.w  #0x6000|PlayerSpriteCache_Player2TileBase, recTileAttributes(a5)
    move.w  #PlayerSpriteCache_Player2Vram, recCachedTileDestination(a5)
    rts

/* Attract uses CFE0 roles 0/4/8; ending uses D640 role C. Changed roles reset
 * phase, not the record. C980's integer origin and angle bias drive $0028
 * formations; they are not Plane A/B camera or zoom fields. There is no local
 * pause, bounds, allocation or retirement gate; enclosing scenes clear pools.
 * @input A5 base record; role 0/4/8/C, ending phase 0/4/8/C/10/14
 * @trash D0 D1 A0
 * @effect Own phase/cache/render/motion; selected C980 type/phase/motion/origin/
 *         angle-bias words; ending entry stamps D9A0 orb, terminal mirrors it.
 * @note No queue/port writes. Other GP and upper SR retained; SP balanced.
 *       CCR/X are path-dependent; coordinate fractions and unrelated fields survive.
 */

SharedSceneAnchor_Update:
    move.w  sceneAnchorRole(a5), d0
    cmp.w  sceneAnchorRoleCache(a5), d0
    beq.opt  SharedSceneAnchor_Update.selector_unchanged
    move.w  d0, sceneAnchorRoleCache(a5)
    clr.w  recState(a5)
SharedSceneAnchor_Update.selector_unchanged:
    movea.l  SceneAnchor_RoleTable(pc, d0.w), a0
    jmp  (a0)

SceneAnchor_RoleTable:
    .4byte  SceneAnchor_AttractHover
    .4byte  SceneAnchor_AttractDescent
    .4byte  SceneAnchor_AttractStatic
    .4byte  SceneAnchor_EndingPhaseDispatch

SceneAnchor_AttractHover:
    move.w  recState(a5), d0
    bne.opt  SceneAnchor_AttractHover.update
    move.w  #RecState_Active, recState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x500|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0xE0, recScreenX(a5)
    move.w  #0xC0, recScreenY(a5)
    move.l  #SceneAnchor_AttractMappingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #0x8000, recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  sceneAnchorBobCounter(a5)
    move.w  #0xE0, sceneAnchorTurnTimer(a5)
    /* C980 precedes this record in the pool; its setup runs next pool pass. */
    move.w  #ObjectSelector_AngleFollowScene_Setup5D8, FixedRecordC980.w
    clr.w  (FixedRecordC980+recState).w
    clr.l  (FixedRecordC980+recMotionX).w
    clr.l  (FixedRecordC980+recMotionY).w
    move.w  #0x10, AngleFollowScene_PhaseBias.w
SceneAnchor_AttractHover.update:
    subq.w  #0x1, sceneAnchorTurnTimer(a5)
    bne.opt  SceneAnchor_AttractHover.update_oscillation
    move.w  #0xE0, sceneAnchorTurnTimer(a5)
    neg.l  recMotionX(a5)
SceneAnchor_AttractHover.update_oscillation:
    bsr.opt  SceneAnchor_UpdateVerticalOscillation
/* Integer mirror preserves the C980 coordinate fractions; Y adds 30 with
 * wrapping word arithmetic. No Plane A/B camera field is written.
 * @input A5 anchor record
 * @trash D0
 * @effect C980 integer X/Y only
 * @note NZ from final Y MOVE, X from Y ADD; upper SR retained, SP balanced.
 */
SceneAnchor_MirrorFormationOriginWithYOffset:
    move.w  recScreenX(a5), (FixedRecordC980+recScreenX).w
    move.w  recScreenY(a5), d0
    addi.w  #0x1E, d0
    move.w  d0, (FixedRecordC980+recScreenY).w
    rts
/* Increment before bit-5 selection: +/-1/4 pixel, 64-update period.
 * @input A5 anchor record with wrapping bob counter
 * @trash D0 D1
 * @effect Own counter and Y motion only
 * @note X from counter increment on positive motion, from NEG on negative;
 *       final NZ from signed motion, V/C clear; SP/upper SR retained.
 */
SceneAnchor_UpdateVerticalOscillation:
    move.l  #0x4000, d1
    move.w  sceneAnchorBobCounter(a5), d0
    addq.w  #0x1, d0
    move.w  d0, sceneAnchorBobCounter(a5)
    btst  #0x5, d0
    bne.opt  SceneAnchor_UpdateVerticalOscillation.negative
    move.l  d1, recMotionY(a5)
    rts
SceneAnchor_UpdateVerticalOscillation.negative:
    neg.l  d1
    move.l  d1, recMotionY(a5)
    rts

SceneAnchor_AttractDescent:
    move.w  recState(a5), d0
    subq.w  #0x4, d0
    beq.opt  SceneAnchor_AttractDescent.wait_for_dialogue
    bpl.opt  SceneAnchor_AttractDescent.stationary
    move.w  #RecState_Active, recState(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x500|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0xB0, recScreenX(a5)
    move.w  #0xC0, recScreenY(a5)
    move.l  #SceneAnchor_AttractMappingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #0x30000, recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  sceneAnchorBobCounter(a5)
    move.w  #ObjectSelector_AngleFollowScene_Setup5D8, FixedRecordC980.w
    clr.w  (FixedRecordC980+recState).w
    clr.l  (FixedRecordC980+recMotionX).w
    clr.l  (FixedRecordC980+recMotionY).w
    move.w  #0x10, AngleFollowScene_PhaseBias.w
SceneAnchor_AttractDescent.wait_for_dialogue:
    /* Attract's second-scene descent supplies the auxiliary phase here. */
    cmpi.w  #AttractDescent_DialoguePhase, GameStateAuxiliaryState.w
    bge.opt  SceneAnchor_AttractDescent.stop_motion
    bsr.w  SceneAnchor_UpdateVerticalOscillation
    bra.w  SceneAnchor_MirrorFormationOriginWithYOffset
SceneAnchor_AttractDescent.stop_motion:
    move.w  #SceneAnchor_StateSettled, recState(a5)
    clr.l  recMotionX(a5)
SceneAnchor_AttractDescent.stationary:
    bsr.w  SceneAnchor_UpdateVerticalOscillation
    bra.w  SceneAnchor_MirrorFormationOriginWithYOffset

SceneAnchor_AttractStatic:
    move.w  recState(a5), d0
    bne.opt  SceneAnchor_AttractStatic.return
    move.w  #RecState_Active, recState(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x500|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0xD4, recScreenX(a5)
    move.w  #0xD8, recScreenY(a5)
    move.l  #SceneAnchor_AttractMappingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
SceneAnchor_AttractStatic.return:
    rts

SceneAnchor_EndingPhaseDispatch:
    /* Six row-relative targets; terminal dispatch skips the one-shot orb stamp. */
    move.w  recState(a5), d0
    asr.w  #0x1, d0
    lea.l  SceneAnchor_EndingPhaseOffsets(pc, d0.w), a0
    adda.w  (a0), a0
    jmp  (a0)

SceneAnchor_EndingPhaseOffsets:
    .2byte  SceneAnchor_EndingInitialize-(SceneAnchor_EndingPhaseOffsets+0)
    .2byte  SceneAnchor_EndingWaitForPhase20-(SceneAnchor_EndingPhaseOffsets+2)
    .2byte  SceneAnchor_EndingMoveUntilPhase24-(SceneAnchor_EndingPhaseOffsets+4)
    .2byte  SceneAnchor_EndingRotateUntilPhase28-(SceneAnchor_EndingPhaseOffsets+6)
    .2byte  SceneAnchor_EndingAccelerateReturn-(SceneAnchor_EndingPhaseOffsets+8)
    .2byte  SceneAnchor_EndingMaintainOrb-(SceneAnchor_EndingPhaseOffsets+10)

SceneAnchor_EndingInitialize:
    move.w  #SceneAnchorEndingPhase_WaitForPhase20, recState(a5)
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    move.w  #0x1E0, recScreenX(a5)
    move.w  #0xD0, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #ObjectSelector_AngleFollowScene_Setup610, FixedRecordC980.w
    clr.w  (FixedRecordC980+recState).w
    clr.l  (FixedRecordC980+recMotionX).w
    clr.l  (FixedRecordC980+recMotionY).w
    move.w  #0x10, AngleFollowScene_PhaseBias.w

SceneAnchor_EndingWaitForPhase20:
    cmpi.w  #EndingDialoguePhase_GreenAmends, GameStateAuxiliaryState.w
    bge.opt  SceneAnchor_EndingWaitForPhase20.begin_motion
    rts
SceneAnchor_EndingWaitForPhase20.begin_motion:
    addq.w  #0x4, recState(a5)
    move.l  #-0x4000, recMotionX(a5)

SceneAnchor_EndingMoveUntilPhase24:
    cmpi.w  #EndingDialoguePhase_GreenFarewellLeadIn, GameStateAuxiliaryState.w
    bge.opt  SceneAnchor_EndingMoveUntilPhase24.next_phase
    cmpi.w  #0x180, recScreenX(a5)
    bgt.opt  SceneAnchor_EndingMoveUntilPhase24.mirror
    clr.l  recMotionX(a5)
SceneAnchor_EndingMoveUntilPhase24.mirror:
    move.w  recScreenX(a5), (FixedRecordC980+recScreenX).w
    move.w  recScreenY(a5), (FixedRecordC980+recScreenY).w
    rts
SceneAnchor_EndingMoveUntilPhase24.next_phase:
    addq.w  #0x4, recState(a5)

SceneAnchor_EndingRotateUntilPhase28:
    cmpi.w  #EndingDialoguePhase_GreenFarewell, GameStateAuxiliaryState.w
    bge.opt  SceneAnchor_EndingRotateUntilPhase28.next_phase
    move.w  AngleFollowScene_PhaseBias.w, d0
    cmpi.w  #0x60, d0
    bge.opt  SceneAnchor_EndingRotateUntilPhase28.return
    addi.w  #0x1, d0
    move.w  d0, AngleFollowScene_PhaseBias.w
SceneAnchor_EndingRotateUntilPhase28.return:
    rts
SceneAnchor_EndingRotateUntilPhase28.next_phase:
    addq.w  #0x4, recState(a5)

SceneAnchor_EndingAccelerateReturn:
    cmpi.w  #0xD0, recScreenX(a5)
    ble.opt  SceneAnchor_EndingAccelerateReturn.spawn_follower
    subi.l  #0x600, recMotionX(a5)
    move.w  recScreenX(a5), (FixedRecordC980+recScreenX).w
    move.w  recScreenY(a5), (FixedRecordC980+recScreenY).w
    rts
SceneAnchor_EndingAccelerateReturn.spawn_follower:
    addq.w  #0x4, recState(a5)

SceneAnchor_EndingBeginOrb:
    /* One-shot entry, reached only by return-phase fallthrough. */
    move.w  #ObjectSelector_EndingEnergyOrb, EndingSecondOrbRecord.w
    clr.w  (EndingSecondOrbRecord+recState).w
    move.w  #EndingOrbRole_LowPriorityExpanding, (EndingSecondOrbRecord+endingBehaviorSelector).w
SceneAnchor_EndingMaintainOrb:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SceneAnchor_EndingBeginOrb.mirror
    move.l  recMotionX(a5), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a5)
SceneAnchor_EndingBeginOrb.mirror:
    move.w  recScreenX(a5), (FixedRecordC980+recScreenX).w
    move.w  recScreenY(a5), (FixedRecordC980+recScreenY).w
    move.w  recScreenX(a5), (EndingSecondOrbRecord+recScreenX).w
    move.w  recScreenY(a5), (EndingSecondOrbRecord+recScreenY).w
    rts
