/* Record parameters consumed by the shared D400 random-child constructors.
 * Owners may overlay these offsets with private state outside emission. */

    .ifndef GUNSTAR_GNU_OBJECT_CONFIGURED_RANDOM_EMITTER_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_CONFIGURED_RANDOM_EMITTER_FIELDS_INC,1

    .equ RandomEmitter_SpawnInterval, 0x4A
    .equ RandomEmitter_OffsetMaskX, 0x4C
    .equ RandomEmitter_OffsetMaskY, 0x4E
    .equ RandomEmitter_VelocityX, 0x50
    .equ RandomEmitter_VelocityY, 0x52
    .equ RandomEmitter_AppearanceScript, 0x54
    .equ RandomEmitter_ChildSelector, 0x58
    .equ RandomEmitter_SpawnCooldown, 0x5A

    .endif
