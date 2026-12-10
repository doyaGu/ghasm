/* MODULE OWNERSHIP */
/* @module angle_follow_system $027144 $0278D6 */
/* @region m68k_code angle_follow_record_update $027144 $0271FE */
/* @region m68k_code packed_sprite_history_update $0271FE $0272D6 */
/* @region m68k_code angle_follow_batch_init $0272D6 $0273CA */
/* @region m68k_code angle_tween_engine_begin $0273CA $02757A */
/* @region pointer_table sf_form_permutation_table $02757A $02759A */
/* @region structured_data sf_form_permutation_rows $02759A $0275CA */
/* @region structured_data sf_horizontal_form_modes $0275CA $027606 */
/* @region m68k_code angle_follow_packed_render_init $027606 $0277BE */
/* @region m68k_code palette_fade_pair_load_from_stream $0277BE $0277E8 */
/* @region m68k_code angle_follow_scene_setup_5d8 $0277E8 $027848 */
/* @region m68k_code angle_follow_scene_setup_610 $027848 $0278D6 */
/* @external SevenForceSoldier_Descriptors $027ADA */
/* @external SharedAngleFollow_OpeningDescriptors $04E528 */
/* @external SharedAngleFollow_OpeningSecondaryDescriptors $04E53C */
/* @external SharedAngleFollow_OpeningRadiusLimits $04E56C */
/* @external SharedAngleFollow_OpeningSecondaryRadiusLimits $04E571 */
/* @external SevenForceSoldier_RecordParameters $027B30 */
/* @external SharedAngleFollow_SecondaryRecordParameters $027B52 */
/* @external AngleFollowSetup5D8_Descriptors $027F82 */
/* @external SharedAngleFollow_PaletteData $027FC2 */
/* @external AngleFollowSetup5D8_RadiusLimits $027FA6 */
/* @external AngleFollowSetup5D8_RecordParameters $027FB0 */
/* @external SharedAngleFollow_OpeningAngleTargets $04E57E */
/* @external AwardScore $0035D6 */
/* @external SevenForce_IntroJointAngleRow $02678A */
/* @external SevenForce_ScheduleTigerJointTweens $0251A2 */
/* @external SevenForce_SpreadTigerJointAngles $025256 */
/* @external SevenForce_TickSoldierTweenAndSpreadAngles $024126 */
/* @external SevenForce_Update $0264DE */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external AngleFollowFormationScene_BeginTweenNineSlots $04DA2A */
/* @external AngleFollowFormationScene_Update $04D196 */
/* @external AngleFollowRecordBatch_DefaultPackedMappingFrame $0E1462 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Angle-follow mechanisms and their resident scene adapters. The continuous
 * ROM owner contains interleaved mechanisms and scene policy:
 *
 * - reusable $0028/$002C updates, partial batch construction and slot tweening;
 * - Seven Force defeat/form selection and rank-scaled chase-delay policy;
 * - shared contact palette feedback and Story/Ending setup adapters $05D8/$0610.
 *
 * Controllers own timing, joint-angle distribution, resources and teardown.
 * Mechanisms use the fixed RAM views in angle_follow_fields.inc; they do not
 * allocate an independent context or make a scene self-contained. In particular
 * Setup610 calls formation/Seven Force adapters back: this physical owner is
 * not a one-way engine tier. Public exports below distinguish those interfaces.
 */

    .section .rom.angle_follow_system,"ax",@progbits

    /* Mechanisms: callers supply records, inputs and scene RAM prerequisites. */
    .global AngleFollowRecord_Update
    .global PackedSpriteHistoryRecord_Update
    .global AngleFollowRecordBatch_InitializeDefaults
    .global AngleFollowRecordBatch_InitializeKeepPriority
    .global AngleTween_Begin
    .global AngleTween_BeginNoCounter
    .global AngleTween_BeginWithBase
    .global AngleTween_StepUnchecked
    .global AngleTween_Clear
    .global AngleFollowRecord_AccelerateXToLimit
    .global AngleFollowRecord_AccelerateXToLimitNegative
    .global AngleFollowRecord_DecayX
    .global AngleFollowRecord_AccelerateYToLimit
    .global AngleFollowRecord_AccelerateYToLimitNegative
    .global AngleFollowRecord_DecayY
    .global AngleTweenScript_Advance
    .global AngleFollowRecord_SetE020RenderAttributes

    /* Shared contact palette feedback; no CRAM submission or lifecycle dispatch. */
    .global PaletteFadePair_TickOrRestore
    .global PaletteFadePair_LoadFromStream

    /* Seven Force policy, despite residency in this physical engine owner. */
    .global SevenForce_BeginDefeatSequenceIfDefeated
    .global SevenForce_ResetRankScaledChaseDelay

    /* Registry adapters: fixed C980, scene descriptors and joint policies. */
    .global AngleFollowScene_Setup5D8
    .global AngleFollowScene_Setup610

    .extern AwardScore
    .extern SoundCommandQueue_Enqueue
    .extern SineTable
    .extern CosineTable
    .extern SevenForce_ScheduleTigerJointTweens
    .extern SevenForce_SpreadTigerJointAngles
    .extern SevenForce_Update
    .extern AngleFollowFormationScene_Update
    .extern AngleFollowRecordBatch_DefaultPackedMappingFrame
    .extern SevenForce_TickSoldierTweenAndSpreadAngles
    .extern SevenForce_IntroJointAngleRow
    .extern SevenForceSoldier_Descriptors
    .extern AngleFollowSetup5D8_Descriptors
    .extern AngleFollowSetup5D8_RadiusLimits
    .extern AngleFollowSetup5D8_RecordParameters
    .extern SharedAngleFollow_OpeningAngleTargets
    .extern AngleFollowFormationScene_BeginTweenNineSlots
    .extern SharedAngleFollow_PaletteData
    .extern SevenForceSoldier_RecordParameters
    .extern SharedAngleFollow_SecondaryRecordParameters
    .extern SharedAngleFollow_OpeningDescriptors
    .extern SharedAngleFollow_OpeningSecondaryDescriptors
    .extern SharedAngleFollow_OpeningRadiusLimits
    .extern SharedAngleFollow_OpeningSecondaryRadiusLimits

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/stages/underground_mine.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/seven_force_fields.inc"
    .include "../../gnu/objects/angle_follow_fields.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ AngleFollowPalette_PrimaryOffset, 0x52
    .equ AngleFollowPalette_SecondaryOffset, 0x72
    .equ MineRoute_HorizontalBit, 1
    /* Native descriptor/word formats consumed by the batch constructor. */
    .equ AngleFollowDescriptor_AddressMask, 0x03FFFFFF
    .equ AngleFollowDescriptor_OrientationMask, 0xF0000000
    .equ AngleFollowDescriptor_FlipMask, 0x08000000
    .equ AngleFollowDescriptor_PaletteMask, 0x03000000
    .equ AngleFollowWord_BaseRecordMask, 0xFFE0
    .equ AngleFollowWord_BaseRecordPrefix, 0xC000
    .equ AngleFollowWord_PriorityMask, 0x1F
    .equ AngleFollowWord_AttributeMask, 0xC000

/*
 * Select an optional eight-frame mapping and follow a sign-extended word-sized
 * base-record pointer. Phase is an even byte index modulo $200, not a full-circle
 * 16-bit angle. Q14 samples times the signed radius, shifted twice, yield 16.16
 * offsets. Radius is the word-wrapped progress+bias, clamped to zero if negative.
 * The old progress supplies this update; a +2 ramp can overshoot an odd limit
 * and takes effect on the next dispatch. No pointer/type/generation check.
 * @input A5 selector-$0028 record; initialized base pointer and optional table
 * @trash D0 D1 D2 D3 D4 D7 A0 A2 A3
 * @effect mapping/attributes, progress and position; no allocation or retirement
 * @note CCR is not a result; parent controllers own phase and batch teardown.
 */

AngleFollowRecord_Update:
    move.w  #0x1FE, d7
    move.w  AngleFollowRecord_OrientationPhase(a5), d0
    add.w  AngleFollowScene_PhaseBias.w, d0
    and.w  d7, d0
    move.l  AngleFollowRecord_MappingAddressTable(a5), d1
    beq.opt  AngleFollowRecord_UpdatePosition
    movea.l  d1, a0
    move.w  AngleFollowRecord_OrientationOffset(a5), d3
    andi.w  #0x800, d3
    move.w  d0, d1
    move.w  recTileAttributes(a5), d2
    andi.w  #VDP_TilePriority|VDP_TilePalette3, recTileAttributes(a5)
    add.w  AngleFollowRecord_OrientationOffset(a5), d1
    and.w  d7, d1
    cmpi.w  #0x100, d1
    bmi.opt  AngleFollowRecord_ClearOrientationBits
    ori.w  #VDP_TileFlipMask, d2
    bra.opt  AngleFollowRecord_ApplyCameraOrientation
AngleFollowRecord_ClearOrientationBits:
    andi.w  #0xE7FF, d2
AngleFollowRecord_ApplyCameraOrientation:
    cmpi.w  #0x100, AngleFollowScene_XPhaseBias.w
    bmi.opt  AngleFollowRecord_InstallMappingFrame
    eori.w  #0x800, d2
AngleFollowRecord_InstallMappingFrame:
    eor.w  d3, d2
    or.w  d2, recTileAttributes(a5)
    asr.w  #0x3, d1
    andi.w  #0x1C, d1
    move.l  (a0, d1.w), recMappingFrame(a5)
AngleFollowRecord_UpdatePosition:
    movea.l  #SineTable, a2
    movea.l  #CosineTable, a3
    move.w  AngleFollowRecord_DistanceProgress(a5), d4
    cmp.w  AngleFollowRecord_DistanceLimit(a5), d4
    bpl.opt  AngleFollowRecord_ApplyDistanceOffset
    addq.w  #0x2, AngleFollowRecord_DistanceProgress(a5)
AngleFollowRecord_ApplyDistanceOffset:
    add.w  AngleFollowScene_RadiusBias.w, d4
    bpl.opt  AngleFollowRecord_SampleCoordinateTables
    moveq  #0, d4
AngleFollowRecord_SampleCoordinateTables:
    move.w  d0, d1
    add.w  AngleFollowScene_XPhaseBias.w, d1
    and.w  d7, d1
    move.w  (a2, d0.w), d0
    move.w  (a3, d1.w), d1
    muls.w  d4, d0
    muls.w  d4, d1
    asl.l  #0x2, d0
    asl.l  #0x2, d1
    movea.w  AngleFollowRecord_BaseRecord(a5), a0
    add.l  recScreenY(a0), d0
    move.l  d0, recScreenY(a5)
    add.l  recScreenX(a0), d1
    move.l  d1, recScreenX(a5)
    rts

/*
 * Shift four-sample angle/Y/X blocks one slot forward, retaining their original
 * fourth samples as the angle/anchor. Write angle/position to the successor
 * block's head; adjacent records consume this chain in dispatch order. Signed
 * offsets must leave room for three preceding samples and one following sample.
 * Each record update
 * advances PhaseAccumulator by PhaseStep; this is not once-per-frame integration.
 * Except StageSelectionOffset $14, X below 192 becomes 192+1/65536 and X at/above
 * 384 becomes 384-1/65536; exactly 192 is left intact. Comparisons use N, so this
 * coordinate contract assumes the normal bounded screen range, not all int32.
 * @input A5 selector-$002C record with angle/position offsets and radius
 * @trash D0 D1 D2 D3 D4 D6 D7 A0 A1 A2 A3
 * @effect pulse, history buffers and 16.16 record position; CCR not a result
 */

PackedSpriteHistoryRecord_Update:
    move.w  PackedSpriteHistory_PhaseAccumulator.w, d6
    add.w  PackedSpriteHistory_PhaseStep.w, d6
    move.w  d6, PackedSpriteHistory_PhaseAccumulator.w
    movea.l  #PackedSpriteHistory_Angles, a0
    adda.w  PackedSpriteHistoryRecord_AngleOffset(a5), a0
    movea.l  a0, a1
    lea.l  PackedSpriteHistory_AngleSampleSize(a1), a1
    move.w  (a0), d0
    move.w  d0, (a1)
    move.w  -(a0), -(a1)
    move.w  -(a0), -(a1)
    move.w  -(a0), -(a1)
    movea.l  #PackedSpriteHistory_YPositions, a0
    adda.w  PackedSpriteHistoryRecord_PositionOffset(a5), a0
    movea.l  a0, a1
    lea.l  PackedSpriteHistory_PositionSampleSize(a1), a1
    movea.l  a1, a2
    move.l  (a0), d2
    move.l  -(a0), -(a1)
    move.l  -(a0), -(a1)
    move.l  -(a0), -(a1)
    movea.l  #PackedSpriteHistory_XPositions, a0
    adda.w  PackedSpriteHistoryRecord_PositionOffset(a5), a0
    movea.l  a0, a1
    lea.l  PackedSpriteHistory_PositionSampleSize(a1), a1
    movea.l  a1, a3
    move.l  (a0), d3
    move.l  -(a0), -(a1)
    move.l  -(a0), -(a1)
    move.l  -(a0), -(a1)
    move.w  #0x1fe, d7
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  PackedSpriteHistoryRecord_Radius(a5), d4
    add.w  AngleFollowScene_RadiusBias.w, d4
    bpl.opt  PackedSpriteHelpers_ClampRadius
    moveq  #0, d4
PackedSpriteHelpers_ClampRadius:
    add.w  d6, d0
    add.w  AngleFollowScene_PhaseBias.w, d0
    and.w  d7, d0
    move.w  d0, d1
    add.w  AngleFollowScene_XPhaseBias.w, d1
    and.w  d7, d1
    move.w  (a0, d0.w), d0
    move.w  (a1, d1.w), d1
    muls.w  d4, d0
    muls.w  d4, d1
    asl.l  #0x2, d0
    asl.l  #0x2, d1
    add.l  d2, d0
    move.l  d0, recScreenY(a5)
    add.l  d3, d1
    cmpi.w  #0x14, StageSelectionOffset.w
    beq.opt  PackedSpriteHelpers_StoreCoordinates
    cmpi.l  #0xc00000, d1
    bpl.opt  PackedSpriteHelpers_ClampMinimumX
    move.l  #0xc00001, d1
PackedSpriteHelpers_ClampMinimumX:
    cmpi.l  #0x1800000, d1
    bmi.opt  PackedSpriteHelpers_StoreCoordinates
    move.l  #0x17fffff, d1
PackedSpriteHelpers_StoreCoordinates:
    move.l  d1, recScreenX(a5)
    move.l  recScreenY(a5), (a2)
    move.l  recScreenX(a5), (a3)
    rts

/*
 * Build D7.w+1 selector-$0028 records without clearing their other fields.
 * Descriptors are tagged longwords: bit 0 chooses inline three-word appearance
 * instead of an eight-pointer packed mapping table. Only the table form decodes
 * the top nibble as phase*$20 and bit 27 as X flip; both forms use palette bits
 * 24-25. AddressMask deliberately retains
 * bits 24-25 (the 68000 bus ignores them). Radius bytes zero-extend to words.
 * Word parameters pack a base record, a priority bucket and tile-attribute bits.
 * Zero descriptors skip mapping/orientation setup but still use the preceding
 * A3 descriptor's palette bits, or incoming A3 for the first record.
 * @input A0 descriptor longwords
 * @input A1 radius bytes
 * @input A2 packed parameter words
 * @input A3 palette-bit source when the first descriptor is zero
 * @input A4 destination record array
 * @input A5 enclosing record
 * @input D7.w count minus one
 * @output A4 advanced by count*$60
 * @output D0.l=0
 * @output D7.w=$FFFF (high word unchanged)
 * @trash D1 D2 D3 D4 D5 D6 A3 A6
 * @effect records, enclosing render flags $0C00, attribute seed/start-mode defaults
 * @note A0/A1/A2/A5 preserved. No bounds/allocation/pointer checks; CCR not a result.
 */

AngleFollowRecordBatch_InitializeDefaults:
    move.w  #0x200, AngleFollowBatch_AttributeSeed.w
/*
 * Same descriptor/radius/parameter format as InitializeDefaults; retain the
 * attribute seed and clear only StartAtLimit before partial construction.
 * @input A0 descriptor longwords
 * @input A1 radius bytes
 * @input A2 packed parameter words
 * @input A3 palette-bit fallback for a zero first descriptor
 * @input A4 destination record array
 * @input A5 enclosing record
 * @input D7.w count minus one
 * @output A4 advanced by count*$60
 * @output D0.l=0
 * @output D7.w=$FFFF, high word retained
 * @trash D1-D6 A3 A6
 * @effect partial records, enclosing render flags and StartAtLimit=0
 * @note A0/A1/A2/A5/SP preserved. No allocation/bounds checks; CCR not a result.
 */
AngleFollowRecordBatch_InitializeKeepPriority:
    clr.w  AngleFollowBatch_StartAtLimit.w
/* Same inputs/outputs; keep both caller-supplied construction globals. */
AngleFollowRecordBatch_Initialize:
    moveq  #0, d0
    move.w  d0, d1
    move.w  d0, d2
    move.w  d0, d3
AngleFollowRecordBatch_InitializeLoop:
    move.l  (a0, d1.w), d4
    beq.opt  AngleFollowRecordBatch_InitializeParameters
    move.l  d4, d5
    move.l  d4, d6
    movea.l  d4, a3
    andi.l  #AngleFollowDescriptor_AddressMask, d4
    andi.l  #AngleFollowDescriptor_OrientationMask, d5
    andi.l  #AngleFollowDescriptor_FlipMask, d6
    btst  #0x0, d4
    bne.opt  AngleFollowRecordBatch_InitializeInlineMapping
    move.w  #RecControl_RenderPacked|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a4)
    move.w  AngleFollowBatch_AttributeSeed.w, recTileAttributes(a4)
    move.l  #AngleFollowRecordBatch_DefaultPackedMappingFrame, recMappingFrame(a4)
    move.l  d4, AngleFollowRecord_MappingAddressTable(a4)
    rol.l  #0x8, d5
    rol.w  #0x1, d5
    swap  d6
    or.w  d6, d5
    move.w  d5, AngleFollowRecord_OrientationOffset(a4)
    bra.opt  AngleFollowRecordBatch_InitializeParameters
AngleFollowRecordBatch_InitializeInlineMapping:
    move.w  #RecControl_RenderEnabled|1<<RecRenderPosition_SuppressShakeBit, recRenderState(a4)
    bclr  #0x0, d4
    movea.l  d4, a6
    move.w  (a6)+, recTileAttributes(a4)
    move.w  (a6)+, recSingleSpriteSizeAndLink(a4)
    move.w  (a6), recSingleSpriteXOffset(a4)
    move.l  d0, AngleFollowRecord_MappingAddressTable(a4)
AngleFollowRecordBatch_InitializeParameters:
    move.w  d0, d4
    move.b  (a1, d3.w), d4
    move.w  d4, AngleFollowRecord_DistanceLimit(a4)
    move.w  d0, AngleFollowRecord_DistanceProgress(a4)
    tst.w  AngleFollowBatch_StartAtLimit.w
    beq.opt  AngleFollowRecordBatch_InitializeDescriptorFields
    move.w  d4, AngleFollowRecord_DistanceProgress(a4)
AngleFollowRecordBatch_InitializeDescriptorFields:
    move.w  d0, AngleFollowRecord_OrientationPhase(a4)
    move.l  #0xFFFF0000, d4
    move.w  (a2, d2.w), d4
    move.w  d4, d5
    andi.w  #AngleFollowWord_BaseRecordMask, d4
    ori.w  #AngleFollowWord_BaseRecordPrefix, d4
    move.l  d4, AngleFollowRecord_BaseRecordLong(a4)
    move.w  d5, d4
    andi.w  #AngleFollowWord_AttributeMask, d4
    andi.w  #AngleFollowWord_PriorityMask, d5
    asl.w  #0x2, d5
    move.b  d5, recRenderPriorityBucket(a4)
    move.l  a3, d5
    andi.l  #AngleFollowDescriptor_PaletteMask, d5
    swap  d5
    asl.w  #0x5, d5
    asr.w  #0x1, d4
    or.w  d4, recTileAttributes(a4)
    or.w  d5, recTileAttributes(a4)
    move.w  #ObjectSelector_AngleFollowRecord, recType(a4)
    addq.w  #0x4, d1
    addq.w  #0x2, d2
    addq.w  #0x1, d3
    lea.l  ObjectRecordSize(a4), a4
    dbra  d7, AngleFollowRecordBatch_InitializeLoop
    ori.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY, recRenderState(a5)
    rts

/*
 * Angle slots are two WORDS (8.8 current angle, signed 8.8 delta), four bytes
 * each. Target low byte gives destination; bit 15 forces negative travel when
 * set and nonnegative travel when clear. This is directional, not shortest-arc:
 * equal negative targets make a full -256-unit turn. Fractional current angle
 * is ignored when forming the delta, but retained in the slot. DIVS truncates
 * toward zero and the stepper neither snaps to target nor clears the delta.
 */

/*
 * @input D3.w positive duration
 * @input D7.w slots minus one (0..16 for default base)
 * @input A0 target words
 * @input A5 owner record
 * @output A0 advanced by 2*count
 * @output A1 advanced by 4*count
 * @output D7.w=$FFFF
 * @trash D0 D1 D2 D4 D5 D6
 * @effect owner counter and slot deltas; current angles unchanged; CCR not a result
 * @note Duration >=2 covers every direction/current/target without DIVS overflow.
 * Duration 1 requires signed angular delta in [-128,127]; zero traps. No checks.
 */
AngleTween_Begin:
    move.w  d3, AngleTween_RemainingFrames(a5)
/*
 * Install default-slot deltas without writing the enclosing counter.
 * @input D3.w positive duration, same DIVS domain as AngleTween_Begin
 * @input D7.w slots minus one (0..16)
 * @input A0 target words
 * @output A0 advanced by 2*count
 * @output A1 default slot base+4*count
 * @output D7.w=$FFFF
 * @trash D0 D1 D2 D4 D5 D6
 * @effect selected slot deltas only; current angles/counters unchanged
 * @note A5 is not read. Directional rounding and duration limits are those of
 *       AngleTween_Begin; no checks, CCR not a result. SP preserved.
 */
AngleTween_BeginNoCounter:
    movea.l  #AngleTweenSlots, a1
/*
 * Install deltas at a caller-supplied slot base, without a counter store.
 * @input D3.w positive duration, same DIVS domain as AngleTween_Begin
 * @input D7.w slots minus one
 * @input A0 target words
 * @input A1 writable angle/delta slots
 * @output A0 advanced by 2*count
 * @output A1 advanced by 4*count
 * @output D7.w=$FFFF
 * @trash D0 D1 D2 D4 D5 D6
 * @effect selected slot deltas only; current angles/counters unchanged
 * @note A5 not read; no array/duration check, CCR not a result. SP preserved.
 */
AngleTween_BeginWithBase:
    move.w  #0xFF, d4
    moveq  #0, d5
    move.w  #0xFF00, d6
AngleTween_BeginLoop:
    move.w  (a0)+, d1
    move.w  (a1)+, d2
    lsr.w  #0x8, d2
    move.w  d1, d0
    and.w  d4, d1
    sub.w  d2, d1
    move.w  d0, d0
    bpl.opt  AngleTween_NormalizePositiveTarget
    cmp.w  d5, d1
    bmi.opt  AngleTween_StoreDelta
    or.w  d6, d1
    bra.opt  AngleTween_StoreDelta
AngleTween_NormalizePositiveTarget:
    cmp.w  d5, d1
    bpl.opt  AngleTween_StoreDelta
    and.w  d4, d1
AngleTween_StoreDelta:
    ext.l  d1
    lsl.l  #0x8, d1
    divs.w  d3, d1
    move.w  d1, (a1)+
    dbra  d7, AngleTween_BeginLoop
    rts

/*
 * Unrooted static entry: install target low bytes as 8.8 angles, zero deltas.
 * @input A0 target words
 * @input D7.w slots minus one (0..16)
 * @output A0 advanced by 2*count
 * @output A1 advanced by 4*count
 * @output D1.l=0
 * @output D7.w=$FFFF
 * @trash D0
 * @effect selected default slots; counters untouched; CCR not a result
 */
AngleTween_SetImmediate:
    movea.l  #AngleTweenSlots, a1
    moveq  #0, d1
AngleTween_SetImmediateLoop:
    move.w  (a0)+, d0
    asl.w  #0x8, d0
    move.w  d0, (a1)+
    move.w  d1, (a1)+
    dbra  d7, AngleTween_SetImmediateLoop
    rts

/*
 * Unrooted guarded entry. A nonzero word counter is decremented before one step;
 * zero returns without touching slots or D7. It does not clear motion at expiry.
 * @input A5 counter owner
 * @input D7.w slots minus one (0..16)
 * @trash D0 D1 D7 A0 A1
 * @effect counter and selected default angles; CCR not a result
 */
AngleTween_Step:
    move.w  AngleTween_RemainingFrames(a5), d1
    beq.opt  AngleTween_StepReturn
    subq.w  #0x1, AngleTween_RemainingFrames(a5)
/*
 * @input D7.w slots minus one (0..16); no counter guard or decrement
 * @output A0/A1=slot base+4*count
 * @output D7.w=$FFFF
 * @trash D0 D1
 * @effect angles += deltas modulo $10000; deltas retained; CCR not a result
 */
AngleTween_StepUnchecked:
    movea.l  #AngleTweenSlots, a0
    movea.l  a0, a1
AngleTween_StepLoop:
    move.w  (a0)+, d0
    move.w  (a0)+, d1
    add.w  d0, d1
    move.w  d1, (a1)
    lea.l  AngleTweenSlotSize(a1), a1
    dbra  d7, AngleTween_StepLoop
AngleTween_StepReturn:
    rts

/*
 * SEVEN FORCE POLICY: not part of the reusable tween mechanism. Negative
 * vitality awards BCD 11111 and clears collision membership through
 * the first zero-type record. This does not hide or retire the batch. There is
 * no phase guard; installing positive form vitality or final zero closes the
 * negative-vitality condition. The enclosing controller owns the next phase.
 * Nonnegative remaining-form count selects a three-entry permutation; otherwise
 * enter final defeat (phase $2C, return $38) and enqueue $F6.
 * @input A5 SevenForce controller record
 * @trash D0 A0 A1 A2 A3 A4
 * @effect score/HUD request, collision membership, controller/form/banner state
 * @note Tables require permutation offset 0,4,...,$1C and cursor 0,2,4; unchecked.
 * CCR is not a result. Nonnegative vitality changes only D0.w and CCR.
 */
SevenForce_BeginDefeatSequenceIfDefeated:
    move.w  recVitality(a5), d0
    bpl.w  SevenForce_BeginDefeatSequenceReturn
    move.l  #0x11111, d0 /* 11,111 pts (BCD) */
    jsr  AwardScore.l
    bsr.w  AngleFollowRecords_ClearByteField21
    moveq  #0, d0
    move.w  #SevenForce_Phase_IntroRetireAndFade, recState(a5)
    move.w  #0x20, SevenForce_AngleOrSpawnTimer(a5)
    move.w  d0, recRenderPriorityBucket(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    subq.w  #0x1, SevenForce_SceneSpawnCount.w
    bpl.opt  SevenForce_SelectNextForm
    move.w  #SevenForce_Phase_IntroFadeOut, recState(a5)
    move.w  #0x38, SevenForce_TransitionReturnPhase(a5)
    move.w  #0x150, SevenForce_TargetAnchorX(a5)
    move.w  #0xE0, SevenForce_TargetAnchorY(a5)
    move.w  #0x0, recVitality(a5)
    move.b  #Sound_FadeOut, d0
    jmp  SoundCommandQueue_Enqueue.l
SevenForce_SelectNextForm:
    move.w  #BannerMode_BossBarBegin, BannerMode.w
    move.w  #FixedRecordC980, BannerBossRecord.w
    btst  #MineRoute_HorizontalBit, UndergroundMine_RouteModeLowByte.w
    beq.opt  SevenForce_SelectNextVerticalForm
    movea.l  #SevenForce_FormPermutationPointerTable, a0
    move.w  SevenForce_SceneRandomPhase.w, d0
    movea.l  (a0, d0.w), a0
    move.w  SevenForce_SceneSetupScratchLow.w, d0
    move.w  (a0, d0.w), d0
    addq.w  #0x2, SevenForce_SceneSetupScratchLow.w
    cmpi.w  #0x6, SevenForce_SceneSetupScratchLow.w
    bmi.opt  SevenForce_ConfigureNextHorizontalForm
    move.w  #0x0, SevenForce_SceneSetupScratchLow.w
SevenForce_ConfigureNextHorizontalForm:
    movea.l  #SevenForce_HorizontalFormPhases, a0
    movea.l  #SevenForce_HorizontalFormTargetXs, a1
    movea.l  #SevenForce_HorizontalFormTargetYs, a2
    movea.l  #SevenForce_HorizontalFormVitalities, a3
    movea.l  #SevenForce_HorizontalFormSceneModes, a4
    bra.opt  SevenForce_ApplyNextFormParameters
SevenForce_SelectNextVerticalForm:
    movea.l  #SevenForce_FormPermutationPointerTable, a0
    move.w  SevenForce_ScenePhaseOffset.w, d0
    movea.l  (a0, d0.w), a0
    move.w  SevenForce_SceneSetupScratchHigh.w, d0
    move.w  (a0, d0.w), d0
    addq.w  #0x2, SevenForce_SceneSetupScratchHigh.w
    cmpi.w  #0x6, SevenForce_SceneSetupScratchHigh.w
    bmi.opt  SevenForce_ConfigureNextVerticalForm
    move.w  #0x0, SevenForce_SceneSetupScratchHigh.w
SevenForce_ConfigureNextVerticalForm:
    movea.l  #SevenForce_VerticalFormPhases, a0
    movea.l  #SevenForce_VerticalFormTargetXs, a1
    movea.l  #SevenForce_VerticalFormTargetYs, a2
    movea.l  #SevenForce_VerticalFormVitalities, a3
    movea.l  #SevenForce_VerticalFormSceneModes, a4
SevenForce_ApplyNextFormParameters:
    move.w  (a0, d0.w), SevenForce_TransitionReturnPhase(a5)
    move.w  (a1, d0.w), SevenForce_TargetAnchorX(a5)
    move.w  (a2, d0.w), SevenForce_TargetAnchorY(a5)
    move.w  (a3, d0.w), recVitality(a5)
    move.w  (a4, d0.w), UndergroundMine_RouteModeOffset.w
SevenForce_BeginDefeatSequenceReturn:
    rts

/*
 * Indexed by $FFFF9200 or $FFFF921C, both already byte offsets. Every entry
 * points into the three-word row block below. The eight rows are the six
 * permutations of {$0, $2, $4} plus two repeats, so each orientation visits
 * its three forms in a shuffled order, cycled by $FFFF921E/$FFFF9220.
 */
SevenForce_FormPermutationPointerTable:
    .4byte  SevenForce_FormPermutationRows
    .4byte  SevenForce_FormPermutationRows+0x06
    .4byte  SevenForce_FormPermutationRows+0x0C
    .4byte  SevenForce_FormPermutationRows+0x12
    .4byte  SevenForce_FormPermutationRows+0x18
    .4byte  SevenForce_FormPermutationRows+0x1E
    .4byte  SevenForce_FormPermutationRows+0x24
    .4byte  SevenForce_FormPermutationRows+0x2A

SevenForce_FormPermutationRows:
    .2byte  0x0000,0x0002,0x0004
    .2byte  0x0000,0x0004,0x0002
    .2byte  0x0002,0x0000,0x0004
    .2byte  0x0002,0x0004,0x0000
    .2byte  0x0004,0x0000,0x0002
    .2byte  0x0004,0x0002,0x0000
    .2byte  0x0000,0x0002,0x0004
    .2byte  0x0004,0x0002,0x0000

/*
 * The first five rows describe the horizontal forms; the next five describe
 * the vertical forms. Each column is one form. Stored vitality is one below
 * the value printed by the HUD, which independently fixes the public identity
 * of every phase: Tiger/Crab/Blaster and Tails/Urchin/Eagle respectively.
 */
SevenForce_HorizontalFormSceneModes:
    .2byte  UndergroundMine_RouteModeTiger,UndergroundMine_RouteModeCrabOrBlaster,UndergroundMine_RouteModeCrabOrBlaster
SevenForce_HorizontalFormPhases:
    .2byte  SevenForce_FormPhase_Tiger,SevenForce_FormPhase_Crab,SevenForce_FormPhase_Blaster
SevenForce_HorizontalFormTargetXs:
    .2byte  0x00B0,0x00E0,0x0160
SevenForce_HorizontalFormTargetYs:
    .2byte  0x010C,0x00F8,0x00F8
SevenForce_HorizontalFormVitalities:
    .2byte  SevenForce_FormVitality_Tiger,SevenForce_FormVitality_Crab,SevenForce_FormVitality_Blaster /* HUD: 4203, 4505, 4007 */
SevenForce_VerticalFormSceneModes:
    .2byte  UndergroundMine_RouteModeTailsOrEagle,UndergroundMine_RouteModeUrchin,UndergroundMine_RouteModeTailsOrEagle
SevenForce_VerticalFormPhases:
    .2byte  SevenForce_FormPhase_Tails,SevenForce_FormPhase_Urchin,SevenForce_FormPhase_Eagle
SevenForce_VerticalFormTargetXs:
    .2byte  0x0120,0x0120,0x0120
SevenForce_VerticalFormTargetYs:
    .2byte  0x0140,0x0100,0x0120
SevenForce_VerticalFormVitalities:
    .2byte  SevenForce_FormVitality_Tails,SevenForce_FormVitality_Urchin,SevenForce_FormVitality_Eagle /* HUD: 4102, 4304, 4006 */

/*
 * RECORD/TWEEN MECHANISMS resume after the Seven Force form tables.
 * Unrooted static entry. Mark matching $0028/$002C records for scheduler
 * retirement in the 33-slot C9E0..D5E0 window; does not clear them immediately.
 * @trash D0 D1 D2 D3 D7 A0
 * @effect matching render states=$1000; no allocation; CCR not a result
 */
AngleFollow_InitializePackedSpriteRecordRenderStates:
    move.w  #0x1000, d0
    move.w  #ObjectSelector_AngleFollowRecord, d1
    move.w  #ObjectSelector_PackedSpriteHistoryRecord, d2
    move.w  #0x20, d7
    movea.l  #FixedRecordC9E0, a0
AngleFollow_InitializePackedSpriteRecordRenderStatesLoop:
    move.w  recType(a0), d3
    cmp.w  d1, d3
    beq.opt  AngleFollow_SetMatchingRecordField02
    cmp.w  d2, d3
    bne.opt  AngleFollow_AdvanceRecordField02Loop
AngleFollow_SetMatchingRecordField02:
    move.w  d0, recRenderState(a0)
AngleFollow_AdvanceRecordField02Loop:
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, AngleFollow_InitializePackedSpriteRecordRenderStatesLoop
    rts

/*
 * Reset all 17 four-byte slots, including deltas; no owner counters are reset.
 * @output D0.l=0
 * @output D7.w=$FFFF
 * @output A0=AngleTweenSlots+68
 * @effect all angle slots zero; Z=1, N/V/C=0, X unchanged
 */
AngleTween_Clear:
    move.w  #AngleTweenSlotCount-1, d7
    moveq  #0, d0
    movea.l  #AngleTweenSlots, a0
AngleTween_ClearLoop:
    move.l  d0, (a0)+
    dbra  d7, AngleTween_ClearLoop
    rts

/*
 * Bounds-gated acceleration, not a clamp to the nominal velocity limit. The
 * N-only comparisons assume bounded screen coordinates and no subtract overflow.
 * Equality permits one more step, so positive motion can reach limit+step.
 * @input A5 record
 * @input D0.l nonnegative nominal limit
 * @input D1.l positive 16.16 step
 * @trash D0
 * @effect X >=$200 clears X motion; otherwise add step while motion <= limit
 * @note Position unchanged; CCR is path-dependent, not a service result.
 */
AngleFollowRecord_AccelerateXToLimit:
    cmpi.w  #0x200, recScreenX(a5)
    bpl.opt  AngleFollowRecord_ClearMotionX
    cmp.l  recMotionX(a5), d0
    bmi.opt  AngleFollowRecord_AccelerateXReturn
    add.l  d1, recMotionX(a5)
    rts
AngleFollowRecord_ClearMotionX:
    moveq  #0, d0
    move.l  d0, recMotionX(a5)
AngleFollowRecord_AccelerateXReturn:
    rts

/*
 * Same inputs; X <$40 clears motion. Negative threshold is ~limit = -limit-1,
 * not NEG.L limit. Subtract a step only while motion > ~limit, without snapping.
 * @input A5 record
 * @input D0.l nonnegative limit
 * @input D1.l positive 16.16 step
 * @trash D0
 * @effect X motion only; CCR not a result
 */
AngleFollowRecord_AccelerateXToLimitNegative:
    cmpi.w  #0x40, recScreenX(a5)
    bmi.opt  AngleFollowRecord_ClearMotionX
    eori.l  #0xFFFFFFFF, d0
    cmp.l  recMotionX(a5), d0
    bpl.opt  AngleFollowRecord_AccelerateXReturn
    sub.l  d1, recMotionX(a5)
    rts

/*
 * @input A5 record
 * @input D1.l positive 16.16 decay step (no arithmetic overflow)
 * @trash D0
 * @effect move X motion toward zero, clear on sign crossing; CCR not a result
 */
AngleFollowRecord_DecayX:
    move.l  recMotionX(a5), d0
    bpl.opt  AngleFollowRecord_DecayPositiveX
    add.l  d1, recMotionX(a5)
    bpl.opt  AngleFollowRecord_ClearMotionX
    rts
AngleFollowRecord_DecayPositiveX:
    sub.l  d1, recMotionX(a5)
    bmi.opt  AngleFollowRecord_ClearMotionX
    rts

/*
 * Same acceleration domain as X; Y >=$160 clears Y motion.
 * @input A5 record
 * @input D0.l nonnegative limit
 * @input D1.l positive 16.16 step
 * @trash D0
 * @effect add step while Y motion <= limit; no velocity clamp; CCR not a result
 */
AngleFollowRecord_AccelerateYToLimit:
    cmpi.w  #0x160, recScreenY(a5)
    bpl.opt  AngleFollowRecord_ClearMotionY
    cmp.l  recMotionY(a5), d0
    bmi.opt  AngleFollowRecord_AccelerateYReturn
    add.l  d1, recMotionY(a5)
    rts
AngleFollowRecord_ClearMotionY:
    moveq  #0, d0
    move.l  d0, recMotionY(a5)
AngleFollowRecord_AccelerateYReturn:
    rts

/*
 * @input A5 record
 * @input D0.l nonnegative limit
 * @input D1.l positive 16.16 step
 * @trash D0
 * @effect Y <$90 clears motion; otherwise subtract while motion > ~limit
 * @note Same bounded arithmetic domain as X; CCR not a result.
 */
AngleFollowRecord_AccelerateYToLimitNegative:
    cmpi.w  #0x90, recScreenY(a5)
    bmi.opt  AngleFollowRecord_ClearMotionY
    eori.l  #0xFFFFFFFF, d0
    cmp.l  recMotionY(a5), d0
    bpl.opt  AngleFollowRecord_AccelerateNegativeYReturn
    sub.l  d1, recMotionY(a5)
AngleFollowRecord_AccelerateNegativeYReturn:
    rts

/*
 * @input A5 record
 * @input D1.l positive 16.16 decay step (no arithmetic overflow)
 * @trash D0
 * @effect move Y motion toward zero, clear on sign crossing; CCR not a result
 */
AngleFollowRecord_DecayY:
    move.l  recMotionY(a5), d0
    bpl.opt  AngleFollowRecord_DecayPositiveY
    add.l  d1, recMotionY(a5)
    bpl.opt  AngleFollowRecord_ClearMotionY
    rts
AngleFollowRecord_DecayPositiveY:
    sub.l  d1, recMotionY(a5)
    bmi.opt  AngleFollowRecord_ClearMotionY
    rts

/*
 * Decrement before testing: nonnegative countdown N loads the next step on call
 * N+1. Each six-byte step is a target-row pointer and signed duration; a negative
 * duration redirects the cursor and is followed immediately, without cycle or
 * bounds checks. Live duration zero reaches DIVS-by-zero; authored rows are positive.
 * @input A5 script owner
 * @input D7.w selected slots minus one, consumed only on new step
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1
 * @effect cursor/countdown and new default-slot deltas; CCR not a result
 * @note Negative countdown is not a general force-load sentinel: $8000 wraps
 * to $7FFF and returns. Authored callers seed zero or use the normal countdown.
 */
AngleTweenScript_Advance:
    subq.w  #0x1, AngleTweenScript_RemainingFrames(a5)
    bpl.opt  AngleTweenScript_AdvanceReturn
AngleTweenScript_LoadNextStep:
    movea.l  AngleTweenScript_StepCursor(a5), a1
    movea.l  (a1)+, a0
    move.w  (a1), d3
    bpl.opt  AngleTweenScript_BeginStep
    move.l  a0, AngleTweenScript_StepCursor(a5)
    bra.opt  AngleTweenScript_LoadNextStep
AngleTweenScript_BeginStep:
    addi.l  #AngleTweenScriptStepSize, AngleTweenScript_StepCursor(a5)
    move.w  d3, AngleTweenScript_RemainingFrames(a5)
    bra.w  AngleTween_BeginNoCounter
AngleTweenScript_AdvanceReturn:
    rts

/*
 * SEVEN FORCE POLICY: reset chase delay to ((rank XOR $E)+1)*16+$20.
 * In the authored even rank
 * domain 0,2,...,$E this falls from $110 to $30; no range check is performed.
 * @trash D0
 * @effect SevenForce_SceneTimer; CCR not a result
 */
SevenForce_ResetRankScaledChaseDelay:
    move.w  RunningRank.w, d0
    eori.w  #RunningRank_Max, d0
    addq.w  #0x1, d0
    asl.w  #0x4, d0
    addi.w  #0x20, d0
    move.w  d0, SevenForce_SceneTimer.w
    rts

/*
 * Install symmetric primary contact bounds and collision membership for an
 * active controller motion state.
 * @input A5 object record
 * @preserve A0-A6 D0-D7
 * @effect writes recPrimaryBoundsLocalTop and recCollisionMembership
 * @note All registers preserved; N/Z from the $20 byte store, V/C=0, X unchanged.
 */
AngleFollowRecord_SetE020RenderAttributes:
    move.l  #RecBounds(-32, 32, -32, 32), recPrimaryBoundsLocalTop(a5)
    move.b  #(1<<CollisionList2Bit), recCollisionMembership(a5)
    rts

/*
 * Clear collision membership from C980 through the first zero-type record.
 * No pool bound: caller must supply a terminating zero. Display and type survive.
 */
AngleFollowRecords_ClearByteField21:
    movea.w  #FixedRecordC980, a0
AngleFollowRecords_ClearByteField21Loop:
    move.w  recType(a0), d0
    beq.opt  AngleFollowRecords_ClearByteField21Return
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    lea.l  ObjectRecordSize(a0), a0
    bra.opt  AngleFollowRecords_ClearByteField21Loop
AngleFollowRecords_ClearByteField21Return:
    rts

/*
 * SHARED PALETTE FEEDBACK: both Seven Force and the formation scene call this.
 * Damage bit 5 enables a three-call flash cadence for a nonnegative counter
 * (zero flashes immediately, then reloads 2). Other calls restore six colours
 * from target-palette shadows; an inactive damage bit leaves the counter alone.
 * @input A5 controller with collision status; initialized shadow colours/counter
 * @trash A0 A1 A2 A3
 * @effect six current-palette words and optional flash counter; no direct VDP I/O
 * @note CCR is not a result; all data registers and A4/A5/A6 preserved.
 */
PaletteFadePair_TickOrRestore:
    movea.w  #CurrentPaletteBuffer+AngleFollowPalette_PrimaryOffset, a0
    movea.w  #CurrentPaletteBuffer+AngleFollowPalette_SecondaryOffset, a1
    btst  #CollisionStatus_Damage2SubjectBit, recCollisionStatus(a5)
    beq.opt  PaletteFadePair_RestoreFromShadows
    subq.w  #0x1, AngleFollowPalette_FlashCountdown.w
    bpl.opt  PaletteFadePair_RestoreFromShadows
    move.w  #0x2, AngleFollowPalette_FlashCountdown.w
    move.w  #0x444, (a0)+
    move.w  #0x666, (a0)+
    move.w  #0x888, (a0)+
    move.w  #0x888, (a1)+
    move.w  #0xBBB, (a1)+
    move.w  #0xEEE, (a1)+
    rts
PaletteFadePair_RestoreFromShadows:
    movea.w  #TargetPaletteBuffer+AngleFollowPalette_PrimaryOffset, a2
    movea.w  #TargetPaletteBuffer+AngleFollowPalette_SecondaryOffset, a3
    move.w  (a2)+, (a0)+
    move.w  (a2)+, (a0)+
    move.w  (a2)+, (a0)+
    move.w  (a3)+, (a1)+
    move.w  (a3)+, (a1)+
    move.w  (a3)+, (a1)+
    rts

/*
 * Load two colour triples, six source words total, into live and target/shadow
 * palette buffers. Each source word is written to both buffers.
 * @input A4 six colour words (12 bytes)
 * @output A4 advanced by 12
 * @output A0/A1/A2/A3 point just past the written triples
 * @effect live and shadow palette triples; no direct VDP I/O
 * @note All data registers preserved; CCR from final colour MOVE.W, X unchanged.
 */
PaletteFadePair_LoadFromStream:
    movea.w  #CurrentPaletteBuffer+AngleFollowPalette_PrimaryOffset, a0
    movea.w  #CurrentPaletteBuffer+AngleFollowPalette_SecondaryOffset, a1
    movea.w  #TargetPaletteBuffer+AngleFollowPalette_PrimaryOffset, a2
    movea.w  #TargetPaletteBuffer+AngleFollowPalette_SecondaryOffset, a3
    move.w  (a4), (a0)+
    move.w  (a4)+, (a2)+
    move.w  (a4), (a0)+
    move.w  (a4)+, (a2)+
    move.w  (a4), (a0)+
    move.w  (a4)+, (a2)+
    move.w  (a4), (a1)+
    move.w  (a4)+, (a3)+
    move.w  (a4), (a1)+
    move.w  (a4)+, (a3)+
    move.w  (a4), (a1)+
    move.w  (a4)+, (a3)+
    rts

/*
 * SCENE SETUP ADAPTER: one-shot Story/Ending setup, not a generic constructor.
 * Build nine records including the owner,
 * restore its $5D8 selector, then seed eight child orientation phases (+$56),
 * not tile attributes. Phase 4 and all later nonzero phases return untouched.
 * @input A5 fixed C980 controller, phase zero; space for nine records
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A6
 * @effect batch, phase, construction globals, live/shadow palettes; no direct I/O
 * @note A5 preserved; no allocation, slot clear, or owner retirement; CCR not a result.
 */
AngleFollowScene_Setup5D8:
    tst.w  recState(a5)
    bne.opt  AngleFollowScene_Setup5D8Return
    addq.w  #0x4, recState(a5)
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream(pc)
    moveq  #8, d7
    movea.l  #AngleFollowSetup5D8_Descriptors, a0
    movea.l  #AngleFollowSetup5D8_RadiusLimits, a1
    movea.l  #AngleFollowSetup5D8_RecordParameters, a2
    movea.w  a5, a4
    move.w  #0x300, AngleFollowBatch_AttributeSeed.w
    move.w  #0x1, AngleFollowBatch_StartAtLimit.w
    bsr.w  AngleFollowRecordBatch_Initialize
    move.w  #ObjectSelector_AngleFollowScene_Setup5D8, recType(a5)
    move.w  #0x360|VDP_TilePalette3, recTileAttributes(a5)
    movea.w  #FixedRecordC9E0+AngleFollowRecord_OrientationPhase, a0
    movea.l  #SevenForce_IntroJointAngleRow, a1
    move.w  #0x7, d7
AngleFollowScene_CopyRecordAngleRowLoop:
    move.w  (a1)+, (a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, AngleFollowScene_CopyRecordAngleRowLoop
AngleFollowScene_Setup5D8Return:
    rts

/*
 * SCENE SETUP ADAPTER: Ending-rooted; no exclusivity claim.
 * Build 17+12 adjacent records,
 * with the second descriptor/byte input sharing the first array's five-entry
 * suffix but using a fresh word row. Restore the owner selector, begin nine
 * tween slots at duration 18, and position it. Nonzero phases tail-call the
 * Seven Force counter/spread service; external scene code owns retirement.
 * @input A5 fixed C980 controller, phase zero for setup; space for 29 records
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A6
 * @effect records, owner motion/phase, construction globals, palettes and tween
 * @note A5 preserved; no allocation or full clear; CCR not a result.
 */
AngleFollowScene_Setup610:
    tst.w  recState(a5)
    beq.opt  AngleFollowScene_Setup610Initialize
    jmp  SevenForce_TickSoldierTweenAndSpreadAngles.l
AngleFollowScene_Setup610Initialize:
    addq.w  #0x4, recState(a5)
    movea.l  #SharedAngleFollow_PaletteData, a4
    jsr  PaletteFadePair_LoadFromStream(pc)
    moveq  #16, d7
    movea.l  #SharedAngleFollow_OpeningDescriptors, a0
    movea.l  #SharedAngleFollow_OpeningRadiusLimits, a1
    movea.l  #SevenForceSoldier_RecordParameters, a2
    movea.w  a5, a4
    move.w  #0x8000, AngleFollowBatch_AttributeSeed.w
    move.w  #0x1, AngleFollowBatch_StartAtLimit.w
    bsr.w  AngleFollowRecordBatch_Initialize
    moveq  #11, d7
    movea.l  #SharedAngleFollow_OpeningSecondaryDescriptors, a0
    movea.l  #SharedAngleFollow_OpeningSecondaryRadiusLimits, a1
    movea.l  #SharedAngleFollow_SecondaryRecordParameters, a2
    bsr.w  AngleFollowRecordBatch_Initialize
    move.w  #ObjectSelector_AngleFollowScene_Setup610, recType(a5)
    movea.l  #SharedAngleFollow_OpeningAngleTargets, a0
    moveq  #18, d3
    jsr  AngleFollowFormationScene_BeginTweenNineSlots.l
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    move.w  #0x200, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  #0x100, AngleFollowRecord_DistanceProgress(a5)
    move.w  #0x20, AngleFollowRecord_OrientationPhase(a5)
    rts
