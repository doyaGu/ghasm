/* MODULE OWNERSHIP */
/* @module staged_arena_record_initializer $04C4A6 $04C610 */
/* @region m68k_code staged_arena_record_initializer $04C4A6 $04C4E6 */
/* @region structured_data staged_arena_record_descriptors $04C4E6 $04C610 */
/* END MODULE OWNERSHIP */
/*
 * Shared staged record initializer for the Plane-B/arena, angle/follow, and
 * radial-child modules. Callers provide an existing object in A5 and a
 * descriptor in A0; D7 selects the amount copied. This module neither
 * allocates nor retires records. The three physical entries let callers
 * choose plain copy, lifecycle advance, or full-record advance without
 * exposing the field-copy sequence as a separate interface.
 */

    .section .rom.staged_arena_record_initializer,"ax",@progbits

    .global OrbitingInitializer_FullRecordAndAdvance
    .global OrbitingInitializer_ApplyAndAdvance
    .global OrbitingInitializer_Apply
    .global OrbitingInitializer_Record00
    .global OrbitingInitializer_Record01
    .global OrbitingInitializer_Record02
    .global OrbitingInitializer_Record03
    .global OrbitingInitializer_Record04
    .global OrbitingInitializer_Record05
    .global OrbitingInitializer_Record06
    .global OrbitingInitializer_Record07
    .global OrbitingInitializer_Record08
    .global OrbitingInitializer_Record09
    .global OrbitingInitializer_Record0A
    .global OrbitingInitializer_Record0B
    .global OrbitingInitializer_Record0C
    .global OrbitingInitializer_Record0D
    .global OrbitingInitializer_Record0E
    .global OrbitingInitializer_Record0F

    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"

    .equ SharedRecord_LifecyclePhase, 0x04

/*
 * Install all three descriptor stages and advance the record's lifecycle by
 * four. A0 must address a full 22-byte descriptor; A5 is the current record.
 * @input A0.l full OrbitingInit descriptor
 * @input A5.l destination object record
 * @output A0.l first byte after the 22-byte descriptor
 * @output D7.l zero
 * @effect writes display, collision, vitality, damage, and lifecycle fields
 * @note final damage MOVE sets NZVC; X=0. Other GP registers preserved.
 * @preserve A5
 */
OrbitingInitializer_FullRecordAndAdvance:
    moveq  #OrbitingInitStage_WithDamage, d7
/*
 * Advance lifecycle before applying D7-selected stages. D7 is the number of
 * optional stages after display: 0, 1, or 2. No allocation takes place.
 * @input A0.l OrbitingInit descriptor
 * @input A5.l destination object record
 * @input D7.w stage count (DisplayOnly/WithContact/WithDamage)
 * @output A0.l first byte after the selected stages
 * @output D7.w $FFFF for count 0/1, zero for count 2 (upper word retained)
 * @effect adds OrbitingInit_LifecycleStep to record +$04 and writes selected fields
 * @note CCR follows Apply below; other GP registers preserved.
 * @preserve A5
 */
OrbitingInitializer_ApplyAndAdvance:
    addq.w  #OrbitingInit_LifecycleStep, SharedRecord_LifecyclePhase(a5)
/*
 * Copy only the selected prefix of a descriptor into A5. Display always
 * writes five fields; WithContact adds membership/bounds/vitality; WithDamage
 * adds secondary bounds/damage. A0 advances by 9/16/22 bytes; explicit alignment
 * padding is never consumed. No position, fraction, motion, collision policy
 * or status is cleared. Count 0/1 returns XNZVC=11001 from SUBQ 0-1;
 * count 2 leaves X=0 and NZVC from the final damage MOVE. No allocation status.
 * @input A0.l OrbitingInit descriptor
 * @input A5.l destination object record
 * @input D7.w stage count (DisplayOnly/WithContact/WithDamage)
 * @output A0.l first byte after the selected stages
 * @output D7.w $FFFF for count 0/1, zero for count 2 (upper word retained)
 * @effect writes only the selected object-record fields
 * @preserve A5
 */
OrbitingInitializer_Apply:
    move.w  (a0)+, recRenderState(a5)
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.b  (a0)+, recRenderPriorityBucket(a5)
    subq.w  #0x1, d7
    bpl.opt  OrbitingInitializer_ApplyAppearanceAndVitality
    rts
OrbitingInitializer_ApplyAppearanceAndVitality:
    move.b  (a0)+, recCollisionMembership(a5)
    move.l  (a0)+, recPrimaryBoundsLocalTop(a5)
    move.w  (a0)+, recVitality(a5)
    subq.w  #0x1, d7
    bpl.opt  OrbitingInitializer_ApplyCollisionAndDamage
    rts
OrbitingInitializer_ApplyCollisionAndDamage:
    move.l  (a0)+, recSecondaryBoundsLocalTop(a5)
    move.w  (a0)+, recDamage(a5)
    rts

/* Native prefixes in consumer order. TileSetA is 70 tiles at D6A0 and TileSetB
 * is 32 at 8C00; other profiles use resident shared object tiles at 6000 or
 * the common 9000 preload (record 05). The later raw-blob installation extends
 * the 6000 base. These descriptors
 * do not load graphics. A caller may request less than the declared depth. */
/* Aimed burst attacker: 3x3 TileSetA body, contact/vitality. */
OrbitingInitializer_Record00:
    OrbitingInitDisplay 0x8100,0xA6B5,0x0A00,0xF4F4,0xBC
    OrbitingInitContact 0x20,0xF808F808,0x0051
/* Orbit parent 4x4 body in TileSetB; defeat companion uses only display and
 * substitutes tile $470. Its eight active orbit poses are owned by the bank. */
OrbitingInitializer_Record01:
    OrbitingInitDisplay 0x8100,0xA460,0x0F00,0xF0F0,0xBC
    OrbitingInitContact 0x20,0xF40CF40C,0x00DE
/* Satellite's first two display-only poses; FF is physical alignment only. */
OrbitingInitializer_Record02:
    OrbitingInitDisplay 0x8100,0xA6D0,0x0C00,0xF0FC,0xBC
    .byte  0xFF /* word-align the following record */
OrbitingInitializer_Record03:
    OrbitingInitDisplay 0x8100,0xA6D4,0x0C00,0xF0FC,0xBC
    .byte  0xFF /* word-align the following record */
/* Satellite's contact-enabled 4x2 pose in TileSetA. */
OrbitingInitializer_Record04:
    OrbitingInitDisplay 0x8100,0xA6D8,0x0D00,0xF0F8,0xBC
    OrbitingInitContact 0x20,0xFC04F010,0x0080
/* Radial child, shared 3x3 sprite, damage 11. */
OrbitingInitializer_Record05:
    OrbitingInitDisplay 0x8C00,0xE4B9,0x0A00,0xF4F4,0x80
    OrbitingInitContact 0x10,0x00000000,0x0000
    OrbitingInitDamage 0xFD03FD03,0x000B
/* Countdown body: 4x4 initial tiles; Y-motion enabled by display state. */
OrbitingInitializer_Record06:
    OrbitingInitDisplay 0x8400,0xE6B5,0x0F00,0xF0F0,0xA0
    OrbitingInitContact 0x20,0xF010EC14,0x0000
/* Delayed homing chaser / accelerating body: 3x1 TileSetA tail. */
OrbitingInitializer_Record07:
    OrbitingInitDisplay 0x8E00,0xE6F8,0x0800,0xF4FC,0x78
    OrbitingInitContact 0x30,0xFE02F20E,0x0000
    OrbitingInitDamage 0xFE02F808,0x000E
/* Random-trajectory startup grows 2x2 -> 3x3 -> 4x4. Trail formation also
 * uses 09, including its collision/damage prefix on history followers. */
OrbitingInitializer_Record08:
    OrbitingInitDisplay 0x8C00,0xE359,0x0500,0xF8F8,0x88
    OrbitingInitContact 0x30,0xF808F808,0x0000
    OrbitingInitDamage 0xFC04FC04,0x000A
OrbitingInitializer_Record09:
    OrbitingInitDisplay 0x8C00,0xE350,0x0A00,0xF4F4,0x84
    OrbitingInitContact 0x30,0xF40CF40C,0x0000
    OrbitingInitDamage 0xFA06FA06,0x000F
OrbitingInitializer_Record0A:
    OrbitingInitDisplay 0x8C00,0xE340,0x0F00,0xF0F0,0x80
    OrbitingInitContact 0x30,0xF010F010,0x0000
    OrbitingInitDamage 0xF60AF60A,0x0012
/* Lifetime burst emitter: shared 3x2 body, vitality 100, damage 60. */
OrbitingInitializer_Record0B:
    OrbitingInitDisplay 0x8C00,0xE3A5,0x0900,0xF4F8,0x7C
    OrbitingInitContact 0x30,0xF808FC04,0x0064
    OrbitingInitDamage 0xFC04FC04,0x003C
/* Burst/path body: stationary 4x4 display, contact and damage. */
OrbitingInitializer_Record0C:
    OrbitingInitDisplay 0x8000,0xE300,0x0F00,0xF0F0,0x88
    OrbitingInitContact 0x30,0xF60AF60A,0x0001
    OrbitingInitDamage 0xF808F808,0x0004
/* Side launcher / aimed formation projectile: 4x4 display; membership 0
 * here is overridden by some callers, not a descriptor-wide contact rule. */
OrbitingInitializer_Record0D:
    OrbitingInitDisplay 0x8000,0xE320,0x0F00,0xF0F0,0x84
    OrbitingInitContact 0x00,0xF808F808,0x0002
    OrbitingInitDamage 0xFB05FB05,0x0003
/* Linked attack body contact pose; wandering and trail display followers
 * request display-only, so do not inherit its membership or vitality. */
OrbitingInitializer_Record0E:
    OrbitingInitDisplay 0x8C00,0xE35D,0x0500,0xF8F8,0x90
    OrbitingInitContact 0x20,0xFC04FC04,0x0001
/* Timed-release projectile: shared 1x1 sprite, damage 20. */
OrbitingInitializer_Record0F:
    OrbitingInitDisplay 0x8C00,0xE3AF,0x0000,0xFCFC,0x70
    OrbitingInitContact 0x10,0x00000000,0x0000
    OrbitingInitDamage 0xFE02FE02,0x0014
