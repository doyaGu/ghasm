/* MODULE OWNERSHIP */
/* @module scene_countdown_controller $04B5BA $04B9B2 */
/* @region m68k_code scene_countdown_update $04B5BA $04B6AC */
/* @region pointer_table scene_countdown_phase_table $04B6AC $04B6E0 */
/* @region m68k_code scene_countdown_setup_and_entry $04B6E0 $04B730 */
/* @region structured_data scene_countdown_initial_tile_command $04B730 $04B73A */
/* @region m68k_code scene_countdown_active_and_result $04B73A $04B8FA */
/* @region structured_data scene_countdown_exit_tile_command $04B8FA $04B904 */
/* @region m68k_code scene_countdown_exit_and_completion $04B904 $04B9B2 */
/* @external AppearanceScriptStep_SceneCountdownController_01 $056802 */
/* @external AppearanceScript_BurstPal0 $05639C */
/* @external BannerText_GiveUp $03A4CE */
/* @external BannerText_Go $03A343 */
/* @external BannerText_PushShotButton $03A4BB */
/* @external BannerText_Ready $03A4B1 */
/* @external BannerText_ReprogrammedBy $03A4FB */
/* @external BannerText_SoulBonus $03A47F */
/* @external BannerText_TimerBonus $03A438 */
/* @external BannerText_YouOpenThe $03A4DA */
/* @external ColorMazeBouncingOrb_TileAttributesByOrientation $0461CA */
/* @external CommandStream_Setup $002478 */
/* @external SceneCountdownPattern_Update $04BBE4 */
/* @external OrbitingInitializer_ApplyAndAdvance $04C4A8 */
/* @external OrbitingInitializer_Record06 $04C540 */
/* @external OrbitingRadialBank_Return $04BFA2 */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SceneCountdownController_InitialTiles_VRAMD6A0 $0FABE4 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external Spaceflight_OrbitingEncounter_TileSetA $0FA3C6 */
/* @external TimedEffectRecord_SpawnNearCurrentRecord $047D4C */
/* END MODULE OWNERSHIP */
/*
 * The scene countdown owns its entry tile upload, fixed $0458 display, timed
 * result flow, exit tile restore, and two completion banners. The scene-event
 * timeline constructs this record; the shared object engine schedules it.
 * Phase $30 returns to the timed-effect phase rather than retiring here.
 * Other arena pattern records remain with their own controllers.
 */

    .section .rom.scene_countdown_controller,"ax",@progbits

    .global SceneCountdownController_Update

    .extern AppearanceScriptStep_SceneCountdownController_01
    .extern AppearanceScript_BurstPal0
    .extern BannerText_GiveUp
    .extern BannerText_Go
    .extern BannerText_PushShotButton
    .extern BannerText_Ready
    .extern BannerText_ReprogrammedBy
    .extern BannerText_SoulBonus
    .extern BannerText_TimerBonus
    .extern BannerText_YouOpenThe
    .extern ColorMazeBouncingOrb_TileAttributesByOrientation
    .extern CommandStream_Setup
    .extern SceneCountdownPattern_Update
    .extern OrbitingInitializer_ApplyAndAdvance
    .extern OrbitingInitializer_Record06
    .extern OrbitingRadialBank_Return
    .extern RequestSoundCAEveryEighthFrame
    .extern RetireNonmatchingRecordsInAllPools
    .extern SceneCountdownController_InitialTiles_VRAMD6A0
    .extern SoundCommandQueue_Enqueue
    .extern Spaceflight_OrbitingEncounter_TileSetA
    .extern TimedEffectRecord_SpawnNearCurrentRecord

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/hardware/input.inc"

    .equ Countdown_TileUploadVram, 0xD6A0
    .equ Countdown_SoulBonusBcd, 0x930410

    .equ CompletionAppearance_AppearancePhase, 0x04
    .equ CompletionAppearance_AppearanceScript, 0x48

/* @input A5.l scene countdown controller at fixed $C9E0, phase $00..$30 by four
 * @effect publishes shared projectile tile words +$58/+$5A; may queue tile
 *         commands, replace DE80/DEE0, publish banners/bonus/sound and retire
 *         other arena records. No direct VDP submission; commands are deferred.
 * @note no living player bypasses all phase/defeat gates: animate +$58, put
 *       DE80 in phase 8 and return. Otherwise expiration precedes active defeat.
 *       Both cleanup tails retain selector $0458 (and empty slots), not erase it.
 *       SceneEventFlags.7 starts phase 0; timeline waits for scheduler-cleared
 *       C9E0. CCR depends on the selected path, not completion status.
 * @trash A0 A1 A6 D0 D1 D2 D3 D6 D7
 * @preserve A2 A3 A4 A5 D4 D5
 */
SceneCountdownController_Update:
    btst  #RecControl_RenderEnabledBit, recRenderState(a5)
    beq.opt  SceneCountdownController_ContinueAfterBlinkUpdate
    btst  #SceneFrame_4FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SceneCountdownController_SetBlinkTileAttribute
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  SceneCountdownController_ContinueAfterBlinkUpdate
SceneCountdownController_SetBlinkTileAttribute:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
SceneCountdownController_ContinueAfterBlinkUpdate:
    movea.l  #ColorMazeBouncingOrb_TileAttributesByOrientation, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0x6, d0
    move.w  (a0, d0.w), SceneCountdownController_TileCommandWord(a5)
    ori.w  #VDP_TilePalette3, SceneCountdownController_TileCommandWord(a5)
    movea.w  #ObjectPoolDE80Start, a6
    tst.b  LivingPlayerMask.w
    beq.w  SceneCountdownController_AnimateCountdownTile
    tst.w  countdownDisplayExpirationFlag(a6)
    beq.opt  SceneCountdownController_HandleCountdownEnd
    cmpi.w  #ObjectSelector_CountdownDisplay, recType(a6)
    bne.opt  SceneCountdownController_HandleCountdownEnd
    btst  #SceneCountdownController_CompletionHandledFlag, SceneCountdownController_EventFlags(a5)
    bne.opt  SceneCountdownController_DispatchScenePhase
    move.b  #1<<SceneCountdownController_CompletionHandledFlag, SceneCountdownController_EventFlags(a5)
    move.w  #SceneCountdownController_Phase_ShowFirstCompletionBanner, SceneCountdownController_LifecyclePhase(a5)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.l  #BannerText_GiveUp, BannerMessageListCursor.w
    move.w  #0x80, BannerTimer.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.opt  SceneCountdownController_RetireOtherArenaRecords
SceneCountdownController_HandleCountdownEnd:
    tst.w  recVitality(a5)
    bpl.opt  SceneCountdownController_DispatchScenePhase
    btst  #SceneCountdownController_CountdownActiveFlag, SceneCountdownController_EventFlags(a5)
    beq.opt  SceneCountdownController_DispatchScenePhase
    bclr  #SceneCountdownController_CountdownActiveFlag, SceneCountdownController_EventFlags(a5)
    move.w  #CountdownDisplay_Phase_RefreshPeriodic, countdownDisplayLifecyclePhase(a6)
    move.w  #SceneCountdownController_Phase_SpawnTimedEffects, SceneCountdownController_LifecyclePhase(a5)
    move.w  recScreenX(a5), SceneCountdownController_ScriptedAppearanceSpawnAnchorX(a5)
    move.w  #0x80, SceneCountdownController_ScriptedAppearanceSpawnTimer(a5)
    clr.w  recRenderState(a5)
    clr.w  recVitality(a5)
    clr.b  recCollisionMembership(a5)
SceneCountdownController_RetireOtherArenaRecords:
    /* Scan CA40..DFA0, then A800 and C800..C920. The fixed countdown
     * display survives; retirement is selector $0010/render $1000, not clear. */
    movea.w  a5, a0
    lea.l  ObjectRecordSize(a0), a0
    move.w  #ObjectSelector_CountdownDisplay, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
SceneCountdownController_DispatchScenePhase:
    movea.w  SceneCountdownController_LifecyclePhase(a5), a0
    movea.l  SceneCountdownController_ScenePhaseTable(pc, a0.w), a0
    jmp  (a0)

SceneCountdownController_ScenePhaseTable:
    .4byte  SceneCountdownController_WaitEventAndLoadTiles /* phase $00 */
    .4byte  SceneCountdownController_WaitForInitialTileUpload /* phase $04 */
    .4byte  SceneCountdownController_DescendIntoArena /* phase $08 */
    .4byte  SceneCountdownController_HoldBeforeCountdown /* phase $0C */
    .4byte  SceneCountdownController_StartCountdownDisplay /* phase $10 */
    .4byte  SceneCountdownController_AnimateCountdownTile /* phase $14 */
    .4byte  SceneCountdownController_SpawnTimedEffects /* phase $18 */
    .4byte  SceneCountdownController_WaitForContinueInput /* phase $1C */
    .4byte  SceneCountdownController_LoadExitTileCommand /* phase $20 */
    .4byte  SceneCountdownController_WaitExitRetirementDelay /* phase $24 */
    .4byte  SceneCountdownController_ShowFirstCompletionBanner /* phase $28 */
    .4byte  SceneCountdownController_ShowSecondCompletionBanner /* phase $2C */
    .4byte  SceneCountdownController_WaitThenRepeatEffects /* phase $30 */

/*
 * Scene-event caller `$0444` installs this controller at `$C9E0` and
 * waits for its record to clear.  Phase `$00` consumes SceneEventFlags.7,
 * uploads the controller's tile bank, then advances only after the command
 * interpreter is idle.
 */
SceneCountdownController_WaitEventAndLoadTiles:
    tst.w  BannerMode.w
    bne.w  OrbitingRadialBank_Return
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.w  OrbitingRadialBank_Return
    tst.w  CommandInterpreterControl.w
    bne.w  OrbitingRadialBank_Return
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x170, recScreenY(a5)
    clr.w  recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    clr.b  SceneCountdownController_EventFlags(a5)
    clr.w  SceneCountdownPattern_Phase(a5)
    movea.l  #SceneCountdownController_InitialTileUploadCommand, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    rts

/* Opcode $0003 decodes the self-counted 16-tile controller stream to VRAM. */
SceneCountdownController_InitialTileUploadCommand:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SceneCountdownController_InitialTiles_VRAMD6A0
    .2byte  Countdown_TileUploadVram
    .2byte  CommandList_End

SceneCountdownController_WaitForInitialTileUpload:
    tst.w  CommandInterpreterControl.w
    bne.w  OrbitingRadialBank_Return
    move.l  #-0x10000, recMotionY(a5)
    movea.l  #OrbitingInitializer_Record06, a0
    moveq  #OrbitingInitStage_WithContact, d7
    bra.w  OrbitingInitializer_ApplyAndAdvance
SceneCountdownController_DescendIntoArena:
    cmpi.w  #0x100, recScreenY(a5)
    bpl.opt  SceneCountdownController_ContinueDescent
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #0x20, SceneCountdownController_EntryHoldTimer(a5)
    clr.l  recMotionY(a5)
SceneCountdownController_ContinueDescent:
    rts
SceneCountdownController_HoldBeforeCountdown:
    subq.w  #0x1, SceneCountdownController_EntryHoldTimer(a5)
    bpl.opt  SceneCountdownController_WaitEntryHoldTimer
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.l  #BannerText_Ready, BannerMessageListCursor.w
    move.w  #0x80, BannerTimer.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
SceneCountdownController_WaitEntryHoldTimer:
    rts
/* Phase $10 overwrites DE80 even if occupied. Glyph setup does not clear
 * the four BCD count-up bytes; phase 0 and +$4E are explicitly reset here. */
SceneCountdownController_StartCountdownDisplay:
    tst.w  BannerMode.w
    bne.opt  SceneCountdownController_WaitCountdownBanner
    bset  #SceneCountdownController_CountdownActiveFlag, SceneCountdownController_EventFlags(a5)
    move.w  #0xc8, recVitality(a5)
    move.w  #0x3e8, SceneCountdownController_UnconsumedCountSeed(a5)
    move.w  #0xea60, SceneCountdownPattern_SupportSpawnTimer(a5)
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.l  #BannerText_Go, BannerMessageListCursor.w
    move.w  #0x30, BannerTimer.w
    clr.w  BannerTimingMask.w
    move.w  #ObjectSelector_CountdownDisplay, recType(a6)
    clr.w  countdownDisplayLifecyclePhase(a6)
    clr.w  recRenderState(a6)
    move.w  #0xd8a0, countdownDisplayGlyphTileBase(a6)
    clr.w  countdownDisplayExpirationFlag(a6)
    move.w  #0xe0, countdownDisplayPositionX(a6)
    move.w  #0x9a, countdownDisplayPositionY(a6)
SceneCountdownController_WaitCountdownBanner:
    rts
SceneCountdownController_AnimateCountdownTile:
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x1, d0
    andi.w  #0x18, d0
    addq.w  #0x2, d0
    movea.l  #AppearanceScriptStep_SceneCountdownController_01, a0
    move.w  (a0, d0.w), SceneCountdownController_AnimatedTileFrame(a5)
    ori.w  #0x8000, SceneCountdownController_AnimatedTileFrame(a5)
    tst.b  LivingPlayerMask.w
    bne.w  SceneCountdownPattern_Update
    move.w  #CountdownDisplay_Phase_RefreshPeriodic, countdownDisplayLifecyclePhase(a6)
    rts
SceneCountdownController_SpawnTimedEffects:
    /* Attempt before decrement: seed $80 gives 129 calls, including expiry.
     * Repeat seed $FFFF still makes one attempt, then returns to the prompt. */
    jsr  TimedEffectRecord_SpawnNearCurrentRecord.l
    subq.w  #0x1, SceneCountdownController_ScriptedAppearanceSpawnTimer(a5)
    bpl.opt  SceneCountdownController_ContinueTimedEffects
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #CountdownDisplay_Phase_RefreshContinuous, countdownDisplayLifecyclePhase(a6)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.l  #BannerText_PushShotButton, BannerMessageListCursor.w
    move.w  #0x7fff, BannerTimer.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
SceneCountdownController_ContinueTimedEffects:
    jmp  RequestSoundCAEveryEighthFrame.l
SceneCountdownController_WaitForContinueInput:
    move.w  #0x7fff, BannerTimer.w
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_BBit, d0
    beq.opt  SceneCountdownController_AnimateContinuePrompt
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #BannerMode_BonusDisplay, BannerMode.w
    move.w  #0x40, BannerTimer.w
    clr.w  BannerBonusScoreTarget.w
    tst.w  countdownDisplayExpirationFlag(a6)
    bne.opt  SceneCountdownController_ShowCounterResultBanner
    move.l  #BannerText_TimerBonus, BannerMessageListCursor.w
    move.l  countdownDisplayCounterDigits(a6), BannerBonusPackedBcd.w
    rts
SceneCountdownController_ShowCounterResultBanner:
    move.l  #BannerText_SoulBonus, BannerMessageListCursor.w
    move.l  #Countdown_SoulBonusBcd, BannerBonusPackedBcd.w
    rts
SceneCountdownController_AnimateContinuePrompt:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x8, d0
    bne.opt  SceneCountdownController_ClearContinuePromptBlink
    move.w  #0xffff, BannerTimingMask.w
    rts
SceneCountdownController_ClearContinuePromptBlink:
    clr.w  BannerTimingMask.w
    rts
SceneCountdownController_LoadExitTileCommand:
    /* Unlike entry upload, this does not wait for command interpreter idle. */
    tst.w  BannerMode.w
    bne.opt  SceneCountdownController_WaitExitBanner
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #0x40, SceneCountdownController_ExitTileRestoreTimer(a5)
    move.w  #RecControl_Retire, recRenderState(a6)
    movea.l  #SceneCountdownController_ExitTileRestoreCommand, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
SceneCountdownController_WaitExitBanner:
    rts

/* Opcode $0003 restores the Stage 14 object-tile stream at the same VRAM base. */
SceneCountdownController_ExitTileRestoreCommand:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  Spaceflight_OrbitingEncounter_TileSetA
    .2byte  Countdown_TileUploadVram
    .2byte  CommandList_End

SceneCountdownController_WaitExitRetirementDelay:
    /* 65 updates from seed $40; command completion is not tested. */
    subq.w  #0x1, SceneCountdownController_ExitTileRestoreTimer(a5)
    bpl.opt  SceneCountdownController_ContinueExitRestoreDelay
    move.w  #RecControl_Retire, recRenderState(a5)
SceneCountdownController_ContinueExitRestoreDelay:
    rts
SceneCountdownController_ShowFirstCompletionBanner:
    /* Timeout completion forcibly replaces DEE0. Motion/fractions survive. */
    tst.w  BannerMode.w
    bne.w  OrbitingRadialBank_Return
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.l  #BannerText_YouOpenThe, BannerMessageListCursor.w
    move.w  #0x100, BannerTimer.w
    move.w  #BannerTiming_Steady, BannerTimingMask.w
    clr.w  recRenderState(a5)
    clr.b  recCollisionMembership(a5)
    movea.w  #ObjectPoolDE80Start+ObjectRecordSize, a0
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0, CompletionAppearance_AppearanceScript(a0)
    clr.w  CompletionAppearance_AppearancePhase(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.b  #0xca, d0
    jmp  SoundCommandQueue_Enqueue.l
SceneCountdownController_ShowSecondCompletionBanner:
    tst.w  BannerMode.w
    bne.w  OrbitingRadialBank_Return
    addq.w  #0x4, SceneCountdownController_LifecyclePhase(a5)
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.l  #BannerText_ReprogrammedBy, BannerMessageListCursor.w
    move.w  #0xc0, BannerTimer.w
    move.w  #BannerTiming_Steady, BannerTimingMask.w
    move.b  #0xdf, d0
    jmp  SoundCommandQueue_Enqueue.l
SceneCountdownController_WaitThenRepeatEffects:
    tst.w  BannerMode.w
    bne.opt  SceneCountdownController_WaitRepeatBanner
    move.w  #SceneCountdownController_Phase_SpawnTimedEffects, SceneCountdownController_LifecyclePhase(a5)
    move.w  #0xffff, SceneCountdownController_RepeatEffectTimer(a5)
SceneCountdownController_WaitRepeatBanner:
    rts
