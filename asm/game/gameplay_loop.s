/* MODULE OWNERSHIP */
/* @module gameplay_loop $01F566 $01FBEE */
/* @region m68k_code gameplay_frame_handler $01F566 $01F65E */
/* @region m68k_code gameplay_reset_active_record_list $01F65E $01F66E */
/* @region m68k_code gameplay_finalize_active_record_list $01F66E $01F686 */
/* @region m68k_code gameplay_append_paused_text $01F686 $01F6DE */
/* @region structured_data gameplay_paused_tile_words $01F6DE $01F6EA */
/* @region structured_data gameplay_paused_x_positions $01F6EA $01F6F6 */
/* @region m68k_code gameplay_apply_record_motion $01F6F6 $01F862 */
/* @region m68k_code gameplay_apply_clamped_player_motion $01F862 $01F8C0 */
/* @region m68k_code gameplay_apply_platform_camera_motion $01F8C0 $01F8EA */
/* @region m68k_code gameplay_frame_hook_noop $01F8EA $01F8EC */
/* @region m68k_code gameplay_toggle_paused_register7_sweep $01F8EC $01F914 */
/* @region m68k_code gameplay_update_alternating_screen_offsets $01F914 $01F95E */
/* @region m68k_code gameplay_debug_upload_selected_ram_tiles $01F95E $01F9B4 */
/* @region m68k_code gameplay_debug_adjust_ram_tile_page $01F9B4 $01F9DC */
/* @region m68k_code gameplay_debug_adjust_tile_destination $01F9DC $01FA28 */
/* @region m68k_code gameplay_debug_controller_overrides $01FA28 $01FA92 */
/* @region m68k_code gameplay_debug_append_markers $01FA92 $01FA9E */
/* @region structured_data gameplay_debug_marker_records $01FA9E $01FAB0 */
/* @region m68k_code gameplay_debug_clone_player_record $01FAB0 $01FAE6 */
/* @region m68k_code game_over_load_and_draw_text $01FAE6 $01FBEE */
/* @external AuxiliaryRecordPools_Update $018BE6 */
/* @external SharedGlyph_A $0D3F1C */
/* @external SharedGlyph_E $0D4124 */
/* @external SharedGlyph_G $0D4228 */
/* @external SharedGlyph_M $0D4534 */
/* @external SharedGlyph_O $0D4638 */
/* @external SharedGlyph_R $0D47BE */
/* @external SharedGlyph_V $0D49C6 */
/* @external Gameplay_FrameStep $038882 */
/* @external HInt_BackdropColorSweepIfRequested $0013A0 */
/* @external ObjectCollision_RunFrame $00B188 */
/* @external PlayerHud_UpdatePlayers $00A82A */
/* @external Rank_UpdateFromSetting $0295D0 */
/* @external SceneScroll_IntegrateCoordinates $00A630 */
/* @external SceneScroll_UpdateBuffersAndStreamEdges $00A37A */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* @external SpriteRenderer_BeginFrame $001E6E */
/* @external SpriteRenderer_BuildFrame $001C32 */
/* @external StageRuntime_UpdateSelectedStage $00391C */
/* @external ObjectRecordPools_UpdateAndBuildActiveList $01ABC8 */
/* @external PlayerRecordScheduler_UpdateBothPlayers $00F0E2 */
/* @external VdpDmaQueue_Append4x4BlockWithShadow $001AB8 */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* END MODULE OWNERSHIP */
/*
 * Main gameplay frame pipeline and its local support. Dispatcher slot 14
 * updates the scene, players, collisions, objects, sprites and HUD; the
 * following helpers finalize record lists, apply motion, handle pause/debug
 * display paths, and render the GAME OVER message.
 */

    .section .rom.gameplay_loop,"ax",@progbits

    .global Gameplay_RunFrame
    .global Gameplay_ResetActiveRecordList
    .global Gameplay_FinalizeActiveRecordList
    .global Gameplay_ApplyRecordMotion
    .global Gameplay_UpdateAlternatingScreenOffsets

    .extern AuxiliaryRecordPools_Update
    .extern SharedGlyph_A
    .extern SharedGlyph_E
    .extern SharedGlyph_G
    .extern SharedGlyph_M
    .extern SharedGlyph_O
    .extern SharedGlyph_R
    .extern SharedGlyph_V
    .extern Gameplay_FrameStep
    .extern HInt_BackdropColorSweepIfRequested
    .extern ObjectCollision_RunFrame
    .extern PlayerHud_UpdatePlayers
    .extern Rank_UpdateFromSetting
    .extern SceneScroll_IntegrateCoordinates
    .extern SceneScroll_UpdateBuffersAndStreamEdges
    .extern SoundCommandQueue_Enqueue
    .extern SpriteRenderer_AppendRawEntries
    .extern SpriteRenderer_BeginFrame
    .extern SpriteRenderer_BuildFrame
    .extern StageRuntime_UpdateSelectedStage
    .extern ObjectRecordPools_UpdateAndBuildActiveList
    .extern PlayerRecordScheduler_UpdateBothPlayers
    .extern VdpDmaQueue_Append4x4BlockWithShadow
    .extern VdpDmaQueue_AppendLengthPrefixedTransfer

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/frontend.inc"
    .include "../gnu/hardware/input.inc"
    .include "../gnu/sprite_formats.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/collision_fields.inc"
    .include "../gnu/sound/sound_control.inc"
    .include "../gnu/system/vblank_tasks.inc"

    /* Phase-local raw SAT rows; pause and legacy text overwrite this scratch. */
    .equ GameplayRawSatScratch, SceneFrameScratchA100

    /* Unrooted RAM-tile viewer tuple. No initialization/root caller is known.
     * Keep this local view separate from scene-frame scratch at A00A..A00E. */
    .equ GameplayDebug_OriginX, -0x5FF6
    .equ GameplayDebug_OriginY, -0x5FF4
    .equ GameplayDebug_TileOffset, -0x5FF2
    .equ HIntBackdropSweep_EnableMask, 0x80

/*
 * @input Loaded scene/player/HUD state, selected-stage and banner protocols,
 *        previous active list and initialized renderer/DMA storage
 * @trash D0-D7 A0-A6
 * @effect Step nonzero runs the full pipeline. With step zero, clear request
 *         bit 7 takes priority over empty active mask; delay nonzero decrements
 *         and still runs this frame. Delay zero/no players arms fade-out when
 *         level zero, otherwise commits StageComplete/GameOver and returns
 *         before the pipeline. GameOver also queues $F6.
 * @note Exact zero tests, not signed delay/level thresholds. Bit 7 of runtime
 *       control suppresses stage-clear processing, selected frame work and the
 *       scene-frame increment, not the whole pipeline or the empty-mask exit
 *       when no clear request is present. Bit 6 alone is no pause.
 *       Callees own RAM, queues, VDP/Z80 and SR effects. No returned flag result;
 *       all-GP trash is conservative and transitive indirect bounds incomplete.
 */
Gameplay_RunFrame:
    tst.w  PaletteTransitionStep.w
    bne.opt  Gameplay_RunPipeline
    tst.b  StageClearRequestFlags.w
    bpl.opt  Gameplay_CheckInactivePlayers
    tst.b  RuntimeControlFlags.w
    bmi.opt  Gameplay_RunPipeline
    move.w  StageClearTransitionDelay.w, d0
    beq.opt  Gameplay_BeginTransition
    subq.w  #0x1, d0
    move.w  d0, StageClearTransitionDelay.w
    bra.opt  Gameplay_RunPipeline

/*
 * A stage-clear request is a two-pass exit: after the selected delay reaches
 * zero, the first pass arms the palette transition and runtime latch; a later
 * pass sees PaletteTransitionLevel nonzero and commits GameState_StageComplete.
 */
Gameplay_BeginTransition:
    tst.w  PaletteTransitionLevel.w
    bne.w  Gameplay_CommitStageCompletion
    move.w  #GameplayFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    bset  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    bra.opt  Gameplay_RunPipeline

Gameplay_CheckInactivePlayers:
    tst.b  ActivePlayerMask.w
    bne.opt  Gameplay_RunPipeline
    tst.w  PaletteTransitionLevel.w
    bne.w  Gameplay_CommitGameOver
    move.w  #GameplayFadeOutStep, PaletteTransitionStep.w
    clr.w  PaletteTransitionLevel.w
    bset  #VBlankControl_EnabledBit, RuntimeControlFlags.w

/*
 * With no stage-clear request, an empty ActivePlayerMask follows the same
 * transition arm; with step zero and any nonzero level, it commits GameOver.
 * A nonempty full mask byte returns to the normal pipeline, even when neither
 * low player bit is set. Fade-in/out frames with nonzero step skip these tests.
 */
Gameplay_RunPipeline:
    .if GH_PRACTICE
    jsr  Practice_GameplayFrame.l
    .endif
    .if GH_OPTIMIZE == 0
    bsr.w  Gameplay_FrameHook_NoOp
    .endif
    bsr.w  Gameplay_ApplyRecordMotion
    jsr  SceneScroll_IntegrateCoordinates.l
    jsr  ObjectCollision_RunFrame.l
    jsr  SpriteRenderer_BeginFrame.l
    bsr.w  Gameplay_AppendPausedText
    bsr.opt  Gameplay_ResetActiveRecordList
    jsr  PlayerRecordScheduler_UpdateBothPlayers.l
    jsr  AuxiliaryRecordPools_Update.l
    jsr  StageRuntime_UpdateSelectedStage.l
    jsr  Gameplay_FrameStep.l
    jsr  Rank_UpdateFromSetting.l
    jsr  ObjectRecordPools_UpdateAndBuildActiveList.l
    bsr.opt  Gameplay_FinalizeActiveRecordList
    jsr  PlayerHud_UpdatePlayers.l
    bsr.w  Gameplay_UpdateAlternatingScreenOffsets
    jsr  SpriteRenderer_BuildFrame.l
    jsr  SceneScroll_UpdateBuffersAndStreamEdges.l
    tst.b  RuntimeControlFlags.w
    bmi.opt  Gameplay_FinishFrame
    addq.w  #0x1, SceneFrameCounter.w

Gameplay_FinishFrame:
    jmp  HInt_BackdropColorSweepIfRequested.l

Gameplay_CommitStageCompletion:
    .if GH_PRACTICE
    jmp  Practice_CommitStageCompletion.l
    .else
    move.w  #GameState_StageComplete, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    rts
    .endif

Gameplay_CommitGameOver:
    move.w  #GameState_GameOver, GameStateTableOffset.w
    clr.w  GameStateSubstate.w
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l

/*
 * Motion consumes the PREVIOUS active list before reset/update rebuilds it.
 * Fixed players clamp applied velocities; other records use stored velocities.
 * The renderer-owned high control byte also enables X/Y and camera motion.
 */

/*
 * Object updates append 16-bit record addresses starting at ActiveRecordList.
 * Preserve the old list while the signed global control byte is negative.
 * @preserve D0-D7 A0-A6
 * @effect Reset list cursor only when runtime control bit 7 is clear
 * @note Upper SR and X retained; NZVC=8 from either the negative control
 *       byte or the negative short-word list address stored by the enabled path.
 */
Gameplay_ResetActiveRecordList:
    tst.b  RuntimeControlFlags.w
    bmi.opt  Gameplay_ResetActiveRecordList.return
    move.w  #ActiveRecordList, ActiveRecordListCursor.w
Gameplay_ResetActiveRecordList.return:
    rts

/*
 * Turn the final word cursor into the number of addresses in the list.
 * @input ActiveRecordListCursor word; no alignment or capacity guard
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect Publish ((cursor - list base) mod 65536) >> 1 as count, unless
 *         runtime control bit 7 is set, in which case all GP/RAM are retained
 * @note Upper D0 and SR retained. Enabled NZVC from count, X from difference
 *       bit 0; disabled NZVC=8 and X retained. Odd/wrapped cursors are unchecked.
 */
Gameplay_FinalizeActiveRecordList:
    tst.b  RuntimeControlFlags.w
    bmi.opt  Gameplay_FinalizeActiveRecordList.return
    move.w  ActiveRecordListCursor.w, d0
    subi.w  #ActiveRecordList, d0
    lsr.w  #0x1, d0
    move.w  d0, ActiveRecordCount.w
Gameplay_FinalizeActiveRecordList.return:
    rts

/*
 * @input Runtime control, controller held bytes, state-frame bit 4; initialized
 *        raw-SAT appender state and writable A100 scratch through +$31
 * @trash D0 D1 D2 D4 A0-A4
 * @preserve D3 D5-D7 A5-A6
 * @effect Append six resident-font PAUSED rows only for control bits 7 AND 6,
 *         neither controller holding A, and state-frame bit 4 set.
 * @note Not scene-frame timing. Scratch writes precede capacity testing; a full
 *       SAT still gets all six scratch rows and sentinel. No queue/port write;
 *       upper SR retained, CCR/X path dependent. Runtime bit 6 alone draws none.
 */
Gameplay_AppendPausedText:
    move.b  RuntimeControlFlags.w, d0
    bpl.opt  Gameplay_AppendPausedText.return
    btst  #VBlankControl_EnabledBit, d0
    beq.opt  Gameplay_AppendPausedText.return
    move.b  Controller1_Held.w, d0
    or.b  Controller2_Held.w, d0
    andi.b  #PadButton_AMask, d0
    bne.opt  Gameplay_AppendPausedText.return
    btst  #GameStateFrame_16FrameToggleBit, GameStateFrameCounter_LowByte.w
    bne.opt  Gameplay_AppendPausedText.build
Gameplay_AppendPausedText.return:
    rts

Gameplay_AppendPausedText.build:
    lea.l  GameplayRawSatScratch.w, a0
    movea.w  a0, a1
    move.l  #0x01480000, d2
    clr.w  d0
    move.w  #0x5, d1
Gameplay_AppendPausedText.loop:
    move.l  d2, (a1)+
    move.w  Gameplay_PausedTileWords(pc, d0.w), (a1)+
    move.w  Gameplay_PausedXPositions(pc, d0.w), (a1)+
    addq.w  #0x2, d0
    dbra  d1, Gameplay_AppendPausedText.loop
    move.w  #SpriteSat_End, (a1)
    jmp  SpriteRenderer_AppendRawEntries.l

Gameplay_PausedTileWords:
/* Six 8x8 tile attributes from the startup/title font at VRAM $F680.
 * Parallel X words, not a DMA stream; source: SharedTextFontTiles_VRAMF680. */
    .2byte  0x87CE /* P */
    .2byte  0x87BF /* A */
    .2byte  0x87D3 /* U */
    .2byte  0x87D1 /* S */
    .2byte  0x87C3 /* E */
    .2byte  0x87C2 /* D */

Gameplay_PausedXPositions:
    .2byte  0x0178,0x0180,0x0188,0x0190,0x0198,0x01A0

/*
 * @input Previous active-list count/pointers; fixed records; positive signed
 *        16.16 player clamps and camera steps; record motion/control flags
 * @trash D0-D7 A4 A5
 * @preserve A0-A3 A6
 * @effect Integrate enabled record velocities; fixed players use clamps and
 *         reset contact fields. Integer camera displacement enables linked
 *         compensation; player collision-policy bit 0 suppresses it once.
 * @note Runtime bit 7 returns before all motion writes. List/count/pointers
 *       unchecked; clamped applied velocity does not replace stored velocity.
 *       Render-state byte zero skips a record, not ActivePlayerMask. Contact
 *       fields clear only for active fixed players. Collision-policy bit 0 is
 *       consumed only on the integer-camera-delta path, even if control bit 0
 *       is clear. Duplicate list pointers repeat integration without player
 *       clamps/contact reset. Upper SR retained, CCR/X path dependent; no ports.
 * @note not inputs: D2 - BTST D5,D2 tests a render-state bit below 8 of the byte just loaded
 */
Gameplay_ApplyRecordMotion:
    tst.b  RuntimeControlFlags.w
    bpl.opt  Gameplay_ApplyRecordMotion.active
    rts

Gameplay_ApplyRecordMotion.active:
/*
 * Derive the integer camera displacement produced by adding the current
 * 16.16 camera step to each scene-camera coordinate.
 */
    move.l  SceneCamera_PlaneA_X.w, d0
    add.l  SceneCamera_PlaneA_VelocityX.w, d0
    swap  d0
    sub.w  SceneCamera_PlaneA_X.w, d0
    move.l  SceneCamera_PlaneA_Y.w, d1
    add.l  SceneCamera_PlaneA_VelocityY.w, d1
    swap  d1
    sub.w  SceneCamera_PlaneA_Y.w, d1
    bne.opt  Gameplay_ApplyRecordMotion.camera_moved
    tst.w  d0
    beq.w  Gameplay_ApplyRecordMotion.no_camera_delta

Gameplay_ApplyRecordMotion.camera_moved:
    .if GH_OPTIMIZE
    moveq  #RecControl_ApplyMotionXBit, d5
    moveq  #RecControl_ApplyMotionYBit, d6
    moveq  #RecControl_CameraLinkedBit, d7
    .else
    move.b  #RecControl_ApplyMotionXBit, d5
    move.b  #RecControl_ApplyMotionYBit, d6
    move.b  #RecControl_CameraLinkedBit, d7
    .endif

/*
 * Fixed P1/P2 records receive clamped velocity plus optional linked
 * platform/camera compensation.
 */
    lea.l  Player1Record.w, a5
    move.b  recRenderState(a5), d2
    beq.opt  Gameplay_ApplyRecordMotion.player2
    bsr.w  Gameplay_ApplyClampedPlayerMotion
    bsr.w  Gameplay_ApplyPlatformCameraMotion
Gameplay_ApplyRecordMotion.player2:
    lea.l  Player2Record.w, a5
    move.b  recRenderState(a5), d2
    beq.opt  Gameplay_ApplyRecordMotion.auxiliary
    bsr.w  Gameplay_ApplyClampedPlayerMotion
    bsr.w  Gameplay_ApplyPlatformCameraMotion

/*
 * The fixed auxiliary record and general active-record list use their
 * stored velocities directly.
 */
Gameplay_ApplyRecordMotion.auxiliary:
    lea.l  AuxiliaryObjectRecord.w, a5
    move.b  recRenderState(a5), d2
    beq.opt  Gameplay_ApplyRecordMotion.list
    btst  d5, d2
    beq.opt  Gameplay_ApplyRecordMotion.aux_y
    move.l  recMotionX(a5), d3
    add.l  d3, recScreenX(a5)
Gameplay_ApplyRecordMotion.aux_y:
    btst  d6, d2
    beq.opt  Gameplay_ApplyRecordMotion.aux_camera
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)
Gameplay_ApplyRecordMotion.aux_camera:
    btst  d7, d2
    beq.opt  Gameplay_ApplyRecordMotion.list
    sub.w  d0, recScreenX(a5)
    sub.w  d1, recScreenY(a5)

Gameplay_ApplyRecordMotion.list:
    move.w  ActiveRecordCount.w, d4
    beq.opt  Gameplay_ApplyRecordMotion.return
    subq.w  #0x1, d4
    lea.l  ActiveRecordList.w, a4
    .if GH_OPTIMIZE
    tst.w  d1
    bne.s  Gameplay_ApplyRecordMotion.xy_setup

/*
 * Horizontal-only camera scroll (CameraDeltaY == 0): pre-fold -CameraDeltaX
 * into the high word of D1 and fast-path records with MotionX|MotionY|CameraLinked.
 */
    move.w  d0, d1
    neg.w  d1
    swap  d1
    clr.w  d1
    moveq  #(1<<RecControl_ApplyMotionXBit)|(1<<RecControl_ApplyMotionYBit)|(1<<RecControl_CameraLinkedBit), d7
Gameplay_ApplyRecordMotion.xonly_loop:
    .else
Gameplay_ApplyRecordMotion.list_loop:
    .endif
    movea.w  (a4)+, a5
    move.b  recRenderState(a5), d2
    .if GH_OPTIMIZE
    and.b  d7, d2
    beq.s  Gameplay_ApplyRecordMotion.xonly_next
    cmp.b  d7, d2
    bne.s  Gameplay_ApplyRecordMotion.xonly_slow
    move.l  recMotionX(a5), d3
    add.l  d1, d3
    add.l  d3, recScreenX(a5)
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)
Gameplay_ApplyRecordMotion.xonly_next:
    dbra  d4, Gameplay_ApplyRecordMotion.xonly_loop
Gameplay_ApplyRecordMotion.return:
    rts

Gameplay_ApplyRecordMotion.xonly_slow:
    .else
    beq.w  Gameplay_ApplyRecordMotion.list_next
    .endif
    btst  d5, d2
    .if GH_OPTIMIZE
    beq.s  Gameplay_ApplyRecordMotion.xonly_slow_y
    .else
    beq.w  Gameplay_ApplyRecordMotion.list_y
    .endif
    move.l  recMotionX(a5), d3
    add.l  d3, recScreenX(a5)
    .if GH_OPTIMIZE
Gameplay_ApplyRecordMotion.xonly_slow_y:
    .else
Gameplay_ApplyRecordMotion.list_y:
    .endif
    btst  d6, d2
    .if GH_OPTIMIZE
    beq.s  Gameplay_ApplyRecordMotion.xonly_slow_cam
    .else
    beq.w  Gameplay_ApplyRecordMotion.list_camera
    .endif
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)
    .if GH_OPTIMIZE
Gameplay_ApplyRecordMotion.xonly_slow_cam:
    lsr.b  #0x1, d2
    bcc.s  Gameplay_ApplyRecordMotion.xonly_next
    sub.w  d0, recScreenX(a5)
    dbra  d4, Gameplay_ApplyRecordMotion.xonly_loop
    rts

/*
 * Full 2D camera scroll (CameraDeltaY != 0): pre-fold both -CameraDeltaX and
 * -CameraDeltaY into high words of D5/D6 for the common all-3-bits fast path.
 */
Gameplay_ApplyRecordMotion.xy_setup:
    move.w  d0, d5
    neg.w  d5
    swap  d5
    clr.w  d5
    move.w  d1, d6
    neg.w  d6
    swap  d6
    clr.w  d6
    moveq  #(1<<RecControl_ApplyMotionXBit)|(1<<RecControl_ApplyMotionYBit)|(1<<RecControl_CameraLinkedBit), d7
Gameplay_ApplyRecordMotion.xy_loop:
    movea.w  (a4)+, a5
    move.b  recRenderState(a5), d2
    and.b  d7, d2
    beq.s  Gameplay_ApplyRecordMotion.xy_next
    cmp.b  d7, d2
    bne.s  Gameplay_ApplyRecordMotion.xy_slow
    move.l  recMotionX(a5), d3
    add.l  d5, d3
    add.l  d3, recScreenX(a5)
    move.l  recMotionY(a5), d3
    add.l  d6, d3
    add.l  d3, recScreenY(a5)
Gameplay_ApplyRecordMotion.xy_next:
    dbra  d4, Gameplay_ApplyRecordMotion.xy_loop
    rts

Gameplay_ApplyRecordMotion.xy_slow:
    btst  #RecControl_ApplyMotionXBit, d2
    beq.s  Gameplay_ApplyRecordMotion.xy_slow_y
    move.l  recMotionX(a5), d3
    add.l  d3, recScreenX(a5)
Gameplay_ApplyRecordMotion.xy_slow_y:
    btst  #RecControl_ApplyMotionYBit, d2
    beq.s  Gameplay_ApplyRecordMotion.xy_slow_cam
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)
Gameplay_ApplyRecordMotion.xy_slow_cam:
    lsr.b  #0x1, d2
    bcc.s  Gameplay_ApplyRecordMotion.xy_next
    .else
Gameplay_ApplyRecordMotion.list_camera:
    btst  d7, d2
    beq.w  Gameplay_ApplyRecordMotion.list_next
    .endif
    sub.w  d0, recScreenX(a5)
    sub.w  d1, recScreenY(a5)
    .if GH_OPTIMIZE
    dbra  d4, Gameplay_ApplyRecordMotion.xy_loop
    .else
Gameplay_ApplyRecordMotion.list_next:
    dbra  d4, Gameplay_ApplyRecordMotion.list_loop
Gameplay_ApplyRecordMotion.return:
    .endif
    rts

/*
 * When the camera has no integer displacement, omit only the linked
 * platform/camera adjustment; normal velocity still advances every record.
 */
Gameplay_ApplyRecordMotion.no_camera_delta:
    .if GH_OPTIMIZE
    moveq  #RecControl_ApplyMotionXBit, d5
    moveq  #RecControl_ApplyMotionYBit, d6
    .else
    move.b  #RecControl_ApplyMotionXBit, d5
    move.b  #RecControl_ApplyMotionYBit, d6
    .endif
    lea.l  Player1Record.w, a5
    move.b  recRenderState(a5), d2
    beq.opt  Gameplay_ApplyRecordMotion.no_delta_player2
    bsr.w  Gameplay_ApplyClampedPlayerMotion
Gameplay_ApplyRecordMotion.no_delta_player2:
    lea.l  Player2Record.w, a5
    move.b  recRenderState(a5), d2
    beq.opt  Gameplay_ApplyRecordMotion.no_delta_aux
    bsr.opt  Gameplay_ApplyClampedPlayerMotion
Gameplay_ApplyRecordMotion.no_delta_aux:
    lea.l  AuxiliaryObjectRecord.w, a5
    move.b  recRenderState(a5), d2
    beq.opt  Gameplay_ApplyRecordMotion.no_delta_list
    btst  d5, d2
    beq.opt  Gameplay_ApplyRecordMotion.no_delta_aux_y
    move.l  recMotionX(a5), d3
    add.l  d3, recScreenX(a5)
Gameplay_ApplyRecordMotion.no_delta_aux_y:
    btst  d6, d2
    beq.opt  Gameplay_ApplyRecordMotion.no_delta_list
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)

Gameplay_ApplyRecordMotion.no_delta_list:
    move.w  ActiveRecordCount.w, d4
    beq.opt  Gameplay_ApplyRecordMotion.no_delta_return
    subq.w  #0x1, d4
    lea.l  ActiveRecordList.w, a4
    .if GH_OPTIMIZE
    moveq  #(1<<RecControl_ApplyMotionXBit)|(1<<RecControl_ApplyMotionYBit), d7
    .endif
Gameplay_ApplyRecordMotion.no_delta_loop:
    movea.w  (a4)+, a5
    move.b  recRenderState(a5), d2
    .if GH_OPTIMIZE
    and.b  d7, d2
    beq.s  Gameplay_ApplyRecordMotion.no_delta_next
    cmp.b  d7, d2
    bne.s  Gameplay_ApplyRecordMotion.no_delta_slow
    .else
    beq.w  Gameplay_ApplyRecordMotion.no_delta_next
    btst  d5, d2
    beq.w  Gameplay_ApplyRecordMotion.no_delta_y
    .endif
    move.l  recMotionX(a5), d3
    add.l  d3, recScreenX(a5)
    .if GH_OPTIMIZE == 0
Gameplay_ApplyRecordMotion.no_delta_y:
    btst  d6, d2
    beq.w  Gameplay_ApplyRecordMotion.no_delta_next
    .endif
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)
Gameplay_ApplyRecordMotion.no_delta_next:
    dbra  d4, Gameplay_ApplyRecordMotion.no_delta_loop
Gameplay_ApplyRecordMotion.no_delta_return:
    .if GH_OPTIMIZE
    rts

Gameplay_ApplyRecordMotion.no_delta_slow:
    btst  d5, d2
    beq.s  Gameplay_ApplyRecordMotion.no_delta_only_y
    move.l  recMotionX(a5), d3
    add.l  d3, recScreenX(a5)
    dbra  d4, Gameplay_ApplyRecordMotion.no_delta_loop
    rts
Gameplay_ApplyRecordMotion.no_delta_only_y:
    move.l  recMotionY(a5), d3
    add.l  d3, recScreenY(a5)
    dbra  d4, Gameplay_ApplyRecordMotion.no_delta_loop
    .endif
    rts

/*
 * @input A5 fixed player; D2.b control, D5/D6 X/Y bit numbers; signed clamps
 * @trash D3 D4
 * @preserve D0-D2 D5-D7 A0-A6
 * @effect Clear solid-contact byte and horizontal/surface words even when both
 *         velocity bits are clear. Add clamped signed 16.16 deltas to positions.
 * @note Stored velocity retained. Inclusive +/- limits and longword wrap;
 *       upper SR retained, CCR/X path dependent, no queue/port write.
 */
Gameplay_ApplyClampedPlayerMotion:
    clr.b  recSolidContactFlags(a5)
    clr.w  playerHorizontalContactCode(a5)
    clr.w  playerSurfaceContact(a5)
    btst  d5, d2
    beq.opt  Gameplay_ApplyClampedPlayerMotion.check_y
    move.l  recMotionX(a5), d3
    move.l  PlayerVelocityClampX.w, d4
    cmp.l  d4, d3
    blt.opt  Gameplay_ApplyClampedPlayerMotion.check_negative_x
    move.l  d4, d3
    bra.opt  Gameplay_ApplyClampedPlayerMotion.apply_x
Gameplay_ApplyClampedPlayerMotion.check_negative_x:
    neg.l  d4
    cmp.l  d4, d3
    bgt.opt  Gameplay_ApplyClampedPlayerMotion.apply_x
    move.l  d4, d3
Gameplay_ApplyClampedPlayerMotion.apply_x:
    add.l  d3, recScreenX(a5)

Gameplay_ApplyClampedPlayerMotion.check_y:
    btst  d6, d2
    beq.opt  Gameplay_ApplyClampedPlayerMotion.return
    move.l  recMotionY(a5), d3
    move.l  PlayerVelocityClampY.w, d4
    cmp.l  d4, d3
    blt.opt  Gameplay_ApplyClampedPlayerMotion.check_negative_y
    move.l  d4, d3
    bra.opt  Gameplay_ApplyClampedPlayerMotion.apply_y
Gameplay_ApplyClampedPlayerMotion.check_negative_y:
    neg.l  d4
    cmp.l  d4, d3
    bgt.opt  Gameplay_ApplyClampedPlayerMotion.apply_y
    move.l  d4, d3
Gameplay_ApplyClampedPlayerMotion.apply_y:
    add.l  d3, recScreenY(a5)
Gameplay_ApplyClampedPlayerMotion.return:
    rts

/*
 * @input A5 fixed player; D2.b control, D7 camera-linked bit number;
 *        D0/D1.w integer camera displacement, linked 16.16 deltas
 * @trash D3
 * @preserve D0-D2 D4-D7 A0-A6
 * @effect Consume collision-policy bit 0; when previously clear and control
 *         camera-link set, add linked deltas then subtract INTEGER camera steps
 * @note Integer subtraction does not change fractions. Called only when some
 *       camera integer delta is nonzero. No clamp on linked deltas; upper SR
 *       retained, CCR/X path dependent, no queue/port write.
 */
Gameplay_ApplyPlatformCameraMotion:
    bclr  #CollisionPolicy_SkipLinkedCompensationBit, recCollisionPolicy(a5)
    bne.opt  Gameplay_ApplyPlatformCameraMotion.return
    btst  d7, d2
    beq.opt  Gameplay_ApplyPlatformCameraMotion.return
    move.l  playerLinkedMotionX(a5), d3
    add.l  d3, recScreenX(a5)
    sub.w  d0, recScreenX(a5)
    move.l  playerLinkedMotionY(a5), d3
    add.l  d3, recScreenY(a5)
    sub.w  d1, recScreenY(a5)
Gameplay_ApplyPlatformCameraMotion.return:
    rts

/* @preserve D0-D7 A0-A6
 * @note Empty pipeline hook; all RAM, SR/CCR and SP retained. */
Gameplay_FrameHook_NoOp:
    rts

/*
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect With runtime bits 7 AND 6 set, either controller's pressed C toggles
 *         bit 7 of the H-Int backdrop-sweep request; no direct hardware write.
 * @note No rooted caller. Other request bits and upper D0/SR retained; X
 *       unchanged, NZVC from final byte move/test or EOR with Z altered by BTST.
 */
Gameplay_TogglePausedRegister7Sweep:
    move.b  RuntimeControlFlags.w, d0
    bpl.opt  Gameplay_TogglePausedRegister7Sweep.return
    btst  #VBlankControl_EnabledBit, d0
    beq.opt  Gameplay_TogglePausedRegister7Sweep.return
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_CBit, d0
    beq.opt  Gameplay_TogglePausedRegister7Sweep.return
    eori.b  #HIntBackdropSweep_EnableMask, HIntBackdropSweepEnabled.w
Gameplay_TogglePausedRegister7Sweep.return:
    rts

/*
 * The X/Y countdown amplitudes produce quarter-scale signed offsets. Their
 * sign alternates on scene-frame bit 0, forming the shared background and
 * sprite shake used by stage and object effects.
 * @trash D0 D1 D2
 * @preserve D3-D7 A0-A6
 * @effect Nonzero countdowns decrement at word width, but offsets use the
 *         original words: ASR 2, or word NEG then ASR 2 when frame bit 0 is set
 * @note Runtime bit 7 retains GP/RAM and yields NZVC=8, X retained. Enabled
 *       upper register words/SR retained; NZVC from final Y offset, X from
 *       pre-shift Y bit 1. Negative amplitudes and NEG $8000 wrap are preserved.
 */
Gameplay_UpdateAlternatingScreenOffsets:
    tst.b  RuntimeControlFlags.w
    bmi.opt  Gameplay_UpdateAlternatingScreenOffsets.return
    move.w  ScreenShakeXCountdown.w, d0
    beq.opt  Gameplay_UpdateAlternatingScreenOffsets.y_countdown
    subq.w  #0x1, ScreenShakeXCountdown.w
Gameplay_UpdateAlternatingScreenOffsets.y_countdown:
    move.w  ScreenShakeYCountdown.w, d1
    beq.opt  Gameplay_UpdateAlternatingScreenOffsets.choose_sign
    subq.w  #0x1, ScreenShakeYCountdown.w
Gameplay_UpdateAlternatingScreenOffsets.choose_sign:
    move.w  SceneFrameCounter.w, d2
    lsr.w  #0x1, d2
    bcs.opt  Gameplay_UpdateAlternatingScreenOffsets.negative
    asr.w  #0x2, d0
    asr.w  #0x2, d1
    move.w  d0, ScreenShakeXOffset.w
    move.w  d1, ScreenShakeYOffset.w
    rts
Gameplay_UpdateAlternatingScreenOffsets.negative:
    neg.w  d0
    neg.w  d1
    asr.w  #0x2, d0
    asr.w  #0x2, d1
    move.w  d0, ScreenShakeXOffset.w
    move.w  d1, ScreenShakeYOffset.w
Gameplay_UpdateAlternatingScreenOffsets.return:
    rts

/*
 * Unrooted inspection helpers and legacy GAME OVER renderer. The viewer has a
 * closed local origin/tile tuple, but no initialization or production caller.
 * Scene-scratch overrides are not the mirrored camera velocity interface.
 * The final glyph consumer is identified by GAMEOVR uploads/GAMEOVER placement;
 * normal Game Over uses the separate Continue owner's renderer.
 */

/*
 * @input Negative runtime byte, held C on controller 2; local origin/tile tuple,
 *        readable selected source, plane-shadow state and room for 64 DMA bytes
 * @trash D0 D1 A0
 * @preserve D2-D7 A1-A6
 * @effect B-modified directions change tile offset, otherwise origin; enqueue
 *         four 8-byte rows at VRAM stride $80 and copy their plane-A RAM shadow.
 * @note Unrooted, no direct port/SR write or DMA flush. Source is $FFFF4000 plus
 *       SIGNED WORD (tileOffset<<5), not an unbounded unsigned tile index.
 *       Destination wraps masked origin bits into $C000..$CE78. Bypass preserves
 *       GP/RAM; enabled D0/A0=source, D1.w=destination; CCR/X path dependent.
 */
GameplayDebug_UploadSelectedRamTiles:
    tst.b  RuntimeControlFlags.w
    bpl.opt  GameplayDebug_UploadSelectedRamTiles_Return
    btst  #PadButton_CBit, Controller2_Held.w
    beq.opt  GameplayDebug_UploadSelectedRamTiles_Return
    bsr.opt  GameplayDebug_AdjustRamTilePage
    bsr.opt  GameplayDebug_AdjustTileDestination
    move.w  GameplayDebug_OriginX.w, d0
    move.w  GameplayDebug_OriginY.w, d1
    subi.w  #0x80, d0
    subi.w  #0x80, d1
    lsl.w  #0x4, d1
    andi.w  #0xE00, d1
    lsr.w  #0x2, d0
    andi.w  #0x78, d0
    add.w  d0, d1
    addi.w  #0xC000, d1
    move.w  GameplayDebug_TileOffset.w, d0
    lsl.w  #0x5, d0
    /* @numeric: Viewer reads arbitrary RAM tiles, not the metatile schema. */
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a0
    lea.l  (a0, d0.w), a0
    move.l  a0, d0
    jsr  VdpDmaQueue_Append4x4BlockWithShadow.l
GameplayDebug_UploadSelectedRamTiles_Return:
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect With controller-2 B held, pressed up increments the local tile word,
 *         then down decrements it. Both cancel the value, not necessarily CCR.
 * @note Unrooted; word wrap, no range check. Upper SR retained, CCR/X path
 *       dependent; no queue/port write.
 */
GameplayDebug_AdjustRamTilePage:
    btst  #PadButton_BBit, Controller2_Held.w
    beq.opt  GameplayDebug_AdjustRamTilePage_Return
    btst  #PadButton_UpBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_AdjustRamTilePage_CheckPrevious
    addq.w  #0x1, GameplayDebug_TileOffset.w
GameplayDebug_AdjustRamTilePage_CheckPrevious:
    btst  #PadButton_DownBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_AdjustRamTilePage_Return
    subq.w  #0x1, GameplayDebug_TileOffset.w
GameplayDebug_AdjustRamTilePage_Return:
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect Without held B, pressed up/down/left/right adjust the local origin
 *         by -/+ $20 in that order, at word width with no bounds check.
 * @note Unrooted. Upper SR retained, CCR/X path dependent; no queue/port writes.
 */
GameplayDebug_AdjustTileDestination:
    btst  #PadButton_BBit, Controller2_Held.w
    bne.opt  GameplayDebug_AdjustTileDestination_Return
    btst  #PadButton_UpBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_AdjustTileDestination_CheckDown
    subi.w  #0x20, GameplayDebug_OriginY.w
GameplayDebug_AdjustTileDestination_CheckDown:
    btst  #PadButton_DownBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_AdjustTileDestination_CheckLeft
    addi.w  #0x20, GameplayDebug_OriginY.w
GameplayDebug_AdjustTileDestination_CheckLeft:
    btst  #PadButton_LeftBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_AdjustTileDestination_CheckRight
    subi.w  #0x20, GameplayDebug_OriginX.w
GameplayDebug_AdjustTileDestination_CheckRight:
    btst  #PadButton_RightBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_AdjustTileDestination_Return
    addi.w  #0x20, GameplayDebug_OriginX.w
GameplayDebug_AdjustTileDestination_Return:
    rts

/*
 * @preserve D0-D7 A0-A6
 * @effect Clear A9D0/A9D4 longs, then set their high words to -/+1 for held
 *         directions (down/right win). Pressed A/B force A9C0/A980 words to 1.
 * @note Unrooted scene-scratch overlay, NOT mirrored camera velocity fields.
 *       No universal consumer/phase assigned to these reused addresses. Upper
 *       SR/X retained, NZVC from CLR/MOVE with final BTST Z; no ports/queues.
 */
GameplayDebug_ApplyControllerOverrides:
    /* @numeric: Unrooted scene-scratch overlay; stage-specific unions differ. */
    clr.l  (Player2Record+0x3D0).w
    clr.l  (Player2Record+0x3D4).w
    btst  #PadButton_UpBit, Controller2_Held.w
    beq.opt  GameplayDebug_Overrides_CheckDown
    move.w  #0xFFFF, (Player2Record+0x3D4).w
GameplayDebug_Overrides_CheckDown:
    btst  #PadButton_DownBit, Controller2_Held.w
    beq.opt  GameplayDebug_Overrides_CheckLeft
    move.w  #0x1, (Player2Record+0x3D4).w
GameplayDebug_Overrides_CheckLeft:
    btst  #PadButton_LeftBit, Controller2_Held.w
    beq.opt  GameplayDebug_Overrides_CheckRight
    move.w  #0xFFFF, (Player2Record+0x3D0).w
GameplayDebug_Overrides_CheckRight:
    btst  #PadButton_RightBit, Controller2_Held.w
    beq.opt  GameplayDebug_Overrides_CheckButtonC
    move.w  #0x1, (Player2Record+0x3D0).w
GameplayDebug_Overrides_CheckButtonC:
    btst  #PadButton_ABit, Controller2_Pressed.w
    beq.opt  GameplayDebug_Overrides_CheckButtonA
    move.w  #0x1, (Player2Record+0x3C0).w
GameplayDebug_Overrides_CheckButtonA:
    btst  #PadButton_BBit, Controller2_Pressed.w
    beq.opt  GameplayDebug_Overrides_Return
    move.w  #0x1, (Player2Record+0x380).w
GameplayDebug_Overrides_Return:
    rts

/* @input Initialized raw-SAT frame/buckets
 * @trash D0 D4 A0-A4
 * @preserve D1-D3 D5-D7 A5-A6
 * @effect Append two native four-by-four-tile marker rows in bucket $80
 * @note Unrooted; resident tiles $300..$30F have no assigned image identity.
 *       No queue/port/SR write. Final
 *       NZVC from emitted-count byte; X from append or retained at capacity. */
GameplayDebug_AppendMarkers:
    lea.l  GameplayDebug_MarkerRecords(pc), a0
    vanilla_nop
    jmp  SpriteRenderer_AppendRawEntries.l

GameplayDebug_MarkerRecords:
/*
 * Native Y, size/priority, tile attributes, X rows followed by Y sentinel.
 * Size $0F is 4x4 tiles; low byte $80 selects a software priority bucket, not a
 * hardware link. Both use tile $300 with different palette/priority attributes.
 */
    .2byte  0x0100,0x0F80,0x4300,0x0100
    .2byte  0x0140,0x0F80,0x8300,0x0140
    .2byte  SpriteSat_End

/*
 * @preserve D0-D7 A0-A6
 * @effect Copy P1 control/position-flags, single-sprite payload, mapping timer
 *         and attributes to the auxiliary record; place at ($120,$F0), zero
 *         fractions and velocities. Selector/vitality/other fields survive.
 * @note Unrooted PARTIAL clone, not record construction. Upper SR/X retained,
 *       NZVC=$04 from final CLR.l; no queue/port write.
 */
GameplayDebug_ClonePlayerRecord:
    move.w  Player1Record+recRenderState.w, AuxiliaryObjectRecord+recRenderState.w
    move.l  Player1Record+recSingleSpriteSizeAndLink.w, AuxiliaryObjectRecord+recSingleSpriteSizeAndLink.w
    move.w  Player1Record+recWordMappingTimer.w, AuxiliaryObjectRecord+recWordMappingTimer.w
    move.w  Player1Record+recTileAttributes.w, AuxiliaryObjectRecord+recTileAttributes.w
    move.w  #0x120, AuxiliaryObjectRecord+recScreenX.w
    move.w  #0xF0, AuxiliaryObjectRecord+recScreenY.w
    clr.w  AuxiliaryObjectRecord+recScreenX+0x2.w
    clr.w  AuxiliaryObjectRecord+recScreenY+0x2.w
    clr.l  AuxiliaryObjectRecord+recMotionX.w
    clr.l  AuxiliaryObjectRecord+recMotionY.w
    rts

/*
 * @input Initialized raw-SAT frame; room for 112 reverse DMA bytes and one
 *        scratch row/sentinel. SharedGlyph PNG/metadata supplies seven glyphs.
 * @trash D0 D1 D4 D7 A0-A4
 * @preserve D2 D3 D5 D6 A5-A6
 * @effect Enqueue seven 128-byte GAMEOVR glyph uploads at VRAM $0400..$077F,
 *         then append eight 16x16 GAMEOVER rows in palette 3, high priority.
 * @note Unrooted legacy consumer, NOT normal Continue/GameOver path. Reuses
 *       one row at A100; no flush, capacity/queue guard or port/SR write. Final
 *       NZVC from emitted count, X from final X step/appender. E reused twice.
 */
GameOver_LoadAndDrawText:
    movea.w  VdpDmaQueue_Cursor.w, a0
    move.w  #0x400, d0
    lea.l  SharedGlyph_G.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    lea.l  SharedGlyph_A.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    lea.l  SharedGlyph_M.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    lea.l  SharedGlyph_E.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    lea.l  SharedGlyph_O.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    lea.l  SharedGlyph_V.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    lea.l  SharedGlyph_R.l, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    move.w  a0, VdpDmaQueue_Cursor.w

/*
 * Reuse one raw SAT record while stepping X.  Tile $2C (E) is used twice:
 * G A M E O V E R.
 */
    lea.l  GameplayRawSatScratch.w, a0
    move.w  #0xD0, GameplayRawSatScratch+SpriteSat_X.w
    move.w  #0xF0, GameplayRawSatScratch+SpriteSat_Y.w
    move.w  #0x500, GameplayRawSatScratch+SpriteSat_SizeAndLink.w
    move.w  #0xE020, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    move.w  #SpriteSat_End, GameplayRawSatScratch+SpriteSat_EntryBytes.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE024, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x10, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE028, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x10, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE02C, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x10, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE030, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x20, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE034, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x10, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE02C, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x10, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0xE038, GameplayRawSatScratch+SpriteSat_TileAttributes.w
    addi.w  #0x10, GameplayRawSatScratch+SpriteSat_X.w
    jsr  SpriteRenderer_AppendRawEntries.l
    rts
