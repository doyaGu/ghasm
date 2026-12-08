/*
 * Angle-follow and tween views. These are distinct unions, not one record type.
 * Selector $0028 follows a base record; $002C follows a four-sample history.
 * Tween/script counters belong to the enclosing Seven Force/formation record.
 * The reusable mechanisms use fixed scene RAM, not a reentrant context. Scene
 * policy owns initialization, slot counts, stepping order and retirement.
 */
    .ifndef GUNSTAR_GNU_OBJECT_ANGLE_FOLLOW_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_ANGLE_FOLLOW_FIELDS_INC,1

    /* Shared storage: controllers construct/seed, mechanisms consume/update.
     * AngleTween_Clear resets the 17 slots only, not these histories, owner
     * counters or C980 biases. History-pair construction clears 100 bytes at
     * each history base; individual $002C handlers advance their own windows.
     * Spaceflight's earlier plane-B controller overlays the same $9000 area;
     * neither view can be treated as independently allocated scene storage. */
    .equ AngleTweenSlots, -0x7000
    .equ PackedSpriteHistory_Angles, -0x6F80
    .equ PackedSpriteHistory_YPositions, -0x6F00
    .equ PackedSpriteHistory_XPositions, -0x6E80

    /* Synchronous construction inputs, not persistent scene policy.
     * Defaults writes seed=$0200 then clears StartAtLimit; KeepPriority retains
     * seed but clears StartAtLimit. Private Initialize retains both for the
     * Story/Ending setup adapters. No entry saves/restores the caller's views.
     * After return $8040 may become history birth radius, then pending attack;
     * writing a new construction seed invalidates any pending attack there. */
    .equ AngleFollowBatch_AttributeSeed, -0x7FC0
    .equ AngleFollowBatch_StartAtLimit, -0x7FBE

    /* Shared readers' views of Seven Force's scene words. These are not new
     * storage: history dispatch adds PhaseStep once per record (not per frame),
     * and hit-flash uses its own three-call countdown. The scene seeds them. */
    .equ PackedSpriteHistory_PhaseStep, SevenForce_SceneAngle
    .equ PackedSpriteHistory_PhaseAccumulator, SevenForce_ScenePulse
    .equ AngleFollowPalette_FlashCountdown, SevenForce_SceneFadePhase

    .equ AngleFollowRecord_BaseRecordLong, 0x48
    .equ AngleFollowRecord_BaseRecord, 0x4A
    .equ AngleFollowRecord_MappingAddressTable, 0x4C
    .equ AngleFollowRecord_OrientationOffset, 0x50
    .equ AngleFollowRecord_DistanceLimit, 0x52
    .equ AngleFollowRecord_DistanceProgress, 0x54
    .equ AngleFollowRecord_OrientationPhase, 0x56

    /* Fixed C980 controller unions shared with scripted scene anchors. These
     * biases are read by followers/history records even when A5 is a child.
     * A controller's retype is not a reset of the three bias words. */
    .equ AngleFollowScene_RadiusBias, FixedRecordC980+0x50
    .equ AngleFollowScene_XPhaseBias, FixedRecordC980+0x54
    .equ AngleFollowScene_PhaseBias, FixedRecordC980+0x56

    .equ PackedSpriteHistoryRecord_AngleOffset, 0x48
    .equ PackedSpriteHistoryRecord_PositionOffset, 0x50
    .equ PackedSpriteHistoryRecord_Radius, 0x52
    .equ PackedSpriteHistory_AngleSampleSize, 2
    .equ PackedSpriteHistory_PositionSampleSize, 4
    /* Each successive sprite trails four samples farther behind the head. */
    .equ PackedSpriteHistory_AngleRecordStride, PackedSpriteHistory_AngleSampleSize*4
    .equ PackedSpriteHistory_PositionRecordStride, PackedSpriteHistory_PositionSampleSize*4
    /* The six-record birth helper consumes this WORD as radius, not render
     * attributes or an attack phase. Those other $8040 views are exclusive. */
    .equ PackedSpriteHistory_BirthRadius, -0x7FC0

    .equ AngleTween_RemainingFrames, 0x4A
    .equ AngleTweenScript_StepCursor, 0x58
    .equ AngleTweenScript_RemainingFrames, 0x5E
    .equ AngleTweenSlot_Angle, 0
    .equ AngleTweenSlot_Delta, 2
    .equ AngleTweenSlotSize, 4
    .equ AngleTweenSlotCount, 17
    .equ AngleTweenScriptStepSize, 6

    .endif
