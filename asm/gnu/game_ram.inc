/*
 * Gunstar-specific absolute-short work-RAM definitions for GNU assembly.
 *
 * These are game contracts, not standard Mega Drive hardware definitions.
 * Add names only after writers, readers, and (when ambiguous) runtime evidence
 * establish a stable cross-module contract.
 */

    .ifndef GUNSTAR_GNU_GAME_RAM_INC
    .set GUNSTAR_GNU_GAME_RAM_INC,1

    /* Fixed work-RAM addresses installed into the 68000 vector table. */
    .equ SystemStackTop, -0x0100
    .equ HIntRamEntry, -0x1200

    .equ VBlankFullUpdateReady, -0x8FC
    .equ RuntimeControlFlags, -0x8FB
    .equ Controller1_Held, -0x8FA
    .equ Controller2_Held, -0x8F9
    .equ Controller1_Pressed, -0x8F8
    .equ Controller2_Pressed, -0x8F7
    .equ Controller1_Released, -0x8F6
    .equ Controller2_Released, -0x8F5
    /* Per-pad views: each field pair interleaves controller 1 then 2. */
    .equ ControllerSample_Held, 0
    .equ ControllerSample_Pressed, Controller1_Pressed-Controller1_Held
    .equ ControllerSample_Released, Controller1_Released-Controller1_Held
    .equ DeferredSoundDelay, -0x89E
    .equ DeferredSoundCommand, -0x89C
    .equ SoundDriverUpdateInProgress, -0x8BB
    .equ CommandInterpreterControl, -0x8E0
    .equ DisplayUpdatesEnabled, -0x8AB
    .equ PaletteTransitionStep, -0x8A4
    .equ PaletteTransitionLevel, -0x8A2
    .equ PaletteTransition_FullyFadedLevel, 0x1000 /* level at which the black/white blend is complete */
    /* Same byte as sound_work_ram.inc's SoundPaused: 1=paused, $80=resume. */
    .equ RuntimeControlTransitionCode, -0x7F9
    .equ SoundCommandQueue_Slot0, -0x7F6
    .equ SoundCommandQueue_Slot1, -0x7F5
    .equ SoundCommandQueue_Slot2, -0x7F4
    .equ SoundCommandQueue_Slot3, -0x7F3
    .equ ConsoleVersion, -0xDA
    .equ RandomState, -0xF8
    .equ Controller1_DeviceId, -0xFA
    .equ Controller2_DeviceId, -0xF9
    .equ Controller1_SelectSourceBit, -0xE0
    .equ Controller2_SelectSourceBit, -0xDF
    .equ Controller1_ShotSourceBit, -0xDE
    .equ Controller2_ShotSourceBit, -0xDD
    .equ Controller1_JumpSourceBit, -0xDC
    .equ Controller2_JumpSourceBit, -0xDB
    .equ ControllerBinding_Select, 0
    .equ ControllerBinding_Shot, Controller1_ShotSourceBit-Controller1_SelectSourceBit
    .equ ControllerBinding_Jump, Controller1_JumpSourceBit-Controller1_SelectSourceBit
    .equ OptionsDifficultySetting, -0xF2
    .equ PaletteFadeColor, -0xD8

    /* Active object records published by the object scheduler. */
    .equ ActiveRecordList, -0x1300
    .equ ActiveRecordListCursor, -0x8A8
    .equ ActiveRecordCount, -0x8A6

    /* Eight collision broad-phase lists and their published entry counts. */
    .equ ObjectCollisionList0, -0x4800
    .equ ObjectCollisionList1, -0x4740
    .equ ObjectCollisionList2, -0x4680
    .equ ObjectCollisionList3, -0x45C0
    .equ ObjectCollisionList4, -0x4500
    .equ ObjectCollisionList5, -0x4440
    .equ ObjectCollisionList6, -0x4380
    .equ ObjectCollisionList7, -0x42C0
    .equ ObjectCollisionList0Count, -0x8CC
    .equ ObjectCollisionList1Count, -0x8CA
    .equ ObjectCollisionList2Count, -0x8C8
    .equ ObjectCollisionList3Count, -0x8C6
    .equ ObjectCollisionList4Count, -0x8C4
    .equ ObjectCollisionList5Count, -0x8C2
    .equ ObjectCollisionList6Count, -0x8C0
    .equ ObjectCollisionList7Count, -0x8BE

    /* VDP command scratch and transfer queue cursors. */
    .equ VdpControlCommandScratch, -0x900
    .equ VdpControlCommandScratch_LowWord, -0x8FE
    .equ VdpDmaQueue_Cursor, -0x8F4
    .equ VdpDmaStaging_Cursor, -0x8F2
    .equ HScrollDmaSource, -0x8F0
    .equ VScrollDmaSource, -0x8EC
    /* Reset installs these fixed staging bases; scroll writers follow the
     * pointers above, which a scene may redirect. */
    .equ HScrollDefaultBuffer, -0x1C00
    .equ VScrollDefaultBuffer, -0x1400
    /* Set only by blocking command-list VRAM chunks; cleared by VBlank. */
    .equ CommandDmaTransferPending, -0x8AC
    .equ VdpDmaQueue_EmptyCursor, -0xC00

    /* Single command slot: control.w at F720, descriptor cursor.l at F724.
     * F722 is raw byte count or bitstream tile count; byte-token work instead
     * uses F730.l as an exclusive source end. Bitstreams overlay it with two
     * words (remaining bits, reservoir). B400 holds byte output or nibble words;
     * B600 is the separate packed-tile DMA buffer. Neither has bounds guards. */
    .equ CommandWorkCount, -0x8DE
    .equ CommandRawByteCount, CommandWorkCount
    .equ CommandTileCount, CommandWorkCount
    .equ CommandDescriptorCursor, -0x8DC
    .equ CommandSourceCursor, -0x8D8
    .equ CommandDestination, -0x8D4
    .equ CommandSourceEnd, -0x8D0
    .equ CommandBitCount, -0x8D0
    .equ CommandBitReservoir, -0x8CE
    .equ CommandDecodeWorkBuffer, -0x4C00
    .equ CommandBitstreamDmaBuffer, -0x4A00

    /* Cached VDP register command words. */
    .equ VdpRegisterCache_Mode1Command, -0x830
    .equ VdpRegisterCache_Mode2Command, -0x82E
    .equ VdpRegisterCache_PlaneACommand, -0x82C
    .equ VdpRegisterCache_WindowCommand, -0x82A
    .equ VdpRegisterCache_PlaneBCommand, -0x828
    .equ VdpRegisterCache_SpriteTableCommand, -0x826
    .equ VdpRegisterCache_Register6Command, -0x824
    .equ VdpRegisterCache_BackdropCommand, -0x822
    .equ VdpRegisterCache_Register8Command, -0x820
    .equ VdpRegisterCache_Register9Command, -0x81E
    .equ VdpRegisterCache_HIntCounterCommand, -0x81C
    .equ VdpRegisterCache_Mode3Command, -0x81A
    .equ VdpRegisterCache_Mode4Command, -0x818
    .equ VdpRegisterCache_HScrollTableCommand, -0x816
    .equ VdpRegisterCache_Register14Command, -0x814
    .equ VdpRegisterCache_AutoIncrementCommand, -0x812
    .equ VdpRegisterCache_PlaneSizeCommand, -0x810
    .equ VdpRegisterCache_WindowHPosCommand, -0x80E
    .equ VdpRegisterCache_WindowVPosCommand, -0x80C
    .equ VdpRegisterCache_DmaLengthLowCommand, -0x80A
    .equ VdpRegisterCache_DmaLengthHighCommand, -0x808
    .equ VdpRegisterCache_DmaSourceLowCommand, -0x806
    .equ VdpRegisterCache_DmaSourceMidCommand, -0x804
    .equ VdpRegisterCache_DmaSourceHighCommand, -0x802

    /* Low-byte views of cached VDP register command words. */
    .equ VdpRegisterCache_Mode1Value, -0x82F
    .equ VdpRegisterCache_Mode2Value, -0x82D
    .equ VdpRegisterCache_PlaneAValue, -0x82B
    .equ VdpRegisterCache_BackdropValue, -0x821
    .equ VdpRegisterCache_HIntCounterValue, -0x81B
    .equ VdpRegisterCache_ScrollModeValue, -0x819
    .equ VdpRegisterCache_WindowHPosValue, -0x80D
    .equ VdpRegisterCache_WindowVPosValue, -0x80B
    .equ VdpRegisterCache_DmaLengthLowValue, -0x809
    .equ VdpRegisterCache_DmaLengthHighValue, -0x807
    .equ VdpRegisterCache_DmaSourceLowValue, -0x805
    .equ VdpRegisterCache_DmaSourceMidValue, -0x803
    .equ VdpRegisterCache_DmaSourceHighValue, -0x801

    .equ PlayerRecordTypeTableOffset, -0x5DFE
    .equ StageSelectionOffset, -0x5DFC
    .equ StageEntryOption, -0x5DFA
    /* Zero starts at the opening; four selects a later loader route when present. */
    .equ StageEntryOption_Opening, 0x0000
    .equ StageEntryOption_Alternate, 0x0004
    /* Seven persistent route words; slot address = base + StageSelectionOffset/2. */
    .equ StagePersistentEntryOptions, -0x5DEE       /* Ancient Ruins, $FFFFA212 */
    .equ UndergroundMinePersistentEntryOption, StagePersistentEntryOptions+0x02
    .equ FlyingBattleshipPersistentEntryOption, StagePersistentEntryOptions+0x04
    .equ DicePalacePersistentEntryOption, StagePersistentEntryOptions+0x06
    .equ Stage5_PersistentEntryOption, StagePersistentEntryOptions+0x08
    .equ SpaceflightPersistentEntryOption, StagePersistentEntryOptions+0x0A
    .equ FinalStagePersistentEntryOption, StagePersistentEntryOptions+0x0C
    .equ DifficultySetting, -0x5DF6
    /* Settings in OPTIONS order (OptionsMenu_DifficultyTextTable), word steps. */
    .equ Difficulty_Easy, 0
    .equ Difficulty_Normal, 2
    .equ Difficulty_Hard, 4
    .equ Difficulty_Expert, 6
    .equ RunningRank, -0x5DF4
    /* Eight increasing combat-rank levels (native combat_rank.h), stride 2. */
    .equ RunningRank_Step, 2
    .equ RunningRank_Level0, 0x0
    .equ RunningRank_Level1, 0x2
    .equ RunningRank_Level2, 0x4
    .equ RunningRank_Level3, 0x6
    .equ RunningRank_Level4, 0x8
    .equ RunningRank_Level5, 0xA
    .equ RunningRank_Level6, 0xC
    .equ RunningRank_Level7, 0xE
    .equ RunningRank_Max, RunningRank_Level7
    .equ ObjectPlacementListCursor, -0x5DF2
    .equ GameStateFrameCounter, -0x5D80
    .equ GameStateFrameCounter_LowByte, -0x5D7F
    /* State-frame counter bits: bit N toggles every 2^N frames. */
    .equ GameStateFrame_ParityBit, 0
    .equ GameStateFrame_2FrameToggleBit, 1
    .equ GameStateFrame_16FrameToggleBit, 4
    .equ GameStateFrame_32FrameToggleBit, 5
    .equ GameStateCountdown, -0x5D7E
    .equ GameStateTableOffset, -0x5D7C
    .equ GameStateSubstate, -0x5D7A
    .equ GameStateAuxiliaryState, -0x5D78
    .equ MenuSelectionOffset, -0x5D76
    .equ OptionsMusicTestCommand, -0x5D74
    .equ OptionsMusicTestCommandByte, -0x5D73
    .equ OptionsSoundEffectTestCommand, -0x5D72
    .equ OptionsSoundEffectTestCommandByte, -0x5D71
    .equ PlayerModeSelectionOffset, -0x5D70
    .equ OptionsControlConfigSelectionOffset, -0x5D6A
    .equ PlayerPairArrangementOffset, -0x5D68
    /* Spaceflight publishes 4/8/12; linked driver consumes and clears the handoff. */
    .equ SpaceflightLinkedPlayerHandoff, -0x5674
    .equ CompletedStageMask, -0x5DF8
    .equ SavedPlayer1ShotVariant, -0x5DE0
    .equ SavedPlayer2ShotVariant, -0x5DDE
    .equ SavedPlayer1Weapon, -0x5DDC
    .equ SavedPlayer2Weapon, -0x5DDA
    .equ PendingStageMonitorTransitionMask, -0x5DD8
    /* Stage/boss code sets bit 7 to request the normal stage-clear fade. */
    .equ StageClearRequestFlags, -0x5FFE
    .equ StageClear_RequestBit, 7
    /* Gameplay counts this word down before starting the stage-clear fade. */
    .equ StageClearTransitionDelay, -0x5FDA
    /* Shared scene-exit handshake. Bosses publish completion in bit 0,
     * presentation controllers release player exits in bit 1, and stage
     * scripts mark the clear sequence active in bit 7. */
    .equ SceneTransitionFlags, -0x5FD8
    .equ SceneTransitionPhase, -0x5FD6
    .equ SceneTransition_PrimaryEventCompleteBit, 0
    .equ SceneTransition_SecondaryEventCompleteBit, 1
    .equ SceneTransition_StageClearRunningBit, 7
    .equ AttractDemoVariantOffset, -0xF4
    .equ DemoInputRecordingEnabled, -0xD9

    /*
     * Game-specific byte offsets consumed by the player-record selection
     * tables. These are not hardware registers or general engine modes.
     */
    .equ PlayerRecordTypeSet_Standard, 0x0000
    .equ PlayerRecordTypeSet_MineCart, 0x0004
    .equ PlayerRecordTypeSet_LinkedPair, 0x000C
    .equ PlayerShotVariant_Free, 0x0000
    .equ PlayerShotVariant_Fixed, 0x0004
    .equ PlayerShotVariant_ToggleMask, 0x0004

    /* Four-byte offsets into the top-level game-state dispatch table. */
    .equ GameState_RegionMismatch, 0x00
    .equ GameState_SegaLogo, 0x04
    .equ GameState_TitleMenu, 0x08
    .equ GameState_OptionsMenu, 0x0C
    .equ GameState_AttractLoad, 0x10
    .equ GameState_AttractGameplay, 0x14
    .equ GameState_AttractDemo, 0x18
    .equ GameState_PlayerSelectLoad, 0x1C
    .equ GameState_PlayerSelect, 0x20
    .equ GameState_StageSelectLoad, 0x24
    .equ GameState_StageSelect, 0x28
    .equ GameState_SmasherChallengeBriefing, 0x2C
    .equ GameState_SpaceflightBriefing, 0x30
    .equ GameState_StageEntry, 0x34
    .equ GameState_Gameplay, 0x38
    .equ GameState_GameOver, 0x3C
    .equ GameState_StageComplete, 0x40
    .equ GameState_Ending, 0x44
    .equ GameState_TreasureLogo, 0x48
    .equ GameState_OpeningStory, 0x4C
    .equ GameState_TitleMenuAlias, 0x50
    .equ GameState_Practice, 0x54          /* --practice only: extra/practice */
    /* --practice only: settings and state for extra/practice/practice.s. Only
     * boot clears this block; the original game never touches it. */
    .equ Practice_Ram, -0x5D40             /* $FFFFA2C0..$FFFFA2FF */
    .equ Practice_Magic, Practice_Ram+0x00 /* word: practice settings initialized */
    .equ Practice_Settings, Practice_Ram+0x02 /* one byte per practice menu row, 16 */
    .equ Practice_MagicValue, 0x5052       /* "PR" */
    .equ Practice_LagFrames, Practice_Ram+0x1E /* word: VBlanks that skipped game logic */
    /* --extra-controls only: the OPTIONS switches and the 6-button samples
     * of extra/controls/extra_controls.s, in the same boot-cleared block. */
    .equ ExtraControls_Ram, Practice_Ram+0x30 /* $FFFFA2F0..$FFFFA2F5 */

    /* Shared scene and front-end state machines. */
    .equ ScenePrimarySequenceStep, -0x56B0
    .equ SceneSecondarySequenceStep, -0x56AE
    /* Player-space limits configured by stage and front-end loaders. The
     * standard player treats a zero lower-fall Y as disabled; the four clamps
     * are gated by playerBoundarySurfaceFlags. PlayfieldBoundary* is separate. */
    .equ PlayerLowerFallBoundaryY, -0x5FE4
    .equ PlayerBoundaryLeftX, -0x5FE2
    .equ PlayerBoundaryRightX, -0x5FE0
    .equ PlayerBoundaryTopY, -0x5FDE
    .equ PlayerBoundaryBottomY, -0x5FDC
    .equ BannerMode, -0x7F3E
    .equ BannerTimingMask, -0x7F3C
    /* The banner draws on frames where BannerTimer & BannerTimingMask is zero. */
    .equ BannerTiming_Steady, 0
    .equ BannerTiming_Blink, 8
    .equ BannerTimer, -0x7F3A
    .equ HIntBackdropSweepEnabled, -0x8BA
    .equ HIntModeTableOffset, -0x8B6
    .equ HIntSetupPhase, -0x8B2
    .equ HIntSetup_InstallPhase, 0 /* first phase installs the mode's RAM handler */
    .equ HIntRuntimePhase, -0x8B0
    .equ HIntMode5_SuppressDisplayRestore, -0x89B

    /* Byte offsets into the eight-entry H-Interrupt mode table. */
    .equ HIntMode_Disabled, 0x00
    .equ HIntMode_VScrollPlaneA, 0x04
    .equ HIntMode_HVScrollSequence, 0x08
    .equ HIntMode_VScrollPlaneB, 0x0C
    .equ HIntMode_VScrollPlaneBBuffered, 0x10
    .equ HIntMode_StoryDisplaySplit, 0x14
    .equ HIntMode_StreamCramColor, 0x18
    .equ HIntMode_VScrollPlaneAEvery8Lines, 0x1C
    .equ SegaLogoEffectActive, -0x7F86
    .equ SegaLogoEffectFrameIndex, -0x7F84
    .equ SegaLogoEffectStateOffset, -0x7F82
    /* SEGALogo_EffectPhaseTable entries, by handler. */
    .equ SEGALogo_Phase_Reveal, 0x00
    .equ SEGALogo_Phase_Hold, 0x04
    .equ SEGALogo_Phase_Contract, 0x08
    .equ SEGALogo_Phase_Repeat, 0x0C
    .equ SEGALogo_Phase_Finish, 0x10
    .equ SEGALogo_Phase_Idle, 0x14
    .equ TextLineVerticalOffset, -0x89A

    /* Palette transition source and destination buffers. */
    .equ CurrentPaletteBuffer, -0x1D00
    .equ TargetPaletteBuffer, -0x1C80

    /* Angle-follow construction, slots and history views belong to
     * objects/angle_follow_fields.inc; scene-specific overlays stay local. */
    /* Shared MotionWave builder: Begin writes, BuildNextChunk reads/advances.
     * Scene-local workspace, mutually exclusive with other $80xx views. */
    .equ MotionWave_CenterPointer, -0x7F90
    .equ MotionWave_Amplitude, -0x7F8C
    .equ MotionWave_Progress, -0x7F8A
    /* Rank service publishes; scene timing and melee timing consume this word.
     * Expert's rank update leaves the cache unchanged. */
    .equ RunningRankSpeed, -0x7F40
    .equ SevenForce_SceneRandomPhase, SceneWorkspace8000+0x1200
    .equ SevenForce_SceneTimer, SceneWorkspace8000+0x1202
    .equ SevenForce_SceneAngle, SceneWorkspace8000+0x120A
    .equ SevenForce_ScenePulse, SceneWorkspace8000+0x1218
    .equ SevenForce_SceneSpawnCount, SceneWorkspace8000+0x121A
    .equ SevenForce_ScenePhaseOffset, SceneWorkspace8000+0x121C
    .equ SevenForce_SceneSetupScratchLow, SceneWorkspace8000+0x121E
    .equ SevenForce_SceneSetupScratchHigh, SceneWorkspace8000+0x1220
    .equ SevenForce_SceneFadePhase, SceneWorkspace8000+0x1236
    /* The selection and angle-follow loaders mirror line 3 colour 9 in both buffers. */
    .equ PaletteBuffer_Line3Color9Offset, 0x72
    .equ PaletteBuffer_Line2Color9Offset, 0x52
    .equ PaletteBuffer_TargetMirrorOffset, TargetPaletteBuffer-CurrentPaletteBuffer
    /* Effect overlay in SceneWorkspace8000: high four line-mask bits select
     * lines 0..3. PaletteEffectStep is a CHANNEL mask (bits 15..13), not a time
     * step. Values are signed level offsets for fade, or XOR levels for tint. */
    .equ PaletteEffectLineMask, -0x7FFE
    .equ PaletteEffect_Line0, 0x8000
    .equ PaletteEffect_Lines0To2, 0xE000
    .equ PaletteEffect_AllLines, 0xF000
    .equ PaletteEffectStep, -0x7FF6
    .equ PaletteEffect_AllChannels, 0xE000
    .equ PaletteEffectLine0Value, -0x7FEC
    .equ PaletteEffectLine1Value, -0x7FEA
    .equ PaletteEffectLine2Value, -0x7FE8
    .equ PaletteEffectLine3Value, -0x7FE6

    /* Options-menu line-scroll and palette animation workspace. */
    .equ OptionsVisualPhase, -0x7FD4
    .equ OptionsVisualLaneOrigin, -0x7FD2
    .equ OptionsVisualInputParameter, -0x7FD0
    .equ OptionsVisualLane0Scale, -0x7FCE
    .equ OptionsVisualLane1Scale, -0x7FCC
    .equ OptionsVisualPalettePhase0, -0x7FC0
    .equ OptionsVisualPalettePhase1, -0x7FBE
    .equ OptionsVisualPalettePhase2, -0x7FBC
    .equ OptionsVisualScrollWorkBuffer, -0x6C00
    .equ OptionsVisualScrollPreviousBuffer, -0x6A00
    .equ OptionsMenuHorizontalOffset, -0x1C00

    /* Active players and alternating screen-shake offsets. */
    .equ ActivePlayerMask, -0x5E00
    .equ SceneFrameCounter, -0x6000
    /* Phase-local raw-sprite/banner workspace, not an object-record list. */
    .equ SceneFrameScratchA100, -0x5F00
    .equ SceneFrameCounter_LowByte, -0x5FFF
    /* Frame-counter bits: bit N toggles every 2^N frames. */
    .equ SceneFrame_ParityBit, 0
    .equ SceneFrame_2FrameToggleBit, 1
    .equ SceneFrame_4FrameToggleBit, 2
    .equ SceneFrame_8FrameToggleBit, 3
    .equ SceneFrame_16FrameToggleBit, 4
    .equ SceneFrame_32FrameToggleBit, 5
    .equ SceneFrame_64FrameToggleBit, 6
    .equ ScreenShakeXCountdown, -0x5FF0
    .equ ScreenShakeXOffset, -0x5FEE
    .equ ScreenShakeYCountdown, -0x5FEC
    .equ ScreenShakeYOffset, -0x5FEA

    /* Fixed player records and the dedicated auxiliary object record. */
    .equ Player1Record, -0x5C00
    .equ Player2Record, -0x5A00
    .equ AuxiliaryObjectRecord, -0x5800

    /* Half-open $60-byte object-record pool ranges. */
    .equ AuxiliaryObjectPoolsStart, -0x4040  /* $FFFFBFC0 */
    /* Per-player allocator windows and fixed muzzle slots within the shared
     * auxiliary scheduler range. Pool ends are excluded from allocation. */
    .equ Player1AuxiliaryPoolEnd, -0x3D40    /* $FFFFC2C0 */
    .equ Player2AuxiliaryPoolStart, -0x3C80  /* $FFFFC380 */
    .equ Player2AuxiliaryPoolEnd, -0x3980    /* $FFFFC680 */
    .equ Player1MuzzleFlashRecord, -0x3CE0   /* $FFFFC320 */
    .equ Player2MuzzleFlashRecord, -0x3920   /* $FFFFC6E0 */
    .equ MainObjectPoolStart, -0x3800        /* $FFFFC800 */
    .equ MainObjectPoolC800End, -0x3680            /* $FFFFC980, half-open */
    .equ FixedRecordC980, -0x3680            /* $FFFFC980 */
    .equ FixedRecordC9E0, -0x3620            /* $FFFFC9E0 */
    .equ Stage5ArticulatedGiantSoldierAnchorRecord, -0x2480 /* $FFFFDB80 */
    .equ MainObjectPoolEnd, -0x2000          /* $FFFFE000 */
    /* Scene constructors seed this word to trigger selected object exits.
     * The main scheduler decrements nonnegative values, including zero -> -1;
     * each handler owns its sign/zero/positive gate interpretation. */
    .equ ObjectPoolRetirementCountdown, -0x7F74 /* $FFFF808C */
    .equ ObjectPoolCE00Start, -0x3200
    .equ ObjectPoolD400Start, -0x2C00
    .equ ObjectPoolDE80Start, -0x2180

    .equ Player1State, Player1Record+0x04
    .equ Player2State, Player2Record+0x04
    /* 16.16 positions and per-frame motion; word access selects the integer. */
    .equ Player1ScreenX, Player1Record+0x10
    .equ Player1ScreenY, Player1Record+0x14
    .equ Player1MotionX, Player1Record+0x18
    .equ Player1MotionY, Player1Record+0x1C
    .equ Player2ScreenX, Player2Record+0x10
    .equ Player2ScreenY, Player2Record+0x14
    .equ Player2MotionX, Player2Record+0x18
    .equ Player2MotionY, Player2Record+0x1C
    .equ Player1Vitality, Player1Record+0x24
    .equ Player2Vitality, Player2Record+0x24
    /* Five score bytes occupy record offsets +$64..+$68.  The score helpers
       receive the exclusive end address at +$69 for predecrement ABCD. */
    .equ Player1ScoreBcd, Player1Record+0x64
    .equ Player2ScoreBcd, Player2Record+0x64
    .equ Player1ScoreBcdEnd, Player1Record+0x69
    .equ Player2ScoreBcdEnd, Player2Record+0x69
    .equ PackedBcdCounter_LeastSignificantByteOffset, 0x04
    /* Shared score/banner ABCD source: zero prefix then four award bytes.
       End is exclusive; its address is also used by unrelated scene state. */
    .equ PackedBcdAddScratch_LeadingByte, -0x5FFB
    .equ PackedBcdAddScratch_Digits, PackedBcdAddScratch_LeadingByte+1
    .equ PackedBcdAddScratch_End, PackedBcdAddScratch_LeadingByte+5
    .equ Player1InputProviderOffset, Player1Record+0x74
    .equ Player2InputProviderOffset, Player2Record+0x74
    .equ Player1PressedInput, Player1Record+0x6A
    .equ Player2PressedInput, Player2Record+0x6A
    .equ Player1HudUpdateFlags, Player1Record+0x81
    .equ Player2HudUpdateFlags, Player2Record+0x81
    .equ Player1SurfaceContact, Player1Record+0x82
    .equ Player2SurfaceContact, Player2Record+0x82
    .equ Player1SelectionStep, Player1Record+0xC8
    .equ Player2SelectionStep, Player2Record+0xC8
    .equ Player1HudEntryMarker, Player1Record+0xD6
    .equ Player2HudEntryMarker, Player2Record+0xD6
    /* Only bit 7 of these shared +$C0 words is identified: encounter transition. */
    .equ Player1EncounterTransitionField, Player1Record+0xC0
    .equ Player2EncounterTransitionField, Player2Record+0xC0
    .equ PlayerEncounterTransitionLatchBit, 7
    .equ LivingPlayerMask, -0x7F1A
    .equ ActivePlayer1Mask, 1
    .equ ActivePlayer1Bit, 0
    .equ ActivePlayer2Bit, 1
    .equ ActivePlayer2Mask, 1<<ActivePlayer2Bit
    .equ ActivePlayerBothMask, ActivePlayer1Mask|ActivePlayer2Mask

    /* Scene and map camera coordinates and velocities (16.16 fixed point). */
    .equ SceneCamera_PlaneA_X, -0x5700
    .equ SceneCamera_PlaneA_Y, -0x56FC
    .equ SceneCamera_PlaneB_X, -0x56F8
    .equ SceneCamera_PlaneB_Y, -0x56F4
    .equ SceneCamera_PlaneA_VelocityX, -0x56F0
    .equ SceneCamera_PlaneA_VelocityY, -0x56EC
    .equ SceneCamera_PlaneB_VelocityX, -0x56E8
    .equ SceneCamera_PlaneB_VelocityY, -0x56E4
    .equ MapCamera_PlaneA_X, -0x56E0
    .equ MapCamera_PlaneA_Y, -0x56DC
    .equ MapCamera_PlaneB_X, -0x56D8
    .equ MapCamera_PlaneB_Y, -0x56D4
    .equ MapCamera_PlaneA_VelocityX, -0x56D0
    .equ MapCamera_PlaneA_VelocityY, -0x56CC
    .equ MapCamera_PlaneB_VelocityX, -0x56C8
    .equ MapCamera_PlaneB_VelocityY, -0x56C4

    /* Shared per-line Q16.16 state: Spaceflight adds deltas, Ending subtracts
     * them, Final Stage also accelerates or reseeds them from native profiles. */
    .equ SceneLineScrollOffsets, -0x55A0
    .equ SceneLineScrollDeltas, -0x51A0
    .equ SceneLineScroll_RowCount, 200
    /* 40x3 visible Window words, filled with the blank HUD tile at entry. */
    .equ PlayerHudWindowShadow, -0x4E00

    /* Scene map resources populated by scene command streams. Expanded maps
     * are 64x64 foreground / 64x32 background VDP word cells. Collision
     * attributes are bytes indexed by the
     * low 11 tile-word bits; query tables require initialized bytes < $80. */
    .equ WorkRamStart, -0x10000
    .equ SceneMap_ForegroundExpandedTileMap, -0x10000
    .equ SceneMap_ForegroundMetatileDefinitions, -0xC000
    .equ SceneMap_ForegroundChunks, -0xA000
    .equ SceneMap_ForegroundScreenLayout, -0x9000
    .equ SceneMap_BackgroundExpandedTileMap, -0xE000
    .equ SceneMap_BackgroundMetatileDefinitions, -0xD000
    .equ SceneMap_BackgroundChunks, -0x9800
    .equ SceneMap_BackgroundScreenLayout, -0x8C00
    .equ SceneMap_CollisionAttributes, -0x8800
    /* Expanded-ring geometry shared by the compositor and edge streamer.
     * Metatiles are four rows of four tile WORDs; a foreground half holds
     * the 32 rows uploaded to the VDP at once. */
    .equ SceneMap_TileWordBytes, 2
    .equ SceneMap_TilePairBytes, 2*SceneMap_TileWordBytes
    .equ SceneMap_TileRowBytes, 64*SceneMap_TileWordBytes
    .equ SceneMap_MetatileRowBytes, 4*SceneMap_TileWordBytes
    .equ SceneMap_MetatileRows, 4
    .equ SceneMap_ForegroundHalfBytes, 32*SceneMap_TileRowBytes
    /* Scene-local overlay workspace; not a composed plane name table. */
    .equ SceneWorkspace8000, -0x8000
    .equ SceneWorkspace8000_Bytes, 0x2000

    /* Integer collision origins: SceneCamera Plane A high words minus $80.
     * Queries add these to scene coordinates and wrap over a 512px window. */
    .equ CollisionMapOriginX, -0x56AC
    .equ CollisionMapOriginY, -0x56AA
    .equ SceneEventFlags, -0x56A8
    /* A stage script sets bit 7 to hand a scene event to the external controller and waits
     * for the byte to clear; bit 0 holds the fixed-camera step and is cleared with the request. */
    .equ SceneEvent_FixedCameraBit, 0
    .equ SceneEvent_RequestBit, 7
    .equ MineCartLinkedMotionX, -0x5690
    .equ MineCartLinkedMotionY, -0x568C
    .equ PlayerVelocityClampX, -0x5688
    .equ PlayerVelocityClampY, -0x5684
    .equ PlaneA_ScrollControlFlags, -0x56A6
    .equ PlaneB_ScrollControlFlags, -0x56A5
    /* Per-plane scroll control: bit 7 = the scene owns the H-scroll rows, bit 6 = the V-scroll columns. */
    .equ PlaneScroll_ManualVerticalBit, 6
    .equ PlaneScroll_ManualHorizontalBit, 7
    .equ PlaneScroll_ManualVertical, 1<<PlaneScroll_ManualVerticalBit
    .equ PlaneScroll_ManualHorizontal, 1<<PlaneScroll_ManualHorizontalBit
    .equ PlaneScroll_ManualBothAxes, PlaneScroll_ManualHorizontal|PlaneScroll_ManualVertical

    /* Both planes: suppress edge production; reserve selected V/H buffer
     * lanes for scene-owned effects. Plane A alone selects two-row/two-column
     * DMA at bits 5/4. These are bit indices, not flag masks. */
    .equ SceneScroll_SuppressVerticalEdgesBit, 2
    .equ SceneScroll_SuppressHorizontalEdgesBit, 3
    .equ SceneScroll_ForegroundColumnPairBit, 4
    .equ SceneScroll_ForegroundRowPairBit, 5
    .equ SceneScroll_ExternalVerticalBufferBit, 6
    .equ SceneScroll_ExternalHorizontalBufferBit, 7
    .equ PlaneScroll_Auto, 0x0
    .equ SceneScroll_ForegroundPair, (1<<SceneScroll_ForegroundColumnPairBit)|(1<<SceneScroll_ForegroundRowPairBit)
    .equ PlaneScroll_ManualVerticalForegroundPair, PlaneScroll_ManualVertical|SceneScroll_ForegroundPair
    .equ PlaneScroll_ManualHorizontalForegroundPair, PlaneScroll_ManualHorizontal|SceneScroll_ForegroundPair

    /* Movable 16.16 playfield endpoints. Mine scene code moves/exchanges the
     * longwords; boundary queries read only their signed integer high words.
     * Equal endpoints disable an axis; order is directional, not min/max. */
    .equ PlayfieldBoundaryX0, -0x56A0
    .equ PlayfieldBoundaryY0, -0x569C
    .equ PlayfieldBoundaryX1, -0x5698
    .equ PlayfieldBoundaryY1, -0x5694

    /* Sprite attribute-table construction state used by HUD setup. */
    .equ SpriteRendererFrameActive, -0x8BC
    .equ SpriteRendererEmittedEntryCount, -0x4200
    .equ SpriteRendererRemainingEntryCapacity, -0x41FF
    .equ SpriteRendererSatWriteCursor, -0x41FE
    /* Sprite renderer repacks the 256-byte $FFFFBE04..$FFFFBF03 bucket block
     * in place as 64-byte Heads, 64-word Tails, and a 2-byte InitSentinel. */
    .equ SpriteRendererPriorityBucketHeads, -0x41FC
    .equ SpriteRendererPriorityBucketTails, -0x41FA
    .equ SpriteRendererReservedEntryCount, -0x8AA
    .equ SpriteAttributeBuffer, -0x2000
    /* Banner and vitality-digit helpers author raw SAT streams here before
     * appending them to the renderer. This is shared scratch, not HUD-owned. */
    .equ SpriteRawEntryScratch, -0x7E00

    /* Byte view sampled directly by lightweight object AI. */
    .equ RandomState_Byte1, -0xF7
    .equ RandomState_Byte2, -0xF6
    .equ RandomState_Byte3, -0xF5

    /* Global banner/caption workspace. Views are selected by BannerMode;
     * do not treat the reused words as one permanent record layout. */
    .equ BannerMessageListCursor, -0x7F38
    .equ BannerRawEntryWriteCursor, -0x7F34
    .equ BannerGlyphCursor, -0x7F32
    .equ BannerBonusPackedBcd, BannerGlyphCursor
    .equ BannerStageClearExpansionPhase, BannerGlyphCursor
    .equ BannerGlyphX, -0x7F2E
    .equ BannerStageClearAngle, BannerGlyphX
    .equ BannerGlyphY, -0x7F2C
    .equ BannerStageClearRadius, BannerGlyphY
    .equ BannerBossRecord, -0x7F2A
    .equ BannerBonusScoreTarget, BannerBossRecord
    .equ BannerStageClearPieceMultiplier, BannerBossRecord
    .equ BannerHeldInputMirror, -0x7F20
    .equ BannerPressedInputMirror, -0x7F1E
    .equ BannerInputInhibit, -0x7F1C
    .equ BannerBPressSeen, -0x7F16
    /* Same word is a reveal interval in paced mode and a flash mask in $28. */
    .equ BannerRevealInterval, BannerTimingMask
    /* A single raw SAT row in the phase-local A100 scratch block. */
    .equ BannerSingleEntryScratch, SceneFrameScratchA100
    .equ BannerSingleEntryY, BannerSingleEntryScratch
    .equ BannerSingleEntrySizeAndLink, BannerSingleEntryScratch+2
    .equ BannerSingleEntryTile, BannerSingleEntryScratch+4
    .equ BannerSingleEntryX, BannerSingleEntryScratch+6
    .equ BannerSingleEntryEnd, BannerSingleEntryScratch+8

    /* Performance-branch Work RAM reservations (620 B total; unused in the
     * original ROM and zeroed automatically during screen initialization):
     * - $FFFFA940..$FFFFA947 (8 B): cleared by SceneCameraState_Clear ($A900+$100)
     * - $FFFFE800..$FFFFE877 (112 B), $FFFFE900..$FFFFE9FF (256 B), and
     *   $FFFFEB00..$FFFFEBEF (240 B): cleared by VdpDmaSourceBufferE400_Clear ($E400+$800)
     * - $FFFFF768..$FFFFF76B (4 B): cleared by InputAndVdpBookkeeping_Clear ($F700+$D0) */
    .equ SceneScroll_LastPlaneAXKey, -0x56C0     /* $FFFFA940 */
    .equ SceneScroll_LastPlaneAYKey, -0x56BE     /* $FFFFA942 */
    .equ SceneScroll_LastPlaneBXKey, -0x56BC     /* $FFFFA944 */
    .equ SceneScroll_LastPlaneBYKey, -0x56BA     /* $FFFFA946 */
    .equ HScrollCellPackPlaneA, -0x1800          /* $FFFFE800..$FFFFE837 (28 words) */
    .equ HScrollCellPackPlaneB, -0x17C0          /* $FFFFE840..$FFFFE877 (28 words) */
    .equ Finale_AnimStripRowBuf, -0x1700         /* $FFFFE900..$FFFFE9FF (4 x 64 B) */
    .equ SpriteCacheShadow_Base, -0x1500         /* $FFFFEB00..$FFFFEBEF (3 x 80 B) */
    .equ SpriteRendererDmaEntryCount, -0x898     /* $FFFFF768 */
    .equ Finale_AnimStripState, -0x897           /* $FFFFF769 */
    .equ Finale_PlaneBArenaBlockState, -0x896    /* $FFFFF76A */
    .equ Stage5_PalettePulseState, -0x895        /* $FFFFF76B */

    .endif
