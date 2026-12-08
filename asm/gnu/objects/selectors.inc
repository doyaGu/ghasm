/*
 * Object selectors whose cross-subsystem gameplay role is confirmed.
 *
 * A selector is the byte offset stored at record +$00 and used directly to
 * index RecordHandlerDispatchTable. It is not the zero-based routine slot.
 */

    .ifndef GUNSTAR_GNU_OBJECT_SELECTORS_INC
    .set GUNSTAR_GNU_OBJECT_SELECTORS_INC,1

    .equ ObjectSelector_ForcePickup, 0x0058
    .equ ObjectSelector_LightningPickup, 0x005C
    .equ ObjectSelector_ChaserPickup, 0x0060
    .equ ObjectSelector_FlamePickup, 0x0064
    .equ ObjectSelector_RecordHealthPickup, 0x0068
    .equ ObjectSelector_FixedHealthPickup, 0x006C
    .equ ObjectSelector_FallingDebris, 0x0068

    /* Shared render, impact, and transient-effect records. */
    .equ ObjectSelector_AngleFollowRecord, 0x0028
    .equ ObjectSelector_PackedSpriteHistoryRecord, 0x002C
    .equ ObjectSelector_DirectSpriteFlickerLifetime, 0x0030
    .equ ObjectSelector_DualOrbitLinkedRecords, 0x0034
    .equ ObjectSelector_AnimatedLinkedBody, 0x0038
    .equ ObjectSelector_AttributeVariantSprite, 0x003C
    .equ ObjectSelector_PlayerProjectileBasicShot, 0x0040
    .equ ObjectSelector_MeleeGrabEnemy, 0x0048
    .equ ObjectSelector_MinionReinforcement, 0x004C
    .equ ObjectSelector_ScriptedRandomBurstEmitter, 0x0054
    .equ ObjectSelector_BouncingChildBurstEmitter, 0x007C
    .equ ObjectSelector_PairedRadialEmitter, 0x008C
    .equ ObjectSelector_ParentLinkedOffsetEffect, 0x00A8
    .equ ObjectSelector_OrbitingChildEmitter, 0x0070
    .equ ObjectSelector_RadialBurstEmitter, 0x0074
    /* Unrooted dispatch row: no maintained-source producer installs this. */
    .equ ObjectSelector_ConfiguredRandomEmitter, 0x0078
    .equ ObjectSelector_OscillatingSpawnController, 0x0088
    .equ ObjectSelector_BouncingOrbAttack, 0x0090
    .equ ObjectSelector_BouncingOrbAttackClearShadow, 0x01A0
    .equ ObjectSelector_FallingImpactBurst, 0x0098
    .equ ObjectSelector_GravityBounceBody, 0x00B0
    .equ ObjectSelector_AncientRuinsDestructibleHouse, 0x00B4
    .equ ObjectSelector_FlashingGravityEffect, 0x00B8
    .equ ObjectSelector_BannerImpactEffect, 0x00BC
    .equ ObjectSelector_AncientRuinsHouseAssaultSoldier, 0x00C4
    .equ ObjectSelector_GravityFallingChild, 0x00CC
    .equ ObjectSelector_AirborneTerrainEffect, 0x00DC
    .equ ObjectSelector_ParentRelativeOrbitEffect, 0x00D0
    .equ ObjectSelector_FourChildOrbitEmitter, 0x00D4
    /* Unrooted dispatch row: no maintained-source producer installs this. */
    .equ ObjectSelector_FallingConfiguredEmitter, 0x00E0
    .equ ObjectSelector_BannerRadialLaunchEffect, 0x00E4
    .equ ObjectSelector_BannerRadialLaunchPrimaryFollower, 0x00E8
    .equ ObjectSelector_BannerRadialLaunchSecondaryFollower, 0x00EC
    .equ ObjectSelector_LifetimeRetirement, 0x00F4
    .equ ObjectSelector_InactiveRecord, 0x0010
    .equ ObjectSelector_EmptyRecord, 0x0000
    .equ ObjectSelector_StageSelectCompletionMarker, 0x0660
    .equ ObjectSelector_EndingEnergyOrb, 0x063C
    .equ ObjectSelector_BravooMan, 0x0018
    .equ ObjectSelector_BravooManEntryTrigger, 0x001C
    .equ ObjectSelector_PapayaDance, 0x0020
    .equ ObjectSelector_OrbitChildAppearance, 0x00F8
    .equ ObjectSelector_GravityScriptAppearanceAlternate, 0x00FC
    .equ ObjectSelector_ScriptedAppearance, 0x0100
    .equ ObjectSelector_GravityScriptAppearance, 0x0104
    .equ ObjectSelector_AirborneLaunch, 0x0110
    .equ ObjectSelector_LandingWalker, 0x0114
    .equ ObjectSelector_CardinalChildBurstEmitter, 0x011C
    .equ ObjectSelector_PapayaDanceFallingHazard, 0x0124
    .equ ObjectSelector_PapayaDanceArcMeter, 0x0128
    .equ ObjectSelector_PapayaDanceArcMeterSegment, 0x012C
    .equ ObjectSelector_PinkyRoader, 0x0130
    .equ ObjectSelector_PinkyRoaderAimFollower, 0x020C
    .equ ObjectSelector_PinkyRoaderCompanionArray, 0x0210
    .equ ObjectSelector_PinkyRoaderHomingProjectile, 0x0138
    .equ ObjectSelector_AncientRuinsBeeHive, 0x0168
    .equ ObjectSelector_AncientRuinsBee, 0x016C
    .equ ObjectSelector_PinkyRoaderApproachController, 0x0170
    .equ ObjectSelector_AncientRuinsSandbagPile, 0x02A0
    .equ ObjectSelector_MaskedScriptAppearance, 0x01DC
    .equ ObjectSelector_RenderOverrideScriptAppearance, 0x01E4
    .equ ObjectSelector_RandomRadialSpreadEmitter, 0x01D8
    .equ ObjectSelector_ParentVisibilityFlashEffect, 0x01FC
    .equ ObjectSelector_WaveHazardScheduler, 0x0194
    .equ ObjectSelector_WaveHazardDiagonal, 0x0198
    .equ ObjectSelector_WaveHazardFalling, 0x019C
    .equ ObjectSelector_AirborneSmokeEmitter, 0x01A4
    .equ ObjectSelector_PlacementSpawnCycleController, 0x01A8
    /* Adjacent registry alias; both selectors dispatch the same controller. */
    .equ ObjectSelector_PlacementSpawnCycleControllerAlias, 0x01AC
    .equ ObjectSelector_MineEncounterHorizontalSoldier, 0x01CC
    .equ ObjectSelector_MineEncounterVerticalSoldier, 0x01D0
    .equ ObjectSelector_SevenChildBurstEmitter, 0x01E0
    .equ ObjectSelector_MineEncounterFallingDebris, 0x01E8
    .equ ObjectSelector_PolarFormationAnimatedDrift, 0x01EC
    .equ ObjectSelector_UndergroundMineItemBugVariant, 0x01F0
    .equ ObjectSelector_MeleeGrabEnemyVariant, 0x01F8
    .equ ObjectSelector_BlinkRiseEffect, 0x0200
    .equ ObjectSelector_PolarFormationRadialEmitter, 0x0204
    .equ ObjectSelector_ProjectileImpactMarkSharedScript, 0x013C
    .equ ObjectSelector_ProjectileImpactMarkAlternateScript, 0x0140
    .equ ObjectSelector_TimedFlashRecord, 0x0250
    .equ ObjectSelector_ConfiguredRadialChildEmitter, 0x0214
    .equ ObjectSelector_MultiPartFormationApproachGuide, 0x0218
    .equ ObjectSelector_TrajectoryImpactFragment, 0x021C
    .equ ObjectSelector_LifetimeScriptAppearance, 0x0220
    .equ ObjectSelector_MineEncounterLinkedDisplay, 0x022C
    .equ ObjectSelector_PolarFormationRingController, 0x0230
    .equ ObjectSelector_PolarFormationRingBurst, 0x0234
    .equ ObjectSelector_PolarFormationLinkedFollower, 0x0238
    .equ ObjectSelector_LinkedFormationThresholdController, 0x023C
    .equ ObjectSelector_LinkedFormationVelocityFollower, 0x0240
    .equ ObjectSelector_LinkedFormationAnimatedCarrier, 0x0244
    .equ ObjectSelector_LinkedFormationProfilePair, 0x0248
    .equ ObjectSelector_PolarFormationTransientFlash, 0x024C
    .equ ObjectSelector_RadialBurstSpawner, 0x025C

    /* Placement allocator policy; gameplay identity remains unconfirmed. */
    .equ ObjectSelector_EvictionCandidate, 0x00D8

    .equ ObjectSelector_ItemBug, 0x0144
    .equ ObjectSelector_LifetimeEffect, 0x01B0
    /* Ancient Ruins approach sequence that constructs Bravoo Man at C980. */
    .equ ObjectSelector_BravooManApproachController, 0x01B8
    /* Camera-delayed linked carrier emitted by the Bravoo Man approach. */
    .equ ObjectSelector_LinkedCarrier, 0x01BC

    /* Linked-carrier chase/aim controller registered at the next family slot. */
    .equ ObjectSelector_LinkedCarrierChaseAimController, 0x01C0

    /* Dice Palace shield encounter, board, turn, and transition helpers. */
    .equ ObjectSelector_ShieldBarrierController, 0x0254
    .equ ObjectSelector_ShieldBarrierProjectile, 0x0258
    /* Routine-table slot $98; records store the byte offset $0260. */
    .equ ObjectSelector_DicePalaceBoardController, 0x0260
    .equ ObjectSelector_DicePalaceTurnController, 0x027C
    .equ ObjectSelector_DicePalacePlacementMarker, 0x02F8
    .equ ObjectSelector_DicePalaceOrbitEffect, 0x030C
    .equ ObjectSelector_DicePalacePlayerMarker, 0x0320
    .equ ObjectSelector_DicePalacePlayerLabel, 0x057C

    /*
     * Dice Palace encounter roots. Names come from the parallel banner,
     * board-entry, resource-list, and controller tables. The two Rush-and-Go
     * selectors are separate board rooms with different mechanics.
     */
    .equ ObjectSelector_Valvalion, 0x0014
    .equ ObjectSelector_DicePalacePitEncounter, 0x0264
    .equ ObjectSelector_DicePalacePitBouncingTarget, 0x0268
    .equ ObjectSelector_CurryRice, 0x026C
    .equ ObjectSelector_VortexBase, 0x0270
    .equ ObjectSelector_VortexBaseTargetMover, 0x0274
    .equ ObjectSelector_VortexBaseDefeatHomingProjectile, 0x0278
    .equ ObjectSelector_BlackBeatStepper, 0x0280
    .equ ObjectSelector_BlackBeatStepperRedFireball, 0x0340
    .equ ObjectSelector_BlackBeatStepperGreenCutter, 0x0344
    .equ ObjectSelector_BlackBeatStepperYellowLaserEmitter, 0x0348
    .equ ObjectSelector_BlackBeatStepperYellowLaserBolt, 0x034C
    .equ ObjectSelector_BlackBeatStepperBlueCracker, 0x0350
    .equ ObjectSelector_OrbitingImpactBurst, 0x0354
    .equ ObjectSelector_BlackBeatStepperStageClearDebris, 0x0358
    .equ ObjectSelector_DicePalaceCollectItems, 0x02D0
    .equ ObjectSelector_DicePalaceRushAndGoCombatClimb, 0x02D4
    .equ ObjectSelector_SuperGondola, 0x02D8
    .equ ObjectSelector_SuperGondolaSpreadShotFollower, 0x02DC
    .equ ObjectSelector_SuperGondolaScrollControlFollower, 0x02E0
    .equ ObjectSelector_SuperGondolaShooterFollower, 0x02E4
    .equ ObjectSelector_SuperGondolaFallingHazardSpawner, 0x02E8
    .equ ObjectSelector_SuperGondolaMapImpactDropper, 0x02EC
    .equ ObjectSelector_SuperGondolaFallingMapPiece, 0x02F0
    .equ ObjectSelector_SevenChildBurstSetup, 0x02F4
    .equ ObjectSelector_OrbitingRing, 0x02F8
    .equ ObjectSelector_DicePalaceTimedRobotDemolition, 0x02FC
    .equ ObjectSelector_DicePalaceDemolitionRobotSection, 0x0300
    .equ ObjectSelector_DicePalaceDemolitionRewardContainer, 0x0304
    .equ ObjectSelector_RadialExplosionEmitter, 0x0308
    .equ ObjectSelector_SuperGondolaSpawnedHazard, 0x0310
    .equ ObjectSelector_DicePalaceColorBarrierMaze, 0x0314
    .equ ObjectSelector_DicePalaceColorBarrierSwitch, 0x0318
    .equ ObjectSelector_CountdownTimer, 0x031C
    .equ ObjectSelector_SmasherChallengeBoundaryAnchor, 0x0324
    .equ ObjectSelector_DicePalaceColorMazeBouncingOrb, 0x0328
    .equ ObjectSelector_Timeron, 0x0334
    .equ ObjectSelector_TimeronPhaseCounter, 0x0330
    .equ ObjectSelector_TimeronHazard, 0x0338
    .equ ObjectSelector_MelonBread, 0x032C
    .equ ObjectSelector_MelonBreadPatrolChild, 0x033C
    .equ ObjectSelector_MinionSoldier, 0x035C
    .equ ObjectSelector_CircularProjectileEmitter, 0x0360
    .equ ObjectSelector_AbarenbouGel, 0x0364
    .equ ObjectSelector_AbarenbouGelSpawnedBody, 0x0368
    .equ ObjectSelector_Phantom, 0x043C
    .equ ObjectSelector_PhantomHardModeMover, 0x0658

    /* Fixed front-end display records shared across title/selection states. */
    .equ ObjectSelector_SelectionP1Display, 0x049C
    .equ ObjectSelector_SelectionP2Display, 0x04A0
    .equ ObjectSelector_MenuCursorP1, 0x04F0
    .equ ObjectSelector_MenuCursorP2, 0x04F4
    .equ ObjectSelector_TextScriptRecord, 0x04F8
    .equ ObjectSelector_StageSelectMonitor, 0x04FC
    .equ ObjectSelector_CountdownDisplay, 0x0458
    .equ ObjectSelector_SceneCountdownController, 0x045C

    /* Opening story cast sprites share one dispatch routine and record shape. */
    .equ ObjectSelector_OpeningStoryCastSprite, 0x0620

    /*
     * The Underground Mine encounter controller occupies fixed record C980.
     * Its final state converts that record into Seven Force in place.
     */
    .equ ObjectSelector_UndergroundMineEncounter, 0x01C8
    .equ ObjectSelector_MineEncounterFormationSoldier, 0x01D4
    .equ ObjectSelector_SevenForce, 0x0024

    /* Multipart boss shared by its scene trigger and the object routine table. */
    .equ ObjectSelector_SwappingReg, 0x02A8

    /* Eight fixed records that keep stage collision panels aligned to vertical scrolling. */
    .equ ObjectSelector_FlyingBattleshipScrollingCollisionPanel, 0x0290

    /* Flying Battleship placed shooters and the projectile reused from Reg Vulcan. */
    .equ ObjectSelector_FlyingBattleshipRankedShooter, 0x02B0
    .equ ObjectSelector_FlyingBattleshipRingHazard, 0x02B4
    .equ ObjectSelector_RegVulcanProjectile, 0x02AC
    .equ ObjectSelector_FlyingBattleshipOrbitingShooter, 0x02B8
    .equ ObjectSelector_FlyingBattleshipCameraWaveController, 0x02BC
    .equ ObjectSelector_FlyingBattleshipBoardingEnemy, 0x037C

    /* Linked carrier handoff and its Flying Battleship collision effect. */
    .equ ObjectSelector_WallReboundSpinDefeat, 0x02C0
    .equ ObjectSelector_FlyingBattleshipAuxiliaryCollisionEffect, 0x02C4
    .equ ObjectSelector_FlyingBattleshipLaterPhaseCompanion, 0x056C
    .equ ObjectSelector_VelocityScriptAppearance, 0x02CC

    /* Flying Battleship final boss sequence and its component controller. */
    /* Default-route fixed A800 controller with cached sprite output. */
    .equ ObjectSelector_FlyingBattleshipAuxiliaryController, 0x02A4
    .equ ObjectSelector_FlyingBattleshipFinale, 0x0284
    .equ ObjectSelector_SceneMotionFlickerRecord, 0x0288
    .equ ObjectSelector_SceneHorizontalDriftRecord, 0x028C
    .equ ObjectSelector_OrangeBossBattleRadialProjectile, 0x0294
    .equ ObjectSelector_OrangeBossDefeatRadialProjectile, 0x0298
    .equ ObjectSelector_RetargetingOrbitEmitter, 0x029C
    .equ ObjectSelector_SmashDaisaku, 0x0380
    .equ ObjectSelector_SmashDaisakuFallingSetPiece, 0x0384
    .equ ObjectSelector_SmashDaisakuEncounterInitializer, 0x0388
    .equ ObjectSelector_SceneScrollAnchor, 0x038C
    .equ ObjectSelector_SmashDaisakuArcEscort, 0x0390
    .equ ObjectSelector_SmashDaisakuTargetedArcEscort, 0x0394
    .equ ObjectSelector_FinalStageEncounterSequence, 0x0398
    .equ ObjectSelector_DuckBattalion, 0x039C
    .equ ObjectSelector_DuckBattalionProjectile, 0x03A0
    .equ ObjectSelector_DuckBattalionDetachedBody, 0x03A4
    .equ ObjectSelector_MuzzleEscortController, 0x03A8
    .equ ObjectSelector_CommandSceneHorizontalHazardAlias, 0x03AC
    .equ ObjectSelector_ScrollBandBurstController, 0x03B0
    .equ ObjectSelector_MuzzleEscortFollower, 0x03B4
    .equ ObjectSelector_MuzzleAnimatedProjectile, 0x03B8
    .equ ObjectSelector_MuzzleRadialProjectile, 0x03BC
    .equ ObjectSelector_MuzzleRadialBurstController, 0x03C0
    /* Placement scene-event companion; installs the paired radial emitter. */
    .equ ObjectSelector_ConvertedRadialEmitterSetup, 0x03C4
    /* Final Stage inter-encounter actors; visual identities stay structural. */
    .equ ObjectSelector_FinalStageCompanionChoreography, 0x03C8
    .equ ObjectSelector_FinalStageLeapingActor, 0x03CC
    .equ ObjectSelector_FinalStageBouncingActor, 0x03D0
    .equ ObjectSelector_FinalStageCachedExitActor, 0x03D4
    .equ ObjectSelector_FinalStagePairedExitActor, 0x03D8
    .equ ObjectSelector_Stage5ExplodingBarrel, 0x03DC
    .equ ObjectSelector_ChildFormationLandingController, 0x03E0
    .equ ObjectSelector_Stage5RoadBarricade, 0x03E4
    .equ ObjectSelector_PinkyRoaderBannerTrigger, 0x03E8
    .equ ObjectSelector_Stage5ArticulatedGiantSoldierBodySegment, 0x0400
    .equ ObjectSelector_Stage5ArticulatedGiantSoldierController, 0x0404
    .equ ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, 0x0408
    .equ ObjectSelector_PinkyRoaderOrbitingCompanion, 0x040C
    .equ ObjectSelector_Stage5BarrelDisguiseSoldier, 0x0418
    .equ ObjectSelector_SpaceflightPlaneBScrollController, 0x0440
    .equ ObjectSelector_SceneEventTimelineController, 0x0444

    /* Orange post-defeat presentation records. */
    .equ ObjectSelector_OrangeBossDefeatFall, 0x04E4
    .equ ObjectSelector_OrangeBossDefeatBounce, 0x04E8

    /* Angle-follow projectile family and its shared lifecycle variants. */
    .equ ObjectSelector_CollisionMarkedProjectile, 0x0460
    .equ ObjectSelector_StartupSpreadProjectile_Aimed, 0x0464
    .equ ObjectSelector_SineSteeringProjectile, 0x0468
    .equ ObjectSelector_StartupSpreadProjectile_ThreeWay, 0x046C
    .equ ObjectSelector_StartupSpreadProjectile_FiveWay, 0x0470
    .equ ObjectSelector_StartupSpreadProjectile_DirectionalChaser, 0x0474
    .equ ObjectSelector_BouncingProjectile, 0x0478
    .equ ObjectSelector_DelayedHomingChaser, 0x047C
    .equ ObjectSelector_OrbitingSatelliteController, 0x0480
    .equ ObjectSelector_OrbitingEncounter, 0x0484
    .equ ObjectSelector_OrbitingSatelliteAuxiliaryVariant, 0x0508
    .equ ObjectSelector_AngleFollowFormationScene, 0x0488
    .equ ObjectSelector_AimedFormationProjectile, 0x04CC
    .equ ObjectSelector_RadialProjectile, 0x04A8
    .equ ObjectSelector_BurstPairScheduler, 0x04C0
    .equ ObjectSelector_TimedReleaseProjectile, 0x0504

    /* Late angle-follow, arena, and formation records. */
    .equ ObjectSelector_AimedBurstAttacker, 0x0448
    .equ ObjectSelector_AnimationRetireWrapper, 0x044C
    .equ ObjectSelector_OrbitingBurstController, 0x0450
    .equ ObjectSelector_RadialChild, 0x0454
    .equ ObjectSelector_RadialBurstChild, 0x0500
    .equ ObjectSelector_AngleBurstFragment, 0x048C
    /* $0490/$0498 share the bounded orb update; only $0498 gains the
     * non-Easy velocity doubling during activation. */
    .equ ObjectSelector_BouncingOrbAttackBaseVelocity, 0x0490
    .equ ObjectSelector_ReversedBurstProjectile, 0x0494
    .equ ObjectSelector_BouncingOrbAttackBounded, 0x0498
    .equ ObjectSelector_ArenaPatternDirector, 0x04A4
    .equ ObjectSelector_HorizontalEntryProjectile, 0x04AC
    .equ ObjectSelector_AcceleratingBurstBody, 0x04B0
    .equ ObjectSelector_TimedBurstEmitter, 0x04B4
    .equ ObjectSelector_RandomTrajectoryBody, 0x04B8
    .equ ObjectSelector_LifetimeBurstEmitterEightShotVariant, 0x04BC
    .equ ObjectSelector_BurstPathProjectile, 0x04C4
    .equ ObjectSelector_ModulatedOrbitFormation, 0x04C8
    .equ ObjectSelector_FormationPatternSpawner, 0x04D0
    .equ ObjectSelector_LinkedBodyPeriodicSpawner, 0x04D8
    .equ ObjectSelector_PinkyRoaderFallingPiece, 0x04E0
    .equ ObjectSelector_BravooManDefeatBurstParticle, 0x04EC

    /* Shared projectile emitters, arena effects, and Spaceflight trail records. */
    .equ ObjectSelector_DifficultyProjectileEmitter, 0x050C
    .equ ObjectSelector_ArenaEdgeDrifter, 0x0514
    .equ ObjectSelector_AlternatingSideLauncher, 0x0518
    .equ ObjectSelector_AlternatingProjectileEmitter, 0x051C
    .equ ObjectSelector_WanderingEntryParticle, 0x0520
    .equ ObjectSelector_LifetimeBurstEmitterAimedFanVariant, 0x0524
    .equ ObjectSelector_LifetimeBurstEmitter, 0x0528
    .equ ObjectSelector_BouncingOrbAttack_Contact, 0x052C
    .equ ObjectSelector_ArenaPatternSequenceEmitter, 0x0530
    .equ ObjectSelector_SpaceflightLateSequenceTrailLeader, 0x0534
    .equ ObjectSelector_SpaceflightLateSequenceTrailFollower, 0x0538
    .equ ObjectSelector_SpaceflightLateSequenceDebrisFollower, 0x053C

    /* Timed radial emitter family. */
    .equ ObjectSelector_TimedRadialSpawnArcEmitter, 0x054C
    .equ ObjectSelector_ExpandingRadialEffect, 0x0550
    .equ ObjectSelector_ShrinkingRadialEffect, 0x0554
    .equ ObjectSelector_PassiveDisplayRecord, 0x0544
    .equ ObjectSelector_LinkedArenaCombatPhaseController, 0x0548
    .equ ObjectSelector_PolarEmitter, 0x0558
    .equ ObjectSelector_FallingTrail, 0x055C

    /* Timed radial, linked, and attached presentation records. */
    .equ ObjectSelector_TimedRadialSpawnController, 0x0560
    .equ ObjectSelector_LinkedCombatController, 0x0564
    .equ ObjectSelector_RisingVariantParticle, 0x0568
    .equ ObjectSelector_LinkedRisingFollower, 0x0570
    .equ ObjectSelector_TimedRetireEffect, 0x057C
    .equ ObjectSelector_AttachedBodyEmitter, 0x0580
    .equ ObjectSelector_AttachedBodyFollower, 0x0584
    .equ ObjectSelector_EscapingDebris, 0x0588
    .equ ObjectSelector_PinkLobsterSideHitbox, 0x0590
    .equ ObjectSelector_PinkLobster, 0x058C
    .equ ObjectSelector_PinkLobsterBodyCollider, 0x0598
    .equ ObjectSelector_PinkLobsterRisingChild, 0x059C
    .equ ObjectSelector_PinkLobsterAnimatedPart, 0x05A0

    /* Final-stage arena and post-defeat transition records. */
    .equ ObjectSelector_GoldenSilver, 0x05B4
    .equ ObjectSelector_GoldenSilverDamageSatellite, 0x05D4
    .equ ObjectSelector_CommandSceneHorizontalHazard, 0x0578
    .equ ObjectSelector_HeavyBodyRandomDrop, 0x05A4
    .equ ObjectSelector_HeavyBodyDifficultyDrop, 0x05A8
    .equ ObjectSelector_DescendingHeavyBody, 0x05AC
    .equ ObjectSelector_HeavyBodyDebris, 0x05B0
    .equ ObjectSelector_ScriptedPlayerDisplayA, 0x05BC
    .equ ObjectSelector_ScriptedPlayerDisplayB, 0x05C0
    .equ ObjectSelector_AngleFollowScene_Setup5D8, 0x05D8
    .equ ObjectSelector_GoldenSilverBouncingDebris, 0x05DC
    .equ ObjectSelector_GoldenSilverAnimatedDebris, 0x05E0
    .equ ObjectSelector_GoldenSilverImpactBurst, 0x05E4
    .equ ObjectSelector_GoldenSilverProjection, 0x05E8
    .equ ObjectSelector_GoldenSilverFallingFragment, 0x05EC
    .equ ObjectSelector_GoldenSilverHomingBurst, 0x05F0
    .equ ObjectSelector_GoldenSilverHomingBurstTrail, 0x05F4
    .equ ObjectSelector_GoldenSilverExitTrail, 0x05F8
    .equ ObjectSelector_VelocityDriftParticle, 0x0600
    .equ ObjectSelector_FallingDebrisAnchorController, 0x0604
    .equ ObjectSelector_FourRecordOrbitController, 0x0608
    .equ ObjectSelector_OrbitBounceEffect, 0x060C
    .equ ObjectSelector_AngleFollowScene_Setup610, 0x0610
    .equ ObjectSelector_SmashDaisakuExitScene, 0x0614
    .equ ObjectSelector_SmashDaisakuExitActor, 0x0618

    /* Opening story, ending, attract, and rank-driven presentation records. */
    .equ ObjectSelector_OpeningStoryBouncingPair, 0x0624
    .equ ObjectSelector_OpeningStoryBouncingPairChild, 0x0628
    .equ ObjectSelector_EndingPlayerFlyer, 0x062C
    .equ ObjectSelector_EndingPortraitController, 0x0630
    .equ ObjectSelector_EndingCentralFlyer, 0x0634
    .equ ObjectSelector_EndingFlyerFormation, 0x0638
    .equ ObjectSelector_AttractCastSprite, 0x064C
    /* Attract/story installers; shared display/camera selectors retain owners. */
    .equ ObjectSelector_AttractFinalPlayer2Portrait, 0x05C4
    .equ ObjectSelector_OpeningStoryPlayer1Portrait, 0x05C8
    .equ ObjectSelector_AttractFixedSilhouette, 0x05CC
    .equ ObjectSelector_SharedSceneAnchor, 0x05D0
    .equ ObjectSelector_OpeningStoryTimedSprite, 0x061C
    .equ ObjectSelector_EndingFormationLeader, 0x0640
    .equ ObjectSelector_AttractFinalTimedSprite, 0x0644
    .equ ObjectSelector_AttractDriftingShape, 0x0648
    .equ ObjectSelector_RankTimedShooterAlternate, 0x0650
    .equ ObjectSelector_RankTimedShooterController, 0x0654
    .equ ObjectSelector_DefeatFragmentEmitter, 0x065C

    /* Pinky Roader support and Spaceflight late-sequence formation roles. */
    .equ ObjectSelector_PinkyRoaderGroundHomingShot, 0x0410
    .equ ObjectSelector_PinkyRoaderConditionalRetire, 0x0414
    .equ ObjectSelector_SpaceflightLateSequenceController, 0x041C
    .equ ObjectSelector_SpaceflightFormationFollower, 0x0420
    .equ ObjectSelector_SpaceflightRadialTargetEffect, 0x0424
    .equ ObjectSelector_SpaceflightPriorityFormationMember, 0x0428
    .equ ObjectSelector_SpaceflightDescendingFormationMember, 0x042C
    .equ ObjectSelector_SpaceflightRankDrivenDebrisSource, 0x0434

    /* Player weapon projectile and impact records. */
    .equ ObjectSelector_ScatterShot, 0x0154
    .equ ObjectSelector_MineEncounterHomingProjectile, 0x01F4
    .equ ObjectSelector_HomingUntilAligned, 0x0148
    .equ ObjectSelector_ContinuousHoming, 0x014C
    .equ ObjectSelector_BudgetedHoming, 0x0150
    .equ ObjectSelector_ReachingShot, 0x0158
    .equ ObjectSelector_HomingChain, 0x0188
    .equ ObjectSelector_ReachingPair, 0x015C
    .equ ObjectSelector_ReachingShotVariant, 0x0164
    .equ ObjectSelector_FreeFlyingDirectionalShot, 0x0160
    .equ ObjectSelector_HeldChain, 0x0178
    .equ ObjectSelector_ReleasingChain, 0x017C
    .equ ObjectSelector_FusedBurst, 0x0180
    .equ ObjectSelector_DirectionalChain, 0x0184
    .equ ObjectSelector_ProjectileImpactMark, 0x018C
    .equ ObjectSelector_ForegroundContactMark, 0x0430

    /* Player-owned auxiliary and linked-player record roles. */
    .equ ObjectSelector_PlayerMuzzleFlash, 0x0374
    .equ ObjectSelector_LinkedPlayerDriver, 0x03FC
    .equ ObjectSelector_LinkedPlayerOrbitingPartner, 0x0540
    .equ ObjectSelector_LinkedPlayerCornerSatellite, 0x0574
    .equ ObjectSelector_LinkedPlayerFallingChild, 0x05B8

    /* Linked attack trails and their history-following records. */
    .equ ObjectSelector_LinkedAttackBody, 0x04D4
    .equ ObjectSelector_TrailHistoryFollower, 0x04DC

    .endif
