/* Seven Force transient records; each selector has its own private view. */
    .ifndef GUNSTAR_GNU_OBJECT_FLICKER_ORBIT_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_FLICKER_ORBIT_FIELDS_INC,1

    .equ DirectSpriteFlickerLifetime_FlickerPhase, 0x04
    .equ DirectSpriteFlickerLifetime_LifetimeTimer, 0x48
    .equ DirectSpriteFlickerLifetime_FrameFlickerMask, 0x4A
    .equ DualOrbitLinkedRecords_LifecyclePhase, 0x04
    .equ DualOrbitLinkedRecords_Phase_Initialize, 0x00
    .equ DualOrbitLinkedRecords_Phase_MoveRight, 0x01
    .equ DualOrbitLinkedRecords_Phase_Decelerate, 0x02
    .equ DualOrbitLinkedRecords_FirstOrbitRecord, 0x48
    .equ DualOrbitLinkedRecords_SecondOrbitRecord, 0x4C
    .equ DualOrbitLinkedRecords_OrbitPhase, 0x56
    /* Passive child +$48 stores tile attributes, not a polar angle. */
    .equ DualOrbitChild_BaseTileAttributes, 0x48
    .equ AnimatedLinkedBody_LifecyclePhase, 0x04
    .equ AttributeVariantSprite_LifecyclePhase, 0x04
    /* The bound test reads the signed integer half of 16.16 X motion. */
    .equ AttributeVariantSprite_MotionXInteger, 0x18

    .endif
