/* Shared particle/effect record fields. */

    .ifndef GUNSTAR_GNU_OBJECT_EFFECT_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_EFFECT_FIELDS_INC,1

    /* Shared lifetime/flash consumers and their external constructors. */
    .equ LifetimeEffect_LifecyclePhase, 0x04
    .equ LifetimeEffect_Lifetime, 0x48
    .equ FlashingGravityEffect_LifecyclePhase, 0x04
    .equ FlashingGravityEffect_Lifetime, 0x48
    .equ FlashingGravityEffect_FlashMask, 0x4A
    /* Phase-free packed-frame flash records, including Seven Force corners. */
    .equ TimedFlashRecord_Lifetime, 0x4A
    .equ TimedFlashRecord_FlashMask, 0x48
    /* Authored-angle radial entry ($0308) skips the ordinary random seed. */
    .equ RadialBurstEmitter_AnglePhase, 0x4C

    .equ FallingChild_LifecyclePhase, 0x04
    .equ FallingChild_Lifetime, 0x48
    /* Melee constructors -> shared updater: signed INTEGER offsets, not motion.
     * Contact conversion reuses +48 as the appearance cursor. */
    .equ ParentLinkedOffsetEffect_LifecyclePhase, 0x04
    .equ ParentLinkedOffsetEffect_Lifetime, 0x48
    .equ ParentLinkedOffsetEffect_AppearanceScript, 0x48
    .equ ParentLinkedOffsetEffect_OffsetX, 0x4A
    .equ ParentLinkedOffsetEffect_OffsetY, 0x4C
    .equ ParentLinkedOffsetEffect_ParentRecord, 0x58
    .equ ParentVisibilityFlashEffect_LifecyclePhase, 0x04
    .equ ParentVisibilityFlashEffect_Lifetime, 0x48
    .equ ParentVisibilityFlashEffect_FlashMask, 0x4A
    .equ ParentVisibilityFlashEffect_ParentLifecyclePhase, 0x4C
    .equ ParentVisibilityFlashEffect_ParentRecord, 0x58
    /* Shared emitter input consumed by RadialParticleEmitter_SpawnChild. */
    .equ RadialParticleEmitter_AppearanceScript, 0x4C
    .equ RadialParticleEmitter_ChildLifetime, 0x50
    /* Mine formation defeat -> one-shot shared seven-child burst. */
    .equ SevenChildBurstEmitter_LifecyclePhase, 0x04
    .equ SevenChildBurstEmitter_AnglePhase, 0x48
    .equ SevenChildBurstEmitter_ChildSelector, 0x4A
    /* Seven Force constructor -> shared RadialBurstSpawner_Update. */
    .equ RadialBurstSpawner_SpawnAngle, 0x56
    /* Seven Force Urchin birth -> sign-extended WORD handle, not script cursor. */
    .equ PolarFormation_LinkedFollower_LinkedRecordPointer, 0x58
    /* Minion defeat and scene countdown -> SpawnNearCurrentRecord input;
     * a saved integer X WORD, independent of the source's visible position. */
    .equ TimedEffectRecord_HorizontalAnchor, 0x5C

    /* C800 drop -> pickup/debris -> rising packed-frame effect. */
    .equ RisingVariantParticle_Variant, 0x50
    .equ RisingVariantParticle_Lifetime, 0x4A
    /* Melee-grab variant birth -> unchecked sign-extended parent handle. */
    .equ LinkedRisingFollower_FollowRecord, 0x48
    /* Shared $02F8 input from arena, Dice Palace and muzzle constructors.
     * Phase and shrink step survive allocation; angle is fixed after setup. */
    .equ OrbitingRing_OrbitCenterX, 0x48
    .equ OrbitingRing_OrbitCenterY, 0x4A
    .equ OrbitingRing_Radius, 0x4C
    .equ OrbitingRing_RadiusShrinkStep, 0x4E
    .equ OrbitingRing_OrbitXScaleShift, 0x52
    .equ OrbitingRing_OrbitYScaleShift, 0x54
    .equ OrbitingRing_OrbitAngle, 0x56

    .equ ParentRelativeOrbitEffect_LifecyclePhase, 0x04
    .equ ParentRelativeOrbitEffect_Lifetime, 0x48
    .equ ParentRelativeOrbitEffect_OffsetX, 0x4A
    .equ ParentRelativeOrbitEffect_OffsetY, 0x4C
    /* Signed radius multipliers: sine drives Y, cosine drives X. */
    .equ ParentRelativeOrbitEffect_YRadiusScale, 0x4E
    .equ ParentRelativeOrbitEffect_XRadiusScale, 0x50
    .equ ParentRelativeOrbitEffect_AngleStep, 0x54
    .equ ParentRelativeOrbitEffect_Angle, 0x56
    .equ ParentRelativeOrbitEffect_ParentRecord, 0x58

    .endif
