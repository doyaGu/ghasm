/* MODULE OWNERSHIP */
/* @module sprite_renderer $001C32 $0022DE */
/* @region m68k_code SpriteRenderer_BuildFrame $001C32 $001CBA */
/* @region m68k_code SpriteRenderer_ProcessWordStateRecord $001CBA $001D1A */
/* @region m68k_code SpriteRenderer_ProcessByteStateRecord $001D1A $001D8C */
/* @region m68k_code SpriteRenderer_ProcessSingleRecord_Unreferenced $001D8C $001DE4 */
/* @region m68k_code SpriteMapping_SelectWordTimedFrame $001DE4 $001E10 */
/* @region m68k_code SpriteMapping_SelectByteTimedFrame $001E10 $001E6E */
/* @region m68k_code SpriteRenderer_BeginFrame $001E6E $001EA2 */
/* @region m68k_code SpriteRenderer_EndFrame $001EA2 $001EE2 */
/* @region m68k_code SpriteRenderer_EmitSingle $001EE2 $001F50 */
/* @region m68k_code SpriteRenderer_EmitPackedPieces6Byte $001F50 $001FE0 */
/* @region m68k_code SpriteRenderer_Packed6_HFlippedX $001FE0 $001FF0 */
/* @region m68k_code SpriteRenderer_Packed6_WriteX $001FF0 $00200E */
/* @region m68k_code sprite_renderer_packed6_return $00200E $002010 */
/* @region m68k_code SpriteRenderer_EmitCachedPiecesRecordAttributes $002010 $0020A8 */
/* @region m68k_code SpriteRenderer_CachedRecordAttributes_HFlippedX $0020A8 $0020B6 */
/* @region m68k_code SpriteRenderer_CachedRecordAttributes_WriteX $0020B6 $0020D4 */
/* @region m68k_code sprite_renderer_cached_record_attributes_return $0020D4 $0020D6 */
/* @region m68k_code SpriteRenderer_EmitCachedPiecesPreservePalette $0020D6 $00216E */
/* @region m68k_code SpriteRenderer_CachedPreservePalette_HFlippedX $00216E $00217C */
/* @region m68k_code SpriteRenderer_CachedPreservePalette_WriteX $00217C $00219A */
/* @region m68k_code sprite_renderer_cached_preserve_palette_return $00219A $00219C */
/* @region m68k_code SpriteMapping_AdvancePreserveHighBit $00219C $0021E8 */
/* @region m68k_code sprite_mapping_advance_replace_tile $0021E8 $00222C */
/* @region m68k_code SpriteRenderer_AppendRawEntries $00222C $00226A */
/* @region m68k_code sprite_append_positioned_unused $00226A $0022DE */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* END MODULE OWNERSHIP */
/*
 * Build the E000 SAT shadow from players, A800 and the published active list.
 * Single, packed and cached piece paths share 64 priority chains and an 80-entry
 * budget. Cache misses queue tile DMA; VBlank later uploads the shadow and queue.
 * No object retirement, pool traversal, port writes or SAT buffer swap here.
 */

    .section .rom.sprite_renderer,"ax",@progbits

    .global SpriteRenderer_BuildFrame
    .global SpriteRenderer_BeginFrame
    .global SpriteMapping_AdvancePreserveHighBit
    .global SpriteMapping_AdvanceReplaceTile
    .global SpriteRenderer_AppendRawEntries

    .extern VdpDmaQueue_AppendLengthPrefixedTransfer

    .include "../gnu/game_ram.inc"
#include "../gnu/hardware/vdp.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/sprite_formats.inc"

    /* Per-slot cached sprite VRAM shadow layout at SpriteCacheShadow_Base
     * (defined in game_ram.inc, $FFFFEB00..$FFFFEBEF, 3 x 80 B). Each slot
     * holds VramBase.w, ValidCount.w, and up to 12 (vramDst.w, taggedSrc.l) pairs. */
    .equ SpriteCacheShadow_SlotBytes, 0x50
    .equ SpriteCacheShadow_MaxEntries, 12
    .equ SpriteCacheShadow_P1, SpriteCacheShadow_Base
    .equ SpriteCacheShadow_P2, SpriteCacheShadow_Base+SpriteCacheShadow_SlotBytes
    .equ SpriteCacheShadow_A800, SpriteCacheShadow_Base+(2*SpriteCacheShadow_SlotBytes)
    /* Contiguous 64-byte Heads ($BE04..$BE43), 64-word Tails ($BE44..$BEC3), and
     * 2-byte init sentinel ($BEC4) inside the existing 256-byte bucket block. */
    .equ SpriteBucket_Heads, SpriteRendererPriorityBucketHeads
    .equ SpriteBucket_Tails, SpriteRendererPriorityBucketHeads+SpritePriority_Buckets
    .equ SpriteBucket_InitSentinel, SpriteBucket_Tails+(SpritePriority_Buckets*2)
    .equ SpriteBucket_ClippedMagic, 0x5343
    .equ SpriteBucket_InitMagic, 0x5352
    .equ SpriteBucket_TailOffsetMask, 0x7E
    .equ SpriteBucket_EmptyTailBase, (SpriteBucket_Heads+(SpriteSat_EntryBytes-SpriteSat_LinkByte))&0xFFFF

/*
 * Finalize a frame already begun by its scene, or begin one if the flag is zero.
 * Players use byte-timed cached/direct frames, A800 word-timed cached frames;
 * active-list records use single sprites or direct/word-timed packed frames.
 * Hidden timed records still advance. Motion/culling belongs to the scheduler.
 * @input valid published active-list/count, mapping pointers and renderer globals
 * @input players/A800 with their required cached-record extensions; valid priority/count state
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect SAT/priority state, mapping timers/cursors, extended cache/source lists,
 *         and tile DMA records on cache miss; clears frame-active at completion
 * @note Valid emitted count 0..80; reserved count and list bounds unchecked.
 *       Upper SR unchanged, final NZVC=$4; X from reserved-prefix arithmetic.
 *       Hidden word timing returns through PEA NextRecord, consuming one LONG;
 *       list cursor/count survive, no sprite is emitted, and final SP is balanced.
 */
SpriteRenderer_BuildFrame:
    tst.b  SpriteRendererFrameActive.w
    bne.opt  SpriteRenderer_BuildFrame_BeginRecordTraversal
    bsr.w  SpriteRenderer_BeginFrame
SpriteRenderer_BuildFrame_BeginRecordTraversal:
    moveq  #0x0, d3
    move.b  SpriteRendererEmittedEntryCount.w, d4
    movea.w  SpriteRendererSatWriteCursor.w, a3
    lea.l  Player1Record.w, a5
    bsr.opt  SpriteRenderer_ProcessWordStateRecord
    lea.l  Player2Record.w, a5
    bsr.opt  SpriteRenderer_ProcessWordStateRecord
    lea.l  AuxiliaryObjectRecord.w, a5
    bsr.w  SpriteRenderer_ProcessByteStateRecord
    move.w  ActiveRecordCount.w, d2
    beq.opt  SpriteRenderer_BuildFrame_Finish
    subq.w  #0x1, d2
    lea.l  ActiveRecordList.w, a2
SpriteRenderer_BuildFrame_ActiveRecordLoop:
    movea.w  (a2)+, a5
    move.b  recRenderState(a5), d7
    bpl.s  SpriteRenderer_BuildFrame_CheckAnimatedRecord
    add.b  d7, d7
    bmi.s  SpriteRenderer_BuildFrame_EmitPackedRecord
    bsr.w  SpriteRenderer_EmitSingle
    bra.s  SpriteRenderer_BuildFrame_NextRecord
SpriteRenderer_BuildFrame_EmitPackedRecord:
    movea.l  recMappingFrame(a5), a4
    add.b  d7, d7
    bpl.s  SpriteRenderer_BuildFrame_EmitMapping
    bsr.w  SpriteMapping_SelectWordTimedFrame
SpriteRenderer_BuildFrame_EmitMapping:
    swap  d2
    bsr.w  SpriteRenderer_EmitPackedPieces6Byte
    swap  d2
SpriteRenderer_BuildFrame_NextRecord:
    dbra  d2, SpriteRenderer_BuildFrame_ActiveRecordLoop
SpriteRenderer_BuildFrame_Finish:
    move.b  d4, SpriteRendererEmittedEntryCount.w
    move.w  a3, SpriteRendererSatWriteCursor.w
    .if GH_PRACTICE
    jsr  Practice_AppendHitboxes.l   /* after the game's sprites: never displaces them */
    .endif
    bra.w  SpriteRenderer_EndFrame
SpriteRenderer_BuildFrame_CheckAnimatedRecord:
    beq.s  SpriteRenderer_BuildFrame_NextRecord
    add.b  d7, d7
    bpl.s  SpriteRenderer_BuildFrame_NextRecord
    add.b  d7, d7
    bpl.s  SpriteRenderer_BuildFrame_NextRecord
    movea.l  recMappingFrame(a5), a4
    /* Hidden animation returns through this pushed continuation, not a BSR. */
    pea.l  SpriteRenderer_BuildFrame_NextRecord(pc)
    bra.w  SpriteMapping_SelectWordTimedFrame

/*
 * Player path: nonzero non-rendering words advance byte timing only. Rendering
 * requires a nonzero pointer; low-byte bit 5 selects packed rather than cached.
 * Cached A4 is published before emission, even if capacity prevents tile upload.
 * A later cache hit does not retry skipped pieces, including a full SAT miss.
 * GH_FIX_SPRITE_CACHE_FULL drops the cached frame when the SAT fills.
 */
SpriteRenderer_ProcessWordStateRecord:
    move.w  recRenderState(a5), d7
    bmi.opt  SpriteRenderer_WordState_HasMapping
    .if GH_OPTIMIZE
    beq.s  SpriteRenderer_WordState_Inactive
    .else
    beq.s  SpriteRenderer_WordState_Return
    .endif
    movea.l  recMappingFrame(a5), a4
    bra.w  SpriteMapping_SelectByteTimedFrame
    .if GH_OPTIMIZE
SpriteRenderer_WordState_Inactive:
    cmpa.w  #Player1Record, a5
    beq.s  SpriteRenderer_WordState_ClearP1Shadow
    clr.w  (SpriteCacheShadow_P2+2).w
    rts
SpriteRenderer_WordState_ClearP1Shadow:
    clr.w  (SpriteCacheShadow_P1+2).w
    rts
    .endif
SpriteRenderer_WordState_HasMapping:
    move.l  recMappingFrame(a5), d0
    beq.opt  SpriteRenderer_WordState_Return
    movea.l  d0, a4
    bsr.w  SpriteMapping_SelectByteTimedFrame
    btst  #RecRenderPosition_DirectPackedBit, d7
    bne.w  SpriteRenderer_EmitPackedPieces6Byte
    .if GH_OPTIMIZE
    cmpa.l  recCachedMappingFrame(a5), a4
    beq.w  SpriteRenderer_EmitCachedPiecesRecordAttributes_Hit
    lea.l  SpriteCacheShadow_P1.w, a1
    cmpa.w  #Player1Record, a5
    beq.s  SpriteRenderer_WordState_CheckReset
    lea.l  SpriteCacheShadow_P2.w, a1
SpriteRenderer_WordState_CheckReset:
    tst.l  recCachedMappingFrame(a5)
    bne.s  SpriteRenderer_WordState_StoreFrame
    clr.w  2(a1)
SpriteRenderer_WordState_StoreFrame:
    move.l  a4, recCachedMappingFrame(a5)
    .endif
    lea.l  recCachedTileSourceList(a5), a2
    .if GH_OPTIMIZE == 0
    cmpa.l  recCachedMappingFrame(a5), a4
    beq.w  SpriteRenderer_EmitCachedPiecesRecordAttributes
    move.l  a4, recCachedMappingFrame(a5)
    .endif
    bsr.w  SpriteRenderer_EmitCachedPiecesRecordAttributes
    .if GH_FIX_SPRITE_CACHE_FULL && GH_OPTIMIZE
    /* Fix: a full SAT drops the cached frame (see CachedPieces_SatFull). */
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  .LFix_SpriteCacheFull_RecordAttributes
    clr.l  recCachedMappingFrame(a5)
.LFix_SpriteCacheFull_RecordAttributes:
    .endif
    lea.l  recCachedTileSourceList(a5), a4
    cmpa.w  a4, a2
    .if GH_OPTIMIZE
    beq.s  SpriteRenderer_WordState_Return
    lea.l  SpriteCacheShadow_P1.w, a1
    cmpa.w  #Player1Record, a5
    beq.s  SpriteRenderer_WordState_QueueTiles
    lea.l  SpriteCacheShadow_P2.w, a1
SpriteRenderer_WordState_QueueTiles:
    .else
    beq.w  SpriteRenderer_WordState_Return
    movea.w  VdpDmaQueue_Cursor.w, a0
    .endif
    move.w  recCachedTileDestination(a5), d0
    .if GH_OPTIMIZE
    bra.s  SpriteRenderer_QueueCachedTiles
    .else
SpriteRenderer_WordState_UploadLoop:
    movea.l  (a4)+, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    cmpa.w  a4, a2
    bhi.s  SpriteRenderer_WordState_UploadLoop
    move.w  a0, VdpDmaQueue_Cursor.w
    .endif
SpriteRenderer_WordState_Return:
    rts

/*
 * A800 path: hidden high-byte bits 6+5 advance word timing only. Visible records
 * are always cached pieces; high-byte bit 5 selects word timing or a direct frame.
 * The resolved-frame cache is published BEFORE capacity-limited emission. A
 * partial/full SAT miss therefore marks the whole frame cached although only
 * emitted pieces queue tile uploads; a later hit does not upload missing pieces.
 * GH_FIX_SPRITE_CACHE_FULL drops the cached frame when the SAT fills.
 * Source tags at +$E0 are refreshed on misses; unchanged pieces skip DMA via the
 * per-slot VRAM shadow.
 */
SpriteRenderer_ProcessByteStateRecord:
    move.b  recRenderState(a5), d7
    bmi.opt  SpriteRenderer_ByteState_HasMapping
    .if GH_OPTIMIZE
    beq.s  SpriteRenderer_ByteState_Inactive
    .else
    beq.w  SpriteRenderer_ByteState_Return
    .endif
    add.b  d7, d7
    bpl.opt  SpriteRenderer_ByteState_Return
    add.b  d7, d7
    bpl.opt  SpriteRenderer_ByteState_Return
    movea.l  recMappingFrame(a5), a4
    bra.w  SpriteMapping_SelectWordTimedFrame
    .if GH_OPTIMIZE
SpriteRenderer_ByteState_Inactive:
    clr.w  (SpriteCacheShadow_A800+2).w
    rts
    .endif
SpriteRenderer_ByteState_HasMapping:
    move.l  recMappingFrame(a5), d0
    beq.opt  SpriteRenderer_ByteState_Return
    movea.l  d0, a4
    btst  #RecControl_TimedMappingBit, d7
    .if GH_OPTIMIZE
    beq.s  SpriteRenderer_ByteState_PrepareCachedMapping
    .else
    beq.w  SpriteRenderer_ByteState_PrepareCachedMapping
    movea.l  recMappingFrame(a5), a4
    .endif
    bsr.w  SpriteMapping_SelectWordTimedFrame
SpriteRenderer_ByteState_PrepareCachedMapping:
    .if GH_OPTIMIZE
    cmpa.l  recCachedMappingFrame(a5), a4
    beq.w  SpriteRenderer_EmitCachedPiecesPreservePalette_Hit
    tst.l  recCachedMappingFrame(a5)
    bne.s  SpriteRenderer_ByteState_StoreFrame
    clr.w  (SpriteCacheShadow_A800+2).w
SpriteRenderer_ByteState_StoreFrame:
    move.l  a4, recCachedMappingFrame(a5)
    .endif
    lea.l  recCachedTileSourceList(a5), a2
    .if GH_OPTIMIZE == 0
    cmpa.l  recCachedMappingFrame(a5), a4
    beq.w  SpriteRenderer_EmitCachedPiecesPreservePalette
    move.l  a4, recCachedMappingFrame(a5)
    .endif
    bsr.w  SpriteRenderer_EmitCachedPiecesPreservePalette
    .if GH_FIX_SPRITE_CACHE_FULL && GH_OPTIMIZE
    /* Fix: a full SAT drops the cached frame (see CachedPieces_SatFull). */
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  .LFix_SpriteCacheFull_PreservePalette
    clr.l  recCachedMappingFrame(a5)
.LFix_SpriteCacheFull_PreservePalette:
    .endif
    lea.l  recCachedTileSourceList(a5), a4
    cmpa.w  a4, a2
    .if GH_OPTIMIZE
    beq.s  SpriteRenderer_ByteState_Return
    lea.l  SpriteCacheShadow_A800.w, a1
    move.w  recCachedTileDestination(a5), d0
    bra.s  SpriteRenderer_QueueCachedTiles
SpriteRenderer_ByteState_Return:
    rts
/*
 * Deduplicated cached-sprite tile DMA enqueue. Skips DMA for any piece whose
 * (vram_dst, tagged_rom_src) matches the slot's previous-frame shadow at the
 * same piece index; monotonic non-overlapping VRAM layout + immutable ROM
 * length-prefixed blobs guarantee bit-exact VRAM residency.
 * @input A4.l recCachedTileSourceList start
 * @input A2.l recCachedTileSourceList end (A2 > A4)
 * @input A1.l shadow slot base (SpriteCacheShadow_P1/P2/A800)
 * @input D0.w recCachedTileDestination
 * @preserve D4 A3 A5 A6
 * @trash D0-D3 D5-D7 A0-A2 A4
 */
SpriteRenderer_QueueCachedTiles:
    move.w  a2, d5
    movea.l  a1, a2
    move.w  a2, d3
    moveq  #0x0, d2
    cmp.w  (a2), d0
    beq.s  SpriteRenderer_QCT_LoadValid
    move.w  d0, (a2)
    moveq  #0x0, d6
    bra.s  SpriteRenderer_QCT_BeginLoop
SpriteRenderer_QCT_LoadValid:
    move.w  2(a2), d6
SpriteRenderer_QCT_BeginLoop:
    addq.l  #0x4, a2
    .else
    beq.w  SpriteRenderer_ByteState_Return
    .endif
    movea.w  VdpDmaQueue_Cursor.w, a0
    .if GH_OPTIMIZE
SpriteRenderer_QCT_Loop:
    move.l  (a4)+, d1
    movea.l  d1, a1
    cmpi.w  #SpriteCacheShadow_MaxEntries, d2
    bcc.s  SpriteRenderer_QCT_UploadNoRecord
    addq.w  #0x1, d2
    subq.w  #0x1, d6
    bmi.s  SpriteRenderer_QCT_MissClamp
    cmp.w  (a2), d0
    bne.s  SpriteRenderer_QCT_Miss
    cmp.l  2(a2), d1
    bne.s  SpriteRenderer_QCT_Miss
    /* Exact piece bytes already resident at d0..d0+(a1).w: skip DMA. */
    add.w  (a1), d0
    addq.l  #0x6, a2
    cmp.w  a4, d5
    bhi.s  SpriteRenderer_QCT_Loop
    bra.s  SpriteRenderer_QCT_Finish
SpriteRenderer_QCT_MissClamp:
    moveq  #0x0, d6
SpriteRenderer_QCT_Miss:
    move.w  d0, (a2)+
    move.l  d1, (a2)+
SpriteRenderer_QCT_UploadNoRecord:
    .else
    move.w  recCachedTileDestination(a5), d0
SpriteRenderer_ByteState_UploadLoop:
    movea.l  (a4)+, a1
    .endif
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    .if GH_OPTIMIZE
    cmp.w  a4, d5
    bhi.s  SpriteRenderer_QCT_Loop
SpriteRenderer_QCT_Finish:
    .else
    cmpa.w  a4, a2
    bhi.s  SpriteRenderer_ByteState_UploadLoop
    .endif
    move.w  a0, VdpDmaQueue_Cursor.w
    .if GH_OPTIMIZE
    movea.w  d3, a2
    move.w  d2, 2(a2)
    .else
SpriteRenderer_ByteState_Return:
    .endif
    rts

/*
 * Unrooted one-record alternative; no BeginFrame/EndFrame bracket or cache DMA.
 * @input A5 record; initialized renderer state for visible records
 * @trash D0-D7 A0-A4
 * @preserve A5-A6
 * @effect Same single/packed emission or hidden timing as an active-list record
 * @note No nonzero mapping check; upper SR unchanged, CCR/X path-dependent.
 */
SpriteRenderer_ProcessSingleRecord_Unreferenced:
    moveq  #0x0, d3
    move.b  recRenderState(a5), d7
    bmi.opt  SpriteRenderer_SingleRecord_HasMapping
    beq.opt  SpriteRenderer_SingleRecord_Return
    add.b  d7, d7
    bpl.opt  SpriteRenderer_SingleRecord_Return
    add.b  d7, d7
    bpl.opt  SpriteRenderer_SingleRecord_Return
    movea.l  recMappingFrame(a5), a4
    bra.opt  SpriteMapping_SelectWordTimedFrame
SpriteRenderer_SingleRecord_HasMapping:
    move.b  SpriteRendererEmittedEntryCount.w, d4
    movea.w  SpriteRendererSatWriteCursor.w, a3
    add.b  d7, d7
    bpl.s  SpriteRenderer_SingleRecord_EmitSingle
    movea.l  recMappingFrame(a5), a4
    add.b  d7, d7
    bpl.opt  SpriteRenderer_SingleRecord_EmitPacked
    bsr.opt  SpriteMapping_SelectWordTimedFrame
SpriteRenderer_SingleRecord_EmitPacked:
    bsr.w  SpriteRenderer_EmitPackedPieces6Byte
    move.b  d4, SpriteRendererEmittedEntryCount.w
    move.w  a3, SpriteRendererSatWriteCursor.w
SpriteRenderer_SingleRecord_Return:
    rts
SpriteRenderer_SingleRecord_EmitSingle:
    bsr.w  SpriteRenderer_EmitSingle
    move.b  d4, SpriteRendererEmittedEntryCount.w
    move.w  a3, SpriteRendererSatWriteCursor.w
    rts

/*
 * @input A5 record
 * @input A4 current four-byte row (relative frame offset, duration)
 * @output A4 resolved frame
 * @output D0.w timer
 * @trash D0
 * @effect recMappingFrame/recWordMappingTimer on load/tick; negative timer holds
 * @note Positive timers freeze on runtime bit 7; zero still loads while paused.
 *       Expiry advances one row and follows one zero-duration relative link.
 *       ADDA preserves flags; CCR/X remain from the selected path.
 */
SpriteMapping_SelectWordTimedFrame:
    move.w  recWordMappingTimer(a5), d0
    bmi.s  SpriteMapping_WordResolveFrame
    beq.s  SpriteMapping_WordLoadDuration
    tst.b  RuntimeControlFlags.w
    bmi.s  SpriteMapping_WordTimerReady
    subq.w  #0x1, d0
SpriteMapping_WordTimerReady:
    .if GH_OPTIMIZE
    beq.s  SpriteMapping_WordExpired
SpriteMapping_WordStoreTimer:
    move.w  d0, recWordMappingTimer(a5)
SpriteMapping_WordResolveFrame:
    adda.w  (a4), a4
    rts
SpriteMapping_WordExpired:
    .else
    bne.s  SpriteMapping_WordStoreTimer
    .endif
    addq.w  #0x4, a4
    move.w  SpriteWordTiming_Duration(a4), d0
    bne.s  SpriteMapping_WordStoreCursor
    adda.w  (a4), a4
SpriteMapping_WordLoadDuration:
    move.w  SpriteWordTiming_Duration(a4), d0
SpriteMapping_WordStoreCursor:
    move.l  a4, recMappingFrame(a5)
    .if GH_OPTIMIZE == 0
SpriteMapping_WordStoreTimer:
    .endif
    move.w  d0, recWordMappingTimer(a5)
    .if GH_OPTIMIZE == 0
SpriteMapping_WordResolveFrame:
    .endif
    adda.w  (a4), a4
    rts

/*
 * @input A5 record
 * @input A4 timing-table base; signed recByteMappingCursor.b offset
 * @output A4 current frame, including the expiry tick's OLD frame
 * @trash D0-D1 A2
 * @effect Byte timer/cursor; next duration/cursor published at expiry
 * @note Negative timers hold. Positive timers freeze on runtime bit 7, but zero
 *       loads and predecrements even while paused. Zero-duration links chain
 *       without bounds checks; cursor wraps to a byte and is sign-extended.
 *       Upper SR unchanged, CCR/X path-dependent.
 */
SpriteMapping_SelectByteTimedFrame:
    move.b  recByteMappingTimer(a5), d0
    bmi.s  SpriteMapping_ByteFrozen
    bne.s  SpriteMapping_ByteLoadCursor
    move.b  recByteMappingCursor(a5), d1
    ext.w  d1
    adda.w  d1, a4
    move.b  SpriteByteTiming_Duration(a4), d0
    bra.opt  SpriteMapping_ByteTickTimer
SpriteMapping_ByteLoadCursor:
    move.b  recByteMappingCursor(a5), d1
    ext.w  d1
    adda.w  d1, a4
    tst.b  RuntimeControlFlags.w
    bmi.s  SpriteMapping_ByteResolveFrame
SpriteMapping_ByteTickTimer:
    subq.b  #0x1, d0
    move.b  d0, recByteMappingTimer(a5)
    bne.opt  SpriteMapping_ByteResolveFrame
    movea.l  a4, a2
    addq.w  #0x4, a2
    addq.w  #0x4, d1
SpriteMapping_ByteFindNextFrame:
    move.b  SpriteByteTiming_Duration(a2), d0
    beq.opt  SpriteMapping_ByteFollowLink
    move.b  d0, recByteMappingTimer(a5)
    move.b  d1, recByteMappingCursor(a5)
    adda.w  (a4), a4
    rts
SpriteMapping_ByteFollowLink:
    move.w  (a2), d0
    adda.w  d0, a2
    add.w  d0, d1
    bra.s  SpriteMapping_ByteFindNextFrame
SpriteMapping_ByteFrozen:
    move.b  recByteMappingCursor(a5), d1
    ext.w  d1
    adda.w  d1, a4
SpriteMapping_ByteResolveFrame:
    adda.w  (a4), a4
    rts

/*
 * Reset priority heads; each initial tail points six bytes past its own bucket
 * so tail-5 addresses the head's low byte. Reserve at least entry zero; a scene
 * supplies that entry's contents (normally HUD setup owns six leading entries).
 * @trash D0 D2 A0
 * @preserve D1 D3-D7 A1-A6
 * @effect Resets 64 buckets/count/cursor and sets frame-active; SAT not cleared
 * @note Upper SR unchanged, NZVC=$0, X from cursor arithmetic; no range check.
 */
/*
 * Reset priority buckets when not already cleaned by EndFrame (first boot, RAM
 * clear, or an abandoned frame). On normal frames EndFrame cleans every active
 * bucket in-place, so BeginFrame skips the 64-bucket init in 46 cycles.
 * @trash D0 D2 A0
 * @preserve D1 D3-D7 A1-A6
 * @effect Ensures 64 clean buckets, resets count/cursor and sets frame-active
 * @note Upper SR unchanged, NZVC=$0, X from cursor arithmetic; no range check.
 */
SpriteRenderer_BeginFrame:
    .if GH_OPTIMIZE
    tst.b  SpriteRendererFrameActive.w
    bne.s  SpriteRenderer_BeginFrame_FullReset
    cmpi.w  #SpriteBucket_InitMagic, SpriteBucket_InitSentinel.w
    beq.s  SpriteRenderer_BeginFrame_BucketsClean
    cmpi.w  #SpriteBucket_ClippedMagic, SpriteBucket_InitSentinel.w
    bne.s  SpriteRenderer_BeginFrame_FullReset
    /* EndFrame already reset the tails. Later buckets may have written back
     * into earlier dummy heads; the tile residency shadows are still valid. */
    lea.l  SpriteBucket_Heads.w, a0
    moveq  #(SpritePriority_Buckets/4)-1, d2
SpriteRenderer_BeginFrame_ClearClippedHeads:
    clr.l  (a0)+
    dbra  d2, SpriteRenderer_BeginFrame_ClearClippedHeads
    move.w  #SpriteBucket_InitMagic, SpriteBucket_InitSentinel.w
    bra.s  SpriteRenderer_BeginFrame_BucketsClean
SpriteRenderer_BeginFrame_FullReset:
    lea.l  SpriteBucket_Heads.w, a0
    moveq  #0x0, d0
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.w  #SpriteBucket_EmptyTailBase, d0
    .endif
    moveq  #SpritePriority_Buckets-1, d2
    .if GH_OPTIMIZE
SpriteRenderer_BeginFrame_InitTailsLoop:
    move.w  d0, (a0)+
    addq.w  #0x1, d0
    dbra  d2, SpriteRenderer_BeginFrame_InitTailsLoop
    move.w  #SpriteBucket_InitMagic, (a0)
    clr.w  (SpriteCacheShadow_P1+2).w
    clr.w  (SpriteCacheShadow_P2+2).w
    clr.w  (SpriteCacheShadow_A800+2).w
SpriteRenderer_BeginFrame_BucketsClean:
    .else
    lea.l  SpriteRendererPriorityBucketHeads.w, a0
    move.l  #(SpriteRendererPriorityBucketTails+SpritePriority_BucketBytes)&0xFFFF, d0
SpriteRenderer_BeginFrame_ClearBucketLoop:
    move.l  d0, (a0)+
    addq.w  #SpritePriority_BucketBytes, d0
    dbra  d2, SpriteRenderer_BeginFrame_ClearBucketLoop
    .endif
    move.w  SpriteRendererReservedEntryCount.w, d0
    bne.opt  SpriteRenderer_BeginFrame_SetCursor
    moveq  #0x1, d0
SpriteRenderer_BeginFrame_SetCursor:
    move.b  d0, SpriteRendererEmittedEntryCount.w
    asl.w  #0x3, d0
    addi.w  #SpriteAttributeBuffer, d0
    move.w  d0, SpriteRendererSatWriteCursor.w
    move.b  #0x1, SpriteRendererFrameActive.w
    rts

/*
 * Splice non-empty buckets in ascending byte-offset order, preserving append
 * order within each bucket. Join after the reserved prefix and clear final link.
 * @trash D0 D2 A0-A1
 * @effect Publishes remaining capacity, links SAT and clears frame-active
 * @note Does not clear unused entries; upper SR unchanged, NZVC=$4, X variable.
 */
/*
 * Splice non-empty buckets in ascending priority order (0..63) by scanning the
 * contiguous 64-byte Heads array 4 buckets per longword, resetting each active
 * bucket's Head/Tail in-place so the next BeginFrame needs zero bucket clearing.
 * @trash D0-D3 A0-A2
 * @preserve A6
 * @effect Publishes DMA count/capacity, links SAT, cleans buckets, clears active
 * @note Does not clear unused entries; upper SR unchanged, NZVC=$4, X variable.
 */
SpriteRenderer_EndFrame:
    .if GH_OPTIMIZE
    move.b  SpriteRendererEmittedEntryCount.w, d0
    move.b  d0, SpriteRendererDmaEntryCount.w
    neg.b  d0
    addi.b  #SpriteSat_MaxEntries, d0
    .else
    move.b  #SpriteSat_MaxEntries, d0
    sub.b  SpriteRendererEmittedEntryCount.w, d0
    .endif
    move.b  d0, SpriteRendererRemainingEntryCapacity.w
    .if GH_OPTIMIZE == 0
    moveq  #SpritePriority_Buckets-1, d2
    movea.w  #SpriteRendererPriorityBucketHeads, a0
    .endif
    move.w  SpriteRendererReservedEntryCount.w, d0
    bne.opt  SpriteRenderer_EndFrame_SetFirstEntry
    moveq  #0x1, d0
SpriteRenderer_EndFrame_SetFirstEntry:
    asl.w  #0x3, d0
    addi.w  #SpriteAttributeBuffer, d0
    movea.w  d0, a1
    .if GH_OPTIMIZE
    lea.l  SpriteBucket_Heads.w, a0
    lea.l  SpriteBucket_Tails.w, a2
    moveq  #(SpritePriority_Buckets/4)-1, d2
SpriteRenderer_EndFrame_GroupLoop:
    move.l  (a0)+, d0
    bne.s  SpriteRenderer_EndFrame_GroupNonEmpty
    addq.w  #0x8, a2
    dbra  d2, SpriteRenderer_EndFrame_GroupLoop
    bra.s  SpriteRenderer_EndFrame_Finish
SpriteRenderer_EndFrame_GroupNonEmpty:
    swap  d0
    tst.w  d0
    beq.s  SpriteRenderer_EndFrame_CheckPair23
    move.b  -4(a0), d1
    beq.s  SpriteRenderer_EndFrame_CheckB1
    move.b  d1, SpriteSat_LinkByte-SpriteSat_EntryBytes(a1)
    movea.w  (a2), a1
    move.w  a0, d3
    addq.w  #0x1, d3
    move.w  d3, (a2)
SpriteRenderer_EndFrame_CheckB1:
    tst.b  d0
    beq.s  SpriteRenderer_EndFrame_CheckPair23
    .else
SpriteRenderer_EndFrame_LinkBucketLoop:
    move.w  (a0)+, d0
    beq.s  SpriteRenderer_EndFrame_NextBucket
    .endif
    move.b  d0, SpriteSat_LinkByte-SpriteSat_EntryBytes(a1)
    .if GH_OPTIMIZE
    movea.w  2(a2), a1
    move.w  a0, d3
    addq.w  #0x2, d3
    move.w  d3, 2(a2)
SpriteRenderer_EndFrame_CheckPair23:
    swap  d0
    tst.w  d0
    beq.s  SpriteRenderer_EndFrame_GroupClean
    move.b  -2(a0), d1
    beq.s  SpriteRenderer_EndFrame_CheckB3
    move.b  d1, SpriteSat_LinkByte-SpriteSat_EntryBytes(a1)
    movea.w  4(a2), a1
    move.w  a0, d3
    addq.w  #0x3, d3
    move.w  d3, 4(a2)
SpriteRenderer_EndFrame_CheckB3:
    tst.b  d0
    beq.s  SpriteRenderer_EndFrame_GroupClean
    move.b  d0, SpriteSat_LinkByte-SpriteSat_EntryBytes(a1)
    movea.w  6(a2), a1
    move.w  a0, d3
    addq.w  #0x4, d3
    move.w  d3, 6(a2)
SpriteRenderer_EndFrame_GroupClean:
    clr.l  -4(a0)
    addq.w  #0x8, a2
    dbra  d2, SpriteRenderer_EndFrame_GroupLoop
SpriteRenderer_EndFrame_Finish:
    .else
    movea.w  (a0), a1
SpriteRenderer_EndFrame_NextBucket:
    addq.w  #0x2, a0
    dbra  d2, SpriteRenderer_EndFrame_LinkBucketLoop
    .endif
    move.b  #0x0, SpriteSat_LinkByte-SpriteSat_EntryBytes(a1)
    clr.b  SpriteRendererFrameActive.w
    rts

/*
 * Emit one eight-byte SAT entry from the object's position and tile fields.
 * @input A5 single-sprite record; initialized priority buckets
 * @input A3 next SAT row
 * @input D4 emitted count in low byte, 0..80
 * @output A3 next SAT row; advances eight bytes if emitted
 * @output D4 emitted count; increments low byte if emitted
 * @trash D0 D5-D6 A0-A1
 * @preserve D1-D3 D7 A2 A4-A6
 * @effect SAT row and bucket link/tail; no timing, cache or DMA publication
 * @note Capacity is checked before linking. Upper SR unchanged; CCR/X variable.
 */
SpriteRenderer_EmitSingle:
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.s  SpriteRenderer_EmitSingle_Return
    move.b  recRenderPriorityBucket(a5), d0
    .if GH_OPTIMIZE
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    .else
    andi.w  #SpritePriority_ByteOffsetMask, d0
    .endif
    movea.w  d0, a1
    .if GH_OPTIMIZE
    movea.w  SpriteBucket_Tails(a1), a0
    .else
    movea.w  SpriteRendererPriorityBucketTails(a1), a0
    .endif
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a0)
    move.b  recSingleSpriteYOffset(a5), d6
    ext.w  d6
    add.w  recScreenY(a5), d6
    tst.b  recRenderPositionFlags(a5)
    bmi.opt  SpriteRenderer_EmitSingle_CheckY
    add.w  ScreenShakeXOffset.w, d6
SpriteRenderer_EmitSingle_CheckY:
    cmpi.w  #SpriteSat_CoordinateLimit, d6
    .if GH_OPTIMIZE
    bcc.s  SpriteRenderer_EmitSingle_YOob
    .else
    bcs.w  SpriteRenderer_EmitSingle_WriteY
    clr.w  d6
    .endif
SpriteRenderer_EmitSingle_WriteY:
    move.w  d6, (a3)+
    move.w  recSingleSpriteSizeAndLink(a5), d0
    addq.b  #0x1, d4
    move.b  d4, d0
    move.w  d0, (a3)+
    move.w  recTileAttributes(a5), (a3)+
    move.b  recSingleSpriteXOffset(a5), d5
    ext.w  d5
    add.w  recScreenX(a5), d5
    cmpi.w  #SpriteSat_CoordinateLimit, d5
    .if GH_OPTIMIZE
    bcc.s  SpriteRenderer_EmitSingle_XOob
    tst.w  d5
    beq.s  SpriteRenderer_EmitSingle_XZero
SpriteRenderer_EmitSingle_WriteX:
    move.w  d5, (a3)+
    move.w  a3, SpriteBucket_Tails(a1)
SpriteRenderer_EmitSingle_Return:
    rts
SpriteRenderer_EmitSingle_YOob:
    clr.w  d6
    bra.s  SpriteRenderer_EmitSingle_WriteY
SpriteRenderer_EmitSingle_XOob:
    .else
    bcs.w  SpriteRenderer_EmitSingle_NormalizeX
    .endif
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    .if GH_OPTIMIZE == 0
SpriteRenderer_EmitSingle_NormalizeX:
    .endif
    andi.w  #SpriteSat_CoordinateMask, d5
    bne.s  SpriteRenderer_EmitSingle_WriteX
    .if GH_OPTIMIZE
SpriteRenderer_EmitSingle_XZero:
    .endif
    addq.w  #0x1, d5
    .if GH_OPTIMIZE
    bra.s  SpriteRenderer_EmitSingle_WriteX

/* Truncation keeps the old tail. It can still point into the head table:
 * EndFrame may relink an already-cleaned head through that dummy tail.
 * Reclear the heads on the next BeginFrame in this uncommon case. */
SpriteRenderer_TruncatedMapping:
    move.w  #SpriteBucket_ClippedMagic, SpriteBucket_InitSentinel.w
    .else
SpriteRenderer_EmitSingle_WriteX:
    move.w  d5, (a3)+
    move.w  a3, SpriteRendererPriorityBucketTails(a1)
SpriteRenderer_EmitSingle_Return:
    .endif
    rts

/*
 * A4 six-byte pieces: attributes/final.w, size/link.w, signed Y.b, signed X.b.
 * XOR record palette/flip/priority, then add base tile as a full word; no clamp.
 * Bucket is linked BEFORE the capacity test, and tail only after a final piece.
 * Truncation therefore retains the old tail (and may leave a new head at 80).
 * @input A5 render record; initialized priority buckets
 * @input A4 packed piece stream ending at attributes bit 15
 * @input A3 next SAT row
 * @input D4 emitted count in low byte, 0..80
 * @output A3 SAT cursor, eight bytes per emitted piece
 * @output A4 piece cursor, six bytes per emitted piece
 * @output D4 emitted count; low byte increments, upper bytes retained
 * @trash D0-D3 D5-D7 A0-A1
 * @preserve A2 A5-A6
 * @effect SAT rows and bucket link/tail; no cache-source or DMA writes
 * @note A0 selects WriteX/HFlippedX once from record H-flip and stays fixed
 *       through the loop. No stream bound check; upper SR unchanged, CCR/X variable.
 */
SpriteRenderer_EmitPackedPieces6Byte:
    move.w  recTileAttributes(a5), d7
    move.w  d7, d2
    andi.w  #VDP_TileAttributeMask, d7
    andi.w  #VDP_TileIndexMask, d2
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    tst.b  recRenderPositionFlags(a5)
    bmi.opt  SpriteRenderer_Packed6_SelectFlipPath
    add.w  ScreenShakeXOffset.w, d6
SpriteRenderer_Packed6_SelectFlipPath:
    move.b  recRenderPriorityBucket(a5), d0
    .if GH_OPTIMIZE
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    .else
    andi.w  #SpritePriority_ByteOffsetMask, d0
    .endif
    movea.w  d0, a1
    .if GH_OPTIMIZE
    movea.w  SpriteBucket_Tails(a1), a0
    .else
    movea.w  SpriteRendererPriorityBucketTails(a1), a0
    .endif
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a0)
    .if GH_OPTIMIZE
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.w  SpriteRenderer_TruncatedMapping
    btst  #VDP_TileVFlipBit, d7
    bne.w  SpriteRenderer_Packed6_VFlip
    .endif
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_Packed6_HFlip
    .if GH_OPTIMIZE
    /* Unflipped fast loop (V=0, H=0): d1 caches CoordinateLimit ($200). */
    move.w  #SpriteSat_CoordinateLimit, d1
SpriteRenderer_Packed6_NoFlipLoop:
    move.w  (a4)+, d3
    movea.w  (a4)+, a0
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d6, d0
    cmp.w  d1, d0
    bcc.s  SpriteRenderer_Packed6_NF_YOob
SpriteRenderer_Packed6_NF_YWrite:
    move.w  d0, (a3)+
    move.w  a0, d0
    addq.b  #0x1, d4
    move.b  d4, d0
    move.w  d0, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d5, d0
    cmp.w  d1, d0
    bcc.s  SpriteRenderer_Packed6_NF_XOob
    tst.w  d0
    beq.s  SpriteRenderer_Packed6_NF_XZero
SpriteRenderer_Packed6_NF_XWrite:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_Packed6_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_Packed6_NoFlipLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_Packed6_Done:
    move.w  a3, SpriteBucket_Tails(a1)
    rts
SpriteRenderer_Packed6_NF_YOob:
    clr.w  d0
    bra.s  SpriteRenderer_Packed6_NF_YWrite
SpriteRenderer_Packed6_NF_XOob:
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_Packed6_NF_XWrite
SpriteRenderer_Packed6_NF_XZero:
    addq.w  #0x1, d0
    bra.s  SpriteRenderer_Packed6_NF_XWrite

    /* H-flipped only fast loop (V=0, H=1): a0 caches CoordinateMask ($1FF),
     * d5 pre-adjusted by -8 so per-piece subq.w #1 is eliminated. */
SpriteRenderer_Packed6_HFlip:
    subq.w  #0x8, d5
    movea.w  #SpriteSat_CoordinateMask, a0
SpriteRenderer_Packed6_HFlipLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d1
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d6, d0
    cmpa.w  d0, a0
    bcs.s  SpriteRenderer_Packed6_HF_YOob
SpriteRenderer_Packed6_HF_YWrite:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.b  d4, d1
    move.w  d1, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    neg.w  d0
    move.b  PackedSpritePiece_SizeAndLink-PackedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0
    add.w  d5, d0
    cmpa.w  d0, a0
    bcs.s  SpriteRenderer_Packed6_HF_XOob
    tst.w  d0
    beq.s  SpriteRenderer_Packed6_HF_XZero
SpriteRenderer_Packed6_HF_XWrite:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_Packed6_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_Packed6_HFlipLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_Packed6_HF_YOob:
    clr.w  d0
    bra.s  SpriteRenderer_Packed6_HF_YWrite
SpriteRenderer_Packed6_HF_XOob:
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_Packed6_HF_XWrite
SpriteRenderer_Packed6_HF_XZero:
    addq.w  #0x1, d0
    bra.s  SpriteRenderer_Packed6_HF_XWrite

    /* Cold V-flipped path (V=1, H=0 or H=1). */
SpriteRenderer_Packed6_VFlip:
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_Packed6_VHFlip
    .endif
    lea.l  SpriteRenderer_Packed6_WriteX(pc), a0
    .if GH_OPTIMIZE
    bra.s  SpriteRenderer_Packed6_VLoop
SpriteRenderer_Packed6_VHFlip:
    .else
    bra.s  SpriteRenderer_Packed6_Loop
SpriteRenderer_Packed6_HFlip:
    .endif
    lea.l  SpriteRenderer_Packed6_HFlippedX(pc), a0
    .if GH_OPTIMIZE
    subq.w  #0x8, d5
SpriteRenderer_Packed6_VLoop:
    .else
    subi.w  #0x9, d5
SpriteRenderer_Packed6_Loop:
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.s  SpriteRenderer_Packed6_Return
    .endif
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    move.w  d0, d1
    swap  d0
    move.b  (a4)+, d0
    ext.w  d0
    .if GH_OPTIMIZE == 0
    btst  #VDP_TileVFlipBit, d7
    beq.s  SpriteRenderer_Packed6_WriteY
    .endif
    neg.w  d0
    lsr.w  #0x5, d1
    andi.w  #0x18, d1
    addq.w  #0x8, d1
    sub.w  d1, d0
    .if GH_OPTIMIZE == 0
SpriteRenderer_Packed6_WriteY:
    .endif
    add.w  d6, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_Packed6_YReady
    clr.w  d0
SpriteRenderer_Packed6_YReady:
    addq.b  #0x1, d4
    swap  d0
    move.b  d4, d0
    move.l  d0, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    jmp  (a0)
SpriteRenderer_Packed6_HFlippedX:
    neg.w  d0
    move.b  PackedSpritePiece_SizeAndLink-PackedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    .if GH_OPTIMIZE == 0
    subq.w  #0x1, d1
    .endif
    sub.w  d1, d0
SpriteRenderer_Packed6_WriteX:
    add.w  d5, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_Packed6_NormalizeX
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
SpriteRenderer_Packed6_NormalizeX:
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_Packed6_XReady
    addq.w  #0x1, d0
SpriteRenderer_Packed6_XReady:
    move.w  d0, (a3)+
    add.w  d3, d3
    .if GH_OPTIMIZE
    bcs.s  SpriteRenderer_Packed6_VDone
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_Packed6_VLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_Packed6_VDone:
    move.w  a3, SpriteBucket_Tails(a1)
    .else
    bcc.s  SpriteRenderer_Packed6_Loop
    move.w  a3, SpriteRendererPriorityBucketTails(a1)

SpriteRenderer_Packed6_Return:
    .endif
    rts

/*
 * A4 eight-byte pieces: attributes/final.w, size-tagged source.l, signed Y/X.
 * Source high byte supplies SAT size; low 24 bits point to length-prefixed tiles.
 * Append full tagged sources to A2; retain piece index/flip, XOR record attributes.
 * The record supplies palette/priority. Capacity and tail behavior match packed.
 * @input A5 render record; initialized priority buckets
 * @input A4 cached piece stream ending at attributes bit 15
 * @input A2 writable tagged-source list; no local capacity guard
 * @input A3 next SAT row
 * @input D4 emitted count in low byte, 0..80
 * @output A2 source cursor, four bytes per emitted piece
 * @output A3 SAT cursor, eight bytes per emitted piece
 * @output A4 piece cursor, eight bytes per emitted piece
 * @output D4 count in low byte; size byte replaces bits 8..15 when emitted
 * @trash D0-D3 D5-D7 A0-A1
 * @preserve A5-A6
 * @effect SAT rows, bucket link/tail and tagged sources; caller queues cache DMA
 * @note A0 selects WriteX/HFlippedX once and is unchanged in the loop.
 *       No stream bound check; upper SR unchanged, CCR/X variable.
 */
SpriteRenderer_EmitCachedPiecesRecordAttributes:
    move.w  recTileAttributes(a5), d7
    move.w  d7, d2
    andi.w  #VDP_TileAttributeMask, d7
    andi.w  #VDP_TileIndexMask, d2
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    tst.b  recRenderPositionFlags(a5)
    .if GH_FIX_SPRITE_CACHE_FULL
    bmi.s  SpriteRenderer_CachedRecordAttributes_SelectFlipPath
    .else
    bmi.opt  SpriteRenderer_CachedRecordAttributes_SelectFlipPath
    .endif
    add.w  ScreenShakeXOffset.w, d6
SpriteRenderer_CachedRecordAttributes_SelectFlipPath:
    move.b  recRenderPriorityBucket(a5), d0
    .if GH_OPTIMIZE
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    .else
    andi.w  #SpritePriority_ByteOffsetMask, d0
    .endif
    movea.w  d0, a1
    .if GH_OPTIMIZE
    movea.w  SpriteBucket_Tails(a1), a0
    .else
    movea.w  SpriteRendererPriorityBucketTails(a1), a0
    .endif
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a0)
    .if GH_OPTIMIZE
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.w  SpriteRenderer_TruncatedMapping
    .endif
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_CachedRecordAttributes_HFlip
    lea.l  SpriteRenderer_CachedRecordAttributes_WriteX(pc), a0
    bra.s  SpriteRenderer_CachedRecordAttributes_Loop
SpriteRenderer_CachedRecordAttributes_HFlip:
    lea.l  SpriteRenderer_CachedRecordAttributes_HFlippedX(pc), a0
    subi.w  #0x9, d5
SpriteRenderer_CachedRecordAttributes_Loop:
    .if GH_OPTIMIZE == 0
    cmpi.b  #SpriteSat_MaxEntries, d4
    .if GH_FIX_SPRITE_CACHE_FULL
    bge.s  SpriteRenderer_CachedPieces_SatFull
    .else
    bge.s  SpriteRenderer_CachedRecordAttributes_Return
    .endif
    .endif
    move.w  (a4)+, d3
    move.l  (a4)+, d0
    move.l  d0, (a2)+
    swap  d0
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    btst  #VDP_TileVFlipBit, d7
    beq.s  SpriteRenderer_CachedRecordAttributes_WriteY
    neg.w  d0
    move.w  d4, d1
    lsr.w  #0x5, d1
    andi.w  #0x18, d1
    addi.w  #0x9, d1
    sub.w  d1, d0
SpriteRenderer_CachedRecordAttributes_WriteY:
    add.w  d6, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    .if GH_FIX_SPRITE_CACHE_FULL
    bcs.s  SpriteRenderer_CachedRecordAttributes_YReady
    .else
    bcs.opt  SpriteRenderer_CachedRecordAttributes_YReady
    .endif
    clr.w  d0
SpriteRenderer_CachedRecordAttributes_YReady:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TileIndexAndFlipMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    jmp  (a0)

SpriteRenderer_CachedRecordAttributes_HFlippedX:
    neg.w  d0
    move.b  CachedSpritePiece_TaggedTileSource-CachedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0

SpriteRenderer_CachedRecordAttributes_WriteX:
    add.w  d5, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_CachedRecordAttributes_NormalizeX
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
SpriteRenderer_CachedRecordAttributes_NormalizeX:
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedRecordAttributes_XReady
    addq.w  #0x1, d0
SpriteRenderer_CachedRecordAttributes_XReady:
    move.w  d0, (a3)+
    add.w  d3, d3
    .if GH_OPTIMIZE
    bcs.s  SpriteRenderer_CachedRecordAttributes_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedRecordAttributes_Loop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedRecordAttributes_Done:
    move.w  a3, SpriteBucket_Tails(a1)
    rts
    .else
    bcc.s  SpriteRenderer_CachedRecordAttributes_Loop
    move.w  a3, SpriteRendererPriorityBucketTails(a1)
    .endif

    .if GH_OPTIMIZE
/* Cache-hit fast path: skips recCachedTileSourceList writes, splits V=0 H=0/H=1 loops. */
SpriteRenderer_EmitCachedPiecesRecordAttributes_Hit:
    move.w  recTileAttributes(a5), d7
    move.w  d7, d2
    andi.w  #VDP_TileAttributeMask, d7
    andi.w  #VDP_TileIndexMask, d2
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    tst.b  recRenderPositionFlags(a5)
    bmi.s  SpriteRenderer_CachedRecHit_SelectFlipPath
    add.w  ScreenShakeXOffset.w, d6
SpriteRenderer_CachedRecHit_SelectFlipPath:
    move.b  recRenderPriorityBucket(a5), d0
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    movea.w  d0, a1
    movea.w  SpriteBucket_Tails(a1), a0
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a0)
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.w  SpriteRenderer_TruncatedMapping
    btst  #VDP_TileVFlipBit, d7
    bne.w  SpriteRenderer_CachedRecHit_VFlip
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_CachedRecHit_HFlip
    /* Unflipped hit loop (V=0, H=0). */
    move.w  #SpriteSat_CoordinateLimit, d1
SpriteRenderer_CachedRecHit_NoFlipLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    addq.w  #0x2, a4
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d6, d0
    cmp.w  d1, d0
    bcc.s  SpriteRenderer_CachedRecHit_NF_YOob
SpriteRenderer_CachedRecHit_NF_YWrite:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TileIndexAndFlipMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d5, d0
    cmp.w  d1, d0
    bcc.s  SpriteRenderer_CachedRecHit_NF_XOob
    tst.w  d0
    beq.s  SpriteRenderer_CachedRecHit_NF_XZero
SpriteRenderer_CachedRecHit_NF_XWrite:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_CachedRecHit_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedRecHit_NoFlipLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedRecHit_Done:
    move.w  a3, SpriteBucket_Tails(a1)
    rts
SpriteRenderer_CachedRecHit_NF_YOob:
    clr.w  d0
    bra.s  SpriteRenderer_CachedRecHit_NF_YWrite
SpriteRenderer_CachedRecHit_NF_XOob:
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedRecHit_NF_XWrite
SpriteRenderer_CachedRecHit_NF_XZero:
    addq.w  #0x1, d0
    bra.s  SpriteRenderer_CachedRecHit_NF_XWrite

    /* H-flipped hit loop (V=0, H=1). */
SpriteRenderer_CachedRecHit_HFlip:
    subi.w  #0x9, d5
    movea.w  #SpriteSat_CoordinateMask, a0
SpriteRenderer_CachedRecHit_HFlipLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    addq.w  #0x2, a4
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d6, d0
    cmpa.w  d0, a0
    bcs.s  SpriteRenderer_CachedRecHit_HF_YOob
SpriteRenderer_CachedRecHit_HF_YWrite:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TileIndexAndFlipMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    neg.w  d0
    move.b  CachedSpritePiece_TaggedTileSource-CachedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0
    add.w  d5, d0
    cmpa.w  d0, a0
    bcs.s  SpriteRenderer_CachedRecHit_HF_XOob
    tst.w  d0
    beq.s  SpriteRenderer_CachedRecHit_HF_XZero
SpriteRenderer_CachedRecHit_HF_XWrite:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_CachedRecHit_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedRecHit_HFlipLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedRecHit_HF_YOob:
    clr.w  d0
    bra.s  SpriteRenderer_CachedRecHit_HF_YWrite
SpriteRenderer_CachedRecHit_HF_XOob:
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedRecHit_HF_XWrite
SpriteRenderer_CachedRecHit_HF_XZero:
    addq.w  #0x1, d0
    bra.s  SpriteRenderer_CachedRecHit_HF_XWrite

    /* Cold V-flipped hit path (V=1). */
SpriteRenderer_CachedRecHit_VFlip:
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_CachedRecHit_VHFlip
    lea.l  SpriteRenderer_CachedRecHit_WriteX(pc), a0
    bra.s  SpriteRenderer_CachedRecHit_VLoop
SpriteRenderer_CachedRecHit_VHFlip:
    lea.l  SpriteRenderer_CachedRecHit_HFlippedX(pc), a0
    subi.w  #0x9, d5
SpriteRenderer_CachedRecHit_VLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    addq.w  #0x2, a4
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    neg.w  d0
    move.w  d4, d1
    lsr.w  #0x5, d1
    andi.w  #0x18, d1
    addi.w  #0x9, d1
    sub.w  d1, d0
    add.w  d6, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_CachedRecHit_YReady
    clr.w  d0
SpriteRenderer_CachedRecHit_YReady:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TileIndexAndFlipMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    jmp  (a0)
SpriteRenderer_CachedRecHit_HFlippedX:
    neg.w  d0
    move.b  CachedSpritePiece_TaggedTileSource-CachedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0
SpriteRenderer_CachedRecHit_WriteX:
    add.w  d5, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_CachedRecHit_NormalizeX
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
SpriteRenderer_CachedRecHit_NormalizeX:
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedRecHit_XReady
    addq.w  #0x1, d0
SpriteRenderer_CachedRecHit_XReady:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_CachedRecHit_VDone
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedRecHit_VLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedRecHit_VDone:
    move.w  a3, SpriteBucket_Tails(a1)
    .else
SpriteRenderer_CachedRecordAttributes_Return:
    .endif
    rts
    .if GH_FIX_SPRITE_CACHE_FULL && (GH_OPTIMIZE == 0)
/* Fix: when the SAT fills before every piece is emitted, forget the cached
 * frame so the next frame emits and uploads it again. The original kept the
 * frame marked cached, so the skipped pieces' tiles were never uploaded and
 * the sprite showed whatever tiles VRAM held. Room comes from four branches
 * in the two emitters that no longer need word offsets. The optimized build
 * makes the same check in the callers. */
SpriteRenderer_CachedPieces_SatFull:
    clr.l  recCachedMappingFrame(a5)
    rts
    nop  /* keeps the module at its original size */
    .endif

/*
 * Cached variant retaining piece palette bits BEFORE XOR with record attributes.
 * This is not palette replacement: record palette/flip bits toggle piece bits.
 * @input A5 render record; initialized priority buckets
 * @input A4 cached piece stream ending at attributes bit 15
 * @input A2 writable tagged-source list; no local capacity guard
 * @input A3 next SAT row
 * @input D4 emitted count in low byte, 0..80
 * @output A2 source cursor, four bytes per emitted piece
 * @output A3 SAT cursor, eight bytes per emitted piece
 * @output A4 piece cursor, eight bytes per emitted piece
 * @output D4 count in low byte; size byte replaces bits 8..15 when emitted
 * @trash D0-D3 D5-D7 A0-A1
 * @preserve A5-A6
 * @effect SAT rows, bucket link/tail and tagged sources; caller queues cache DMA
 * @note Same fixed A0 flip callback, truncation and cursor rules as RecordAttributes.
 *       Upper SR unchanged; CCR/X variable.
 */
SpriteRenderer_EmitCachedPiecesPreservePalette:
    move.w  recTileAttributes(a5), d7
    move.w  d7, d2
    andi.w  #VDP_TileAttributeMask, d7
    andi.w  #VDP_TileIndexMask, d2
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    tst.b  recRenderPositionFlags(a5)
    .if GH_FIX_SPRITE_CACHE_FULL
    bmi.s  SpriteRenderer_CachedPreservePalette_SelectFlipPath
    .else
    bmi.opt  SpriteRenderer_CachedPreservePalette_SelectFlipPath
    .endif
    add.w  ScreenShakeXOffset.w, d6
SpriteRenderer_CachedPreservePalette_SelectFlipPath:
    move.b  recRenderPriorityBucket(a5), d0
    .if GH_OPTIMIZE
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    .else
    andi.w  #SpritePriority_ByteOffsetMask, d0
    .endif
    movea.w  d0, a1
    .if GH_OPTIMIZE
    movea.w  SpriteBucket_Tails(a1), a0
    .else
    movea.w  SpriteRendererPriorityBucketTails(a1), a0
    .endif
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a0)
    .if GH_OPTIMIZE
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.w  SpriteRenderer_TruncatedMapping
    .endif
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_CachedPreservePalette_HFlip
    lea.l  SpriteRenderer_CachedPreservePalette_WriteX(pc), a0
    bra.s  SpriteRenderer_CachedPreservePalette_Loop
SpriteRenderer_CachedPreservePalette_HFlip:
    lea.l  SpriteRenderer_CachedPreservePalette_HFlippedX(pc), a0
    subi.w  #0x9, d5
SpriteRenderer_CachedPreservePalette_Loop:
    .if GH_OPTIMIZE == 0
    cmpi.b  #SpriteSat_MaxEntries, d4
    .if GH_FIX_SPRITE_CACHE_FULL
    bge.s  SpriteRenderer_CachedPieces_SatFull
    .else
    bge.s  SpriteRenderer_CachedPreservePalette_Return
    .endif
    .endif
    move.w  (a4)+, d3
    move.l  (a4)+, d0
    move.l  d0, (a2)+
    swap  d0
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    btst  #VDP_TileVFlipBit, d7
    beq.s  SpriteRenderer_CachedPreservePalette_WriteY
    neg.w  d0
    move.w  d4, d1
    lsr.w  #0x5, d1
    andi.w  #0x18, d1
    addi.w  #0x9, d1
    sub.w  d1, d0
SpriteRenderer_CachedPreservePalette_WriteY:
    add.w  d6, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    .if GH_FIX_SPRITE_CACHE_FULL
    bcs.s  SpriteRenderer_CachedPreservePalette_YReady
    .else
    bcs.opt  SpriteRenderer_CachedPreservePalette_YReady
    .endif
    clr.w  d0
SpriteRenderer_CachedPreservePalette_YReady:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    jmp  (a0)

SpriteRenderer_CachedPreservePalette_HFlippedX:
    neg.w  d0
    move.b  CachedSpritePiece_TaggedTileSource-CachedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0

SpriteRenderer_CachedPreservePalette_WriteX:
    add.w  d5, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_CachedPreservePalette_NormalizeX
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
SpriteRenderer_CachedPreservePalette_NormalizeX:
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedPreservePalette_XReady
    addq.w  #0x1, d0
SpriteRenderer_CachedPreservePalette_XReady:
    move.w  d0, (a3)+
    add.w  d3, d3
    .if GH_OPTIMIZE
    bcs.s  SpriteRenderer_CachedPreservePalette_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedPreservePalette_Loop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedPreservePalette_Done:
    move.w  a3, SpriteBucket_Tails(a1)
    rts
    .else
    bcc.s  SpriteRenderer_CachedPreservePalette_Loop
    move.w  a3, SpriteRendererPriorityBucketTails(a1)
    .endif

    .if GH_OPTIMIZE
/* Cache-hit fast path: skips recCachedTileSourceList writes, splits V=0 H=0/H=1 loops. */
SpriteRenderer_EmitCachedPiecesPreservePalette_Hit:
    move.w  recTileAttributes(a5), d7
    move.w  d7, d2
    andi.w  #VDP_TileAttributeMask, d7
    andi.w  #VDP_TileIndexMask, d2
    move.w  recScreenX(a5), d5
    move.w  recScreenY(a5), d6
    tst.b  recRenderPositionFlags(a5)
    bmi.s  SpriteRenderer_CachedPalHit_SelectFlipPath
    add.w  ScreenShakeXOffset.w, d6
SpriteRenderer_CachedPalHit_SelectFlipPath:
    move.b  recRenderPriorityBucket(a5), d0
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    movea.w  d0, a1
    movea.w  SpriteBucket_Tails(a1), a0
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a0)
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.w  SpriteRenderer_TruncatedMapping
    btst  #VDP_TileVFlipBit, d7
    bne.w  SpriteRenderer_CachedPalHit_VFlip
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_CachedPalHit_HFlip
    /* Unflipped hit loop (V=0, H=0). */
    move.w  #SpriteSat_CoordinateLimit, d1
SpriteRenderer_CachedPalHit_NoFlipLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    addq.w  #0x2, a4
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d6, d0
    cmp.w  d1, d0
    bcc.s  SpriteRenderer_CachedPalHit_NF_YOob
SpriteRenderer_CachedPalHit_NF_YWrite:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d5, d0
    cmp.w  d1, d0
    bcc.s  SpriteRenderer_CachedPalHit_NF_XOob
    tst.w  d0
    beq.s  SpriteRenderer_CachedPalHit_NF_XZero
SpriteRenderer_CachedPalHit_NF_XWrite:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_CachedPalHit_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedPalHit_NoFlipLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedPalHit_Done:
    move.w  a3, SpriteBucket_Tails(a1)
    rts
SpriteRenderer_CachedPalHit_NF_YOob:
    clr.w  d0
    bra.s  SpriteRenderer_CachedPalHit_NF_YWrite
SpriteRenderer_CachedPalHit_NF_XOob:
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedPalHit_NF_XWrite
SpriteRenderer_CachedPalHit_NF_XZero:
    addq.w  #0x1, d0
    bra.s  SpriteRenderer_CachedPalHit_NF_XWrite

    /* H-flipped hit loop (V=0, H=1). */
SpriteRenderer_CachedPalHit_HFlip:
    subi.w  #0x9, d5
    movea.w  #SpriteSat_CoordinateMask, a0
SpriteRenderer_CachedPalHit_HFlipLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    addq.w  #0x2, a4
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    add.w  d6, d0
    cmpa.w  d0, a0
    bcs.s  SpriteRenderer_CachedPalHit_HF_YOob
SpriteRenderer_CachedPalHit_HF_YWrite:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    neg.w  d0
    move.b  CachedSpritePiece_TaggedTileSource-CachedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0
    add.w  d5, d0
    cmpa.w  d0, a0
    bcs.s  SpriteRenderer_CachedPalHit_HF_XOob
    tst.w  d0
    beq.s  SpriteRenderer_CachedPalHit_HF_XZero
SpriteRenderer_CachedPalHit_HF_XWrite:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_CachedPalHit_Done
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedPalHit_HFlipLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedPalHit_HF_YOob:
    clr.w  d0
    bra.s  SpriteRenderer_CachedPalHit_HF_YWrite
SpriteRenderer_CachedPalHit_HF_XOob:
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedPalHit_HF_XWrite
SpriteRenderer_CachedPalHit_HF_XZero:
    addq.w  #0x1, d0
    bra.s  SpriteRenderer_CachedPalHit_HF_XWrite

    /* Cold V-flipped hit path (V=1). */
SpriteRenderer_CachedPalHit_VFlip:
    btst  #VDP_TileHFlipBit, d7
    bne.s  SpriteRenderer_CachedPalHit_VHFlip
    lea.l  SpriteRenderer_CachedPalHit_WriteX(pc), a0
    bra.s  SpriteRenderer_CachedPalHit_VLoop
SpriteRenderer_CachedPalHit_VHFlip:
    lea.l  SpriteRenderer_CachedPalHit_HFlippedX(pc), a0
    subi.w  #0x9, d5
SpriteRenderer_CachedPalHit_VLoop:
    move.w  (a4)+, d3
    move.w  (a4)+, d0
    addq.w  #0x2, a4
    move.b  d4, d0
    move.w  d0, d4
    move.b  (a4)+, d0
    ext.w  d0
    neg.w  d0
    move.w  d4, d1
    lsr.w  #0x5, d1
    andi.w  #0x18, d1
    addi.w  #0x9, d1
    sub.w  d1, d0
    add.w  d6, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_CachedPalHit_YReady
    clr.w  d0
SpriteRenderer_CachedPalHit_YReady:
    move.w  d0, (a3)+
    addq.b  #0x1, d4
    move.w  d4, (a3)+
    move.w  d3, d0
    andi.w  #VDP_TilePriorityClearMask, d0
    eor.w  d7, d0
    add.w  d2, d0
    move.w  d0, (a3)+
    move.b  (a4)+, d0
    ext.w  d0
    jmp  (a0)
SpriteRenderer_CachedPalHit_HFlippedX:
    neg.w  d0
    move.b  CachedSpritePiece_TaggedTileSource-CachedSpritePiece_EntryBytes(a4), d1
    add.w  d1, d1
    andi.w  #0x18, d1
    sub.w  d1, d0
SpriteRenderer_CachedPalHit_WriteX:
    add.w  d5, d0
    cmpi.w  #SpriteSat_CoordinateLimit, d0
    bcs.s  SpriteRenderer_CachedPalHit_NormalizeX
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
SpriteRenderer_CachedPalHit_NormalizeX:
    andi.w  #SpriteSat_CoordinateMask, d0
    bne.s  SpriteRenderer_CachedPalHit_XReady
    addq.w  #0x1, d0
SpriteRenderer_CachedPalHit_XReady:
    move.w  d0, (a3)+
    add.w  d3, d3
    bcs.s  SpriteRenderer_CachedPalHit_VDone
    cmpi.b  #SpriteSat_MaxEntries, d4
    blt.s  SpriteRenderer_CachedPalHit_VLoop
    bra.w  SpriteRenderer_TruncatedMapping
SpriteRenderer_CachedPalHit_VDone:
    move.w  a3, SpriteBucket_Tails(a1)
    .else
SpriteRenderer_CachedPreservePalette_Return:
    .endif
    rts

/*
 * Load/advance six-byte appearance rows at an explicit A0 base. Payload.l writes
 * +$08: single size/delay/X/Y or a mapping pointer, depending on the record.
 * A negative payload links to a signed low-word byte offset from the SAME base.
 * @input A0 descriptor base
 * @input A5 record with byte timer / word descriptor offset
 * @trash D0-D1
 * @preserve D2-D7 A0-A6
 * @effect Zero timer reloads; $FF holds; other values decrement and advance at
 *         zero. Loaded payload also installs +$09's next timer byte.
 * @note Keeps old priority then XORs the row's full tile word (priority may flip).
 *       No pause gate, implicit base load or link check; upper SR unchanged.
 *       CCR from last offset MOVE on load, CMP/SUB on hold/tick; X variable.
 */
SpriteMapping_AdvancePreserveHighBit:
    move.b  recMappingAdvanceTimer(a5), d0
    beq.opt  SpriteMapping_PreserveHighBit_LoadCurrent
    cmpi.b  #0xFF, d0
    beq.opt  SpriteMapping_PreserveHighBit_Return
    subq.b  #0x1, recMappingAdvanceTimer(a5)
    beq.opt  SpriteMapping_PreserveHighBit_Advance
SpriteMapping_PreserveHighBit_Return:
    rts
SpriteMapping_PreserveHighBit_LoadCurrent:
    move.w  recMappingDescriptorOffset(a5), d0
    bra.opt  SpriteMapping_PreserveHighBit_Resolve
SpriteMapping_PreserveHighBit_FollowLink:
    move.w  d1, d0
    bra.opt  SpriteMapping_PreserveHighBit_Resolve
SpriteMapping_PreserveHighBit_Advance:
    move.w  recMappingDescriptorOffset(a5), d0
    addq.w  #SpriteAppearance_EntryBytes, d0
SpriteMapping_PreserveHighBit_Resolve:
    move.l  (a0, d0.w), d1
    bmi.s  SpriteMapping_PreserveHighBit_FollowLink
    move.l  d1, recRenderPayload(a5)
    move.w  SpriteAppearance_TileAttributes(a0, d0.w), d1
    andi.w  #VDP_TilePriority, recTileAttributes(a5)
    eor.w  d1, recTileAttributes(a5)
    move.w  d0, recMappingDescriptorOffset(a5)
    rts

/*
 * Same appearance-row protocol, replacing the full tile word. Projectile scripts
 * supply single-sprite payloads and may retire their record after a $FF hold.
 * @input A0 descriptor base
 * @input A5 record
 * @trash D0-D1
 * @preserve D2-D7 A0-A6
 * @effect Timer/offset/render payload/tile fields only; no renderer or DMA call
 * @note Same link, pause and CCR boundaries as AdvancePreserveHighBit.
 */
SpriteMapping_AdvanceReplaceTile:
    move.b  recMappingAdvanceTimer(a5), d0
    beq.opt  SpriteMapping_ReplaceTile_LoadCurrent
    cmpi.b  #0xFF, d0
    beq.opt  SpriteMapping_ReplaceTile_Return
    subq.b  #0x1, recMappingAdvanceTimer(a5)
    beq.opt  SpriteMapping_ReplaceTile_Advance
SpriteMapping_ReplaceTile_Return:
    rts
SpriteMapping_ReplaceTile_LoadCurrent:
    move.w  recMappingDescriptorOffset(a5), d0
    bra.opt  SpriteMapping_ReplaceTile_Resolve
SpriteMapping_ReplaceTile_FollowLink:
    move.w  d1, d0
    bra.opt  SpriteMapping_ReplaceTile_Resolve
SpriteMapping_ReplaceTile_Advance:
    move.w  recMappingDescriptorOffset(a5), d0
    addq.w  #SpriteAppearance_EntryBytes, d0
SpriteMapping_ReplaceTile_Resolve:
    move.l  (a0, d0.w), d1
    bmi.s  SpriteMapping_ReplaceTile_FollowLink
    move.l  d1, recRenderPayload(a5)
    move.w  SpriteAppearance_TileAttributes(a0, d0.w), recTileAttributes(a5)
    move.w  d0, recMappingDescriptorOffset(a5)
    rts

/*
 * Append nonempty raw SAT streams. Input link byte selects a priority bucket;
 * it is replaced by the next hardware index, not copied as a hardware link.
 * @input A0 eight-byte rows followed by a $FFFF Y word; initialized frame state
 * @output A0 unchanged
 * @trash D0 D4 A1-A4
 * @preserve D1-D3 D5-D7 A5-A6
 * @effect SAT/bucket tails/count/cursor; no animation/queue/port or SR writes
 * @note Capacity tested before each row, sentinel only AFTER copying a row.
 *       A bare sentinel is not an empty input. Final NZVC from emitted-count
 *       MOVE; X from last byte increment (or unchanged on capacity exit).
 */
SpriteRenderer_AppendRawEntries:
    movea.l  a0, a4
    move.b  SpriteRendererEmittedEntryCount.w, d4
    movea.w  SpriteRendererSatWriteCursor.w, a3
SpriteRenderer_AppendRawEntriesLoop:
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.s  SpriteRenderer_AppendRawEntriesFinish
    move.l  (a0)+, (a3)+
    move.b  -(a3), d0
    .if GH_OPTIMIZE
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    .else
    andi.w  #SpritePriority_ByteOffsetMask, d0
    .endif
    movea.w  d0, a1
    .if GH_OPTIMIZE
    movea.w  SpriteBucket_Tails(a1), a2
    .else
    movea.w  SpriteRendererPriorityBucketTails(a1), a2
    .endif
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a2)
    addq.b  #0x1, d4
    move.b  d4, (a3)+
    move.l  (a0)+, (a3)+
    .if GH_OPTIMIZE
    move.w  a3, SpriteBucket_Tails(a1)
    .else
    move.w  a3, SpriteRendererPriorityBucketTails(a1)
    .endif
    cmpi.w  #SpriteSat_End, (a0)
    bne.s  SpriteRenderer_AppendRawEntriesLoop
SpriteRenderer_AppendRawEntriesFinish:
    move.w  a3, SpriteRendererSatWriteCursor.w
    move.b  d4, SpriteRendererEmittedEntryCount.w
    movea.l  a4, a0
    rts

/*
 * Unrooted normalized raw variant. Applies ScreenShakeXOffset to Y unconditionally.
 * @input A0 nonempty SAT stream and initialized frame state
 * @output A0 unchanged
 * @trash D0 D4-D6 A1-A4
 * @preserve D1-D3 D7 A5-A6
 * @effect SAT/buckets/count/cursor; same sentinel/capacity boundary as raw path
 * @note Out-of-range axes clear Y; X wraps to nine bits and zero becomes one.
 *       Upper SR unchanged; NZVC from final count MOVE, X path-dependent.
 */
SpriteRenderer_AppendPositionedEntries_Unreferenced:
    movea.l  a0, a4
    move.b  SpriteRendererEmittedEntryCount.w, d4
    movea.w  SpriteRendererSatWriteCursor.w, a3
SpriteRenderer_AppendPositionedEntriesLoop:
    cmpi.b  #SpriteSat_MaxEntries, d4
    bge.s  SpriteRenderer_AppendPositionedEntriesFinish
    move.b  SpriteSat_LinkByte(a0), d0
    .if GH_OPTIMIZE
    lsr.b  #0x1, d0
    andi.w  #SpriteBucket_TailOffsetMask, d0
    .else
    andi.w  #SpritePriority_ByteOffsetMask, d0
    .endif
    movea.w  d0, a1
    .if GH_OPTIMIZE
    movea.w  SpriteBucket_Tails(a1), a2
    .else
    movea.w  SpriteRendererPriorityBucketTails(a1), a2
    .endif
    move.b  d4, SpriteSat_LinkByte-SpriteSat_EntryBytes(a2)
    move.w  (a0), d6
    add.w  ScreenShakeXOffset.w, d6
    cmpi.w  #SpriteSat_CoordinateLimit, d6
    bcs.opt  SpriteRenderer_AppendPositionedEntriesWriteY
    clr.w  d6
SpriteRenderer_AppendPositionedEntriesWriteY:
    move.w  d6, (a3)+
    move.w  SpriteSat_SizeAndLink(a0), d0
    addq.b  #0x1, d4
    move.b  d4, d0
    move.w  d0, (a3)+
    move.w  SpriteSat_TileAttributes(a0), (a3)+
    move.w  SpriteSat_X(a0), d5
    cmpi.w  #SpriteSat_CoordinateLimit, d5
    bcs.opt  SpriteRenderer_AppendPositionedEntriesNormalizeX
    clr.w  SpriteSat_Y-SpriteSat_X(a3)
SpriteRenderer_AppendPositionedEntriesNormalizeX:
    andi.w  #SpriteSat_CoordinateMask, d5
    bne.s  SpriteRenderer_AppendPositionedEntriesWriteX
    addq.w  #0x1, d5
SpriteRenderer_AppendPositionedEntriesWriteX:
    move.w  d5, (a3)+
    .if GH_OPTIMIZE
    move.w  a3, SpriteBucket_Tails(a1)
    .else
    move.w  a3, SpriteRendererPriorityBucketTails(a1)
    .endif
    addq.w  #SpriteSat_EntryBytes, a0
    cmpi.w  #SpriteSat_End, (a0)
    bne.s  SpriteRenderer_AppendPositionedEntriesLoop
SpriteRenderer_AppendPositionedEntriesFinish:
    move.w  a3, SpriteRendererSatWriteCursor.w
    move.b  d4, SpriteRendererEmittedEntryCount.w
    movea.l  a4, a0
    rts
