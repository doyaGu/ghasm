/* Shared constructor/update view for Pinky Roader and mine homing children. */

    .ifndef GUNSTAR_GNU_OBJECT_HOMING_PROJECTILE_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_HOMING_PROJECTILE_FIELDS_INC,1

    .equ HomingProjectile_LifecyclePhase, 0x04
    /* Conversion to ScriptedAppearance replaces the angle/timer pair. */
    .equ HomingProjectile_AimAngleOrDefeatAppearanceScript, 0x48
    .equ HomingProjectile_AimAngle, HomingProjectile_AimAngleOrDefeatAppearanceScript
    .equ HomingProjectile_DefeatAppearanceScript, HomingProjectile_AimAngleOrDefeatAppearanceScript
    .equ HomingProjectile_HomingTimer, 0x4A
    .equ HomingProjectile_TargetRecord, 0x4C
    .equ HomingProjectile_Variant, 0x4E

    .endif
