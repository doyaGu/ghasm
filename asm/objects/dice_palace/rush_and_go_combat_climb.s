/* MODULE OWNERSHIP */
/* @module dice_palace_rush_and_go_combat_climb $044E80 $045010 */
/* @region m68k_code rush_and_go_combat_climb_update $044E80 $044ECA */
/* @region pointer_table rush_and_go_combat_climb_lifecycle_phase_table $044ECA $044EDA */
/* @region m68k_code rush_and_go_combat_climb_init $044EDA $044FE0 */
/* @region structured_data rush_and_go_combat_climb_spawnx $044FE0 $045000 */
/* @region m68k_code rush_and_go_combat_climb_retire_challenge_records $045000 $045010 */
/* @external BannerText_TimeOut $03A42D */
/* @external BannerText_TimerBonus $03A438 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* @external DicePalaceChallenge_CreateCountdownTimer $045EC6 */
/* END MODULE OWNERSHIP */
/*
 * Rush-and-Go combat climb: rank-scaled melee row, goal/timeout policy,
 * bonus hold and board return. Early cleanup preserves the fixed countdown;
 * the shared return performs final retirement. The countdown constructor is
 * imported from color_barrier_maze.s because of ROM placement, not maze state.
 */

    .section .rom.dice_palace_rush_and_go_combat_climb,"ax",@progbits

    .global DicePalaceRushAndGoCombatClimb_Update

    .extern BannerText_TimeOut
    .extern BannerText_TimerBonus
    .extern FindFreeRecord_D400
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern DicePalaceEncounter_ReturnToBoard
    .extern DicePalaceChallenge_CreateCountdownTimer

#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/countdown_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/sound/sound_control.inc"

/*
 * @input A5.l combat-climb Rush-and-Go root at C980, from board phase $44
 * Nonzero active masks preempt invalid/disabled selections before dispatch,
 * suppressing the retained board-slot commit; zero masks continue. Both
 * success and timeout return normally with a preterminal slot.
 * @trash A0 A1 A2 D0 D1 D7
 * @preserve D2 D3 D4 D5 D6 A3 A4 A5 A6
 * @note CCR is not a public result; phase/rank/pointer domains are caller-owned.
 * @effect advances enemy-row, goal, timeout, bonus, or board-return state
 * @evidence Confirmed
 */
DicePalaceRushAndGoCombatClimb_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  RushAndGoCombatClimb_DispatchLifecyclePhase
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  RushAndGoCombatClimb_CheckPlayer1Active
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  RushAndGoCombatClimb_ReturnIfActivePlayerInvalid
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  RushAndGoCombatClimb_DispatchLifecyclePhase
    bra.opt  RushAndGoCombatClimb_ReturnIfActivePlayerInvalid
RushAndGoCombatClimb_CheckPlayer1Active:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  RushAndGoCombatClimb_DispatchLifecyclePhase
RushAndGoCombatClimb_ReturnIfActivePlayerInvalid:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
RushAndGoCombatClimb_DispatchLifecyclePhase:
    movea.w  rushAndGoCombatClimbState(a5), a0
    movea.l  RushAndGoCombatClimb_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

RushAndGoCombatClimb_LifecyclePhaseTable:
    .4byte  RushAndGoCombatClimb_Initialize /* phase $00 */
    .4byte  RushAndGoCombatClimb_MonitorGoalOrTimeout /* phase $04 */
    .4byte  RushAndGoCombatClimb_WaitForTimerBonus /* phase $08 */
    .4byte  RushAndGoCombatClimb_WaitAfterTimeout /* phase $0C */

RushAndGoCombatClimb_Initialize:
    addq.w  #DicePalace_PhaseStep, rushAndGoCombatClimbState(a5)
    move.w  #0x0, (SceneWorkspace8000+0x80).w /* @numeric: cleared encounter scratch; consumer unknown */
    bsr.w  RushAndGoCombatClimb_SpawnEnemyRow
    jmp  DicePalaceChallenge_CreateCountdownTimer.l
RushAndGoCombatClimb_MonitorGoalOrTimeout:
    tst.w  DicePalaceCountdownExpired.w
    beq.opt  RushAndGoCombatClimb_CheckGoal
    bsr.w  RushAndGoCombatClimb_RetireChallengeRecords
    move.w  #RushAndGoClimbPhase_TimeoutReturn, rushAndGoCombatClimbState(a5)
    move.w  #0x40, rushAndGoCombatClimbTimeoutReturnTimer(a5)
    move.l  #BannerText_TimeOut, BannerMessageListCursor.w
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #BannerTiming_Blink, BannerTimingMask.w
    move.w  #0x100, BannerTimer.w
    rts
RushAndGoCombatClimb_CheckGoal:
    movea.w  DicePalaceActivePlayerRecord.w, a0
    cmpi.w  #0x110, recScreenY(a0)
    bne.opt  RushAndGoCombatClimb_Continue
    cmpi.w  #0x178, recScreenX(a0)
    bpl.opt  RushAndGoCombatClimb_Continue
    cmpi.w  #0x158, recScreenX(a0)
    bmi.opt  RushAndGoCombatClimb_Continue
    bsr.w  RushAndGoCombatClimb_RetireChallengeRecords
    addq.w  #DicePalace_PhaseStep, rushAndGoCombatClimbState(a5)
    move.w  #BannerMode_BonusBegin, BannerMode.w
    move.l  #BannerText_TimerBonus, BannerMessageListCursor.w
    movea.w  #DicePalaceCountdownRecord, a0
    move.w  #CountdownDisplay_Phase_RefreshPeriodic, countdownDisplayLifecyclePhase(a0)
    move.w  countdownDisplayCounterDigits(a0), d0
    swap  d0
    move.w  countdownDisplaySecondsAndHundredthsBcd(a0), d0
    move.l  d0, BannerBonusPackedBcd.w
    move.w  DicePalaceActivePlayerRecord.w, BannerBonusScoreTarget.w
    move.b  #Song_PalaceChallengeClear, d0
    jmp  SoundCommandQueue_Enqueue.l
RushAndGoCombatClimb_Continue:
    rts
RushAndGoCombatClimb_WaitForTimerBonus:
    tst.w  BannerMode.w
    bne.opt  RushAndGoCombatClimb_WaitForBanner
    jsr  DicePalaceEncounter_ReturnToBoard.l
RushAndGoCombatClimb_WaitForBanner:
    rts
RushAndGoCombatClimb_WaitAfterTimeout:
    subq.w  #0x1, rushAndGoCombatClimbTimeoutReturnTimer(a5)
    bpl.opt  RushAndGoCombatClimb_WaitForTimeoutReturn
    jsr  DicePalaceEncounter_ReturnToBoard.l
RushAndGoCombatClimb_WaitForTimeoutReturn:
    rts
/*
 * Placement $40 selects the melee-grab reaction profile. RunningRank is an even
 * offset $00..$0E: request one through eight D400 records, retaining a successful
 * prefix on exhaustion. Only selector, integer X/Y and parameter are assigned.
 */
RushAndGoCombatClimb_SpawnEnemyRow:
    moveq  #0, d1
    movea.l  #RushAndGoCombatClimb_EnemyX, a1
    movea.l  #RushAndGoCombatClimb_EnemyVariant, a2
    move.w  RunningRank.w, d7
    asr.w  #0x1, d7
RushAndGoCombatClimb_EnemyRowLoop:
    jsr  FindFreeRecord_D400.l
    bne.opt  RushAndGoCombatClimb_EnemyRowDone
    move.w  #ObjectSelector_MeleeGrabEnemy, recType(a0)
    move.w  (a1, d1.w), recScreenX(a0)
    move.w  #0x140, recScreenY(a0)
    move.w  (a2, d1.w), recObjectParameter(a0)
    addq.w  #0x2, d1
    dbra  d7, RushAndGoCombatClimb_EnemyRowLoop
RushAndGoCombatClimb_EnemyRowDone:
    rts

RushAndGoCombatClimb_EnemyX:
    .2byte  0x0100,0x0140,0x0160,0x0180,0x00F0,0x0100,0x0140,0x0140
RushAndGoCombatClimb_EnemyVariant:
    .2byte  0x0040,0x0040,0x0040,0x0040,0x0040,0x0040,0x0040,0x0040

/*
 * Keep zero slots and the DE80 countdown until bonus/timeout finishes. Sweep
 * C9E0..E000, A800 and C800..C920; C980 stays outside for board conversion.
 */
RushAndGoCombatClimb_RetireChallengeRecords:
    movea.w  #FixedRecordC9E0, a0
    move.w  #ObjectSelector_CountdownTimer, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jmp  RetireNonmatchingRecordsInAllPools.l
