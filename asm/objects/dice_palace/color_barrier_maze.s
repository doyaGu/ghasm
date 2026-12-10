/* MODULE OWNERSHIP */
/* @module dice_palace_color_barrier_maze $045D18 $0461D2 */
/* @region m68k_code color_barrier_maze_update $045D18 $045D62 */
/* @region pointer_table color_barrier_maze_lifecycle_phase_table $045D62 $045D7E */
/* @region m68k_code color_barrier_maze_initialize $045D7E $045DAA */
/* @region m68k_code color_barrier_maze_monitor $045DAA $045DE0 */
/* @region m68k_code color_barrier_maze_check_goal_and_phase $045DE0 $045DFA */
/* @region m68k_code color_barrier_maze_erase_applied_barrier $045DFA $045E0E */
/* @region m68k_code color_barrier_maze_apply_requested_barrier $045E0E $045E1C */
/* @region m68k_code color_barrier_maze_wait_for_timer_bonus $045E1C $045E34 */
/* @region m68k_code color_barrier_maze_wait_for_banner $045E34 $045E36 */
/* @region m68k_code color_barrier_maze_wait_after_timeout $045E36 $045E4E */
/* @region m68k_code color_barrier_maze_wait_for_timeout_return $045E4E $045E50 */
/* @region m68k_code color_barrier_maze_check_goal_region $045E50 $045EC2 */
/* @region m68k_code color_barrier_maze_goal_miss $045EC2 $045EC6 */
/* @region m68k_code dice_palace_challenge_create_countdown_timer $045EC6 $045EF4 */
/* @region m68k_code color_barrier_maze_build_switch_grid $045EF4 $045F5A */
/* @region structured_data color_barrier_maze_objectx $045F5A $045F7C */
/* @region structured_data color_barrier_maze_objecty $045F7C $045F9E */
/* @region m68k_code color_barrier_maze_update_palette $045F9E $045FB6 */
/* @region m68k_code color_barrier_maze_queue_applied_barrier_tiles $045FB6 $046028 */
/* @region structured_data color_barrier_maze_palettewords $046028 $046030 */
/* @region structured_data color_barrier_maze_tilesources $046030 $046050 */
/* @region pointer_table color_barrier_maze_tileslotruns $046050 $046060 */
/* @region structured_data color_barrier_maze_tileslotrun0 $046060 $04606A */
/* @region structured_data color_barrier_maze_tileslotrun1 $04606A $046078 */
/* @region structured_data color_barrier_maze_tileslotrun2 $046078 $046086 */
/* @region structured_data color_barrier_maze_tileslotrun3 $046086 $046094 */
/* @region m68k_code color_barrier_switch_update $046094 $0460CC */
/* @region m68k_code color_maze_bouncing_orb_update $0460CC $0461CA */
/* @region structured_data color_maze_bouncing_orb_animationbyframe $0461CA $0461D2 */
/* @external BannerText_TimeOut $03A42D */
/* @external BannerText_TimerBonus $03A438 */
/* @external MapCollision_QueryPoint $00B95A */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* END MODULE OWNERSHIP */
/*
 * Color Barrier Maze root, grid construction, barrier policy, switches and
 * bouncing orbs. Shared request/applied/cooldown/retirement words connect the
 * root to its children; normal return restores weapon mode, abort does not.
 * The physically resident countdown constructor is also called by combat
 * climb. It installs fixed DE80 fields without clearing phase or motion.
 */

    .section .rom.dice_palace_color_barrier_maze,"ax",@progbits

    .global DicePalaceColorBarrierMaze_Update
    .global DicePalaceChallenge_CreateCountdownTimer
    .global ColorMazeBouncingOrb_TileAttributesByOrientation
    .global DicePalaceColorBarrierSwitch_Update
    .global DicePalaceColorMazeBouncingOrb_Update

    .extern BannerText_TimeOut
    .extern BannerText_TimerBonus
    .extern MapCollision_QueryPoint
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard
    .extern VdpDmaQueue_Append4x4BlockWithShadow

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/sound/sound_control.inc"

/*
 * @input A5.l Color Barrier Maze root at C980, from board phase $44
 * Nonzero active masks preempt invalid/disabled selections before dispatch,
 * suppressing commit; zero masks continue. Success/timeout commit a preterminal
 * slot, then restore player weapon mode from the retained root. Abort does not
 * run that restoration; the common conversion must leave the saved field intact.
 * @trash A0 A1 A2 A3 D0 D1 D5 D6 D7
 * @preserve D2 D3 D4 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect advances maze construction, phase installation, goal, timeout, or board return
 * @evidence Confirmed
 */
DicePalaceColorBarrierMaze_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  ColorBarrierMaze_DispatchLifecyclePhase
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  ColorBarrierMaze_CheckPlayer1Active
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  ColorBarrierMaze_ReturnIfActivePlayerInvalid
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  ColorBarrierMaze_DispatchLifecyclePhase
    bra.opt  ColorBarrierMaze_ReturnIfActivePlayerInvalid
ColorBarrierMaze_CheckPlayer1Active:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  ColorBarrierMaze_DispatchLifecyclePhase
ColorBarrierMaze_ReturnIfActivePlayerInvalid:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
ColorBarrierMaze_DispatchLifecyclePhase:
    movea.w  colorBarrierMazeLifecyclePhase(a5), a0
    movea.l  ColorBarrierMaze_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

ColorBarrierMaze_LifecyclePhaseTable:
    .4byte  ColorBarrierMaze_Initialize /* phase $00 */
    .4byte  ColorBarrierMaze_MonitorSwitchesGoalOrTimeout /* phase $04 */
    .4byte  ColorBarrierMaze_EraseAppliedBarrierTiles /* phase $08 */
    .4byte  ColorBarrierMaze_ApplyRequestedBarrier /* phase $0C */
    .4byte  ColorBarrierMaze_WaitForTimerBonus /* phase $10 */
    .4byte  ColorBarrierMaze_WaitForTimerBonus /* phase $14, alias */
    .4byte  ColorBarrierMaze_WaitAfterTimeout /* phase $18 */

ColorBarrierMaze_Initialize:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  playerWeaponSelectionMode(a0), colorBarrierMazeSavedWeaponSelectionMode(a5)
    move.w  #0x0, playerWeaponSelectionMode(a0)
    addq.w  #DicePalace_PhaseStep, colorBarrierMazeLifecyclePhase(a5)
    move.w  #ColorBarrierMaze_UninstalledPhase, DicePalaceBarrierRequestedPhase.w
    move.w  #ColorBarrierMaze_UninstalledPhase, DicePalaceBarrierAppliedPhase.w
    clr.w  DicePalaceBarrierSwitchCooldown.w
    bsr.w  DicePalaceChallenge_CreateCountdownTimer
    bra.w  ColorBarrierMaze_BuildSwitchGrid
ColorBarrierMaze_MonitorSwitchesGoalOrTimeout:
    move.w  DicePalaceCountdownExpired.w, d0
    beq.opt  ColorBarrierMaze_CheckGoalAndPhase
    move.w  #0x4, DicePalaceEncounterRetirementGate.w
    move.w  #ColorBarrierMazePhase_TimeoutReturn, colorBarrierMazeLifecyclePhase(a5)
    move.w  #0x40, colorBarrierMazeTimeoutReturnDelay(a5)
    move.l  #BannerText_TimeOut, BannerMessageListCursor.w
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    move.w  #0x100, BannerTimer.w
    rts
ColorBarrierMaze_CheckGoalAndPhase:
    bsr.opt  ColorBarrierMaze_CheckGoalRegion
    bne.opt  ColorBarrierMaze_ContinueMonitor
    move.w  DicePalaceBarrierRequestedPhase.w, d0
    cmp.w  DicePalaceBarrierAppliedPhase.w, d0
    beq.opt  ColorBarrierMaze_ContinueMonitor
    addq.w  #DicePalace_PhaseStep, colorBarrierMazeLifecyclePhase(a5)
ColorBarrierMaze_ContinueMonitor:
    rts
ColorBarrierMaze_EraseAppliedBarrierTiles:
    cmpi.w  #ColorBarrierMaze_UninstalledPhase, DicePalaceBarrierAppliedPhase.w
    beq.opt  ColorBarrierMaze_EraseComplete
    bsr.w  ColorBarrierMaze_QueueAppliedBarrierTiles
ColorBarrierMaze_EraseComplete:
    addq.w  #DicePalace_PhaseStep, colorBarrierMazeLifecyclePhase(a5)
    rts
ColorBarrierMaze_ApplyRequestedBarrier:
    move.w  #ColorBarrierMazePhase_Monitor, colorBarrierMazeLifecyclePhase(a5)
    bsr.w  ColorBarrierMaze_UpdatePalette
    bra.w  ColorBarrierMaze_BeginRequestedBarrierTileQueue
ColorBarrierMaze_WaitForTimerBonus:
    tst.w  BannerMode.w
    bne.opt  ColorBarrierMaze_WaitForBanner
    jsr  DicePalaceEncounter_ReturnToBoard.l
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  colorBarrierMazeSavedWeaponSelectionMode(a5), playerWeaponSelectionMode(a0)
ColorBarrierMaze_WaitForBanner:
    rts
ColorBarrierMaze_WaitAfterTimeout:
    subq.w  #0x1, colorBarrierMazeTimeoutReturnDelay(a5)
    bpl.opt  ColorBarrierMaze_WaitForTimeoutReturn
    jsr  DicePalaceEncounter_ReturnToBoard.l
    movea.w  DicePalaceActivePlayerRecord.w, a0
    move.w  colorBarrierMazeSavedWeaponSelectionMode(a5), playerWeaponSelectionMode(a0)
ColorBarrierMaze_WaitForTimeoutReturn:
    rts
/*
 * @input A5.l maze root; selected player's bounded screen coordinates
 * @trash A0 D0
 * @preserve D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @output D0=1/Z=0 at X [180,1A0), Y [B6,BA); otherwise D0=0/Z=1
 * @effect goal posts sound/bonus and retirement gate, stops countdown at phase 8
 * @evidence Confirmed
 */
ColorBarrierMaze_CheckGoalRegion:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    cmpi.w  #0x180, recScreenX(a0)
    bmi.opt  ColorBarrierMaze_GoalMiss
    cmpi.w  #0x1a0, recScreenX(a0)
    bpl.opt  ColorBarrierMaze_GoalMiss
    cmpi.w  #0xb6, recScreenY(a0)
    bmi.opt  ColorBarrierMaze_GoalMiss
    cmpi.w  #0xba, recScreenY(a0)
    bpl.opt  ColorBarrierMaze_GoalMiss
    move.b  #Song_PalaceChallengeClear, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #0x4, DicePalaceEncounterRetirementGate.w
    move.w  #ColorBarrierMazePhase_TimerBonus, colorBarrierMazeLifecyclePhase(a5)
    move.w  #0x8, DicePalaceCountdownRecord+countdownDisplayLifecyclePhase
    move.w  #BannerMode_BonusBegin, BannerMode.w
    move.l  #BannerText_TimerBonus, BannerMessageListCursor.w
    movea.w  #DicePalaceCountdownRecord, a0
    move.w  countdownDisplayCounterDigits(a0), d0
    swap  d0
    move.w  countdownDisplaySecondsAndHundredthsBcd(a0), d0
    move.l  d0, BannerBonusPackedBcd.w
    move.w  DicePalaceActivePlayerRecord.w, BannerBonusScoreTarget.w
    moveq  #1, d0
    rts
ColorBarrierMaze_GoalMiss:
    moveq  #0, d0
    rts
/*
 * @input cleaned fixed DE80 storage; no record pointer required
 * @trash A0
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect installs countdown glyph base $400, BCD 01:00.00, expiry zero and
 * integer draw position (F0,A8); phase, motion and other fields are retained
 * @note CCR is not a result; the constructor does not reset phase
 * @evidence Confirmed
 */
DicePalaceChallenge_CreateCountdownTimer:
    movea.w  #DicePalaceCountdownRecord, a0
    move.w  #ObjectSelector_CountdownTimer, recType(a0)
    move.w  #0x400, countdownDisplayGlyphTileBase(a0)
    move.w  #0x1, countdownDisplayCounterDigits(a0)
    move.w  #0x0, countdownDisplaySecondsAndHundredthsBcd(a0)
    move.w  #0x0, countdownDisplayExpirationFlag(a0)
    move.w  #0xf0, countdownDisplayPositionX(a0)
    move.w  #0xa8, countdownDisplayPositionY(a0)
    rts
ColorBarrierMaze_BuildSwitchGrid:
    movea.w  #FixedRecordC9E0, a0
    movea.l  #ColorBarrierMaze_SwitchGridXBySlot, a1
    movea.l  #ColorBarrierMaze_SwitchGridYBySlot, a2
    moveq  #0, d1
    move.w  #ColorBarrierMaze_SwitchCount-1, d7
ColorBarrierMaze_InitializeSwitchRecordLoop:
    move.w  #ObjectSelector_DicePalaceColorBarrierSwitch, recType(a0)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-24, 24, -16, 16), recPrimaryBoundsLocalTop(a0)
    move.w  (a1, d1.w), recScreenX(a0)
    move.w  (a2, d1.w), recScreenY(a0)
    addq.w  #0x2, d1
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, ColorBarrierMaze_InitializeSwitchRecordLoop
    move.w  DifficultySetting.w, d7
    beq.opt  ColorBarrierMaze_NoBouncingOrbs
    asr.w  #0x1, d7
    subq.w  #0x1, d7
ColorBarrierMaze_InitializeBouncingOrbRecordLoop:
    move.w  #ObjectSelector_DicePalaceColorMazeBouncingOrb, recType(a0)
    move.w  (a1, d1.w), recScreenX(a0)
    move.w  (a2, d1.w), recScreenY(a0)
    addq.w  #0x2, d1
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, ColorBarrierMaze_InitializeBouncingOrbRecordLoop
ColorBarrierMaze_NoBouncingOrbs:
    rts

ColorBarrierMaze_SwitchGridXBySlot:
    .2byte  0x0090,0x00D0,0x0110,0x0150,0x0090,0x00D0,0x0110,0x0150
    .2byte  0x0190,0x0090,0x00D0,0x0110,0x0150,0x0190,0x0110,0x0150
    .2byte  0x0190
ColorBarrierMaze_SwitchGridYBySlot:
    .2byte  0x00A8,0x00A8,0x00A8,0x00A8,0x00E8,0x00E8,0x00E8,0x00E8
    .2byte  0x00E8,0x0128,0x0128,0x0128,0x0128,0x0128,0x0128,0x0128
    .2byte  0x0128

/*
 * Write palette line 1 color 14 in both current and target buffers.
 */
ColorBarrierMaze_UpdatePalette:
    movea.l  #ColorBarrierMaze_PaletteWords, a0
    move.w  DicePalaceBarrierRequestedPhase.w, d0
    move.w  (a0, d0.w), ColorBarrierMaze_CurrentBarrierColor.w
    move.w  (a0, d0.w), ColorBarrierMaze_TargetBarrierColor.w
    rts
/*
 * @input applied barrier phase is an even offset 0/2/4/6 (not sentinel 8)
 * @trash A0 A3 D0 D1 D5 D6
 * @preserve D2 D3 D4 D7 A1 A2 A4 A5 A6
 * @effect restores old-phase map blocks via four/six 4x4 DMA submissions plus
 * collision-shadow writes; slot bit 0 selects the second source and is stripped
 * @note queue capacity and slot/source pointer bounds are preconditions
 * @evidence Confirmed
 */
ColorBarrierMaze_QueueAppliedBarrierTiles:
    move.w  DicePalaceBarrierAppliedPhase.w, d0
    asl.w  #0x1, d0
    movea.l  #ColorBarrierMaze_TileSlotRuns, a3
    movea.l  (a3, d0.w), a3
    asl.w  #0x1, d0
    movea.l  #ColorBarrierMaze_TileSources, a0
    move.l  (a0, d0.w), d5
    addq.w  #0x4, d0
    move.l  (a0, d0.w), d6
    bra.opt  ColorBarrierMaze_QueueNextBarrierTile
/*
 * Live requested phase must be 0/2/4/6. Sentinel 8 is not a table entry.
 * Applying always uses the same barrier pair, not the restoration table.
 */
ColorBarrierMaze_BeginRequestedBarrierTileQueue:
    move.w  DicePalaceBarrierRequestedPhase.w, d0
    asl.w  #0x1, d0
    movea.l  #ColorBarrierMaze_TileSlotRuns, a3
    movea.l  (a3, d0.w), a3
    move.l  #ColorBarrierMaze_BarrierFirst, d5
    move.l  #ColorBarrierMaze_BarrierSecond, d6
    move.w  DicePalaceBarrierRequestedPhase.w, DicePalaceBarrierAppliedPhase.w
ColorBarrierMaze_QueueNextBarrierTile:
    move.w  (a3)+, d1
    cmpi.w  #ColorBarrierMaze_SlotEnd, d1
    beq.opt  ColorBarrierMaze_FinishBarrierTileQueue
    btst  #ColorBarrierMaze_SlotSecondSourceBit, d1
    beq.opt  ColorBarrierMaze_UseFirstTileSource
    bclr  #ColorBarrierMaze_SlotSecondSourceBit, d1
    move.l  d6, d0
    bra.opt  ColorBarrierMaze_AppendBarrierTileBlock
ColorBarrierMaze_UseFirstTileSource:
    move.l  d5, d0
ColorBarrierMaze_AppendBarrierTileBlock:
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    bra.opt  ColorBarrierMaze_QueueNextBarrierTile
ColorBarrierMaze_FinishBarrierTileQueue:
    rts

/*
 * Indexed by $FFFFCA2A.
 */
ColorBarrierMaze_PaletteWords:
    .2byte  0x002E,0x02A0,0x0E80,0x00AE
/*
 * Indexed by $FFFFCA28 scaled by four.
 */
ColorBarrierMaze_TileSources:
    .4byte  ColorBarrierMaze_RestorePhase0First
    .4byte  ColorBarrierMaze_RestorePhase0Second
    .4byte  ColorBarrierMaze_RestorePhase1First
    .4byte  ColorBarrierMaze_RestorePhase1Second
    .4byte  ColorBarrierMaze_RestorePhase2First
    .4byte  ColorBarrierMaze_RestorePhase2Second
    .4byte  ColorBarrierMaze_RestorePhase3First
    .4byte  ColorBarrierMaze_RestorePhase3Second
/*
 * Indexed by $FFFFCA28 doubled.
 */
ColorBarrierMaze_TileSlotRuns:
    .4byte  ColorBarrierMaze_TileSlotRun0
    .4byte  ColorBarrierMaze_TileSlotRun1
    .4byte  ColorBarrierMaze_TileSlotRun2
    .4byte  ColorBarrierMaze_TileSlotRun3
ColorBarrierMaze_TileSlotRun0:
    .2byte  0xC219,0xC609,0xC239,0xC820,0xFFFF
ColorBarrierMaze_TileSlotRun1:
    .2byte  0xC229,0xC420,0xC209,0xCA09,0xC430,0xC830,0xFFFF
ColorBarrierMaze_TileSlotRun2:
    .2byte  0xC410,0xC800,0xC810,0xC619,0xCA29,0xC639,0xFFFF
ColorBarrierMaze_TileSlotRun3:
    .2byte  0xC400,0xC440,0xC840,0xCA39,0xCA19,0xC629,0xFFFF

/*
 * @input A5.l maze switch; cooldown and requested phase shared by 14 slots
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect nonnegative cooldown decrements and clears membership; once negative,
 * a damage-pass-2 hit advances (requested+2)&6 and reloads $80
 * @note no hit-marker clear or retirement-gate poll; slot order affects rearming
 * @evidence Confirmed
 */
DicePalaceColorBarrierSwitch_Update:
    tst.w  DicePalaceBarrierSwitchCooldown.w
    bmi.opt  DicePalaceColorBarrierSwitch_Update_CheckDamageHit
    subq.w  #0x1, DicePalaceBarrierSwitchCooldown.w
    clr.b  recCollisionMembership(a5)
    rts
DicePalaceColorBarrierSwitch_Update_CheckDamageHit:
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  DicePalaceColorBarrierSwitch_Update_FrameDone
    addq.w  #0x2, DicePalaceBarrierRequestedPhase.w
    andi.w  #0x6, DicePalaceBarrierRequestedPhase.w
    clr.b  recCollisionMembership(a5)
    move.w  #0x80, DicePalaceBarrierSwitchCooldown.w
DicePalaceColorBarrierSwitch_Update_FrameDone:
    rts
/*
 * @input A5.l maze orb; gate<0 permits initialization/update
 * @trash A0 D0 D1 D2
 * @preserve D3 D4 D5 D6 D7 A1 A2 A3 A4 A5 A6
 * @effect gate>=0 retires before construction. Probe left/right/top/bottom in
 * order; later probes can replace earlier motion assignments, without snapping.
 * @note speed +/-$E000 is 7/8 pixel; constructor retains position fractions
 * @evidence Confirmed
 */
DicePalaceColorMazeBouncingOrb_Update:
    tst.w  DicePalaceEncounterRetirementGate.w
    bmi.opt  DicePalaceColorMazeBouncingOrb_Update_InitializeIfNeeded
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
DicePalaceColorMazeBouncingOrb_Update_InitializeIfNeeded:
    tst.w  colorMazeBouncingOrbLifecyclePhase(a5)
    bne.opt  DicePalaceColorMazeBouncingOrb_Update_AnimateAndCollide
    addq.w  #ColorMazeBouncingOrbLifecyclePhase_Active, colorMazeBouncingOrbLifecyclePhase(a5)
    move.w  #RecControl_RenderEnabled+RecControl_ApplyMotionX+RecControl_ApplyMotionY+RecControl_CullOutsideExtendedBounds, recRenderState(a5)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a5)
    move.w  #0x2, recDamage(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    move.l  #ColorMazeOrb_Speed, recMotionX(a5)
    move.l  #ColorMazeOrb_Speed, recMotionY(a5)
DicePalaceColorMazeBouncingOrb_Update_AnimateAndCollide:
    movea.l  #ColorMazeBouncingOrb_TileAttributesByOrientation, a0
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x1, d0
    andi.w  #ColorMazeOrb_AnimationByteOffsetMask, d0
    move.w  (a0, d0.w), recTileAttributes(a5)
    cmpi.w  #ColorMazeOrb_LeftLimit, recScreenX(a5)
    bmi.opt  DicePalaceColorMazeBouncingOrb_Update_BounceRightward
    move.w  recScreenX(a5), d0
    subq.w  #ColorMazeOrb_ProbeRadius, d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    cmpi.w  #ColorMazeCollision_LeftWallCode, d2
    bne.opt  DicePalaceColorMazeBouncingOrb_Update_CheckRightBoundary
DicePalaceColorMazeBouncingOrb_Update_BounceRightward:
    move.l  #ColorMazeOrb_Speed, recMotionX(a5)
DicePalaceColorMazeBouncingOrb_Update_CheckRightBoundary:
    move.w  recScreenX(a5), d0
    addq.w  #ColorMazeOrb_ProbeRadius, d0
    move.w  recScreenY(a5), d1
    jsr  MapCollision_QueryPoint.l
    cmpi.w  #ColorMazeCollision_RightWallCode, d2
    bne.opt  DicePalaceColorMazeBouncingOrb_Update_CheckTopBoundary
    move.l  #-ColorMazeOrb_Speed, recMotionX(a5)
DicePalaceColorMazeBouncingOrb_Update_CheckTopBoundary:
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    subq.w  #ColorMazeOrb_ProbeRadius, d1
    jsr  MapCollision_QueryPoint.l
    cmpi.w  #ColorMazeCollision_TopWallCode, d2
    bne.opt  DicePalaceColorMazeBouncingOrb_Update_CheckBottomBoundary
    move.l  #ColorMazeOrb_Speed, recMotionY(a5)
DicePalaceColorMazeBouncingOrb_Update_CheckBottomBoundary:
    cmpi.w  #ColorMazeOrb_BottomLimit, recScreenY(a5)
    bpl.opt  DicePalaceColorMazeBouncingOrb_Update_BounceUpward
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addq.w  #ColorMazeOrb_ProbeRadius, d1
    jsr  MapCollision_QueryPoint.l
    cmpi.w  #ColorMazeCollision_BottomWallCode, d2
    bne.opt  DicePalaceColorMazeBouncingOrb_Update_FrameDone
DicePalaceColorMazeBouncingOrb_Update_BounceUpward:
    move.l  #-ColorMazeOrb_Speed, recMotionY(a5)
DicePalaceColorMazeBouncingOrb_Update_FrameDone:
    rts

/*
 * (SceneFrameCounter >> 1) & 6 selects four orientations of tile $546.
 * Each orientation lasts four ticks; the complete cycle takes sixteen.
 */
ColorMazeBouncingOrb_TileAttributesByOrientation:
    .2byte  0xC546,0xCD46,0xDD46,0xD546
