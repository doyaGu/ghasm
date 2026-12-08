/*
 * Standard on-foot player state values.
 *
 * playerState stores byte offsets in steps of four.  The same value selects
 * the primary behavior, post-state animation/geometry, map-collision policy,
 * and object-contact policy tables.
 * Inline comments pair each state with its confirmed gameplay action
 * Named from runtime dispatch and contact/transition callers.
 */

    .ifndef GUNSTAR_GNU_PLAYER_STATES_INC
    .set GUNSTAR_GNU_PLAYER_STATES_INC,1

    .equ PlayerState_Initialize, 0x00                  /* stage entry (GH_PLAYER_ENTERING_STAGE) */
    .equ PlayerState_GroundControl, 0x04               /* standing idle (GH_PLAYER_STANDING) */
    .equ PlayerState_GroundFiring, 0x08                /* standing fire (GH_PLAYER_STANDING_FIRE) */
    .equ PlayerState_CrouchControl, 0x0C               /* crouching idle (GH_PLAYER_CROUCHING) */
    .equ PlayerState_CrouchFiring, 0x10                /* crouching fire (GH_PLAYER_CROUCHING_FIRE) */
    .equ PlayerState_GroundMovement, 0x14              /* running (GH_PLAYER_RUNNING) */
    .equ PlayerState_JumpAscent, 0x18                  /* jump rising (GH_PLAYER_JUMP_RISING) */
    .equ PlayerState_AirborneControl, 0x1C             /* jump falling (GH_PLAYER_JUMP_FALLING) */
    .equ PlayerState_AirFiringAscent, 0x20             /* air fire rising (GH_PLAYER_AIR_FIRE_RISING) */
    .equ PlayerState_AirFiringDescent, 0x24            /* air fire falling (GH_PLAYER_AIR_FIRE_FALLING) */
    .equ PlayerState_AirborneDescent, 0x28             /* walked/dropped off support (GH_PLAYER_FALLING_OFF_SUPPORT) */
    .equ PlayerState_Death, 0x2C                       /* dying (GH_PLAYER_DYING) */
    .equ PlayerState_ReactionLaunch, 0x30              /* grounded knockback launch (GH_PLAYER_DAMAGE_LAUNCH) */
    .equ PlayerState_JumpKick, 0x34                    /* jump kick (GH_PLAYER_JUMP_KICK) */
    .equ PlayerState_LowSlide, 0x38                    /* low slide (GH_PLAYER_LOW_SLIDE) */
    .equ PlayerState_HangingControl, 0x3C              /* platform-underside hang (GH_PLAYER_HANGING) */
    .equ PlayerState_HangingFiring, 0x40               /* hanging fire (GH_PLAYER_HANGING_FIRE) */
    .equ PlayerState_HangingClimbFlip, 0x44            /* climb-up flip (GH_PLAYER_CLIMB_FLIP) */
    .equ PlayerState_HangingDropFlip, 0x48             /* drop-through flip (GH_PLAYER_DROP_FLIP) */
    .equ PlayerState_AttachedGround, 0x4C              /* grounded object grab (GH_PLAYER_OBJECT_GRAB_GROUND) */
    .equ PlayerState_AttachedAirborne, 0x50            /* airborne object grab (GH_PLAYER_OBJECT_GRAB_AIR) */
    .equ PlayerState_AttachedRecordControl, 0x54       /* captured/held by enemy (GH_PLAYER_CAPTURED) */
    .equ PlayerState_PlayerLinkedRelease, 0x58         /* thrown by co-op partner (GH_PLAYER_PARTNER_THROWN) */
    .equ PlayerState_AttachedRecordRelease, 0x5C       /* thrown by enemy captor (GH_PLAYER_THROWN) */
    .equ PlayerState_MovingGroundFiring, 0x60          /* running fire (GH_PLAYER_RUNNING_FIRE) */
    .equ PlayerState_FallRespawnDelay, 0x64            /* pit-fall recovery wait (GH_PLAYER_FALL_RECOVERY_WAIT) */
    .equ PlayerState_RespawnJump, 0x68                 /* respawn jump rising (GH_PLAYER_RESPAWN_RISING) */
    .equ PlayerState_StationaryReaction, 0x6C          /* level-ground non-knockback contact flinch (GH_PLAYER_CONTACT_REACTION) */
    .equ PlayerState_Reset, 0x70                       /* post-death retired slot (GH_PLAYER_RETIRED) */
    .equ PlayerState_JumpKickRestart, 0x74             /* wall kick-off rebound (GH_PLAYER_WALL_REBOUND) */
    .equ PlayerState_TimedAttackContact, 0x78          /* ground melee strike (GH_PLAYER_GROUND_STRIKE) */
    .equ PlayerState_AirborneAttackContact, 0x7C       /* air melee strike (GH_PLAYER_AIR_STRIKE) */
    .equ PlayerState_TimedGroundControl, 0x80          /* standing turnaround delay (GH_PLAYER_TURNING) */
    .equ PlayerState_TimedCrouchControl, 0x84          /* crouching turnaround delay (GH_PLAYER_CROUCH_TURNING) */
    .equ PlayerState_DamageKnockback, 0x88             /* airborne knockback (GH_PLAYER_DAMAGE_KNOCKBACK) */
    .equ PlayerState_HangingReaction, 0x8C             /* hanging non-knockback flinch (GH_PLAYER_HANGING_REACTION) */
    .equ PlayerState_AlternateStationaryReaction, 0x90 /* steep-slope non-knockback contact flinch (playerSurfaceSideClass >= 8) */
    .equ PlayerState_DamageRecovery, 0x94              /* post-knockback recovery (GH_PLAYER_DAMAGE_RECOVERY) */
    .equ PlayerState_DamageLanding, 0x98               /* knockback ground impact (GH_PLAYER_DAMAGE_LANDING) */
    .equ PlayerState_SurfaceInputProtocol, 0x9C        /* scripted surface protocol (GH_PLAYER_SURFACE_PROTOCOL) */
    .equ PlayerState_DirectionReversalBurst, 0xA0      /* reversal burst dash (GH_PLAYER_REVERSAL_BURST) */
    .equ PlayerState_TimedAirReaction, 0xA4            /* airborne non-knockback contact flinch, 16-tick timer (GH_PLAYER_AIR_CONTACT_REACTION) */
    .equ PlayerState_PlayerLinkedControl, 0xA8         /* captured/held by co-op partner (GH_PLAYER_PARTNER_CAPTURED) */

    .equ PlayerState_Count, 43
    .equ PlayerState_Last, PlayerState_PlayerLinkedControl

    .endif
