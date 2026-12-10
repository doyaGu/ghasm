/* MODULE OWNERSHIP */
/* @module smash_daisaku_exit_scene $061D32 $0625B2 */
/* @region m68k_code smash_daisaku_exit_controller_update $061D32 $061D4A */
/* @region structured_data smash_daisaku_exit_phase_offsets $061D4A $061D7A */
/* @region m68k_code smash_daisaku_exit_initialize_and_palette_setup $061D7A $061E6E */
/* @region structured_data smash_daisaku_exit_setup_command_list $061E6E $061E88 */
/* @region palette smash_daisaku_exit_palette_triple $061E88 $061E8E */
/* @developer_asset assets/source/palettes/standalone/smash_daisaku_exit_palette_triple.json $061E88 $061E8E */
/* @region m68k_code smash_daisaku_exit_scene_event_wait $061E8E $061FBC */
/* @region structured_data smash_daisaku_exit_spawn_velocities $061FBC $061FDC */
/* @region m68k_code smash_daisaku_exit_lifecycle_phases $061FDC $062396 */
/* @region pointer_table smash_daisaku_exit_actor_lifecycle_phase_table $062396 $0623BA */
/* @region m68k_code smash_daisaku_exit_actor_lifecycle_phases $0623BA $062574 */
/* @region structured_data smash_daisaku_exit_actor_appearance_rows $062574 $062580 */
/* @region m68k_code smash_daisaku_exit_actor_load_launch_appearance $062580 $0625B2 */
/* @external CommandStream_Setup $002478 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external Palette_LoadDefaultSecondaryTriple $02A1C2 */
/* @external Random_Next $003630 */
/* @external RetireNonmatchingRecordsInAllPools $02A0E0 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external PostDefeatTransition_SecondaryTiles_VRAM9000 $0641B0 */
/* @external TileBitstream_CompressedBankA_01 $0643CE */
/* @external SharedAncientRuinsCommonTiles $0EBE40 */
/* @external GoldenSilver_SatelliteTileAttributes $061B14 */
/* @external PostDefeatTransition_DisplayIdleAnimation $0E5EDE */
/* @external PostDefeatLinkedBody_LoweringSettleAnimation $0E5F1E */
/* @external PostDefeatTransition_DisplayFinalAnimation $0E5F8C */
/* @external SharedStoryCommandPostDefeat_StaticPoseAnimation $0E5FD8 */
/* @external SharedCommandPostDefeat_LandingPreLaunchAnimation $0E6072 */
/* @external PostDefeatTransition_LaunchAnimation $0E60A4 */
/* @external PostDefeatTransition_FallingAnimation $0E613C */
/* @external PostDefeatTransition_GroundedPoseAnimation $0E616C */
/* @external SmashDaisakuExit_CachedIdleAnimation $0CFDFC */
/* @external SmashDaisakuExit_CachedWalkAnimation $0CFE68 */
/* @external SmashDaisakuExit_CachedLoweredAnimation $0CFF2C */
/* @external SmashDaisakuExit_CachedSlideAnimation $0CFF98 */
/* @external SmashDaisakuExit_CachedRaisedAnimation $0D0004 */
/* @external SmashDaisakuExit_CachedBounceAnimation $0D009C */
/* @external SmashDaisakuExit_CachedAirborneAnimation $0D00CC */
/* @external SmashDaisakuExit_CachedRevealAnimation $0D0380 */
/* END MODULE OWNERSHIP */
/*
 * Stage 5: Smash Daisaku's defeat replaces fixed C980 with this exit scene.
 * C980 stages its own departure, DE80 is a passive display and A800 a cached
 * centerpiece. DF40 runs the reveal actor; later D400 actors repeat jumps.
 * Golden Silver supplies only shared radial-particle tile attributes.
 * Stage 5 owns player input/stage-clear routing; this owner clears event bit 7
 * and holds its final phase until external scene teardown.
 */

    .section .rom.smash_daisaku_exit_scene,"ax",@progbits

    .global SmashDaisakuExitScene_Update
    .global SmashDaisakuExitActor_Update

    .extern CommandStream_Setup
    .extern FindFreeRecord_D400
    .extern Palette_LoadDefaultSecondaryTriple
    .extern Random_Next
    .extern RetireNonmatchingRecordsInAllPools
    .extern SoundCommandQueue_Enqueue
    .extern PostDefeatTransition_SecondaryTiles_VRAM9000
    .extern TileBitstream_CompressedBankA_01
    .extern SharedAncientRuinsCommonTiles
    .extern GoldenSilver_SatelliteTileAttributes

    .extern PostDefeatTransition_DisplayIdleAnimation
    .extern PostDefeatLinkedBody_LoweringSettleAnimation
    .extern PostDefeatTransition_DisplayFinalAnimation
    .extern SharedStoryCommandPostDefeat_StaticPoseAnimation
    .extern SharedCommandPostDefeat_LandingPreLaunchAnimation
    .extern PostDefeatTransition_LaunchAnimation
    .extern PostDefeatTransition_FallingAnimation
    .extern PostDefeatTransition_GroundedPoseAnimation
    .extern SmashDaisakuExit_CachedIdleAnimation
    .extern SmashDaisakuExit_CachedWalkAnimation
    .extern SmashDaisakuExit_CachedLoweredAnimation
    .extern SmashDaisakuExit_CachedSlideAnimation
    .extern SmashDaisakuExit_CachedRaisedAnimation
    .extern SmashDaisakuExit_CachedBounceAnimation
    .extern SmashDaisakuExit_CachedAirborneAnimation
    .extern SmashDaisakuExit_CachedRevealAnimation
    .include "../../gnu/shared_routines.inc"
#include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/collision_fields.inc"
#include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/objects/effect_fields.inc"
    .include "../../gnu/command_format.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/banner_modes.inc"

/* Fixed scene roles; only the named fields are initialized at each birth. */
.equ SmashDaisakuExit_DisplayRecord, ObjectPoolDE80Start
.equ SmashDaisakuExit_CenterpieceRecord, -0x5800 /* A800 cached display */
.equ SmashDaisakuExit_RevealActorRecord, -0x20C0 /* DF40 */
.equ SmashDaisakuExit_TransientRecord, -0x2060 /* DFA0 */
.equ SmashDaisakuExit_RadialFirstRecord, -0x3500 /* CB00, four consecutive records */
.equ SmashDaisakuExit_OrbitRecord, -0x2120 /* DEE0 */
.equ SmashDaisakuExit_Phase, recState /* even word-table offset */
.equ SmashDaisakuExit_PhaseCount, 24
.equ SmashDaisakuExit_PhaseOffsetBytes, 2
.equ SmashDaisakuExit_Countdown, 0x48 /* signed WORD; zero still waits one update */
.equ SmashDaisakuExit_FixedRootPhase, FixedRecordC980+SmashDaisakuExit_Phase
.equ SmashDaisakuExitActor_Phase, recState /* longword-table byte offset */
.equ SmashDaisakuExitActor_PhaseCount, 9
.equ SmashDaisakuExitActor_PhasePointerBytes, 4
.equ SmashDaisakuExitActor_InitialPhase, recObjectParameter
.equ SmashDaisakuExitActor_Countdown, 0x48
.equ SmashDaisakuExitActor_CountdownLowByte, SmashDaisakuExitActor_Countdown+1
.equ SmashDaisakuExitActor_HoldDisplayHeightBit, 6
.equ SdExitActor_AltHeightBit, 3
/* $0600 consumes full 16.16 deltas, including retained portions. */
.equ VelocityDriftParticle_Lifetime, 0x48
.equ VelocityDriftParticle_MotionDeltaY, 0x50
.equ VelocityDriftParticle_MotionDeltaYLowWord, VelocityDriftParticle_MotionDeltaY+2
.equ FourRecordOrbit_Phase, recState

/*
 * @input A5.l fixed C980 root, phase $00..$2E in steps of 2; no caller CCR input
 * @trash A0 A1 A2 A3 A4 D0 D1 D2 D3 D5 D6 D7
 * @preserve A5 D4 A6
 * @effect root, DE80 display, A800 cached centerpiece, DF40/DFA0, CB00..CC20
 * @effect DEE0 orbit and D400 effects; retires non-$0544 records in main pools
 * @effect scene/player-exit flags, banner, shake, current/target palettes, sound
 * @effect replaces pending CommandStream descriptor; no direct VDP or DMA writes
 * @note SP balanced; CCR path-dependent, not an API result. No resource-ready poll.
 * @note integer/WORD motion stores retain fractions; unassigned record bytes persist
 */
SmashDaisakuExitScene_Update:
    movea.w  #SmashDaisakuExit_DisplayRecord, a3
    movea.w  #SmashDaisakuExit_CenterpieceRecord, a4
    move.w  SmashDaisakuExit_Phase(a5), d0
    movea.w  SmashDaisakuExit_TransitionPhaseOffsets(pc, d0.w), a0
    adda.l  #SmashDaisakuExit_Initialize, a0
    jmp  (a0)

/* MOVEA.W sign-extends each target-minus-Initialize offset; phase is unchecked.
 * Normal progression ends at $2E. The DF40 callback can advance any root phase. */
SmashDaisakuExit_TransitionPhaseOffsets:
    .2byte  SmashDaisakuExit_Initialize-SmashDaisakuExit_Initialize /* phase $00 */
    .2byte  SmashDaisakuExit_WaitForSceneEvent-SmashDaisakuExit_Initialize /* phase $02 */
    .2byte  SmashDaisakuExit_WaitForBannerDelay-SmashDaisakuExit_Initialize /* phase $04 */
    .2byte  SmashDaisakuExit_RevealTransientAndPlayerExit-SmashDaisakuExit_Initialize /* phase $06 */
    .2byte  SmashDaisakuExit_SpawnRadialParticles-SmashDaisakuExit_Initialize /* phase $08 */
    .2byte  SmashDaisakuExit_StartOrbitFormation-SmashDaisakuExit_Initialize /* phase $0A */
    .2byte  SmashDaisakuExit_LoadTransitionAnimation-SmashDaisakuExit_Initialize /* phase $0C */
    .2byte  SmashDaisakuExit_LaunchTransitionMotion-SmashDaisakuExit_Initialize /* phase $0E */
    .2byte  SmashDaisakuExit_EnterFall-SmashDaisakuExit_Initialize /* phase $10 */
    .2byte  SmashDaisakuExit_SettleOnGround-SmashDaisakuExit_Initialize /* phase $12 */
    .2byte  SmashDaisakuExit_HoldGround-SmashDaisakuExit_Initialize /* phase $14 */
    .2byte  SmashDaisakuExit_SelectCenterpieceApproach-SmashDaisakuExit_Initialize /* phase $16 */
    .2byte  SmashDaisakuExit_MoveCenterpieceLeft-SmashDaisakuExit_Initialize /* phase $18 */
    .2byte  SmashDaisakuExit_StartRevealActor-SmashDaisakuExit_Initialize /* phase $1A */
    .2byte  SmashDaisakuExit_WaitForRevealActor-SmashDaisakuExit_Initialize /* phase $1C */
    .2byte  SmashDaisakuExit_RaiseCenterpiece-SmashDaisakuExit_Initialize /* phase $1E */
    .2byte  SmashDaisakuExit_LowerCenterpiece-SmashDaisakuExit_Initialize /* phase $20 */
    .2byte  SmashDaisakuExit_RestoreCenterpieceWalk-SmashDaisakuExit_Initialize /* phase $22 */
    .2byte  SmashDaisakuExit_MoveCenterpieceRight-SmashDaisakuExit_Initialize /* phase $24 */
    .2byte  SmashDaisakuExit_LaunchCenterpieceAndJumpActors-SmashDaisakuExit_Initialize /* phase $26 */
    .2byte  SmashDaisakuExit_MoveCenterpieceThroughBounce-SmashDaisakuExit_Initialize /* phase $28 */
    .2byte  SmashDaisakuExit_CompleteCenterpieceBounce-SmashDaisakuExit_Initialize /* phase $2A */
    .2byte  SmashDaisakuExit_ClearSceneEvent-SmashDaisakuExit_Initialize /* phase $2C */
    .2byte  SmashDaisakuExit_Complete-SmashDaisakuExit_Initialize /* phase $2E */
    .if (. - SmashDaisakuExit_TransitionPhaseOffsets) != SmashDaisakuExit_PhaseCount*SmashDaisakuExit_PhaseOffsetBytes
    .error "Smash exit requires 24 WORD phase offsets"
    .endif

/* A800 retains its timer, frame cache, motion and unassigned private fields. */
SmashDaisakuExit_Initialize:
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    bset  #SceneEvent_FixedCameraBit, SceneEventFlags.w
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.w  #0x300|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.l  #SharedStoryCommandPostDefeat_StaticPoseAnimation, recMappingFrame(a5)
    move.b  #0x8, recRenderPriorityBucket(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0x340, recScreenX(a5)
    move.w  #0x140, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.b  recCollisionMembership(a5)
    movea.w  #SmashDaisakuExit_DisplayRecord, a0
    move.w  #ObjectSelector_PassiveDisplayRecord, recType(a0)
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping|RecControl_CameraLinked, recRenderState(a0)
    move.w  #0x480|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a0)
    move.l  #PostDefeatTransition_DisplayIdleAnimation, recMappingFrame(a0)
    clr.w  recWordMappingTimer(a0)
    move.b  #0x8, recRenderPriorityBucket(a0)
    move.w  #0x35c, recScreenX(a0)
    move.w  #0x151, recScreenY(a0)
    clr.l  recMotionX(a0)
    clr.l  recMotionY(a0)
    clr.b  recCollisionMembership(a0)
    movea.w  #SmashDaisakuExit_CenterpieceRecord, a0
    move.w  #ObjectSelector_PassiveDisplayRecord, recType(a0)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a0)
    move.w  #AuxiliarySpriteCache_LowTileBase|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a0)
    move.l  #SmashDaisakuExit_CachedIdleAnimation, recMappingFrame(a0)
    move.b  #0x10, recRenderPriorityBucket(a0)
    move.w  #AuxiliarySpriteCache_LowVram, recCachedTileDestination(a0)
    move.w  #0x384, recScreenX(a0)
    move.w  #0x13c, recScreenY(a0)
    movea.l  #SmashDaisakuExit_SetupCommandList, a0
    movem.l  a5, -(a7)
    jsr  CommandStream_Setup.l
    movem.l  (a7)+, a5
    movea.w  #(CurrentPaletteBuffer+PaletteBuffer_Line3Color9Offset), a0
    movea.w  #(TargetPaletteBuffer+PaletteBuffer_Line3Color9Offset), a1
    movea.l  #SmashDaisakuExit_PaletteWords, a2
    moveq  #2, d7
SmashDaisakuExit_InstallPaletteWords:
    move.w  (a2), (a0)+
    move.w  (a2)+, (a1)+
    dbra  d7, SmashDaisakuExit_InstallPaletteWords
    jsr  Palette_LoadDefaultSecondaryTriple.l
SmashDaisakuExit_RetireNonDisplayRecords:
    movea.w  #FixedRecordC9E0, a0
    move.w  #ObjectSelector_PassiveDisplayRecord, d0
    moveq  #ObjectSelector_EmptyRecord, d1
    jmp  RetireNonmatchingRecordsInAllPools.l

/* Three asynchronous VRAM bitstream descriptors, then the terminal WORD.
 * 200 tiles at $6000, 22 at $9000, 42 shared actor tiles at $DAC0. */
SmashDaisakuExit_SetupCommandList:
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  TileBitstream_CompressedBankA_01
    .2byte  0x6000 /* VRAM destination */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  PostDefeatTransition_SecondaryTiles_VRAM9000
    .2byte  0x9000 /* VRAM destination */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SharedAncientRuinsCommonTiles
    .2byte  0xDAC0 /* VRAM destination */
    .2byte  CommandList_End
/* Line-3 colors 9..11, mirrored into current and target palette RAM.
 * The following default secondary load writes line 2, not this triple. */
SmashDaisakuExit_PaletteWords:
    .incbin "../../../assets/generated/palettes/smash_daisaku_exit_palette_triple.bin"

SmashDaisakuExit_WaitForSceneEvent:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    beq.opt  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0xe0, SmashDaisakuExit_Countdown(a5)
    move.w  #BannerMode_StageClearBegin, BannerMode.w
SmashDaisakuExit_ReturnWithoutPhaseChange:
    rts
SmashDaisakuExit_WaitForBannerDelay:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.opt  SmashDaisakuExit_ReturnWithoutPhaseChange
    move.b  #0x8f, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x100, SmashDaisakuExit_Countdown(a5)
    move.l  #SmashDaisakuExit_CachedRevealAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    move.b  #0xdf, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisakuExit_RevealTransientAndPlayerExit:
    cmpi.w  #0xf0, SmashDaisakuExit_Countdown(a5)
    bne.opt  SmashDaisakuExit_AdvancePlayerExitTimer
    movea.w  #SmashDaisakuExit_TransientRecord, a0
    move.w  #ObjectSelector_TimedRetireEffect, recType(a0)
    clr.w  LifetimeEffect_LifecyclePhase(a0)
    move.w  #RecControl_RenderEnabled, recRenderState(a0)
    move.w  #0x6A4|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a0)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a0)
    move.w  #0xe2, recScreenX(a0)
    move.w  #0x120, recScreenY(a0)
    move.w  #0x20, LifetimeEffect_Lifetime(a0)
SmashDaisakuExit_AdvancePlayerExitTimer:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.opt  SmashDaisakuExit_CheckPlayerTrailWindow
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x10, SmashDaisakuExit_Countdown(a5)
    bset  #SceneTransition_SecondaryEventCompleteBit, SceneTransitionFlags.w
    rts
SmashDaisakuExit_CheckPlayerTrailWindow:
    cmpi.w  #0xd0, SmashDaisakuExit_Countdown(a5)
    bmi.w  SmashDaisakuExit_SpawnPlayerTrailDebris
    rts
SmashDaisakuExit_SpawnRadialParticles:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    move.b  #0xc3, d0
    jsr  SoundCommandQueue_Enqueue.l
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x3e, SmashDaisakuExit_Countdown(a5)
    movea.w  #SmashDaisakuExit_RadialFirstRecord, a0
    movea.l  #SmashDaisakuExit_SpawnVelocities, a1
    movea.l  #GoldenSilver_SatelliteTileAttributes, a2
    moveq  #3, d7
/* Full Y delta is seeded; X delta at +4C survives record reuse. */
SmashDaisakuExit_InitializeRadialParticleRecord:
    move.w  #ObjectSelector_VelocityDriftParticle, recType(a0)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  (a2)+, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a0)
    move.b  #0x80, recRenderPriorityBucket(a0)
    move.w  #0x3c, VelocityDriftParticle_Lifetime(a0)
    move.l  #0x2000, VelocityDriftParticle_MotionDeltaY(a0)
    move.w  #0xdc, recScreenX(a0)
    move.w  #0x130, recScreenY(a0)
    move.l  (a1)+, recMotionX(a0)
    move.l  (a1)+, recMotionY(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, SmashDaisakuExit_InitializeRadialParticleRecord
    rts

/* Four signed 16.16 X/Y motion pairs; attribute row order matches A2. */
SmashDaisakuExit_SpawnVelocities:
    .4byte  0x0001E000,0xFFFC8000
    .4byte  0x00018000,0xFFFC5000
    .4byte  0x0001E000,0xFFFC1000
    .4byte  0x00018800,0xFFFC0000

SmashDaisakuExit_StartOrbitFormation:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0xb0, SmashDaisakuExit_Countdown(a5)
    movea.w  #SmashDaisakuExit_OrbitRecord, a0
    move.w  #ObjectSelector_FourRecordOrbitController, recType(a0)
    clr.w  FourRecordOrbit_Phase(a0)
    move.b  #0xdc, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisakuExit_LoadTransitionAnimation:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0xc, SmashDaisakuExit_Countdown(a5)
    move.l  #SharedCommandPostDefeat_LandingPreLaunchAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
SmashDaisakuExit_LaunchTransitionMotion:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x4, ScreenShakeXCountdown.w
    move.l  #PostDefeatTransition_LaunchAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.w  #0xfff8, recMotionY(a5)
    move.w  #0x1, recMotionX(a5)
    move.b  #0xb0, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisakuExit_EnterFall:
    tst.w  recScreenY(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x80, recScreenY(a5)
    move.w  #0x164, recScreenX(a5)
    move.w  #0x1, recMotionY(a5)
    move.l  #0x8000, recMotionX(a5)
    move.l  #PostDefeatTransition_FallingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    bra.w  SmashDaisakuExit_RetireNonDisplayRecords
SmashDaisakuExit_SettleOnGround:
    cmpi.w  #0xc0, recScreenY(a5)
    bmi.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x40, SmashDaisakuExit_Countdown(a5)
    move.l  #PostDefeatTransition_GroundedPoseAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.b  #0xb1, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisakuExit_HoldGround:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x40, SmashDaisakuExit_Countdown(a5)
    rts
SmashDaisakuExit_SelectCenterpieceApproach:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.l  #SmashDaisakuExit_CachedWalkAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    rts
SmashDaisakuExit_MoveCenterpieceLeft:
    subq.w  #0x1, recScreenX(a4)
    cmpi.w  #0x140, recScreenX(a4)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x60, SmashDaisakuExit_Countdown(a5)
    move.l  #SmashDaisakuExit_CachedSlideAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    move.b  #0xdf, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisakuExit_StartRevealActor:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    movea.w  #SmashDaisakuExit_RevealActorRecord, a0
    move.w  #ObjectSelector_SmashDaisakuExitActor, recType(a0)
    clr.w  SmashDaisakuExitActor_Phase(a0)
    move.w  #0x4, SmashDaisakuExitActor_InitialPhase(a0)
    rts
/* DF40 reveal expiry advances fixed C980; this phase has no countdown gate. */
SmashDaisakuExit_WaitForRevealActor:
    rts
SmashDaisakuExit_RaiseCenterpiece:
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x30, SmashDaisakuExit_Countdown(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a4)
    move.l  #SmashDaisakuExit_CachedRaisedAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    rts
SmashDaisakuExit_LowerCenterpiece:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x40, SmashDaisakuExit_Countdown(a5)
    move.l  #SmashDaisakuExit_CachedLoweredAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    rts
SmashDaisakuExit_RestoreCenterpieceWalk:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.l  #SmashDaisakuExit_CachedWalkAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    rts
SmashDaisakuExit_MoveCenterpieceRight:
    addq.w  #0x1, recScreenX(a4)
    cmpi.w  #0x1e0, recScreenX(a4)
    bmi.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.w  #0x40, SmashDaisakuExit_Countdown(a5)
    move.l  #PostDefeatTransition_DisplayFinalAnimation, recMappingFrame(a3)
    clr.w  recWordMappingTimer(a3)
    rts
SmashDaisakuExit_LaunchCenterpieceAndJumpActors:
    move.w  #0x4, ScreenShakeXCountdown.w
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.l  #-0x12000, recMotionX(a4)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a4)
    move.b  #0xa3, d0
    jsr  SoundCommandQueue_Enqueue.l
    moveq  #15, d7
/* Set +06, not +04: allocated jump actors retain their current phase/countdown. */
SmashDaisakuExit_SpawnNextFallingBurst:
    jsr  FindFreeRecord_D400.l
    bne.opt  SmashDaisakuExit_ReturnAfterFallingBurstSpawn
    move.w  #ObjectSelector_SmashDaisakuExitActor, recType(a0)
    move.w  #0x1c, SmashDaisakuExitActor_InitialPhase(a0)
    move.w  #0x200, recScreenX(a0)
    move.w  #0x14d, recScreenY(a0)
    dbra  d7, SmashDaisakuExit_SpawnNextFallingBurst
SmashDaisakuExit_ReturnAfterFallingBurstSpawn:
    rts
SmashDaisakuExit_MoveCenterpieceThroughBounce:
    move.w  #0x6, ScreenShakeXCountdown.w
    move.w  #0x6, ScreenShakeYCountdown.w
    cmpi.w  #0x120, recScreenX(a4)
    bpl.opt  SmashDaisakuExit_CheckCenterpieceExit
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a3)
SmashDaisakuExit_CheckCenterpieceExit:
    cmpi.w  #0x70, recScreenX(a4)
    bpl.opt  SmashDaisakuExit_AdvanceCenterpieceBounce
    addq.w  #0x4, SmashDaisakuExit_Phase(a5)
    move.w  #0x40, SmashDaisakuExit_Countdown(a5)
    rts
SmashDaisakuExit_AdvanceCenterpieceBounce:
    addi.l  #0x4000, recMotionY(a4)
    cmpi.w  #0x13c, recScreenY(a4)
    bmi.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.l  #SmashDaisakuExit_CachedBounceAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    move.w  #0xfffc, recMotionY(a4)
    move.b  #0xb0, d0
    jmp  SoundCommandQueue_Enqueue.l
SmashDaisakuExit_CompleteCenterpieceBounce:
    move.w  #0x6, ScreenShakeXCountdown.w
    move.w  #0x6, ScreenShakeYCountdown.w
    addi.l  #0x4000, recMotionY(a4)
    bmi.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    subq.w  #0x2, SmashDaisakuExit_Phase(a5)
    move.l  #SmashDaisakuExit_CachedAirborneAnimation, recMappingFrame(a4)
    clr.w  recWordMappingTimer(a4)
    rts
SmashDaisakuExit_ClearSceneEvent:
    subq.w  #0x1, SmashDaisakuExit_Countdown(a5)
    bpl.w  SmashDaisakuExit_ReturnWithoutPhaseChange
    addq.w  #0x2, SmashDaisakuExit_Phase(a5)
    bclr  #SceneEvent_RequestBit, SceneEventFlags.w
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a3)
    rts
/* Remains live in phase $2E; scene event bit 0 is retained. */
SmashDaisakuExit_Complete:
    rts
/* Mask 3 chooses P1. Other masks compare both X values, even inactive records. */
SmashDaisakuExit_SpawnPlayerTrailDebris:
    moveq  #7, d5
    moveq  #-16, d6
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  SmashDaisakuExit_SelectPlayerByPosition
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  SmashDaisakuExit_SelectPlayerBRecord
SmashDaisakuExit_SelectPlayerARecord:
    movea.w  #Player1Record, a1
    bra.opt  SmashDaisakuExit_SpawnNextPlayerTrailParticle
SmashDaisakuExit_SelectPlayerBRecord:
    movea.w  #Player2Record, a1
    bra.opt  SmashDaisakuExit_SpawnNextPlayerTrailParticle
SmashDaisakuExit_SelectPlayerByPosition:
    move.w  Player1ScreenX.w, d0
    cmp.w  Player2ScreenX.w, d0
    bpl.opt  SmashDaisakuExit_SelectPlayerARecord
    bra.opt  SmashDaisakuExit_SelectPlayerBRecord
SmashDaisakuExit_SpawnNextPlayerTrailParticle:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  SmashDaisakuExit_ReturnAfterPlayerTrailParticle
    jsr  FindFreeRecord_D400.l
    bne.opt  SmashDaisakuExit_ReturnAfterPlayerTrailParticle
    move.w  #ObjectSelector_VelocityDriftParticle, recType(a0)
    move.w  #RecControl_RenderMoving|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a0)
    move.w  #0x59C|VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a0)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a0)
    move.w  #SingleSprite_Offset(-7, -8), recSingleSpriteOffsets(a0)
    move.b  #0x80, recRenderPriorityBucket(a0)
    move.w  #0xc, VelocityDriftParticle_Lifetime(a0)
    /* Low half only: Y-delta high half, full X delta and Y-motion fraction persist. */
    move.w  #0x4000, VelocityDriftParticle_MotionDeltaYLowWord(a0)
    add.w  recScreenY(a1), d6
    move.w  d6, recScreenY(a0)
    move.b  RandomState_Byte1.w, d0
    andi.w  #0x1, d0
    subq.w  #0x2, d0
    move.w  d0, recMotionY(a0)
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    subq.w  #0x2, d0
    move.w  d0, recMotionX(a0)
    move.w  #0x8000, recMotionXFraction(a0)
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a1)
    beq.opt  SmashDaisakuExit_PlaceParticleOnRightSide
    move.w  recScreenX(a1), d0
    sub.w  d5, d0
    move.w  d0, recScreenX(a0)
    rts
SmashDaisakuExit_PlaceParticleOnRightSide:
    add.w  recScreenX(a1), d5
    move.w  d5, recScreenX(a0)
SmashDaisakuExit_ReturnAfterPlayerTrailParticle:
    rts

/*
 * DF40 reveal: $00->$04..$18; D400 jump actors select $1C<->$20.
 * Phase zero copies +06 and loads appearance only. Every update advances PRNG.
 * @input A5.l actor, phase $00..$20 in steps of 4; initial phase $04/$1C
 * @trash A0 A1 A2 D0
 * @preserve A3 A4 A5 A6 D1 D2 D3 D4 D5 D6 D7
 * @effect actor motion, countdown, sprite; RandomState advanced on every phase
 * @effect DE80 height/settle pose; reveal expiry advances fixed C980 phase by two
 * @note callback validates neither root selector nor phase. No queue/hardware write.
 * @note SP balanced; CCR path-dependent. +49 height bits are countdown bits.
 * @note $18 enables horizontal motion/culling only; jumps rely on external teardown
 */
SmashDaisakuExitActor_Update:
    jsr  Random_Next.l
    movea.w  #SmashDaisakuExit_DisplayRecord, a1
    movea.w  #SmashDaisakuExit_CenterpieceRecord, a2
    movea.w  SmashDaisakuExitActor_Phase(a5), a0
    movea.l  SmashDaisakuExitActor_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

SmashDaisakuExitActor_LifecyclePhaseTable:
    .4byte  SmashDaisakuExitActor_InitializeFromPlacement /* phase $00: copy spawn path */
    .4byte  SmashDaisakuExitActor_PositionAtSceneEntry /* phase $04: place at entry */
    .4byte  SmashDaisakuExitActor_ApproachDisplay /* phase $08: slide to wall */
    .4byte  SmashDaisakuExitActor_RevealDisplay /* phase $0C: lower linked body */
    .4byte  SmashDaisakuExitActor_DescendToGround /* phase $10: fall to ground */
    .4byte  SmashDaisakuExitActor_HoldAtGround /* phase $14: wait before jump */
    .4byte  SmashDaisakuExitActor_LeaveSceneHorizontally /* phase $18: settled appearance */
    .4byte  SmashDaisakuExitActor_WaitThenLaunchJump /* phase $1C: random jump launch */
    .4byte  SmashDaisakuExitActor_LandAndResetJumpDelay /* phase $20: target-directed landing */
    .if (. - SmashDaisakuExitActor_LifecyclePhaseTable) != SmashDaisakuExitActor_PhaseCount*SmashDaisakuExitActor_PhasePointerBytes
    .error "Smash exit actor requires nine LONG phase pointers"
    .endif

SmashDaisakuExitActor_InitializeFromPlacement:
    move.w  SmashDaisakuExitActor_InitialPhase(a5), SmashDaisakuExitActor_Phase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    bra.w  SmashDaisakuExitActor_LoadAppearanceByFramePhase
SmashDaisakuExitActor_PositionAtSceneEntry:
    addq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    move.w  #0x1e0, recScreenX(a5)
    move.w  #0x14d, recScreenY(a5)
    move.w  #0xfffe, recMotionX(a5)
SmashDaisakuExitActor_ReturnWithoutPhaseTransition:
    rts
SmashDaisakuExitActor_ApproachDisplay:
    bsr.w  SmashDaisakuExitActor_LoadAppearanceByFramePhase
    cmpi.w  #0x166, recScreenX(a5)
    bpl.opt  SmashDaisakuExitActor_ReturnWithoutPhaseTransition
    addq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    move.w  #0x140, SmashDaisakuExitActor_Countdown(a5)
    clr.l  recMotionX(a5)
    rts
/* Countdown low-byte bits, not orientation flags, modulate DE80's height. */
SmashDaisakuExitActor_RevealDisplay:
    bsr.w  SmashDaisakuExitActor_LoadAppearanceByFramePhase
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    subq.w  #0x1, SmashDaisakuExitActor_Countdown(a5)
    bpl.opt  SmashDaisakuExitActor_UpdateDisplayHeight
    addq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    addq.w  #0x2, SmashDaisakuExit_FixedRootPhase.w
    move.l  #PostDefeatLinkedBody_LoweringSettleAnimation, recMappingFrame(a1)
    clr.w  recWordMappingTimer(a1)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a1)
    move.w  #0xfffe, recMotionY(a5)
    move.w  #0x2, recMotionX(a5)
    bra.w  SmashDaisakuExitActor_LoadLaunchAppearance
SmashDaisakuExitActor_UpdateDisplayHeight:
    btst  #SmashDaisakuExitActor_HoldDisplayHeightBit, SmashDaisakuExitActor_CountdownLowByte(a5)
    bne.opt  SmashDaisakuExitActor_ReturnAfterDisplayHeight
    btst  #SdExitActor_AltHeightBit, SmashDaisakuExitActor_CountdownLowByte(a5)
    bne.opt  SmashDaisakuExitActor_SetAlternateDisplayHeight
    move.w  #0x151, recScreenY(a1)
    rts
SmashDaisakuExitActor_SetAlternateDisplayHeight:
    move.w  #0x152, recScreenY(a1)
SmashDaisakuExitActor_ReturnAfterDisplayHeight:
    rts
SmashDaisakuExitActor_DescendToGround:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  SmashDaisakuExitActor_ReturnWithoutPhaseTransition
    cmpi.w  #0x14d, recScreenY(a5)
    bmi.w  SmashDaisakuExitActor_ReturnWithoutPhaseTransition
    addq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    move.w  #0x60, SmashDaisakuExitActor_Countdown(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    move.w  #0x14d, recScreenY(a5)
    bra.w  SmashDaisakuExitActor_LoadGroundedAppearanceAndStop
SmashDaisakuExitActor_HoldAtGround:
    subq.w  #0x1, SmashDaisakuExitActor_Countdown(a5)
    bpl.w  SmashDaisakuExitActor_ReturnWithoutPhaseTransition
    addq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    move.w  #0x2, recMotionX(a5)
    rts
SmashDaisakuExitActor_LeaveSceneHorizontally:
    move.w  #RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_CullOutsideExtendedBounds, recRenderState(a5)
    bra.w  SmashDaisakuExitActor_LoadAppearanceByFramePhase
SmashDaisakuExitActor_WaitThenLaunchJump:
    subq.w  #0x1, SmashDaisakuExitActor_Countdown(a5)
    bpl.opt  SmashDaisakuExitActor_AnimateJumpDelay
    addq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    move.w  RandomState.w, d0
    asl.l  #0x2, d0
    andi.l  #0x3ffff, d0
    subi.l  #0x50000, d0
    move.l  d0, recMotionY(a5)
    bra.w  SmashDaisakuExitActor_LoadLaunchAppearance
SmashDaisakuExitActor_AnimateJumpDelay:
    bsr.opt  SmashDaisakuExitActor_LoadAppearanceByFramePhase
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x1f, d0
    beq.opt  SmashDaisakuExitActor_SelectTargetDirection
    rts
SmashDaisakuExitActor_LandAndResetJumpDelay:
    addi.l  #0x4000, recMotionY(a5)
    bmi.w  SmashDaisakuExitActor_ReturnWithoutPhaseTransition
    cmpi.w  #0x14d, recScreenY(a5)
    bmi.w  SmashDaisakuExitActor_ReturnWithoutPhaseTransition
    subq.w  #0x4, SmashDaisakuExitActor_Phase(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7f, d0
    move.w  d0, SmashDaisakuExitActor_Countdown(a5)
    move.w  #0x14d, recScreenY(a5)
    clr.l  recMotionY(a5)
    rts
/* Random fraction plus signed +/-2 integer motion aims at cached A800. */
SmashDaisakuExitActor_SelectTargetDirection:
    move.w  RandomState.w, recMotionXFraction(a5)
    move.w  recScreenX(a2), d0
    cmp.w  recScreenX(a5), d0
    bpl.opt  SmashDaisakuExitActor_MoveTowardTargetRight
    move.w  #0xfffe, recMotionX(a5)
    rts
SmashDaisakuExitActor_MoveTowardTargetRight:
    move.w  #0x2, recMotionX(a5)
    rts
SmashDaisakuExitActor_LoadAppearanceByFramePhase:
    moveq  #0, d0
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  SmashDaisakuExitActor_LoadAppearanceRow
    moveq  #SpriteAppearance_EntryBytes, d0
SmashDaisakuExitActor_LoadAppearanceRow:
    move.w  SmashDaisakuExitActor_AppearanceRows(pc, d0.w), recTileAttributes(a5)
    addq.w  #0x2, d0
    move.w  SmashDaisakuExitActor_AppearanceRows(pc, d0.w), recSingleSpriteSizeAndLink(a5)
    addq.w  #0x2, d0
    move.w  SmashDaisakuExitActor_AppearanceRows(pc, d0.w), recSingleSpriteOffsets(a5)
SmashDaisakuExitActor_ApplyFacingToAppearance:
    tst.w  recMotionX(a5)
    bmi.opt  SmashDaisakuExitActor_ReturnAfterAppearanceLoad
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
SmashDaisakuExitActor_ReturnAfterAppearanceLoad:
    rts

/*
 * Indexed by bit 3 of SceneFrameCounter_LowByte, so the two rows alternate every eight
 * frames.
 */
SmashDaisakuExitActor_AppearanceRows:
    SingleSpriteFrame 0xC6DE,0x0500,-8,-8
    SingleSpriteFrame 0xC6E2,0x0100,-4,-8

SmashDaisakuExitActor_LoadLaunchAppearance:
    move.w  #0x6DA|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    bra.opt  SmashDaisakuExitActor_ApplyFacingToAppearance
SmashDaisakuExitActor_LoadGroundedAppearanceAndStop:
    move.w  #0x6D6|VDP_TilePriority|VDP_TilePalette2, recTileAttributes(a5)
    move.w  #SingleSprite_Size16x16, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center16x16, recSingleSpriteOffsets(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
