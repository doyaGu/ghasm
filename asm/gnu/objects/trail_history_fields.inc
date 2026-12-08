/* Selector $04DC: the timeline creates a leader; the leader creates followers. */
    .ifndef GUNSTAR_GNU_TRAIL_HISTORY_FIELDS_INC
    .set GUNSTAR_GNU_TRAIL_HISTORY_FIELDS_INC,1

    .equ TrailHistoryFollower_FollowerPhase, 0x04
    /* TrailHistoryFollower_FollowerPhaseTable entries, by handler. */
    .equ TrailHistoryFollower_FollowerPhase_InitializeTrailHistory, 0x00
    .equ TrailHistoryFollower_FollowerPhase_UpdateTrailFollower, 0x04
    .equ TrailHistoryFollower_FollowerPhase_AnimateAndSteer, 0x08
    .equ TrailHistoryFollower_FollowerPhase_RetireWhenOutsideArena, 0x0C
    .equ TrailHistoryFollower_FollowerPhase_FollowParentAndSetFlip, 0x10
    /* Nonzero writes the shared history before dispatch; zero checks the parent. */
    .equ TrailHistoryFollower_UpdateMode, 0x06
    /* Leader-only 16.16 speed. MULS reads its integer word, not the fraction. */
    .equ TrailHistoryFollower_TravelSpeed, 0x48
    .equ TrailHistoryFollower_AnimationTimer, 0x4C
    .equ TrailHistoryFollower_TrailLifetime, 0x4E
    .equ TrailHistoryFollower_HeadingAngle, 0x56
    /* Word pointer and byte offset for mode-zero followers. */
    .equ TrailHistoryFollower_ParentRecord, 0x5A
    .equ TrailHistoryFollower_HistoryOffset, 0x5C
    .equ TrailHistoryFollower_AnimationOffset, 0x5E
    .equ TrailHistoryFollower_SpriteOffsetPair, 0x0A

    .endif
