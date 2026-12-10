/* MODULE OWNERSHIP */
/* @module attract_and_story_scene_objects $021900 $02250E */
/* @region m68k_code attractfinaltimedsprite_dispatch $021900 $02191A */
/* @region pointer_table attractfinaltimedsprite_dispatch_table $02191A $02191E */
/* @region m68k_code attractfinaltimedsprite_timed_animation $02191E $0219B2 */
/* @region m68k_code attractdriftingshape_dispatch $0219B2 $0219CC */
/* @region pointer_table attractdriftingshape_dispatch_table $0219CC $0219D8 */
/* @region m68k_code attractdriftingshape_variants $0219D8 $021B08 */
/* @region m68k_code spawn_scattered_record_unreferenced $021B08 $021B22 */
/* @region pointer_table spawn_scattered_record_recordtable $021B22 $021B32 */
/* @region m68k_code spawn_scattered_record_bodies $021B32 $021B92 */
/* @region m68k_code cycle_palette_line_unreferenced $021B92 $021BAC */
/* @region structured_data attractdriftingshape_animation_streams $021BAC $021BD8 */
/* @region structured_data attractdriftingshape_animation_frames $021BD8 $021BEA */
/* @region m68k_code attractfinalplayer2portrait_dispatch $021BEA $021C04 */
/* @region pointer_table attractfinalplayer2portrait_dispatch_table $021C04 $021C08 */
/* @region m68k_code attractfinalplayer2portrait_initializer $021C08 $021C4A */
/* @region m68k_code attractcastsprite_dispatch $021C4A $021C64 */
/* @region pointer_table attractcastsprite_dispatch_table $021C64 $021C80 */
/* @region m68k_code attractcastsprite_variants $021C80 $021E84 */
/* @region m68k_code attractfixedsilhouette_dispatch $021E84 $021E9E */
/* @region pointer_table attractfixedsilhouette_dispatch_table $021E9E $021EAA */
/* @region m68k_code attractfixedsilhouette_variants $021EAA $021F76 */
/* @region structured_data attractfixedsilhouette_mapping_frames $021F76 $021FA0 */
/* @region m68k_code openingstorytimedsprite_dispatch $021FA0 $021FBA */
/* @region pointer_table openingstorytimedsprite_dispatch_table $021FBA $021FBE */
/* @region m68k_code openingstorytimedsprite_cycle_animation $021FBE $02206A */
/* @region m68k_code openingstorycastsprite_dispatch $02206A $022084 */
/* @region pointer_table openingstorycastsprite_dispatch_table $022084 $0220AC */
/* @region m68k_code openingstorycastsprite_variants $0220AC $022368 */
/* @region m68k_code openingstorybouncingpair_dispatch $022368 $022382 */
/* @region pointer_table openingstorybouncingpair_dispatch_table $022382 $022386 */
/* @region m68k_code openingstorybouncingpair_update $022386 $022428 */
/* @region m68k_code openingstorybouncingpairchild_dispatch $022428 $022442 */
/* @region pointer_table openingstorybouncingpairchild_dispatch_table $022442 $022446 */
/* @region m68k_code openingstorybouncingpairchild_initializer $022446 $02247C */
/* @region m68k_code openingstoryplayer1portrait_dispatch $02247C $022496 */
/* @region pointer_table openingstoryplayer1portrait_dispatch_table $022496 $02249A */
/* @region m68k_code openingstoryplayer1portrait_cycle_animation $02249A $02250E */
/* @external AppearanceScript_FontSparkleLoop $05668C */
/* @external SharedWordTimedSpriteMapping_Rise $0C00DA */
/* @external SharedWordTimedSpriteMapping_Alternate $0C01F6 */
/* @external PackedSpriteAnimation_PackedBankA_44 $0DF2D0 */
/* @external PackedSpriteAnimation_PackedBankA_48 $0DF4FC */
/* @external PackedSpriteAnimation_PackedBankA_57 $0DFC4E */
/* @external PackedSpriteAnimation_PackedBankA_58 $0DFC6E */
/* @external PackedSpriteAnimation_PackedBankA_59 $0DFC8E */
/* @external PackedSpriteAnimation_PackedBankA_64 $0E002A */
/* @external PackedSpriteAnimation_PackedBankA_66 $0E00CC */
/* @external PackedSpriteAnimation_AttractAndStorySceneObjects_01 $0E0164 */
/* @external PackedSpriteAnimation_PackedBankA_68 $0E022C */
/* @external PackedSpriteAnimation_PackedBankA_69 $0E06E4 */
/* @external AttractFinalSceneCast_StaticPlacementAAnimation $0E576E */
/* @external AttractFinalSceneCast_HorizontalPacerAnimation $0E578A */
/* @external AttractFinalSceneCast_SharedStaticPairAnimation $0E57A2 */
/* @external AttractFinalSceneCast_StaticPlacementBAnimation $0E57BA */
/* @external AttractFinalSceneCast_StaticPlacementEAnimation $0E57F4 */
/* @external AttractFinalSceneCast_StaticPlacementFAnimation $0E5842 */
/* @external Random_Next $003630 */
/* @external SharedSelectionStoryP1_DefaultAnimation $0E49E6 */
/* @external SharedSelectionStoryP1_TextGatedAnimation $0E4A00 */
/* @external SharedSelectionStoryP1_CompletionHoldAnimation $0E4A3C */
/* @external SharedSelectionAttractP2_ConfirmActiveAnimation $0E4AFE */
/* @external SharedWordTimedSpriteMapping_Idle $0C0022 */
/* @external SharedWordTimedSpriteMapping_Approach $0C007E */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteAnimation_SmashDaisakuCached_06 $0CFF2C */
/* @external SpriteAnimation_SmashDaisakuCached_07 $0CFF98 */
/* @external SpriteAnimation_SmashDaisakuCached_10 $0D027C */
/* @external SpriteAnimation_SmashDaisakuCached_11 $0D0314 */
/* END MODULE OWNERSHIP */
/*
 * Attract/story cast roles and their local lifetime, motion and animation.
 * Scene states construct the records; $0624 alone stamps its adjacent $0628 child.
 * A role change resets only phase. Bodies retain fractions and fields they do
 * not explicitly initialize. Shared pool reset, not these bodies, owns teardown.
 * Main-pool records use six-byte packed pieces; fixed A800 records use eight-byte
 * cached pieces, VRAM destination +DA, resolved-frame cache +DC and source list +E0.
 * ED00 adds camera linkage to EC00; these flags are not motion-equivalent.
 * The two unrooted helpers and unused $0620 role $10 remain bounded code, not
 * evidence of a live scene. Producer/consumer evidence belongs in frontend-flow.md.
 */

    .section .rom.attract_and_story_scene_objects,"ax",@progbits
    .global AttractFinalTimedSprite_Dispatch
    .global AttractDriftingShape_Dispatch
    .global AttractFinalPlayer2Portrait_Dispatch
    .global AttractCastSprite_Dispatch
    .global AttractFixedSilhouette_Dispatch
    .global OpeningStoryTimedSprite_Dispatch
    .global OpeningStoryCastSprite_Dispatch
    .global OpeningStoryBouncingPair_Dispatch
    .global OpeningStoryBouncingPairChild_Dispatch
    .global OpeningStoryPlayer1Portrait_Dispatch

    .extern AppearanceScript_FontSparkleLoop
    .extern SharedWordTimedSpriteMapping_Rise
    .extern SharedWordTimedSpriteMapping_Alternate
    .extern PackedSpriteAnimation_PackedBankA_44
    .extern PackedSpriteAnimation_PackedBankA_48
    .extern PackedSpriteAnimation_PackedBankA_57
    .extern PackedSpriteAnimation_PackedBankA_58
    .extern PackedSpriteAnimation_PackedBankA_59
    .extern PackedSpriteAnimation_PackedBankA_64
    .extern PackedSpriteAnimation_PackedBankA_66
    .extern PackedSpriteAnimation_AttractAndStorySceneObjects_01
    .extern PackedSpriteAnimation_PackedBankA_68
    .extern PackedSpriteAnimation_PackedBankA_69
    .extern AttractFinalSceneCast_StaticPlacementAAnimation
    .extern AttractFinalSceneCast_HorizontalPacerAnimation
    .extern AttractFinalSceneCast_SharedStaticPairAnimation
    .extern AttractFinalSceneCast_StaticPlacementBAnimation
    .extern AttractFinalSceneCast_StaticPlacementEAnimation
    .extern AttractFinalSceneCast_StaticPlacementFAnimation
    .extern Random_Next
    .extern SharedSelectionStoryP1_DefaultAnimation
    .extern SharedSelectionStoryP1_TextGatedAnimation
    .extern SharedSelectionStoryP1_CompletionHoldAnimation
    .extern SharedSelectionAttractP2_ConfirmActiveAnimation
    .extern SharedWordTimedSpriteMapping_Idle
    .extern SharedWordTimedSpriteMapping_Approach
    .extern SoundCommandQueue_Enqueue
    .extern SpriteAnimation_SmashDaisakuCached_06
    .extern SpriteAnimation_SmashDaisakuCached_07
    .extern SpriteAnimation_SmashDaisakuCached_10
    .extern SpriteAnimation_SmashDaisakuCached_11

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/game/attract_story_object_fields.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/appearance_record_fields.inc"
    .include "../../gnu/sprite_formats.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_vdp.inc"

    /* Fixed A800 uploads reserve 64 tiles. Piece indices are offsets into these
     * runs; the renderer queues only emitted pieces on a resolved-frame miss.
     * A capacity-truncated miss still publishes the cache and is not retried. */
    .equ AttractFinalTimedSprite_VramDestination, 0xD800
    .equ OpeningStoryTimedSprite_VramDestination, 0xB000

    /* Word stores initialize both control and position flags. */
    .equ AttractStoryRender_StaticPacked, RecControl_RenderEnabled|RecControl_PackedMapping|RecControl_ApplyMotionX|RecControl_ApplyMotionY
    .equ AttractStoryRender_TimedPacked, AttractStoryRender_StaticPacked|RecControl_TimedMapping
    .equ AttractStoryRender_CameraTimedPacked, AttractStoryRender_TimedPacked|RecControl_CameraLinked

/*
 * Object-table offset $0644.  Installed in the fixed record $FFFFA800 by the
 * attract demo's second-scene scroll preparation.
 */
/* @input A5.l writable A800 base/cache extension; role 0; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
AttractFinalTimedSprite_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  AttractFinalTimedSprite_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
AttractFinalTimedSprite_Dispatch_SelectorUnchanged:
    movea.l  AttractFinalTimedSprite_DispatchTable(pc, d0.w), a0
    jmp  (a0)

AttractFinalTimedSprite_DispatchTable:
    .4byte  AttractFinalTimedSprite_InitializeTimedAnimation /* selector $00 */

/*
 * A800 cached animation: destination D800, initial timer 200 -> 1FF on this
 * call; swaps at post-decrement 80/40/0 reset the mapping timer only. No phase
 * timer reload: zero wraps to FFFF on the next call. +DC/+E0 are not cleared here.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect Cached A800 setup and phase timer; swaps reset mapping time.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractFinalTimedSprite_InitializeTimedAnimation:
    move.w  recState(a5), d0
    bne.opt  AttractFinalTimedSprite_InitializeTimedAnimation_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #VDP_TilePriority|(1<<VDP_TileHFlipBit)|(AttractFinalTimedSprite_VramDestination/32), recTileAttributes(a5)
    move.w  #AttractFinalTimedSprite_VramDestination, recCachedTileDestination(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x180, recScreenX(a5)
    move.w  #0xf72c, recScreenY(a5)
    move.l  #SpriteAnimation_SmashDaisakuCached_07, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x200, attractStoryPhaseTimer(a5)
AttractFinalTimedSprite_InitializeTimedAnimation_Update:
    subq.w  #0x1, attractStoryPhaseTimer(a5)
    beq.opt  AttractFinalTimedSprite_InitializeTimedAnimation_AtZero
    cmpi.w  #0x40, attractStoryPhaseTimer(a5)
    beq.opt  AttractFinalTimedSprite_InitializeTimedAnimation_At40
    cmpi.w  #0x80, attractStoryPhaseTimer(a5)
    beq.opt  AttractFinalTimedSprite_InitializeTimedAnimation_At80
    rts
AttractFinalTimedSprite_InitializeTimedAnimation_At80:
    move.l  #SpriteAnimation_SmashDaisakuCached_10, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
AttractFinalTimedSprite_InitializeTimedAnimation_At40:
    move.l  #SpriteAnimation_SmashDaisakuCached_11, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
AttractFinalTimedSprite_InitializeTimedAnimation_AtZero:
    move.l  #SpriteAnimation_SmashDaisakuCached_06, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Object-table offset $0648. Attract third/final use roles 0/4; story title
 * uses role 8. Each constructor owns one main-pool record.
 */
/* @input A5.l writable pool record; role 0/4/8; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
AttractDriftingShape_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  AttractDriftingShape_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
AttractDriftingShape_Dispatch_SelectorUnchanged:
    movea.l  AttractDriftingShape_DispatchTable(pc, d0.w), a0
    jmp  (a0)

AttractDriftingShape_DispatchTable:
    .4byte  AttractDriftingShape_DriftLeftFromFarX /* selector $00 */
    .4byte  AttractDriftingShape_DriftDownFromNearX /* selector $04 */
    .4byte  AttractDriftingShape_DelayedLanding /* selector $08 */

/*
 * Selectors $00 and $04 are the same drifting shape released from two places:
 * $00 from X $150 moving left, $04 from X $E0 straight down.  Both retire by
 * setting flag bit 4 of $2(a5) once they fall past their own Y limit, and both
 * run AttractDriftingShape_DriftAnimation.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect Packed timed setup; signed Y >=110 sets retirement.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractDriftingShape_DriftLeftFromFarX:
    move.w  recState(a5), d0
    bne.opt  AttractDriftingShape_DriftLeftFromFarX_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x400|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0xd0, recRenderPriorityBucket(a5)
    move.w  #0x150, recScreenX(a5)
    move.w  #0xa0, recScreenY(a5)
    move.l  #AttractDriftingShape_DriftAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #-0x2000, recMotionX(a5)
    move.l  #0x3000, recMotionY(a5)
AttractDriftingShape_DriftLeftFromFarX_Update:
    cmpi.w  #0x110, recScreenY(a5)
    bge.opt  AttractDriftingShape_DriftLeftFromFarX_Retire
    rts
AttractDriftingShape_DriftLeftFromFarX_Retire:
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect Packed timed setup; signed Y >=120 sets retirement.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractDriftingShape_DriftDownFromNearX:
    move.w  recState(a5), d0
    bne.opt  AttractDriftingShape_DriftDownFromNearX_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x400|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0xd0, recRenderPriorityBucket(a5)
    move.w  #0xe0, recScreenX(a5)
    move.w  #0xa0, recScreenY(a5)
    move.l  #AttractDriftingShape_DriftAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #0x0, recMotionX(a5)
    move.l  #0x3000, recMotionY(a5)
AttractDriftingShape_DriftDownFromNearX_Update:
    cmpi.w  #0x120, recScreenY(a5)
    bge.opt  AttractDriftingShape_DriftDownFromNearX_Retire
    rts
AttractDriftingShape_DriftDownFromNearX_Retire:
    bset  #RecControl_RetireBit, recRenderState(a5)
    rts

/*
 * Role 8: hidden wait -> timed landing -> retirement. Initialization arms 80
 * and immediately decrements to 7F; timer zero still waits, negative begins
 * (129 handler calls including initialization). The renderer loads FFFF hold;
 * the next object pass sees its negative low byte and retires before list append.
 * That low-byte test is valid for this stream's sub-80 durations, not arbitrary
 * word timers. The body itself has no pause gate.
 */
/* @input A5.l role record; recState 0/4/8
 * @trash D0
 * @effect Wait/animate phase, hidden/render flags, mapping time; optional DC sound.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractDriftingShape_DelayedLanding:
    move.w  recState(a5), d0
    subq.w  #AttractLandingPhase_Wait, d0
    beq.opt  AttractDriftingShape_DelayedLanding_Countdown
    bpl.opt  AttractDriftingShape_DelayedLanding_CheckFinished
    move.w  #AttractLandingPhase_Wait, recState(a5)
    clr.w  recRenderState(a5)
    move.w  #0x400|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0xd0, recRenderPriorityBucket(a5)
    move.w  #0x160, recScreenX(a5)
    move.w  #0xa0, recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x80, attractStoryPhaseTimer(a5)
AttractDriftingShape_DelayedLanding_Countdown:
    subq.w  #0x1, attractStoryPhaseTimer(a5)
    bmi.opt  AttractDriftingShape_DelayedLanding_BeginLanding
    rts
AttractDriftingShape_DelayedLanding_BeginLanding:
    addq.w  #AttractLandingPhase_Animate-AttractLandingPhase_Wait, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.l  #AttractDriftingShape_LandingAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.b  #0xdc, d0
    jsr  SoundCommandQueue_Enqueue.l
AttractDriftingShape_DelayedLanding_CheckFinished:
    tst.b  recByteMappingTimer(a5)
    bpl.opt  AttractDriftingShape_DelayedLanding_Return
    bset  #RecControl_RetireBit, recRenderState(a5)
AttractDriftingShape_DelayedLanding_Return:
    rts

/*
 * Unrooted helper: every sixteenth scene frame stamps one of four fixed
 * appearance records. Two RNG draws give integer offsets X [-8,7], Y [-24,7];
 * fractions and all fields other than type/state/script/X/Y survive.
 * @input A5.l readable record; SceneFrameCounter.w; RandomState.l
 * @trash D0-D3 A0
 * @effect Gated fixed-record writes and two RNG updates; no allocator or hardware.
 */
SpawnScatteredRecord_Unreferenced:
    move.w  SceneFrameCounter.w, d0
    move.w  d0, d1
    andi.w  #0xf, d1
    bne.opt  SpawnScatteredRecord_Return
    andi.w  #0x30, d0
    lsr.w  #0x2, d0
    movea.l  SpawnScatteredRecord_RecordTable(pc, d0.w), a0
    jmp  (a0)

/*
 * Four fixed record addresses, selected by bits 4-5 of the frame counter.
 */
SpawnScatteredRecord_RecordTable:
    .4byte  SpawnScatteredRecord_UseC980 /* record $00 */
    .4byte  SpawnScatteredRecord_UseC9E0 /* record $04 */
    .4byte  SpawnScatteredRecord_UseCA40 /* record $08 */
    .4byte  SpawnScatteredRecord_UseCAA0 /* record $0C */

SpawnScatteredRecord_UseC980:
    lea.l  FrontEndP1DisplayRecord.w, a0
    bra.opt  SpawnScatteredRecord_Stamp
SpawnScatteredRecord_UseC9E0:
    lea.l  (FrontEndP1DisplayRecord+ObjectRecordSize).w, a0
    bra.opt  SpawnScatteredRecord_Stamp
SpawnScatteredRecord_UseCA40:
    lea.l  (FrontEndP1DisplayRecord+2*ObjectRecordSize).w, a0
    bra.opt  SpawnScatteredRecord_Stamp
SpawnScatteredRecord_UseCAA0:
    lea.l  (FrontEndP1DisplayRecord+3*ObjectRecordSize).w, a0
SpawnScatteredRecord_Stamp:
    move.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    move.l  #AppearanceScript_FontSparkleLoop, AppearanceRecord_ScriptCursor(a0)
    clr.w  recState(a0)
    jsr  Random_Next.l
    move.w  d0, d1
    jsr  Random_Next.l
    andi.w  #0xf, d0
    andi.w  #0x1f, d1
    subi.w  #0x8, d0
    subi.w  #0x18, d1
    move.w  recScreenX(a5), d2
    move.w  recScreenY(a5), d3
    add.w  d0, d2
    add.w  d1, d3
    move.w  d2, recScreenX(a0)
    move.w  d3, recScreenY(a0)
SpawnScatteredRecord_Return:
    rts

/*
 * Unrooted four-frame palette cycle. Frame bits 0..1 become attribute bits
 * 13..14; the rest of the attribute word survives.
 * @input A5.l writable record; SceneFrameCounter.w
 * @trash D0 D1
 * @effect Tile attributes only; X preserved, NZ from stored word, VC cleared.
 */
CyclePaletteLineFromFrameCounter_Unreferenced:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    ror.w  #0x3, d0
    move.w  recTileAttributes(a5), d1
    andi.w  #VDP_TilePaletteClearMask, d1
    or.w  d0, d1
    move.w  d1, recTileAttributes(a5)
    rts

/*
 * Two word-timed streams for SpriteMapping_SelectWordTimedFrame: a relative
 * frame offset and a duration per record.  A zero duration redirects instead of
 * waiting, which is how the drift stream loops; a negative one holds the frame
 * forever, which is how the landing stream ends and how $0648 selector $08
 * learns that it is finished.
 */
AttractDriftingShape_DriftAnimation:
    SpriteWordFrame AttractDriftingShape_Frame00, 0x0006 /* 6 frames */
AttractDriftingShape_DriftAnimation_Step1:
    SpriteWordFrame AttractDriftingShape_Frame01, 0x0007 /* 7 frames */
AttractDriftingShape_DriftAnimation_Step2:
    SpriteWordFrame AttractDriftingShape_Frame02, 0x0008 /* 8 frames */
AttractDriftingShape_DriftAnimation_Step3:
    SpriteWordFrame AttractDriftingShape_Frame01, 0x0007 /* 7 frames */
AttractDriftingShape_DriftAnimation_Loop:
    SpriteWordLoop AttractDriftingShape_DriftAnimation /* redirect, no wait */
AttractDriftingShape_LandingAnimation:
    SpriteWordFrame AttractDriftingShape_Frame00, 0x0004 /* 4 frames */
AttractDriftingShape_LandingAnimation_Step1:
    SpriteWordFrame AttractDriftingShape_Frame01, 0x0004 /* 4 frames */
AttractDriftingShape_LandingAnimation_Step2:
    SpriteWordFrame AttractDriftingShape_Frame02, 0x0010 /* 16 frames */
AttractDriftingShape_LandingAnimation_Step3:
    SpriteWordFrame AttractDriftingShape_Frame01, 0x0004 /* 4 frames */
AttractDriftingShape_LandingAnimation_Step4:
    SpriteWordFrame AttractDriftingShape_Frame00, 0x0004 /* 4 frames */
AttractDriftingShape_LandingAnimation_Hold:
    SpriteWordFrame AttractDriftingShape_Frame00, 0xFFFF /* hold this frame forever */

/*
 * Three six-byte packed single-piece frames. Attribute bit 15 ends each list;
 * the size/link word does not carry termination.
 */
AttractDriftingShape_Frame00:
    PackedSpritePiece 0x8826, 0x0000, -5, -4
AttractDriftingShape_Frame01:
    PackedSpritePiece 0x8827, 0x0500, -8, -8
AttractDriftingShape_Frame02:
    PackedSpritePiece 0x882B, 0x0500, -9, -8

/*
 * Object-table offset $05C4.  One record, in the attract demo's final scene.
 */
/* @input A5.l writable pool record; role 0; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
AttractFinalPlayer2Portrait_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  AttractFinalPlayer2Portrait_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
AttractFinalPlayer2Portrait_Dispatch_SelectorUnchanged:
    movea.l  AttractFinalPlayer2Portrait_DispatchTable(pc, d0.w), a0
    jmp  (a0)

AttractFinalPlayer2Portrait_DispatchTable:
    .4byte  AttractFinalPlayer2Portrait_Initialize /* selector $00 */

/*
 * One still portrait, using the player-two character-selection mapping at
 * $0E4AFE.  Placement only - no counter, no motion, and the non-zero state
 * path is a bare `rts`.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time portrait placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractFinalPlayer2Portrait_Initialize:
    move.w  recState(a5), d0
    bne.opt  AttractFinalPlayer2Portrait_Initialize_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x300|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x158, recScreenX(a5)
    move.w  #0xe8, recScreenY(a5)
    move.l  #SharedSelectionAttractP2_ConfirmActiveAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractFinalPlayer2Portrait_Initialize_Return:
    rts

/*
 * Object-table offset $064C.  Seven records, all created in one loop.
 */
/* @input A5.l writable pool record; role 0..18 stride four; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
AttractCastSprite_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  AttractCastSprite_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
AttractCastSprite_Dispatch_SelectorUnchanged:
    movea.l  AttractCastSprite_DispatchTable(pc, d0.w), a0
    jmp  (a0)

AttractCastSprite_DispatchTable:
    .4byte  AttractCastSprite_StaticPlacementA /* selector $00 */
    .4byte  AttractCastSprite_HorizontalPacer /* selector $04 */
    .4byte  AttractCastSprite_StaticPlacementB /* selector $08 */
    .4byte  AttractCastSprite_StaticPlacementC /* selector $0C */
    .4byte  AttractCastSprite_StaticPlacementD /* selector $10 */
    .4byte  AttractCastSprite_StaticPlacementE /* selector $14 */
    .4byte  AttractCastSprite_StaticPlacementF /* selector $18 */

/*
 * The attract demo creates seven $064C records in one loop over the selector
 * table at $01D684, so these seven selectors are the seven pieces of that
 * scene.  Six of them are pure placement; only selector $04 moves.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_StaticPlacementA:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_StaticPlacementA_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x16c, recScreenX(a5)
    move.w  #0xec, recScreenY(a5)
    move.l  #AttractFinalSceneCast_StaticPlacementAAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_StaticPlacementA_Return:
    rts

/*
 * Signed integer X >=1AC turns left at -2 pixels/frame; X <=170 turns
 * right at +2. Interior positions retain velocity and facing. Initial velocity
 * is +1. Bit 3 of the attribute HIGH byte is VDP horizontal flip (word bit 11).
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; boundary velocity/facing updates.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_HorizontalPacer:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_HorizontalPacer_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x1a0, recScreenX(a5)
    move.w  #0xec, recScreenY(a5)
    move.l  #AttractFinalSceneCast_HorizontalPacerAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #0x10000, recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_HorizontalPacer_Update:
    cmpi.w  #0x1ac, recScreenX(a5)
    bge.opt  AttractCastSprite_HorizontalPacer_TurnLeft
    cmpi.w  #0x170, recScreenX(a5)
    bgt.opt  AttractCastSprite_HorizontalPacer_Return
    move.l  #0x20000, recMotionX(a5)
    bclr  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    rts
AttractCastSprite_HorizontalPacer_TurnLeft:
    move.l  #-0x20000, recMotionX(a5)
    bset  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
AttractCastSprite_HorizontalPacer_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_StaticPlacementB:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_StaticPlacementB_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x1b0, recScreenX(a5)
    move.w  #0x128, recScreenY(a5)
    move.l  #AttractFinalSceneCast_StaticPlacementBAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_StaticPlacementB_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_StaticPlacementC:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_StaticPlacementC_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x160, recScreenX(a5)
    move.w  #0x128, recScreenY(a5)
    move.l  #AttractFinalSceneCast_SharedStaticPairAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_StaticPlacementC_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_StaticPlacementD:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_StaticPlacementD_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x150, recScreenX(a5)
    move.w  #0x120, recScreenY(a5)
    move.l  #AttractFinalSceneCast_SharedStaticPairAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_StaticPlacementD_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_StaticPlacementE:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_StaticPlacementE_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x100, recScreenX(a5)
    move.w  #0x130, recScreenY(a5)
    move.l  #AttractFinalSceneCast_StaticPlacementEAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_StaticPlacementE_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractCastSprite_StaticPlacementF:
    move.w  recState(a5), d0
    bne.opt  AttractCastSprite_StaticPlacementF_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x340|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0xb0, recScreenX(a5)
    move.w  #0x128, recScreenY(a5)
    move.l  #AttractFinalSceneCast_StaticPlacementFAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
AttractCastSprite_StaticPlacementF_Return:
    rts

/*
 * Object-table offset $05CC.  Three records at three heights.
 */
/* @input A5.l writable pool record; role 0/4/8; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
AttractFixedSilhouette_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  AttractFixedSilhouette_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
AttractFixedSilhouette_Dispatch_SelectorUnchanged:
    movea.l  AttractFixedSilhouette_DispatchTable(pc, d0.w), a0
    jmp  (a0)

AttractFixedSilhouette_DispatchTable:
    .4byte  AttractFixedSilhouette_Upper /* selector $00 */
    .4byte  AttractFixedSilhouette_Middle /* selector $04 */
    .4byte  AttractFixedSilhouette_Lower /* selector $08 */

/*
 * Three records, three heights, one shape each.  Flag word $CC00 leaves the
 * timing bit clear, so $8(a5) is read as a packed piece list directly and the
 * frame is fixed for the life of the record; the spawner's three selectors
 * $00/$04/$08 differ only in Y and in which of the three frames at
 * AttractFixedSilhouette_UpperMapping they point at.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time direct packed silhouette; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractFixedSilhouette_Upper:
    move.w  recState(a5), d0
    bne.opt  AttractFixedSilhouette_Upper_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_StaticPacked, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.b  #0xa0, recRenderPriorityBucket(a5)
    move.w  #0x130, recScreenX(a5)
    move.w  #0xa2, recScreenY(a5)
    move.l  #AttractFixedSilhouette_UpperMapping, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
AttractFixedSilhouette_Upper_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time direct packed silhouette; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractFixedSilhouette_Middle:
    move.w  recState(a5), d0
    bne.opt  AttractFixedSilhouette_Middle_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_StaticPacked, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.b  #0xa0, recRenderPriorityBucket(a5)
    move.w  #0x130, recScreenX(a5)
    move.w  #0xe2, recScreenY(a5)
    move.l  #AttractFixedSilhouette_MiddleMapping, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
AttractFixedSilhouette_Middle_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time direct packed silhouette; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
AttractFixedSilhouette_Lower:
    move.w  recState(a5), d0
    bne.opt  AttractFixedSilhouette_Lower_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_StaticPacked, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.b  #0xa0, recRenderPriorityBucket(a5)
    move.w  #0x130, recScreenX(a5)
    move.w  #0x122, recScreenY(a5)
    move.l  #AttractFixedSilhouette_LowerMapping, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    rts
AttractFixedSilhouette_Lower_Return:
    rts

/*
 * Packed piece lists with no timing stream in front of them, because flag word
 * $CC00 leaves the timing bit clear.  Selector $00 takes the two-piece list at
 * the start, selector $04 the single piece after it, selector $08 the four-piece
 * list that runs to the end.
 */
AttractFixedSilhouette_UpperMapping:
    PackedSpritePiece 0x2000, 0x0D00, 0, -80
    PackedSpritePiece 0xA000, 0x0D00, 0, -112
AttractFixedSilhouette_MiddleMapping:
    PackedSpritePiece 0xA000, 0x0D00, 0, -112
AttractFixedSilhouette_LowerMapping:
    PackedSpritePiece 0x2000, 0x0D00, 0, -16
    PackedSpritePiece 0x2000, 0x0D00, 0, -48
    PackedSpritePiece 0x2000, 0x0D00, 0, -80
    PackedSpritePiece 0xA000, 0x0D00, 0, -112

/*
 * Object-table offset $061C.  Installed in $FFFFA800 by the opening story.
 */
/* @input A5.l writable A800 base/cache extension; role 0; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
OpeningStoryTimedSprite_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  OpeningStoryTimedSprite_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
OpeningStoryTimedSprite_Dispatch_SelectorUnchanged:
    movea.l  OpeningStoryTimedSprite_DispatchTable(pc, d0.w), a0
    jmp  (a0)

OpeningStoryTimedSprite_DispatchTable:
    .4byte  OpeningStoryTimedSprite_CycleAnimation /* selector $00 */

/*
 * A800 cached animation: VRAM B000. Timer 200 -> 1FF on initialization;
 * post-decrement 180/100/80/0 selects Idle/Approach/Alternate/Rise and resets
 * only mapping time. Zero is not rearmed: next timer FFFF, a 16-bit wrap,
 * not a 200-call cycle. Cached frame/source extension is retained.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect Cached A800 setup and phase timer; swaps reset mapping time.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryTimedSprite_CycleAnimation:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryTimedSprite_CycleAnimation_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #VDP_TilePriority|(OpeningStoryTimedSprite_VramDestination/32), recTileAttributes(a5)
    move.w  #OpeningStoryTimedSprite_VramDestination, recCachedTileDestination(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0xb0, recScreenX(a5)
    move.w  #0xd8, recScreenY(a5)
    move.l  #SharedWordTimedSpriteMapping_Rise, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x200, attractStoryPhaseTimer(a5)
OpeningStoryTimedSprite_CycleAnimation_Update:
    subq.w  #0x1, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryTimedSprite_CycleAnimation_AtZero
    cmpi.w  #0x80, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryTimedSprite_CycleAnimation_At80
    cmpi.w  #0x100, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryTimedSprite_CycleAnimation_At100
    cmpi.w  #0x180, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryTimedSprite_CycleAnimation_At180
    rts
OpeningStoryTimedSprite_CycleAnimation_At180:
    move.l  #SharedWordTimedSpriteMapping_Idle, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
OpeningStoryTimedSprite_CycleAnimation_At100:
    move.l  #SharedWordTimedSpriteMapping_Approach, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
OpeningStoryTimedSprite_CycleAnimation_At80:
    move.l  #SharedWordTimedSpriteMapping_Alternate, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
OpeningStoryTimedSprite_CycleAnimation_AtZero:
    move.l  #SharedWordTimedSpriteMapping_Rise, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts

/*
 * Object-table offset $0620, the busiest of the ten: ten selectors covering the
 * whole cast of the opening story's first two scenes.
 */
/* @input A5.l writable pool record; role 0..24 stride four (10 unrooted); role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
OpeningStoryCastSprite_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  OpeningStoryCastSprite_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
OpeningStoryCastSprite_Dispatch_SelectorUnchanged:
    movea.l  OpeningStoryCastSprite_DispatchTable(pc, d0.w), a0
    jmp  (a0)

OpeningStoryCastSprite_DispatchTable:
    .4byte  OpeningStoryCastSprite_SuppliedTimedPlacement /* selector $00 */
    .4byte  OpeningStoryCastSprite_StaticPlacementA /* selector $04 */
    .4byte  OpeningStoryCastSprite_StaticPlacementB /* selector $08 */
    .4byte  OpeningStoryCastSprite_StaticPlacementC /* selector $0C */
    .4byte  OpeningStoryCastSprite_StaticPlacementD /* selector $10 */
    .4byte  OpeningStoryCastSprite_StaticPlacementE /* selector $14 */
    .4byte  OpeningStoryCastSprite_StaticPlacementF /* selector $18 */
    .4byte  OpeningStoryCastSprite_StaticPlacementG /* selector $1C */
    .4byte  OpeningStoryCastSprite_StaticPlacementH /* selector $20 */
    .4byte  OpeningStoryCastSprite_ScrollingBackdrop /* selector $24 */

/*
 * Role 0 keeps the constructor-supplied mapping and full Q16.16 coordinates.
 * Timer 200 -> 1FF immediately; post-decrement 40/0 replaces the stream and
 * resets mapping time. Timer then wraps without reload.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time supplied-art setup; phase timer and stream replacement.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_SuppliedTimedPlacement:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_SuppliedTimedPlacement_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x300|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x200, attractStoryPhaseTimer(a5)
OpeningStoryCastSprite_SuppliedTimedPlacement_Update:
    subq.w  #0x1, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryCastSprite_SuppliedTimedPlacement_AtZero
    cmpi.w  #0x40, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryCastSprite_SuppliedTimedPlacement_At40
    rts
OpeningStoryCastSprite_SuppliedTimedPlacement_AtZero:
    move.l  #PackedSpriteAnimation_PackedBankA_57, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
OpeningStoryCastSprite_SuppliedTimedPlacement_At40:
    move.l  #PackedSpriteAnimation_PackedBankA_58, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementA:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementA_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TilePriority, recTileAttributes(a5)
    move.b  #0x0, recRenderPriorityBucket(a5)
    move.w  #0x100, recScreenX(a5)
    move.w  #0x118, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_48, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementA_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementB:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementB_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0x180, recScreenX(a5)
    move.w  #0xb8, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_59, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementB_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementC:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementC_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0x198, recScreenX(a5)
    move.w  #0xf0, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_48, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementC_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementD:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementD_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0x1b0, recScreenX(a5)
    move.w  #0xf0, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_48, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementD_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementE:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementE_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0xc8, recScreenX(a5)
    move.w  #0x120, recScreenY(a5)
    move.l  #PackedSpriteAnimation_AttractAndStorySceneObjects_01, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementE_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementF:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementF_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0xe8, recScreenX(a5)
    move.w  #0x120, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_68, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementF_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementG:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementG_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0xcc, recScreenX(a5)
    move.w  #0xc8, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_64, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementG_Return:
    rts
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time cast placement; nonzero phase changes no RAM.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_StaticPlacementH:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_StaticPlacementH_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x480|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x40, recRenderPriorityBucket(a5)
    move.w  #0xf0, recScreenX(a5)
    move.w  #0xe8, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_66, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_StaticPlacementH_Return:
    rts

/*
 * Role 24 keeps supplied coordinates, moves left at -1.25 pixels/frame.
 * Signed integer X <=60 adds 180 exactly once; fractions are retained. This
 * is a local wrap, not arbitrary-input normalization. Three records are rooted.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time backdrop setup; optional integer X wrap.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryCastSprite_ScrollingBackdrop:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryCastSprite_ScrollingBackdrop_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x300|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_44, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #-0x14000, recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryCastSprite_ScrollingBackdrop_Update:
    cmpi.w  #0x60, recScreenX(a5)
    bgt.opt  OpeningStoryCastSprite_ScrollingBackdrop_Return
    addi.w  #0x180, recScreenX(a5)
OpeningStoryCastSprite_ScrollingBackdrop_Return:
    rts

/*
 * Two creator parents at D1C0/D280 reserve their adjacent D220/D2E0 children.
 * No allocator, occupancy check or child-pointer validation is performed.
 */
/* @input A5.l writable two reserved adjacent records; role 0; valid stored child handle; role offset unchecked
 * @trash D0 D1 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
OpeningStoryBouncingPair_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  OpeningStoryBouncingPair_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
OpeningStoryBouncingPair_Dispatch_SelectorUnchanged:
    movea.l  OpeningStoryBouncingPair_DispatchTable(pc, d0.w), a0
    jmp  (a0)

OpeningStoryBouncingPair_DispatchTable:
    .4byte  OpeningStoryBouncingPair_Update /* selector $00 */

/*
 * Phase zero stamps only the adjacent child's type/state/role and saves its
 * sign-extended word handle; cache and all other child fields survive. Parent
 * keeps supplied art/coordinates. Signed integer X >=1E0 subtracts 180 once.
 * Every call selects +/-0.25 Y velocity and writes child integer X-4/Y-16,
 * retaining both records' fractions. Ascending pool order initializes/updates
 * the child later in this same object pass. Scene reset clears both slots.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0 D1 A0
 * @effect Parent setup/counter/velocity/wrap; adjacent child stamp/coordinates.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryBouncingPair_Update:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryBouncingPair_UpdateFrame
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.b  #0xe0, recRenderPriorityBucket(a5)
    clr.w  recWordMappingTimer(a5)
    move.l  #0x20000, recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  attractStoryOscillationCounter(a5)
    lea.l  ObjectRecordSize(a5), a0
    move.w  a0, attractStoryChildRecordPointer(a5)
    move.w  #ObjectSelector_OpeningStoryBouncingPairChild, recType(a0)
    clr.w  recState(a0)
    move.w  #0x0, attractStoryObjectSelector(a0)
OpeningStoryBouncingPair_UpdateFrame:
    cmpi.w  #0x1e0, recScreenX(a5)
    blt.opt  OpeningStoryBouncingPair_UpdateChildPosition
    subi.w  #0x180, recScreenX(a5)
OpeningStoryBouncingPair_UpdateChildPosition:
    bsr.opt  OpeningStoryBouncingPair_UpdateVerticalVelocity
    movea.w  attractStoryChildRecordPointer(a5), a0
    move.w  recScreenX(a5), d0
    move.w  recScreenY(a5), d1
    addi.w  #0xfffc, d0
    addi.w  #0xfff0, d1
    move.w  d0, recScreenX(a0)
    move.w  d1, recScreenY(a0)
    rts

/*
 * Increment the word counter BEFORE testing bit 4. Initialized sequence is
 * positive phases 1..15, negative 16..31, positive 0 at the next wrap.
 * @input A5.l parent; attractStoryOscillationCounter.w
 * @trash D0 D1
 * @effect Counter +=1 modulo 65536; motion Y = +/-00004000. No position write.
 */
OpeningStoryBouncingPair_UpdateVerticalVelocity:
    move.l  #0x4000, d1
    move.w  attractStoryOscillationCounter(a5), d0
    addq.w  #0x1, d0
    move.w  d0, attractStoryOscillationCounter(a5)
    btst  #0x4, d0
    bne.opt  OpeningStoryBouncingPair_UpdateVerticalVelocity_Rising
    move.l  d1, recMotionY(a5)
    rts
OpeningStoryBouncingPair_UpdateVerticalVelocity_Rising:
    neg.l  d1
    move.l  d1, recMotionY(a5)
    rts

/*
 * Object-table offset $0628.  Only $0624 ever creates one.
 */
/* @input A5.l writable reserved child; role 0; parent-supplied coordinates; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
OpeningStoryBouncingPairChild_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  OpeningStoryBouncingPairChild_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
OpeningStoryBouncingPairChild_Dispatch_SelectorUnchanged:
    movea.l  OpeningStoryBouncingPairChild_DispatchTable(pc, d0.w), a0
    jmp  (a0)

OpeningStoryBouncingPairChild_DispatchTable:
    .4byte  OpeningStoryBouncingPairChild_Initialize /* selector $00 */

/*
 * The child $0624 creates.  Placement only - it never writes its own
 * coordinates, because the parent writes them every frame.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time child setup; parent-owned coordinates retained.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryBouncingPairChild_Initialize:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryBouncingPairChild_Initialize_Return
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_CameraTimedPacked, recRenderState(a5)
    move.w  #0x6d6, recTileAttributes(a5)
    move.b  #0xe0, recRenderPriorityBucket(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_69, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
OpeningStoryBouncingPairChild_Initialize_Return:
    rts

/*
 * Object-table offset $05C8.  One record, in the opening story's third scene.
 */
/* @input A5.l writable pool record; role 0; role offset unchecked
 * @trash D0 A0
 * @effect Role/cache mismatch updates cache and clears phase only, then tail
 * dispatches. Selected body owns record/CCR effects; A5/A6 and SP preserved. */
OpeningStoryPlayer1Portrait_Dispatch:
    move.w  attractStoryObjectSelector(a5), d0
    cmp.w  attractStoryObjectSelectorCache(a5), d0
    beq.opt  OpeningStoryPlayer1Portrait_Dispatch_SelectorUnchanged
    move.w  d0, attractStoryObjectSelectorCache(a5)
    clr.w  recState(a5)
OpeningStoryPlayer1Portrait_Dispatch_SelectorUnchanged:
    movea.l  OpeningStoryPlayer1Portrait_DispatchTable(pc, d0.w), a0
    jmp  (a0)

OpeningStoryPlayer1Portrait_DispatchTable:
    .4byte  OpeningStoryPlayer1Portrait_CycleAnimation /* selector $00 */

/*
 * The player-one counterpart of $05C4, with handler-controlled stream changes:
 * its $240-frame counter switches from the DefaultDisplayMapping to the
 * TextGatedDisplayMapping at $C0 and to the AnimatedDisplayMapping at zero.
 * Those three addresses are the selection screen's own player-one mappings,
 * reused here whole.
 */
/* @input A5.l role record; zero phase initializes, nonzero updates
 * @trash D0
 * @effect One-time portrait setup; phase timer and stream replacement.
 * Integer placements preserve fractions; other unwritten fields survive. */
OpeningStoryPlayer1Portrait_CycleAnimation:
    move.w  recState(a5), d0
    bne.opt  OpeningStoryPlayer1Portrait_CycleAnimation_Update
    move.w  #AttractStoryPhase_Active, recState(a5)
    move.w  #AttractStoryRender_TimedPacked, recRenderState(a5)
    move.w  #0x68C|VDP_TilePriority|VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    move.w  #0x128, recScreenX(a5)
    move.w  #0x114, recScreenY(a5)
    move.l  #SharedSelectionStoryP1_DefaultAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x240, attractStoryPhaseTimer(a5)
OpeningStoryPlayer1Portrait_CycleAnimation_Update:
    subq.w  #0x1, attractStoryPhaseTimer(a5)
    beq.opt  OpeningStoryPlayer1Portrait_CycleAnimation_Finish
    cmpi.w  #0xc0, attractStoryPhaseTimer(a5)
    bne.opt  OpeningStoryPlayer1Portrait_CycleAnimation_Return
    move.l  #SharedSelectionStoryP1_TextGatedAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
    rts
OpeningStoryPlayer1Portrait_CycleAnimation_Finish:
    move.l  #SharedSelectionStoryP1_CompletionHoldAnimation, recMappingFrame(a5)
    clr.w  recWordMappingTimer(a5)
OpeningStoryPlayer1Portrait_CycleAnimation_Return:
    rts
