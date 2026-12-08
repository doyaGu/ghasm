/* Sequence and director views; neither constructor clears a whole record. */
    .ifndef GUNSTAR_GNU_ARENA_PATTERN_SEQUENCE_FIELDS_INC
    .set GUNSTAR_GNU_ARENA_PATTERN_SEQUENCE_FIELDS_INC,1

/* $0530 authored arena sequence: +$4A indexes word delays in bytes.
 * Event $94 overwrites DFA0 and clears only these two words.
 */
    .equ ArenaPatternSequenceEmitter_FixedRecord, ObjectPoolDE80Start+3*ObjectRecordSize
    .equ ArenaPatternSequenceEmitter_SpawnTimer, 0x48
    .equ ArenaPatternSequenceEmitter_SequenceOffset, 0x4A

/* $04A4 spawned director: constructor phase at +$06 enters the +$04 table. */
    .equ ArenaPatternDirector_ArenaPhase, 0x04
    .equ ArenaPatternDirector_InitialLifecyclePhase, 0x06
    .equ ArenaPatternDirector_SpawnTimer, 0x48
    .equ ArenaPatternDirector_MovementTimer, 0x4A
    /* Shared radial service reads this as OrbitingParent_OrbitAngle. */
    .equ ArenaPatternDirector_AimAngle, 0x56

/* Authored entry paths; each value is a byte offset into the LONG table. */
    .equ ArenaPatternDirector_Entry_LeftFan, 0x04
    .equ ArenaPatternDirector_Entry_PairedBodies, 0x08
    .equ ArenaPatternDirector_Entry_CenterSweep, 0x0C
    .equ ArenaPatternDirector_Entry_LeftAimed, 0x1C
    .equ ArenaPatternDirector_Entry_RightThenRise, 0x20
    .equ ArenaPatternDirector_Entry_LeftThenWait, 0x24
    .equ ArenaPatternDirector_Entry_DescendThenWait, 0x30
    .equ ArenaPatternDirector_Entry_DescendingFan, 0x3C
    .equ ArenaPatternDirector_Entry_LeftRadial, 0x40
    .equ ArenaPatternDirector_Entry_RightRadial, 0x48
    .equ ArenaPatternDirector_Entry_RightBodies, 0x50

    .endif
