/* Banner-effect record fields. */

    .ifndef GUNSTAR_GNU_OBJECT_BANNER_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_BANNER_FIELDS_INC,1

    .equ bannerImpactEffectTimer, 0x48
    /* Word offsets into the parallel initial-phase, velocity, and animation tables. */
    .equ BannerImpactEffectVariant_Flight, 0x0000
    .equ BannerImpactEffectVariant_Still, 0x0002
    .equ BannerImpactEffectVariant_ParticleEmitter, 0x0004
    .equ BannerImpactEffectVariant_LinkedCompanion, 0x0006
    .equ BannerImpactEffectVariant_GravityBounce, 0x0008
    .equ bannerTargetChaseLandingRecoveryTimer, 0x4A
    .equ bannerRadialLaunchPhaseTimer, 0x48

    .endif
