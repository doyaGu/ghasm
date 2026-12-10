/* MODULE OWNERSHIP */
/* @module object_engine $01ABC8 $01ADFE */
/* @region m68k_code object_record_pools_update_and_build_active_list $01ABC8 $01ACCC */
/* @region m68k_code object_placement_select_primary_list $01ACCC $01ACDE */
/* @region m68k_code object_placement_select_alternate_list $01ACDE $01ACF0 */
/* @region m68k_code object_placement_process_pending $01ACF0 $01AD32 */
/* @region m68k_code object_placement_spawn_current $01AD32 $01AD86 */
/* @region m68k_code object_placement_find_empty_slot $01AD86 $01AD9A */
/* @region m68k_code object_placement_find_eviction_candidate $01AD9A $01ADB0 */
/* @region m68k_code object_record_clear_all_fields $01ADB0 $01ADC6 */
/* @region pointer_table object_placement_primary_list_by_stage $01ADC6 $01ADE2 */
/* @region pointer_table object_placement_alternate_list_by_stage $01ADE2 $01ADFE */
/* @external RecordHandlerDispatchTable $00054C */
/* @external AncientRuinsPrimaryObjectPlacementList $01AE0A */
/* @external AncientRuinsAlternateObjectPlacementList $01AE52 */
/* @external StageTableEmptyObjectPlacementList $01AFDE */
/* @external FlyingBattleshipObjectPlacementList $01AFE6 */
/* @external DicePalacePrimaryObjectPlacementList $01B08E */
/* @external DicePalaceAlternateObjectPlacementList $01B09E */
/* @external Stage5ObjectPlacementList $01B106 */
/* END MODULE OWNERSHIP */
/*
 * Main object lifecycle: consume camera-visible placements, update fixed A800,
 * dispatch the 64 main slots, then retire/publish/cull their base records.
 * Native stage tables select the placement front-end; selector handlers own
 * gameplay, graphics and child construction. Selector and list capacity remain
 * caller constraints. A full placement window retains its overflow probe.
 */

    .section .rom.object_engine,"ax",@progbits

    .global ObjectRecordPools_UpdateAndBuildActiveList
    .global ObjectPlacement_SelectAlternateList
    .global ObjectRecord_ClearBaseFields

    .extern RecordHandlerDispatchTable
    .extern AncientRuinsPrimaryObjectPlacementList
    .extern StageTableEmptyObjectPlacementList
    .extern FlyingBattleshipObjectPlacementList
    .extern DicePalacePrimaryObjectPlacementList
    .extern Stage5ObjectPlacementList
    .extern AncientRuinsAlternateObjectPlacementList
    .extern DicePalaceAlternateObjectPlacementList

    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/collision_fields.inc"
    .include "../gnu/objects/placement_fields.inc"
    .include "../gnu/objects/selectors.inc"

    .equ ObjectCull_MinX, 0x70
    .equ ObjectCull_Width, 0x160
    .equ ObjectCull_MinY, 0x40
    .equ ObjectCull_Height, 0x130
    .equ Placement_SpawnAheadPixels, 0x140
    .equ Placement_ScreenOrigin, 0x80
    .equ Placement_InhibitBitA, 6
    .equ Placement_InhibitBitB, 5
    .if GH_OPTIMIZE
    .equ ObjectRecordClear_BaseDbraSeed, ObjectRecordSize/32-1
    .equ ObjectPool_QuadBytes, ObjectRecordSize*4
    .equ ObjectPool_QuadLimit, MainObjectPoolEnd-ObjectPool_QuadBytes
    .else
    .equ ObjectRecordClear_BaseDbraSeed, ObjectRecordSize/16-1
    .endif

/*
 * Negative RuntimeControlFlags freezes the pass. Otherwise process placements,
 * update fixed A800 without appending it, then walk the 64 main-pool slots.
 * Contacts are cleared after each handler returns. Retirement precedes list
 * append; optional inclusive-bounds culling follows append and leaves a pointer
 * to the cleared slot. The list is a publication stream, not a live-slot census.
 * @input ActiveRecordListCursor.w append cursor initialized by frame caller
 * @trash D0-D7 A0-A6 (union of placement/record handlers and scheduler)
 * @effect decrements scene gate, updates living-player mask, spawns/dispatches
 *         records, clears contacts and retired/culled slots, publishes pointers
 * @note Main-pool handlers must return the current A5 and balance the stack;
 *       the fixed A800 call has no A5 wrapper either. Flying Battleship finale
 *       phase $20 can return B480; its post-handler clear/cull uses that view.
 *       Selectors are unchecked signed-word registry byte offsets. Direct
 *       scheduler code writes RAM only; selected handlers own queue/hardware
 *       effects. Paused return preserves GP/X and has NZVC=$8. Otherwise CCR
 *       is path-dependent; final A5 is MainObjectPoolEnd on native returns.
 *       Slots are tested on arrival, not snapshotted: later-slot children can
 *       update this pass, earlier-slot children wait. No post-handler selector
 *       recheck or generation check protects a published pointer.
 */
ObjectRecordPools_UpdateAndBuildActiveList:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ObjectPool_BeginFrame
    rts
ObjectPool_BeginFrame:
    move.w  ObjectPoolRetirementCountdown.w, d0
    bmi.opt  ObjectPool_UpdateLivingPlayerMask
    subq.w  #0x1, ObjectPoolRetirementCountdown.w
ObjectPool_UpdateLivingPlayerMask:
    move.b  ActivePlayerMask.w, LivingPlayerMask.w
    tst.w  Player1Vitality.w
    .if GH_OPTIMIZE
    bgt.s  ObjectPool_CheckPlayer2Vitality
    .else
    bmi.w  ObjectPool_ClearPlayer1LivingMaskBit
    bne.w  ObjectPool_CheckPlayer2Vitality
ObjectPool_ClearPlayer1LivingMaskBit:
    .endif
    bclr  #ActivePlayer1Bit, LivingPlayerMask.w
ObjectPool_CheckPlayer2Vitality:
    tst.w  Player2Vitality.w
    .if GH_OPTIMIZE
    bgt.s  ObjectPool_UpdateAuxiliaryAndMainRecords
    .else
    bmi.w  ObjectPool_ClearPlayer2LivingMaskBit
    bne.w  ObjectPool_UpdateAuxiliaryAndMainRecords
ObjectPool_ClearPlayer2LivingMaskBit:
    .endif
    bclr  #ActivePlayer2Bit, LivingPlayerMask.w
ObjectPool_UpdateAuxiliaryAndMainRecords:
    jsr  ObjectPlacement_ProcessPending(pc)
    vanilla_nop
/* Fixed record: never published. Post-handler work uses returned A5, which
 * finale phase $20 can leave at B480; BeginMainRecordPool installs C800 next. */
    lea.l  AuxiliaryObjectRecord.w, a5
    move.w  recType(a5), d0
    beq.opt  ObjectPool_BeginMainRecordPool
    movea.w  d0, a0
    movea.l  RecordHandlerDispatchTable(a0), a0
    jsr  (a0)
    clr.b  recCollisionStatus(a5)
    clr.b  recSolidContactFlags(a5)
    .if GH_OPTIMIZE
    move.b  recRenderState(a5), d0
    andi.b  #(1<<RecControl_RetireBit|1<<RecControl_CullOutsideExtendedBoundsBit), d0
    beq.s  ObjectPool_BeginMainRecordPool
    subq.b  #(1<<RecControl_CullOutsideExtendedBoundsBit), d0
    bne.s  ObjectPool_ClearAuxiliaryRecord
    .else
    btst  #RecControl_RetireBit, recRenderState(a5)
    bne.w  ObjectPool_ClearAuxiliaryRecord
    btst  #RecControl_CullOutsideExtendedBoundsBit, recRenderState(a5)
    beq.w  ObjectPool_BeginMainRecordPool
    .endif
    move.w  recScreenX(a5), d0
    subi.w  #ObjectCull_MinX, d0
    cmpi.w  #ObjectCull_Width, d0
    bhi.opt  ObjectPool_ClearAuxiliaryRecord
    move.w  recScreenY(a5), d0
    subi.w  #ObjectCull_MinY, d0
    cmpi.w  #ObjectCull_Height, d0
    bls.opt  ObjectPool_BeginMainRecordPool
ObjectPool_ClearAuxiliaryRecord:
    /* Clears the $60-byte prefix only; +$DA/$DC/$E0 cache extension survives. */
    jsr  ObjectRecord_ClearBaseFields(pc)
    vanilla_nop
/* Ascending sweep observes allocations and retirements made by earlier calls. */
ObjectPool_BeginMainRecordPool:
    lea.l  MainObjectPoolStart.w, a5
ObjectPool_UpdateMainRecordLoop:
    move.w  recType(a5), d0
    .if GH_OPTIMIZE
    beq.s  ObjectPool_SkipEmpty
ObjectPool_DispatchActive:
    .else
    beq.w  ObjectPool_AdvanceMainRecord
    .endif
    movea.w  d0, a0
    movea.l  RecordHandlerDispatchTable(a0), a0
    jsr  (a0)
    clr.b  recCollisionStatus(a5)
    clr.b  recSolidContactFlags(a5)
    .if GH_OPTIMIZE
/* A later handler may reuse a culled slot through its published address. */
    move.b  recRenderState(a5), d0
    btst  #RecControl_RetireBit, d0
    bne.s  ObjectPool_ClearMainRecord
    .else
    btst  #RecControl_RetireBit, recRenderState(a5)
    bne.w  ObjectPool_ClearMainRecord
/* Publish before culling; a cleared slot's short pointer remains in the list. */
    .endif
    movea.w  ActiveRecordListCursor.w, a0
    move.w  a5, (a0)+
    move.w  a0, ActiveRecordListCursor.w
    .if GH_OPTIMIZE
    btst  #RecControl_CullOutsideExtendedBoundsBit, d0
    .else
    btst  #RecControl_CullOutsideExtendedBoundsBit, recRenderState(a5)
    .endif
    beq.opt  ObjectPool_AdvanceMainRecord
    move.w  recScreenX(a5), d0
    subi.w  #ObjectCull_MinX, d0
    cmpi.w  #ObjectCull_Width, d0
    bhi.opt  ObjectPool_ClearMainRecord
    move.w  recScreenY(a5), d0
    subi.w  #ObjectCull_MinY, d0
    cmpi.w  #ObjectCull_Height, d0
    .if GH_OPTIMIZE
    bhi.s  ObjectPool_ClearMainRecord
    .else
    bls.w  ObjectPool_AdvanceMainRecord
ObjectPool_ClearMainRecord:
    jsr  ObjectRecord_ClearBaseFields(pc)
    nop
    .endif
ObjectPool_AdvanceMainRecord:
    lea.l  ObjectRecordSize(a5), a5
    cmpa.w  #MainObjectPoolEnd, a5
    bcs.s  ObjectPool_UpdateMainRecordLoop
    rts
    .if GH_OPTIMIZE
ObjectPool_ClearMainRecord:
    bsr.w  ObjectRecord_ClearBaseFields
    bra.s  ObjectPool_AdvanceMainRecord
/* Fast 4-slot OR-word empty-slot skipper: 0 extra cycles on active slots,
 * 19.5 cyc/slot across empty runs (vs 44 cyc/slot), exact ascending order. */
ObjectPool_SkipEmpty:
    lea.l  ObjectRecordSize(a5), a5
    cmpa.w  #ObjectPool_QuadLimit, a5
    bhi.s  ObjectPool_SkipTailCheck
ObjectPool_SkipEmptyQuad:
    move.w  recType(a5), d0
    or.w  ObjectRecordSize(a5), d0
    or.w  (2*ObjectRecordSize)(a5), d0
    or.w  (3*ObjectRecordSize)(a5), d0
    bne.s  ObjectPool_SkipFindInQuad
    lea.l  ObjectPool_QuadBytes(a5), a5
    cmpa.w  #ObjectPool_QuadLimit, a5
    bls.s  ObjectPool_SkipEmptyQuad
ObjectPool_SkipTailCheck:
    cmpa.w  #MainObjectPoolEnd, a5
    bcs.w  ObjectPool_UpdateMainRecordLoop
    rts
ObjectPool_SkipFindInQuad:
    move.w  recType(a5), d0
    bne.w  ObjectPool_DispatchActive
    lea.l  ObjectRecordSize(a5), a5
    move.w  recType(a5), d0
    bne.w  ObjectPool_DispatchActive
    lea.l  ObjectRecordSize(a5), a5
    move.w  recType(a5), d0
    bne.w  ObjectPool_DispatchActive
    lea.l  ObjectRecordSize(a5), a5
    move.w  recType(a5), d0
    bra.w  ObjectPool_DispatchActive
    .endif

/*
 * Install the primary stage-list head. No maintained-source caller currently
 * invokes this private entry; loaders also install primary heads directly.
 * @input StageSelectionOffset.w byte offset $00/$04/.../$18
 * @output D0.w stage offset (incoming high word retained)
 * @output A0.l ObjectPlacement_PrimaryListByStageTable
 * @trash D0 A0
 * @effect replaces ObjectPlacementListCursor; no record/queue/hardware writes
 * @note No bounds check. X is preserved; NZVC describes installed pointer.
 */
ObjectPlacement_SelectPrimaryList:
    move.w  StageSelectionOffset.w, d0
    lea.l  ObjectPlacement_PrimaryListByStageTable(pc), a0
    vanilla_nop
    move.l  (a0, d0.w), ObjectPlacementListCursor.w
    rts

/*
 * Install the alternate stage-list head, replacing any prior interior cursor.
 * Ancient Ruins and Dice Palace invoke this entry after their loader setup.
 * @input StageSelectionOffset.w byte offset $00/$04/.../$18
 * @output D0.w stage offset (incoming high word retained)
 * @output A0.l ObjectPlacement_AlternateListByStageTable
 * @trash D0 A0
 * @effect replaces ObjectPlacementListCursor; no record/queue/hardware writes
 * @note No bounds check. X is preserved; NZVC describes installed pointer.
 */
ObjectPlacement_SelectAlternateList:
    move.w  StageSelectionOffset.w, d0
    lea.l  ObjectPlacement_AlternateListByStageTable(pc), a0
    vanilla_nop
    move.l  (a0, d0.w), ObjectPlacementListCursor.w
    rts

/*
 * Consume in authored pointer order through signed camera X+$140. Either scene
 * inhibit bit or negative X velocity stops the entire front-end. There is no
 * sentinel opcode: camera $7EBF reaches the $7FFF X marker and reads beyond
 * its two words as if it were a constructor. Word wrap also changes the frontier.
 * @input ObjectPlacementListCursor.l valid pointer list and constructor records
 * @trash D0 D1 D7 A0 A4 A5
 * @effect attempts every reached constructor and advances cursor even on full
 *         allocation; no queue/hardware writes. Stops at first future pointer.
 * @note No public success/CCR result; inhibited paths retain all GP registers.
 *       Velocity test reads the integer high word of the 16.16 X term.
 */
ObjectPlacement_ProcessPending:
    btst  #Placement_InhibitBitA, SceneEventFlags.w
    bne.opt  ObjectPlacement_Return
    btst  #Placement_InhibitBitB, SceneEventFlags.w
    bne.opt  ObjectPlacement_Return
    tst.w  SceneCamera_PlaneA_VelocityX.w
    bmi.opt  ObjectPlacement_Return
ObjectPlacement_ProcessVisible:
    move.w  SceneCamera_PlaneA_X.w, d7
    addi.w  #Placement_SpawnAheadPixels, d7
    movea.l  ObjectPlacementListCursor.w, a4
    movea.l  (a4), a4
    cmp.w  (a4), d7
    blt.opt  ObjectPlacement_Return
    jsr  ObjectPlacement_SpawnCurrent(pc)
    vanilla_nop
    addi.l  #PlacementListEntrySize, ObjectPlacementListCursor.w
    bra.s  ObjectPlacement_ProcessVisible
ObjectPlacement_Return:
    rts

/*
 * Construct one placement: probe its window, retain the overflow eviction
 * fallback, clear the chosen base record, then seed type/parameter and position.
 * @input A4.l twelve-byte placement; pool words become sign-extended addresses
 * @trash D0 D1 A0 A5
 * @effect success clears $60 bytes and installs integer X/Y with zero fractions;
 *         failure writes no record. A4 and D2-D7/A1-A3/A6 are retained.
 * @note Success: A0=A5+$60, D0.l=screen X (zero high word), D1.w=screen Y
 *       (incoming high word retained), NZVC=$4; X is the Y-origin add carry.
 *       Failure: A5 advances past overflow probe, A0 retains stop, D0/D1 retain
 *       inputs, Z=0. Not a uniform returned-slot/CCR interface.
 */
ObjectPlacement_SpawnCurrent:
    movea.w  PlacementFirstRecord(a4), a5
    movea.w  PlacementEndRecord(a4), a0
    .if GH_FIX_PLACEMENT_EVICTION
/* Fix: restart the eviction search at the window's first record. The original
 * searched on from where the empty-slot scan stopped, so it replaced a $00D8
 * object outside the placement window (for example $CE00 for $CB00..$CDA0). */
.LFix_PlacementEviction:
    jsr  ObjectPlacement_FindEmptySlot(pc)
    beq.s  ObjectPlacement_InitializeRecord
    movea.w  PlacementFirstRecord(a4), a5
    jsr  ObjectPlacement_FindEvictionCandidate(pc)
    bne.s  ObjectPlacement_SpawnReturn
    fix_pad .LFix_PlacementEviction, 20
    .else
    jsr  ObjectPlacement_FindEmptySlot(pc)
    .if GH_OPTIMIZE
    beq.s  ObjectPlacement_InitializeRecord
    .else
    nop
    beq.w  ObjectPlacement_InitializeRecord
    .endif
/*
 * Empty-slot failure leaves A5 at/past the stop address. The shipped code does
 * not restore the range's first candidate: eviction probes that overflow slot
 * for selector $00D8, rather than rescanning the requested placement window.
 */
    jsr  ObjectPlacement_FindEvictionCandidate(pc)
    .if GH_OPTIMIZE
    bne.s  ObjectPlacement_SpawnReturn
    .else
    nop
    bne.w  ObjectPlacement_SpawnReturn
    .endif
    .endif
ObjectPlacement_InitializeRecord:
    jsr  ObjectRecord_ClearBaseFields(pc)
    vanilla_nop
    move.w  PlacementObjectSelector(a4), recType(a5)
    move.w  PlacementParameter(a4), recObjectParameter(a5)
    move.w  PlacementWorldX(a4), d0
    sub.w  SceneCamera_PlaneA_X.w, d0
    addi.w  #Placement_ScreenOrigin, d0
    move.w  d0, recScreenX(a5)
    clr.w  recScreenXFraction(a5)
    move.w  PlacementWorldY(a4), d1
    sub.w  SceneCamera_PlaneA_Y.w, d1
    addi.w  #Placement_ScreenOrigin, d1
    move.w  d1, recScreenY(a5)
    clr.w  recScreenYFraction(a5)
ObjectPlacement_SpawnReturn:
    rts

/*
 * Probe A5 once, then advance by $60 while below A0's exclusive stop. A fixed
 * first==stop range still probes one slot. Failure leaves A5 at/past the stop.
 * @input A5.l first candidate, A0.l exclusive stop after advancing
 * @output A5.l empty candidate on Z=1, at/past stop on Z=0
 * @trash A5
 * @note Read-only search. X preserved; success NZVC=$4, failure Z forced clear.
 */
ObjectPlacement_FindEmptySlot:
    tst.w  recType(a5)
    beq.opt  ObjectPlacement_FindEmptySlot_Return
    lea.l  ObjectRecordSize(a5), a5
    cmpa.l  a0, a5
    bcs.s  ObjectPlacement_FindEmptySlot
    andi.b  #0xFB, ccr
ObjectPlacement_FindEmptySlot_Return:
    rts

/*
 * Probe the current cursor once for $00D8, then advance while below A0 stop.
 * The normal full-window caller arrives already at/past stop, so this can
 * replace a record outside the authored allocation window; it does not rescan.
 * @input A5.l current candidate, A0.l stop after advancing
 * @output A5.l selector-$00D8 candidate on Z=1, advanced cursor on Z=0
 * @trash A5
 * @note Read-only search. X preserved; success NZVC=$4, failure Z forced clear.
 */
ObjectPlacement_FindEvictionCandidate:
    cmpi.w  #ObjectSelector_EvictionCandidate, recType(a5)
    beq.opt  ObjectPlacement_FindEvictionCandidate_Return
    lea.l  ObjectRecordSize(a5), a5
    cmpa.l  a0, a5
    bcs.s  ObjectPlacement_FindEvictionCandidate
    andi.b  #0xFB, ccr
ObjectPlacement_FindEvictionCandidate_Return:
    rts

/*
 * Clear the $60-byte base record at A5, not the containing fixed-record block.
 * This makes a pool slot reusable but leaves player/A800 extensions intact.
 * D1 is the DBRA counter: its low word exits as $FFFF while its incoming
 * high word is preserved because MOVE.W initializes only the low half.
 * @input A5.l aligned writable $60-byte record
 * @output D0.l zero
 * @output D1.w $FFFF
 * @output A0.l A5+$60
 * @trash D0 D1 A0
 * @effect zeroes the $60-byte base fields, including selector; preserves A5,
 *         leaves NZVC=$4 and preserves X/upper SR. Fixed-record extensions are
 *         outside this clear; no queue/hardware writes.
 */
ObjectRecord_ClearBaseFields:
    movea.l  a5, a0
    moveq  #0x0, d0
    move.w  #ObjectRecordClear_BaseDbraSeed, d1
ObjectRecord_ClearBaseFieldsLoop:
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    .if GH_OPTIMIZE
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    move.l  d0, (a0)+
    .endif
    dbra  d1, ObjectRecord_ClearBaseFieldsLoop
    rts

/* Seven stage-offset slots; these native declarations are the editable heads. */

ObjectPlacement_PrimaryListByStageTable:
    .4byte  AncientRuinsPrimaryObjectPlacementList /* selector byte offset $00 */
    .4byte  StageTableEmptyObjectPlacementList /* selector byte offset $04 */
    .4byte  FlyingBattleshipObjectPlacementList /* selector byte offset $08 */
    .4byte  DicePalacePrimaryObjectPlacementList /* selector byte offset $0C */
    .4byte  Stage5ObjectPlacementList /* selector byte offset $10 */
    .4byte  AncientRuinsPrimaryObjectPlacementList /* selector byte offset $14 */
    .4byte  AncientRuinsPrimaryObjectPlacementList /* selector byte offset $18 */


ObjectPlacement_AlternateListByStageTable:
    .4byte  AncientRuinsAlternateObjectPlacementList /* selector byte offset $00 */
    .4byte  StageTableEmptyObjectPlacementList /* selector byte offset $04 */
    .4byte  FlyingBattleshipObjectPlacementList /* selector byte offset $08 */
    .4byte  DicePalaceAlternateObjectPlacementList /* selector byte offset $0C */
    .4byte  StageTableEmptyObjectPlacementList /* selector byte offset $10 */
    .4byte  StageTableEmptyObjectPlacementList /* selector byte offset $14 */
    .4byte  StageTableEmptyObjectPlacementList /* selector byte offset $18 */
