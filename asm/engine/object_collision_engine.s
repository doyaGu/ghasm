/* MODULE OWNERSHIP */
/* @module object_collision_engine $00B188 $00B94A */
/* @region m68k_code object_collision_run_frame $00B188 $00B1A6 */
/* @region m68k_code object_collision_build_lists $00B1A6 $00B250 */
/* @region m68k_code object_collision_append_dynamic_records $00B250 $00B260 */
/* @region m68k_code object_collision_classify_and_compute_bounds $00B260 $00B3F8 */
/* @region m68k_code object_collision_damage_list0_against_list3 $00B3F8 $00B532 */
/* @region m68k_code object_collision_damage_list2_against_list1 $00B532 $00B60E */
/* @region m68k_code object_collision_mutual_contacts $00B60E $00B6FA */
/* @region m68k_code object_collision_solid_contacts $00B6FA $00B764 */
/* @region m68k_code object_collision_subject_bounds_loader_table $00B764 $00B76C */
/* @region m68k_code object_collision_subject_bounds_loader_standard_entry $00B76C $00B770 */
/* @region m68k_code object_collision_subject_bounds_loader_custom_entry $00B770 $00B774 */
/* @region m68k_code object_collision_load_standard_subject_bounds $00B774 $00B786 */
/* @region m68k_code object_collision_load_custom_subject_bounds $00B786 $00B78C */
/* @region m68k_code object_collision_solid_contact_resolver_table $00B78C $00B798 */
/* @region m68k_code object_collision_solid_contact_resolver_standard_entry $00B798 $00B79C */
/* @region m68k_code object_collision_solid_contact_resolver_custom_entry $00B79C $00B7A0 */
/* @region m68k_code object_collision_resolve_standard_solid_contact $00B7A0 $00B93A */
/* @region m68k_code object_collision_run_custom_solid_callback $00B93A $00B94A */
/* @external PlayerSolidContact_Dispatch $012574 */
/* @external PlayerSolidContact_LoadCustomBounds $012558 */
/* END MODULE OWNERSHIP */
/*
 * Frame collision: publish eight record lists and flip-aware boxes, then run
 * mutual links, the two damage pairings, and solid response in that order.
 * All geometry is signed, inclusive, word-wrapped screen space. Player-owned
 * solid response is delegated; this owner has no art, queue or hardware output.
 */

    .section .rom.object_collision_engine,"ax",@progbits

    .global ObjectCollision_RunFrame

    .extern PlayerSolidContact_LoadCustomBounds
    .extern PlayerSolidContact_Dispatch

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/player_fields.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/collision_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/hardware/vdp.inc"

/*
 * Consume the previous update's active list after shared motion integration.
 * The fixed players and auxiliary record precede that list. Membership alone
 * selects records: no selector, retirement or generation check is made here.
 * A paused call leaves lists/counts/record fields untouched; NZVC=8, X retained.
 * An active call has path-dependent CCR/X, not a hit-result condition code.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect rebuild list counts/short links and participating record boxes/status
 * @effect publish contact/policy links, word vitality and solid/player motion
 * @note A6 and upper SR are retained; valid lists and mode 0/4 are unchecked
 * @note not inputs: A4 - the classifier loops back to (a4)+ only for the active list;
 *       the three fixed records enter it with D1=0
 */
ObjectCollision_RunFrame:
    tst.b  RuntimeControlFlags.w
    bpl.opt  ObjectCollision_RunFrame_Active
    rts
ObjectCollision_RunFrame_Active:
    bsr.opt  ObjectCollision_BuildListsAndBounds
    bsr.w  ObjectCollision_TestMutualContacts
    bsr.w  ObjectCollision_TestDamageList0AgainstList3
    bsr.w  ObjectCollision_TestDamageList2AgainstList1
    bra.w  ObjectCollision_TestSolidContacts

/* Eight $C0-byte arrays hold at most 96 short addresses each. Publication
   rewinds cursors and replaces counts, not array storage. No capacity check.
   When H-Int is hardware-disabled and HIntModeTableOffset is 0, A6 is unused
   by Level-4/Level-6 handlers and is saved/restored to hold List6 directly,
   freeing D6 to cache the tile H/V flip mask without swaps. */
ObjectCollision_BuildListsAndBounds:
    .if GH_OPTIMIZE
    tst.w  HIntModeTableOffset.w
    bne.w  ObjectCollision_BuildLists_HIntSafe
    btst  #VDP_Mode1_HIntEnabledBit, VdpRegisterCache_Mode1Value.w
    bne.w  ObjectCollision_BuildLists_HIntSafe
    move.l  a6, -(a7)
    move.l  #ObjectCollisionList0, d4
    lea.l  ObjectCollisionList1.w, a0
    lea.l  ObjectCollisionList2.w, a1
    lea.l  ObjectCollisionList3.w, a2
    lea.l  ObjectCollisionList4.w, a3
    move.l  #ObjectCollisionList5, d5
    lea.l  ObjectCollisionList6.w, a6
    move.l  #ObjectCollisionList7, d7
    lea.l  Player1Record.w, a5
    moveq  #0x0, d1
    bsr.s  ObjectCollision_ClassifyFast
    lea.l  Player2Record.w, a5
    moveq  #0x0, d1
    bsr.s  ObjectCollision_ClassifyFast
    lea.l  AuxiliaryObjectRecord.w, a5
    moveq  #0x0, d1
    bsr.s  ObjectCollision_ClassifyFast
    move.w  ActiveRecordCount.w, d1
    beq.s  ObjectCollision_BuildListsFast_Done
    subq.w  #0x1, d1
    lea.l  ActiveRecordList.w, a4
    bsr.s  ObjectCollision_ClassifyFastDynamicLoop
ObjectCollision_BuildListsFast_Done:
    move.w  a6, d6
    movea.l  (a7)+, a6
    bra.w  ObjectCollision_PublishCounts

ObjectCollision_ClassifyFastDynamicLoop:
    movea.w  (a4)+, a5
ObjectCollision_ClassifyFast:
    move.b  recCollisionMembership(a5), d0
    beq.w  ObjectCollision_ClassifyFast_NextRecord
    clr.b  recCollisionStatus(a5)
    swap  d1
    move.b  d0, d1
    move.b  recTileAttributes(a5), d6
    andi.b  #(1<<VDP_TileHFlipHighByteBit|1<<VDP_TileVFlipHighByteBit), d6
    move.w  recScreenX(a5), d2
    move.w  recScreenY(a5), d3
    andi.b  #CollisionPrimaryListMask, d0
    beq.w  ObjectCollision_ClassifyFast_OddLists
    /* Shift chain for even lists: bits 7(L0), 5(L2), 3(L4), 1(L6 -> A6). */
    bpl.s  ObjectCollision_Fast_CheckL2
    exg  d4, a0
    move.w  a5, (a0)+
    exg  d4, a0
ObjectCollision_Fast_CheckL2:
    add.b  d0, d0
    beq.s  ObjectCollision_Fast_PriBounds
    add.b  d0, d0
    bpl.s  ObjectCollision_Fast_CheckL4
    move.w  a5, (a1)+
ObjectCollision_Fast_CheckL4:
    add.b  d0, d0
    beq.s  ObjectCollision_Fast_PriBounds
    add.b  d0, d0
    bpl.s  ObjectCollision_Fast_CheckL6
    move.w  a5, (a3)+
ObjectCollision_Fast_CheckL6:
    add.b  d0, d0
    beq.s  ObjectCollision_Fast_PriBounds
    move.w  a5, (a6)+
ObjectCollision_Fast_PriBounds:
    tst.b  d6
    bne.s  ObjectCollision_Fast_PriFlipped
    move.b  recPrimaryBoundsLocalLeft(a5), d0
    ext.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsLeft(a5)
    move.b  recPrimaryBoundsLocalRight(a5), d0
    ext.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsRight(a5)
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsTop(a5)
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsBottom(a5)
    bra.s  ObjectCollision_ClassifyFast_OddLists
ObjectCollision_Fast_PriFlipped:
    cmpi.b  #(1<<VDP_TileHFlipHighByteBit), d6
    bne.w  ObjectCollision_Fast_PriVFlip
    move.b  recPrimaryBoundsLocalRight(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsLeft(a5)
    move.b  recPrimaryBoundsLocalLeft(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsRight(a5)
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsTop(a5)
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsBottom(a5)
ObjectCollision_ClassifyFast_OddLists:
    andi.b  #CollisionSecondaryListMask, d1
    beq.w  ObjectCollision_ClassifyFast_RestoreCounter
    /* Shift chain for odd lists: bits 6(L1), 4(L3), 2(L5), 0(L7). */
    add.b  d1, d1
    bpl.s  ObjectCollision_Fast_CheckL3
    move.w  a5, (a0)+
ObjectCollision_Fast_CheckL3:
    add.b  d1, d1
    beq.s  ObjectCollision_Fast_SecBounds
    add.b  d1, d1
    bpl.s  ObjectCollision_Fast_CheckL5
    move.w  a5, (a2)+
ObjectCollision_Fast_CheckL5:
    add.b  d1, d1
    beq.s  ObjectCollision_Fast_SecBounds
    add.b  d1, d1
    bpl.s  ObjectCollision_Fast_CheckL7
    exg  d5, a0
    move.w  a5, (a0)+
    exg  d5, a0
ObjectCollision_Fast_CheckL7:
    add.b  d1, d1
    beq.s  ObjectCollision_Fast_SecBounds
    exg  d7, a0
    move.w  a5, (a0)+
    exg  d7, a0
ObjectCollision_Fast_SecBounds:
    tst.b  d6
    bne.s  ObjectCollision_Fast_SecFlipped
    move.b  recSecondaryBoundsLocalLeft(a5), d1
    ext.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsLeft(a5)
    move.b  recSecondaryBoundsLocalRight(a5), d1
    ext.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsRight(a5)
    move.b  recSecondaryBoundsLocalTop(a5), d1
    ext.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsTop(a5)
    move.b  recSecondaryBoundsLocalBottom(a5), d1
    ext.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsBottom(a5)
    swap  d1
    dbra  d1, ObjectCollision_ClassifyFastDynamicLoop
    rts
ObjectCollision_Fast_SecFlipped:
    cmpi.b  #(1<<VDP_TileHFlipHighByteBit), d6
    bne.w  ObjectCollision_Fast_SecVFlip
    move.b  recSecondaryBoundsLocalRight(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsLeft(a5)
    move.b  recSecondaryBoundsLocalLeft(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsRight(a5)
    move.b  recSecondaryBoundsLocalTop(a5), d1
    ext.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsTop(a5)
    move.b  recSecondaryBoundsLocalBottom(a5), d1
    ext.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsBottom(a5)
ObjectCollision_ClassifyFast_RestoreCounter:
    swap  d1
ObjectCollision_ClassifyFast_NextRecord:
    dbra  d1, ObjectCollision_ClassifyFastDynamicLoop
    rts

ObjectCollision_Fast_PriVFlip:
    btst  #VDP_TileHFlipHighByteBit, d6
    beq.s  ObjectCollision_Fast_PriVFlip_HUnflipped
    move.b  recPrimaryBoundsLocalRight(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsLeft(a5)
    move.b  recPrimaryBoundsLocalLeft(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsRight(a5)
    bra.s  ObjectCollision_Fast_PriVFlip_Vert
ObjectCollision_Fast_PriVFlip_HUnflipped:
    move.b  recPrimaryBoundsLocalLeft(a5), d0
    ext.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsLeft(a5)
    move.b  recPrimaryBoundsLocalRight(a5), d0
    ext.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsRight(a5)
ObjectCollision_Fast_PriVFlip_Vert:
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsTop(a5)
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsBottom(a5)
    bra.w  ObjectCollision_ClassifyFast_OddLists

ObjectCollision_Fast_SecVFlip:
    btst  #VDP_TileHFlipHighByteBit, d6
    beq.s  ObjectCollision_Fast_SecVFlip_HUnflipped
    move.b  recSecondaryBoundsLocalRight(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsLeft(a5)
    move.b  recSecondaryBoundsLocalLeft(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsRight(a5)
    bra.s  ObjectCollision_Fast_SecVFlip_Vert
ObjectCollision_Fast_SecVFlip_HUnflipped:
    move.b  recSecondaryBoundsLocalLeft(a5), d1
    ext.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsLeft(a5)
    move.b  recSecondaryBoundsLocalRight(a5), d1
    ext.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsRight(a5)
ObjectCollision_Fast_SecVFlip_Vert:
    move.b  recSecondaryBoundsLocalBottom(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsTop(a5)
    move.b  recSecondaryBoundsLocalTop(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsBottom(a5)
    bra.w  ObjectCollision_ClassifyFast_RestoreCounter

ObjectCollision_BuildLists_HIntSafe:
    .endif
    move.l  #ObjectCollisionList0, d4
    lea.l  ObjectCollisionList1.w, a0
    lea.l  ObjectCollisionList2.w, a1
    lea.l  ObjectCollisionList3.w, a2
    lea.l  ObjectCollisionList4.w, a3
    move.l  #ObjectCollisionList5, d5
    move.l  #ObjectCollisionList6, d6
    move.l  #ObjectCollisionList7, d7
    lea.l  Player1Record.w, a5
    .if GH_OPTIMIZE
    moveq  #0x0, d1
    .else
    move.w  #0x0, d1
    .endif
    bsr.opt  ObjectCollision_ClassifyAndComputeBounds
    lea.l  Player2Record.w, a5
    .if GH_OPTIMIZE
    moveq  #0x0, d1
    .else
    move.w  #0x0, d1
    .endif
    bsr.opt  ObjectCollision_ClassifyAndComputeBounds
    lea.l  AuxiliaryObjectRecord.w, a5
    .if GH_OPTIMIZE
    moveq  #0x0, d1
    bsr.s  ObjectCollision_ClassifyAndComputeBounds
    bsr.s  ObjectCollision_AppendDynamicRecords
ObjectCollision_PublishCounts:
    .else
    move.w  #0x0, d1
    bsr.w  ObjectCollision_ClassifyAndComputeBounds
    bsr.w  ObjectCollision_AppendDynamicRecords
    .endif
    subi.w  #ObjectCollisionList0, d4
    lsr.w  #0x1, d4
    move.w  d4, ObjectCollisionList0Count.w
    move.w  a0, d0
    subi.w  #ObjectCollisionList1, d0
    lsr.w  #0x1, d0
    move.w  d0, ObjectCollisionList1Count.w
    move.w  a1, d0
    subi.w  #ObjectCollisionList2, d0
    lsr.w  #0x1, d0
    move.w  d0, ObjectCollisionList2Count.w
    move.w  a2, d0
    subi.w  #ObjectCollisionList3, d0
    lsr.w  #0x1, d0
    move.w  d0, ObjectCollisionList3Count.w
    move.w  a3, d0
    subi.w  #ObjectCollisionList4, d0
    lsr.w  #0x1, d0
    move.w  d0, ObjectCollisionList4Count.w
    subi.w  #ObjectCollisionList5, d5
    lsr.w  #0x1, d5
    move.w  d5, ObjectCollisionList5Count.w
    subi.w  #ObjectCollisionList6, d6
    lsr.w  #0x1, d6
    move.w  d6, ObjectCollisionList6Count.w
    subi.w  #ObjectCollisionList7, d7
    lsr.w  #0x1, d7
    move.w  d7, ObjectCollisionList7Count.w
    rts
ObjectCollision_AppendDynamicRecords:
    move.w  ActiveRecordCount.w, d1
    beq.w  ObjectCollision_Classify_Return
    subq.w  #0x1, d1
    lea.l  ActiveRecordList.w, a4
ObjectCollision_ClassifyDynamicLoop:
    movea.w  (a4)+, a5
ObjectCollision_ClassifyAndComputeBounds:
    /* H-Int-safe fallback: never touches A6; D6 holds List6 cursor while
       D0[23:16] caches the tile-attribute high byte (H/V flip at bits 19/20). */
    move.b  recCollisionMembership(a5), d0
    beq.w  ObjectCollision_Classify_NextRecord
    clr.b  recCollisionStatus(a5)
    swap  d1
    move.b  d0, d1
    .if GH_OPTIMIZE
    move.b  recTileAttributes(a5), d0
    swap  d0
    move.b  d1, d0
    .endif
    move.w  recScreenX(a5), d2
    move.w  recScreenY(a5), d3
    andi.b  #CollisionPrimaryListMask, d0
    beq.w  ObjectCollision_ClassifyOddLists
    .if GH_OPTIMIZE
    bpl.s  ObjectCollision_Classify_CheckList2
    .else
    btst  #CollisionList0Bit, d0
    beq.w  ObjectCollision_Classify_CheckList2
    .endif
    exg  d4, a0
    move.w  a5, (a0)+
    exg  d4, a0
ObjectCollision_Classify_CheckList2:
    .if GH_OPTIMIZE
    add.b  d0, d0
    beq.s  ObjectCollision_ComputePrimaryHorizontalBounds
    add.b  d0, d0
    bpl.s  ObjectCollision_Classify_CheckList4
    .else
    btst  #0x5, d0
    beq.w  ObjectCollision_Classify_CheckList4
    .endif
    move.w  a5, (a1)+
ObjectCollision_Classify_CheckList4:
    .if GH_OPTIMIZE
    add.b  d0, d0
    beq.s  ObjectCollision_ComputePrimaryHorizontalBounds
    add.b  d0, d0
    bpl.s  ObjectCollision_Classify_CheckList6
    .else
    btst  #0x3, d0
    beq.w  ObjectCollision_Classify_CheckList6
    .endif
    move.w  a5, (a3)+
ObjectCollision_Classify_CheckList6:
    .if GH_OPTIMIZE
    add.b  d0, d0
    .else
    btst  #0x1, d0
    .endif
    beq.opt  ObjectCollision_ComputePrimaryHorizontalBounds
    exg  d6, a0
    move.w  a5, (a0)+
    exg  d6, a0
ObjectCollision_ComputePrimaryHorizontalBounds:
    .if GH_OPTIMIZE
    btst  #(16+VDP_TileHFlipHighByteBit), d0
    .else
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    .endif
    beq.opt  ObjectCollision_PrimaryHorizontalUnflipped
    move.b  recPrimaryBoundsLocalRight(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsLeft(a5)
    move.b  recPrimaryBoundsLocalLeft(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsRight(a5)
    bra.opt  ObjectCollision_ComputePrimaryVerticalBounds
ObjectCollision_PrimaryHorizontalUnflipped:
    move.b  recPrimaryBoundsLocalLeft(a5), d0
    ext.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsLeft(a5)
    move.b  recPrimaryBoundsLocalRight(a5), d0
    ext.w  d0
    add.w  d2, d0
    move.w  d0, recPrimaryBoundsRight(a5)
ObjectCollision_ComputePrimaryVerticalBounds:
    .if GH_OPTIMIZE
    btst  #(16+VDP_TileVFlipHighByteBit), d0
    .else
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    .endif
    beq.opt  ObjectCollision_PrimaryVerticalUnflipped
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsTop(a5)
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    neg.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsBottom(a5)
    bra.opt  ObjectCollision_ClassifyOddLists
ObjectCollision_PrimaryVerticalUnflipped:
    move.b  recPrimaryBoundsLocalTop(a5), d0
    ext.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsTop(a5)
    move.b  recPrimaryBoundsLocalBottom(a5), d0
    ext.w  d0
    add.w  d3, d0
    move.w  d0, recPrimaryBoundsBottom(a5)
ObjectCollision_ClassifyOddLists:
    andi.b  #CollisionSecondaryListMask, d1
    beq.w  ObjectCollision_Classify_RestoreCounter
    .if GH_OPTIMIZE
    add.b  d1, d1
    bpl.s  ObjectCollision_Classify_CheckList3
    .else
    btst  #0x6, d1
    beq.w  ObjectCollision_Classify_CheckList3
    .endif
    move.w  a5, (a0)+
ObjectCollision_Classify_CheckList3:
    .if GH_OPTIMIZE
    add.b  d1, d1
    beq.s  ObjectCollision_ComputeSecondaryHorizontalBounds
    add.b  d1, d1
    bpl.s  ObjectCollision_Classify_CheckList5
    .else
    btst  #0x4, d1
    beq.w  ObjectCollision_Classify_CheckList5
    .endif
    move.w  a5, (a2)+
ObjectCollision_Classify_CheckList5:
    .if GH_OPTIMIZE
    add.b  d1, d1
    beq.s  ObjectCollision_ComputeSecondaryHorizontalBounds
    add.b  d1, d1
    bpl.s  ObjectCollision_Classify_CheckList7
    .else
    btst  #0x2, d1
    beq.w  ObjectCollision_Classify_CheckList7
    .endif
    exg  d5, a0
    move.w  a5, (a0)+
    exg  d5, a0
ObjectCollision_Classify_CheckList7:
    .if GH_OPTIMIZE
    add.b  d1, d1
    .else
    btst  #0x0, d1
    .endif
    beq.opt  ObjectCollision_ComputeSecondaryHorizontalBounds
    exg  d7, a0
    move.w  a5, (a0)+
    exg  d7, a0
ObjectCollision_ComputeSecondaryHorizontalBounds:
    .if GH_OPTIMIZE
    btst  #(16+VDP_TileHFlipHighByteBit), d0
    .else
    btst  #VDP_TileHFlipHighByteBit, recTileAttributes(a5)
    .endif
    beq.opt  ObjectCollision_SecondaryHorizontalUnflipped
    move.b  recSecondaryBoundsLocalRight(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsLeft(a5)
    move.b  recSecondaryBoundsLocalLeft(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsRight(a5)
    bra.opt  ObjectCollision_ComputeSecondaryVerticalBounds
ObjectCollision_SecondaryHorizontalUnflipped:
    move.b  recSecondaryBoundsLocalLeft(a5), d1
    ext.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsLeft(a5)
    move.b  recSecondaryBoundsLocalRight(a5), d1
    ext.w  d1
    add.w  d2, d1
    move.w  d1, recSecondaryBoundsRight(a5)
ObjectCollision_ComputeSecondaryVerticalBounds:
    .if GH_OPTIMIZE
    btst  #(16+VDP_TileVFlipHighByteBit), d0
    .else
    btst  #VDP_TileVFlipHighByteBit, recTileAttributes(a5)
    .endif
    beq.opt  ObjectCollision_SecondaryVerticalUnflipped
    move.b  recSecondaryBoundsLocalBottom(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsTop(a5)
    move.b  recSecondaryBoundsLocalTop(a5), d1
    ext.w  d1
    neg.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsBottom(a5)
    bra.opt  ObjectCollision_Classify_RestoreCounter
ObjectCollision_SecondaryVerticalUnflipped:
    move.b  recSecondaryBoundsLocalTop(a5), d1
    ext.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsTop(a5)
    move.b  recSecondaryBoundsLocalBottom(a5), d1
    ext.w  d1
    add.w  d3, d1
    move.w  d1, recSecondaryBoundsBottom(a5)
ObjectCollision_Classify_RestoreCounter:
    swap  d1
ObjectCollision_Classify_NextRecord:
    dbra  d1, ObjectCollision_ClassifyDynamicLoop
ObjectCollision_Classify_Return:
    rts
    .if GH_OPTIMIZE

/* The sweep's prefix cursor needs both lists in ascending signed-left order.
 * Hit arbitration uses publication order, so check the lists without moving
 * any record. Return LT on the first inversion; both counts are at least two.
 * A0/A1: subject/target list; D6/D7: counts. Trashes D0-D3/A0/A4. */
ObjectCollision_CheckSweepOrder:
    move.w  d6, d0
    moveq  #recPrimaryBoundsLeft, d1
    bsr.s  ObjectCollision_CheckListOrder
    blt.s  ObjectCollision_CheckOrderReturn
    movea.l  a1, a0
    move.w  d7, d0
    moveq  #recSecondaryBoundsLeft, d1
ObjectCollision_CheckListOrder:
    subq.w  #0x2, d0
    movea.w  (a0)+, a4
    move.w  (a4,d1.w), d2
ObjectCollision_CheckNextLeft:
    movea.w  (a0)+, a4
    move.w  (a4,d1.w), d3
    cmp.w  d2, d3
    blt.s  ObjectCollision_CheckOrderReturn
    exg  d2, d3
    dbra  d0, ObjectCollision_CheckNextLeft
ObjectCollision_CheckOrderReturn:
    rts

    .endif
/*
 * List 0 subjects receive list 3 damage. Link-only targets consume their own
 * bit-4 slot but let the subject continue searching, even when it is immune.
 * A normal hit marks/links before testing health or damage; normally the first
 * accepted target ends the subject search. Fixed orbiting partners instead
 * continue after marking, and fixed players halve damage when their surface
 * protocol byte is negative. This reduction is signed ASR, not unsigned DIV.
 */
ObjectCollision_TestDamageList0AgainstList3:
    move.w  ObjectCollisionList0Count.w, d6
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_Return
    move.w  ObjectCollisionList3Count.w, d7
    beq.s  ObjectCollision_D03_Return
    cmpi.w  #0x3, d6
    blt.s  ObjectCollision_D03_Unsorted
    cmpi.w  #0x4, d7
    blt.s  ObjectCollision_D03_Unsorted
    lea.l  ObjectCollisionList0.w, a0
    lea.l  ObjectCollisionList3.w, a1
    bsr.w  ObjectCollision_CheckSweepOrder
    bge.s  ObjectCollision_D03_Sorted
ObjectCollision_D03_Unsorted:
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_Return
    .endif
    subq.w  #0x1, d6
    .if GH_OPTIMIZE == 0
    move.w  ObjectCollisionList3Count.w, d7
    beq.w  ObjectCollision_DamageList0AgainstList3_Return
    .endif
    subq.w  #0x1, d7
    move.w  d7, d5
    lea.l  ObjectCollisionList3.w, a2
    lea.l  ObjectCollisionList0.w, a0
    .if GH_OPTIMIZE
ObjectCollision_D03_UnsortedSubjectLoop:
    .else
ObjectCollision_DamageList0AgainstList3_SubjectLoop:
    .endif
    movea.w  (a0)+, a4
    .if GH_OPTIMIZE
    move.b  recCollisionStatus(a4), d0
    andi.b  #(1<<CollisionStatus_Damage0SubjectBit|1<<CollisionStatus_MutualSubjectBit), d0
    bne.s  ObjectCollision_D03_UnsortedNextSubject
    .else
    btst  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a4)
    bne.w  ObjectCollision_DamageList0AgainstList3_NextSubject
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a4)
    bne.w  ObjectCollision_DamageList0AgainstList3_NextSubject
    .endif
    move.w  d5, d7
    move.w  recPrimaryBoundsTop(a4), d0
    move.w  recPrimaryBoundsBottom(a4), d1
    move.w  recPrimaryBoundsLeft(a4), d2
    move.w  recPrimaryBoundsRight(a4), d3
    movea.l  a2, a1
    .if GH_OPTIMIZE
ObjectCollision_D03_UnsortedTargetLoop:
    .else
ObjectCollision_DamageList0AgainstList3_TargetLoop:
    .endif
    movea.w  (a1)+, a5
    cmp.w  recSecondaryBoundsLeft(a5), d3
    .if GH_OPTIMIZE
    blt.s  ObjectCollision_D03_UnsortedNextTarget
    .else
    blt.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    cmp.w  recSecondaryBoundsBottom(a5), d0
    .if GH_OPTIMIZE
    bgt.s  ObjectCollision_D03_UnsortedNextTarget
    .else
    bgt.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    cmp.w  recSecondaryBoundsRight(a5), d2
    .if GH_OPTIMIZE
    bgt.s  ObjectCollision_D03_UnsortedNextTarget
    .else
    bgt.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    cmp.w  recSecondaryBoundsTop(a5), d1
    .if GH_OPTIMIZE
    blt.s  ObjectCollision_D03_UnsortedNextTarget
    .else
    blt.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D03_UnsortedNextTarget
    .else
    bne.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    cmpa.w  a4, a5
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D03_UnsortedResolveHit
ObjectCollision_D03_UnsortedNextTarget:
    dbra  d7, ObjectCollision_D03_UnsortedTargetLoop
ObjectCollision_D03_UnsortedNextSubject:
    dbra  d6, ObjectCollision_D03_UnsortedSubjectLoop
ObjectCollision_D03_Return:
    rts
ObjectCollision_D03_UnsortedResolveHit:
    bsr.w  ObjectCollision_D03_ResolveHit
    beq.s  ObjectCollision_D03_UnsortedNextTarget
    bra.s  ObjectCollision_D03_UnsortedNextSubject

ObjectCollision_D03_Sorted:
    subq.w  #0x1, d6
    subq.w  #0x1, d7
    move.w  d7, d5
    lea.l  ObjectCollisionList3.w, a2
    lea.l  ObjectCollisionList0.w, a0
ObjectCollision_D03_SortedSubjectLoop:
    movea.w  (a0)+, a4
    move.b  recCollisionStatus(a4), d0
    andi.b  #(1<<CollisionStatus_Damage0SubjectBit|1<<CollisionStatus_MutualSubjectBit), d0
    bne.s  ObjectCollision_D03_SortedNextSubject
    move.w  recPrimaryBoundsLeft(a4), d2
    move.w  recPrimaryBoundsRight(a4), d3
    /* Advance monotonic prefix cursor past consumed or strictly-left targets;
       stop at the first unconsumed target with right >= subj.left so wide
       targets are never skipped for later subjects. */
ObjectCollision_D03_AdvancePrefix:
    movea.w  (a2), a5
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.s  ObjectCollision_D03_DropPrefix
    cmp.w  recSecondaryBoundsRight(a5), d2
    ble.s  ObjectCollision_D03_PrefixReady
ObjectCollision_D03_DropPrefix:
    addq.l  #0x2, a2
    subq.w  #0x1, d5
    bpl.s  ObjectCollision_D03_AdvancePrefix
    rts
ObjectCollision_D03_PrefixReady:
    cmp.w  recSecondaryBoundsLeft(a5), d3
    blt.s  ObjectCollision_D03_SortedNextSubject
    move.w  recPrimaryBoundsTop(a4), d0
    move.w  recPrimaryBoundsBottom(a4), d1
    move.w  d5, d7
    lea.l  2(a2), a1
    bra.s  ObjectCollision_D03_SortedTestY
ObjectCollision_D03_SortedTargetLoop:
    movea.w  (a1)+, a5
    cmp.w  recSecondaryBoundsLeft(a5), d3
    blt.s  ObjectCollision_D03_SortedNextSubject
    cmp.w  recSecondaryBoundsRight(a5), d2
    bgt.s  ObjectCollision_D03_SortedNextTarget
    btst  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bne.s  ObjectCollision_D03_SortedNextTarget
ObjectCollision_D03_SortedTestY:
    cmp.w  recSecondaryBoundsBottom(a5), d0
    bgt.s  ObjectCollision_D03_SortedNextTarget
    cmp.w  recSecondaryBoundsTop(a5), d1
    blt.s  ObjectCollision_D03_SortedNextTarget
    cmpa.w  a4, a5
    bne.s  ObjectCollision_D03_SortedResolveHit
ObjectCollision_D03_SortedNextTarget:
    dbra  d7, ObjectCollision_D03_SortedTargetLoop
ObjectCollision_D03_SortedNextSubject:
    dbra  d6, ObjectCollision_D03_SortedSubjectLoop
    rts
ObjectCollision_D03_SortedResolveHit:
    bsr.s  ObjectCollision_D03_ResolveHit
    beq.s  ObjectCollision_D03_SortedNextTarget
    bra.s  ObjectCollision_D03_SortedNextSubject

/* Resolve a confirmed List0 x List3 overlap.
 * @output Z=1 continue target loop for current subject; Z=0 end subject search
 * @trash D4 */
ObjectCollision_D03_ResolveHit:
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    btst  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a5)
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_ApplyHit
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_ApplyHit
    .endif
    cmpa.w  #Player1Record, a5
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_ApplyHit
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_ApplyHit
    .endif
    cmpa.w  #Player2Record, a5
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_ApplyHit
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_ApplyHit
    .endif
    move.w  a4, recCollisionLink40(a5)
    move.w  a5, recCollisionLink42(a4)
    bset  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bset  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a4)
    move.b  recCollisionPolicy(a4), d4
    andi.b  #CollisionPolicy_OwnerMask, d4
    andi.b  #CollisionPolicy_KeepNonOwnerMask, recCollisionPolicy(a5)
    or.b  d4, recCollisionPolicy(a5)
    .if GH_OPTIMIZE
    moveq  #0x0, d4
    rts
ObjectCollision_D03_ApplyHit:
    .else
    bra.w  ObjectCollision_DamageList0AgainstList3_NextTarget
ObjectCollision_DamageList0AgainstList3_ApplyHit:
    .endif
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a4)
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D03_ContinueTarget
    .else
    bne.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    move.w  a4, recCollisionLink40(a5)
    move.w  a5, recCollisionLink42(a4)
    bset  #CollisionStatus_Damage3TargetBit, recCollisionStatus(a5)
    bset  #CollisionStatus_Damage0SubjectBit, recCollisionStatus(a4)
    bclr  #CollisionPolicy_LinkOnlyBit, recCollisionPolicy(a4)
    move.b  recCollisionPolicy(a5), d4
    andi.b  #CollisionPolicy_AttackTagMask, d4
    lsr.b  #0x1, d4
    andi.b  #CollisionPolicy_KeepNonReceivedTagMask, recCollisionPolicy(a4)
    or.b  d4, recCollisionPolicy(a4)
    tst.w  recVitality(a4)
    .if GH_OPTIMIZE
    bmi.s  ObjectCollision_D03_EndSubject
    .else
    bmi.w  ObjectCollision_DamageList0AgainstList3_NextSubject
    .endif
    move.w  recDamage(a5), d4
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_EndSubject
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_NextSubject
    .endif
    cmpa.w  #Player1Record, a4
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_CheckPlayerReduction
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_CheckPlayerReduction
    .endif
    cmpa.w  #Player2Record, a4
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D03_SubtractVitality
ObjectCollision_D03_CheckPlayerReduction:
    .else
    bne.w  ObjectCollision_DamageList0AgainstList3_SubtractVitality
ObjectCollision_DamageList0AgainstList3_CheckPlayerReduction:
    .endif
    cmpi.w  #ObjectSelector_LinkedPlayerOrbitingPartner, recType(a4)
    .if GH_OPTIMIZE
    beq.s  ObjectCollision_D03_ContinueTarget
    .else
    beq.w  ObjectCollision_DamageList0AgainstList3_NextTarget
    .endif
    tst.b  playerSurfaceInputProtocol(a4)
    .if GH_OPTIMIZE
    bpl.s  ObjectCollision_D03_SubtractVitality
    .else
    bpl.w  ObjectCollision_DamageList0AgainstList3_SubtractVitality
    .endif
    asr.w  #0x1, d4
    .if GH_OPTIMIZE
ObjectCollision_D03_SubtractVitality:
    .else
ObjectCollision_DamageList0AgainstList3_SubtractVitality:
    .endif
    sub.w  d4, recVitality(a4)
    .if GH_OPTIMIZE
ObjectCollision_D03_EndSubject:
    moveq  #0x1, d4
    .else
    bra.w  ObjectCollision_DamageList0AgainstList3_NextSubject
ObjectCollision_DamageList0AgainstList3_NextTarget:
    dbra  d7, ObjectCollision_DamageList0AgainstList3_TargetLoop
ObjectCollision_DamageList0AgainstList3_NextSubject:
    dbra  d6, ObjectCollision_DamageList0AgainstList3_SubjectLoop
ObjectCollision_DamageList0AgainstList3_Return:
    .endif
    rts
    .if GH_OPTIMIZE
ObjectCollision_D03_ContinueTarget:
    moveq  #0x0, d4
    rts

/* List 2 subjects receive list 1 damage. First accepted target reserves both
   records, transfers owner and attack tags, then subtracts the damage word.
   Unlike 0/3, this pass has no fixed-player exception or damage reduction.
   Both passes retain the list order published by the classifier. */
    .else
/* List 2 subjects receive list 1 damage. First accepted target reserves both
   records, transfers owner and attack tags, then subtracts the damage word.
   Unlike 0/3, this pass has no fixed-player exception or damage reduction. */
    .endif
ObjectCollision_TestDamageList2AgainstList1:
    move.w  ObjectCollisionList2Count.w, d6
    .if GH_OPTIMIZE
    beq.w  ObjectCollision_D21_Return
    move.w  ObjectCollisionList1Count.w, d7
    beq.s  ObjectCollision_D21_Return
    cmpi.w  #0x2, d6
    blt.s  ObjectCollision_D21_Unsorted
    cmpi.w  #0x4, d7
    blt.s  ObjectCollision_D21_Unsorted
    lea.l  ObjectCollisionList2.w, a0
    lea.l  ObjectCollisionList1.w, a1
    bsr.w  ObjectCollision_CheckSweepOrder
    bge.s  ObjectCollision_D21_Sorted
ObjectCollision_D21_Unsorted:
    .else
    beq.w  ObjectCollision_DamageList2AgainstList1_Return
    .endif
    subq.w  #0x1, d6
    .if GH_OPTIMIZE == 0
    move.w  ObjectCollisionList1Count.w, d7
    beq.w  ObjectCollision_DamageList2AgainstList1_Return
    .endif
    subq.w  #0x1, d7
    move.w  d7, d5
    lea.l  ObjectCollisionList1.w, a2
    lea.l  ObjectCollisionList2.w, a0
    .if GH_OPTIMIZE
ObjectCollision_D21_UnsortedSubjectLoop:
    .else
ObjectCollision_DamageList2AgainstList1_SubjectLoop:
    .endif
    movea.w  (a0)+, a4
    .if GH_OPTIMIZE
    move.b  recCollisionStatus(a4), d0
    andi.b  #(1<<CollisionStatus_Damage2SubjectBit|1<<CollisionStatus_MutualSubjectBit), d0
    bne.s  ObjectCollision_D21_UnsortedNextSubject
    .else
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a4)
    bne.w  ObjectCollision_DamageList2AgainstList1_NextSubject
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a4)
    bne.w  ObjectCollision_DamageList2AgainstList1_NextSubject
    .endif
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a4)
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D21_UnsortedNextSubject
    .else
    bne.w  ObjectCollision_DamageList2AgainstList1_NextSubject
    .endif
    move.w  d5, d7
    move.w  recPrimaryBoundsTop(a4), d0
    move.w  recPrimaryBoundsBottom(a4), d1
    move.w  recPrimaryBoundsLeft(a4), d2
    move.w  recPrimaryBoundsRight(a4), d3
    movea.l  a2, a1
    .if GH_OPTIMIZE
ObjectCollision_D21_UnsortedTargetLoop:
    .else
ObjectCollision_DamageList2AgainstList1_TargetLoop:
    .endif
    movea.w  (a1)+, a5
    cmp.w  recSecondaryBoundsRight(a5), d2
    .if GH_OPTIMIZE
    bgt.s  ObjectCollision_D21_UnsortedNextTarget
    .else
    bgt.w  ObjectCollision_DamageList2AgainstList1_NextTarget
    .endif
    cmp.w  recSecondaryBoundsTop(a5), d1
    .if GH_OPTIMIZE
    blt.s  ObjectCollision_D21_UnsortedNextTarget
    .else
    blt.w  ObjectCollision_DamageList2AgainstList1_NextTarget
    .endif
    cmp.w  recSecondaryBoundsLeft(a5), d3
    .if GH_OPTIMIZE
    blt.s  ObjectCollision_D21_UnsortedNextTarget
    .else
    blt.w  ObjectCollision_DamageList2AgainstList1_NextTarget
    .endif
    cmp.w  recSecondaryBoundsBottom(a5), d0
    .if GH_OPTIMIZE
    bgt.s  ObjectCollision_D21_UnsortedNextTarget
    .else
    bgt.w  ObjectCollision_DamageList2AgainstList1_NextTarget
    .endif
    btst  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D21_UnsortedNextTarget
    .else
    bne.w  ObjectCollision_DamageList2AgainstList1_NextTarget
    .endif
    cmpa.w  a4, a5
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_D21_UnsortedHit
ObjectCollision_D21_UnsortedNextTarget:
    dbra  d7, ObjectCollision_D21_UnsortedTargetLoop
ObjectCollision_D21_UnsortedNextSubject:
    dbra  d6, ObjectCollision_D21_UnsortedSubjectLoop
ObjectCollision_D21_Return:
    rts
ObjectCollision_D21_UnsortedHit:
    bsr.w  ObjectCollision_D21_ApplyHit
    bra.s  ObjectCollision_D21_UnsortedNextSubject

ObjectCollision_D21_Sorted:
    subq.w  #0x1, d6
    subq.w  #0x1, d7
    move.w  d7, d5
    lea.l  ObjectCollisionList1.w, a2
    lea.l  ObjectCollisionList2.w, a0
ObjectCollision_D21_SortedSubjectLoop:
    movea.w  (a0)+, a4
    move.b  recCollisionStatus(a4), d0
    andi.b  #(1<<CollisionStatus_Damage2SubjectBit|1<<CollisionStatus_MutualSubjectBit), d0
    bne.s  ObjectCollision_D21_SortedNextSubject
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a4)
    bne.s  ObjectCollision_D21_SortedNextSubject
    move.w  recPrimaryBoundsLeft(a4), d2
    move.w  recPrimaryBoundsRight(a4), d3
ObjectCollision_D21_AdvancePrefix:
    movea.w  (a2), a5
    btst  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    bne.s  ObjectCollision_D21_DropPrefix
    cmp.w  recSecondaryBoundsRight(a5), d2
    ble.s  ObjectCollision_D21_PrefixReady
ObjectCollision_D21_DropPrefix:
    addq.l  #0x2, a2
    subq.w  #0x1, d5
    bpl.s  ObjectCollision_D21_AdvancePrefix
    rts
ObjectCollision_D21_PrefixReady:
    cmp.w  recSecondaryBoundsLeft(a5), d3
    blt.s  ObjectCollision_D21_SortedNextSubject
    move.w  recPrimaryBoundsTop(a4), d0
    move.w  recPrimaryBoundsBottom(a4), d1
    move.w  d5, d7
    lea.l  2(a2), a1
    bra.s  ObjectCollision_D21_SortedTestY
ObjectCollision_D21_SortedTargetLoop:
    movea.w  (a1)+, a5
    cmp.w  recSecondaryBoundsLeft(a5), d3
    blt.s  ObjectCollision_D21_SortedNextSubject
    cmp.w  recSecondaryBoundsRight(a5), d2
    bgt.s  ObjectCollision_D21_SortedNextTarget
    btst  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    bne.s  ObjectCollision_D21_SortedNextTarget
ObjectCollision_D21_SortedTestY:
    cmp.w  recSecondaryBoundsTop(a5), d1
    blt.s  ObjectCollision_D21_SortedNextTarget
    cmp.w  recSecondaryBoundsBottom(a5), d0
    bgt.s  ObjectCollision_D21_SortedNextTarget
    cmpa.w  a4, a5
    bne.s  ObjectCollision_D21_SortedHit
ObjectCollision_D21_SortedNextTarget:
    dbra  d7, ObjectCollision_D21_SortedTargetLoop
ObjectCollision_D21_SortedNextSubject:
    dbra  d6, ObjectCollision_D21_SortedSubjectLoop
    rts
ObjectCollision_D21_SortedHit:
    bsr.s  ObjectCollision_D21_ApplyHit
    bra.s  ObjectCollision_D21_SortedNextSubject

ObjectCollision_D21_ApplyHit:
    .else
    beq.w  ObjectCollision_DamageList2AgainstList1_NextTarget
    .endif
    bset  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a4)
    bset  #CollisionStatus_Damage1TargetBit, recCollisionStatus(a5)
    move.w  a4, recCollisionLink40(a5)
    move.w  a5, recCollisionLink42(a4)
    move.b  recCollisionPolicy(a5), d4
    andi.b  #CollisionPolicy_AttackTagMask, d4
    lsr.b  #0x1, d4
    andi.b  #CollisionPolicy_KeepNonReceivedTagMask, recCollisionPolicy(a4)
    or.b  d4, recCollisionPolicy(a4)
    move.b  recCollisionPolicy(a5), d4
    andi.b  #CollisionPolicy_OwnerMask, d4
    andi.b  #CollisionPolicy_KeepNonOwnerMask, recCollisionPolicy(a4)
    or.b  d4, recCollisionPolicy(a4)
    tst.w  recVitality(a4)
    .if GH_OPTIMIZE
    bmi.s  ObjectCollision_D21_ApplyHitReturn
    .else
    bmi.w  ObjectCollision_DamageList2AgainstList1_NextSubject
    .endif
    move.w  recDamage(a5), d4
    sub.w  d4, recVitality(a4)
    .if GH_OPTIMIZE
ObjectCollision_D21_ApplyHitReturn:
    .else
    bra.w  ObjectCollision_DamageList2AgainstList1_NextSubject
ObjectCollision_DamageList2AgainstList1_NextTarget:
    dbra  d7, ObjectCollision_DamageList2AgainstList1_TargetLoop
ObjectCollision_DamageList2AgainstList1_NextSubject:
    dbra  d6, ObjectCollision_DamageList2AgainstList1_SubjectLoop
ObjectCollision_DamageList2AgainstList1_Return:
    .endif
    rts

/* Pair each eligible list-6 subject with the first free list-7 target. Mutual
   bits exclude both roles on later searches. Only a non-player subject gains
   the owner bit when the target is a fixed player; no vitality changes. */
ObjectCollision_TestMutualContacts:
    move.w  ObjectCollisionList6Count.w, d6
    beq.opt  ObjectCollision_Mutual_Return
    subq.w  #0x1, d6
    move.w  ObjectCollisionList7Count.w, d7
    beq.opt  ObjectCollision_Mutual_Return
    subq.w  #0x1, d7
    move.w  d7, d5
    .if GH_OPTIMIZE
    lea.l  ObjectCollisionList7.w, a2
    .else
    move.w  #ObjectCollisionList7, d4
    .endif
    lea.l  ObjectCollisionList6.w, a0
ObjectCollision_Mutual_SubjectLoop:
    movea.w  (a0)+, a4
    .if GH_OPTIMIZE
    move.b  recCollisionStatus(a4), d0
    andi.b  #(1<<CollisionStatus_MutualSubjectBit|1<<CollisionStatus_MutualTargetBit), d0
    bne.s  ObjectCollision_Mutual_NextSubject
    .else
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a4)
    bne.w  ObjectCollision_Mutual_NextSubject
    btst  #CollisionStatus_MutualTargetBit, recCollisionStatus(a4)
    bne.w  ObjectCollision_Mutual_NextSubject
    .endif
    btst  #CollisionPolicy_IgnoreDamageBit, recCollisionPolicy(a4)
    bne.opt  ObjectCollision_Mutual_NextSubject
    move.w  d5, d7
    move.w  recPrimaryBoundsTop(a4), d0
    move.w  recPrimaryBoundsBottom(a4), d1
    move.w  recPrimaryBoundsLeft(a4), d2
    move.w  recPrimaryBoundsRight(a4), d3
    .if GH_OPTIMIZE
    movea.l  a2, a1
    .else
    movea.w  d4, a1
    .endif
ObjectCollision_Mutual_TargetLoop:
    movea.w  (a1)+, a5
    cmp.w  recSecondaryBoundsRight(a5), d2
    bgt.opt  ObjectCollision_Mutual_NextTarget
    cmp.w  recSecondaryBoundsTop(a5), d1
    blt.opt  ObjectCollision_Mutual_NextTarget
    cmp.w  recSecondaryBoundsLeft(a5), d3
    blt.opt  ObjectCollision_Mutual_NextTarget
    cmp.w  recSecondaryBoundsBottom(a5), d0
    .if GH_OPTIMIZE
    bgt.s  ObjectCollision_Mutual_NextTarget
    move.b  recCollisionStatus(a5), d4
    andi.b  #(1<<CollisionStatus_MutualSubjectBit|1<<CollisionStatus_MutualTargetBit), d4
    bne.s  ObjectCollision_Mutual_NextTarget
    .else
    bgt.w  ObjectCollision_Mutual_NextTarget
    btst  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    bne.w  ObjectCollision_Mutual_NextTarget
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    bne.w  ObjectCollision_Mutual_NextTarget
    .endif
    cmpa.w  a4, a5
    .if GH_OPTIMIZE
    bne.s  ObjectCollision_Mutual_ResolveHit
    .else
    beq.w  ObjectCollision_Mutual_NextTarget
    bset  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a4)
    bset  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    move.w  a4, recCollisionLink40(a5)
    move.w  a5, recCollisionLink42(a4)
    cmpa.w  #Player1Record, a4
    beq.w  ObjectCollision_Mutual_NextSubject
    cmpa.w  #Player2Record, a4
    beq.w  ObjectCollision_Mutual_NextSubject
    cmpa.w  #Player1Record, a5
    bne.w  ObjectCollision_Mutual_CheckPlayer2
    andi.b  #CollisionPolicy_KeepNonOwnerMask, recCollisionPolicy(a4)
    ori.b  #1<<CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a4)
    bra.w  ObjectCollision_Mutual_NextSubject
ObjectCollision_Mutual_CheckPlayer2:
    cmpa.w  #Player2Record, a5
    bne.w  ObjectCollision_Mutual_NextSubject
    andi.b  #CollisionPolicy_KeepNonOwnerMask, recCollisionPolicy(a4)
    ori.b  #1<<CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a4)
    bra.w  ObjectCollision_Mutual_NextSubject
    .endif
ObjectCollision_Mutual_NextTarget:
    dbra  d7, ObjectCollision_Mutual_TargetLoop
ObjectCollision_Mutual_NextSubject:
    dbra  d6, ObjectCollision_Mutual_SubjectLoop
ObjectCollision_Mutual_Return:
    rts
    .if GH_OPTIMIZE
ObjectCollision_Mutual_ResolveHit:
    bset  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a4)
    bset  #CollisionStatus_MutualTargetBit, recCollisionStatus(a5)
    move.w  a4, recCollisionLink40(a5)
    move.w  a5, recCollisionLink42(a4)
    cmpa.w  #Player1Record, a4
    beq.s  ObjectCollision_Mutual_NextSubject
    cmpa.w  #Player2Record, a4
    beq.s  ObjectCollision_Mutual_NextSubject
    cmpa.w  #Player1Record, a5
    bne.s  ObjectCollision_Mutual_CheckPlayer2
    andi.b  #CollisionPolicy_KeepNonOwnerMask, recCollisionPolicy(a4)
    ori.b  #1<<CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a4)
    bra.s  ObjectCollision_Mutual_NextSubject
ObjectCollision_Mutual_CheckPlayer2:
    cmpa.w  #Player2Record, a5
    bne.s  ObjectCollision_Mutual_NextSubject
    andi.b  #CollisionPolicy_KeepNonOwnerMask, recCollisionPolicy(a4)
    ori.b  #1<<CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a4)
    bra.s  ObjectCollision_Mutual_NextSubject

    .endif
/* Every inclusive 4/5 overlap invokes its response and sets broad-phase bits,
   even when the response declines a face. Cached D0..D3 search bounds remain
   the original snapshot through all targets; response may move the record. */
ObjectCollision_TestSolidContacts:
    move.w  ObjectCollisionList4Count.w, d6
    beq.opt  ObjectCollision_Solid_Return
    subq.w  #0x1, d6
    move.w  ObjectCollisionList5Count.w, d7
    beq.opt  ObjectCollision_Solid_Return
    subq.w  #0x1, d7
    move.w  d7, d5
    move.w  #ObjectCollisionList5, d4
    lea.l  ObjectCollisionList4.w, a0
ObjectCollision_Solid_SubjectLoop:
    movea.w  (a0)+, a5
    move.w  d5, d7
    bsr.opt  ObjectCollision_LoadSubjectBoundsByMode
    movea.w  d4, a1
ObjectCollision_Solid_TargetLoop:
    movea.w  (a1)+, a4
    cmp.w  recSecondaryBoundsRight(a4), d2
    bgt.opt  ObjectCollision_Solid_NextTarget
    cmp.w  recSecondaryBoundsTop(a4), d1
    blt.opt  ObjectCollision_Solid_NextTarget
    cmp.w  recSecondaryBoundsLeft(a4), d3
    blt.opt  ObjectCollision_Solid_NextTarget
    cmp.w  recSecondaryBoundsBottom(a4), d0
    bgt.opt  ObjectCollision_Solid_NextTarget
    cmpa.w  a4, a5
    beq.opt  ObjectCollision_Solid_NextTarget
    bsr.opt  ObjectCollision_ResolveSolidContactByMode
    bset  #CollisionStatus_SolidTargetBit, recCollisionStatus(a4)
    bset  #CollisionStatus_SolidSubjectBit, recCollisionStatus(a5)
ObjectCollision_Solid_NextTarget:
    dbra  d7, ObjectCollision_Solid_TargetLoop
    dbra  d6, ObjectCollision_Solid_SubjectLoop
ObjectCollision_Solid_Return:
    rts
/* Mode is an unchecked byte offset 0/4 into BRA.W entries. Output D0..D3 low
   words: top,bottom,left,right; register high words retain incoming scratch. */
ObjectCollision_LoadSubjectBoundsByMode:
    move.w  recCollisionBoundsMode(a5), d0
    jmp  ObjectCollision_SubjectBoundsLoaderTable(pc, d0.w)
ObjectCollision_SubjectBoundsLoaderTable:
    bra.w  ObjectCollision_LoadStandardSubjectBounds
    bra.w  ObjectCollision_LoadCustomSubjectBounds
ObjectCollision_LoadStandardSubjectBounds:
    move.w  recPrimaryBoundsTop(a5), d0
    move.w  recPrimaryBoundsBottom(a5), d1
    move.w  recPrimaryBoundsLeft(a5), d2
    move.w  recPrimaryBoundsRight(a5), d3
    rts
ObjectCollision_LoadCustomSubjectBounds:
    jmp  PlayerSolidContact_LoadCustomBounds.l

ObjectCollision_ResolveSolidContactByMode:
    lea.l  ObjectCollision_SolidContactResolverTable(pc), a2
    vanilla_nop
    adda.w  recCollisionBoundsMode(a5), a2
    jmp  (a2)
ObjectCollision_SolidContactResolverTable:
    bra.w  ObjectCollision_ResolveStandardSolidContact
    bra.w  ObjectCollision_RunCustomSolidCallback
/* A5 subject / A4 solid. Select one enabled face, snap its integer coordinate
   and matching primary-box words, then add both full 16.16 solid velocities.
   Fractions survive the snap. Neither velocity nor the other box is updated.
   Box words reflect the snap but not inherited motion, so later tests retain
   the original broad-phase geometry. A2 holds/restores full D0 for the loop. */
ObjectCollision_ResolveStandardSolidContact:
    movea.l  d0, a2
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    bne.opt  ObjectCollision_Solid_SelectAxis
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    bne.opt  ObjectCollision_Solid_SelectAxis
    btst  #SolidFace_LeftBit, recSolidSideMask(a4)
    beq.w  ObjectCollision_Solid_ResolveRight
    btst  #SolidFace_RightBit, recSolidSideMask(a4)
    beq.w  ObjectCollision_Solid_ResolveLeft
    move.w  recScreenX(a5), d0
    cmp.w  recScreenX(a4), d0
    bge.w  ObjectCollision_Solid_ResolveRight
    bra.w  ObjectCollision_Solid_ResolveLeft
ObjectCollision_Solid_SelectAxis:
    move.w  recScreenX(a5), d0
    cmp.w  recSecondaryBoundsRight(a4), d0
    bgt.w  ObjectCollision_Solid_ResolveRight
    cmp.w  recSecondaryBoundsLeft(a4), d0
    blt.w  ObjectCollision_Solid_ResolveLeft
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    beq.opt  ObjectCollision_Solid_CheckTopContact
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    beq.opt  ObjectCollision_Solid_CheckBottomContact
    move.w  recScreenY(a5), d0
    cmp.w  recScreenY(a4), d0
    bgt.opt  ObjectCollision_Solid_CheckBottomContact
ObjectCollision_Solid_CheckTopContact:
    btst  #SolidFace_TopBit, recSolidSideMask(a4)
    beq.w  ObjectCollision_SolidResponseReturn
    tst.b  recSolidSideMask(a4)
    bmi.opt  ObjectCollision_Solid_ResolveTop
    move.w  recPrimaryBoundsBottom(a5), d0
    subq.w  #0x8, d0
    cmp.w  recSecondaryBoundsTop(a4), d0
    bgt.w  ObjectCollision_SolidResponseReturn
ObjectCollision_Solid_ResolveTop:
    move.w  recSecondaryBoundsTop(a4), d0
    sub.w  recPrimaryBoundsBottom(a5), d0
    add.w  d0, recScreenY(a5)
    add.w  d0, recPrimaryBoundsTop(a5)
    add.w  d0, recPrimaryBoundsBottom(a5)
    bset  #SolidContact_SubjectAboveBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetTopBit, recSolidContactFlags(a4)
    move.l  recMotionX(a4), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a4), d0
    add.l  d0, recScreenY(a5)
    bra.w  ObjectCollision_SolidResponseReturn
ObjectCollision_Solid_CheckBottomContact:
    btst  #SolidFace_BottomBit, recSolidSideMask(a4)
    beq.w  ObjectCollision_SolidResponseReturn
    tst.b  recSolidSideMask(a4)
    bmi.opt  ObjectCollision_Solid_ResolveBottom
    move.w  recPrimaryBoundsTop(a5), d0
    addq.w  #0x8, d0
    cmp.w  recSecondaryBoundsBottom(a4), d0
    blt.w  ObjectCollision_SolidResponseReturn
ObjectCollision_Solid_ResolveBottom:
    move.w  recSecondaryBoundsBottom(a4), d0
    sub.w  recPrimaryBoundsTop(a5), d0
    add.w  d0, recScreenY(a5)
    add.w  d0, recPrimaryBoundsTop(a5)
    add.w  d0, recPrimaryBoundsBottom(a5)
    bset  #SolidContact_SubjectBelowBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetBottomBit, recSolidContactFlags(a4)
    move.l  recMotionX(a4), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a4), d0
    add.l  d0, recScreenY(a5)
    bra.opt  ObjectCollision_SolidResponseReturn
ObjectCollision_Solid_ResolveLeft:
    /* Deliberate asymmetry: left requires a negative mask, right does not. */
    btst  #SolidFace_LeftBit, recSolidSideMask(a4)
    beq.opt  ObjectCollision_SolidResponseReturn
    tst.b  recSolidSideMask(a4)
    bpl.opt  ObjectCollision_SolidResponseReturn
    move.w  recSecondaryBoundsLeft(a4), d0
    sub.w  recPrimaryBoundsRight(a5), d0
    add.w  d0, recScreenX(a5)
    add.w  d0, recPrimaryBoundsRight(a5)
    add.w  d0, recPrimaryBoundsLeft(a5)
    bset  #SolidContact_SubjectLeftBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetLeftBit, recSolidContactFlags(a4)
    move.l  recMotionX(a4), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a4), d0
    add.l  d0, recScreenY(a5)
    bra.opt  ObjectCollision_SolidResponseReturn
ObjectCollision_Solid_ResolveRight:
    btst  #SolidFace_RightBit, recSolidSideMask(a4)
    beq.opt  ObjectCollision_SolidResponseReturn
    move.w  recSecondaryBoundsRight(a4), d0
    sub.w  recPrimaryBoundsLeft(a5), d0
    add.w  d0, recScreenX(a5)
    add.w  d0, recPrimaryBoundsRight(a5)
    add.w  d0, recPrimaryBoundsLeft(a5)
    bset  #SolidContact_SubjectRightBit, recSolidContactFlags(a5)
    bset  #SolidContact_TargetRightBit, recSolidContactFlags(a4)
    move.l  recMotionX(a4), d0
    add.l  d0, recScreenX(a5)
    move.l  recMotionY(a4), d0
    add.l  d0, recScreenY(a5)
ObjectCollision_SolidResponseReturn:
    move.l  a2, d0
    rts
/* The player callback may snap/queue platform motion or decline all faces.
   Restore D0..D7/A0..A5 so search geometry/cursors survive, but NOT CCR/X.
   A6 is retained by the callback; this engine sets overlap bits on return. */
ObjectCollision_RunCustomSolidCallback:
    movem.l  d0-d7/a0-a5, -(a7)
    jsr  PlayerSolidContact_Dispatch.l
    movem.l  (a7)+, d0-d7/a0-a5
    rts
