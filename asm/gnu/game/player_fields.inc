/* Gunstar-specific fields beyond the common object-record prefix. */

    .ifndef GUNSTAR_GNU_PLAYER_FIELDS_INC
    .set GUNSTAR_GNU_PLAYER_FIELDS_INC,1

    /* Selector $0068 pickup: constructors seed this word; player contact adds
     * it to vitality. The later rising-variant handler reuses the same word. */
    .equ PlayerHealthPickup_RecoveryAmount, 0x50

    .equ playerState, 0x04
    .equ playerInputAimAngle, 0x06
    .equ playerInputAimAngleLowByte, 0x07
    .equ playerPendingBoundRecord, 0x40
    .equ playerEventRecord, 0x42
    /* Fixed linked-player records set this latch while their satellite burst is active. */
    .equ linkedPlayerSatelliteBurstLatch, 0x48
    /* Linked records point at their partner or owning player through this word. */
    .equ linkedRecordAssociatedPlayer, 0x4A
    /* Orbiting partner: full-cycle angle word and measured integer radius. */
    .equ linkedOrbitAngle, 0x4C
    .equ linkedOrbitDistance, 0x4E
    /* Corner satellite: zero selects radius 8, any nonzero value selects radius 4. */
    .equ linkedCornerSatelliteRadius, 0x4C
    /* Corner-satellite records reuse the same slot for their table-selected corner index. */
    .equ linkedCornerSatelliteIndex, 0x48
    /* Selected stream; pointer changes restart playback. Resolved-frame cache is +$DC. */
    .equ linkedPlayerAnimationSelectionCache, 0x50
    /* Fixed-record sprite caches: 32 contiguous tiles per player. */
    .equ PlayerSpriteCache_Tiles, 32
    .equ PlayerSpriteCache_Bytes, PlayerSpriteCache_Tiles*32
    .equ PlayerSpriteCache_Player1TileBase, 0x5C0
    .equ PlayerSpriteCache_Player2TileBase, 0x5E0
    .equ PlayerSpriteCache_Player1Vram, PlayerSpriteCache_Player1TileBase*32
    .equ PlayerSpriteCache_Player2Vram, PlayerSpriteCache_Player2TileBase*32
    /* HUD formats record offsets +$64..+$68 as a nine-digit packed-BCD score. */
    .equ playerScoreBcd, 0x64
    .equ playerScoreBcdLastByte, 0x68
    .equ playerHeldInput, 0x69
    .equ playerPressedInput, 0x6A
    .equ playerReleasedInput, 0x6B
    /* Selection/death reset this byte; no reader has been established. */
    .equ playerSelectionResetByte6C, 0x6C
    .equ playerPrimaryWeapon, 0x6E
    .equ playerSecondaryWeapon, 0x70
    /* A-cycle and weapon dispatch use the high byte (mode 1/2/3 enables
     * primary/secondary/both); action eligibility tests the full word. These
     * mode bits are not a declaration that the selected components exist. */
    .equ playerWeaponSelectionMode, 0x72
    .equ PlayerWeaponMode_PrimaryBit, 0
    .equ PlayerWeaponMode_SecondaryBit, 1
    .equ PlayerWeaponMode_Primary, 1<<PlayerWeaponMode_PrimaryBit
    .equ PlayerWeaponMode_Both, PlayerWeaponMode_Primary|1<<PlayerWeaponMode_SecondaryBit
    .equ playerInputProviderOffset, 0x74
    /* Byte offsets into the ten long pointers owned by InputProvider_Table. */
    .equ PlayerInputProvider_Physical, 0x00
    .equ PlayerInputProvider_Disabled, 0x04
    .equ PlayerInputProvider_MoveTowardPosition, 0x08
    .equ PlayerInputProvider_EventControl, 0x0c
    .equ PlayerInputProvider_DemoStream, 0x10
    .equ PlayerInputProvider_ForceDownC, 0x14
    .equ PlayerInputProvider_WaitPlayer2Transition, 0x18
    .equ PlayerInputProvider_MoveRightTransition, 0x1c
    .equ PlayerInputProvider_MoveRightUntilBC, 0x20
    .equ PlayerInputProvider_HorizontalOnly, 0x24
    .equ playerSurfaceSideClass, 0x76
    /* +78 is a phase union: on-foot direction selector or cart direction seed.
     * Cart writes 4/8/12 but has no countdown consumer; surface-class update
     * clears this same word when +82 is nonzero. */
    .equ playerAirDirectionSelector, 0x78
    .equ mineCartDirectionSeed, 0x78
    /* Air-pose columns and cart seeds share flip-relative input values.
     * Neutral means no input on the tested axis, not a stationary record. */
    .equ AirDirection_AgainstFlip, 0x0C
    .equ AirDirection_WithFlip, 0x08
    .equ AirDirection_Neutral, 0x04
    /* Nonzero inhibits this call and clears published inputs; word decrement
     * reaching zero does not dispatch until the NEXT call. Demo run state is
     * retained, but its current held mask is lost. */
    .equ playerInputInhibitTimer, 0x7A
    /* Shared final-frame timer: gate ordinary damage and flash render-enable;
     * nonzero decrements at word width, with a zero result ending protection. */
    .equ playerTimedEffectTimer, 0x7C
    /* On foot, +7E decrements only on positive-health damage-event calls;
     * initialized to 4..7, it is a grace event count rather than a frame period. */
    .equ playerDamageEventTimer, 0x7E
    /* Cart contact prepass decrements unconditionally on positive vitality;
     * negative result sets sticky collision policy bit 4. */
    .equ mineCartAttachedRecordTimer, 0x7E
    /* Offset $80 is phase-specific: any nonzero byte enables pose-facing
     * correction, with bit 7 holding the previous facing. Mine-cart phases
     * provide the low-bit track controls; zero skips the correction entirely. */
    .equ playerPoseFacingCorrectionFlags, 0x80
    .equ mineCartTrackMotionFlags, 0x80
    /* HUD refresh requests share this byte across all fixed player records. */
    .equ playerHudUpdateFlags, 0x81
    .equ playerSurfaceContact, 0x82
    /* Solid: floor that Down+Jump cannot drop through (solid platforms, bottom boundary).
     * Platform: a platform top to drop through, or an underside the player hangs from.
     * Lower/LowerFullResponse are underside contacts; full response follows the solid's bit 7.
     * KindMask isolates that family. SlopeMask is the projection index; 1 negates X into Y, 5 copies it. */
    .equ PlayerSurface_KindMask, 0x78
    .equ PlayerSurface_SlopeMask, 0x7
    .equ PlayerSurface_SlopeNegate, 1
    .equ PlayerSurface_SlopeCopy, 5
    .equ PlayerSurface_Lower, 0x20
    .equ PlayerSurface_LowerFullResponse, 0x28
    .equ PlayerSurface_Platform, 0x30
    .equ PlayerSurface_Solid, 0x38
    .equ playerHorizontalContactCode, 0x84
    /* The contact code's low byte carries the side bit used by jump-kick restart. */
    .equ playerHorizontalContactCodeLowByte, 0x85
    /* Bits 0/1 enable vertical/horizontal player-space clamps; bit 7 selects alternate surface behavior. */
    .equ playerBoundarySurfaceFlags, 0x86
    .equ PlayerBoundary_VerticalClampBit, 0
    .equ PlayerBoundary_HorizontalClampBit, 1
    /* Horizontal turn writes 80/88 (new turn + prior HFlip in bit 3).
     * Animation selection clears/replaces it each call; timed control consumes
     * bit 7, retains bit 3, and flips facing across action timer 2. */
    .equ playerFacingTransitionFlags, 0x87
    .equ PlayerFacingTransition_PriorHFlipBit, 3
    .equ PlayerFacingTransition_NewTurnBit, 7
    .equ playerLinkedMotionX, 0x88
    .equ playerLinkedMotionY, 0x8C
    .equ playerRequestedPose, 0x90
    /* Poses with a confirmed role (requesting state, aim-octant table and a forced-request
     * MAME capture agree). Directions follow the aim octant; the
     * Fire rows are the alternate bank selected while the emission timer runs.
     * Surface-variant poses stay numeric. */
    .equ PlayerPose_Stand, 0x01
    .equ PlayerPose_StandAimUp, 0x02
    .equ PlayerPose_StandAimUpDiagonal, 0x03
    .equ PlayerPose_StandAimHorizontal, 0x04
    .equ PlayerPose_StandAimDownDiagonal, 0x05
    .equ PlayerPose_StandAimDown, 0x06
    .equ PlayerPose_Run, 0x07
    .equ PlayerPose_AirAimUp, 0x0C
    .equ PlayerPose_AirAimUpDiagonal, 0x0D
    .equ PlayerPose_AirAimHorizontal, 0x0E
    .equ PlayerPose_AirAimDownDiagonal, 0x0F
    .equ PlayerPose_AirAimDown, 0x10
    .equ PlayerPose_Crouch, 0x13
    .equ PlayerPose_CrouchFire, 0x14
    .equ PlayerPose_LowSlide, 0x15
    .equ PlayerPose_Hang, 0x16
    .equ PlayerPose_HangAimUp, 0x18
    .equ PlayerPose_HangAimUpDiagonal, 0x19
    .equ PlayerPose_HangAimHorizontal, 0x1A
    .equ PlayerPose_HangAimDownDiagonal, 0x1B
    .equ PlayerPose_HangAimDown, 0x1C
    .equ PlayerPose_JumpKickRising, 0x2B
    .equ PlayerPose_HangClimbFlip, 0x6E
    .equ PlayerPose_HangDropFlip, 0x6F
    .equ PlayerPose_DamageKnockback, 0x84
    .equ PlayerPose_DamageLanding, 0x85
    .equ PlayerPose_DamageRecovery, 0x86
    .equ PlayerPose_RunAimHorizontal, 0x8F
    .equ PlayerPose_RunAimUpDiagonal, 0x90
    .equ PlayerPose_JumpKickFalling, 0x91
    .equ PlayerPose_StandFireUp, 0x95
    .equ PlayerPose_StandFireUpDiagonal, 0x96
    .equ PlayerPose_StandFireHorizontal, 0x97
    .equ PlayerPose_StandFireDownDiagonal, 0x98
    .equ PlayerPose_StandFireDown, 0x99
    .equ PlayerPose_AirFireUp, 0x9A
    .equ PlayerPose_AirFireUpDiagonal, 0x9B
    .equ PlayerPose_AirFireHorizontal, 0x9C
    .equ PlayerPose_AirFireDownDiagonal, 0x9D
    .equ PlayerPose_AirFireDown, 0x9E
    .equ PlayerPose_HangFireUp, 0x9F
    .equ PlayerPose_HangFireUpDiagonal, 0xA0
    .equ PlayerPose_HangFireHorizontal, 0xA1
    .equ PlayerPose_HangFireDownDiagonal, 0xA2
    .equ PlayerPose_HangFireDown, 0xA3
    /* Jump, weapon-transition, attack and reaction poses, named after their requesting
    /* Confirmed on-foot poses for specialized states (native character_assets.c):
     * FromBehind pairs are chosen by PlayerLinkedSide_FromBehindBit; AttachEntry
     * ($70) is object grab entry and AttachedControl ($72) is enemy/partner capture. */
    .equ PlayerPose_JumpStillRise, 0x08
    .equ PlayerPose_JumpNeutral, 0x0B
    .equ PlayerPose_JumpForward, 0x11
    .equ PlayerPose_JumpBackward, 0x12
    .equ PlayerPose_HangMove, 0x17
    .equ PlayerPose_LowerBoundaryFall, 0x2A
    .equ PlayerPose_AttachEntry, 0x70
    .equ PlayerPose_JumpKickRestart, 0x71
    .equ PlayerPose_AttachedControl, 0x72
    .equ PlayerPose_StandWeaponTransition, 0x74
    .equ PlayerPose_CrouchWeaponTransition, 0x75
    .equ PlayerPose_HangWeaponTransition, 0x76
    .equ PlayerPose_AirWeaponTransition, 0x77
    .equ PlayerPose_SteepDownhillWeaponTransition, 0x78
    .equ PlayerPose_SteepUphillWeaponTransition, 0x79
    .equ PlayerPose_Turn, 0x7A
    .equ PlayerPose_CrouchTurn, 0x7B
    .equ PlayerPose_HangContactReaction, 0x7C
    .equ PlayerPose_DamageLaunch, 0x7D
    .equ PlayerPose_ContactReaction, 0x7E
    .equ PlayerPose_DamageLaunchBelow, 0x7F
    .equ PlayerPose_DamageLaunchFromBehind, 0x80
    .equ PlayerPose_ContactReactionFromBehind, 0x81
    .equ PlayerPose_DamageLaunchBelowFromBehind, 0x82
    .equ PlayerPose_DamageKnockbackFromBehind, 0x83
    .equ PlayerPose_DamageRecoveryFromBehind, 0x87
    .equ PlayerPose_HighSideContactReactionFromBehind, 0x88
    .equ PlayerPose_HighSideContactReaction, 0x89
    .equ PlayerPose_SurfaceHold, 0x8C
    .equ PlayerPose_SurfaceRelease, 0x8D
    .equ PlayerPose_DirectionReversalFinish, 0x8E
    .equ PlayerPose_CapturedStruggle, 0xAC
    .equ PlayerPose_AirborneAttackContact, 0xAD
    .equ PlayerPose_TimedAttackContact, 0xAE
    /* Mine-cart families: 16 poses each (rest, aim up..down, grounded motion, moving attack,
     * travel, transition aim up..down, damage halt, damage knockback), named after the track
     * that draws them unflipped; directions are as drawn. DownAndAlong draws the DownTrack
     * families vertically flipped; AlongUp and BackTrack swap families when facing flips.
     * Track names are the cart states' own; their on-screen rail shapes stay unconfirmed. */
    .equ PlayerPose_CartDownTrackRest, 0x2E
    .equ PlayerPose_CartDownTrackAimUp, 0x2F
    .equ PlayerPose_CartDownTrackAimUpDiagonal, 0x30
    .equ PlayerPose_CartDownTrackAimHorizontal, 0x31
    .equ PlayerPose_CartDownTrackAimDownDiagonal, 0x32
    .equ PlayerPose_CartDownTrackAimDown, 0x33
    .equ PlayerPose_CartDownTrackGroundedMotion, 0x34
    .equ PlayerPose_CartDownTrackMovingAttack, 0x35
    .equ PlayerPose_CartDownTrackTravel, 0x36
    .equ PlayerPose_CartDownTrackTransitionAimUp, 0x37
    .equ PlayerPose_CartDownTrackTransitionAimUpDiagonal, 0x38
    .equ PlayerPose_CartDownTrackTransitionAimHorizontal, 0x39
    .equ PlayerPose_CartDownTrackTransitionAimDownDiagonal, 0x3A
    .equ PlayerPose_CartDownTrackTransitionAimDown, 0x3B
    .equ PlayerPose_CartDownTrackDamageHalt, 0x3C
    .equ PlayerPose_CartDownTrackDamageKnockback, 0x3D
    .equ PlayerPose_CartDownTrackFlippedRest, 0x3E
    .equ PlayerPose_CartDownTrackFlippedAimUp, 0x3F
    .equ PlayerPose_CartDownTrackFlippedAimUpDiagonal, 0x40
    .equ PlayerPose_CartDownTrackFlippedAimHorizontal, 0x41
    .equ PlayerPose_CartDownTrackFlippedAimDownDiagonal, 0x42
    .equ PlayerPose_CartDownTrackFlippedAimDown, 0x43
    .equ PlayerPose_CartDownTrackFlippedGroundedMotion, 0x44
    .equ PlayerPose_CartDownTrackFlippedMovingAttack, 0x45
    .equ PlayerPose_CartDownTrackFlippedTravel, 0x46
    .equ PlayerPose_CartDownTrackFlippedTransitionAimUp, 0x47
    .equ PlayerPose_CartDownTrackFlippedTransitionAimUpDiagonal, 0x48
    .equ PlayerPose_CartDownTrackFlippedTransitionAimHorizontal, 0x49
    .equ PlayerPose_CartDownTrackFlippedTransitionAimDownDiagonal, 0x4A
    .equ PlayerPose_CartDownTrackFlippedTransitionAimDown, 0x4B
    .equ PlayerPose_CartDownTrackFlippedDamageHalt, 0x4C
    .equ PlayerPose_CartDownTrackFlippedDamageKnockback, 0x4D
    .equ PlayerPose_CartAlongUpRest, 0x4E
    .equ PlayerPose_CartAlongUpAimUp, 0x4F
    .equ PlayerPose_CartAlongUpAimUpDiagonal, 0x50
    .equ PlayerPose_CartAlongUpAimHorizontal, 0x51
    .equ PlayerPose_CartAlongUpAimDownDiagonal, 0x52
    .equ PlayerPose_CartAlongUpAimDown, 0x53
    .equ PlayerPose_CartAlongUpGroundedMotion, 0x54
    .equ PlayerPose_CartAlongUpTravel, 0x56
    .equ PlayerPose_CartAlongUpTransitionAimUp, 0x57
    .equ PlayerPose_CartAlongUpTransitionAimUpDiagonal, 0x58
    .equ PlayerPose_CartAlongUpTransitionAimHorizontal, 0x59
    .equ PlayerPose_CartAlongUpTransitionAimDownDiagonal, 0x5A
    .equ PlayerPose_CartAlongUpTransitionAimDown, 0x5B
    .equ PlayerPose_CartAlongUpDamageHalt, 0x5C
    .equ PlayerPose_CartAlongUpDamageKnockback, 0x5D
    .equ PlayerPose_CartBackTrackRest, 0x5E
    .equ PlayerPose_CartBackTrackAimUp, 0x5F
    .equ PlayerPose_CartBackTrackAimUpDiagonal, 0x60
    .equ PlayerPose_CartBackTrackAimHorizontal, 0x61
    .equ PlayerPose_CartBackTrackAimDownDiagonal, 0x62
    .equ PlayerPose_CartBackTrackAimDown, 0x63
    .equ PlayerPose_CartBackTrackGroundedMotion, 0x64
    .equ PlayerPose_CartBackTrackTravel, 0x66
    .equ PlayerPose_CartBackTrackTransitionAimUp, 0x67
    .equ PlayerPose_CartBackTrackTransitionAimUpDiagonal, 0x68
    .equ PlayerPose_CartBackTrackTransitionAimHorizontal, 0x69
    .equ PlayerPose_CartBackTrackTransitionAimDownDiagonal, 0x6A
    .equ PlayerPose_CartBackTrackTransitionAimDown, 0x6B
    .equ PlayerPose_CartBackTrackDamageHalt, 0x6C
    .equ PlayerPose_CartBackTrackDamageKnockback, 0x6D
    .equ PlayerPose_CartWreck, 0x93
    .equ PlayerPose_CartLowSlide, 0x94
    .equ playerActionTimer, 0x92
    /* Unchecked byte offset into the selected weapon's long-pointer phase table. */
    .equ playerAttackStep, 0x94
    /* Weapon views. The emission bit is an event consumed after weapon dispatch,
     * not a held-fire or release-button latch; bit 0 is unused. */
    .equ playerAttackFlags, 0x96
    .equ PlayerAttack_KeepFacingBit, 1         /* keep facing, still update aim */
    .equ PlayerAttack_KeepFacingAndAimBit, 2   /* select pose angle only */
    .equ PlayerAttack_EmissionBit, 3           /* a shot left the muzzle this frame */
    .equ PlayerAttack_AimMovedBit, 4           /* aim turned; pose geometry rotates */
    .equ PlayerAttack_SustainedFireBit, 5      /* held beam/extension phase */
    .equ PlayerAttack_FacingAimBit, 6          /* aim follows facing: 0 or $8000 */
    .equ PlayerAttack_TransitionBit, 7         /* ready/release delay; negative selects fallback pose */
    /* On foot, bit 1 marks a hit from behind (from the linked record's motion against
     * facing, falling back to X); bit 2 marks the player below the tagged record. */
    .equ playerLinkedRecordSideFlags, 0x97
    .equ PlayerLinkedSide_FromBehindBit, 1
    .equ PlayerLinkedSide_BelowBit, 2
    /* Phase union: readiness/release delay, repeat cooldown, burst remaining,
     * or next chain index. Lightning constructors use signed cap tests. */
    .equ playerWeaponSequenceCounter, 0x98
    .equ playerWeaponAimAngle, 0x9A
    .equ playerShotTransitionDelay, 0x9C
    .equ playerFrameOffsetX, 0x9E
    .equ playerFrameOffsetY, 0xA0
    .equ playerWeaponTargetCursor, 0xA2
    /* Union with target cursor: Flame lag, fused leader link or directional
     * chain's selected-slot scratch. These values are not interchangeable. */
    .equ playerWeaponSpawnParameter, 0xA2
    /* Flame ring byte cursor wraps with $78; Chaser+Flame startup instead
     * advances an unwrapped reach counter. Clearing either retains samples. */
    .equ playerWeaponPathProgress, 0xA4
    .equ playerWeaponAimDelta, 0xA6
    /* Geometry/pose window. Its lifetime does not hold membership bit 6 open. */
    .equ playerShotHitboxTimer, 0xA8
    .equ playerAirborneAttackLatch, 0xAA
    /* Directional air-entry pose selection arms this latch; the post-airborne pass consumes it once animation byte $0D expires to resynchronize the requested pose from selector $78. */
    .equ playerAirPoseTransitionLatch, 0xAB
    .equ playerAttackDirectionAngle, 0xAC
    .equ playerBoundRecord, 0xAE
    .equ playerQueuedMotionX, 0xB0
    .equ playerQueuedMotionY, 0xB4
    .equ playerInstalledPose, 0xB8
    .equ playerWeaponLoopSoundTimer, 0xBA
    /* HUD portrait DMA cache: 0 means invalid, 4 normal, and 8 damaged artwork. */
    .equ playerHudPortraitCacheState, 0xBC
    .equ playerHealthMirror, 0xBE
    /* Player selection and encounter transitions share this word. Rebuild
     * clears bit 7 of its high byte (word bit 15); HUD also tests the low byte. */
    .equ playerEncounterTransitionField, 0xC0
    .equ playerEncounterTransitionFieldLowByte, 0xC1
    /* Attract-demo cursor names the NEXT pair while a run remains active.
     * Current run mask exists only in playerHeldInput, not in this view. */
    .equ playerDemoInputCursor, 0xC2
    .equ playerDemoInputRunLength, 0xC6
    .equ playerSelectionStep, 0xC8
    /* Pose tables use this word as a byte column offset: Free=0, Fixed=4. */
    .equ playerShotVariant, 0xCA
    .equ playerSurfaceInputProtocol, 0xCC
    .equ playerSurfaceInputProtocolLowByte, 0xCD
    .equ playerDirectionSequenceState, 0xCE
    /* Holds the diagonal first, then the accepted opposite horizontal input. */
    .equ playerDirectionSequenceAcceptedInput, 0xD0
    .equ playerDirectionSequenceTimer, 0xD1
    /* Parser states are byte offsets, distinct from the player's action state. */
    .equ PlayerDirectionSequence_Idle, 0x00
    .equ PlayerDirectionSequence_WaitOpposite, 0x04
    .equ PlayerDirectionSequence_Ready, 0x08
    .equ PlayerDirectionSequence_WindowFrames, 0x0A
    .equ playerContactTimer, 0xD2
    /* HUD lifecycle dispatch uses the phase word and one-frame entry marker. */
    .equ playerHudLifecyclePhase, 0xD4
    .equ playerHudEntryMarker, 0xD6
    /* Join activation copies the other fixed player's word; no independent
     * producer/consumer has been recovered. Keep the structural identity. */
    .equ playerActivationCopiedWordD8, 0xD8
    /* Union: Flame delta/position ring (16 slots), Lightning+Chaser
     * angle/integer-position ring or Chaser+Flame full-position ring (32 slots).
     * Their projectile handlers own the latter two writers. */
    .equ playerFlamePathSamples, 0x100

    .endif
