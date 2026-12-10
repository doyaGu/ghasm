/* MODULE OWNERSHIP */
/* @module selection_screen_objects $0208E8 $020DDA */
/* @region m68k_code selection_screen_p1_display_dispatch $0208E8 $020948 */
/* @region pointer_table selection_screen_p1_display_mode_table $020948 $02095C */
/* @region m68k_code selection_screen_p1_default_display_dispatch $02095C $020966 */
/* @region pointer_table selection_screen_p1_default_display_phase_table $020966 $02096E */
/* @region m68k_code selection_screen_p1_default_display_phases $02096E $020982 */
/* @region m68k_code selection_screen_p1_text_gated_display_dispatch $020982 $02098C */
/* @region pointer_table selection_screen_p1_text_gated_display_phase_table $02098C $020994 */
/* @region m68k_code selection_screen_p1_text_gated_display_phases $020994 $0209B8 */
/* @region m68k_code selection_screen_p1_animated_display_dispatch $0209B8 $0209C2 */
/* @region pointer_table selection_screen_p1_animated_display_phase_table $0209C2 $0209CA */
/* @region m68k_code selection_screen_p1_animated_display_phases $0209CA $0209DE */
/* @region m68k_code selection_screen_p1_static_alternate_display_dispatch $0209DE $0209E8 */
/* @region pointer_table selection_screen_p1_static_alternate_display_phase_table $0209E8 $0209F0 */
/* @region m68k_code selection_screen_p1_static_alternate_display_phases $0209F0 $020A04 */
/* @region m68k_code selection_screen_p2_display_dispatch $020A04 $020A64 */
/* @region pointer_table selection_screen_p2_display_mode_table $020A64 $020A74 */
/* @region m68k_code selection_screen_p2_blink_cycle_dispatch $020A74 $020A7E */
/* @region pointer_table selection_screen_p2_blink_cycle_phase_table $020A7E $020A8A */
/* @region m68k_code selection_screen_p2_blink_cycle_phases $020A8A $020ACC */
/* @region m68k_code selection_screen_p2_text_gated_activation_dispatch $020ACC $020AD6 */
/* @region pointer_table selection_screen_p2_text_gated_activation_phase_table $020AD6 $020AE2 */
/* @region m68k_code selection_screen_p2_text_gated_activation_phases $020AE2 $020B26 */
/* @region m68k_code selection_screen_p2_confirm_display_dispatch $020B26 $020B30 */
/* @region pointer_table selection_screen_p2_confirm_display_phase_table $020B30 $020B3C */
/* @region m68k_code selection_screen_p2_confirm_display_phases $020B3C $020B6A */
/* @region m68k_code stage_select_monitor_dispatch $020B6A $020BC6 */
/* @region pointer_table stage_select_monitor_mode_table $020BC6 $020BDE */
/* @region m68k_code stage_select_monitor_hidden_mode $020BDE $020BEA */
/* @region m68k_code stage_select_monitor_inactive_mode $020BEA $020C0C */
/* @region m68k_code stage_select_monitor_one_shot_transition_a $020C0C $020C3A */
/* @region m68k_code stage_select_monitor_one_shot_transition_b $020C3A $020C68 */
/* @region m68k_code stage_select_monitor_persistent_highlight $020C68 $020C8A */
/* @region structured_data stage_select_monitor_inactive_animation $020C8A $020CAE */
/* @region structured_data stage_select_monitor_one_shot_transition_a_animation $020CAE $020CBA */
/* @region structured_data stage_select_monitor_one_shot_transition_b_animation $020CBA $020CF2 */
/* @region structured_data stage_select_monitor_persistent_highlight_animation $020CF2 $020D16 */
/* @region m68k_code menu_cursor_p1_dispatcher $020D16 $020D20 */
/* @region pointer_table menu_cursor_p1_phase_table $020D20 $020D30 */
/* @region m68k_code menu_cursor_p1_display_phases $020D30 $020D78 */
/* @region m68k_code menu_cursor_p2_dispatcher $020D78 $020D82 */
/* @region pointer_table menu_cursor_p2_phase_table $020D82 $020D92 */
/* @region m68k_code menu_cursor_p2_display_phases $020D92 $020DDA */
/* @external PlayerIcon_AlternateAnimation $0E21CC */
/* @external PlayerIcon_DefaultAnimation $0E21B4 */
/* @external SharedSelectionStoryP1_DefaultAnimation $0E49E6 */
/* @external SharedSelectionStoryP1_TextGatedAnimation $0E4A00 */
/* @external SharedSelectionStoryP1_CompletionHoldAnimation $0E4A3C */
/* @external SelectionScreenP1Display_StaticAlternateAnimation $0E4A88 */
/* @external SelectionScreenP2Display_InitialAnimation $0E4AA2 */
/* @external SelectionScreenP2Display_BlinkPoseAnimation $0E4ADA */
/* @external SelectionScreenP2Display_BlinkCycleAnimation $0E4AB6 */
/* @external SelectionScreenP2Display_TextGatedActiveAnimation $0E4B22 */
/* @external SelectionScreenP2Display_TextGatedDisplayAnimation $0E4B92 */
/* @external SharedSelectionAttractP2_ConfirmActiveAnimation $0E4AFE */
/* @external SelectionScreenP2Display_ConfirmDisplayAnimation $0E4BB6 */
/* END MODULE OWNERSHIP */
/*
 * Object implementations used by the selection UIs: the two character-display
 * records shared by Player Select and Stage Select, four Stage Select preview
 * monitors, and the title/player-selection cursor variants.
 *
 * Records use shared hardware-biased positions and 16.16 movement fields.
 * Monitors/cursors are camera-linked; figures are not. Scene constructors reset
 * the pool before assigning types/requests; setup is not a whole-record clear.
 * The main-pool scheduler publishes even hidden records, clears retired slots,
 * and the later renderer advances WORD timing and emits packed SAT pieces.
 * No allocation, DMA queue or hardware-port writes here; retirement is external.
 * Mode/phase indices are unchecked; supported domains are stated at the entries.
 */

    .section .rom.selection_screen_objects,"ax",@progbits

    .global SelectionScreenP1Display_Dispatch
    .global SelectionScreenP2Display_Dispatch
    .global StageSelectMonitor_Dispatch
    .global MenuCursorP1_Dispatch
    .global MenuCursorP2_Dispatch

    .extern PlayerIcon_AlternateAnimation
    .extern PlayerIcon_DefaultAnimation
    .extern SharedSelectionStoryP1_DefaultAnimation
    .extern SharedSelectionStoryP1_TextGatedAnimation
    .extern SharedSelectionStoryP1_CompletionHoldAnimation
    .extern SelectionScreenP1Display_StaticAlternateAnimation
    .extern SelectionScreenP2Display_InitialAnimation
    .extern SelectionScreenP2Display_BlinkPoseAnimation
    .extern SelectionScreenP2Display_BlinkCycleAnimation
    .extern SelectionScreenP2Display_TextGatedActiveAnimation
    .extern SelectionScreenP2Display_TextGatedDisplayAnimation
    .extern SharedSelectionAttractP2_ConfirmActiveAnimation
    .extern SelectionScreenP2Display_ConfirmDisplayAnimation

    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/game/selection_object_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_vdp.inc"

/*
 * Character-display objects shared by Player Select and Stage Select.
 *
 * Natural BizHawk input and the packed-sprite renderer boundary establish:
 * type $127 / table offset $049C / fixed record $FFFFC980:
 * left-side P1 character, tile base $0300, tiles loaded at VRAM $6000;
 * type $128 / table offset $04A0 / fixed record $FFFFC9E0:
 * right-side P2 character, tile index base $380 plus H-flip, VRAM $7000.
 * Object word $48 is a requested display mode, word $4A is the active mode,
 * and word $4C is the selected mode's local animation state.
 */

/*
 * @input A5 main-pool display record; modes 0/4/8/12/16, local phase 0/4
 * @trash D0 A0
 * @preserve D1-D7 A1-A6
 * @effect Setup/mode/word-mapping fields; mode 8 reads text request+active long
 * @note Setup returns before consuming a request. Every nonzero request restarts
 *       its mode, even if unchanged; text completion queues default NEXT update.
 *       Positions supplied here; movement/priority/contacts are caller-owned.
 *       Upper D0/SR and X preserved; NZVC path-dependent; balanced SP.
 */
SelectionScreenP1Display_Dispatch:
    move.w  SelectionDisplay_LifecyclePhase(a5), d0
    bne.opt  SelectionScreenP1Display_Update
/*
 * Hardware-biased coordinates $A0,$140 place the large P1 figure at the
 * lower-left of the visible 320x224 Player Select screen.
 */
    move.w  #SelectionDisplay_PhaseUpdate, SelectionDisplay_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled+RecControl_PackedMapping+RecControl_TimedMapping, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.w  #0xA0, recScreenX(a5)
    move.w  #0x140, recScreenY(a5)
    move.l  #SharedSelectionStoryP1_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.w  SelectionDisplay_ModePhase(a5)
    rts
SelectionScreenP1Display_Update:
    move.w  SelectionDisplay_RequestedMode(a5), d0
    beq.opt  SelectionScreenP1Display_UseActiveMode
    clr.w  SelectionDisplay_RequestedMode(a5)
    move.w  d0, SelectionDisplay_ActiveMode(a5)
    clr.w  SelectionDisplay_ModePhase(a5)
    bra.opt  SelectionScreenP1Display_DispatchMode
SelectionScreenP1Display_UseActiveMode:
    move.w  SelectionDisplay_ActiveMode(a5), d0
    bne.opt  SelectionScreenP1Display_DispatchMode
SelectionScreenP1Display_Return:
    rts
SelectionScreenP1Display_DispatchMode:
    movea.l  SelectionScreenP1Display_ModeTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP1Display_ModeTable:
    .4byte  SelectionScreenP1Display_Return
    .4byte  SelectionScreenP1Display_DefaultDisplay_Dispatch
    .4byte  SelectionScreenP1Display_TextGatedDisplay_Dispatch
    .4byte  SelectionScreenP1Display_AnimatedDisplay_Dispatch
    .4byte  SelectionScreenP1Display_StaticAlternateDisplay_Dispatch

SelectionScreenP1Display_DefaultDisplay_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP1Display_DefaultDisplay_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP1Display_DefaultDisplay_PhaseTable:
    .4byte  SelectionScreenP1Display_DefaultDisplay_Setup
    .4byte  SelectionScreenP1Display_DefaultDisplay_Idle

SelectionScreenP1Display_DefaultDisplay_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SharedSelectionStoryP1_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SelectionScreenP1Display_DefaultDisplay_Idle:
    rts

SelectionScreenP1Display_TextGatedDisplay_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP1Display_TextGatedDisplay_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP1Display_TextGatedDisplay_PhaseTable:
    .4byte  SelectionScreenP1Display_TextGatedDisplay_Setup
    .4byte  SelectionScreenP1Display_TextGatedDisplay_WaitForTextCompletion

SelectionScreenP1Display_TextGatedDisplay_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SharedSelectionStoryP1_TextGatedAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
SelectionScreenP1Display_TextGatedDisplay_WaitForTextCompletion:
/*
 * Wait for BOTH pending request and active script to clear. The independent
 * prompt/release countdown does not gate the return to mode 4.
 */
    tst.l  FrontEndTextRequestAndActive.w
    bne.opt  SelectionScreenP1Display_TextGatedDisplay_Return
    move.w  #SelectionP1Mode_Default, SelectionDisplay_RequestedMode(a5)
SelectionScreenP1Display_TextGatedDisplay_Return:
    rts

SelectionScreenP1Display_AnimatedDisplay_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP1Display_AnimatedDisplay_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP1Display_AnimatedDisplay_PhaseTable:
    .4byte  SelectionScreenP1Display_AnimatedDisplay_Setup
    .4byte  SelectionScreenP1Display_AnimatedDisplay_Idle

SelectionScreenP1Display_AnimatedDisplay_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SharedSelectionStoryP1_CompletionHoldAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SelectionScreenP1Display_AnimatedDisplay_Idle:
    rts

SelectionScreenP1Display_StaticAlternateDisplay_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP1Display_StaticAlternateDisplay_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP1Display_StaticAlternateDisplay_PhaseTable:
    .4byte  SelectionScreenP1Display_StaticAlternateDisplay_Setup
    .4byte  SelectionScreenP1Display_StaticAlternateDisplay_Idle

SelectionScreenP1Display_StaticAlternateDisplay_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SelectionScreenP1Display_StaticAlternateAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SelectionScreenP1Display_StaticAlternateDisplay_Idle:
    rts

/*
 * @input A5 main-pool display record; modes 0/4/8/12, local phase 0/4/8
 * @trash D0 A0
 * @preserve D1-D7 A1-A6
 * @effect Setup/mode/word-mapping/private timer; reads text request+active long
 * @note Setup returns before request consumption; repeated requests restart.
 *       Blink/active-hold setup decrements its timer in the SAME invocation.
 *       Confirm observes the word timer's low-byte sign; its authored $00FF
 *       duration triggers the switch without waiting for word-timer expiry.
 *       Upper D0/SR preserved; NZVC/X path-dependent; balanced SP.
 */
SelectionScreenP2Display_Dispatch:
    move.w  SelectionDisplay_LifecyclePhase(a5), d0
    bne.opt  SelectionScreenP2Display_Update
/*
 * Hardware-biased coordinates $1A0,$14C place the smaller P2 figure at the
 * lower-right of the same screen.
 */
    move.w  #SelectionDisplay_PhaseUpdate, SelectionDisplay_LifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled+RecControl_PackedMapping+RecControl_TimedMapping, recRenderState(a5)
    move.w  #0x380|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #0x1A0, recScreenX(a5)
    move.w  #0x14C, recScreenY(a5)
    move.l  #SelectionScreenP2Display_InitialAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.w  SelectionDisplay_ModePhase(a5)
    rts
SelectionScreenP2Display_Update:
    move.w  SelectionDisplay_RequestedMode(a5), d0
    beq.opt  SelectionScreenP2Display_UseActiveMode
    clr.w  SelectionDisplay_RequestedMode(a5)
    move.w  d0, SelectionDisplay_ActiveMode(a5)
    clr.w  SelectionDisplay_ModePhase(a5)
    bra.opt  SelectionScreenP2Display_DispatchMode
SelectionScreenP2Display_UseActiveMode:
    move.w  SelectionDisplay_ActiveMode(a5), d0
    bne.opt  SelectionScreenP2Display_DispatchMode
SelectionScreenP2Display_Return:
    rts
SelectionScreenP2Display_DispatchMode:
    movea.l  SelectionScreenP2Display_ModeTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP2Display_ModeTable:
    .4byte  SelectionScreenP2Display_Return
    .4byte  SelectionScreenP2Display_BlinkCycle_Dispatch
    .4byte  SelectionScreenP2Display_TextGatedActivation_Dispatch
    .4byte  SelectionScreenP2Display_ConfirmDisplay_Dispatch

SelectionScreenP2Display_BlinkCycle_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP2Display_BlinkCycle_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP2Display_BlinkCycle_PhaseTable:
    .4byte  SelectionScreenP2Display_BlinkCycle_Setup
    .4byte  SelectionScreenP2Display_BlinkCycle_Countdown
    .4byte  SelectionScreenP2Display_BlinkCycle_HoldBlinkFrame

SelectionScreenP2Display_BlinkCycle_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SelectionScreenP2Display_BlinkCycleAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #SelectionP2_BlinkWait, SelectionScreenP2Display_ModeTimer(a5)
SelectionScreenP2Display_BlinkCycle_Countdown:
    subq.w  #0x1, SelectionScreenP2Display_ModeTimer(a5)
    bmi.opt  SelectionScreenP2Display_BlinkCycle_ShowBlinkFrame
    rts
SelectionScreenP2Display_BlinkCycle_ShowBlinkFrame:
    move.w  #SelectionDisplay_ModePhaseActive, SelectionDisplay_ModePhase(a5)
    move.l  #SelectionScreenP2Display_BlinkPoseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #SelectionP2_ActiveHold, SelectionScreenP2Display_ModeTimer(a5)
SelectionScreenP2Display_BlinkCycle_HoldBlinkFrame:
    subq.w  #0x1, SelectionScreenP2Display_ModeTimer(a5)
    bmi.s  SelectionScreenP2Display_BlinkCycle_Setup
    rts

SelectionScreenP2Display_TextGatedActivation_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP2Display_TextGatedActivation_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP2Display_TextGatedActivation_PhaseTable:
    .4byte  SelectionScreenP2Display_TextGatedActivation_Setup
    .4byte  SelectionScreenP2Display_TextGatedActivation_WaitForTextCompletion
    .4byte  SelectionScreenP2Display_TextGatedActivation_HoldActiveDisplay

SelectionScreenP2Display_TextGatedActivation_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SelectionScreenP2Display_TextGatedDisplayAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
SelectionScreenP2Display_TextGatedActivation_WaitForTextCompletion:
/* The same request/active pair gates activation; ignore the release countdown.
 * Activation falls through and consumes the first hold tick in this call. */
    tst.l  FrontEndTextRequestAndActive.w
    bne.opt  SelectionScreenP2Display_TextGatedActivation_Return
    move.w  #SelectionDisplay_ModePhaseActive, SelectionDisplay_ModePhase(a5)
    move.l  #SelectionScreenP2Display_TextGatedActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #SelectionP2_ActiveHold, SelectionScreenP2Display_ModeTimer(a5)
SelectionScreenP2Display_TextGatedActivation_HoldActiveDisplay:
    subq.w  #0x1, SelectionScreenP2Display_ModeTimer(a5)
    bpl.opt  SelectionScreenP2Display_TextGatedActivation_Return
    move.w  #SelectionP2Mode_Blink, SelectionDisplay_RequestedMode(a5)
SelectionScreenP2Display_TextGatedActivation_Return:
    rts

SelectionScreenP2Display_ConfirmDisplay_Dispatch:
    move.w  SelectionDisplay_ModePhase(a5), d0
    movea.l  SelectionScreenP2Display_ConfirmDisplay_PhaseTable(pc, d0.w), a0
    jmp  (a0)

SelectionScreenP2Display_ConfirmDisplay_PhaseTable:
    .4byte  SelectionScreenP2Display_ConfirmDisplay_Setup
    .4byte  SelectionScreenP2Display_ConfirmDisplay_WaitForAnimationCompletion
    .4byte  SelectionScreenP2Display_ConfirmDisplay_ActiveIdle

SelectionScreenP2Display_ConfirmDisplay_Setup:
    move.w  #SelectionDisplay_ModePhaseReady, SelectionDisplay_ModePhase(a5)
    move.l  #SelectionScreenP2Display_ConfirmDisplayAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SelectionScreenP2Display_ConfirmDisplay_WaitForAnimationCompletion:
    tst.b  SelectionDisplay_WordTimerLowByte(a5)
    bpl.opt  SelectionScreenP2Display_ConfirmDisplay_ActiveIdle
    move.w  #SelectionDisplay_ModePhaseActive, SelectionDisplay_ModePhase(a5)
    move.l  #SharedSelectionAttractP2_ConfirmActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
SelectionScreenP2Display_ConfirmDisplay_ActiveIdle:
    rts

/*
 * Stage Select preview-monitor object (routine-table type $13F / offset $04FC).
 * Four records are installed at $FFFFCB60-$FFFFCC80 with X positions
 * $00D0/$0118/$0160/$01A8 and Y $00E8. A natural Stage Select trace confirms
 * that mode $08 draws the three inactive preview monitors with tile base $0280.
 */

/*
 * @input A5 main-pool monitor record; modes 0/4/8/12/16/20
 * @trash D0 A0
 * @preserve D1-D7 A1-A6
 * @effect Setup/control/mode/word-mapping fields; no allocation or hardware IO
 * @note Setup consumes the request immediately. Repeating the active mode keeps
 *       its phase/timer. Mode 4 hides; one-shot completion only clears active,
 *       leaving render enabled and the terminal frame held. Neither retires.
 *       Caller supplies positions and initial request/active state after reset.
 *       Upper D0/SR and X preserved; NZVC path-dependent; balanced SP.
 */
StageSelectMonitor_Dispatch:
    move.w  StageSelectMonitor_LifecyclePhase(a5), d0
    bne.opt  StageSelectMonitor_UpdateMode
/*
 * First update initializes the packed-sprite record. Bit 7 in field $02 is
 * enabled only by a visible mode handler below.
 */
    move.w  #SelectionDisplay_PhaseUpdate, StageSelectMonitor_LifecyclePhase(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x280, recTileAttributes(a5)
    move.b  #0xC0, recRenderPriorityBucket(a5)
    move.w  #RecControl_PackedMapping+RecControl_TimedMapping+RecControl_CameraLinked, recRenderState(a5)
    clr.w  StageSelectMonitor_ModePhase(a5)
StageSelectMonitor_UpdateMode:
/*
 * Field $48 is a one-shot requested mode; $4A retains the active mode and
 * $4C prevents an animation from being reinitialized every frame.
 */
    move.w  StageSelectMonitor_RequestedMode(a5), d0
    beq.opt  StageSelectMonitor_UseCurrentMode
    clr.w  StageSelectMonitor_RequestedMode(a5)
    cmp.w  StageSelectMonitor_ActiveMode(a5), d0
    beq.opt  StageSelectMonitor_DispatchMode
    move.w  d0, StageSelectMonitor_ActiveMode(a5)
    clr.w  StageSelectMonitor_ModePhase(a5)
    bra.opt  StageSelectMonitor_DispatchMode
StageSelectMonitor_UseCurrentMode:
    move.w  StageSelectMonitor_ActiveMode(a5), d0
    bne.opt  StageSelectMonitor_DispatchMode
StageSelectMonitor_Return:
    rts
StageSelectMonitor_DispatchMode:
    movea.l  StageSelectMonitor_ModeTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Mode values are byte offsets $00/$04/$08/$0C/$10/$14.
 */
StageSelectMonitor_ModeTable:
    .4byte  StageSelectMonitor_Return
    .4byte  StageSelectMonitor_Hide
    .4byte  StageSelectMonitor_ShowInactive
    .4byte  StageSelectMonitor_PlayOneShotTransitionA
    .4byte  StageSelectMonitor_PlayOneShotTransitionB
    .4byte  StageSelectMonitor_ShowPersistentHighlight

StageSelectMonitor_Hide:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    clr.w  StageSelectMonitor_ActiveMode(a5)
    rts

/*
 * Runtime renderer evidence observes this persistent mode on the three
 * unselected monitors. The animation alternates frames $020C96/$020CA2.
 */
StageSelectMonitor_ShowInactive:
    move.w  StageSelectMonitor_ModePhase(a5), d0
    bne.opt  StageSelectMonitor_InactiveIdle
    move.w  #StageMonitorPhase_Started, StageSelectMonitor_ModePhase(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.l  #StageSelectMonitor_InactiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
StageSelectMonitor_InactiveIdle:
    rts

/*
 * Modes $0C and $10 test the LOW byte of the renderer-owned WORD timer.
 * Authored durations 6/$FFFF make its sign a terminal-hold test; an injected
 * positive word $0080 would also complete early. Clearing active does not hide.
 */
StageSelectMonitor_PlayOneShotTransitionA:
    move.w  StageSelectMonitor_ModePhase(a5), d0
    bne.opt  StageSelectMonitor_WaitForOneShotTransitionA
    move.w  #StageMonitorPhase_Started, StageSelectMonitor_ModePhase(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.l  #StageSelectMonitor_OneShotTransitionAAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
StageSelectMonitor_WaitForOneShotTransitionA:
    tst.b  SelectionDisplay_WordTimerLowByte(a5)
    bpl.opt  StageSelectMonitor_OneShotTransitionAReturn
    clr.w  StageSelectMonitor_ActiveMode(a5)
StageSelectMonitor_OneShotTransitionAReturn:
    rts

StageSelectMonitor_PlayOneShotTransitionB:
    move.w  StageSelectMonitor_ModePhase(a5), d0
    bne.opt  StageSelectMonitor_WaitForOneShotTransitionB
    move.w  #StageMonitorPhase_Started, StageSelectMonitor_ModePhase(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.l  #StageSelectMonitor_OneShotTransitionBAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
StageSelectMonitor_WaitForOneShotTransitionB:
    tst.b  SelectionDisplay_WordTimerLowByte(a5)
    bpl.opt  StageSelectMonitor_OneShotTransitionBReturn
    clr.w  StageSelectMonitor_ActiveMode(a5)
StageSelectMonitor_OneShotTransitionBReturn:
    rts

StageSelectMonitor_ShowPersistentHighlight:
    move.w  StageSelectMonitor_ModePhase(a5), d0
    bne.opt  StageSelectMonitor_PersistentHighlightIdle
    move.w  #StageMonitorPhase_Started, StageSelectMonitor_ModePhase(a5)
    bset  #RecControl_RenderEnabledBit, recRenderState(a5)
    move.l  #StageSelectMonitor_PersistentHighlightAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
StageSelectMonitor_PersistentHighlightIdle:
    rts

/* Word timing rows: relative frame.w, duration.w; zero links one row,
 * $FFFF holds indefinitely. Packed pieces: attributes/final.w, size/link.w,
 * signed Y.b, signed X.b. Both one-shots share the two transition frames. */
StageSelectMonitor_InactiveAnimation:
    SpriteWordFrame StageSelectMonitor_InactiveFrameA,1
    SpriteWordFrame StageSelectMonitor_InactiveFrameB,1
    SpriteWordLoop StageSelectMonitor_InactiveAnimation
StageSelectMonitor_InactiveFrameA:
    PackedSpritePiece 0x6810,0x0F00,0,-32
    PackedSpritePiece 0xE820,0x0B00,0,-56
StageSelectMonitor_InactiveFrameB:
    PackedSpritePiece 0x6010,0x0F00,0,-56
    PackedSpritePiece 0xE020,0x0B00,0,-24

StageSelectMonitor_OneShotTransitionAAnimation:
    SpriteWordFrame StageSelectMonitor_TransitionFrameA,6
    SpriteWordFrame StageSelectMonitor_TransitionFrameB,6
    SpriteWordFrame StageSelectMonitor_TransitionFrameB,0xFFFF

StageSelectMonitor_OneShotTransitionBAnimation:
    SpriteWordFrame StageSelectMonitor_TransitionFrameB,6
    SpriteWordFrame StageSelectMonitor_TransitionFrameA,6
    SpriteWordFrame StageSelectMonitor_TransitionFrameA,0xFFFF
StageSelectMonitor_TransitionFrameA:
    PackedSpritePiece 0x600C,0x0500,8,-28
    PackedSpritePiece 0xE80C,0x0500,8,-44
StageSelectMonitor_TransitionFrameB:
    PackedSpritePiece 0x6800,0x0B00,0,-28
    PackedSpritePiece 0xE000,0x0B00,0,-52
/* Preserved one-frame loop has no recovered caller. It is a valid standalone
 * timing stream, not extra pieces appended to a transition frame. */
StageSelectMonitor_UnreferencedHighlightAnimation:
    SpriteWordFrame StageSelectMonitor_UnreferencedHighlightFrame,8
    SpriteWordLoop StageSelectMonitor_UnreferencedHighlightAnimation
StageSelectMonitor_UnreferencedHighlightFrame:
    PackedSpritePiece 0x602C,0x0F00,0,-56
    PackedSpritePiece 0xE03C,0x0B00,0,-24

StageSelectMonitor_PersistentHighlightAnimation:
    SpriteWordFrame StageSelectMonitor_HighlightFrameA,8
    SpriteWordFrame StageSelectMonitor_HighlightFrameB,8
    SpriteWordLoop StageSelectMonitor_PersistentHighlightAnimation
StageSelectMonitor_HighlightFrameA:
    PackedSpritePiece 0x602C,0x0F00,0,-56
    PackedSpritePiece 0xE03C,0x0B00,0,-24
StageSelectMonitor_HighlightFrameB:
    PackedSpritePiece 0x6048,0x0F00,0,-56
    PackedSpritePiece 0xE058,0x0B00,0,-24

/*
 * Menu cursor objects used by the title menu and Player Select.
 *
 * Object word $00 is the byte offset into RecordHandlerDispatchTable.
 * Type $04F0 is the P1/title cursor and type $04F4 is the P2 cursor. Their
 * code is intentionally duplicated in the ROM. Player Select runtime traces
 * confirm that record words $10/$14 follow the chosen shot variant and weapon.
 */

/*
 * @input A5 main-pool cursor record; phase byte offsets 0/4/8/12
 * @trash D0 A0
 * @preserve D1-D7 A1-A6
 * @effect Setup clears motion/membership, installs timed packed icon/priority;
 *         phase 8 changes mapping and advances to 12; phases 4/12 hold
 * @note Caller owns position and lifecycle/retirement, including Continue's
 *       reuse of C980. Upper D0/SR and X preserved; NZVC from phase path; SP balanced.
 */
MenuCursorP1_Dispatch:
    move.w  MenuCursor_DisplayPhase(a5), d0
    movea.l  MenuCursorP1_PhaseTable(pc, d0.w), a0
    jmp  (a0)

MenuCursorP1_PhaseTable:
    .4byte  MenuCursorP1_Setup
    .4byte  MenuCursorP1_DefaultDisplay
    .4byte  MenuCursorP1_SelectAlternateDisplay
    .4byte  MenuCursorP1_AlternateDisplayIdle

MenuCursorP1_Setup:
/*
 * Use the word-timed packed-sprite renderer and tile base $0400.
 */
    move.w  #RecControl_RenderEnabled+RecControl_PackedMapping+RecControl_TimedMapping+RecControl_CameraLinked, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x400, recTileAttributes(a5)
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xA0, recRenderPriorityBucket(a5)
    move.w  #MenuCursorPhase_DefaultIdle, MenuCursor_DisplayPhase(a5)
MenuCursorP1_DefaultDisplay:
    rts
MenuCursorP1_SelectAlternateDisplay:
    move.l  #PlayerIcon_AlternateAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #MenuCursorPhase_AlternateIdle, MenuCursor_DisplayPhase(a5)
    rts
MenuCursorP1_AlternateDisplayIdle:
    rts

/*
 * @input A5 main-pool cursor record; phase byte offsets 0/4/8/12
 * @trash D0 A0
 * @preserve D1-D7 A1-A6
 * @effect Same setup/alternate/hold protocol as P1, on its caller-supplied slot
 * @note Positions/retirement are external. Upper D0/SR and X preserved;
 *       NZVC from phase path; SP balanced. Deliberate original code duplicate.
 */
MenuCursorP2_Dispatch:
    move.w  MenuCursor_DisplayPhase(a5), d0
    movea.l  MenuCursorP2_PhaseTable(pc, d0.w), a0
    jmp  (a0)

MenuCursorP2_PhaseTable:
    .4byte  MenuCursorP2_Setup
    .4byte  MenuCursorP2_DefaultDisplay
    .4byte  MenuCursorP2_SelectAlternateDisplay
    .4byte  MenuCursorP2_AlternateDisplayIdle

MenuCursorP2_Setup:
/*
 * P2 uses the same mappings and renderer fields as P1.
 */
    move.w  #RecControl_RenderEnabled+RecControl_PackedMapping+RecControl_TimedMapping+RecControl_CameraLinked, recRenderState(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    move.w  #0x400, recTileAttributes(a5)
    move.l  #PlayerIcon_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xA0, recRenderPriorityBucket(a5)
    move.w  #MenuCursorPhase_DefaultIdle, MenuCursor_DisplayPhase(a5)
MenuCursorP2_DefaultDisplay:
    rts
MenuCursorP2_SelectAlternateDisplay:
    move.l  #PlayerIcon_AlternateAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #MenuCursorPhase_AlternateIdle, MenuCursor_DisplayPhase(a5)
    rts
MenuCursorP2_AlternateDisplayIdle:
    rts
