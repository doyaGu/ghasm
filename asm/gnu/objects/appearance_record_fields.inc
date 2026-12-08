/* Shared appearance-handler record views; these offsets are type-local unions. */

    .ifndef GUNSTAR_GNU_OBJECT_APPEARANCE_RECORD_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_APPEARANCE_RECORD_FIELDS_INC,1

    .equ AppearanceRecord_LifecyclePhase, 0x04
    .equ AppearanceRecord_ScriptCursor, 0x48
    /* Row timer: equality readers load at zero; StepLooping loads when the
     * decremented word has N=1. Both decrement modulo 16 bits. */
    .equ AppearanceRecord_FrameTimer, 0x4C
    /* Owned by lifetime handlers, never by AppearanceScript_StepLooping. */
    .equ AppearanceRecord_LifetimeTimer, 0x4E
    /* Rewinding appearance saves the head; delayed appearance counts down. */
    .equ AppearanceRecord_ScriptHead, 0x50
    .equ LifetimeRetirement_LifetimeTimer, 0x50
    .equ RenderOverrideRecord_RenderState, 0x54
    /* Signed 16.16 increments to motion, not initial velocities. */
    .equ AppearanceRecord_MotionDeltaX, 0x58
    .equ AppearanceRecord_MotionDeltaY, 0x5C

    .endif
