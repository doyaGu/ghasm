/* MODULE OWNERSHIP */
/* @module flying_battleship_finale_controller $03D4B2 $03F564 */
/* @region m68k_code flying_battleship_finale_controller_update $03D4B2 $03D516 */
/* @region pointer_table flying_battleship_finale_controller_lifecycle_phase_table $03D516 $03D55E */
/* @region m68k_code flying_battleship_finale_controller_scene_setup $03D55E $03DA3A */
/* @region structured_data orange_boss_tile_command_list $03DA3A $03DA44 */
/* @region m68k_code orange_boss_battle_and_defeat $03DA44 $03DC1C */
/* @region pointer_table orange_boss_defeat_bounce_lifecycle_phase_table $03DC1C $03DC28 */
/* @region m68k_code orange_boss_defeat_bounce $03DC28 $03DE50 */
/* @region pointer_table orange_boss_lifecycle_phase_table $03DE50 $03DEB8 */
/* @region structured_data orange_boss_height_by_difficulty $03DEB8 $03DEC0 */
/* @region m68k_code orange_boss_lifecycle_phase_handlers $03DEC0 $03EB3A */
/* @region structured_data orange_boss_move_script_a $03EB3A $03EB5C */
/* @region m68k_code orange_boss_rank_adjusted_lifecycle_timer_setup $03EB5C $03EB72 */
/* @region structured_data orange_boss_difficulty_bias $03EB72 $03EB82 */
/* @region m68k_code orange_boss_scene_deformation_helpers $03EB82 $03F1FA */
/* @region pointer_table orange_boss_secondary_motion_phase_table $03F1FA $03F20E */
/* @region m68k_code orange_boss_secondary_motion_phase_handlers $03F20E $03F526 */
/* @region structured_data orange_boss_secondary_tile_command_list $03F526 $03F530 */
/* @region m68k_code orange_boss_projection_record_spawn $03F530 $03F564 */
/* @external AppearanceScript_BurstPal0Flicker $0563EE */
/* @external AppearanceScript_BurstPal3 $05663A */
/* @external CommandStream_Setup $002478 */
/* @external FlyingBattleship_SmashSceneResourceCommands $0092A4 */
/* @external FlyingBattleship_OrangeSceneResourceCommands $0092CE */
/* @external BannerMessageLists $0398F0 */
/* @external DeltaToNearerPlayer $029F7A */
/* @external FindFreeRecordAndClearOne_D400 $055F84 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external SceneMap_ClearForegroundTileMap $002B82 */
/* @external FlyingBattleshipFinale_SecondaryTiles_VRAM51C0 $0F38FC */
/* @external FlyingBattleshipFinale_TransitionTiles_VRAM6000 $0FB66A */
/* @external SmashDaisaku_Update $02F804 */
/* @external SmashDaisaku_InitializeFlyingBattleshipPhase $02FB5A */
/* @external PackedSpriteFrame_FlyingBattleshipFinaleController_01 $0E0954 */
/* @external PackedSpriteFrame_FlyingBattleshipFinaleController_02 $0E097E */
/* @external PackedSpriteFrame_FlyingBattleshipFinaleController_03 $0E0996 */
/* @external SpriteAnimation_SmashDaisakuCached_07 $0CFF98 */
/* @external SpriteAnimation_SmashDaisakuCached_06 $0CFF2C */
/* @external SpriteAnimation_SmashDaisakuCached_10 $0D027C */
/* @external SpriteAnimation_SmashDaisakuCached_05 $0CFE68 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase $0BFCC6 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation $0BFC96 */
/* @external SharedWordTimedSpriteMapping_Idle $0C0022 */
/* @external SharedWordTimedSpriteMapping_Final $0BFB62 */
/* @external SharedWordTimedSpriteMapping_Entry $0BFB06 */
/* @external SharedWordTimedSpriteMapping_FinalContinuation $0BFBF6 */
/* @external SharedWordTimedSpriteMapping_FinalDescent $0BFC2E */
/* @external SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact $0BFC66 */
/* @external OrangeBossCachedFrame_LeapLanding $0BFF2E */
/* @external OrangeBossCachedFrame_SweepPhaseA $0BFCFE */
/* @external OrangeBossCachedFrame_SweepPhaseB $0BFD2E */
/* @external SharedWordTimedSpriteMapping_OrangeBossMoveScriptA $0BFDE6 */
/* @external SharedWordTimedSpriteMapping_OrangeBossMoveScriptB $0BFE76 */
/* @external OrangeBossCachedFrame_DefeatFall $0BFEDE */
/* @external SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease $0BFD56 */
/* @external SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery $0BFF5E */
/* @external SharedWordTimedSpriteMapping_Approach $0C007E */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external ImpactTrailRecord_SpawnEveryEightFramesNearPosition $03D342 */
/* @external OrangeBossBattleRadialProjectile_SpawnEvery16Frames $03F618 */
/* @external OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit $03F634 */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external VdpVram_ClearPlaneA $002EB8 */
/* END MODULE OWNERSHIP */
/*
 * Flying Battleship finale: A800 selector $0284, installed at scene-A X $1540.
 * Outer +$04 owns projected scenery, the shared Smash Daisaku handoff and
 * Orange's inner +$56 sequence. Native phase tables use four-byte offsets.
 * A800's cached mappings upload their indexed-PNG tile blobs to VRAM $D800;
 * scene command lists and scroll/block queues feed the shared VDP services.
 * Defeat retires proxies, restores scenery and installs the fixed DE80/DEE0
 * presentation; A800 finally holds rather than retiring itself.
 *
 * Allocation, links and queue capacity are unchecked; original failure paths
 * remain. The unused wide-Y variant has no established scene root. These are
 * maintained descriptive identities, not recovered Treasure source names.
 */

    .section .rom.flying_battleship_finale_controller,"ax",@progbits

    .global FlyingBattleshipFinale_Update
    .global OrangeBoss_ContactFlashDurationByDifficulty
    .global SpawnSceneMotionFlickerRecordEveryOtherFrame
    .global SpawnScriptedAppearanceFallingTrailEveryFourFrames
    .global OrangeBossDefeatFall_Update
    .global OrangeBossDefeatBounce_Update

    .extern AppearanceScript_BurstPal0Flicker
    .extern AppearanceScript_BurstPal3
    .extern CommandStream_Setup
    .extern FlyingBattleship_SmashSceneResourceCommands
    .extern FlyingBattleship_OrangeSceneResourceCommands
    .extern BannerMessageLists
    .extern DeltaToNearerPlayer
    .extern FindFreeRecordAndClearOne_D400
    .extern FindFreeRecord_D400
    .extern SceneMap_ClearForegroundTileMap
    .extern FlyingBattleshipFinale_SecondaryTiles_VRAM51C0
    .extern FlyingBattleshipFinale_TransitionTiles_VRAM6000
    .extern SmashDaisaku_Update
    .extern SmashDaisaku_InitializeFlyingBattleshipPhase
    .extern PackedSpriteFrame_FlyingBattleshipFinaleController_01
    .extern PackedSpriteFrame_FlyingBattleshipFinaleController_02
    .extern PackedSpriteFrame_FlyingBattleshipFinaleController_03
    .extern SpriteAnimation_SmashDaisakuCached_07
    .extern SpriteAnimation_SmashDaisakuCached_06
    .extern SpriteAnimation_SmashDaisakuCached_10
    .extern SpriteAnimation_SmashDaisakuCached_05
    .extern SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase
    .extern SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation
    .extern SharedWordTimedSpriteMapping_Idle
    .extern SharedWordTimedSpriteMapping_Final
    .extern SharedWordTimedSpriteMapping_Entry
    .extern SharedWordTimedSpriteMapping_FinalContinuation
    .extern SharedWordTimedSpriteMapping_FinalDescent
    .extern SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact
    .extern OrangeBossCachedFrame_LeapLanding
    .extern OrangeBossCachedFrame_SweepPhaseA
    .extern OrangeBossCachedFrame_SweepPhaseB
    .extern SharedWordTimedSpriteMapping_OrangeBossMoveScriptA
    .extern SharedWordTimedSpriteMapping_OrangeBossMoveScriptB
    .extern OrangeBossCachedFrame_DefeatFall
    .extern SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease
    .extern SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery
    .extern SharedWordTimedSpriteMapping_Approach
    .extern PaletteFade_SetTargetAndStep
    .extern PickTargetPlayerByFrameBit
    .extern Random_Next
    .extern SoundCommandQueue_Enqueue
    .extern ImpactTrailRecord_SpawnEveryEightFramesNearPosition
    .extern OrangeBossBattleRadialProjectile_SpawnEvery16Frames
    .extern OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit
    .extern VdpDmaQueue_Append4x4Block
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern VdpVram_ClearPlaneA

    .extern SineTable
    .extern CosineTable
    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/flying_battleship.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/flying_battleship_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/trig_wave.inc"
    .include "../../gnu/sound/sound_control.inc"
    .include "../../gnu/game_vdp.inc"

    /* Type-specific views of the finale controller and Orange's behavior record. */
    .equ FlyingBattleshipFinale_LifecyclePhase, 0x04
    /* Outer native-table byte offsets; Orange's separate phase is +$56. */
    .equ FlyingBattleshipFinale_PhaseInstall, 0x00
    .equ FlyingBattleshipFinale_PhaseEventWait, 0x04
    .equ FlyingBattleshipFinale_PhaseArenaEntry, 0x08
    .equ FlyingBattleshipFinale_PhaseSmashInstall, 0x0C
    .equ Finale_PhaseDescentWait, 0x10
    .equ FlyingBattleshipFinale_PhaseDescend, 0x14
    .equ FlyingBattleshipFinale_PhaseRaise, 0x18
    .equ FlyingBattleshipFinale_PhaseSmashWait, 0x1C
    .equ FlyingBattleshipFinale_PhaseSmashExit, 0x20
    .equ Finale_PhaseOrangeWait, 0x24
    .equ FlyingBattleshipFinale_PhaseOrangeCamera, 0x28
    .equ FlyingBattleshipFinale_PhaseOrangeInstall, 0x2C
    .equ FlyingBattleshipFinale_PhaseOrangeBattle, 0x30
    .equ FlyingBattleshipFinale_PhaseDefeatWait, 0x34
    .equ FlyingBattleshipFinale_PhaseFadeOut, 0x38
    .equ FlyingBattleshipFinale_PhaseDefeatBody, 0x3C
    .equ FlyingBattleshipFinale_PhaseRestore, 0x40
    .equ FlyingBattleshipFinale_PhaseHold, 0x44
    .equ Finale_AnchorOrProjY, 0x48
    .equ FlyingBattleshipFinale_ControllerScratchA, 0x52
    .equ FlyingBattleshipFinale_ControllerScratchB, 0x54
    .equ FlyingBattleshipFinale_RuntimeFlags, 0x4C
    .equ FlyingBattleshipFinale_BoundaryFlags, 0x4D
    /* Y >= $150 sets the low band. Bit 5 enables the X limits: right edge at $1B0, left edge below $90. */
    .equ FlyingBattleshipFinale_Boundary_LeftEdgeBit, 2
    .equ FlyingBattleshipFinale_Boundary_RightEdgeBit, 3
    .equ FlyingBattleshipFinale_Boundary_LowBandBit, 4
    .equ FlyingBattleshipFinale_Boundary_ClampXBit, 5
    .equ FlyingBattleshipFinale_RetireDelay, 0x4E
    /* Before Orange installation, +$56 is Smash Daisaku's behavior WORD. */
    .equ FlyingBattleshipFinale_SmashBehaviorFlags, 0x56
    /* High-byte bit 3 of Smash behavior flags: set by SmashDaisaku when final defeat display finishes. */
    .equ FinaleSmash_DefeatDoneBit, 3
    /* PaletteEffectLine0Value targets for defeat white-out and restore. */
    .equ PaletteFade_Normal, 0x00
    .equ PaletteFade_MaxWhite, 0x08
    /* Plane B 256-tick triangle wave: bits 6..3 extract 0..15 step, bit 7 of low byte reverses direction. */
    .equ PlaneBWave_StepMask, 0x78
    .equ PlaneBWave_HalfCycle, 0x80
    /* ProjectionMode: 0 = normal, 1 = Orange charge. */
    .equ ProjMode_Normal, 0x00
    .equ ProjMode_Charge, 0x01
    /* OrangeBoss flash and defeat-fall timer low-byte bits. */
    .equ OrangeFlash_VisibleBit, 0
    .equ OrangeDefeat_VisibleBit, 0
    .equ OrangeDefeat_BobOffsetBit, 2
    /* ProjectionScale 32-bit sign bit. */
    .equ ProjScale_SignBit, 31

    .equ OrangeBoss_LinkedRecord, recCollisionLink40
    .equ OrangeBoss_SceneAnchorY, 0x48
    .equ OrangeBoss_BehaviorFlags, 0x4C
    /* High byte of BehaviorFlags; word bits 8/9/10, NOT boundary byte +$4D. */
    .equ OrangeBoss_ProjectionFlags, 0x4C
    .equ OrangeBoss_Projection_WaveHeightBit, 0
    .equ OrangeBoss_Projection_CosineXBit, 1
    .equ OrangeBoss_Projection_TrackedTrailBit, 2
    .equ OrangeBoss_SceneBoundaryFlags, 0x4D
    /* Set while the projected X lies outside the scene band [$A0,$1A0); cleared each projection. */
    .equ OrangeBoss_Boundary_OutsideSceneBandBit, 0
    /* Set while the boss is in the right half of the scene (X - scene offset >= $120). */
    .equ OrangeBoss_Boundary_RightSceneHalfBit, 6
    /* Set when deck projection adds the battleship scene X delta to recScreenX. */
    .equ OrangeBound_DeckDeltaXBit, 1
    .equ OrangeBound_LeftEdgeBit, FlyingBattleshipFinale_Boundary_LeftEdgeBit
    .equ OrangeBound_RightEdgeBit, FlyingBattleshipFinale_Boundary_RightEdgeBit
    .equ OrangeBound_ClampXBit, FlyingBattleshipFinale_Boundary_ClampXBit
    /* Word-width masks on FlyingBattleshipFinale_RuntimeFlags / OrangeBoss_BehaviorFlags (+$4C). */
    .equ FinaleFlags_ClrEdges, ~((1<<FlyingBattleshipFinale_Boundary_LeftEdgeBit)|(1<<FlyingBattleshipFinale_Boundary_RightEdgeBit)|(1<<FlyingBattleshipFinale_Boundary_LowBandBit))&0xFFFF
    .equ OrangeFlags_None, 0x0000
    .equ OrangeFlags_DeckFollow, 1<<OrangeBound_DeckDeltaXBit
    .equ OrangeFlags_ClampX, 1<<OrangeBound_ClampXBit
    .equ OrangeFlags_DeckClamp, OrangeFlags_ClampX|OrangeFlags_DeckFollow
    .equ OrangeFlags_WaveHeight, 1<<(OrangeBoss_Projection_WaveHeightBit+8)
    .equ OrangeFlags_CosineX, 1<<(OrangeBoss_Projection_CosineXBit+8)
    .equ OrangeFlags_WaveDeck, OrangeFlags_WaveHeight|OrangeFlags_DeckFollow
    .equ OrangeFlags_WaveCos, OrangeFlags_WaveHeight|OrangeFlags_CosineX
    .equ OrangeFlags_ClrWaveCos, ~OrangeFlags_WaveCos&0xFFFF
    .equ OrangeFlags_ClrCosClamp, ~(OrangeFlags_CosineX|OrangeFlags_ClampX)&0xFFFF
    .equ OrangeFlags_ClrDeckClamp, ~OrangeFlags_DeckClamp&0xFFFF
    .equ OrangeFlags_ClrWaveCosDeck, ~(OrangeFlags_WaveCos|OrangeFlags_DeckFollow)&0xFFFF
    .equ OrangeFlags_AnyEdgeMask, (1<<OrangeBoss_Boundary_OutsideSceneBandBit)|(1<<OrangeBound_LeftEdgeBit)|(1<<OrangeBound_RightEdgeBit)
    .equ OrangeBoss_LifecyclePhaseTimer, 0x50
    .equ OrangeBoss_LifecyclePhaseTimerLowByte, 0x51
    .equ OrangeBoss_LifecyclePhase, 0x56
    /* Native longword-table byte offsets, not ordinal state numbers. */
    .equ OrangeBoss_PhaseInstall, 0x00
    .equ OrangeBoss_PhaseSideWait, 0x04
    .equ OrangeBoss_PhaseTraverse, 0x08
    .equ OrangeBoss_PhaseContactWait, 0x0C
    .equ OrangeBoss_PhaseChargePrep, 0x10
    .equ OrangeBoss_PhaseCharge, 0x14
    .equ OrangeBoss_PhaseContactBounce, 0x18
    .equ OrangeBoss_PhaseOffscreenJump, 0x1C
    .equ OrangeBoss_PhaseRecenterFall, 0x20
    .equ OrangeBoss_PhaseCaptureWait, 0x24
    .equ OrangeBoss_PhaseMoveScriptA, 0x28
    .equ OrangeBoss_PhaseMoveScriptB, 0x2C
    .equ OrangeBoss_PhaseRetreat, 0x30
    .equ OrangeBoss_PhaseLeapRise, 0x34
    .equ OrangeBoss_PhaseLeapLand, 0x38
    .equ OrangeBoss_PhaseDefeatInstall, 0x3C
    .equ OrangeBoss_PhaseDefeatBob, 0x40
    .equ OrangeBoss_PhaseDefeatExit, 0x44
    .equ OrangeBoss_PhaseUpperArcPrep, 0x48
    .equ OrangeBoss_PhaseUpperArcRise, 0x4C
    .equ OrangeBoss_PhaseUpperArcLand, 0x50
    .equ OrangeBoss_PhaseWaveSweep, 0x54
    .equ OrangeBoss_PhaseTrackedSpawn, 0x58
    .equ OrangeBoss_PhaseBurstSpawn, 0x5C
    .equ OrangeBoss_PhaseContactRecovery, 0x60
    .equ OrangeBoss_PhaseContactStrike, 0x64
    .equ OrangeBoss_DefeatSavedY, 0x52
    .equ OrangeBoss_MoveScriptCursor, 0x52
    .equ OrangeBoss_PlayerHoldBit, 1
    .equ OrangeBoss_SelectionTimer, 0x58
    .equ OrangeBoss_VisibilityFlashTimer, 0x5A
    .equ OrangeBoss_VisibilityFlashTimerLowByte, 0x5B
    .equ OrangeBoss_EncounterRetryTimer, 0x5C

    .equ OrangeBossDefeatBounce_LifecyclePhase, 0x04
    .equ OrangeBossDefeatFall_LifecyclePhase, 0x04
    /*
     * The defeat presentation uses two fixed records.  The fall record
     * replaces only selector/phase in the second slot when Y is below $130.
     * Bounce uses a retained single-sprite descriptor, VX, priority and XY
     * fractions. Neither constructor clears a record or allocates from D400.
     */
    .equ OrangeBossDefeatFall_Record, 0xDE80
    .equ OrangeBossDefeatBounce_Record, 0xDEE0
    .equ OrangeBossDefeatFall_BounceSpawnScreenY, 0x130
    .equ OrangeBossDefeatBounce_LandingScreenY, 0x12C
    .equ OrangeBossDefeatBounce_GravityStep, 0x3000
    .equ OrangeBounce_SettleVel, 0x6000
    .equ OrangeBossDefeatFall_PhaseActive, 0x04
    .equ OrangeBossDefeatBounce_PhaseAirborne, 0x04
    .equ OrangeBossDefeatBounce_PhaseSettled, 0x08
    .equ OrangeBossDefeatFall_RenderState, (RecControl_RenderEnabled|RecControl_PackedMapping|RecControl_CameraLinked)
    .equ OrangeBossDefeatBounce_RenderState, (RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY)
    /* Single tile $68B comes from the common VRAM $D160 upload. The retained
     * descriptor controls size/offsets; zero describes exactly this one tile. */
    .equ OrangeBossDefeatBounce_TileAttributes, 0x68B|VDP_TilePalette2
    .equ FlyingBattleshipFinale_SceneScrollAnchor_LifecyclePhase, SceneScrollAnchor_LifecyclePhase
    .equ FlyingBattleshipFinale_SceneScrollAnchor_PlacementOption, SceneScrollAnchor_PlacementOption
    .equ Finale_SpawnAppOrLife, 0x48
    .equ OrangeBoss_BurstVelocityX, 0x58
    .equ OrangeBoss_BurstVelocityY, 0x5C
    .equ FinaleFrame_ProjRecord, PackedSpriteFrame_FlyingBattleshipFinaleController_01
    .equ OrangeBossDefeatFall_FallingBodyMappingFrame, PackedSpriteFrame_FlyingBattleshipFinaleController_02
    .equ OrangeFrame_FallBodyAlt, PackedSpriteFrame_FlyingBattleshipFinaleController_03
    /* Two native four-piece frames consume tiles $300..$326 from the 39-tile
     * finale VRAM $6000 upload; record attributes XOR their palette/flip bits. */
    .equ FinaleAnim_OpenDebris, SpriteAnimation_SmashDaisakuCached_07
    .equ FinaleAnim_OpenScroll, SpriteAnimation_SmashDaisakuCached_06
    .equ FlyingBattleshipFinale_ArenaEntryAnimation, SpriteAnimation_SmashDaisakuCached_10
    .equ FinaleAnim_ShipReveal, SpriteAnimation_SmashDaisakuCached_05
    .equ OrangeAnim_Descending, SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase
    .equ OrangeAnim_DefeatPres, SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation
    .equ OrangeAnim_SideWait, SharedWordTimedSpriteMapping_Idle
    .equ OrangeAnim_SideApproach, SharedWordTimedSpriteMapping_Final
    .equ OrangeAnim_Recenter, SharedWordTimedSpriteMapping_Entry
    .equ OrangeAnim_LaunchAtk, SharedWordTimedSpriteMapping_FinalContinuation
    .equ OrangeAnim_ArcLaunch, SharedWordTimedSpriteMapping_FinalDescent
    .equ OrangeAnim_Leap, SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact
    /* These three and DefeatFall below are direct eight-byte cached frames;
     * their rows clear the timed-mapping bit, unlike the surrounding streams. */
    .equ OrangeFrame_LeapLand, OrangeBossCachedFrame_LeapLanding
    .equ OrangeFrame_SweepA, OrangeBossCachedFrame_SweepPhaseA
    .equ OrangeFrame_SweepB, OrangeBossCachedFrame_SweepPhaseB
    .equ OrangeAnim_MoveScriptA, SharedWordTimedSpriteMapping_OrangeBossMoveScriptA
    .equ OrangeAnim_MoveScriptB, SharedWordTimedSpriteMapping_OrangeBossMoveScriptB
    .equ OrangeFrame_DefeatFall, OrangeBossCachedFrame_DefeatFall
    .equ OrangeAnim_LinkRelease, SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease
    .equ OrangeAnim_ImpactRecov, SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery
    .equ OrangeAnim_Approach, SharedWordTimedSpriteMapping_Approach

    /* Q16.16 offsets/scale/origins/deltas; word directions, phase and timers;
     * proxy links are sign-extended record address words. Fixed scroll samples
     * below are buffer lanes, not the corresponding scene-camera coordinates. */
    .equ FlyingBattleshipFinale_SceneOffsetYPrevious, SceneWorkspace8000+0x1808
    .equ FlyingBattleshipFinale_SceneOffsetXPrevious, SceneWorkspace8000+0x180C
    .equ FlyingBattleshipFinale_ProjectionScale, SceneWorkspace8000+0x1810
    .equ Finale_PlayerProjRecA, SceneWorkspace8000+0x1814
    .equ Finale_PlayerProjRecB, SceneWorkspace8000+0x1816
    .equ FlyingBattleshipFinale_HScrollCountdown, SceneWorkspace8000+0x1818
    .equ FlyingBattleshipFinale_HScrollSetupScratch, SceneWorkspace8000+0x181A
    .equ FlyingBattleshipFinale_SceneDirectionX, SceneWorkspace8000+0x181C
    .equ FlyingBattleshipFinale_SceneDirectionY, SceneWorkspace8000+0x181E
    .equ FlyingBattleshipFinale_ProjectionOriginX, SceneWorkspace8000+0x1820
    .equ FlyingBattleshipFinale_ProjectionOriginY, SceneWorkspace8000+0x1824
    .equ FlyingBattleshipFinale_SecondaryOffsetX, SceneWorkspace8000+0x1828
    .equ FlyingBattleshipFinale_SecondaryOffsetY, SceneWorkspace8000+0x182C
    .equ FlyingBattleshipFinale_SecondaryDirectionY, SceneWorkspace8000+0x1830
    .equ FlyingBattleshipFinale_SecondaryDirectionX, SceneWorkspace8000+0x1832
    .equ Finale_SecMotionRandBit, SceneWorkspace8000+0x183E
    .equ FlyingBattleshipFinale_SecondaryMotionPhase, SceneWorkspace8000+0x1840
    /* FlyingBattleshipFinale_SecondaryMotionPhaseTable entries, by handler. */
    .equ SecMot_Phase_NegSweep, 0x00
    .equ SecMot_Phase_NarrowSwp, 0x04
    .equ SecMot_Phase_RevSwp08, 0x08
    .equ SecMot_Phase_RevSwp0C, 0x0C
    .equ SecMot_Phase_BoundRet, 0x10
    .equ Finale_SecMotPhaseTimer, SceneWorkspace8000+0x1842
    .equ FlyingBattleshipFinale_FixedProjectionRecord, SceneWorkspace8000+0x1844
    .equ FlyingBattleshipFinale_HScrollWindowTop, SceneWorkspace8000+0x1846
    .equ FlyingBattleshipFinale_HScrollWindowHeight, SceneWorkspace8000+0x1848
    .equ FlyingBattleshipFinale_HScrollSampleX, SceneWorkspace8000+0x184A
    .equ FlyingBattleshipFinale_HScrollSampleY, SceneWorkspace8000+0x184C
    .equ Finale_ProjRecToHide, SceneWorkspace8000+0x1856
    .equ Finale_TrackedProjRec, SceneWorkspace8000+0x1858
    .equ Finale_PlaneBWavePhase, SceneWorkspace8000+0x1860
    .equ FlyingBattleshipFinale_PlaneBVScrollSample, VScrollDefaultBuffer+0x2
    .equ FlyingBattleshipFinale_PlaneAVScrollSample, VScrollDefaultBuffer
    .equ FlyingBattleshipFinale_PlaneAHScrollSample, HScrollDefaultBuffer
    .equ Finale_PlaneAVScrollEx, VScrollDefaultBuffer+0x50
    /* Finale_AnimStripRowBuf, Finale_AnimStripState, and
     * Finale_PlaneBArenaBlockState are centralized in game_ram.inc. */
    .equ FlyingBattleshipFinale_HIntBottomCommand, SceneWorkspace8000+0x1C
    .equ FlyingBattleshipFinale_HIntTopCommand, SceneWorkspace8000+0x1E

    /* Proven strides for the finale's scroll and deformation tables. */
    .equ FlyingBattleshipFinale_HScrollEntryStride, 0x4
    .equ FlyingBattleshipFinale_DeformationRowStride, 0x20
    .equ Finale_DeformStride, 0x4
/*
 * Advance shared random state, run one outer row, then refresh boundary flags.
 * @input A5.l fixed A800 selector $0284 with cached-render extension
 * @note Outer phase +$04 in 0..$44, stride 4; shared scene reset precedes entry.
 *       Orange phase 0..$64, secondary phase 0..$10, both stride 4; rank is an
 *       even byte offset 0..14 and difficulty an even byte offset 0..6.
 * @trash A0 A1 A2 A5 D0 D1 D2 D3 D4 D5 D6 D7
 * @effect record/workspace/player/fixed-slot updates; shared Smash or Orange
 *         dispatch, ordinary children/sound/banner/score, command setup, palette
 *         transforms and scroll/block DMA queues. Fade exit clears Plane A via
 *         VDP ports and the foreground RAM map; other rows publish deferred work.
 * @note A3/A4/A6 preserved, stack balanced; no public CCR result. Projection
 *       pivots, strip prefixes and linked records must satisfy helper domains.
 *       Local block queues need at most $240 bytes (nine blocks); reserve
 *       additional room for other frame producers, including cached sprites.
 *       Phase $20's compressed command is NOT A5-wrapped: it returns B480 and
 *       remaining projection/boundary writes use that scratch as a record.
 *       Final AND clears word bits 2/3/4; Y >= $150 sets bit 4, bit 5 enables
 *       X limits: X >= $1B0 -> $1AE/bit 3, X < $90 -> $92/bit 2 (original N).
 */
FlyingBattleshipFinale_Update:
    jsr  Random_Next.l
    bsr.opt  FlyingBattleshipFinale_DispatchLifecyclePhase
    andi.w  #FinaleFlags_ClrEdges, FlyingBattleshipFinale_RuntimeFlags(a5)
    cmpi.w  #0x150, recScreenY(a5)
    bmi.opt  FlyingBattleshipFinale_CheckBoundaryFlags
    bset  #FlyingBattleshipFinale_Boundary_LowBandBit, FlyingBattleshipFinale_BoundaryFlags(a5)
FlyingBattleshipFinale_CheckBoundaryFlags:
    btst  #FlyingBattleshipFinale_Boundary_ClampXBit, FlyingBattleshipFinale_BoundaryFlags(a5)
    beq.opt  FlyingBattleshipFinale_ReturnFromUpdate
    cmpi.w  #0x1b0, recScreenX(a5)
    bmi.opt  FlyingBattleshipFinale_ClampRightBoundary
    move.w  #0x1ae, recScreenX(a5)
    bset  #FlyingBattleshipFinale_Boundary_RightEdgeBit, FlyingBattleshipFinale_BoundaryFlags(a5)
    rts
FlyingBattleshipFinale_ClampRightBoundary:
    cmpi.w  #0x90, recScreenX(a5)
    bpl.opt  FlyingBattleshipFinale_ReturnFromUpdate
    move.w  #0x92, recScreenX(a5)
    bset  #FlyingBattleshipFinale_Boundary_LeftEdgeBit, FlyingBattleshipFinale_BoundaryFlags(a5)
FlyingBattleshipFinale_ReturnFromUpdate:
    rts
FlyingBattleshipFinale_DispatchLifecyclePhase:
    movea.w  FlyingBattleshipFinale_LifecyclePhase(a5), a0
    movea.l  FlyingBattleshipFinale_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Outer graph: 00 -> 04 event -> 08/C countdown -> 10 command -> 14/18
 * scroll gates -> 1C Smash-complete -> 20 scroll -> 24 command -> 28/2C
 * scroll gates -> 30 Orange; Orange's exit advances this to 34. Then 34 wait
 * -> 38 palette fade -> 3C fixed defeat body -> 40 restore -> 44 permanent hold.
 * Smash E0 publishes its completion bit during update; 1C tests BEFORE calling
 * Smash, so the handoff observes it on the following call. No bounds/sentinel.
 */
FlyingBattleshipFinale_LifecyclePhaseTable:
    .4byte  FlyingBattleshipFinale_InitializeSceneAndProjection /* phase $00 */
    .4byte  FlyingBattleshipFinale_AwaitSceneEventAndSetupHScroll /* phase $04 */
    .4byte  FlyingBattleshipFinale_AnimateArenaEntry /* phase $08 */
    .4byte  FlyingBattleshipFinale_StartFlyingBattleshipPhase /* phase $0C */
    .4byte  FlyingBattleshipFinale_AwaitCommandStreamBeforeDescent /* phase $10 */
    .4byte  FlyingBattleshipFinale_DescendBattleshipScene /* phase $14 */
    .4byte  FlyingBattleshipFinale_RaiseBattleshipScene /* phase $18 */
    .4byte  FlyingBattleshipFinale_AwaitSmashDaisakuDefeat /* phase $1C */
    .4byte  FlyingBattleshipFinale_TransitionFromSmashDaisaku /* phase $20 */
    .4byte  FlyingBattleshipFinale_AwaitOrangeBossSceneCommand /* phase $24 */
    .4byte  FlyingBattleshipFinale_AdvanceOrangeBossSceneCamera /* phase $28 */
    .4byte  FlyingBattleshipFinale_InitializeOrangeBossArena /* phase $2C */
    .4byte  FlyingBattleshipFinale_RunOrangeBossBattle /* phase $30 */
    .4byte  FlyingBattleshipFinale_RunOrangeBossDefeatCleanup /* phase $34 */
    .4byte  FlyingBattleshipFinale_FadeSceneOutAfterOrangeDefeat /* phase $38 */
    .4byte  FlyingBattleshipFinale_SpawnOrangeDefeatPresentation /* phase $3C */
    .4byte  FlyingBattleshipFinale_RestoreSceneAfterOrangeDefeat /* phase $40 */
    .4byte  FlyingBattleshipFinale_CompleteFinale /* phase $44 */

/*
 * Partial install, not a record/workspace clear: XY fractions, motion, cached
 * frame/source list, flags and secondary phase/timer/random direction survive.
 * Shared scene reset supplies the initial workspace; re-entry must provide
 * valid retained state. A failed drift allocation retains the old $9844 link.
 */
FlyingBattleshipFinale_InitializeSceneAndProjection:
    bsr.w  FlyingBattleshipFinale_SpawnSceneHorizontalDriftProjectionRecord
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    moveq  #0, d0
    move.w  #AuxiliarySpriteCache_HighTileBase|VDP_TileHFlip, recTileAttributes(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x280, recScreenX(a5)
    move.l  #FinaleAnim_OpenDebris, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #AuxiliarySpriteCache_HighVram, recCachedTileDestination(a5)
    move.w  d0, FlyingBattleshipFinale_RetireProgress(a5)
    move.w  d0, FlyingBattleshipFinale_ControllerScratchA(a5)
    move.w  d0, FlyingBattleshipFinale_ControllerScratchB(a5)
    move.w  d0, OrangeBoss_LifecyclePhase(a5)
    move.l  d0, FlyingBattleshipFinale_ProjectionScale.w
    move.l  d0, FlyingBattleshipFinale_SceneOffsetX.w
    move.l  d0, FlyingBattleshipFinale_SceneOffsetY.w
    move.l  d0, FlyingBattleshipFinale_SceneOffsetXPrevious.w
    move.l  d0, FlyingBattleshipFinale_SceneOffsetYPrevious.w
    move.l  d0, FlyingBattleshipFinale_SecondaryOffsetY.w
    move.l  d0, FlyingBattleshipFinale_SecondaryOffsetX.w
    move.l  d0, FlyingBattleshipFinale_SecondaryDirectionY.w
    move.l  d0, FlyingBattleshipFinale_SecondaryDirectionX.w
    move.l  d0, FlyingBattleshipFinale_ProjectionOriginX.w
    move.l  d0, FlyingBattleshipFinale_ProjectionOriginY.w
    move.w  d0, FlyingBattleshipFinale_HScrollCountdown.w
    move.w  d0, FlyingBattleshipFinale_HScrollSetupScratch.w
    move.w  d0, FlyingBattleshipFinale_SceneDirectionX.w
    move.w  d0, FlyingBattleshipFinale_SceneDirectionY.w
    move.w  d0, Finale_ProjRecToHide.w
    move.w  d0, Finale_TrackedProjRec.w
    move.w  d0, FlyingBattleshipFinale_SceneDirectionY.w
    .if GH_OPTIMIZE
    move.b  d0, Finale_AnimStripState.w
    move.b  d0, Finale_PlaneBArenaBlockState.w
    .endif
    bsr.w  FlyingBattleshipFinale_AllocatePlayerProjectionRecords
    bsr.w  FlyingBattleshipFinale_LoadSecondaryTiles
    rts
FlyingBattleshipFinale_AwaitSceneEventAndSetupHScroll:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  FlyingBattleshipFinale_ContinueSceneProjectionTick
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #FinaleAnim_OpenScroll, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #HIntMode_HVScrollSequence, HIntModeTableOffset.w
    move.w  #HIntSetup_InstallPhase, HIntSetupPhase.w
    move.w  #0x0, FlyingBattleshipFinale_HScrollWindowTop.w
    move.w  #0x60, FlyingBattleshipFinale_HScrollWindowHeight.w
    move.w  FlyingBattleshipFinale_PlaneAHScrollSample.w, d0
    andi.w  #0x1ff, d0
    move.w  d0, FlyingBattleshipFinale_HScrollSampleX.w
    move.w  d0, FlyingBattleshipFinale_ProjectionOriginX.w
    move.w  FlyingBattleshipFinale_PlaneAVScrollSample.w, d0
    andi.w  #0xff, d0
    move.w  d0, FlyingBattleshipFinale_HScrollSampleY.w
    move.w  d0, FlyingBattleshipFinale_ProjectionOriginY.w
    move.w  #0x100, FlyingBattleshipFinale_HScrollCountdown.w
FlyingBattleshipFinale_ContinueSceneProjectionTick:
    move.w  FlyingBattleshipFinale_PlaneAHScrollSample.w, d0
    subi.w  #0xe980, d0
    move.w  d0, FlyingBattleshipFinale_SceneOffsetX.w
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueVisibleAnimatedTileStrip
    move.w  Finale_AnchorOrProjY(a5), recScreenY(a5)
    rts
FlyingBattleshipFinale_AnimateArenaEntry:
    subq.w  #0x1, FlyingBattleshipFinale_HScrollCountdown.w
    bpl.opt  FlyingBattleshipFinale_ContinueArenaEntryAnimation
    move.l  #FlyingBattleshipFinale_ArenaEntryAnimation, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.w  #0x100, FlyingBattleshipFinale_HScrollCountdown.w
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #OrangeFlags_DeckFollow, FlyingBattleshipFinale_RuntimeFlags(a5)
FlyingBattleshipFinale_ContinueArenaEntryAnimation:
    bsr.w  FlyingBattleshipFinale_StepOffsetsAndPublishScrollOrigins
    bsr.w  FlyingBattleshipFinale_UpdateHIntWindowBounds
    bsr.opt  FlyingBattleshipFinale_FillPlaneAHorizontalScrollBuffer
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    move.w  Finale_AnchorOrProjY(a5), recScreenY(a5)
    rts
FlyingBattleshipFinale_FillPlaneAHorizontalScrollBuffer:
    bset  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    movea.l  #HScrollDefaultBuffer+0x60, a0
    move.w  #0xa8, d7
    move.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    subi.w  #0x80, d0
FlyingBattleshipFinale_FillPlaneAHScrollSceneOffsetLoop:
    move.w  d0, (a0)
    lea.l  FlyingBattleshipFinale_HScrollEntryStride(a0), a0
    dbra  d7, FlyingBattleshipFinale_FillPlaneAHScrollSceneOffsetLoop
    move.w  #0x20, d7
    move.w  SceneCamera_PlaneA_X.w, d0
    eori.w  #0xffff, d0
    addi.w  #0x1, d0
FlyingBattleshipFinale_FillPlaneAHScrollCameraMirrorLoop:
    move.w  d0, (a0)
    lea.l  FlyingBattleshipFinale_HScrollEntryStride(a0), a0
    dbra  d7, FlyingBattleshipFinale_FillPlaneAHScrollCameraMirrorLoop
    rts
FlyingBattleshipFinale_StartFlyingBattleshipPhase:
    addi.l  #0x400, MapCamera_PlaneA_VelocityX.w
    addi.l  #0x400, SceneCamera_PlaneA_VelocityX.w
    move.l  MapCamera_PlaneA_VelocityX.w, d0
    sub.l  d0, FlyingBattleshipFinale_ProjectionOriginX.w
    move.w  FlyingBattleshipFinale_ProjectionOriginX.w, FlyingBattleshipFinale_HScrollSampleX.w
    subi.l  #0x200, FlyingBattleship_FinalePlaneBMotionY.w
    subq.w  #0x1, FlyingBattleshipFinale_HScrollCountdown.w
    bpl.opt  FlyingBattleshipFinale_ContinueBattleshipPhaseScroll
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.w  #HIntMode_Disabled, HIntModeTableOffset.w
    move.w  #HIntSetup_InstallPhase, HIntSetupPhase.w
    move.l  #0x0, MapCamera_PlaneA_VelocityX.w
    move.l  #0x0, SceneCamera_PlaneA_VelocityX.w
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionX.w
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionY.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    movem.l  a5, -(a7)
    lea.l  FlyingBattleship_SmashSceneResourceCommands.l, a0
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    move.b  #VDP_HScroll_PerTile+VDP_VScroll_PerTwoTiles, VdpRegisterCache_ScrollModeValue.w
    bset  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    bset  #SceneScroll_ExternalVerticalBufferBit, PlaneA_ScrollControlFlags.w
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    jsr  SmashDaisaku_InitializeFlyingBattleshipPhase.l
    bsr.w  FlyingBattleshipFinale_SpawnFourSceneScrollAnchors
    bra.opt  FlyingBattleshipFinale_UpdateBattleshipPhasePresentation
FlyingBattleshipFinale_ContinueBattleshipPhaseScroll:
    bsr.w  FlyingBattleshipFinale_FillPlaneAHorizontalScrollBuffer
FlyingBattleshipFinale_UpdateBattleshipPhasePresentation:
    bsr.w  FlyingBattleshipFinale_StepOffsetsAndPublishScrollOrigins
    bsr.w  FlyingBattleshipFinale_UpdateHIntWindowBounds
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    move.w  Finale_AnchorOrProjY(a5), recScreenY(a5)
    cmpi.w  #0xa0, FlyingBattleshipFinale_HScrollCountdown.w
    bne.opt  FlyingBattleshipFinale_CheckBattleshipPhaseReveal
    move.l  #FinaleAnim_ShipReveal, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
FlyingBattleshipFinale_CheckBattleshipPhaseReveal:
    cmpi.w  #0xa0, FlyingBattleshipFinale_HScrollCountdown.w
    bpl.opt  FlyingBattleshipFinale_ReturnFromBattleshipPhase
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  FlyingBattleshipFinale_ReturnFromBattleshipPhase
    addq.w  #0x1, recScreenX(a5)
FlyingBattleshipFinale_ReturnFromBattleshipPhase:
    rts
FlyingBattleshipFinale_AwaitCommandStreamBeforeDescent:
    move.w  CommandInterpreterControl.w, d0
    bne.opt  FlyingBattleshipFinale_UpdateDescentProjection
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #-0xe000, FlyingBattleship_FinalePlaneBMotionX.w
    move.l  #0x1c000, FlyingBattleship_FinalePlaneBMotionY.w
    bra.opt  FlyingBattleshipFinale_UpdateDescentProjection
FlyingBattleshipFinale_DescendBattleshipScene:
    addi.l  #0x200, FlyingBattleship_FinalePlaneBMotionY.w
    cmpi.w  #0x218, FlyingBattleshipFinale_PlaneBVScrollSample.w
    bmi.opt  FlyingBattleshipFinale_UpdateDescentProjection
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionY.w
    move.w  #PlaneBWave_HalfCycle, Finale_PlaneBWavePhase.w
FlyingBattleshipFinale_UpdateDescentProjection:
    cmpi.l  #0x6000, FlyingBattleshipFinale_ProjectionScale.w
    bpl.opt  FlyingBattleshipFinale_ApplyDescentSceneMotion
    addi.l  #0x400, FlyingBattleshipFinale_ProjectionScale.w
FlyingBattleshipFinale_ApplyDescentSceneMotion:
    bsr.w  FlyingBattleshipFinale_StepSceneYNegativeBand
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    jmp  SmashDaisaku_Update.l
FlyingBattleshipFinale_RaiseBattleshipScene:
    cmpi.w  #0xed20, (HScrollDefaultBuffer+0x2).w
    bmi.opt  FlyingBattleshipFinale_UpdateBattleshipRaiseThreshold
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
FlyingBattleshipFinale_UpdateBattleshipRaiseThreshold:
    cmpi.l  #0x6000, FlyingBattleshipFinale_ProjectionScale.w
    bpl.opt  FlyingBattleshipFinale_ApplyRaiseSceneMotion
    addi.l  #0x400, FlyingBattleshipFinale_ProjectionScale.w
FlyingBattleshipFinale_ApplyRaiseSceneMotion:
    bsr.w  FlyingBattleshipFinale_StepSceneYPositiveBand
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    bsr.w  FlyingBattleshipFinale_AdvancePlaneBVerticalWave
    jmp  SmashDaisaku_Update.l
FlyingBattleshipFinale_AwaitSmashDaisakuDefeat:
    cmpi.l  #0x0, FlyingBattleship_FinalePlaneBMotionX.w
    beq.opt  FlyingBattleshipFinale_ConvergeSceneCommandVelocity
    addi.l  #0x400, FlyingBattleship_FinalePlaneBMotionX.w
FlyingBattleshipFinale_ConvergeSceneCommandVelocity:
    cmpi.l  #0x0, FlyingBattleshipFinale_ProjectionScale.w
    beq.opt  FlyingBattleshipFinale_ApplyDefeatWaitMotion
    subi.l  #0x400, FlyingBattleshipFinale_ProjectionScale.w
FlyingBattleshipFinale_ApplyDefeatWaitMotion:
    bsr.w  FlyingBattleshipFinale_StepSceneYPositiveBand
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    bsr.w  FlyingBattleshipFinale_AdvancePlaneBVerticalWave
    /* High-byte bit 3 = Smash behavior word bit 11; not an Orange phase bit. */
    btst  #FinaleSmash_DefeatDoneBit, FlyingBattleshipFinale_SmashBehaviorFlags(a5)
    beq.opt  FlyingBattleshipFinale_ContinueSmashDaisakuUpdate
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    moveq  #0, d0
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  d0, FlyingBattleshipFinale_RetireProgress(a5)
    move.w  d0, FlyingBattleshipFinale_ControllerScratchA(a5)
    move.w  d0, FlyingBattleshipFinale_ControllerScratchB(a5)
    move.w  d0, OrangeBoss_LifecyclePhase(a5)
    move.w  #BannerMode_WarningBegin, BannerMode.w
    move.l  #BannerMessageLists+0xBC, BannerMessageListCursor.w
    rts
FlyingBattleshipFinale_ContinueSmashDaisakuUpdate:
    jmp  SmashDaisaku_Update.l
FlyingBattleshipFinale_TransitionFromSmashDaisaku:
    subi.l  #0x1000, FlyingBattleship_FinalePlaneBMotionY.w
    cmpi.w  #0x100, FlyingBattleshipFinale_PlaneBVScrollSample.w
    bpl.opt  FlyingBattleshipFinale_ContinueSmashDaisakuTransition
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionX.w
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionY.w
    move.w  #0x1, FlyingBattleship_PlaneBTransitionLatch.w
    /* Deliberately no A5 save here: bitstream setup clears B400..B47F and
     * returns A5=B480. The original continuation uses that record view. */
    lea.l  FlyingBattleship_OrangeSceneResourceCommands.l, a0
    jsr  CommandStream_Setup.l
FlyingBattleshipFinale_ContinueSmashDaisakuTransition:
    cmpi.l  #0x0, FlyingBattleshipFinale_ProjectionScale.w
    beq.opt  FlyingBattleshipFinale_ContinueSmashDaisakuTransitionProjection
    subi.l  #0x400, FlyingBattleshipFinale_ProjectionScale.w
FlyingBattleshipFinale_ContinueSmashDaisakuTransitionProjection:
    bsr.w  FlyingBattleshipFinale_StepSceneYPositiveBand
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    move.w  Finale_AnchorOrProjY(a5), recScreenY(a5)
    rts
FlyingBattleshipFinale_AwaitOrangeBossSceneCommand:
    move.w  CommandInterpreterControl.w, d0
    bne.opt  FlyingBattleshipFinale_ContinueOrangeBossCameraMotion
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #0x8000, FlyingBattleship_FinalePlaneBMotionY.w
    bra.opt  FlyingBattleshipFinale_ContinueOrangeBossCameraMotion
FlyingBattleshipFinale_AdvanceOrangeBossSceneCamera:
    addi.l  #0x500, FlyingBattleship_FinalePlaneBMotionY.w
    cmpi.w  #0x242, FlyingBattleshipFinale_PlaneBVScrollSample.w
    bmi.opt  FlyingBattleshipFinale_ContinueOrangeBossCameraMotion
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionX.w
FlyingBattleshipFinale_ContinueOrangeBossCameraMotion:
    cmpi.l  #0x0, FlyingBattleshipFinale_ProjectionScale.w
    beq.opt  FlyingBattleshipFinale_ContinueOrangeBossCameraProjection
    subi.l  #0x400, FlyingBattleshipFinale_ProjectionScale.w
FlyingBattleshipFinale_ContinueOrangeBossCameraProjection:
    bsr.w  FlyingBattleshipFinale_StepSceneYNegativeBand
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    move.w  Finale_AnchorOrProjY(a5), recScreenY(a5)
    rts
FlyingBattleshipFinale_InitializeOrangeBossArena:
    subi.l  #0xc00, FlyingBattleship_FinalePlaneBMotionY.w
    cmpi.w  #0x240, FlyingBattleshipFinale_PlaneBVScrollSample.w
    bpl.opt  FlyingBattleshipFinale_ContinueOrangeBossArenaSetup
    bsr.w  FlyingBattleshipFinale_QueuePlaneBTransitionBlock
    move.w  #0x23c, FlyingBattleshipFinale_PlaneBVScrollSample.w
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.l  #0x0, FlyingBattleship_FinalePlaneBMotionY.w
    bset  #SceneScroll_ExternalHorizontalBufferBit, PlaneB_ScrollControlFlags.w
    bset  #SceneScroll_ExternalVerticalBufferBit, PlaneB_ScrollControlFlags.w
    bsr.w  FlyingBattleshipFinale_BuildPlaneBDeformationTables
    movea.l  #FlyingBattleshipFinale_TileCommandList, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
FlyingBattleshipFinale_ContinueOrangeBossArenaSetup:
    cmpi.l  #0x0, FlyingBattleshipFinale_ProjectionScale.w
    beq.opt  FlyingBattleshipFinale_ContinueOrangeBossArenaProjection
    subi.l  #0x400, FlyingBattleshipFinale_ProjectionScale.w
FlyingBattleshipFinale_ContinueOrangeBossArenaProjection:
    bsr.w  FlyingBattleshipFinale_StepSceneYPositiveBand
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    move.w  Finale_AnchorOrProjY(a5), recScreenY(a5)
    rts

/*
 * One eight-byte record plus terminator for $002478: opcode $0003
 * decodes 39 tiles to VRAM $6000.
 */
FlyingBattleshipFinale_TileCommandList:
    .2byte  0x0003
    .4byte  FlyingBattleshipFinale_TransitionTiles_VRAM6000
    .2byte  0x6000
    .2byte  0xFFFF /* end of list */

FlyingBattleshipFinale_RunOrangeBossBattle:
    bsr.w  FlyingBattleshipFinale_QueuePlaneBArenaBlock
    bsr.w  OrangeBossBattleRadialProjectile_SpawnEvery16Frames
    bsr.w  FlyingBattleshipFinale_DispatchSecondaryMotionPhase
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_BuildPlaneBDeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bsr.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
    bsr.w  OrangeBoss_UpdateBehaviorAndFlash
    rts
FlyingBattleshipFinale_FadeSceneOutAfterOrangeDefeat:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.w  FlyingBattleshipFinale_UpdateDefeatCleanupEffects
    addq.w  #0x1, PaletteEffectLine0Value.w
    addq.w  #0x1, PaletteEffectLine1Value.w
    addq.w  #0x1, PaletteEffectLine2Value.w
    addq.w  #0x1, PaletteEffectLine3Value.w
    jsr  PaletteFade_SetTargetAndStep.l
    cmpi.w  #PaletteFade_MaxWhite, PaletteEffectLine0Value.w
    bmi.opt  FlyingBattleshipFinale_UpdateDefeatCleanupEffects
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.b  #VDP_HScroll_WholePlane+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    bclr  #PlaneScroll_ManualHorizontalBit, PlaneA_ScrollControlFlags.w
    bclr  #SceneScroll_ExternalVerticalBufferBit, PlaneA_ScrollControlFlags.w
    bclr  #SceneScroll_ExternalHorizontalBufferBit, PlaneB_ScrollControlFlags.w
    bclr  #SceneScroll_ExternalVerticalBufferBit, PlaneB_ScrollControlFlags.w
    move.w  #0x10, FlyingBattleshipFinale_RetireDelay(a5)
    move.w  #0x80, FlyingBattleshipFinale_RetireProgress(a5)
    move.l  a5, -(a7)
    jsr  VdpVram_ClearPlaneA.l
    jsr  SceneMap_ClearForegroundTileMap.l
    movea.l  (a7)+, a5
    moveq  #0, d0
    move.l  d0, FlyingBattleshipFinale_SceneDeltaX.w
    move.l  d0, FlyingBattleshipFinale_SceneDeltaY.w
    move.l  d0, FlyingBattleshipFinale_SceneOffsetX.w
    move.l  d0, FlyingBattleshipFinale_SceneOffsetY.w
    bsr.w  FlyingBattleshipFinale_QueueStaticTileStrip
    bra.w  FlyingBattleshipFinale_RetireProjectionRecords
FlyingBattleshipFinale_RunOrangeBossDefeatCleanup:
    subq.w  #0x1, FlyingBattleshipFinale_RetireDelay(a5)
    bpl.opt  FlyingBattleshipFinale_UpdateDefeatCleanupEffects
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    clr.w  PaletteEffectLine0Value.w
    clr.w  PaletteEffectLine1Value.w
    clr.w  PaletteEffectLine2Value.w
    clr.w  PaletteEffectLine3Value.w
FlyingBattleshipFinale_UpdateDefeatCleanupEffects:
    bsr.w  OrangeBoss_PlaySoundC5EveryEightFrames
    bsr.w  FlyingBattleshipFinale_QueuePlaneBArenaBlock
    bsr.w  OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit
    bsr.w  FlyingBattleshipFinale_DispatchSecondaryMotionPhase
    bsr.w  FlyingBattleshipFinale_BuildPlaneADeformationTables
    bsr.w  FlyingBattleshipFinale_BuildPlaneBDeformationTables
    bsr.w  FlyingBattleshipFinale_UpdateSceneProjection
    bra.w  FlyingBattleshipFinale_QueueAnimatedTileStrip
FlyingBattleshipFinale_SpawnOrangeDefeatPresentation:
    /* Delay expires on decrement N, not Z. DE80's other fields survive. */
    subq.w  #0x1, FlyingBattleshipFinale_RetireDelay(a5)
    bpl.opt  FlyingBattleshipFinale_ContinueOrangeDefeatPresentation
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.w  #0x1, FlyingBattleship_OrangeDefeatReady.w
    movea.w  #OrangeBossDefeatFall_Record, a0
    move.w  #ObjectSelector_OrangeBossDefeatFall, recType(a0)
    clr.w  OrangeBossDefeatFall_LifecyclePhase(a0)
FlyingBattleshipFinale_ContinueOrangeDefeatPresentation:
    bsr.w  OrangeBoss_PlaySoundC5EveryEightFrames
    bra.w  OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit
FlyingBattleshipFinale_RestoreSceneAfterOrangeDefeat:
    cmpi.w  #PaletteFade_Normal, PaletteEffectLine0Value.w
    beq.opt  FlyingBattleshipFinale_AdvanceSceneRestoreProgress
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  FlyingBattleshipFinale_AdvanceSceneRestoreProgress
    subq.w  #0x1, PaletteEffectLine0Value.w
    subq.w  #0x1, PaletteEffectLine1Value.w
    subq.w  #0x1, PaletteEffectLine2Value.w
    subq.w  #0x1, PaletteEffectLine3Value.w
    jsr  PaletteFade_SetTargetAndStep.l
FlyingBattleshipFinale_AdvanceSceneRestoreProgress:
    addq.w  #0x1, FlyingBattleshipFinale_RetireProgress(a5)
    cmpi.w  #0x100, FlyingBattleshipFinale_RetireProgress(a5)
    bmi.opt  FlyingBattleshipFinale_ContinueSceneRestore
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
FlyingBattleshipFinale_ContinueSceneRestore:
    bra.w  OrangeBossDefeatRadialProjectile_SpawnWithTwoPlayerRateLimit
FlyingBattleshipFinale_CompleteFinale:
    rts
/*
 * @input A5.l fixed DE80 $04E4 record, phase zero initializes; any nonzero is active
 * @trash A0
 * @effect phase zero installs camera-linked packed rendering, frame/attributes,
 *         priority zero and integer XY; fractions, motion and other fields survive.
 *         Active calls select one of two four-piece frames by frame bit 4.
 *         CMP.W Y-$130 with N set installs $04E8/phase zero at fixed DEE0,
 *         unless already $04E8; no allocation, queue or direct hardware writes.
 * @note All other GP registers preserved; no public CCR result. Shared camera
 *       compensation moves this body, not this handler. Neither path retires it.
 */
OrangeBossDefeatFall_Update:
    tst.w  OrangeBossDefeatFall_LifecyclePhase(a5)
    bne.opt  OrangeBossDefeatFall_ContinuePresentation
    addq.w  #OrangeBossDefeatFall_PhaseActive, OrangeBossDefeatFall_LifecyclePhase(a5)
    move.w  #OrangeBossDefeatFall_RenderState, recRenderState(a5)
    move.w  #VDP_TilePalette1, recTileAttributes(a5)
    move.l  #OrangeBossDefeatFall_FallingBodyMappingFrame, recMappingFrame(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    move.w  #0x150, recScreenX(a5)
    move.w  #0xf44, recScreenY(a5)
    rts
OrangeBossDefeatFall_ContinuePresentation:
    cmpi.w  #OrangeBossDefeatFall_BounceSpawnScreenY, recScreenY(a5)
    bpl.opt  OrangeBossDefeatFall_AnimateFrame
    movea.w  #OrangeBossDefeatBounce_Record, a0
    cmpi.w  #ObjectSelector_OrangeBossDefeatBounce, recType(a0)
    beq.opt  OrangeBossDefeatFall_AnimateFrame
    move.w  #ObjectSelector_OrangeBossDefeatBounce, recType(a0)
    clr.w  OrangeBossDefeatBounce_LifecyclePhase(a0)
OrangeBossDefeatFall_AnimateFrame:
    btst  #SceneFrame_16FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  OrangeBossDefeatFall_SelectAlternateFrame
    move.l  #OrangeBossDefeatFall_FallingBodyMappingFrame, recMappingFrame(a5)
    rts
OrangeBossDefeatFall_SelectAlternateFrame:
    move.l  #OrangeFrame_FallBodyAlt, recMappingFrame(a5)
    rts
/*
 * @input A5.l fixed DEE0 $04E8 record, phase 0..$08 in steps of 4
 * @trash A0 D0 D1 D2
 * @effect attempts an impact-trail allocation every eighth frame BEFORE phase
 *         dispatch, even on install or settled hold. Installs single rendering,
 *         attributes, integer XY and VY; descriptor, VX, priority/fractions survive.
 *         Airborne: add $3000 to VY; negative result or CMP.W Y-$12C N holds.
 *         Otherwise clamp integer Y: VY >= $6000 rebounds by (-VY) ASR.L 1 and
 *         queues $DC; lower VY clears VY, enters $08 and sets secondary-event bit 1.
 *         No direct hardware writes; no self-retirement or local XY integration.
 * @note All other GP registers preserved; no public CCR result. ADD/CMP use N,
 *       not an overflow-correct signed relation. Shared motion precedes the call.
 */
OrangeBossDefeatBounce_Update:
    move.w  recScreenX(a5), d1
    move.w  recScreenY(a5), d2
    jsr  ImpactTrailRecord_SpawnEveryEightFramesNearPosition.l
    movea.w  OrangeBossDefeatBounce_LifecyclePhase(a5), a0
    movea.l  OrangeBossDefeatBounce_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

OrangeBossDefeatBounce_LifecyclePhaseTable:
    .4byte  OrangeBossDefeatBounce_InitializeRecord /* $00: install, no same-call gravity */
    .4byte  OrangeBossDefeatBounce_ApplyGravityAndBounce /* $04: old position, new velocity */
    .4byte  OrangeBossDefeatBounce_HoldAfterSettling /* $08: keep slot and periodic trails */

OrangeBossDefeatBounce_InitializeRecord:
    addq.w  #OrangeBossDefeatBounce_PhaseAirborne, OrangeBossDefeatBounce_LifecyclePhase(a5)
    move.w  #OrangeBossDefeatBounce_RenderState, recRenderState(a5)
    move.w  #OrangeBossDefeatBounce_TileAttributes, recTileAttributes(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    move.l  #0x40000, recMotionY(a5)
    rts
OrangeBossDefeatBounce_ApplyGravityAndBounce:
    addi.l  #OrangeBossDefeatBounce_GravityStep, recMotionY(a5)
    bmi.opt  OrangeBossDefeatBounce_ContinueAirborne
    cmpi.w  #OrangeBossDefeatBounce_LandingScreenY, recScreenY(a5)
    bmi.opt  OrangeBossDefeatBounce_ContinueAirborne
    move.w  #OrangeBossDefeatBounce_LandingScreenY, recScreenY(a5)
    move.l  recMotionY(a5), d0
    cmpi.l  #OrangeBounce_SettleVel, d0
    bpl.opt  OrangeBossDefeatBounce_ApplyRebound
    addq.w  #(OrangeBossDefeatBounce_PhaseSettled-OrangeBossDefeatBounce_PhaseAirborne), OrangeBossDefeatBounce_LifecyclePhase(a5)
    clr.l  recMotionY(a5)
    bset  #SceneTransition_SecondaryEventCompleteBit, SceneTransitionFlags.w
    rts
OrangeBossDefeatBounce_ApplyRebound:
    neg.l  d0
    asr.l  #0x1, d0
    move.l  d0, recMotionY(a5)
    move.b  #0xdc, d0
    jmp  SoundCommandQueue_Enqueue.l
OrangeBossDefeatBounce_ContinueAirborne:
    rts
OrangeBossDefeatBounce_HoldAfterSettling:
    rts
/*
 * Initialize four SceneScrollAnchor records in the fixed $FFFFCB00 record group.
 */
FlyingBattleshipFinale_SpawnFourSceneScrollAnchors:
    move.w  #0x3, d7
    movea.w  #MainObjectPoolStart+0x300, a0
    moveq  #0, d0
FlyingBattleshipFinale_InitializeSceneScrollAnchorLoop:
    move.w  #ObjectSelector_SceneScrollAnchor, recType(a0)
    move.w  #0x0, FlyingBattleshipFinale_SceneScrollAnchor_LifecyclePhase(a0)
    move.w  d0, FlyingBattleshipFinale_SceneScrollAnchor_PlacementOption(a0)
    lea.l  ObjectRecordSize(a0), a0
    addq.w  #0x2, d0
    dbra  d7, FlyingBattleshipFinale_InitializeSceneScrollAnchorLoop
    rts
/*
 * Advance the signed triangular phase at $FFFF9860 and publish the resulting
 * $0210-based Y value to both Plane B camera records.
 */
FlyingBattleshipFinale_AdvancePlaneBVerticalWave:
    addq.w  #0x1, Finale_PlaneBWavePhase.w
    move.w  Finale_PlaneBWavePhase.w, d0
    andi.w  #PlaneBWave_StepMask, d0
    asr.w  #0x3, d0
    btst  #0x7, Finale_PlaneBWavePhase+1.w
    beq.opt  FlyingBattleshipFinale_PublishPlaneBWaveY
    eori.w  #0xf, d0
    addq.w  #0x1, d0
FlyingBattleshipFinale_PublishPlaneBWaveY:
    addi.w  #0x210, d0
    move.w  d0, SceneCamera_PlaneB_Y.w
    move.w  d0, MapCamera_PlaneB_Y.w
    rts
/*
 * Dispatch AFTER vitality/contact preemption, then apply flash to the new state.
 * @input A5.l fixed A800 finale record; valid inner phase 0..$64, stride 4
 * @trash A0 A1 A2 D0 D1 D2 D3 D4 D5 D7
 * @effect updates Orange/player records, projection mode/links, banner, ordinary
 *         children and sound queue. Death exit advances outer +$04, not selector.
 * @note Zero/negative flash timer ENABLES render with no decrement or immunity.
 *       Positive timer sets immunity, decrements, enables on odd result and
 *       disables on even result. This epilogue can override phase render writes.
 *       Script phases require an occupied player short link. Other GP preserved;
 *       no public CCR result or direct hardware write. Original N-only branches.
 */
OrangeBoss_UpdateBehaviorAndFlash:
    bsr.opt  OrangeBoss_SelectBehaviorTransition
    bclr  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    move.w  OrangeBoss_VisibilityFlashTimer(a5), d0
    beq.opt  OrangeBoss_FlashRenderEnabled
    bmi.opt  OrangeBoss_FlashRenderEnabled
    bset  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
    subq.w  #0x1, OrangeBoss_VisibilityFlashTimer(a5)
    btst  #OrangeFlash_VisibleBit, OrangeBoss_VisibilityFlashTimerLowByte(a5)
    bne.opt  OrangeBoss_FlashRenderEnabled
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
OrangeBoss_FlashRenderEnabled:
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    rts
/*
 * Select the next controller behavior from damage, contact, retry-count, and
 * player-mode inputs; field $56 is the resulting Orange lifecycle-phase selector.
 */
OrangeBoss_SelectBehaviorTransition:
    move.w  recVitality(a5), d0
    bpl.opt  OrangeBoss_CheckContactReaction
    move.w  #OrangeBoss_PhaseDefeatInstall, OrangeBoss_LifecyclePhase(a5)
    bra.w  OrangeBoss_DispatchLifecyclePhase
OrangeBoss_CheckContactReaction:
    btst  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    beq.opt  OrangeBoss_CheckSelectionTimer
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    move.w  #OrangeBoss_PhaseContactRecovery, OrangeBoss_LifecyclePhase(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #OrangeAnim_Descending, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    ori.w  #OrangeFlags_DeckClamp, OrangeBoss_BehaviorFlags(a5)
    andi.w  #OrangeFlags_ClrWaveCos, OrangeBoss_BehaviorFlags(a5)
    bra.w  OrangeBoss_DispatchLifecyclePhase
OrangeBoss_CheckSelectionTimer:
    move.w  OrangeBoss_SelectionTimer(a5), d0
    beq.opt  OrangeBoss_CheckPlayerContact
    bpl.w  OrangeBoss_DispatchLifecyclePhase
OrangeBoss_CheckPlayerContact:
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.w  OrangeBoss_DispatchLifecyclePhase
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x0, OrangeBoss_LinkedRecord(a5)
    btst  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a5)
    bne.opt  OrangeBoss_TriggerContactLaunch
    subq.w  #0x1, OrangeBoss_EncounterRetryTimer(a5)
    bmi.opt  OrangeBoss_TriggerContactLaunch
    move.l  #0x0, recMotionX(a5)
    move.w  #0x3, OrangeBoss_SelectionTimer(a5)
    move.w  #OrangeBoss_PhaseContactWait, OrangeBoss_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #OrangeAnim_DefeatPres, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bra.opt  OrangeBoss_DispatchLifecyclePhase
OrangeBoss_TriggerContactLaunch:
    move.b  #0xef, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #OrangeBoss_PhaseContactBounce, OrangeBoss_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.l  #OrangeAnim_Descending, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    movea.l  #OrangeBoss_ContactFlashDurationByDifficulty, a0
    move.w  DifficultySetting.w, d0
    move.w  (a0, d0.w), OrangeBoss_VisibilityFlashTimer(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    addq.w  #0x7, d0
    move.w  d0, OrangeBoss_EncounterRetryTimer(a5)
    move.l  #-0x30000, recMotionY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  OrangeBoss_SetPositiveEscapeVelocity
    move.l  #-0x8000, recMotionX(a5)
    bra.opt  OrangeBoss_DispatchLifecyclePhase
OrangeBoss_SetPositiveEscapeVelocity:
    move.l  #0x8000, recMotionX(a5)
    bra.w  OrangeBoss_DispatchLifecyclePhase
OrangeBoss_DispatchLifecyclePhase:
    movea.w  OrangeBoss_LifecyclePhase(a5), a0
    movea.l  OrangeBoss_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

/*
 * Inner phase graph; preemption above can replace any row before dispatch.
 *   entry/traverse: 00 -> 04 -> 08 -> chooser; contact 0C -> 04
 *   charge: 10 -> 14 -> 04; bounce/recovery: 18 -> 04 or 1C -> 20 -> 04
 *   capture: 24 -> 28/2C -> 30 -> 04, or 24 -> 04 on timeout/boundary
 *   leap: 34 -> 38 -> 30; rows 18/20/38/50/64 can recover offscreen via 1C
 *   upper arc/wave: 48 -> 4C -> 50 -> 54 -> 38
 *   tracked/burst: 58/5C -> 30; hold reaction: 60 -> 64 -> 30 or recovery
 *   defeat: 3C -> 40 -> 44 -> advance outer +$04, retaining this inner phase
 */
OrangeBoss_LifecyclePhaseTable:
    .4byte  OrangeBoss_InitializeEncounter /* phase $00 */
    .4byte  OrangeBoss_SettleAtSceneSide /* phase $04 */
    .4byte  OrangeBoss_MoveAcrossArena /* phase $08 */
    .4byte  OrangeBoss_WaitBeforeRecenter /* phase $0C */
    .4byte  OrangeBoss_PrepareCharge /* phase $10 */
    .4byte  OrangeBoss_AdvanceChargeWithFlicker /* phase $14 */
    .4byte  OrangeBoss_ResolveVerticalBounce /* phase $18 */
    .4byte  OrangeBoss_LaunchAttackJump /* phase $1C */
    .4byte  OrangeBoss_FallAndRecenter /* phase $20 */
    .4byte  OrangeBoss_AwaitCapturedPlayer /* phase $24 */
    .4byte  OrangeBoss_ExecuteMoveScriptA /* phase $28 */
    .4byte  OrangeBoss_ExecuteMoveScriptB /* phase $2C */
    .4byte  OrangeBoss_RetreatToArenaSide /* phase $30 */
    .4byte  OrangeBoss_LeapAndAttack /* phase $34 */
    .4byte  OrangeBoss_LandFromLeap /* phase $38 */
    .4byte  OrangeBoss_CleanupDefeatedBoss /* phase $3C */
    .4byte  OrangeBoss_BobBeforeDefeatLaunch /* phase $40 */
    .4byte  OrangeBoss_ExitAfterDefeat /* phase $44 */
    .4byte  OrangeBoss_LaunchUpperArc /* phase $48 */
    .4byte  OrangeBoss_FallFromUpperArc /* phase $4C */
    .4byte  OrangeBoss_SettleAfterUpperArc /* phase $50 */
    .4byte  OrangeBoss_UpdateWaveSweepPose /* phase $54 */
    .4byte  OrangeBoss_SpawnTrackedProjection /* phase $58 */
    .4byte  OrangeBoss_SpawnAppearanceBurst /* phase $5C */
    .4byte  OrangeBoss_RecoverFromCapture /* phase $60 */
    .4byte  OrangeBoss_PerformFinalStrike /* phase $64 */

/*
 * Contact flash/immunity duration at +$5A, indexed by difficulty byte offset
 * 0/2/4/6. This is not an initial height; Y motion is installed separately.
 */
OrangeBoss_ContactFlashDurationByDifficulty:
    .2byte  0x003C
    .2byte  0x0048
    .2byte  0x0056
    .2byte  0x0060

OrangeBoss_InitializeEncounter:
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.b  #0x10, recRenderPriorityBucket(a5)
    move.w  #OrangeFlags_DeckClamp, OrangeBoss_BehaviorFlags(a5)
    move.l  #OrangeAnim_SideWait, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.w  #0x28, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x7, OrangeBoss_EncounterRetryTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a5)
    move.l  #RecBounds(-20, 8, -16, 16), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-12, 16, -16, 16), recPrimaryBoundsLocalTop(a5)
    move.w  #0x95f, recVitality(a5)
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #AuxiliaryObjectRecord, BannerBossRecord.w
    rts
OrangeBoss_SettleAtSceneSide:
    bsr.w  OrangeBoss_SnapXToSceneSideIfEnabled
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    ori.w  #OrangeFlags_DeckClamp, OrangeBoss_BehaviorFlags(a5)
    andi.w  #OrangeFlags_ClrWaveCos, OrangeBoss_BehaviorFlags(a5)
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_WaitAtSceneSide
    jsr  DeltaToNearerPlayer.l
    move.w  d1, d1
    bpl.opt  OrangeBoss_FaceRightAtSceneSide
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    bra.opt  OrangeBoss_AdvanceFromSceneSideWait
OrangeBoss_FaceRightAtSceneSide:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
OrangeBoss_AdvanceFromSceneSideWait:
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.l  #OrangeAnim_SideApproach, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
OrangeBoss_WaitAtSceneSide:
    rts
OrangeBoss_MoveAcrossArena:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  OrangeBoss_SetPositiveArenaMotion
    move.l  #-0x11000, recMotionX(a5)
    bra.opt  OrangeBoss_CheckArenaBoundaries
OrangeBoss_SetPositiveArenaMotion:
    move.l  #0x11000, recMotionX(a5)
OrangeBoss_CheckArenaBoundaries:
    btst  #OrangeBound_LeftEdgeBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  OrangeBoss_CheckLeftArenaBoundary
    move.w  #0x0, OrangeBoss_LifecyclePhaseTimer(a5)
    bra.opt  OrangeBoss_BeginRecenterAfterBoundary
OrangeBoss_CheckLeftArenaBoundary:
    btst  #OrangeBound_RightEdgeBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  OrangeBoss_CheckRightArenaBoundary
    move.w  #0x0, OrangeBoss_LifecyclePhaseTimer(a5)
    bra.opt  OrangeBoss_BeginRecenterAfterBoundary
OrangeBoss_CheckRightArenaBoundary:
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  OrangeBoss_SelectNextBehavior
    bsr.w  OrangeBoss_SnapXToSceneSide
    move.w  #0x40, OrangeBoss_LifecyclePhaseTimer(a5)
OrangeBoss_BeginRecenterAfterBoundary:
    subq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.l  #OrangeAnim_Recenter, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    rts
OrangeBoss_SelectNextBehavior:
    bsr.w  OrangeBoss_ChooseBehaviorByNearestPlayer
    rts
OrangeBoss_WaitBeforeRecenter:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_SelectionTimer(a5)
    beq.opt  OrangeBoss_BeginRecenterWait
    bpl.opt  OrangeBoss_ContinueRecenterWait
OrangeBoss_BeginRecenterWait:
    move.w  #OrangeBoss_PhaseSideWait, OrangeBoss_LifecyclePhase(a5)
    move.w  #0xffff, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_Recenter, recMappingFrame(a5)
OrangeBoss_ContinueRecenterWait:
    rts
OrangeBoss_ResolveVerticalBounce:
    move.w  recScreenY(a5), d0
    addi.l  #0x4000, recMotionY(a5)
    bpl.opt  OrangeBoss_CheckVerticalBounceLanding
    cmp.w  OrangeBoss_SceneAnchorY(a5), d0
    bmi.opt  OrangeBoss_ContinueVerticalBounce
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
OrangeBoss_ContinueVerticalBounce:
    rts
OrangeBoss_CheckVerticalBounceLanding:
    cmp.w  OrangeBoss_SceneAnchorY(a5), d0
    bmi.opt  OrangeBoss_ContinueVerticalBounce
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.w  OrangeBoss_CheckOffscreenRecovery
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    move.w  #OrangeBoss_PhaseSideWait, OrangeBoss_LifecyclePhase(a5)
    move.l  #0x0, recMotionY(a5)
    rts
OrangeBoss_PrepareCharge:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueCharge
    move.b  #0xb9, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x12, recDamage(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-14, 8, -12, 12), recSecondaryBoundsLocalTop(a5)
    move.w  #0x10, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_LaunchAtk, recMappingFrame(a5)
    move.w  #ProjMode_Charge, FlyingBattleshipFinale_ProjectionMode.w
    jsr  DeltaToNearerPlayer.l
    move.w  d1, d1
    bpl.opt  OrangeBoss_SetChargeMotionRight
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #-0x60000, recMotionX(a5)
    rts
OrangeBoss_SetChargeMotionRight:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.l  #0x60000, recMotionX(a5)
OrangeBoss_ContinueCharge:
    rts
OrangeBoss_AdvanceChargeWithFlicker:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueChargeWithFlicker
    move.w  OrangeBoss_BehaviorFlags(a5), d0
    andi.w  #OrangeFlags_AnyEdgeMask, d0
    bne.opt  OrangeBoss_EndChargeAndRecenter
OrangeBoss_ContinueChargeWithFlicker:
    bsr.w  SpawnSceneMotionFlickerRecordEveryOtherFrame
    rts
OrangeBoss_EndChargeAndRecenter:
    move.w  #ProjMode_Normal, FlyingBattleshipFinale_ProjectionMode.w
    move.w  #0x40, OrangeBoss_LifecyclePhaseTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #OrangeBoss_PhaseSideWait, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, OrangeBoss_SelectionTimer(a5)
    move.l  #OrangeAnim_Recenter, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    bra.w  OrangeBoss_SnapXToSceneSideIfEnabled
OrangeBoss_LaunchAttackJump:
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueAttackJumpPrep
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #-0xa0000, recMotionY(a5)
    move.w  #0x180, recScreenY(a5)
    move.w  #0x120, recScreenX(a5)
    move.l  #OrangeAnim_ArcLaunch, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    subi.w  #0x28, recVitality(a5)
    move.b  #Dpcm_OrangeBossAction, d0
    jsr  SoundCommandQueue_Enqueue.l
OrangeBoss_ContinueAttackJumpPrep:
    rts
OrangeBoss_FallAndRecenter:
    move.w  recScreenY(a5), d0
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  OrangeBoss_UpdateFallingRecenterMotion
    cmp.w  OrangeBoss_SceneAnchorY(a5), d0
    bmi.opt  OrangeBoss_ContinueFallAndRecenter
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.w  OrangeBoss_CheckOffscreenRecovery
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #OrangeBoss_PhaseSideWait, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, OrangeBoss_SelectionTimer(a5)
    move.w  #0x3c, OrangeBoss_VisibilityFlashTimer(a5)
    rts
OrangeBoss_UpdateFallingRecenterMotion:
    bsr.w  OrangeBoss_UpdateSceneSideFlag
    btst  #OrangeBoss_Boundary_RightSceneHalfBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  OrangeBoss_DriftRightDuringFall
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    subi.l  #0x1000, recMotionX(a5)
    rts
OrangeBoss_DriftRightDuringFall:
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    addi.l  #0x1000, recMotionX(a5)
OrangeBoss_ContinueFallAndRecenter:
    rts
OrangeBoss_AwaitCapturedPlayer:
    /* This waits for capture, then holds the player and selects a move script.
     * Frame residues 6/7 choose B; the other six choose A. The animation names
     * describe their shared streams, whose A/B ordering is opposite here. */
    move.w  OrangeBoss_BehaviorFlags(a5), d0
    andi.w  #OrangeFlags_AnyEdgeMask, d0
    bne.w  OrangeBoss_EndChargeAndRecenter
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_TryHoldCapturedPlayer
    move.w  #OrangeBoss_PhaseSideWait, OrangeBoss_LifecyclePhase(a5)
    bra.w  OrangeBoss_SetStandardCollisionMembership
OrangeBoss_TryHoldCapturedPlayer:
    bsr.w  OrangeBoss_HoldLinkedPlayerForMoveScript
    bne.opt  OrangeBoss_ReturnFromCaptureWait
    move.b  #Dpcm_OrangeBossAction, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x0, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x0, OrangeBoss_MoveScriptCursor(a5)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    cmpi.w  #0x6, d0
    bmi.opt  OrangeBoss_SelectMoveScriptA
    move.w  #OrangeBoss_PhaseMoveScriptB, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_MoveScriptA, recMappingFrame(a5)
    rts
OrangeBoss_SelectMoveScriptA:
    move.w  #OrangeBoss_PhaseMoveScriptA, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_MoveScriptB, recMappingFrame(a5)
OrangeBoss_ReturnFromCaptureWait:
    rts
OrangeBoss_ExecuteMoveScriptA:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    movea.l  #OrangeBoss_MoveScriptA, a0
    bsr.w  OrangeBoss_StepLinkedRecordMoveScript
    beq.opt  OrangeBoss_ContinueMoveScriptA
    bsr.w  OrangeBoss_SetStandardCollisionMembership
    addq.w  #0x8, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x20, OrangeBoss_LifecyclePhaseTimer(a5)
    bclr  #CollisionList7Bit, recCollisionMembership(a5)
    movea.w  OrangeBoss_LinkedRecord(a5), a0
    move.w  #0x0, OrangeBoss_LinkedRecord(a5)
    move.b  #CollisionStatus_None, recCollisionStatus(a5)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    move.l  #-0x34000, recMotionY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  OrangeBoss_ThrowScriptARight
    move.l  #-0x8000, recMotionX(a0)
    rts
OrangeBoss_ThrowScriptARight:
    move.l  #0x8000, recMotionX(a0)
OrangeBoss_ContinueMoveScriptA:
    rts
OrangeBoss_ExecuteMoveScriptB:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    movea.l  #OrangeBoss_MoveScriptB, a0
    bsr.w  OrangeBoss_StepLinkedRecordMoveScript
    beq.opt  OrangeBoss_ContinueMoveScriptB
    bsr.w  OrangeBoss_SetStandardCollisionMembership
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x20, OrangeBoss_LifecyclePhaseTimer(a5)
    bclr  #CollisionList7Bit, recCollisionMembership(a5)
    movea.w  OrangeBoss_LinkedRecord(a5), a0
    move.w  #0x0, OrangeBoss_LinkedRecord(a5)
    move.b  #CollisionStatus_None, recCollisionStatus(a5)
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a0)
    bset  #CollisionPolicy_ReceivedAttackTagBit, recCollisionPolicy(a0)
    move.l  #-0x68000, recMotionY(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  OrangeBoss_ThrowScriptBRight
    move.l  #-0x40000, recMotionX(a0)
    rts
OrangeBoss_ThrowScriptBRight:
    move.l  #0x40000, recMotionX(a0)
OrangeBoss_ContinueMoveScriptB:
    rts
OrangeBoss_RetreatToArenaSide:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    bset  #OrangeBound_DeckDeltaXBit, OrangeBoss_SceneBoundaryFlags(a5)
    bset  #OrangeBound_ClampXBit, OrangeBoss_SceneBoundaryFlags(a5)
    bclr  #OrangeBoss_Projection_WaveHeightBit, OrangeBoss_ProjectionFlags(a5)
    bclr  #OrangeBoss_Projection_CosineXBit, OrangeBoss_ProjectionFlags(a5)
    move.l  #0x0, recMotionX(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueArenaSideRetreat
    move.w  #OrangeBoss_PhaseSideWait, OrangeBoss_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_Recenter, recMappingFrame(a5)
OrangeBoss_ContinueArenaSideRetreat:
    rts
OrangeBoss_LeapAndAttack:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  OrangeBoss_ContinueLeapAndAttack
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.opt  OrangeBoss_ContinueLeapAndAttack
    move.b  #Dpcm_OrangeBossAction, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 12, -4, 14), recSecondaryBoundsLocalTop(a5)
    move.w  #0xa, recDamage(a5)
    move.w  #0x8, OrangeBoss_SelectionTimer(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_Leap, recMappingFrame(a5)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bne.opt  OrangeBoss_AccelerateLeapLeft
    addi.l  #0x20000, recMotionX(a5)
    rts
OrangeBoss_AccelerateLeapLeft:
    subi.l  #0x20000, recMotionX(a5)
OrangeBoss_ContinueLeapAndAttack:
    rts
OrangeBoss_LandFromLeap:
    addi.l  #0x4000, recMotionY(a5)
    move.w  recScreenY(a5), d0
    sub.w  OrangeBoss_SceneAnchorY(a5), d0
    bmi.opt  OrangeBoss_ContinueLeapLanding
    cmpi.w  #0xc, d0
    bpl.w  OrangeBoss_CheckOffscreenRecovery
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.w  OrangeBoss_CheckOffscreenRecovery
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    move.l  #0x0, recMotionY(a5)
    move.w  #0x8, d0
    bsr.w  OrangeBoss_SetRankAdjustedLifecycleTimer
    move.w  #OrangeBoss_PhaseRetreat, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, OrangeBoss_SelectionTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #OrangeFrame_LeapLand, recMappingFrame(a5)
OrangeBoss_ContinueLeapLanding:
    rts
OrangeBoss_SpawnTrackedProjection:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueTrackedProjectionDelay
    move.w  #OrangeBoss_PhaseRetreat, OrangeBoss_LifecyclePhase(a5)
    bsr.w  OrangeBoss_SpawnTrackedProjectionRecord
    bset  #OrangeBoss_Projection_TrackedTrailBit, OrangeBoss_ProjectionFlags(a5)
    move.w  #0x28, d0
    bsr.w  OrangeBoss_SetRankAdjustedLifecycleTimer
    move.w  #0x0, OrangeBoss_SelectionTimer(a5)
OrangeBoss_ContinueTrackedProjectionDelay:
    rts
OrangeBoss_SpawnAppearanceBurst:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueAppearanceBurstDelay
    move.w  #OrangeBoss_PhaseRetreat, OrangeBoss_LifecyclePhase(a5)
    bsr.w  OrangeBoss_SpawnFiveVelocityScriptAppearanceBurst
    move.w  #0x1e, d0
    bsr.w  OrangeBoss_SetRankAdjustedLifecycleTimer
    move.w  #0x0, OrangeBoss_SelectionTimer(a5)
OrangeBoss_ContinueAppearanceBurstDelay:
    rts
OrangeBoss_LaunchUpperArc:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    move.l  #0x0, recMotionX(a5)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueUpperArcLaunch
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.l  #-0x5e000, recMotionY(a5)
    ori.w  #OrangeFlags_WaveDeck, OrangeBoss_BehaviorFlags(a5)
    andi.w  #OrangeFlags_ClrCosClamp, OrangeBoss_BehaviorFlags(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_ArcLaunch, recMappingFrame(a5)
OrangeBoss_ContinueUpperArcLaunch:
    rts
OrangeBoss_FallFromUpperArc:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  OrangeBoss_ContinueUpperArcFall
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #OrangeFrame_SweepA, recMappingFrame(a5)
OrangeBoss_ContinueUpperArcFall:
    rts
OrangeBoss_SettleAfterUpperArc:
    addi.l  #0x4000, recMotionY(a5)
    move.w  recScreenY(a5), d0
    cmp.w  OrangeBoss_SceneAnchorY(a5), d0
    bmi.opt  OrangeBoss_ContinueUpperArcLanding
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.w  OrangeBoss_CheckOffscreenRecovery
    move.l  #0x0, recMotionX(a5)
    move.l  #0x0, recMotionY(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 16, -32, 32), recSecondaryBoundsLocalTop(a5)
    move.w  #0x5, recDamage(a5)
    ori.w  #OrangeFlags_WaveCos, OrangeBoss_BehaviorFlags(a5)
    andi.w  #OrangeFlags_ClrDeckClamp, OrangeBoss_BehaviorFlags(a5)
    move.w  #0x80, OrangeBoss_LifecyclePhaseTimer(a5)
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
OrangeBoss_ContinueUpperArcLanding:
    rts
OrangeBoss_UpdateWaveSweepPose:
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_ContinueWaveSweep
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenX(a0), recScreenX(a5)
    move.w  #OrangeBoss_PhaseLeapLand, OrangeBoss_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-12, 12, -4, 14), recSecondaryBoundsLocalTop(a5)
    move.w  #0xa, recDamage(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_Leap, recMappingFrame(a5)
    move.l  #-0x1c000, recMotionY(a5)
    ori.w  #OrangeFlags_ClampX, OrangeBoss_BehaviorFlags(a5)
    andi.w  #OrangeFlags_ClrWaveCosDeck, OrangeBoss_BehaviorFlags(a5)
    rts
OrangeBoss_ContinueWaveSweep:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  OrangeBoss_UpdateSweepAnimation
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
OrangeBoss_UpdateSweepAnimation:
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x5, d0
    andi.w  #0x1fe, d0
    cmpi.w  #0x180, d0
    bpl.opt  OrangeBoss_SweepAnimationPhase180
    cmpi.w  #0x100, d0
    bpl.opt  OrangeBoss_SweepAnimationPhase100
    cmpi.w  #0x80, d0
    bpl.opt  OrangeBoss_SweepAnimationPhase080
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #OrangeFrame_SweepB, recMappingFrame(a5)
    rts
OrangeBoss_SweepAnimationPhase080:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #OrangeFrame_SweepA, recMappingFrame(a5)
    rts
OrangeBoss_SweepAnimationPhase180:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #OrangeFrame_SweepA, recMappingFrame(a5)
    rts
OrangeBoss_SweepAnimationPhase100:
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.l  #OrangeFrame_SweepB, recMappingFrame(a5)
    rts
OrangeBoss_RecoverFromCapture:
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  OrangeBoss_ContinueCaptureRecovery
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_Descending, recMappingFrame(a5)
OrangeBoss_ContinueCaptureRecovery:
    rts
OrangeBoss_PerformFinalStrike:
    btst  #0x7, recMotionX(a5)
    beq.opt  OrangeBoss_SetFinalStrikeFacingRight
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    bra.opt  OrangeBoss_ContinueFinalStrikeDescent
OrangeBoss_SetFinalStrikeFacingRight:
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
OrangeBoss_ContinueFinalStrikeDescent:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  OrangeBoss_ContinueFinalStrike
    move.w  recScreenY(a5), d0
    sub.w  OrangeBoss_SceneAnchorY(a5), d0
    bmi.opt  OrangeBoss_ContinueFinalStrike
    cmpi.w  #0xc, d0
    bpl.w  OrangeBoss_CheckOffscreenRecovery
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.w  OrangeBoss_CheckOffscreenRecovery
    move.w  OrangeBoss_SceneAnchorY(a5), recScreenY(a5)
    tst.w  OrangeBoss_VisibilityFlashTimer(a5)
    bne.opt  OrangeBoss_ContinueFinalStrikeRecovery
    move.w  #0x40, OrangeBoss_VisibilityFlashTimer(a5)
    move.l  #-0x2c000, recMotionY(a5)
    move.l  recMotionX(a5), d0
    asr.l  #0x2, d0
    move.l  d0, recMotionX(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_DefeatPres, recMappingFrame(a5)
    subi.w  #0x1a4, recVitality(a5)
    rts
OrangeBoss_ContinueFinalStrikeRecovery:
    move.w  #0x10, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #OrangeBoss_PhaseRetreat, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, OrangeBoss_SelectionTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    ori.w  #OrangeFlags_DeckClamp, OrangeBoss_BehaviorFlags(a5)
    andi.w  #OrangeFlags_ClrWaveCos, OrangeBoss_BehaviorFlags(a5)
OrangeBoss_ContinueFinalStrike:
    rts
OrangeBoss_CleanupDefeatedBoss:
    /* Optional proxy links are retired but NOT cleared. Clearing the full flags
     * word below also clears boundary bit 0 before the later mapping test;
     * SelectDefeatFrameForRightSide is therefore not reached from this entry. */
    tst.w  Finale_ProjRecToHide.w
    beq.opt  OrangeBoss_HidePendingProjectionRecord
    movea.w  Finale_ProjRecToHide.w, a0
    move.w  #RecControl_Retire, recRenderState(a0)
OrangeBoss_HidePendingProjectionRecord:
    tst.w  Finale_TrackedProjRec.w
    beq.opt  OrangeBoss_HideTrackedProjectionRecord
    movea.w  Finale_TrackedProjRec.w, a0
    move.w  #RecControl_Retire, recRenderState(a0)
OrangeBoss_HideTrackedProjectionRecord:
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  #0xffff, OrangeBoss_VisibilityFlashTimer(a5)
    move.w  #OrangeFlags_None, OrangeBoss_BehaviorFlags(a5)
    clr.b  recCollisionMembership(a5)
    clr.w  recVitality(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #RecControl_RenderMovingTimedPacked, recRenderState(a5)
    move.w  #0x10, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  recScreenY(a5), OrangeBoss_DefeatSavedY(a5)
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.opt  OrangeBoss_SelectDefeatFrameForRightSide
    move.l  #OrangeAnim_DefeatPres, recMappingFrame(a5)
    rts
OrangeBoss_SelectDefeatFrameForRightSide:
    move.l  #OrangeAnim_Descending, recMappingFrame(a5)
    rts
OrangeBoss_BobBeforeDefeatLaunch:
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_UpdateDefeatFallBob
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x4, OrangeBoss_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingPacked, recRenderState(a5)
    move.l  #OrangeFrame_DefeatFall, recMappingFrame(a5)
    move.l  #-0x70000, recMotionY(a5)
    cmpi.w  #0x120, recScreenX(a5)
    bpl.opt  OrangeBoss_SetDefeatFallMotionLeft
    move.l  #0x20000, recMotionX(a5)
    rts
OrangeBoss_SetDefeatFallMotionLeft:
    move.l  #-0x20000, recMotionX(a5)
    rts
OrangeBoss_UpdateDefeatFallBob:
    move.w  OrangeBoss_DefeatSavedY(a5), d0
    btst  #OrangeDefeat_BobOffsetBit, OrangeBoss_LifecyclePhaseTimerLowByte(a5)
    bne.opt  OrangeBoss_KeepDefeatSpriteVisible
    subq.w  #0x4, d0
OrangeBoss_KeepDefeatSpriteVisible:
    move.w  d0, recScreenY(a5)
    btst  #OrangeDefeat_VisibleBit, OrangeBoss_LifecyclePhaseTimerLowByte(a5)
    bne.opt  OrangeBoss_EnableDefeatSpriteDuringFall
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
OrangeBoss_EnableDefeatSpriteDuringFall:
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    rts
OrangeBoss_ExitAfterDefeat:
    bsr.w  SpawnScriptedAppearanceFallingTrailEveryFourFrames
    addi.l  #0x4400, recMotionY(a5)
    bmi.opt  OrangeBoss_ContinueDefeatExit
    bset  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    cmpi.w  #0x180, recScreenY(a5)
    bmi.opt  OrangeBoss_ContinueDefeatExit
    move.w  #RecControl_Hidden, recRenderState(a5)
    move.w  #0x60, FlyingBattleshipFinale_RetireDelay(a5)
    move.w  #0x18, FlyingBattleshipFinale_RetireProgress(a5)
    addq.w  #0x4, FlyingBattleshipFinale_LifecyclePhase(a5)
    move.w  #BannerMode_StageClearBegin, BannerMode.w
    bset  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bset  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
OrangeBoss_ContinueDefeatExit:
    rts
/*
 * Choose the next attack using the shared nearer-player result. Memory BTST
 * on SceneFrameCounter reads high-byte bit 2 (word bit 10), NOT word bit 2.
 * @input A5.l controller; active-player mask and fixed player XY; even rank 0..14
 * @trash A0 A1 D0 D1 D2 D5
 * @effect chooses capture/burst, upper arc, leap, charge or tracked spawn and
 *         installs their timers/motion/animation. Tracked request inhibits spawns.
 * @note No target falls into capture setup; P2 wins equal eligible X distance.
 *       Frame modulo 64/128 gates and RandomState&7 are distinct tests. Other GP
 *       preserved; no public CCR result, allocation, sound or hardware writes.
 */
OrangeBoss_ChooseBehaviorByNearestPlayer:
    jsr  DeltaToNearerPlayer.l
    btst  #0x2, SceneFrameCounter.w
    bne.w  OrangeBoss_ChooseDistanceBand
    cmpi.w  #0x90, d0
    bpl.w  OrangeBoss_ChooseFarRangeBehavior
    cmpi.w  #0x24, d0
    bpl.opt  OrangeBoss_ChooseMidRangeBehavior
OrangeBoss_ChooseCloseRangeBehavior:
    move.w  d5, d5
    bmi.opt  OrangeBoss_ChooseCaptureWait
    cmpi.w  #0x10, d5
    bmi.opt  OrangeBoss_ChooseCaptureWait
    btst  #OrangeBoss_Projection_TrackedTrailBit, OrangeBoss_ProjectionFlags(a5)
    bne.w  OrangeBoss_KeepCurrentBehavior
    move.w  #OrangeBoss_PhaseBurstSpawn, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_LinkRelease, recMappingFrame(a5)
    move.w  #0x20, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x8, OrangeBoss_SelectionTimer(a5)
    move.l  #0x0, recMotionX(a5)
    rts
OrangeBoss_ChooseCaptureWait:
    bsr.w  OrangeBoss_ConfigureCollisionAndClearLink
    move.w  #OrangeBoss_PhaseCaptureWait, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x20, OrangeBoss_LifecyclePhaseTimer(a5)
    rts
OrangeBoss_ChooseMidRangeBehavior:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3f, d0
    bne.w  OrangeBoss_KeepCurrentBehavior
    move.w  #OrangeBoss_PhaseUpperArcPrep, OrangeBoss_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x10, d0
    bsr.w  OrangeBoss_SetRankAdjustedLifecycleTimer
    move.w  #0x8, OrangeBoss_SelectionTimer(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_SideWait, recMappingFrame(a5)
    bsr.w  OrangeBoss_UpdateSceneSideFlag
    btst  #OrangeBoss_Boundary_RightSceneHalfBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  OrangeBoss_SetUpperArcApproachRight
    move.l  #-0x18000, recMotionX(a5)
    rts
OrangeBoss_SetUpperArcApproachRight:
    move.l  #0x18000, recMotionX(a5)
    rts
OrangeBoss_ChooseFarRangeBehavior:
    tst.w  DifficultySetting.w
    beq.opt  OrangeBoss_KeepCurrentBehavior
    btst  #OrangeBoss_Projection_TrackedTrailBit, OrangeBoss_ProjectionFlags(a5)
    bne.opt  OrangeBoss_KeepCurrentBehavior
    move.w  #OrangeBoss_PhaseTrackedSpawn, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x0, recWordMappingTimer(a5)
    move.l  #OrangeAnim_ImpactRecov, recMappingFrame(a5)
    move.w  #0x20, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x8, OrangeBoss_SelectionTimer(a5)
    move.l  #0x0, recMotionX(a5)
OrangeBoss_KeepCurrentBehavior:
    rts
OrangeBoss_ChooseDistanceBand:
    cmpi.w  #0x78, d0
    bpl.opt  OrangeBoss_ChooseLongRangeAttack
    cmpi.w  #0x18, d0
    bpl.opt  OrangeBoss_ChooseMidRangeJump
    bra.w  OrangeBoss_ChooseCloseRangeBehavior
OrangeBoss_ChooseMidRangeJump:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7f, d0
    bne.opt  OrangeBoss_KeepBehaviorAfterRandomGate
    move.w  #OrangeBoss_PhaseLeapRise, OrangeBoss_LifecyclePhase(a5)
    move.w  #OrangeFlags_DeckClamp, OrangeBoss_BehaviorFlags(a5)
    move.l  #-0x60000, recMotionY(a5)
    rts
OrangeBoss_ChooseLongRangeAttack:
    move.w  RandomState.w, d0
    andi.w  #0x7, d0
    bne.opt  OrangeBoss_KeepBehaviorAfterRandomGate
    move.w  #OrangeBoss_PhaseChargePrep, OrangeBoss_LifecyclePhase(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x8, OrangeBoss_SelectionTimer(a5)
    move.w  #0x12, d0
    bsr.w  OrangeBoss_SetRankAdjustedLifecycleTimer
    move.l  #OrangeAnim_Approach, recMappingFrame(a5)
    move.w  #0x0, recWordMappingTimer(a5)
OrangeBoss_KeepBehaviorAfterRandomGate:
    rts
/*
 * Set field $4D bit 6 when the object's X is on or beyond the right half of the
 * scene interval centered at $FFFF9804+$0120.
 */
OrangeBoss_UpdateSceneSideFlag:
    move.w  recScreenX(a5), d0
    sub.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    cmpi.w  #0x120, d0
    bpl.opt  OrangeBoss_MarkRightSceneHalf
    bclr  #OrangeBoss_Boundary_RightSceneHalfBit, OrangeBoss_SceneBoundaryFlags(a5)
    rts
OrangeBoss_MarkRightSceneHalf:
    bset  #OrangeBoss_Boundary_RightSceneHalfBit, OrangeBoss_SceneBoundaryFlags(a5)
    rts
OrangeBoss_SnapXToSceneSideIfEnabled:
    btst  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  OrangeBoss_KeepCurrentX
/*
 * Snap X to the left or right scene boundary selected by field $4D bit 6.
 */
OrangeBoss_SnapXToSceneSide:
    bsr.opt  OrangeBoss_UpdateSceneSideFlag
    btst  #OrangeBoss_Boundary_RightSceneHalfBit, OrangeBoss_SceneBoundaryFlags(a5)
    bne.opt  OrangeBoss_SnapToRightSceneBoundary
    move.w  #0xa2, d0
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    move.w  d0, recScreenX(a5)
    rts
OrangeBoss_SnapToRightSceneBoundary:
    move.w  #0x19e, d0
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    move.w  d0, recScreenX(a5)
OrangeBoss_KeepCurrentX:
    rts
OrangeBoss_CheckOffscreenRecovery:
    btst  #0x7, recMotionY(a5)
    bne.opt  OrangeBoss_ContinueInBoundsBehavior
    cmpi.w  #0x180, recScreenY(a5)
    bmi.opt  OrangeBoss_ContinueInBoundsBehavior
    move.w  #OrangeBoss_PhaseOffscreenJump, OrangeBoss_LifecyclePhase(a5)
    move.w  #0x20, OrangeBoss_LifecyclePhaseTimer(a5)
    move.w  #0x7fff, OrangeBoss_VisibilityFlashTimer(a5)
    move.w  #0x8, OrangeBoss_EncounterRetryTimer(a5)
    bset  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a5)
OrangeBoss_ContinueInBoundsBehavior:
    rts
/*
 * Shared by Orange and the linked-arena controller; the child owns its lifecycle.
 * @input A5.l source record with full 16.16 XY and tile attributes
 * @trash A0 D0
 * @effect on even frames, ordinary D400 allocation installs SceneMotionFlickerRecord,
 *         full XY and tile base $6C0 with the parent's horizontal flip (word bit 11).
 *         No other child fields are cleared; full pool or odd frame writes nothing.
 *         No direct hardware writes, source mutation or sound submission.
 * @note All other GP registers preserved; no public CCR result.
 */
SpawnSceneMotionFlickerRecordEveryOtherFrame:
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    bne.opt  SpawnSceneMotionFlickerRecord_SkipFrameOrNoFreeRecord
    jsr  FindFreeRecord_D400.l
    bne.opt  SpawnSceneMotionFlickerRecord_SkipFrameOrNoFreeRecord
    move.w  #ObjectSelector_SceneMotionFlickerRecord, recType(a0)
    move.l  recScreenX(a5), recScreenX(a0)
    move.l  recScreenY(a5), recScreenY(a0)
    move.w  recTileAttributes(a5), d0
    andi.w  #VDP_TileHFlip, d0
    ori.w  #0x6c0, d0
    move.w  d0, recTileAttributes(a0)
SpawnSceneMotionFlickerRecord_SkipFrameOrNoFreeRecord:
    rts
/*
 * Configure collision fields and clear the linked-player pointer in field $40.
 */
OrangeBoss_ConfigureCollisionAndClearLink:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit|1<<CollisionList7Bit), recCollisionMembership(a5)
    move.l  #RecBounds(-20, 12, -24, 24), recSecondaryBoundsLocalTop(a5)
    move.w  #0x0, OrangeBoss_LinkedRecord(a5)
    rts
/*
 * Hold ONLY fixed player A400/A600: set its attachment-hold policy and clear
 * both full velocities. The player owner consumes/clears this bit each tick.
 * @input A5.l controller with optional short player link +$40
 * @output D0.w original valid link, or 2 for zero/nonplayer link
 * @trash A0
 * @effect valid player policy/motion only; does not clear the controller link.
 * @note Valid returns Z=1,NVC=0; invalid Z=0,NVC=0. X and D0 upper word retained.
 */
OrangeBoss_HoldLinkedPlayerForMoveScript:
    move.w  OrangeBoss_LinkedRecord(a5), d0
    movea.w  d0, a0
    beq.opt  OrangeBoss_ReportMissingLinkedPlayer
    cmpi.w  #Player1Record, d0
    beq.opt  OrangeBoss_ResetLinkedPlayerMotion
    cmpi.w  #Player2Record, d0
    beq.opt  OrangeBoss_ResetLinkedPlayerMotion
OrangeBoss_ReportMissingLinkedPlayer:
    move.w  #0x2, d0
    rts
OrangeBoss_ResetLinkedPlayerMotion:
    bset  #OrangeBoss_PlayerHoldBit, recCollisionPolicy(a0)
    move.l  #0x0, recMotionX(a0)
    move.l  #0x0, recMotionY(a0)
    rts
OrangeBoss_SetStandardCollisionMembership:
    move.b  #(1<<CollisionList2Bit|1<<CollisionList6Bit), recCollisionMembership(a5)
    rts
/*
 * Hold the linked player every tick, loading (duration, dx, dy) only when the
 * decremented timer sets N. Duration d therefore occupies d+1 update calls.
 * @input A5.l controller with valid occupied player link; A0.l native script
 * @output D0.w 0 waiting/loaded row, 2 on any negative duration (native $FFFF)
 * @trash A1 D1 D2
 * @effect sets player hold; changes integer XY on a row load, retaining fractions
 *         and motion. Advances +$52 by six only for a nonnegative row.
 * @note Returns Z=1 for row/wait, Z=0 for terminator, NVC=0; D0 upper preserved,
 *       X path-dependent. No link/cursor validation, queue or hardware writes.
 */
OrangeBoss_StepLinkedRecordMoveScript:
    movea.w  OrangeBoss_LinkedRecord(a5), a1
    bset  #OrangeBoss_PlayerHoldBit, recCollisionPolicy(a1)
    subq.w  #0x1, OrangeBoss_LifecyclePhaseTimer(a5)
    bpl.opt  OrangeBoss_MoveScriptWaiting
    move.w  OrangeBoss_MoveScriptCursor(a5), d0
    move.w  (a0, d0.w), OrangeBoss_LifecyclePhaseTimer(a5)
    bmi.opt  OrangeBoss_MoveScriptFinished
    addq.w  #0x2, d0
    move.w  (a0, d0.w), d1
    addq.w  #0x2, d0
    move.w  (a0, d0.w), d2
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  OrangeBoss_ApplyLinkedMoveOffset
    eori.w  #0xffff, d1
    addq.w  #0x1, d1
OrangeBoss_ApplyLinkedMoveOffset:
    add.w  recScreenX(a5), d1
    move.w  d1, recScreenX(a1)
    add.w  recScreenY(a5), d2
    move.w  d2, recScreenY(a1)
    addq.w  #0x6, OrangeBoss_MoveScriptCursor(a5)
OrangeBoss_MoveScriptWaiting:
    move.w  #0x0, d0
    rts
OrangeBoss_MoveScriptFinished:
    move.w  #0x2, d0
    rts

/*
 * Native six-byte (duration, signed dx, signed dy) rows, negative duration ends.
 * Phase $28 uses A, phase $2C B. Horizontal flip negates dx before word addition.
 */
OrangeBoss_MoveScriptA:
    .2byte  0x0007,0x0010,0xFFF0 /* duration, dx +16, dy -16 */
    .2byte  0x0006,0xFFF8,0xFFDC /* duration, dx -8, dy -36 */
    .2byte  0x0006,0xFFE0,0x0000 /* duration, dx -32, dy 0 */
    .2byte  0xFFFF /* negative duration ends */
OrangeBoss_MoveScriptB:
    .2byte  0x0006,0x0000,0xFFD8 /* duration, dx 0, dy -40 */
    .2byte  0x0004,0x0018,0xFFF0 /* duration, dx +24, dy -16 */
    .2byte  0xFFFF /* negative duration ends */

/*
 * Add the RunningRank-indexed bias to D0 and store the resulting lifecycle timer in
 * field $50.
 */
OrangeBoss_SetRankAdjustedLifecycleTimer:
    movea.l  #OrangeBoss_RankTimerBias, a0
    move.w  RunningRank.w, d1
    move.w  (a0, d1.w), d1
    add.w  d1, d0
    move.w  d0, OrangeBoss_LifecyclePhaseTimer(a5)
    rts

/*
 * Added to the value written to $50, indexed by RunningRank.
 */
OrangeBoss_RankTimerBias:
    .2byte  0x0040
    .2byte  0x003A
    .2byte  0x0034
    .2byte  0x002E
    .2byte  0x0028
    .2byte  0x0008
    .2byte  0x0004
    .2byte  0x0000

/*
 * Shared by Orange's defeat and the linked-arena controller.
 * @input A5.l source record with integer XY and 16.16 VY
 * @trash A0 D0
 * @effect every fourth frame, nonnegative VY high word queues $CE BEFORE ordinary
 *         D400 allocation (including a full pool). Success installs ScriptedAppearance,
 *         AppearanceScript_BurstPal0Flicker, integer XY and VY=-$4000. Child phase, fractions,
 *         VX, rendering and collision fields survive; source is not mutated.
 *         No direct hardware writes; skipped frames do not submit sound or allocate.
 * @note All other GP registers preserved; no public CCR result.
 */
SpawnScriptedAppearanceFallingTrailEveryFourFrames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SpawnScriptedAppearanceFallingTrail_Return
    tst.w  recMotionY(a5)
    bmi.opt  SpawnScriptedAppearanceFallingTrail_AllocateRecord
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
SpawnScriptedAppearanceFallingTrail_AllocateRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  SpawnScriptedAppearanceFallingTrail_Return
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal0Flicker, Finale_SpawnAppOrLife(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  #-0x4000, recMotionY(a0)
SpawnScriptedAppearanceFallingTrail_Return:
    rts
/*
 * Select a PREFIX length from Plane A's HScroll sample; source/destination
 * always start at the first block. Require sample < $EAE0 in the ordinary
 * signed arena: after eight thresholds D7=-1 still enters DBRA (65536 blocks).
 * Each selected block consumes $40 queue bytes; at most eight use $200.
 */
FlyingBattleshipFinale_QueueVisibleAnimatedTileStrip:
    move.w  FlyingBattleshipFinale_PlaneAHScrollSample.w, d4
    move.w  #0xea00, d5
    move.w  #0x7, d6
    move.w  #0x7, d7
FlyingBattleshipFinale_AdvanceVisibleStripThreshold:
    cmp.w  d5, d4
    bmi.opt  FlyingBattleshipFinale_QueueAnimatedTileStrip_TransferNext
    addi.w  #0x20, d5
    subq.w  #0x1, d7
    dbra  d6, FlyingBattleshipFinale_AdvanceVisibleStripThreshold
    .if GH_OPTIMIZE
    bra.s  FlyingBattleshipFinale_QueueAnimatedTileStrip_TransferNext
/*
 * Queue up to eight 4x4 transfers across the strip at VRAM $C428..$C467.
 * Frame bit 1 alternates between $FFFF5800 and $FFFF5900 (changes every 2 frames):
 * skip the entire upload when both block count (d7) and toggle bit match VRAM,
 * and on flip transpose the blocks into 4 contiguous 64-byte rows at
 * Finale_AnimStripRowBuf ($FFFFE900) so only 4 row DMAs are queued instead of 32.
 */
    .else
    bra.w  FlyingBattleshipFinale_QueueAnimatedTileStrip_TransferNext
/*
 * Queue eight 4x4 transfers across the strip at VRAM $C428. Frame bit 1
 * alternates the source between the two buffers at $FFFF5800/$FFFF5900.
 */
    .endif
FlyingBattleshipFinale_QueueAnimatedTileStrip:
    .if GH_OPTIMIZE
    moveq  #0x7, d7
    .else
    move.w  #0x7, d7
    .endif
FlyingBattleshipFinale_QueueAnimatedTileStrip_TransferNext:
    .if GH_OPTIMIZE
    tst.w  d7
    bmi.w  FlyingBattleshipFinale_QueueAnimatedTileStrip_Done
    move.w  d7, d0
    ori.b  #0x80, d0
    .else
    move.w  #0xc428, d1
    .endif
    btst  #SceneFrame_2FrameToggleBit, SceneFrameCounter_LowByte.w
    .if GH_OPTIMIZE
    beq.s  FlyingBattleshipFinale_QueueAnimatedTileStrip_CheckDirty
    ori.b  #0x10, d0
FlyingBattleshipFinale_QueueAnimatedTileStrip_CheckDirty:
    cmp.b  Finale_AnimStripState.w, d0
    beq.w  FlyingBattleshipFinale_QueueAnimatedTileStrip_Done
    move.b  d0, Finale_AnimStripState.w
    movem.l  d2/a0-a1, -(a7)
    btst  #0x4, d0
    bne.s  FlyingBattleshipFinale_QueueAnimatedTileStrip_UseSecondBuffer
    lea.l  (SceneMap_ForegroundMetatileDefinitions+0x1800).l, a0
    bra.s  FlyingBattleshipFinale_QueueAnimatedTileStrip_Transpose
    .else
    bne.w  FlyingBattleshipFinale_QueueAnimatedTileStrip_UseSecondBuffer
    move.l  #0xffff5800, d0
    bra.w  FlyingBattleshipFinale_QueueAnimatedTileStrip_AppendBlock
    .endif
FlyingBattleshipFinale_QueueAnimatedTileStrip_UseSecondBuffer:
    .if GH_OPTIMIZE
    lea.l  (SceneMap_ForegroundMetatileDefinitions+0x1900).l, a0
FlyingBattleshipFinale_QueueAnimatedTileStrip_Transpose:
    lea.l  Finale_AnimStripRowBuf.w, a1
    move.w  d7, d1
FlyingBattleshipFinale_QueueAnimatedTileStrip_TransposeLoop:
    move.l  (a0)+, (a1)
    move.l  (a0)+, 0x04(a1)
    move.l  (a0)+, 0x40(a1)
    move.l  (a0)+, 0x44(a1)
    move.l  (a0)+, 0x80(a1)
    move.l  (a0)+, 0x84(a1)
    move.l  (a0)+, 0xC0(a1)
    move.l  (a0)+, 0xC4(a1)
    addq.w  #0x8, a1
    dbra  d1, FlyingBattleshipFinale_QueueAnimatedTileStrip_TransposeLoop
    /* Queue 4 contiguous row DMAs: words = (d7 + 1) * 4 (max 32 = 0x20). */
    moveq  #0x1, d2
    add.w  d7, d2
    lsl.w  #0x2, d2
    ori.l  #(VDP_RegCommand_DmaLengthHigh<<16)|VDP_RegCommand_DmaLengthLow, d2
    movea.w  VdpDmaQueue_Cursor.w, a0
    /* Row 0: $FFFFE900 -> VRAM $C428 */
    move.l  #0x44280083, -(a0)
    move.l  #(VDP_DmaSourceMidCommand(Finale_AnimStripRowBuf)<<16)|VDP_DmaSourceLowCommand(Finale_AnimStripRowBuf), -(a0)
    move.l  #(VDP_AutoIncrement_2<<16)|VDP_DmaSourceHigh_WorkRam, -(a0)
    move.l  d2, -(a0)
    /* Row 1: $FFFFE940 -> VRAM $C4A8 */
    move.l  #0x44A80083, -(a0)
    move.l  #(VDP_DmaSourceMidCommand(Finale_AnimStripRowBuf+0x40)<<16)|VDP_DmaSourceLowCommand(Finale_AnimStripRowBuf+0x40), -(a0)
    move.l  #(VDP_AutoIncrement_2<<16)|VDP_DmaSourceHigh_WorkRam, -(a0)
    move.l  d2, -(a0)
    /* Row 2: $FFFFE980 -> VRAM $C528 */
    move.l  #0x45280083, -(a0)
    move.l  #(VDP_DmaSourceMidCommand(Finale_AnimStripRowBuf+0x80)<<16)|VDP_DmaSourceLowCommand(Finale_AnimStripRowBuf+0x80), -(a0)
    move.l  #(VDP_AutoIncrement_2<<16)|VDP_DmaSourceHigh_WorkRam, -(a0)
    move.l  d2, -(a0)
    /* Row 3: $FFFFE9C0 -> VRAM $C5A8 */
    move.l  #0x45A80083, -(a0)
    move.l  #(VDP_DmaSourceMidCommand(Finale_AnimStripRowBuf+0xC0)<<16)|VDP_DmaSourceLowCommand(Finale_AnimStripRowBuf+0xC0), -(a0)
    move.l  #(VDP_AutoIncrement_2<<16)|VDP_DmaSourceHigh_WorkRam, -(a0)
    move.l  d2, -(a0)
    move.w  a0, VdpDmaQueue_Cursor.w
    movem.l  (a7)+, d2/a0-a1
FlyingBattleshipFinale_QueueAnimatedTileStrip_Done:
    .else
    move.l  #0xffff5900, d0
FlyingBattleshipFinale_QueueAnimatedTileStrip_AppendBlock:
    jsr  VdpDmaQueue_Append4x4Block.l
    addi.l  #0x20, d0
    addq.w  #0x8, d1
    dbra  d7, FlyingBattleshipFinale_QueueAnimatedTileStrip_AppendBlock
    .endif
    rts
/*
 * Queue eight copies of the SAME 4x4 source at $4000 to VRAM $C428..$C460.
 */
FlyingBattleshipFinale_QueueStaticTileStrip:
    .if GH_OPTIMIZE
    clr.b  Finale_AnimStripState.w
    clr.b  Finale_PlaneBArenaBlockState.w
    .endif
    move.w  #0x7, d7
    move.w  #GameVram_PlaneA+0x428, d1
    move.l  #SceneMap_ForegroundMetatileDefinitions, d0
FlyingBattleshipFinale_QueueStaticTileStrip_AppendBlock:
    jsr  VdpDmaQueue_Append4x4Block.l
    addq.w  #0x8, d1
    dbra  d7, FlyingBattleshipFinale_QueueStaticTileStrip_AppendBlock
    rts
FlyingBattleshipFinale_QueuePlaneBTransitionBlock:
    move.w  #GameVram_PlaneB+0x658, d1
FlyingBattleshipFinale_QueuePlaneBTransitionBlock_Append:
    move.l  #0xffff3000, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    rts
/*
 * Queue Plane B's $E618 block only when its selected source ($3020 in [-$5A,$E2),
 * $3000 otherwise) differs from what is already uploaded in VRAM.
 */
FlyingBattleshipFinale_QueuePlaneBArenaBlock:
    move.w  #0xe618, d1
    cmpi.w  #0xffa6, FlyingBattleshipFinale_SecondaryOffsetY.w
    .if GH_OPTIMIZE
    bmi.s  FlyingBattleshipFinale_QueuePlaneBArenaBlock_SelectBase
    .else
    bmi.w  FlyingBattleshipFinale_QueuePlaneBTransitionBlock_Append
    .endif
    cmpi.w  #0xe2, FlyingBattleshipFinale_SecondaryOffsetY.w
    .if GH_OPTIMIZE
    bpl.s  FlyingBattleshipFinale_QueuePlaneBArenaBlock_SelectBase
    cmpi.b  #0x2, Finale_PlaneBArenaBlockState.w
    beq.s  FlyingBattleshipFinale_QueuePlaneBArenaBlock_Done
    move.b  #0x2, Finale_PlaneBArenaBlockState.w
    .else
    bpl.w  FlyingBattleshipFinale_QueuePlaneBTransitionBlock_Append
    .endif
    move.l  #0xffff3020, d0
    .if GH_OPTIMIZE
    jmp  VdpDmaQueue_Append4x4BlockWithShadow.l
FlyingBattleshipFinale_QueuePlaneBArenaBlock_SelectBase:
    cmpi.b  #0x1, Finale_PlaneBArenaBlockState.w
    beq.s  FlyingBattleshipFinale_QueuePlaneBArenaBlock_Done
    move.b  #0x1, Finale_PlaneBArenaBlockState.w
    bra.s  FlyingBattleshipFinale_QueuePlaneBTransitionBlock_Append
FlyingBattleshipFinale_QueuePlaneBArenaBlock_Done:
    .else
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
    .endif
    rts
/*
 * Plane A column VScroll then cell HScroll; retain Plane B words and padding.
 * @trash A0 A1 D0 D1
 * @effect writes 20 words EC00..EC4C (stride 4) and 25 words E460..E760
 *         (stride $20); no queue/hardware writes with the pivot domain below.
 * @note Scene integer X in [-160,159], Y in [-79,120] keeps both pivots inside
 *       these bands. Outside, do-first loops write the pivot without clamping.
 */
FlyingBattleshipFinale_BuildPlaneADeformationTables:
    bsr.opt  FlyingBattleshipFinale_BuildPlaneAColumnVScroll
    bsr.opt  FlyingBattleshipFinale_BuildPlaneACellHScroll
    rts
/*
 * Plane B column VScroll leaves D1=4*scale for the following cell HScroll.
 * @trash A0 D0 D1 D7
 * @effect 20 EC02..EC4E column words and 26 E462..E782 cell words;
 *         Plane A/padding retained, no queue or direct hardware writes.
 * @note Full 32-bit scale sign selects column direction; arithmetic wraps.
 */
FlyingBattleshipFinale_BuildPlaneBDeformationTables:
    bsr.w  FlyingBattleshipFinale_BuildPlaneBColumnVScroll
    bsr.w  FlyingBattleshipFinale_BuildPlaneBCellHScroll
    rts
/*
 * Pivot = align32(E640 + 4*NEG.W(sceneY.integer)); origin = sceneX + 384.
 * Forward adds scale BEFORE storing; backward overwrites the pivot with
 * origin. Thus the next higher-address row has origin+2*scale, not +scale.
 */
FlyingBattleshipFinale_BuildPlaneACellHScroll:
    move.w  FlyingBattleshipFinale_SceneOffsetY.w, d0
    eori.w  #0xffff, d0
    addq.w  #0x1, d0
    ext.l  d0
    asl.l  #0x2, d0
    addi.l  #0xffffe640, d0
    andi.l  #0xffffffe0, d0
    movea.l  d0, a0
    movea.l  d0, a1
    move.l  FlyingBattleshipFinale_SceneOffsetX.w, d0
    addi.l  #0x1800000, d0
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d1
FlyingBattleshipFinale_PlaneACellHScroll_ExpandForward:
    add.l  d1, d0
    swap  d0
    move.w  d0, (a0)
    lea.l  FlyingBattleshipFinale_DeformationRowStride(a0), a0
    swap  d0
    cmpa.w  #HScrollDefaultBuffer+0x380, a0
    bmi.opt  FlyingBattleshipFinale_PlaneACellHScroll_ExpandForward
    move.l  FlyingBattleshipFinale_SceneOffsetX.w, d0
    addi.l  #0x1800000, d0
FlyingBattleshipFinale_PlaneACellHScroll_ExpandBackward:
    swap  d0
    move.w  d0, (a1)
    suba.w  #FlyingBattleshipFinale_DeformationRowStride, a1
    swap  d0
    sub.l  d1, d0
    cmpa.w  #HScrollDefaultBuffer+0x60, a1
    bpl.opt  FlyingBattleshipFinale_PlaneACellHScroll_ExpandBackward
    rts
/*
 * Pivot = EC28 + 4*floor(sceneX.integer/16); origin = sceneY + 32,
 * step = 2*scale. Both loops store the pivot before advancing. Valid pivot
 * domain fills the A lane EC00..EC4C, not the neighboring B lane at EBFE.
 */
FlyingBattleshipFinale_BuildPlaneAColumnVScroll:
    move.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    ext.l  d0
    asr.l  #0x2, d0
    andi.l  #0xfffffffc, d0
    addi.l  #0xffffec28, d0
    movea.l  d0, a0
    movea.l  d0, a1
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d1
    asl.l  #0x1, d1
    move.l  FlyingBattleshipFinale_SceneOffsetY.w, d0
    addi.l  #0x200000, d0
FlyingBattleshipFinale_PlaneAColumnVScroll_ExpandForward:
    swap  d0
    move.w  d0, (a0)
    lea.l  Finale_DeformStride(a0), a0
    swap  d0
    add.l  d1, d0
    cmpa.w  #VScrollDefaultBuffer+0x50, a0
    bmi.opt  FlyingBattleshipFinale_PlaneAColumnVScroll_ExpandForward
    move.l  FlyingBattleshipFinale_SceneOffsetY.w, d0
    addi.l  #0x200000, d0
FlyingBattleshipFinale_PlaneAColumnVScroll_ExpandBackward:
    swap  d0
    move.w  d0, (a1)
    suba.w  #Finale_DeformStride, a1
    swap  d0
    sub.l  d1, d0
    cmpa.w  #VScrollDefaultBuffer-2, a1
    bpl.opt  FlyingBattleshipFinale_PlaneAColumnVScroll_ExpandBackward
    rts
/*
 * Plane B cell rows E782..E462, descending. D1 is the 4*scale step supplied
 * by BuildPlaneBColumnVScroll; no reload here. Start at secondaryY.
 */
FlyingBattleshipFinale_BuildPlaneBCellHScroll:
    movea.l  #HScrollDefaultBuffer+0x382, a0
    move.l  FlyingBattleshipFinale_SecondaryOffsetY.w, d0
    move.w  #0x19, d7
FlyingBattleshipFinale_PlaneBCellHScroll_WriteRow:
    swap  d0
    move.w  d0, (a0)
    suba.w  #FlyingBattleshipFinale_DeformationRowStride, a0
    swap  d0
    add.l  d1, d0
    dbra  d7, FlyingBattleshipFinale_PlaneBCellHScroll_WriteRow
    rts
/*
 * Plane B columns, origin = secondaryX + 60, step = 4*scale. Nonnegative
 * scale stores origin at EC4E and walks down; negative scale subtracts step
 * BEFORE the first EC02 store and walks up. Full LONG sign chooses the path.
 */
FlyingBattleshipFinale_BuildPlaneBColumnVScroll:
    move.l  FlyingBattleshipFinale_SecondaryOffsetX.w, d0
    addi.l  #0x3c0000, d0
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d1
    asl.l  #0x2, d1
    move.w  #0x13, d7
    btst  #0x7, FlyingBattleshipFinale_ProjectionScale.w
    beq.opt  FlyingBattleshipFinale_PlaneBColumnVScroll_FromHighAddress
    movea.l  #VScrollDefaultBuffer+0x2, a0
FlyingBattleshipFinale_PlaneBColumnVScroll_FromLowAddress:
    sub.l  d1, d0
    swap  d0
    move.w  d0, (a0)
    lea.l  Finale_DeformStride(a0), a0
    swap  d0
    dbra  d7, FlyingBattleshipFinale_PlaneBColumnVScroll_FromLowAddress
    rts
FlyingBattleshipFinale_PlaneBColumnVScroll_FromHighAddress:
    movea.l  #VScrollDefaultBuffer+0x4E, a0
FlyingBattleshipFinale_PlaneBColumnVScroll_WriteRow:
    swap  d0
    move.w  d0, (a0)
    suba.w  #Finale_DeformStride, a0
    swap  d0
    add.l  d1, d0
    dbra  d7, FlyingBattleshipFinale_PlaneBColumnVScroll_WriteRow
    rts
/*
 * Construct collision proxies, then retain their short links at $9814/$9816.
 * @trash A0 A1 D0 D1
 * @effect ordinary free slots retain unrelated fields; reclaiming a $0100/$0104
 *         clears the entire record. Installs inactive type, render zero, bounds,
 *         membership 4 and solid mask 1. No direct hardware writes.
 * @note Requires two free/reclaimable slots for distinct proxies. Failure is
 *       unchecked: exhausted allocator returns DE80, and both proxies alias it.
 */
FlyingBattleshipFinale_AllocatePlayerProjectionRecords:
    bsr.opt  FlyingBattleshipFinale_AllocateProjectionRecord
    move.w  a0, Finale_PlayerProjRecA.w
    bsr.opt  FlyingBattleshipFinale_AllocateProjectionRecord
    move.w  a0, Finale_PlayerProjRecB.w
    rts
FlyingBattleshipFinale_AllocateProjectionRecord:
    /* This fixed proxy constructor uses A0 even if D400 allocation fails. */
    jsr  FindFreeRecordAndClearOne_D400.l
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.l  #RecBounds(-1, 16, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.b  #(1<<CollisionList5Bit), recCollisionMembership(a0)
    move.b  #1<<SolidFace_TopBit, recSolidSideMask(a0)
    rts
/*
 * @input Valid sign-extended short links at $9814/$9816/$9844, including aliases
 * @trash A0
 * @effect writes $1000 to three linked render words, requesting scheduler
 *         retirement. Links and all other record fields survive; no allocation.
 * @note No zero/stale-link guard; constructor failure does not make this safe.
 *       Other GP preserved; no public CCR result or direct hardware writes.
 */
FlyingBattleshipFinale_RetireProjectionRecords:
    movea.w  Finale_PlayerProjRecA.w, a0
    move.w  #RecControl_Retire, recRenderState(a0)
    movea.w  Finale_PlayerProjRecB.w, a0
    move.w  #RecControl_Retire, recRenderState(a0)
    movea.w  FlyingBattleshipFinale_FixedProjectionRecord.w, a0
    move.w  #RecControl_Retire, recRenderState(a0)
    rts
/*
 * @input A5.l A800 controller with projection high-byte flags and +$48.l anchor
 * @trash A0 A1 D0 D1 D2 D5 D6
 * @effect stores deltaX=currentX-oldX, deltaY=oldY-currentY and updates history;
 *         projects player proxies, controller anchor and optional tracked record,
 *         may emit $0104 trails/queue $CA. No direct hardware writes.
 * @note Valid distinct proxy links and optional occupied tracked link required.
 *       P2-active helper FALLS THROUGH tracked update, then this entry calls it
 *       again after controller projection: delta/trail can occur twice in one call.
 *       Other GP preserved; no public CCR result; 16/32-bit arithmetic wraps.
 */
FlyingBattleshipFinale_UpdateSceneProjection:
    move.l  FlyingBattleshipFinale_SceneOffsetX.w, d5
    sub.l  FlyingBattleshipFinale_SceneOffsetXPrevious.w, d5
    move.l  d5, FlyingBattleshipFinale_SceneDeltaX.w
    move.l  FlyingBattleshipFinale_SceneOffsetX.w, FlyingBattleshipFinale_SceneOffsetXPrevious.w
    move.l  FlyingBattleshipFinale_SceneOffsetYPrevious.w, d6
    sub.l  FlyingBattleshipFinale_SceneOffsetY.w, d6
    move.l  d6, FlyingBattleshipFinale_SceneDeltaY.w
    move.l  FlyingBattleshipFinale_SceneOffsetY.w, FlyingBattleshipFinale_SceneOffsetYPrevious.w
    bsr.opt  FlyingBattleshipFinale_UpdateActivePlayerProjectionRecords
    bsr.w  FlyingBattleshipFinale_UpdateControllerMappingProjection
    bra.opt  FlyingBattleshipFinale_UpdateTrackedProjection
/*
 * Active proxy motion receives D5/D6; inactive writes ONLY integer Y=0,
 * retaining fraction/motion/render fields. P2-active path falls into tracked
 * update below before returning to UpdateSceneProjection (no intervening RTS).
 */
FlyingBattleshipFinale_UpdateActivePlayerProjectionRecords:
    movea.w  Finale_PlayerProjRecA.w, a0
    movea.w  #Player1Record, a1
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  FlyingBattleshipFinale_ProjectPlayerProjectionA
    move.w  #0x0, recScreenY(a0)
    bra.opt  FlyingBattleshipFinale_BeginPlayerProjectionB
FlyingBattleshipFinale_ProjectPlayerProjectionA:
    bsr.w  FlyingBattleshipFinale_ProjectPlayerRecordToScene
FlyingBattleshipFinale_BeginPlayerProjectionB:
    movea.w  Finale_PlayerProjRecB.w, a0
    movea.w  #Player2Record, a1
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  FlyingBattleshipFinale_ProjectPlayerProjectionB
    move.w  #0x0, recScreenY(a0)
    rts
FlyingBattleshipFinale_ProjectPlayerProjectionB:
    .if GH_FIX_FINALE_2P_TRACKING
    /* Fix: tail-call so 2P returns to UpdateSceneProjection instead of falling
     * through and running UpdateTrackedProjection twice per frame (which also
     * clobbered D6 before the controller projection). */
    bra.w  FlyingBattleshipFinale_ProjectPlayerRecordToScene
    .else
    bsr.w  FlyingBattleshipFinale_ProjectPlayerRecordToScene
    .endif
FlyingBattleshipFinale_UpdateTrackedProjection:
    btst  #OrangeBoss_Projection_TrackedTrailBit, OrangeBoss_ProjectionFlags(a5)
    beq.w  FlyingBattleshipFinale_ReturnFromProjectionHelper
    move.w  SceneFrameCounter.w, d6
    andi.w  #0x7, d6
    tst.w  Finale_TrackedProjRec.w
    beq.opt  FlyingBattleshipFinale_ClearTrackedTrailRequest
    movea.w  Finale_TrackedProjRec.w, a0
    bsr.opt  FlyingBattleshipFinale_SpawnTrackedRecordTrail
    bsr.opt  FlyingBattleshipFinale_AdvanceTrackedRecord
    beq.w  FlyingBattleshipFinale_ReturnFromProjectionHelper
    move.w  #0x0, Finale_TrackedProjRec.w
FlyingBattleshipFinale_ClearTrackedTrailRequest:
    bclr  #OrangeBoss_Projection_TrackedTrailBit, OrangeBoss_ProjectionFlags(a5)
    rts
/*
 * Apply the current scene delta to the tracked record, project it while its X
 * remains inside the active interval, and hide it after it leaves.
 */
FlyingBattleshipFinale_AdvanceTrackedRecord:
    add.l  d5, recScreenX(a0)
    move.w  recScreenX(a0), d0
    move.w  #0x1a0, d1
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d1
    cmp.w  d1, d0
    bpl.opt  FlyingBattleshipFinale_HideTrackedRecordOffscreen
    move.w  #0xa0, d1
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d1
    cmp.w  d1, d0
    bmi.opt  FlyingBattleshipFinale_HideTrackedRecordOffscreen
    bsr.w  FlyingBattleshipFinale_ProjectRecordAtSceneX
    moveq  #0, d0
    rts
FlyingBattleshipFinale_HideTrackedRecordOffscreen:
    move.w  #RecControl_Retire, recRenderState(a0)
    moveq  #1, d0
    rts
/*
 * Every eighth frame, emit a type-$0104 trail record at the tracked record.
 */
FlyingBattleshipFinale_SpawnTrackedRecordTrail:
    tst.w  d6
    bne.w  FlyingBattleshipFinale_ReturnFromProjectionHelper
    move.b  #0xca, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  a0, a1
    jsr  FindFreeRecord_D400.l
    bne.opt  FlyingBattleshipFinale_ReturnTrackedRecord
    move.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, Finale_SpawnAppOrLife(a0)
    move.w  recScreenX(a1), recScreenX(a0)
    move.w  recScreenY(a1), recScreenY(a0)
    subq.w  #0x4, recScreenY(a0)
    move.l  #-0x60000, recMotionY(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.w  #0xe, recDamage(a0)
FlyingBattleshipFinale_ReturnTrackedRecord:
    movea.w  a1, a0
    rts
/*
 * Clamp player X to [160+sceneX.integer,416+sceneX.integer], then retain X
 * fraction and replace full Y with 276-sceneY-2*(MULS.W deltaX, scale ASR 4).
 * MULS truncates the shifted scale to a signed word; tracked records use the
 * same formula but retire at the exclusive right boundary rather than clamp.
 */
FlyingBattleshipFinale_ProjectPlayerRecordToScene:
    move.l  d5, recMotionX(a0)
    move.l  d6, recMotionY(a0)
    move.w  recScreenX(a1), d0
    move.w  #0x1a0, d1
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d1
    cmp.w  d1, d0
    bpl.opt  FlyingBattleshipFinale_ClampPlayerProjectionToRight
    move.w  #0xa0, d1
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d1
    cmp.w  d1, d0
    bmi.opt  FlyingBattleshipFinale_ClampPlayerProjectionToLeft
FlyingBattleshipFinale_ProjectRecordAtSceneX:
    move.w  d0, recScreenX(a0)
    subi.w  #0x120, d0
    sub.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d1
    move.l  FlyingBattleshipFinale_SceneOffsetY.w, d2
    asr.l  #0x4, d1
    muls.w  d1, d0
    asl.l  #0x1, d0
    move.l  #0x1140000, d1
    sub.l  d2, d1
    sub.l  d0, d1
    move.l  d1, recScreenY(a0)
    rts
FlyingBattleshipFinale_ClampPlayerProjectionToRight:
    move.w  d1, d0
    bra.opt  FlyingBattleshipFinale_ProjectRecordAtSceneX
FlyingBattleshipFinale_ClampPlayerProjectionToLeft:
    move.w  d1, d0
    bra.opt  FlyingBattleshipFinale_ProjectRecordAtSceneX
/*
 * Store full projected Y in +$48, not the mapping pointer or recScreenY.
 * Normal baseline 252; high-byte wave flag selects 188 and suppresses boundary
 * testing. Its cosine-X flag replaces integer X using frame*32 & $1FE.
 */
FlyingBattleshipFinale_UpdateControllerMappingProjection:
    btst  #OrangeBoss_Projection_WaveHeightBit, OrangeBoss_ProjectionFlags(a5)
    bne.opt  FlyingBattleshipFinale_ProjectControllerWithWaveMotion
    btst  #OrangeBound_DeckDeltaXBit, OrangeBoss_SceneBoundaryFlags(a5)
    beq.opt  FlyingBattleshipFinale_ApplyControllerBoundaryDelta
    add.l  d5, recScreenX(a5)
FlyingBattleshipFinale_ApplyControllerBoundaryDelta:
    bclr  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    move.w  recScreenX(a5), d0
    move.w  #0x1a0, d1
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d1
    cmp.w  d1, d0
    bpl.w  FlyingBattleshipFinale_MarkControllerProjectionBoundary
    move.w  #0xa0, d1
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d1
    cmp.w  d1, d0
    bmi.w  FlyingBattleshipFinale_MarkControllerProjectionBoundary
FlyingBattleshipFinale_StoreControllerProjectedY:
    subi.w  #0x120, d0
    sub.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d1
    move.l  FlyingBattleshipFinale_SceneOffsetY.w, d2
    asr.l  #0x4, d1
    muls.w  d1, d0
    asl.l  #0x1, d0
    move.l  #0x1100000, d1
    sub.l  d2, d1
    sub.l  d0, d1
    addi.l  #-0x140000, d1
    move.l  d1, Finale_AnchorOrProjY(a5)
    rts
FlyingBattleshipFinale_ProjectControllerWithWaveMotion:
    move.w  recScreenX(a5), d0
    bclr  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    btst  #OrangeBoss_Projection_CosineXBit, OrangeBoss_ProjectionFlags(a5)
    beq.opt  FlyingBattleshipFinale_ProjectControllerAtCurrentX
    movea.l  #CosineTable, a0
    move.w  SceneFrameCounter.w, d0
    asl.w  #0x5, d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a0, d0.w), d0
    asr.w  #0x7, d0
    addi.w  #0x120, d0
    add.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    move.w  d0, recScreenX(a5)
FlyingBattleshipFinale_ProjectControllerAtCurrentX:
    subi.w  #0x120, d0
    sub.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d1
    move.l  FlyingBattleshipFinale_SceneOffsetY.w, d2
    asr.l  #0x4, d1
    muls.w  d1, d0
    asl.l  #0x1, d0
    move.l  #0xd00000, d1
    sub.l  d2, d1
    sub.l  d0, d1
    addi.l  #-0x140000, d1
    move.l  d1, Finale_AnchorOrProjY(a5)
FlyingBattleshipFinale_ReturnFromProjectionHelper:
    rts
FlyingBattleshipFinale_MarkControllerProjectionBoundary:
    bset  #OrangeBoss_Boundary_OutsideSceneBandBit, OrangeBoss_SceneBoundaryFlags(a5)
    bra.w  FlyingBattleshipFinale_StoreControllerProjectedY
/*
 * Advance Y in the narrow band and X around zero, then publish Y+32 to the
 * first/extra Plane A VScroll samples and X+384 to its first HScroll sample.
 */
FlyingBattleshipFinale_StepOffsetsAndPublishScrollOrigins:
    bsr.opt  FlyingBattleshipFinale_OscillateSceneYNarrow
    bsr.w  FlyingBattleshipFinale_OscillateSceneX
    move.w  FlyingBattleshipFinale_SceneOffsetY.w, d0
    addi.w  #0x20, d0
    move.w  d0, FlyingBattleshipFinale_PlaneAVScrollSample.w
    move.w  d0, Finale_PlaneAVScrollEx.w
    move.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    addi.w  #0x180, d0
    move.w  d0, FlyingBattleshipFinale_PlaneAHScrollSample.w
    rts
/*
 * Step scene Y with integer bounds [$20,$30], then oscillate scene X.
 */
FlyingBattleshipFinale_StepSceneYPositiveBand:
    move.w  #0x30, d5
    move.w  #0x20, d6
    bsr.opt  FlyingBattleshipFinale_OscillateSceneYBetweenBounds
    bsr.opt  FlyingBattleshipFinale_OscillateSceneX
    rts
/*
 * Step scene Y with integer bounds [-$20,-$10], then oscillate scene X.
 */
FlyingBattleshipFinale_StepSceneYNegativeBand:
    move.w  #0xfff0, d5
    move.w  #0xffe0, d6
    bsr.opt  FlyingBattleshipFinale_OscillateSceneYBetweenBounds
    bsr.opt  FlyingBattleshipFinale_OscillateSceneX
    rts
/* No current branch/call root; preserve this wide-band variant as bounded code. */
FlyingBattleshipFinale_StepSceneYWideBand_Unrooted:
    move.w  #0x30, d5
    move.w  #0xffe0, d6
    bsr.opt  FlyingBattleshipFinale_OscillateSceneYBetweenBounds
    bsr.opt  FlyingBattleshipFinale_OscillateSceneX
    rts
FlyingBattleshipFinale_StepNarrowOffsets:
    bsr.opt  FlyingBattleshipFinale_OscillateSceneYNarrow
    bsr.opt  FlyingBattleshipFinale_OscillateSceneX
    rts
FlyingBattleshipFinale_OscillateSceneYNarrow:
    move.w  #0x11, d5
    move.w  #0x1, d6
/*
 * Step Q16.16 scene Y by 0.5, using D6/D5 integer bounds. Nonzero direction
 * decreases; increasing switches only AFTER exceeding the upper integer bound,
 * decreasing switches at/below the lower. No clamp; original CMP/N tests.
 */
FlyingBattleshipFinale_OscillateSceneYBetweenBounds:
    move.w  FlyingBattleshipFinale_SceneDirectionY.w, d0
    bne.opt  FlyingBattleshipFinale_DecreaseSceneY
    addi.l  #0x8000, FlyingBattleshipFinale_SceneOffsetY.w
    cmp.w  FlyingBattleshipFinale_SceneOffsetY.w, d5
    bpl.opt  FlyingBattleshipFinale_ReturnAfterOffsetOscillation
    move.w  #0x2, FlyingBattleshipFinale_SceneDirectionY.w
    rts
FlyingBattleshipFinale_DecreaseSceneY:
    subi.l  #0x8000, FlyingBattleshipFinale_SceneOffsetY.w
    cmp.w  FlyingBattleshipFinale_SceneOffsetY.w, d6
    bmi.opt  FlyingBattleshipFinale_ReturnAfterOffsetOscillation
    move.w  #0x0, FlyingBattleshipFinale_SceneDirectionY.w
    rts
/*
 * Step Q16.16 scene X by 0.125. Increasing flips at integer >=2, decreasing
 * only BELOW -2 (therefore reaching integer -3). Preserve fractions/overshoot.
 */
FlyingBattleshipFinale_OscillateSceneX:
    move.w  FlyingBattleshipFinale_SceneDirectionX.w, d0
    bne.opt  FlyingBattleshipFinale_DecreaseSceneX
    addi.l  #0x2000, FlyingBattleshipFinale_SceneOffsetX.w
    bmi.opt  FlyingBattleshipFinale_ReturnAfterOffsetOscillation
    cmpi.w  #0x2, FlyingBattleshipFinale_SceneOffsetX.w
    bmi.opt  FlyingBattleshipFinale_ReturnAfterOffsetOscillation
    move.w  #0x2, FlyingBattleshipFinale_SceneDirectionX.w
    rts
FlyingBattleshipFinale_DecreaseSceneX:
    subi.l  #0x2000, FlyingBattleshipFinale_SceneOffsetX.w
    bpl.opt  FlyingBattleshipFinale_ReturnAfterOffsetOscillation
    cmpi.w  #0xfffe, FlyingBattleshipFinale_SceneOffsetX.w
    bpl.opt  FlyingBattleshipFinale_ReturnAfterOffsetOscillation
    move.w  #0x0, FlyingBattleshipFinale_SceneDirectionX.w
FlyingBattleshipFinale_ReturnAfterOffsetOscillation:
    rts
FlyingBattleshipFinale_OscillateSecondaryOffsets:
    bsr.opt  FlyingBattleshipFinale_OscillateSecondaryX
    bsr.opt  FlyingBattleshipFinale_OscillateSecondaryY
    rts
FlyingBattleshipFinale_OscillateSecondaryX:
    move.w  FlyingBattleshipFinale_SecondaryDirectionX.w, d0
    bne.opt  FlyingBattleshipFinale_DecreaseSecondaryOffsetX
    addi.l  #0x3e00, FlyingBattleshipFinale_SecondaryOffsetX.w
    cmpi.w  #0x10, FlyingBattleshipFinale_SecondaryOffsetX.w
    bmi.opt  FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation
    move.w  #0x2, FlyingBattleshipFinale_SecondaryDirectionX.w
    rts
FlyingBattleshipFinale_DecreaseSecondaryOffsetX:
    subi.l  #0x3e00, FlyingBattleshipFinale_SecondaryOffsetX.w
    cmpi.w  #0x0, FlyingBattleshipFinale_SecondaryOffsetX.w
    bpl.opt  FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation
    move.w  #0x0, FlyingBattleshipFinale_SecondaryDirectionX.w
    rts
FlyingBattleshipFinale_OscillateSecondaryY:
    move.w  FlyingBattleshipFinale_SecondaryDirectionY.w, d0
    bne.opt  FlyingBattleshipFinale_DecreaseSecondaryOffsetY
    addi.l  #0x4000, FlyingBattleshipFinale_SecondaryOffsetY.w
    bmi.opt  FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation
    cmpi.w  #0x4, FlyingBattleshipFinale_SecondaryOffsetY.w
    bmi.opt  FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation
    move.w  #0x2, FlyingBattleshipFinale_SecondaryDirectionY.w
    rts
FlyingBattleshipFinale_DecreaseSecondaryOffsetY:
    subi.l  #0x4000, FlyingBattleshipFinale_SecondaryOffsetY.w
    bpl.opt  FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation
    cmpi.w  #0xfffc, FlyingBattleshipFinale_SecondaryOffsetY.w
    bpl.opt  FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation
    move.w  #0x0, FlyingBattleshipFinale_SecondaryDirectionY.w
FlyingBattleshipFinale_ReturnAfterSecondaryOffsetOscillation:
    rts
/*
 * Oscillate secondary X/Y BEFORE dispatching word phase $9840 (0/4/8/C/10).
 * Each row commits sceneX -= 2*scale and secondaryY += 16*scale, wrapping.
 * Timer expiry tests decrement N; random selection reads existing RandomState.
 * Scale bounds are tests before stepping, not clamps (overshoot is retained).
 * @input Valid byte-offset phase 0/4/8/C/10 at $9840; Q16.16 workspace $9800
 * @trash A0 D0 D1 D5 D6
 * @effect updates scene/secondary offsets and directions, scale, phase, timer
 *         and retained random-direction bit. Reads RandomState, never advances it.
 * @note No record, queue or hardware writes; other GP preserved, no public CCR.
 *       The $08/$0C rows do not decrement the timer; $10 may choose immediately.
 */
FlyingBattleshipFinale_DispatchSecondaryMotionPhase:
    bsr.opt  FlyingBattleshipFinale_OscillateSecondaryOffsets
    movea.w  FlyingBattleshipFinale_SecondaryMotionPhase.w, a0
    movea.l  FlyingBattleshipFinale_SecondaryMotionPhaseTable(pc, a0.w), a0
    jmp  (a0)

FlyingBattleshipFinale_SecondaryMotionPhaseTable:
    .4byte  FlyingBattleshipFinale_SecondaryMotion_NegativeSweepWithScaleDamping /* phase $00 */
    .4byte  FlyingBattleshipFinale_SecondaryMotion_NarrowSweepWithRandomScale /* phase $04 */
    .4byte  FlyingBattleshipFinale_SecondaryMotion_ReverseSweepWithScaleAdjustment /* phase $08 */
    .4byte  FlyingBattleshipFinale_SecondaryMotion_ReverseSweepWithScaleAdjustment /* phase $0C */
    .4byte  FlyingBattleshipFinale_SecondaryMotion_BoundaryReturnWithScaleAdjustment /* phase $10 */

FlyingBattleshipFinale_SecondaryMotion_NegativeSweepWithScaleDamping:
    bsr.w  FlyingBattleshipFinale_StepSceneYNegativeBand
    subq.w  #0x1, Finale_SecMotPhaseTimer.w
    bmi.w  FlyingBattleshipFinale_SecondaryMotion_SelectNextAfterTimer
    andi.l  #0xfffffe00, FlyingBattleshipFinale_ProjectionScale.w
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d0
    beq.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    btst  #ProjScale_SignBit, d0
    beq.opt  FlyingBattleshipFinale_SecondaryMotion_ReducePositiveProjectionScale
    addi.l  #0x200, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_ReducePositiveProjectionScale:
    subi.l  #0x200, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_NarrowSweepWithRandomScale:
    bsr.w  FlyingBattleshipFinale_StepNarrowOffsets
    subq.w  #0x1, Finale_SecMotPhaseTimer.w
    bmi.w  FlyingBattleshipFinale_SecondaryMotion_SelectNextAfterTimer
    cmpi.w  #0x50, FlyingBattleshipFinale_SceneOffsetX.w
    bpl.w  FlyingBattleshipFinale_SecondaryMotion_ForceBoundaryReturnPhase
    cmpi.w  #0xffb0, FlyingBattleshipFinale_SceneOffsetX.w
    bmi.w  FlyingBattleshipFinale_SecondaryMotion_ForceBoundaryReturnPhase
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_ApplyRandomScaleDirection
    move.w  RandomState.w, d0
    andi.w  #0x1, d0
    move.w  d0, Finale_SecMotionRandBit.w
FlyingBattleshipFinale_SecondaryMotion_ApplyRandomScaleDirection:
    move.w  Finale_SecMotionRandBit.w, d0
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_ReduceProjectionScale
    cmpi.l  #0xb000, FlyingBattleshipFinale_ProjectionScale.w
    bpl.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    addi.l  #0xc00, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_ReduceProjectionScale:
    cmpi.l  #-0xb000, FlyingBattleshipFinale_ProjectionScale.w
    bmi.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    subi.l  #0xc00, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_ReverseSweepWithScaleAdjustment:
    bsr.w  FlyingBattleshipFinale_StepSceneYNegativeBand
    move.w  Finale_SecMotionRandBit.w, d0
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_ReduceProjectionScaleDuringReverseSweep
    cmpi.w  #0xffc0, FlyingBattleshipFinale_SceneOffsetX.w
    bmi.w  FlyingBattleshipFinale_SecondaryMotion_ForceBoundaryReturnPhase
    cmpi.l  #0xb000, FlyingBattleshipFinale_ProjectionScale.w
    bpl.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    addi.l  #0x200, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_ReduceProjectionScaleDuringReverseSweep:
    cmpi.w  #0x40, FlyingBattleshipFinale_SceneOffsetX.w
    bpl.w  FlyingBattleshipFinale_SecondaryMotion_ForceBoundaryReturnPhase
    cmpi.l  #-0xb000, FlyingBattleshipFinale_ProjectionScale.w
    bmi.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    subi.l  #0x200, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_BoundaryReturnWithScaleAdjustment:
    bsr.w  FlyingBattleshipFinale_StepNarrowOffsets
    move.w  FlyingBattleshipFinale_SceneOffsetX.w, d0
    cmpi.w  #0x20, d0
    bpl.opt  FlyingBattleshipFinale_SecondaryMotion_IncreaseProjectionScale
    cmpi.w  #0xffe0, d0
    bpl.opt  FlyingBattleshipFinale_SecondaryMotion_SelectNextAfterTimer
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_ReduceProjectionScaleAtBoundary
FlyingBattleshipFinale_SecondaryMotion_IncreaseProjectionScale:
    cmpi.l  #0xb000, FlyingBattleshipFinale_ProjectionScale.w
    bpl.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    addi.l  #0x200, FlyingBattleshipFinale_ProjectionScale.w
    bra.w  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_ReduceProjectionScaleAtBoundary:
    cmpi.l  #-0xb000, FlyingBattleshipFinale_ProjectionScale.w
    bmi.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
    subi.l  #0x200, FlyingBattleshipFinale_ProjectionScale.w
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_SelectNextAfterTimer:
    move.w  RandomState.w, d1
    move.w  d1, d0
    andi.w  #0xc, d0
    move.w  d0, FlyingBattleshipFinale_SecondaryMotionPhase.w
    cmpi.w  #0x0, d0
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_SetNarrowSweepTimer
    andi.w  #0x3f, d1
    addi.l  #0x80, d1
    move.w  d1, Finale_SecMotPhaseTimer.w
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_SetNarrowSweepTimer:
    cmpi.w  #0x4, d0
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_SelectReverseSweepDirection
    andi.w  #0x7f, d1
    addi.l  #0x100, d1
    move.w  d1, Finale_SecMotPhaseTimer.w
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_SelectReverseSweepDirection:
    cmpi.w  #0x8, d0
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_SetFallbackNarrowSweepTimer
    btst  #0x7, FlyingBattleshipFinale_SceneOffsetX.w
    bne.opt  FlyingBattleshipFinale_SecondaryMotion_SetReverseSweepDirectionBit
    move.w  #0x0, Finale_SecMotionRandBit.w
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_SetReverseSweepDirectionBit:
    move.w  #0x1, Finale_SecMotionRandBit.w
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_SetFallbackNarrowSweepTimer:
    move.w  #SecMot_Phase_NarrowSwp, FlyingBattleshipFinale_SecondaryMotionPhase.w
    andi.w  #0x7f, d1
    addi.l  #0x100, d1
    move.w  d1, Finale_SecMotPhaseTimer.w
    bra.opt  FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep
FlyingBattleshipFinale_SecondaryMotion_ForceBoundaryReturnPhase:
    move.w  #SecMot_Phase_BoundRet, FlyingBattleshipFinale_SecondaryMotionPhase.w
FlyingBattleshipFinale_SecondaryMotion_CommitOffsetStep:
    move.l  FlyingBattleshipFinale_ProjectionScale.w, d0
    asl.l  #0x1, d0
    sub.l  d0, FlyingBattleshipFinale_SceneOffsetX.w
    asl.l  #0x3, d0
    add.l  d0, FlyingBattleshipFinale_SecondaryOffsetY.w
    rts
/*
 * From Plane A VScroll: top=max(0,(sample & $1FF)-32), bottom=191-top.
 * OR each with $8A00 and publish the paired H-int command words; no upper
 * clamp on top and no hardware write here. The interrupt consumer owns I/O.
 */
FlyingBattleshipFinale_UpdateHIntWindowBounds:
    move.w  FlyingBattleshipFinale_PlaneAVScrollSample.w, d0
    andi.w  #0x1ff, d0
    subi.w  #0x20, d0
    bpl.opt  FlyingBattleshipFinale_HIntWindow_ClampAfterSubtract
    move.w  #0x0, d0
FlyingBattleshipFinale_HIntWindow_ClampAfterSubtract:
    move.w  #0xbf, d1
    sub.w  d0, d1
    ori.w  #0x8a00, d0
    ori.w  #0x8a00, d1
    move.w  d1, FlyingBattleshipFinale_HIntBottomCommand.w
    move.w  d0, FlyingBattleshipFinale_HIntTopCommand.w
    rts
OrangeBoss_PlaySoundC5EveryEightFrames:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  OrangeBoss_PlaySoundC5EveryEightFrames_SkipFrame
    move.b  #0xc5, d0
    jmp  SoundCommandQueue_Enqueue.l
OrangeBoss_PlaySoundC5EveryEightFrames_SkipFrame:
    rts
/*
 * Clear BOTH short links $9856/$9858 via one long store. Allocate/reclaim a
 * tracked proxy at source integer X, with VX=-1.5 when HFlip is set, +1.5
 * otherwise. Testing A0.w does not test allocation Z: full pool installs DE80.
 */
OrangeBoss_SpawnTrackedProjectionRecord:
    move.l  #0x0, Finale_ProjRecToHide.w
    bsr.opt  FlyingBattleshipFinale_AllocateProjectionRecordAtSourceX
    move.w  a0, d0
    beq.opt  OrangeBoss_SpawnTrackedProjectionRecord_NoFreeRecord
    move.w  a0, Finale_TrackedProjRec.w
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    beq.opt  OrangeBoss_SpawnTrackedProjectionRecord_SetRightwardVelocity
    move.l  #-0x18000, recMotionX(a0)
    rts
OrangeBoss_SpawnTrackedProjectionRecord_SetRightwardVelocity:
    move.l  #0x18000, recMotionX(a0)
OrangeBoss_SpawnTrackedProjectionRecord_NoFreeRecord:
    rts
FlyingBattleshipFinale_AllocateProjectionRecordAtSourceX:
    /* The caller receives A0 without an allocation-status branch here. */
    jsr  FindFreeRecordAndClearOne_D400.l
    move.w  #ObjectSelector_InactiveRecord, recType(a0)
    move.w  #RecControl_ApplyMotionX, recRenderState(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    rts
/*
 * Attempt up to five $02CC VelocityScriptAppearance children; queue $CE even
 * if the ordinary pool is full. Sine/cosine byte offsets 20/50/80/B0/E0 give
 * VY=sine*32, VX=cosine*8. Unscaled negated words become signed long velocity
 * deltas at +$5C/+$58, consumed by the shared appearance owner each tick.
 * Install integer XY (Y+16), script $05663A, membership $10, bounds and damage 9;
 * phase/fractions/render/priority survive. The child owns script retirement.
 */
OrangeBoss_SpawnFiveVelocityScriptAppearanceBurst:
    move.b  #0xce, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  #0x20, d1
    moveq  #4, d7
OrangeBoss_SpawnFiveVelocityScriptAppearanceBurst_AllocateNextRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  OrangeBoss_SpawnFiveVelocityScriptAppearanceBurst_RecordPoolExhausted
    move.w  #ObjectSelector_VelocityScriptAppearance, recType(a0)
    move.l  #AppearanceScript_BurstPal3, Finale_SpawnAppOrLife(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    addi.w  #0x10, recScreenY(a0)
    move.w  (a1, d1.w), d2
    move.w  (a2, d1.w), d3
    move.w  d2, d4
    move.w  d3, d5
    ext.l  d2
    ext.l  d3
    asl.l  #0x5, d2
    asl.l  #0x3, d3
    move.l  d2, recMotionY(a0)
    move.l  d3, recMotionX(a0)
    eori.w  #0xffff, d4
    eori.w  #0xffff, d5
    addq.w  #0x1, d4
    addq.w  #0x1, d5
    ext.l  d4
    ext.l  d5
    move.l  d4, OrangeBoss_BurstVelocityY(a0)
    move.l  d5, OrangeBoss_BurstVelocityX(a0)
    move.b  #(1<<CollisionList3Bit), recCollisionMembership(a0)
    move.l  #RecBounds(-8, 8, -8, 8), recSecondaryBoundsLocalTop(a0)
    move.w  #0x9, recDamage(a0)
    addi.w  #0x30, d1
    dbra  d7, OrangeBoss_SpawnFiveVelocityScriptAppearanceBurst_AllocateNextRecord
OrangeBoss_SpawnFiveVelocityScriptAppearanceBurst_RecordPoolExhausted:
    rts
FlyingBattleshipFinale_LoadSecondaryTiles:
    movea.l  #FlyingBattleshipFinale_SecondaryTileCommandList, a0
    move.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movea.l  (a7)+, a5
    rts

/*
 * One eight-byte record plus terminator for $002478: opcode $0003
 * decodes 8 tiles to VRAM $51C0.
 */
FlyingBattleshipFinale_SecondaryTileCommandList:
    .2byte  0x0003
    .4byte  FlyingBattleshipFinale_SecondaryTiles_VRAM51C0
    .2byte  0x51C0
    .2byte  0xFFFF /* end of list */

/*
 * Allocate the fixed-position SceneHorizontalDriftRecord retained at $9844.
 * @trash A0 D0
 * @effect ordinary D400 success installs selector/render/attributes/mapping and
 *         integer XY, and stores its short link. Phase/fractions/motion/priority
 *         and other fields survive. Full pool returns without changing old link.
 * @note Other GP preserved; no public CCR result or direct hardware writes.
 */
FlyingBattleshipFinale_SpawnSceneHorizontalDriftProjectionRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  FlyingBattleshipFinale_SpawnSceneHorizontalDriftProjectionRecord_NoFreeRecord
    move.w  #ObjectSelector_SceneHorizontalDriftRecord, recType(a0)
    move.w  #RecControl_RenderPacked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x28E|VDP_TilePriority, recTileAttributes(a0)
    move.l  #FinaleFrame_ProjRecord, recMappingFrame(a0)
    move.w  #0x80, recScreenX(a0)
    move.w  #0xf8, recScreenY(a0)
    move.w  a0, FlyingBattleshipFinale_FixedProjectionRecord.w
FlyingBattleshipFinale_SpawnSceneHorizontalDriftProjectionRecord_NoFreeRecord:
    rts
