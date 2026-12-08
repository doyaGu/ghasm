/*
 * Dice Palace overlay for scene scratch RAM and controller-private fields.
 *
 * The addresses at $FFFF801C-$FFFF8052 and $FFFF9800 are reused by unrelated
 * scenes. Keep their Dice Palace meanings here rather than pretending they are
 * global engine variables.
 */

    .ifndef GUNSTAR_GNU_STAGES_DICE_PALACE_INC
    .set GUNSTAR_GNU_STAGES_DICE_PALACE_INC,1

    /* Scene dispatch stores phase*4; ASR.W #1 selects a WORD table slot. */
    .equ DicePalace_PhaseStep, 4
    .equ DicePalace_PrimaryStep_FirstGate, 0x00
    .equ DicePalace_PrimaryStep_FirstEvent, 0x04
    .equ DicePalace_PrimaryStep_SecondGate, 0x08
    .equ DicePalace_PrimaryStep_InteriorRegion, 0x0C
    .equ DicePalace_PrimaryStep_FadeOut, 0x10
    .equ DicePalace_PrimaryStep_FadeIn, 0x14
    .equ DicePalace_PrimaryStep_ClearWait, 0x18
    .equ DicePalace_PrimaryStep_Reserved, 0x1C
    .equ DicePalace_SecondaryStep_ApproachRows, 0x00
    .equ DicePalace_SecondaryStep_InteriorHold, 0x04
    .equ DicePalace_SecondaryStep_ReloadHold, 0x08
    .equ DicePalace_FirstGateX, 0x03800000
    .equ DicePalace_SecondGateX, 0x09C00000
    .equ DicePalace_InteriorRegionX, 0x180
    .equ DicePalace_InteriorRegionY, 0xE0
    .equ DicePalace_PlayerSpeedClamp, 0x70000
    .equ DicePalace_FadeOutStep, 0x0200
    .equ DicePalace_FadeInStep, -0x0200

    /* A9C0 belongs to the shared camera effect in other stages. Here any
       nonzero WORD releases the approach's manual Plane-B horizontal rows. */
    .equ DicePalace_InteriorScrollReady, -0x5640
    /* Reload writes 4. No maintained Dice Palace consumer is established;
       the stage-$08 short-row consumer is guarded away at stage offset $0C. */
    .equ DicePalace_AlternateEntryScratchWord, -0x5672
    .equ DicePalace_ApproachPlaneBHScrollRows, -0x1BFE
    .equ DicePalace_HScrollRowStride, 0x20

    /* Selector $0260 / routine-table slot $98 controller fields. */
    .equ dicePalaceBoardPhase, 0x04
    /* DicePalaceBoard_ControllerPhaseTable entries, by handler. */
    .equ DicePalaceBoard_Phase_InitializeBoard, 0x00
    .equ DicePalaceBoard_Phase_StartBoardScroll, 0x04
    .equ DicePalaceBoard_Phase_WaitForOpeningBanner, 0x08
    .equ DicePalaceBoard_Phase_WaitForDieRoll, 0x0C
    .equ DicePalaceBoard_Phase_ArmMarkerMovement, 0x10
    .equ DicePalaceBoard_Phase_WaitBeforeMovement, 0x14
    .equ DicePalaceBoard_Phase_MoveMarkerAndResolveLanding, 0x18
    .equ DicePalaceBoard_Phase_RestartTurnPrompt, 0x1C
    .equ DicePalaceBoard_Phase_ResumeBoardAfterEncounter, 0x20
    .equ DicePalaceBoard_Phase_BeginSpecialTileFade, 0x24
    .equ DicePalaceBoard_Phase_CommitBoardSlot, 0x28
    .equ DicePalaceBoard_Phase_MoveMarkerToTarget, 0x2C
    .equ DicePalaceBoard_Phase_FadeInBoard, 0x30
    .equ DicePalaceBoard_Phase_PrepareEncounterEntry, 0x34
    .equ DicePalaceBoard_Phase_FadeOutBoard, 0x38
    .equ DicePalaceBoard_Phase_LoadEncounterScene, 0x3C
    .equ DicePalaceBoard_Phase_WaitForEncounterStart, 0x40
    .equ DicePalaceBoard_Phase_FinishEncounterTransition, 0x44
    .equ DicePalaceBoard_Phase_PrepareBoardReturn, 0x48
    .equ dicePalaceState, dicePalaceBoardPhase
    .equ dicePalaceEncounterIndex, 0x06
    .equ dicePalaceBoardPhaseTimer, 0x48
    .equ dicePalaceStateTimer, dicePalaceBoardPhaseTimer
    .equ dicePalaceTransitionTimer, 0x4E

    /* Native board WORD: encounter 0..15 (initial departure cells use 31),
       commit/departure bits, nameplate selector bits 7..8, column and row.
       The last cell is also the copy sentinel; encounter 5 ends travel and
       selects Black Beat Stepper, whose exit requests stage clear, not commit.
       Ordinary board return may stamp only preterminal cells. The commit
       helper has no sentinel/length guard; forced callers must respect this.
       Rows are extracted with signed ASR.W, so rows 4..7 wrap above the origin. */
    .equ DicePalaceBoardEntry_EncounterMask, 0x001F
    .equ DicePalaceBoardEntry_CommitBit, 5
    .equ DicePalaceBoardEntry_DepartureBit, 6
    .equ DicePalaceBoardEntry_NameplateMask, 0x0180
    .equ DicePalaceBoardEntry_ColumnMask, 0x1E00
    .equ DicePalaceBoardEntry_RowMask, 0xE000
    .equ DicePalaceBoardEntry_FinalFight, 5
    .equ DicePalaceBoardEntry_CopySentinel, 0x6205

    /* Marker slots and turn rolls are even byte offsets. Rolls 0/2/4 mean
       one/two/three board steps. Sprite payload uses renderer-owned views.
       Flags bit 15 is ready; BTST #7 at +$4E reads its high byte. The full
       flag word is ORed into the published result; lower bits are retained. */
    .equ dicePalaceMarkerBoardSlot, 0x48
    /* Linked $057C lettering uses TimedRetireEffect_Update's countdown view. */
    .equ dicePalacePlayerLabelLifetime, 0x48
    .equ dicePalaceTurnPhase, 0x04
    /* DicePalaceTurnController_PhaseTable entries, by handler. */
    .equ DicePalaceTurnController_Phase_Prompt_Initialize, 0x00
    .equ DicePalaceTurnController_Phase_Prompt_Show, 0x04
    .equ DicePalaceTurnController_Phase_DieRoll_Launch, 0x08
    .equ DicePalaceTurnController_Phase_DieRoll_Animate, 0x0C
    .equ DicePalaceTurnController_Phase_PublishRoll, 0x10
    .equ DicePalaceTurnController_Phase_PlayerSelection_SelectActive, 0x14
    .equ dicePalaceTurnLinkedPlayerRecord, 0x42
    .equ dicePalaceTurnRoll, 0x48
    .equ dicePalaceTurnPromptDelay, 0x4C
    .equ dicePalaceTurnFlags, 0x4E
    .equ DicePalaceTurn_ReadyBit, 7 /* high byte; a ready throw drops its collision membership */
    .equ DicePalaceTurn_Ready, 0x8000

    /*
     * Black Beat Stepper controller fields. The two formation angles and the
     * script offset drive a sixteen-position loop; the attack lane is the
     * word-table offset (0, 2, 4, or 6) passed to the selected weapon object.
     */
    .equ blackBeatStepperState, 0x04
    .equ blackBeatStepperPackedAnimation, 0x08
    .equ blackBeatStepperAnimationCursor, 0x0C
    .equ blackBeatStepperPhaseTimer, 0x48
    .equ blackBeatStepperBreakupRecordCursor, 0x48
    .equ blackBeatStepperActiveAnchorRecord, 0x50
    .equ blackBeatStepperScriptOffset, 0x52
    .equ blackBeatStepperScriptOffsetLowByte, blackBeatStepperScriptOffset+1
    .equ BlackBeatStepperScript_ReverseAnchorsBit, 4  /* formation anchors in reverse order */
    .equ blackBeatStepperFormationAAngle, 0x54
    .equ blackBeatStepperFormationBAngle, 0x56
    .equ blackBeatStepperCompanionAnimation, 0x5A
    .equ blackBeatStepperAttackLane, 0x5C
    .equ blackBeatStepperEntryDelay, 0x5E

    /* Byte offsets into the root LONG dispatch table. Shared code retains
     * distinct state offsets for each defeat pass and the alternate script tail. */
    .equ BlackBeatStepperPhase_Stride, 4
    .equ BlackBeatStepperPhase_WaitForPalaceCompletionBanner, 0x0
    .equ BlackBeatStepperPhase_PrepareTwoPlayerEntry, 0x4
    .equ BlackBeatStepperPhase_FormationPhaseA_PrepareAnchorAAngleSweep, 0x8
    .equ BlackBeatStepperPhase_FormationPhaseA_WaitForScriptAdvance, 0xC
    .equ BlackBeatStepperPhase_FormationPhaseA_PrepareAnchorBAngleSweep, 0x10
    .equ BlackBeatStepperPhase_FormationPhaseA_SelectDirectScriptMovement, 0x14
    .equ BlackBeatStepperPhase_FormationPhaseA_CollapseFormationARadius, 0x18
    .equ BlackBeatStepperPhase_FormationPhaseA_ConvergeFormationAAngularStep, 0x1C
    .equ BlackBeatStepperPhase_FormationPhaseA_WaitForFormationPhaseAdvance, 0x20
    .equ BlackBeatStepperPhase_FormationPhaseA_InterpolateFormationBAnchorAndAngles, 0x24
    .equ BlackBeatStepperPhase_FormationPhaseA_SelectDirectScriptAfterAnchorInterpolation, 0x28
    .equ BlackBeatStepperPhase_FormationPhaseA_InterpolateFormationAAnchorAndAngles, 0x2C
    .equ BlackBeatStepperPhase_FormationPhaseA_AdvanceAfterCountdownAndUpdateQuadrants, 0x30
    .equ BlackBeatStepperPhase_FormationPhaseA_CollapseFormationBRadius, 0x34
    .equ BlackBeatStepperPhase_FormationPhaseA_RebuildFormationBRadiusAndSweep, 0x38
    .equ BlackBeatStepperPhase_FormationPhaseA_SelectDirectScriptAfterRetraction, 0x3C
    .equ BlackBeatStepperPhase_FormationPhaseB_PrepareAnchorAAngleSweep, 0x40
    .equ BlackBeatStepperPhase_FormationPhaseB_WaitForScriptAdvance, 0x44
    .equ BlackBeatStepperPhase_FormationPhaseB_PrepareAnchorBAngleSweep, 0x48
    .equ BlackBeatStepperPhase_FormationPhaseB_SelectDirectScriptMovement, 0x4C
    .equ BlackBeatStepperPhase_FormationPhaseB_CollapseFormationARadius, 0x50
    .equ BlackBeatStepperPhase_FormationPhaseB_RebuildFormationARadiusAndSweep, 0x54
    .equ BlackBeatStepperPhase_FormationPhaseB_WaitForFormationPhaseAdvance, 0x58
    .equ BlackBeatStepperPhase_FormationPhaseB_InterpolateFormationBAnchorAndAngles, 0x5C
    .equ BlackBeatStepperPhase_FormationPhaseB_SelectDirectScriptAfterAnchorInterpolation, 0x60
    .equ BlackBeatStepperPhase_FormationPhaseB_InterpolateFormationAAnchorAndAngles, 0x64
    .equ BlackBeatStepperPhase_FormationPhaseB_AdvanceAfterCountdownAndUpdateQuadrants, 0x68
    .equ BlackBeatStepperPhase_FormationPhaseB_CollapseFormationBRadius, 0x6C
    .equ BlackBeatStepperPhase_FormationPhaseB_RebuildFormationBRadiusAndSweep, 0x70
    .equ BlackBeatStepperPhase_FormationPhaseB_SelectDirectScriptAfterRetraction, 0x74
    .equ BlackBeatStepperPhase_FormationPhaseC_PrepareAnchorAAngleSweep, 0x78
    .equ BlackBeatStepperPhase_FormationPhaseC_WaitForScriptAdvance, 0x7C
    .equ BlackBeatStepperPhase_FormationPhaseC_PrepareAnchorBAngleSweep, 0x80
    .equ BlackBeatStepperPhase_FormationPhaseC_SelectDirectScriptMovement, 0x84
    .equ BlackBeatStepperPhase_FormationPhaseC_CollapseFormationARadius, 0x88
    .equ BlackBeatStepperPhase_FormationPhaseC_ConvergeFormationAAngularStep, 0x8C
    .equ BlackBeatStepperPhase_FormationPhaseC_WaitForFormationPhaseAdvance, 0x90
    .equ BlackBeatStepperPhase_FormationPhaseC_InterpolateFormationBAnchorAndAngles, 0x94
    .equ BlackBeatStepperPhase_FormationPhaseC_SelectDirectScriptAfterAnchorInterpolation, 0x98
    .equ BlackBeatStepperPhase_FormationPhaseC_InterpolateFormationAAnchorAndAngles, 0x9C
    .equ BlackBeatStepperPhase_FormationPhaseC_AdvanceAfterCountdownAndUpdateQuadrants, 0xA0
    .equ BlackBeatStepperPhase_FormationPhaseC_CollapseFormationBRadius, 0xA4
    .equ BlackBeatStepperPhase_FormationPhaseC_RebuildFormationBRadiusAndSweep, 0xA8
    .equ BlackBeatStepperPhase_FormationPhaseC_SelectDirectScriptAfterRetraction, 0xAC
    .equ BlackBeatStepperPhase_FormationPhaseD_PrepareAnchorAAngleSweep, 0xB0
    .equ BlackBeatStepperPhase_FormationPhaseD_WaitForScriptAdvance, 0xB4
    .equ BlackBeatStepperPhase_FormationPhaseD_PrepareAnchorBAngleSweep, 0xB8
    .equ BlackBeatStepperPhase_FormationPhaseD_SelectDirectScriptMovement, 0xBC
    .equ BlackBeatStepperPhase_FormationPhaseD_CollapseFormationARadius, 0xC0
    .equ BlackBeatStepperPhase_FormationPhaseD_RebuildFormationARadiusAndSweep, 0xC4
    .equ BlackBeatStepperPhase_FormationPhaseD_WaitForFormationPhaseAdvance, 0xC8
    .equ BlackBeatStepperPhase_FormationPhaseD_InterpolateFormationBAnchorAndAngles, 0xCC
    .equ BlackBeatStepperPhase_FormationPhaseD_SelectDirectScriptAfterAnchorInterpolation, 0xD0
    .equ BlackBeatStepperPhase_FormationPhaseD_InterpolateFormationAAnchorAndAngles, 0xD4
    .equ BlackBeatStepperPhase_FormationPhaseD_AdvanceAfterCountdownAndUpdateQuadrants, 0xD8
    .equ BlackBeatStepperPhase_FormationPhaseD_CollapseFormationBRadius, 0xDC
    .equ BlackBeatStepperPhase_FormationPhaseD_RebuildFormationBRadiusAndSweep, 0xE0
    .equ BlackBeatStepperPhase_FormationPhaseD_SelectDirectScriptAfterRetraction, 0xE4
    .equ BlackBeatStepperPhase_LaunchTransitionMarker, 0xE8
    .equ BlackBeatStepperPhase_WaitForTransitionMarker, 0xEC
    .equ BlackBeatStepperPhase_RunScriptedMovement, 0xF0
    .equ BlackBeatStepperPhase_RunScriptedMovement_StateF4, 0xF4
    .equ BlackBeatStepperPhase_BeginRedFireballAttack, 0xF8
    .equ BlackBeatStepperPhase_SpawnRedFireballs, 0xFC
    .equ BlackBeatStepperPhase_EndRedFireballAttack, 0x100
    .equ BlackBeatStepperPhase_BeginGreenCutterAttack, 0x104
    .equ BlackBeatStepperPhase_SpawnGreenCutters, 0x108
    .equ BlackBeatStepperPhase_EndGreenCutterAttack, 0x10C
    .equ BlackBeatStepperPhase_BeginYellowLaserAttack, 0x110
    .equ BlackBeatStepperPhase_EndYellowLaserAttack, 0x114
    .equ BlackBeatStepperPhase_BeginBlueCrackerAttack, 0x118
    .equ BlackBeatStepperPhase_EndBlueCrackerAttack, 0x11C
    .equ BlackBeatStepperPhase_BeginBossAnnouncementAfterDelay, 0x120
    .equ BlackBeatStepperPhase_WaitForBossAnnouncement, 0x124
    .equ BlackBeatStepperPhase_BeginArenaReveal, 0x128
    .equ BlackBeatStepperPhase_ContinueArenaReveal, 0x12C
    .equ BlackBeatStepperPhase_InitializeBattle, 0x130
    .equ BlackBeatStepperPhase_FinishBattleEntryPose, 0x134
    .equ BlackBeatStepperPhase_BeginAttackCycleAfterEntryDelay, 0x138
    .equ BlackBeatStepperPhase_BreakApartAfterDefeat, 0x13C
    .equ BlackBeatStepperPhase_WaitAfterDefeatBreakup, 0x140
    .equ BlackBeatStepperPhase_LaunchDefeatedBodyWithTrail, 0x144
    .equ BlackBeatStepperPhase_ReenterDefeatedBodyFromAbove, 0x148
    .equ BlackBeatStepperPhase_BounceAndAdvanceDefeatSequence, 0x14C
    .equ BlackBeatStepperPhase_BounceAndAdvanceDefeatSequence_State150, 0x150
    .equ BlackBeatStepperPhase_LandAndAdvanceDefeatSequence, 0x154
    .equ BlackBeatStepperPhase_WaitBeforeDetachedPartSequence, 0x158
    .equ BlackBeatStepperPhase_EmitSmokeBeforeDetachedPartLaunch, 0x15C
    .equ BlackBeatStepperPhase_EmitSmokeUntilDetachedPartLaunch, 0x160
    .equ BlackBeatStepperPhase_LaunchDetachedPart, 0x164
    .equ BlackBeatStepperPhase_WaitForDetachedPartLanding, 0x168
    .equ BlackBeatStepperPhase_WaitForContactThenRelaunch, 0x16C
    .equ BlackBeatStepperPhase_BounceAndAdvanceDefeatSequence_State170, 0x170
    .equ BlackBeatStepperPhase_LandAndAdvanceDefeatSequence_State174, 0x174
    .equ BlackBeatStepperPhase_WaitForContactOrArmDebrisDrop, 0x178
    .equ BlackBeatStepperPhase_WaitForContactOrReleaseStageClearDebris, 0x17C
    .equ BlackBeatStepperPhase_WaitForContactThenRelaunch_State180, 0x180
    .equ BlackBeatStepperPhase_BounceAndAdvanceDefeatSequence_State184, 0x184
    .equ BlackBeatStepperPhase_LandAndAdvanceDefeatSequence_State188, 0x188
    .equ BlackBeatStepperCompanionPhase_MappedFrames, 0
    .equ BlackBeatStepperCompanionPhase_HorizontalPair, 4
    .equ BlackBeatStepperCompanionPhase_VerticalPair, 8
    .equ BlackBeatStepperCompanionPhase_NarrowHorizontalPair, 12
    .equ BlackBeatStepperCompanionPhase_NarrowVerticalPair, 16
    .equ BlackBeatStepperCompanionPhase_TimedPose, 20
    .equ BlackBeatStepperCompanionPhase_DefeatFlicker, 24

    /* Native script LONG: half of even X/Y packed in the high
     * word; low word selects direct phase, weapon, sweep and lane/companion.
     * Lane is not a movement duration. No alignment or padding is inserted. */
    .equ BlackBeatStepperWeapon_RedFireball, 0
    .equ BlackBeatStepperWeapon_GreenCutter, 1
    .equ BlackBeatStepperWeapon_BlueCracker, 2
    .equ BlackBeatStepperWeapon_YellowLaser, 3
    .macro BlackBeatStepperStep x,y,movement,weapon,lane,sweep
        .if (\x)<0 || (\x)>510 || ((\x)&1) || (\y)<0 || (\y)>510 || ((\y)&1)
            .error "BlackBeatStepperStep position must be even and fit nine bits"
        .endif
        .if (\movement)<0 || (\movement)>0xFC || ((\movement)&3)
            .error "BlackBeatStepperStep direct phase must fit bits 2..7"
        .endif
        .if (\weapon)<0 || (\weapon)>3 || (\lane)<0 || (\lane)>3 || (\sweep)<0 || (\sweep)>1
            .error "BlackBeatStepperStep weapon/lane/sweep out of authored domain"
        .endif
        .4byte ((\x/2)<<24)+((\y/2)<<16)+(\lane<<12)+(\weapon<<9)+(\sweep<<8)+\movement
    .endm

    /* Private weapon-object views of the reused record tail. */
    .equ blackBeatStepperWeaponState, 0x04
    .equ blackBeatStepperWeaponLane, 0x48
    .equ blackBeatStepperWeaponLaneLowByte, blackBeatStepperWeaponLane+1
    /* Lanes 0/2/4/6 cycle: up, right, down, left. */
    .equ BlackBeatStepperLane_HorizontalBit, 1
    .equ BlackBeatStepperLane_OppositeSideBit, 2      /* down rather than up, left rather than right */
    .equ BlackBeatStepperLane_Mask, 6
    /* Root producers assign only selector and even lane BYTE offset 0/2/4/6.
     * Red tests retained +4C before phase-zero construction. These +4A/+4C
     * words are distinct fighter views, not a universal repeat/interval pair. */
    .equ blackBeatStepperRedTurnBudget, 0x4A
    .equ blackBeatStepperRedEntryDelay, 0x4C
    .equ blackBeatStepperGreenArrivalBudget, 0x4A
    .equ blackBeatStepperLaserEntryDelay, 0x4A
    .equ blackBeatStepperLaserFireTimer, 0x4C
    .equ blackBeatStepperCrackerFuseTimer, 0x4A
    .equ blackBeatStepperWeaponTargetX, 0x4C
    .equ blackBeatStepperWeaponTargetY, 0x4E
    .equ blackBeatStepperExcludedWeaponLane, 0x56
    .equ BlackBeatStepperWeaponPhase_Stride, 4
    .equ BlackBeatStepperRedFireballPhase_Initialize, 0x00
    .equ BlackBeatStepperRedFireballPhase_ClimbFromLowerLeft, 0x04
    .equ BlackBeatStepperRedFireballPhase_CrossUpperLaneLeft, 0x08
    .equ BlackBeatStepperRedFireballPhase_CrossUpperLaneRight, 0x0c
    .equ BlackBeatStepperRedFireballPhase_ClimbFromUpperRight, 0x10
    .equ BlackBeatStepperRedFireballPhase_DescendFromUpperRight, 0x14
    .equ BlackBeatStepperRedFireballPhase_CrossLowerLaneRight, 0x18
    .equ BlackBeatStepperRedFireballPhase_CrossLowerLaneLeft, 0x1c
    .equ BlackBeatStepperRedFireballPhase_DescendFromLowerLeft, 0x20
    .equ BlackBeatStepperGreenCutterPhase_Initialize, 0x00
    .equ BlackBeatStepperGreenCutterPhase_SelectNextCorner, 0x04
    .equ BlackBeatStepperGreenCutterPhase_TravelToCorner, 0x08
    .equ BlackBeatStepperYellowLaserEmitterPhase_Initialize, 0x00
    .equ BlackBeatStepperYellowLaserEmitterPhase_Wait, 0x04
    .equ BlackBeatStepperYellowLaserEmitterPhase_Fire, 0x08
    .equ BlackBeatStepperBlueCrackerPhase_Initialize, 0x00
    .equ BlackBeatStepperBlueCrackerPhase_CountDownAndExplode, 0x04

    /* Selector $0358, released near the end of the defeat sequence. */
    .equ blackBeatStepperStageClearDebrisState, 0x04
    .equ blackBeatStepperStageClearDebrisTimer, 0x48

    /*
     * Vortex Base controller and child views. The target link and target angle
     * are shared by selectors $0270/$0274/$0278. Root-only phase aliases stay
     * separate because the same tail words are reused during the volley and
     * defeat handoff.
     */
    .equ vortexBaseState, 0x04
    .equ vortexBasePhaseTimer, 0x4E
    .equ vortexBaseOrderPhaseOffset, 0x50
    /* One live order word. Advancing by the stride retires; the second slot is not read. */
    .equ VortexBase_OrderPhase_First, 0
    .equ VortexBase_OrderPhase_Stride, 2
    .equ vortexBaseOrderCursor, 0x52
    .equ vortexBasePaletteFlashTimer, 0x54
    .equ vortexBaseSelectedOrderOffset, 0x56
    .equ vortexBasePatrolDirection, 0x5A
    .equ vortexBaseVolleyCompletionCounter, 0x5E
    .equ vortexBaseDefeatReturnTimer, 0x48
    .equ vortexBaseVolleyRemaining, 0x4A
    .equ vortexBaseVolleySpawnTimer, 0x4C

    .equ vortexBaseMoverStepTimer, 0x48
    .equ vortexBaseMoverTargetRecord, 0x4A
    .equ vortexBaseMoverTargetAngle, 0x4C

    /* Dispatch offsets are bytes into LONG pointer tables, not ordinal states. */
    .equ VortexBasePhase_Stride, 4
    .equ VortexBasePhase_InitializeArena, 0x00
    .equ VortexBasePhase_WaitForOpeningBanner, 0x04
    .equ VortexBasePhase_WaitBeforeTargetSequence, 0x08
    .equ VortexBasePhase_SelectNextTarget, 0x0C
    .equ VortexBasePhase_FlashSelectedTarget, 0x10
    .equ VortexBasePhase_BeginVolleyDelay, 0x14
    .equ VortexBasePhase_InitializeVolley, 0x18
    .equ VortexBasePhase_SpawnVolley, 0x1C
    .equ VortexBasePhase_WaitForVolleyResolution, 0x20
    .equ VortexBasePhase_WaitForDefeatChild, 0x24
    .equ VortexBasePhase_ReturnAfterDefeatDelay, 0x28
    .equ VortexBaseMoverPhase_Initialize, 0x00
    .equ VortexBaseMoverPhase_FollowOrder, 0x04
    .equ VortexBaseMoverPhase_Retire, 0x08
    .equ VortexBaseDefeatPhase_Initialize, 0x00
    .equ VortexBaseDefeatPhase_VisitTargets, 0x04
    .equ VortexBaseDefeatPhase_TargetRoot, 0x08
    .equ VortexBaseDefeatPhase_ReturnToRoot, 0x0C

    .equ VortexBaseTargetCount, 7
    .equ VortexBaseTargetRecordStride, 0x60
    .equ VortexBaseTargetOrderPointerMask, 0x1C
    .equ VortexBaseTargetOrderEndBit, 6
    .equ VortexBaseTargetOrderEnd, 1<<VortexBaseTargetOrderEndBit
    .equ VortexBaseDefeatOrderOffset, 4*4
    /* The initial non-record link cannot equal any target-table pointer. */
    .equ VortexBaseUnassignedTargetLink, 1
    .equ VortexBaseTargetTileAttributes, 0x2300
    .equ VortexBaseFlashingTargetTileAttributes, 0x4300
    .equ VortexBaseVolleyAttemptCount, 12
    .equ VortexBaseFirstSpawnTimerSeed, 0x40
    .equ VortexBaseBetweenOrdersTimerSeed, 0x40
    .equ VortexBaseVolleyDelayTimerSeed, 0x20
    .equ VortexBaseDefeatStepTimerSeed, 0x20
    .equ VortexBaseDefeatReturnTimerSeed, 0x20
    .equ VortexBaseTargetArrivalExtent, 8
    .equ VortexBaseHeadingIndexMask, 0x1FE
    .equ VortexBaseInitialVitality, 0x0AF1
    .equ VortexBaseCenterX, 0x120
    .equ VortexBaseFloorY, 0x140
    .equ VortexBasePatrolLeftBoundary, 0xE0
    .equ VortexBasePatrolRightBoundary, 0x160
    .equ VortexBasePatrol_Left, 0
    .equ VortexBasePatrol_Right, 2
    .equ VortexBaseHScrollRowCount, 6
    /* Current palette line 1, colours 8..10; no target-palette mirror. */
    .equ VortexBasePalettePatchDestination, -0x1CD0
    .equ VortexBasePalettePatchColorCount, 3

    /* Valvalion head, segment, trail-history, and motion-lookup views. */
    .equ valvalionLifecyclePhase, 0x04
    .equ valvalionDefeatHoldTimer, 0x48
    .equ valvalionTrailSampleTileAttributes, 0x4C
    .equ valvalionCenterRegionCadenceBudget, 0x4E
    /* Phase $18 rotation counter; phase $1C reuses the same WORD as a latch. */
    .equ valvalionRotationCycleCounter, 0x50
    .equ valvalionHeadingAlignmentLatched, 0x50
    .equ valvalionFloorContactAngleDelay, 0x52
    .equ valvalionTargetHeadingAngle, 0x54
    .equ valvalionCurrentHeadingAngle, 0x56
    .equ ValvalionHeadRecord, DicePalaceEncounterControllerRecord
    /* Followers start one $60-byte record AFTER this base/head. */
    .equ ValvalionFormationBaseRecord, DicePalaceEncounterControllerRecord
    .equ ValvalionTrailXBuffer, -0x7000
    .equ ValvalionTrailYBuffer, -0x6F00
    .equ ValvalionTrailTileAttributeBuffer, -0x6E00
    .equ ValvalionMotionWaveTable, -0x6C00
    .equ ValvalionMotionWaveQuarterPhaseView, ValvalionMotionWaveTable+0x80
    .equ ValvalionFollowerCount, 31
    .equ ValvalionDamageFollowerCount, 11
    .equ ValvalionTrailSampleCount, 125
    .equ ValvalionTrailSampleStride, 8
    .equ ValvalionTrailLastSampleOffset, (ValvalionTrailSampleCount-1)*2
    .equ ValvalionInitialVitality, 0x0B04
    .equ ValvalionContactDamage, 4
    .equ ValvalionCollisionTailExclusion, 4
    .equ ValvalionTileBase, 0x0300
    .equ ValvalionContactMembership, 0x30 /* collision lists 2 and 3; this file stands alone */
    .equ ValvalionSecondaryBounds, 0xF808F808 /* RecBounds(-8, 8, -8, 8) */
    .equ ValvalionPrimaryBounds, 0xF40CF40C /* RecBounds(-12, 12, -12, 12) */
    .equ ValvalionDefeatHoldTicks, 0x0060
    .equ ValvalionHeadingStep, 0x10
    .equ ValvalionHeadingWordMask, 0x01FE
    .equ ValvalionHeadingTurnMask, 0x01F0
    .equ ValvalionFloorHeadingMask, 0x01F8
    .equ ValvalionHeadingHalfTurn, 0x0100
    .equ ValvalionLifecyclePhase_Stride, 4
    .equ ValvalionLifecyclePhase_InitializeTrailFormation, 0x00
    .equ ValvalionLifecyclePhase_BuildMotionLookup, 0x04
    .equ ValvalionLifecyclePhase_RoamingAndTargetSelection, 0x08
    .equ ValvalionLifecyclePhase_TurnTowardTarget, 0x0C
    .equ ValvalionLifecyclePhase_RotateTowardRightBoundary, 0x10
    .equ ValvalionLifecyclePhase_TraverseAfterFloorContact, 0x14
    .equ ValvalionLifecyclePhase_CountRotationCycles, 0x18
    .equ ValvalionLifecyclePhase_AlignHeadingAndTravel, 0x1C
    .equ ValvalionLifecyclePhase_DefeatTrailHold, 0x20

    /* Pit director and selector-$0268 bouncing-target views. */
    .equ dicePalacePitState, 0x04
    .equ dicePalacePitBodySpread, 0x48
    .equ dicePalacePitPhaseTimer, 0x48
    .equ dicePalacePitSpreadDirection, 0x4A
    .equ dicePalacePitTravelDirection, 0x4C
    .equ dicePalacePitTargetDbraCount, 0x56
    .equ dicePalacePitTargetState, 0x04
    /* DicePalacePitBouncingTarget_LifecyclePhaseTable entries, by handler. */
    .equ DicePalacePitBouncingTarget_Phase_EnterLaunchPhase, 0x00
    .equ DicePalacePitBouncingTarget_Phase_TraverseAndBounce, 0x04
    .equ dicePalacePitTargetHitFlashTimer, 0x48
    .equ DicePalacePitBodyRecordCount, 5
    .equ DicePalacePitOuterUpperRecord, -0x3620
    .equ DicePalacePitOuterLowerRecord, -0x35C0
    .equ DicePalacePitInnerUpperRecord, -0x3560
    .equ DicePalacePitInnerLowerRecord, -0x3500
    .equ DicePalacePitTargetRow, -0x34A0

    /* Curry Rice controller, formation-phase, and return-path views. */
    .equ curryRiceState, 0x04
    /* CurryRice_LifecyclePhaseTable entries, by handler. */
    .equ CurryRice_Phase_InitializeFormationAndSaveWeaponMode, 0x00
    .equ CurryRice_Phase_InitializeCombatFields, 0x04
    .equ CurryRice_Phase_NeutralDecisionDelay, 0x08
    .equ CurryRice_Phase_FormationPhaseSweepOut, 0x0C
    .equ CurryRice_Phase_FormationPhaseSweepBack, 0x10
    .equ CurryRice_Phase_SetFacingBit, 0x14
    .equ CurryRice_Phase_ClearFacingBit, 0x18
    .equ CurryRice_Phase_BeginAirborneArc, 0x1C
    .equ CurryRice_Phase_AirbornePhase, 0x20
    .equ CurryRice_Phase_DescendAndLand, 0x24
    .equ CurryRice_Phase_LandingRecovery, 0x28
    .equ CurryRice_Phase_Flag1ReactionGate, 0x2C
    .equ CurryRice_Phase_FirstReactionBounce, 0x30
    .equ CurryRice_Phase_SecondReactionBounce, 0x34
    .equ CurryRice_Phase_RecoveryDelay, 0x38
    .equ CurryRice_Phase_DurabilityHitKnockback, 0x3C
    .equ CurryRice_Phase_BeginFollowerSweep, 0x40
    .equ CurryRice_Phase_TimedFollowerSweep, 0x44
    .equ CurryRice_Phase_DefeatFlicker, 0x48
    .equ CurryRice_Phase_DefeatedLeaderFlight, 0x4C
    .equ CurryRice_Phase_ReturnDelay, 0x50
    .equ CurryRice_Phase_InitialReanchor, 0x54
    .equ CurryRice_Phase_WaitForBannerAndOscillate, 0x58
    .equ CurryRice_Phase_NeutralOscillationAndSelect, 0x5C
    .equ CurryRice_Phase_HitRecoveryPhase, 0x60
    .equ CurryRice_Phase_BeginFastRepeat, 0x64
    .equ CurryRice_Phase_FastAirborneSpin, 0x68
    .equ CurryRice_Phase_AdvanceDescentPhaseAngle, 0x6C
    .equ curryRicePolarOffsetX, 0x48
    .equ curryRiceReturnTimer, 0x48
    .equ curryRicePolarOffsetY, 0x4C
    .equ curryRiceFormationAnchorRecord, 0x50
    .equ curryRicePhaseTimer, 0x52
    .equ curryRiceFacingFlags, 0x54
    .equ CurryRiceFacing_MirroredBit, 0 /* mirrors the upper anchor (H flip) and the follower offsets */
    .equ curryRiceFormationPhaseAngle, 0x56
    .equ curryRiceOscillationDirection, 0x58
    /* Low timer bit supplies defeat flicker; this is not a separate flag. */
    .equ curryRicePhaseTimerLowByte, curryRicePhaseTimer+1
    .equ curryRiceSavedWeaponSelectionMode, 0x5E
    .equ curryRiceFollowerPolarOffsetX, 0x48
    .equ curryRiceFollowerPolarOffsetY, 0x4C
    .equ curryRiceFollowerFormationAngle, 0x56
    .equ CurryRiceFollowerCount, 14
    .equ CurryRiceFormationRecordCount, CurryRiceFollowerCount+1
    .equ CurryRiceSideGroupRecordCount, 6
    .equ CurryRiceUpperAnchorRecord, -0x3620
    .equ CurryRiceLowerAnchorRecord, -0x35C0
    .equ CurryRiceChain0RootRecord, -0x3560
    .equ CurryRiceChain0MiddleRecord, -0x3500
    .equ CurryRiceChain0TipRecord, -0x34A0
    .equ CurryRiceChain1RootRecord, -0x3440
    .equ CurryRiceChain1MiddleRecord, -0x33E0
    .equ CurryRiceChain1TipRecord, -0x3380
    .equ CurryRiceChain2RootRecord, -0x3320
    .equ CurryRiceChain2MiddleRecord, -0x32C0
    .equ CurryRiceChain2TipRecord, -0x3260
    .equ CurryRiceChain3RootRecord, -0x3200
    .equ CurryRiceChain3MiddleRecord, -0x31A0
    .equ CurryRiceChain3TipRecord, -0x3140
    .equ CurryRiceSharedDurability, -0x35FC
    .equ CurryRiceFollowerChain0Phase, -0x35D0
    .equ CurryRiceFollowerChain1Phase, -0x3570
    .equ CurryRiceFollowerChain2Phase, -0x3510
    .equ CurryRiceFollowerChain3Phase, -0x34B0
    /* Long-table byte offsets; target row has phases zero/four only. */
    .equ DicePalacePitPhase_Initialize, 0x00
    .equ DicePalacePitPhase_WaitBanner, 0x04
    .equ DicePalacePitPhase_Patrol, 0x08
    .equ DicePalacePitPhase_ExplodeOuter, 0x0C
    .equ DicePalacePitPhase_ExplodeInner, 0x10
    .equ DicePalacePitPhase_ExplodeDirector, 0x14
    .equ DicePalacePitPhase_ReturnHold, 0x18
    .equ CurryRicePhase_Initialize, 0x00
    .equ CurryRicePhase_CombatSetup, 0x04
    .equ CurryRicePhase_NeutralDelay, 0x08
    .equ CurryRicePhase_SweepOut, 0x0C
    .equ CurryRicePhase_SweepBack, 0x10
    .equ CurryRicePhase_FaceRight, 0x14
    .equ CurryRicePhase_FaceLeft, 0x18
    .equ CurryRicePhase_BeginArc, 0x1C
    .equ CurryRicePhase_Airborne, 0x20
    .equ CurryRicePhase_Descent, 0x24
    .equ CurryRicePhase_LandingRecovery, 0x28
    .equ CurryRicePhase_ContactGate, 0x2C
    .equ CurryRicePhase_FirstBounce, 0x30
    .equ CurryRicePhase_SecondBounce, 0x34
    .equ CurryRicePhase_Recovery, 0x38
    .equ CurryRicePhase_HitKnockback, 0x3C
    .equ CurryRicePhase_BeginSweep, 0x40
    .equ CurryRicePhase_TimedSweep, 0x44
    .equ CurryRicePhase_DefeatFlicker, 0x48
    .equ CurryRicePhase_DefeatFlight, 0x4C
    .equ CurryRicePhase_ReturnHold, 0x50
    .equ CurryRicePhase_InitialReanchor, 0x54
    .equ CurryRicePhase_WaitBanner, 0x58
    .equ CurryRicePhase_NeutralOscillation, 0x5C
    .equ CurryRicePhase_HitRecovery, 0x60
    .equ CurryRicePhase_BeginFastArc, 0x64
    .equ CurryRicePhase_FastSpin, 0x68
    .equ CurryRicePhase_FastDescent, 0x6C

    /* Timed robot-demolition root and fixed subordinate record views. */
    .equ demolitionState, 0x04
    .equ demolitionDamageFlashTimer, 0x48
    .equ demolitionTimeoutReturnTimer, 0x48
    .equ demolitionDamageFragmentCooldown, 0x4A
    .equ DemolitionCountdownRecord, -0x3560
    .equ DemolitionCountdownExpired, -0x3512
    .equ DemolitionLeftSectionRecord, -0x20C0
    .equ DemolitionRightSectionRecord, -0x2060
    .equ DemolitionRewardContainerRecord, -0x3620
    .equ demolitionCountdownState, 0x04
    .equ demolitionRobotSectionState, 0x04
    .equ demolitionRewardContainerState, 0x04

    .equ DemolitionPhaseStep, 4
    .equ DemolitionPhase_Initialize, 0x00
    .equ DemolitionPhase_WaitFirstDamage, 0x04
    .equ DemolitionPhase_RemoveFirst, 0x08
    .equ DemolitionPhase_WaitSecondDamage, 0x0C
    .equ DemolitionPhase_RemoveSecond, 0x10
    .equ DemolitionPhase_WaitThirdDamage, 0x14
    .equ DemolitionPhase_RemoveThird, 0x18
    .equ DemolitionPhase_WaitDestruction, 0x1C
    .equ DemolitionPhase_RemoveFinal, 0x20
    .equ DemolitionPhase_WaitBonus, 0x24
    .equ DemolitionPhase_TimeoutHold, 0x28
    .equ DemolitionRootVitality, 846
    .equ DemolitionFirstDamageThreshold, 600
    .equ DemolitionSecondDamageThreshold, 400
    .equ DemolitionThirdDamageThreshold, 200
    .equ DemolitionSectionVitality, 280
    .equ DemolitionRewardVitality, 40
    .equ DemolitionTimeoutHoldSeed, 64
    .equ DemolitionDamageFlashSeed, 0x800
    .equ DemolitionDamageFragmentCooldownSeed, 1
    .equ DemolitionFragmentLifetimeSeed, 40
    .equ DemolitionFlashParticleLifetimeSeed, 44
    .equ DemolitionCollisionClearLongwordCount, 193
    .equ DemolitionLeftPassiveBodyRecord, -0x2180
    .equ DemolitionRightPassiveBodyRecord, -0x2120
    .equ DemolitionRootPhase, FixedRecordC980+demolitionState
    .equ DemolitionDamageFragmentTile, 0x2300
    .equ DemolitionSmallFragmentTile, 0x2304
    .equ DemolitionRewardContainerTile, 0x2305

    /* Loaded map-image 4x4 sources. Names describe damage/flash consumers,
     * not an unconfirmed visible machine part. Keep LONG address encodings. */
    .equ DemolitionMap_Blank, SceneMap_ForegroundMetatileDefinitions
    .equ DemolitionMap_FirstUpper, SceneMap_ForegroundMetatileDefinitions+0xC20
    .equ DemolitionMap_FirstMiddle, SceneMap_ForegroundMetatileDefinitions+0xC60
    .equ DemolitionMap_FirstLower, SceneMap_ForegroundMetatileDefinitions+0xCE0
    .equ DemolitionMap_LeftSupport, SceneMap_ForegroundMetatileDefinitions+0xDA0
    .equ DemolitionMap_SecondUpper, SceneMap_ForegroundMetatileDefinitions+0xC40
    .equ DemolitionMap_SecondMiddle, SceneMap_ForegroundMetatileDefinitions+0xCC0
    .equ DemolitionMap_SecondLower, SceneMap_ForegroundMetatileDefinitions+0xD20
    .equ DemolitionMap_RightSupport, SceneMap_ForegroundMetatileDefinitions+0xD40
    .equ DemolitionMap_ThirdMiddle, SceneMap_ForegroundMetatileDefinitions+0xCA0
    .equ DemolitionMap_FinalTopLeft, SceneMap_ForegroundMetatileDefinitions+0xAA0
    .equ DemolitionMap_FinalTopRight, SceneMap_ForegroundMetatileDefinitions+0xAC0
    .equ DemolitionMap_FinalUpperLeft, SceneMap_ForegroundMetatileDefinitions+0xBE0
    .equ DemolitionMap_FinalUpperRight, SceneMap_ForegroundMetatileDefinitions+0xC00
    .equ DemolitionMap_FinalMiddle, SceneMap_ForegroundMetatileDefinitions+0xC80
    .equ DemolitionMap_FinalLower, SceneMap_ForegroundMetatileDefinitions+0xD00
    .equ DemolitionMap_FlashUpperBase, SceneMap_ForegroundMetatileDefinitions+0x800
    .equ DemolitionMap_FlashLowerBase, SceneMap_ForegroundMetatileDefinitions+0x8A0
    .equ DemolitionMap_FlashUpperA, SceneMap_ForegroundMetatileDefinitions+0x820
    .equ DemolitionMap_FlashLowerA, SceneMap_ForegroundMetatileDefinitions+0x8C0
    .equ DemolitionMap_FlashUpperB, SceneMap_ForegroundMetatileDefinitions+0x840
    .equ DemolitionMap_FlashLowerB, SceneMap_ForegroundMetatileDefinitions+0x8E0
    .equ DemolitionMap_RightEarlyCollapse, SceneMap_ForegroundMetatileDefinitions+0xDC0

    /* Collect Items controller and four-slot formation views. */
    .equ collectItemsState, 0x04
    .equ collectItemsVariantOffset, 0x4C
    .equ CollectItemsPhase_Initialize, 0x00
    .equ CollectItemsPhase_RebuildWave, 0x04
    /* These WORD offsets select both four-selector rows and wave algorithms. */
    .equ CollectItemsVariant_Sine, 0x00
    .equ CollectItemsVariant_Alternating, 0x02
    .equ CollectItemsVariant_Integrated, 0x04
    .equ CollectItemsBoardSlot_Sine, 0x04
    .equ CollectItemsBoardSlot_Alternating, 0x14
    .equ CollectItemsRoster_Count, 4
    .equ CollectItemsRoster_FirstX, 0xF0
    .equ CollectItemsRoster_Y, 0xF0
    .equ CollectItemsRoster_XStride, 0x20
    .equ CollectItemsHealth_RecoveryAmount, 15
    .equ CollectItemsGoal_MinimumX, 0x1A0
    .equ CollectItemsGoal_MinimumY, 0x130
    .equ CollectItemsWave_SineWordCount, 153
    .equ CollectItemsWave_HalfWordCount, 77
    .equ CollectItemsFormationPool, -0x3800
    /* Generated tail at +$5E in the Plane-B VScroll stream ($FFFF965E). */
    .equ CollectItemsHIntVScrollStreamTail, -0x69A2
    .equ CollectItemsHIntWaveBuffer, CollectItemsHIntVScrollStreamTail

    /* Combat-climb Rush-and-Go controller and timeout return view. */
    .equ rushAndGoCombatClimbState, 0x04
    .equ rushAndGoCombatClimbTimeoutReturnTimer, 0x48
    .equ RushAndGoClimbPhase_Initialize, 0x00
    .equ RushAndGoClimbPhase_Monitor, 0x04
    .equ RushAndGoClimbPhase_TimerBonus, 0x08
    .equ RushAndGoClimbPhase_TimeoutReturn, 0x0C

    /* Super Gondola root, fixed ring, and Plane-A scroll views. */
    .equ superGondolaState, 0x04
    .equ superGondolaMoveInterval, 0x5C
    .equ superGondolaScrollTarget, 0x5E
    .equ SuperGondolaRingRecordPool, -0x3620
    .equ SuperGondolaRingScrollRate, -0x6FFC
    .equ SuperGondolaPlaneASeamPhase, -0x6FFA
    .equ SuperGondolaRingScrollPosition, -0x6FF8
    .equ SuperGondolaPlaneAScrollRequest, -0x6FF4
    .equ SuperGondolaPlaneAScrollRequestLowByte, SuperGondolaPlaneAScrollRequest+1
    /* Bit 0 marks a pending step. With it set, $FFFF is step -2 and $0003 is step +2. */
    .equ SuperGondola_ScrollRequest_PendingBit, 0
    .equ SuperGondola_ScrollRequest_NegativeBit, 7
    .equ SuperGondola_ScrollRequest_Left, 0xFFFF
    .equ SuperGondola_ScrollRequest_Right, 0x0003
    .equ SuperGondola_ScrollRequest_StepMask, 0xFFFE
    .equ SuperGondolaRingScrollPhase, -0x1BA0
    .equ superGondolaRingMemberPhaseOffset, 0x06
    .equ superGondolaRingMemberTimer, 0x48
    .equ superGondolaSpreadShotPhaseTimer, 0x4A
    .equ superGondolaShooterFacingOffset, 0x56
    .equ superGondola02E4FacingOffset, superGondolaShooterFacingOffset
    .equ SuperGondolaSpawnedHazardRecord, -0x2180
    .equ SuperGondolaHazardSourceRingMemberRecord, -0x3440
    .equ SuperGondolaFallingHazardSpawnerRingMemberRecord, SuperGondolaHazardSourceRingMemberRecord
    .equ SuperGondolaSpawnedHazard_ImpactTimer, 0x48
    .equ superGondolaRingMemberState, 0x04
    .equ superGondolaFallingMapPieceState, 0x04
    .equ superGondolaSpawnedHazardState, 0x04
    /* SuperGondolaSpawnedHazard_LifecyclePhaseTable entries, by handler. */
    .equ SuperGondolaSpawnedHazard_Phase_Initialize, 0x00
    .equ SuperGondolaSpawnedHazard_Phase_FallAndImpact, 0x04
    .equ SuperGondolaPhase_Initialize, 0x00
    .equ SuperGondolaPhase_WaitForSelection, 0x04
    .equ SuperGondolaPhase_ScrollToTarget, 0x08
    .equ SuperGondolaPhase_ExitScroll, 0x0C
    .equ SuperGondolaMemberPhase_Initialize, 0x00
    .equ SuperGondolaMemberPhase_Wait, 0x04
    .equ SuperGondolaMemberPhase_Attack, 0x08
    .equ SuperGondolaShooterPhase_Fire, 0x0C
    .equ SuperGondola_RingMemberCount, 8
    .equ SuperGondola_RingPeriod, 0x300
    .equ SuperGondola_RingHalfTurn, 0x180
    .equ SuperGondola_FirstMemberPhase, 0xC0
    .equ SuperGondola_MemberPhaseStep, 0x60
    .equ SuperGondola_TargetPhaseOrigin, 0x480
    /* Both visible bands keep membership $20; only the inner band returns Z=1. */
    .equ SuperGondola_VisibleLeft, 0x70
    .equ SuperGondola_VisibleRight, 0x1D0
    .equ SuperGondola_AttackLeft, 0xAC
    .equ SuperGondola_AttackRight, 0x194
    .equ SuperGondola_HScrollRingRows, -0x1B80
    .equ SuperGondola_HScrollSeamRows, -0x1900
    .equ SuperGondola_HScrollFullRateRows, 7
    .equ SuperGondola_HScrollHalfRateRows, 9
    .equ SuperGondola_HScrollQuarterRateRows, 4
    .equ SuperGondola_HScrollSeamRowCount, 4
    .equ SuperGondola_RingRootPhase, -0x367C /* C980 + root phase $04 */

    /* Color Barrier Maze lifecycle phase, timeout, and player-selection union. */
    .equ colorBarrierMazeLifecyclePhase, 0x04
    .equ colorBarrierMazeTimeoutReturnDelay, 0x48
    .equ colorBarrierMazeSavedWeaponSelectionMode, 0x5E
    .equ colorMazeBouncingOrbLifecyclePhase, 0x04
    .equ ColorBarrierMazePhase_Initialize, 0x00
    .equ ColorBarrierMazePhase_Monitor, 0x04
    .equ ColorBarrierMazePhase_EraseApplied, 0x08
    .equ ColorBarrierMazePhase_ApplyRequested, 0x0C
    .equ ColorBarrierMazePhase_TimerBonus, 0x10
    .equ ColorBarrierMazePhase_TimerBonusAlias, 0x14
    .equ ColorBarrierMazePhase_TimeoutReturn, 0x18
    .equ ColorBarrierMaze_UninstalledPhase, 8
    .equ ColorBarrierMaze_SwitchCount, 14
    .equ ColorBarrierMaze_SlotSecondSourceBit, 0
    .equ ColorBarrierMaze_SlotEnd, 0xFFFF
    .equ ColorBarrierMaze_CurrentBarrierColor, -0x1CC4
    .equ ColorBarrierMaze_TargetBarrierColor, -0x1C44
    /* Shared orb retirement gate: nonnegative is active, including zero. */
    .equ DicePalaceEncounterRetirementGate, -0x7F74

    /* Arena set 1 decodes $C40 bytes of 32-byte tilemap blocks at FF4300.
       These are map words, not new graphics: WithShadow also updates collision. */
    .equ DicePalaceArenaSet1_MapBlocks, SceneMap_ForegroundMetatileDefinitions+0x300
    .equ ColorBarrierMaze_RestorePhase0First, DicePalaceArenaSet1_MapBlocks+0x120
    .equ ColorBarrierMaze_RestorePhase0Second, DicePalaceArenaSet1_MapBlocks+0x140
    .equ ColorBarrierMaze_RestorePhase1First, DicePalaceArenaSet1_MapBlocks+0x280
    .equ ColorBarrierMaze_RestorePhase1Second, DicePalaceArenaSet1_MapBlocks+0x220
    .equ ColorBarrierMaze_RestorePhase2First, DicePalaceArenaSet1_MapBlocks+0x160
    .equ ColorBarrierMaze_RestorePhase2Second, DicePalaceArenaSet1_MapBlocks+0x2A0
    .equ ColorBarrierMaze_RestorePhase3First, DicePalaceArenaSet1_MapBlocks+0x1C0
    .equ ColorBarrierMaze_RestorePhase3Second, DicePalaceArenaSet1_MapBlocks+0x1E0
    .equ ColorBarrierMaze_BarrierFirst, DicePalaceArenaSet1_MapBlocks+0x240
    .equ ColorBarrierMaze_BarrierSecond, DicePalaceArenaSet1_MapBlocks+0x260
    .equ SuperGondola_RingTop0, DicePalaceArenaSet1_MapBlocks+0x2C0
    .equ SuperGondola_RingTop1, DicePalaceArenaSet1_MapBlocks+0x2E0
    .equ SuperGondola_RingTop2, DicePalaceArenaSet1_MapBlocks+0x300
    .equ SuperGondola_RingMiddle0, DicePalaceArenaSet1_MapBlocks+0x320
    .equ SuperGondola_RingMiddle1, DicePalaceArenaSet1_MapBlocks+0x340
    .equ SuperGondola_RingMiddle2, DicePalaceArenaSet1_MapBlocks+0x360
    .equ SuperGondola_RingBottom0, DicePalaceArenaSet1_MapBlocks+0x380
    .equ SuperGondola_RingBottom1, DicePalaceArenaSet1_MapBlocks+0x3A0
    .equ SuperGondola_RingBottom2, DicePalaceArenaSet1_MapBlocks+0x3C0
    .equ SuperGondola_SeamMapBlock, DicePalaceArenaSet1_MapBlocks+0x4A0
    .equ SuperGondola_ImpactMapBlock, DicePalaceArenaSet1_MapBlocks+0x4C0
    .equ SuperGondola_ImpactRightClearBlock, DicePalaceArenaSet1_MapBlocks+0xBE0
    .equ SuperGondola_ImpactLeftClearBlock, DicePalaceArenaSet1_MapBlocks+0xC00
    .equ SuperGondola_ImpactBothClearBlock, DicePalaceArenaSet1_MapBlocks+0xC20

    /* Timeron root lifecycle, phase-counter, history, and defeat unions. */
    .equ timeronLifecyclePhase, 0x04
    .equ timeronDefeatDelay, 0x48
    .equ timeronHistoryCursor, 0x4A
    .equ timeronDefeatBaseY, 0x4A
    .equ timeronHazardSpawnDelay, 0x4C
    .equ timeronHitPaletteCooldown, 0x58
    .equ TimeronPhaseCounterRecord, -0x2180
    .equ TimeronPositionHistoryBuffer, -0x7000
    .equ TimeronPlaneAHScrollRows, -0x1C00
    .equ TimeronPlaneAHScrollLowerGroup, -0x1A40
    .equ timeronPhaseCounterDisplayPhase, 0x04
    /* TimeronPhaseCounter_PhaseDispatchTable entries, by handler. */
    .equ TimeronPhaseCounter_Phase_InitializePhase, 0x00
    .equ TimeronPhaseCounter_Phase_HoldBeforeStepPhase, 0x04
    .equ TimeronPhaseCounter_Phase_CountUpPhase, 0x08
    .equ TimeronPhaseCounter_Phase_CountDownPhase, 0x0C
    .equ timeronPhaseCounterGlyphVramBase, 0x48
    .equ timeronPhaseCounterPackedBcdValue, 0x4A
    .equ timeronPhaseCounterHoldTimer, 0x4C
    .equ timeronPhaseCounterStepTimer, 0x4E
    .equ timeronPhaseCounterDisplayX, 0x50
    .equ timeronPhaseCounterDisplayY, 0x52
    .equ timeronHazardLifecyclePhase, 0x04
    .equ timeronHazardOrbitRadius, 0x48
    .equ timeronHazardStoredMotionY, 0x4C
    .equ timeronHazardOrbitPhase, 0x56
    .equ timeronHazardBodyRecordLinks, 0x58

    /* Counter phases are published by the banner owner and read by root/children. */
    .equ TimeronPhaseCounterDisplayPhase_Initialize, 0x00
    .equ TimeronPhaseCounterDisplayPhase_Hold, 0x04
    .equ TimeronPhaseCounterDisplayPhase_CountUp, 0x08
    .equ TimeronPhaseCounterDisplayPhase_CountDown, 0x0C
    .equ TimeronLifecyclePhase_Initialize, 0x00
    .equ TimeronLifecyclePhase_Battle, 0x04
    .equ TimeronLifecyclePhase_DefeatShake, 0x08
    .equ TimeronLifecyclePhase_DefeatFlight, 0x0C
    .equ TimeronHazardLifecyclePhase_Initialize, 0x00
    .equ TimeronHazardLifecyclePhase_Bounce, 0x04
    .equ TimeronHazardLifecyclePhase_OrbitEntry, 0x08
    .equ TimeronHazardLifecyclePhase_Orbit, 0x0C
    .equ TimeronHazardLifecyclePhase_CollapseOrbit, 0x10
    .equ TimeronHazardLifecyclePhase_ApexApproach, 0x14
    .equ TimeronHazardLifecyclePhase_ApexRetire, 0x18
    .equ ColorMazeBouncingOrbLifecyclePhase_Active, 0x04
    .equ ColorMazeCollision_LeftWallCode, 0x1C
    .equ ColorMazeCollision_RightWallCode, 0x18
    .equ ColorMazeCollision_TopWallCode, 0x28
    .equ ColorMazeCollision_BottomWallCode, 0x38
    .equ ColorMazeOrb_ProbeRadius, 6
    .equ ColorMazeOrb_AnimationByteOffsetMask, 6
    .equ ColorMazeOrb_Speed, 0xE000
    .equ ColorMazeOrb_LeftLimit, 0x80
    .equ ColorMazeOrb_BottomLimit, 0x160
    .equ TimeronAnimationSlot_ByteOffsetMask, 0x1C
    .equ TimeronHistory_XMask, 0x1FFF
    .equ TimeronHistory_AnimationSlotMask, 0xE000
    .equ TimeronHitPaletteBufferA, -0x1D00
    .equ TimeronHitPaletteBufferB, -0x1C80
    .equ TimeronHitPaletteBufferATrailingSlot, -0x1CEA
    .equ TimeronHitPaletteBufferBTrailingSlot, -0x1C6A
    .equ Timeron_HScrollUpperRowCount, 14
    .equ Timeron_HScrollLowerRowCount, 7
    .equ Timeron_DriftVelocityThreshold, 0x12000
    .equ Timeron_DriftLeftLimit, 0x80
    .equ Timeron_DriftRightLimit, 0x1C0
    .equ Timeron_FlightAccelerationY, 0x1000
    .equ TimeronHazard_Gravity, 0x2000
    .equ TimeronHazard_FloorY, 0x148
    .equ TimeronHazard_BodyCount, 4
    .equ TimeronHazard_VisibleRadiusLimit, 0x50
    .equ TimeronHazard_BodyQuarterTurn, 0x80
    .equ TimeronHazard_AngleMask, 0x1FE

    /* Melon Bread root phase, angle, and trailing-body unions. */
    .equ melonBreadState, 0x04
    .equ melonBreadPhaseTimer, 0x4A
    .equ melonBreadHeadAngleState, 0x4C
    .equ melonBreadSweepState, 0x4E
    /* Sweep $00 uses signed wander countdowns; $04 uses A's sign as direction. */
    .equ melonBreadSweepWanderCounterA, 0x50
    .equ melonBreadSweepWanderCounterB, 0x52
    .equ melonBreadSweepTrackingDirection, 0x50
    .equ melonBreadFormationAngleA, 0x54
    .equ melonBreadFormationAngleB, 0x56
    .equ melonBreadHeadAngleHoldTimer, 0x58
    .equ melonBreadVerticalDriftControl, 0x5A
    .equ melonBreadTrailingBodyFlags, 0x5B
    .equ melonBreadTrailingAngleA, 0x5C
    .equ melonBreadTrailingAngleB, 0x5E
    .equ MelonBreadBodyRecordPool, -0x3620
    .equ melonBreadPatrolChildState, 0x04
    .equ melonBreadPatrolChildBounceBudget, 0x48
    /* Conversion to $0100 uses AppearanceRecord_ScriptCursor at this union. */

    .equ MelonBreadPhase_Initialize, 0x00
    .equ MelonBreadPhase_RiseAndOrbit, 0x04
    .equ MelonBreadPhase_DescendAndTrack, 0x08
    .equ MelonBreadPhase_RiseToApex, 0x0C
    .equ MelonBreadPhase_HoldAtApex, 0x10
    .equ MelonBreadPhase_SpawnPatrol, 0x14
    .equ MelonBreadPhase_Defeat, 0x18
    .equ MelonBreadHeadPhase_UpperArc, 0x00
    .equ MelonBreadHeadPhase_LowerArc, 0x04
    .equ MelonBreadHeadPhase_RaiseToApex, 0x08
    .equ MelonBreadHeadPhase_LowerFromApex, 0x0C
    .equ MelonBreadHeadPhase_RaiseAndAdvance, 0x10
    .equ MelonBreadHeadPhase_LowerAndChoose, 0x14
    .equ MelonBreadHeadPhase_Hold, 0x18
    .equ MelonBreadSweepPhase_Wander, 0x00
    .equ MelonBreadSweepPhase_TrackPlayer, 0x04
    .equ MelonBreadSweepPhase_ReturnToCenter, 0x08
    .equ MelonBreadDriftPhase_Rise, 0x00
    .equ MelonBreadDriftPhase_Descend, 0x04
    .equ MelonBreadDriftPhase_RiseAndBrake, 0x08
    .equ MelonBreadDriftPhase_DescendAndBrake, 0x0C
    .equ MelonBreadDriftPhaseMask, 0x0C
    .equ MelonBreadDriftKeepUpperBits, 0xFFF0
    .equ MelonBreadTrailingPair_RetractBit, 4
    .equ MelonBreadAngle_CycleByteMask, 0x1FE
    .equ MelonBreadAngle_HalfCycleBytes, 0x100
    .equ MelonBreadAngle_TrailingStep, 4
    .equ MelonBreadAngle_CounterArcPivot, 0x40
    .equ MelonBreadBody_Count, 18
    .equ MelonBreadBody_AngledCount, 16
    .equ MelonBreadBodyDescriptor_4x4, 0
    .equ MelonBreadBodyDescriptor_Trailing2x2, 6
    .equ MelonBreadBodyDescriptor_Anchor2x2, 12
    .equ MelonBreadBodyDescriptor_Segment1x1, 18
    .equ MelonBreadBodyDescriptor_FlippedSegment1x1, 24
    .equ MelonBread_InitialVitality, 0x51D
    .equ MelonBread_InitialPhaseTimer, 0x200
    .equ MelonBread_DefeatTimerSeed, 0x100
    .equ MelonBread_DefeatScoreRequest, 0x13900
    .equ MelonBread_PatrolSpawnTimerValue, 0x24
    .equ MelonBreadPatrol_BounceBudgetSeed, 3
    .equ MelonBreadPatrol_Damage, 25
    .equ MelonBreadPatrol_LeftBoundary, 0x98
    .equ MelonBreadPatrol_RightBoundary, 0x1A8
    .equ MelonBreadPatrol_FloorY, 0x148
    .equ MelonBreadPatrol_Gravity, 0x4000
    .equ MelonBreadPatrol_BounceMotionY, 0xFFFD8000
    .equ MelonBreadPatrol_ConvertedMotionY, 0xFFFF0000 /* @numeric: Q16.16 upward velocity (-1.0 px/frame), not RAM */
    .equ MelonBreadPatrol_Tile, 0x0546
    .equ MelonBreadPatrol_AlternateTile, 0x6546

    /* Fixed body views: index 10 drives 11..15; 3..9 counter-rotate.
       Two trailing records (16/17) use the positions of anchors 1/2. */
    .equ MelonBread_LeadingBodyX, MelonBreadBodyRecordPool+0x10
    .equ MelonBread_FormationAnchorAX, MelonBreadBodyRecordPool+0x60+0x10
    .equ MelonBread_FormationAnchorAY, MelonBreadBodyRecordPool+0x60+0x14
    .equ MelonBread_FormationAnchorBX, MelonBreadBodyRecordPool+0xC0+0x10
    .equ MelonBread_FormationAnchorBY, MelonBreadBodyRecordPool+0xC0+0x14
    .equ MelonBread_HeadSegmentAngle, MelonBreadBodyRecordPool+0x3C0+melonBreadFormationAngleA
    .equ MelonBread_CounterArcAngles, MelonBreadBodyRecordPool+0x120+melonBreadFormationAngleA
    .equ MelonBread_FollowerAngles, MelonBreadBodyRecordPool+0x420+melonBreadFormationAngleA
    .equ MelonBread_DefeatSmokeOriginX, MelonBreadBodyRecordPool+0x420+0x10
    .equ MelonBread_DefeatSmokeOriginY, MelonBreadBodyRecordPool+0x420+0x14
    .equ MelonBread_TrailingBodyAX, MelonBreadBodyRecordPool+0x600+0x10
    .equ MelonBread_TrailingBodyAY, MelonBreadBodyRecordPool+0x600+0x14
    .equ MelonBread_TrailingBodyBX, MelonBreadBodyRecordPool+0x660+0x10
    .equ MelonBread_TrailingBodyBY, MelonBreadBodyRecordPool+0x660+0x14
    .equ MelonBread_TrailingBodyAPriority, MelonBreadBodyRecordPool+0x600+0x20
    .equ MelonBread_TrailingBodyBPriority, MelonBreadBodyRecordPool+0x660+0x20
    .equ MelonBread_CurrentColor12, CurrentPaletteBuffer+0x18
    .equ MelonBread_CurrentColor13, CurrentPaletteBuffer+0x1A
    .equ MelonBread_CurrentColor14, CurrentPaletteBuffer+0x1C
    .equ MelonBread_TargetColor12, TargetPaletteBuffer+0x18
    .equ MelonBread_TargetColor13, TargetPaletteBuffer+0x1A
    .equ MelonBread_TargetColor14, TargetPaletteBuffer+0x1C

    /* Minion Soldier root and shared reinforcement record views. */
    .equ minionSoldierState, 0x04
    .equ minionSoldierControlFlags, 0x50
    .equ minionSoldierActionTimer, 0x5E
    /* +48/+4C use AppearanceRecord; +40 uses recCollisionLink40.
     * +5C is a signed recovery timer, a variant during $5C/$60, or the
     * TimedEffectRecord_HorizontalAnchor during root defeat, never all three. */
    .equ minionSoldierRecoveryTimer, 0x5C
    .equ minionSoldierProjectileVariant, 0x5C
    .equ MinionControl_InhibitKnockbackBit, 0
    .equ MinionControl_RightWallBit, 1
    .equ MinionControl_LeftWallBit, 2
    .equ MinionControl_UnclampedEntryBit, 3
    .equ MinionControl_InhibitKnockbackMask, 1<<MinionControl_InhibitKnockbackBit
    .equ MinionControl_UnclampedEntryMask, 1<<MinionControl_UnclampedEntryBit
    .equ MinionControl_KeepNonWallBits, 0xF9
    .equ MinionArena_LeftBoundary, 0xA0
    .equ MinionArena_RightBoundary, 0x1A0
    .equ MinionArena_LeftClampX, 0xA1
    /* Deliberately one pixel beyond the right test, not inside the arena. */
    .equ MinionArena_RightClampX, 0x1A1
    .equ MinionArena_FloorY, 0x148
    .equ MinionCombat_Gravity, 0x00004000
    .equ MinionPhase_Stride, 4
    /* Byte offsets into separate LONG dispatch tables; no bounds checks. */
    .equ MinionSoldierPhase_Initialize, 0x00
    .equ MinionSoldierPhase_EnterFromRight, 0x04
    .equ MinionSoldierPhase_LandFromEntry, 0x08
    .equ MinionSoldierPhase_BrakeEntryMotion, 0x0C
    .equ MinionSoldierPhase_StopAfterEntryBrake, 0x10
    .equ MinionSoldierPhase_ActivateBattle, 0x14
    .equ MinionSoldierPhase_ChoosePursuitDirection, 0x18
    .equ MinionSoldierPhase_PursuePlayerLeft, 0x1C
    .equ MinionSoldierPhase_PursuePlayerRight, 0x20
    .equ MinionSoldierPhase_KnockbackRecovery, 0x24
    .equ MinionSoldierPhase_AfterHitDecision, 0x28
    .equ MinionSoldierPhase_StandAfterHit, 0x2C
    .equ MinionSoldierPhase_SufferLandingDamage, 0x30
    .equ MinionSoldierPhase_StartLinkedGrab, 0x34
    .equ MinionSoldierPhase_LaunchLinkedTarget, 0x38
    .equ MinionSoldierPhase_TrackLinkedLaunch, 0x3C
    .equ MinionSoldierPhase_DescendAfterLinkedLaunch, 0x40
    .equ MinionSoldierPhase_ResumeAfterLinkedLaunch, 0x44
    .equ MinionSoldierPhase_PrepareRandomJump, 0x48
    .equ MinionSoldierPhase_PounceApproach, 0x4C
    .equ MinionSoldierPhase_PounceFlight, 0x50
    .equ MinionSoldierPhase_PounceRecovery, 0x54
    .equ MinionSoldierPhase_SpawnReinforcementBurst, 0x58
    .equ MinionSoldierPhase_SpawnProjectileBurst, 0x5C
    .equ MinionSoldierPhase_ReleaseCircularEmitter, 0x60
    .equ MinionSoldierPhase_DefeatExitSequence, 0x64
    .equ MinionReinforcementPhase_Initialize, 0x00
    .equ MinionReinforcementPhase_ChoosePursuitDirection, 0x04
    .equ MinionReinforcementPhase_PursuePlayerLeft, 0x08
    .equ MinionReinforcementPhase_PursuePlayerRight, 0x0C
    .equ MinionReinforcementPhase_LandFromEntry, 0x10
    .equ MinionReinforcementPhase_RecoveryDelay, 0x14
    .equ MinionReinforcementPhase_StandAfterHit, 0x18
    .equ MinionReinforcementPhase_WaitForFloorContact, 0x1C
    .equ MinionReinforcementPhase_ResetAfterLanding, 0x20
    .equ MinionReinforcementPhase_PrepareRandomJump, 0x24
    .equ MinionReinforcementPhase_PounceApproach, 0x28
    .equ MinionReinforcementPhase_PounceFlight, 0x2C
    .equ MinionReinforcementPhase_PounceRecovery, 0x30

    /* Minion's moving emitter: initial variant is retained as the first angle.
     * Children use AppearanceRecord_ScriptCursor, not this word overlay. */
    .equ CircularProjectileEmitter_LifecyclePhase, 0x04
    .equ CircularProjectileEmitter_SpawnVariant, 0x48
    .equ CircularProjectileEmitter_CircleAngle, 0x48

    /* Gel: +$04 selects six root phases; +$48 selects five deformation phases
     * until defeat reuses it as a signed countdown. +$4C/+50/+54 are signed
     * 16.16 longs, +$58 direction is tested at its LOW byte, +$5A flash timer
     * is signed, and +$5E counts reversals (zero -> -1 ends an oscillation).
     * +$5C increments privately; rendering uses the shared scene counter. */
    .equ AbarenbouGel_LifecyclePhase, 0x04
    /* AbarenbouGel_EncounterPhaseDispatchTable entries, by handler. */
    .equ AbarenbouGel_Phase_InitializeEncounter, 0x00
    .equ AbarenbouGel_Phase_StartBodyAndScroll, 0x04
    .equ AbarenbouGel_Phase_WaitForPhaseCycle, 0x08
    .equ AbarenbouGel_Phase_LaunchSpawnedBody, 0x0C
    .equ AbarenbouGel_Phase_DescendAndSettle, 0x10
    .equ AbarenbouGel_Phase_DefeatTailAndReturn, 0x14
    .equ AbarenbouGel_MotionPhase, 0x48
    /* AbarenbouGel_MotionPhaseDispatchTable entries, by handler. */
    .equ AbarenbouGel_MotionPhase_AcceleratePhaseToBoundary, 0x00
    .equ AbarenbouGel_MotionPhase_AcceleratePhaseToUpperLimit, 0x04
    .equ AbarenbouGel_MotionPhase_RewindPhaseUntilApex, 0x08
    .equ AbarenbouGel_MotionPhase_AdvancePhaseUntilLanding, 0x0C
    .equ AbarenbouGel_MotionPhase_AdvancePhaseUntilWrap, 0x10
    .equ abarenbouGelReturnTimer, 0x48
    .equ abarenbouGelPhasePosition, 0x4C
    .equ abarenbouGelPhaseVelocity, 0x50
    .equ abarenbouGelScrollDelta, 0x54
    .equ abarenbouGelPhaseDirection, 0x58
    .equ abarenbouGelPhaseDirectionByte, 0x59
    /* Bit 0 keeps the scroll delta; clear negates it. Launch uses 1 toward a player on the left. */
    .equ AbarenbouGel_PhaseDirection_LeftBit, 0
    .equ AbarenbouGel_PhaseDirection_Right, 0
    .equ AbarenbouGel_PhaseDirection_Left, 1
    .equ abarenbouGelPaletteFlashTimer, 0x5A
    .equ abarenbouGelPrivateFrameCounter, 0x5C
    .equ abarenbouGelPhaseCycleCounter, 0x5E
    .equ AbarenbouGelBodyRecordPool, -0x2180
    .equ AbarenbouGelBodyRecord1, AbarenbouGelBodyRecordPool+0x60
    .equ AbarenbouGelBodyRecord2, AbarenbouGelBodyRecordPool+0xC0

    /* The fixed child owns itself PLUS the following three $60-byte slots.
     * +$48 is a signed countdown; +$4A preserves integer X for blinking and
     * the phase-zero OrbitingImpactBurst handoff, not a parent pointer. */
    .equ AbarenbouGelSpawnedBody_LifecyclePhase, 0x04
    /* AbarenbouGelSpawnedBody_PhaseDispatchTable entries, by handler. */
    .equ AbarenbouGelSpawnedBody_Phase_InitializeSegments, 0x00
    .equ AbarenbouGelSpawnedBody_Phase_FallAndStartCountdown, 0x04
    .equ AbarenbouGelSpawnedBody_Phase_CountdownAndRelease, 0x08
    .equ abarenbouGelSpawnedBodyCountdown, 0x48
    .equ abarenbouGelSpawnedBodySavedX, 0x4A
    .equ AbarenbouGelSpawnedBodyRecord, -0x3620
    .equ AbarenbouGelSpawnedBodyReleaseSelector, 0x0354

    /* Phantom: zero installs after the banner; every nonzero phase monitors.
     * A800 is the cached melee actor, not an ordinary $60-byte pool allocation.
     * The constructor's +$06 is a byte offset into its native variant rows. */
    .equ Phantom_LifecyclePhase, 0x04
    .equ PhantomActorRecord_LifecyclePhase, 0x04
    .equ PhantomActorRecord_InitialVariantOffset, 0x06
    .equ PhantomActorRecord, -0x5800
    .equ PhantomActorSelector, 0x01F8
    .equ PhantomActorInitialVariantOffset, 0x0090
    .equ Phantom_CurrentPaletteLine1Color0, CurrentPaletteBuffer+0x20
    .equ Phantom_CurrentPaletteLine1Color14, CurrentPaletteBuffer+0x3C
    /* The mover changes velocities; the scheduler integrates position. */
    .equ PhantomHardModeMover_LifecyclePhase, 0x04
    .equ PhantomHardModeMover_RetargetTimer, 0x48
    .equ PhantomHardModeMoverRecord, -0x2180

    /* Board-transition sine parameters. */
    .equ DicePalaceHScrollPhase, -0x7FE4
    .equ DicePalaceHScrollAmplitude, -0x7FE2
    .equ DicePalaceVScrollPhase, -0x7FE0
    .equ DicePalaceVScrollAmplitude, -0x7FDE

    /* Board turn, marker, and encounter-selection state. */
    .equ DicePalacePlayer1BoardSlot, -0x7FC0
    .equ DicePalacePlayer2BoardSlot, -0x7FBE
    .equ DicePalaceDieResult, -0x7FBC
    .equ DicePalaceActiveMarkerRecord, -0x7FBA
    .equ DicePalaceRemainingMoves, -0x7FB8
    .equ DicePalaceMarkerTargetX, -0x7FB6
    .equ DicePalaceMarkerTargetY, -0x7FB4
    .equ DicePalaceTurnPrompt, -0x7FB2
    .equ DicePalaceTurnPromptFlags, -0x7FB1
    .equ DicePalaceCommittedPlayerMask, -0x7FB0
    .equ DicePalaceSuppressBoardStamp, -0x7FAE
    .equ DicePalaceActivePlayerRecord, -0x7F28

    /*
     * Timed-challenge counter. The fixed $DE80 record sets +$4E after the
     * packed-BCD countdown reaches zero.
     */
    .equ DicePalaceCountdownRecord, -0x2180
    .equ DicePalaceCountdownExpired, DicePalaceCountdownRecord+0x4E
    /*
     * Dice Palace view of the shared scene-exit handshake. Black Beat debris
     * publishes bit 0; only positive nonzero bytes start the primary clear
     * handoff. Bit 7 then marks it running, so later updates leave it alone.
     */
    .equ DicePalaceCompletionSignal, -0x5FD8 /* SceneTransitionFlags byte view */

    /*
     * Color-barrier maze scratch. A hit on any switch advances RequestedPhase;
     * the controller erases AppliedPhase, installs RequestedPhase, then copies
     * the requested value back to AppliedPhase.
     */
    .equ DicePalaceBarrierAppliedPhase, -0x35D8
    .equ DicePalaceBarrierRequestedPhase, -0x35D6
    .equ DicePalaceBarrierSwitchCooldown, -0x35D4

    /*
     * Black Beat Stepper formation and attack scratch. The A/B radii and
     * angular steps feed the two seven-record chains. AttackTimer gates both
     * scripted movement and weapon phases; SweepPhase animates the paired
     * angular limits when the current script entry requests it.
     */
    .equ BlackBeatStepperFormationARadius, -0x6E00
    .equ BlackBeatStepperFormationBRadius, -0x6DFE
    .equ BlackBeatStepperFormationAAngularStep, -0x6DFC
    .equ BlackBeatStepperFormationBAngularStep, -0x6DFA
    .equ BlackBeatStepperAttackTimer, -0x6DF8
    .equ BlackBeatStepperCompanionAnimationTimer, -0x6DF4
    .equ BlackBeatStepperFlashPalettePhase, -0x6DF2
    .equ BlackBeatStepperHitFlashTimer, -0x6DD4
    .equ BlackBeatStepperAttackSweepPhase, -0x6DD2
    .equ BlackBeatStepperControlFlags, -0x6DD0
    .equ BlackBeatStepperControl_AttackActiveBit, 0   /* formation offsets follow the attack anchors */

    /* Fixed records and board-entry array used only while Dice Palace owns RAM. */
    .equ DicePalacePlayer1MarkerRecord, -0x2180
    .equ DicePalacePlayer2MarkerRecord, -0x2120
    .equ DicePalaceTurnControllerRecord, -0x20C0
    .equ DicePalaceEncounterControllerRecord, -0x3680
    .equ DicePalaceEncounterScratchRecords, -0x3620
    .equ DicePalaceBoardEntries, -0x6800
    .equ DicePalacePlayer1MarkerX, DicePalacePlayer1MarkerRecord+0x10
    .equ DicePalacePlayer1MarkerY, DicePalacePlayer1MarkerRecord+0x14
    .equ DicePalacePlayer2MarkerX, DicePalacePlayer2MarkerRecord+0x10
    .equ DicePalacePlayer2MarkerY, DicePalacePlayer2MarkerRecord+0x14
    .equ DicePalaceTurnControllerRenderState, DicePalaceTurnControllerRecord+0x02
    .equ DicePalacePlayer1LabelRecord, DicePalaceEncounterScratchRecords
    .equ DicePalacePlayer2LabelRecord, -0x35C0
    .equ DicePalaceTurnLinkedDisplayX, -0x3670
    .equ DicePalaceTurnLinkedDisplayY, -0x366C

    /* Fixed-root views consumed by Vortex Base child selectors. */
    .equ VortexBaseControllerState, DicePalaceEncounterControllerRecord+vortexBaseState
    .equ VortexBaseControllerX, DicePalaceEncounterControllerRecord+0x10
    .equ VortexBaseControllerY, DicePalaceEncounterControllerRecord+0x14
    .equ VortexBaseControllerDefeatReturnTimer, DicePalaceEncounterControllerRecord+vortexBaseDefeatReturnTimer
    .equ VortexBaseControllerSelectedOrderOffset, DicePalaceEncounterControllerRecord+vortexBaseSelectedOrderOffset
    .equ VortexBaseVolleyCompletionCounter, DicePalaceEncounterControllerRecord+vortexBaseVolleyCompletionCounter
    .equ VortexBaseTargetRecords, DicePalaceEncounterScratchRecords
    .equ VortexBaseFixedArenaRecords, -0x2180
    .equ VortexBaseLeftSolidRecord, VortexBaseFixedArenaRecords
    .equ VortexBaseRightSolidRecord, VortexBaseFixedArenaRecords+0x60
    .equ VortexBaseFloorContactRecord, VortexBaseFixedArenaRecords+0xC0
    .equ VortexBaseDefeatHomingFallbackRecord, -0x2060
    .equ VortexBasePlaneAHScrollRows, -0x1940

    /*
     * The same fixed records become the detached part and its impact object
     * while Black Beat Stepper owns the final encounter.
     */
    .equ BlackBeatStepperDetachedPartRecord, -0x2180
    .equ BlackBeatStepperTransitionRecord, BlackBeatStepperDetachedPartRecord
    .equ BlackBeatStepperImpactRecord, -0x2120
    .equ BlackBeatStepperDetachedPartX, BlackBeatStepperDetachedPartRecord+0x10
    .equ BlackBeatStepperDetachedPartY, BlackBeatStepperDetachedPartRecord+0x14

    /* Actual gameplay player records selected by the board controller. */
    .equ DicePalacePlayer1Record, -0x5C00
    .equ DicePalacePlayer2Record, -0x5A00
    .equ DicePalacePlayer1StatusFlags, DicePalacePlayer1Record+0x0E
    .equ DicePalacePlayer2StatusFlags, DicePalacePlayer2Record+0x0E

    /* Scroll tables populated during the board/encounter wipe. */
    .equ DicePalaceHScrollBuffer, -0x1BA0
    .equ DicePalaceVScrollBuffer, -0x13FE

    /* Palette words changed by board fades and the active-player prompt. */
    .equ DicePalaceBackdropColor, CurrentPaletteBuffer+0x32
    .equ DicePalaceTransitionFlashColor, CurrentPaletteBuffer+0x0A
    .equ DicePalaceTransitionTargetFlashColor, TargetPaletteBuffer+0x0A
    .equ DicePalaceCurrentTurnColor0, CurrentPaletteBuffer+0x30
    .equ DicePalaceTargetTurnColor0, TargetPaletteBuffer+0x30
    .equ DicePalaceCurrentTurnColor1, CurrentPaletteBuffer+0x34
    .equ DicePalaceTargetTurnColor1, TargetPaletteBuffer+0x34
    .equ DicePalaceCurrentTurnColor2, CurrentPaletteBuffer+0x3C
    .equ DicePalaceTargetTurnColor2, TargetPaletteBuffer+0x3C
    .equ DicePalaceCurrentTurnColor3, CurrentPaletteBuffer+0x3E
    .equ DicePalaceTargetTurnColor3, TargetPaletteBuffer+0x3E

    .equ DicePalaceBoardEntry_AlternateMessageBit, DicePalaceBoardEntry_DepartureBit
    .equ DicePalaceDieResultReadyBit, 7

    /* Shared $02F8 shrinking-ring view used by placement/muzzle constructors.
       +$52/+54 are variable left-shift counts, not period/lifetime timers. */
    .equ dicePalacePlacementMarkerX, 0x48
    .equ dicePalacePlacementMarkerY, 0x4A
    .equ dicePalacePlacementMarkerXScaleShift, 0x52
    .equ dicePalacePlacementMarkerYScaleShift, 0x54

    .endif
