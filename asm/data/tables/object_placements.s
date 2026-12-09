/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module object_placements $01ADFE $01B45E */
/* @region structured_data object_placement_markers $01ADFE $01AE0A */
/* @region pointer_table ancient_ruins_placement_lists $01AE0A $01AE7E */
/* @region structured_data ancient_ruins_placement_records $01AE7E $01AFDE */
/* @region pointer_table stage_table_empty_placement_list $01AFDE $01AFE6 */
/* @region pointer_table flying_battleship_placement_list $01AFE6 $01B012 */
/* @region structured_data flying_battleship_camera_wave_placements $01B012 $01B08E */
/* @region pointer_table dice_palace_placement_list $01B08E $01B0AE */
/* @region structured_data dice_palace_spawn_cycle_placements $01B0AE $01B106 */
/* @region pointer_table stage5_placement_list $01B106 $01B1DA */
/* @region structured_data stage5_placement_records $01B1DA $01B45A */
/* @region pointer_table late_game_empty_placement_list $01B45A $01B45E */
/* END MODULE OWNERSHIP */

/*
 * Level placements authored as world X/Y, registry selector and its private
 * parameter, then first/stop record addresses. ObjectPlacement enforces the
 * registry stride and pool stride; first == stop deliberately probes one slot.
 * Stage primary/alternate tables select heads. Ancient Ruins' alternate path
 * writes an interior cursor before list selection overwrites it; retain the
 * write's address, without claiming that cursor is the live entry. Keep tails shared.
 * ObjectPlacement_ProcessPending consumes in pointer order up to camera X+$140
 * (signed-word comparison), even when allocation fails. Do not sort by X:
 * Stage 5 deliberately reaches the $0490 Item Bug after the $0520 barricade.
 * The $7FFF X marker parks a list in the supported level-camera domain; the
 * consumer does not perform an explicit sentinel test. $8000 bank markers and
 * their layout pointers are not spawnable records or runtime list tails.
 * Two unreferenced records retain their physical slots without active claims.
 * Edit these native declarations directly; no placement generator owns them.
 */

    .section .rom.object_placements,"a",@progbits

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/placement_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/dice_palace_placement_parameters.inc"
    .include "../../gnu/objects/flying_battleship_placement_parameters.inc"
    .include "../../gnu/objects/placement_spawn_cycle_parameters.inc"
    .include "../../gnu/objects/child_formation_landing_parameters.inc"
    .include "../../gnu/objects/roadway_articulated_giant_soldier.inc"
    .include "../../gnu/objects/item_bug_fields.inc"
    .include "../../gnu/stages/ancient_ruins.inc"

    .global AncientRuinsPrimaryObjectPlacementList
    .global AncientRuinsAlternateEntryPlacementCursor
    .global AncientRuinsAlternateObjectPlacementList
    .global StageTableEmptyObjectPlacementList
    .global FlyingBattleshipObjectPlacementList
    .global DicePalacePrimaryObjectPlacementList
    .global DicePalaceAlternateObjectPlacementList
    .global Stage5ObjectPlacementList
    .global LateGameEmptyObjectPlacementList

/*
 * One shared bank-end record and one shared list sentinel. Later
 * PlacementBankEndPointer_* labels are unreferenced layout copies of a
 * pointer to ObjectPlacementBankEndRecord; they are not extra sentinels.
 */
ObjectPlacementBankEndRecord:
    .2byte  0x8000, 0x8000 /* structural data-bank terminator; not a spawnable placement */
ObjectPlacementListSentinel:
    .2byte  0x7FFF, 0x7FFF /* runtime compares only X with the signed camera horizon */
PlacementBankEndPointer_01:
    .4byte  ObjectPlacementBankEndRecord /* layout copy; no rooted runtime list points here */

/* Pointers to 12-byte object-placement records. */

AncientRuinsPrimaryObjectPlacementList:
    .4byte  AncientRuinsBannerImpactEffectPlacement_01
    .4byte  AncientRuinsHouseAssaultSoldierPlacement_01
    .4byte  AncientRuinsBannerImpactEffectPlacement_02
    .4byte  AncientRuinsHouseAssaultSoldierPlacement_02
    .4byte  AncientRuinsDestructibleHousePlacement_01
    .4byte  AncientRuinsHouseAssaultSoldierPlacement_03
    .4byte  AncientRuinsSpawnCycleControllerPlacement_01
    .4byte  AncientRuinsHouseAssaultSoldierPlacement_04
    .4byte  AncientRuinsDestructibleHousePlacement_02
    .4byte  ItemBugPlacement_01
    .4byte  AncientRuinsSandbagPilePlacement_01
    .4byte  AncientRuinsSandbagPilePlacement_02
    .4byte  AncientRuinsPapayaDancePlacement
AncientRuinsAlternateEntryPlacementCursor:
    .4byte  ItemBugPlacement_02
    .4byte  AncientRuinsSpawnCycleControllerPlacement_02
    .4byte  AncientRuinsDestructibleHousePlacement_03
    .4byte  AncientRuinsSandbagPilePlacement_03
    .4byte  AncientRuinsDestructibleHousePlacement_04
AncientRuinsAlternateObjectPlacementList:
    .4byte  AncientRuinsBravooManApproachControllerPlacement
    .4byte  ItemBugPlacement_03
    .4byte  ItemBugPlacement_04
    .4byte  ItemBugPlacement_05
    .4byte  AncientRuinsPinkyRoaderApproachControllerPlacement
    .4byte  AncientRuinsBeeHivePlacement_01
    .4byte  AncientRuinsBeeHivePlacement_02
    .4byte  AncientRuinsBeeHivePlacement_03
    .4byte  AncientRuinsBeeHivePlacement_04
    .4byte  ItemBugPlacement_06
    .4byte  ObjectPlacementListSentinel

/* Twelve-byte level-object placement records. */

AncientRuinsBannerImpactEffectPlacement_01:
    ObjectPlacement 0x0140, 0x07CA, ObjectSelector_BannerImpactEffect, 0x0004, 0xD400, 0xDE80 /* variant table offset */
AncientRuinsHouseAssaultSoldierPlacement_01:
    ObjectPlacement 0x0154, 0x0770, ObjectSelector_AncientRuinsHouseAssaultSoldier, AncientRuinsAssaultVariant_RightAttack, 0xCB00, 0xCE00
AncientRuinsBannerImpactEffectPlacement_02:
    ObjectPlacement 0x0185, 0x0778, ObjectSelector_BannerImpactEffect, 0x0002, 0xD400, 0xDE80 /* variant table offset */
AncientRuinsHouseAssaultSoldierPlacement_02:
    ObjectPlacement 0x018E, 0x0740, ObjectSelector_AncientRuinsHouseAssaultSoldier, AncientRuinsAssaultVariant_Guard, 0xCB00, 0xCE00
AncientRuinsDestructibleHousePlacement_01:
    ObjectPlacement 0x0190, 0x0770, ObjectSelector_AncientRuinsDestructibleHouse, AncientRuinsHouseVariant_FirstHouse, 0xC9E0, 0xC9E0
AncientRuinsHouseAssaultSoldierPlacement_03:
    ObjectPlacement 0x01BC, 0x0770, ObjectSelector_AncientRuinsHouseAssaultSoldier, AncientRuinsAssaultVariant_LeftAttack, 0xCB00, 0xCE00
AncientRuinsSpawnCycleControllerPlacement_01:
    ObjectPlacement 0x0200, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_AncientRuinsOpening, 0xA800, 0xA800
AncientRuinsHouseAssaultSoldierPlacement_04:
    ObjectPlacement 0x0340, 0x0750, ObjectSelector_AncientRuinsHouseAssaultSoldier, AncientRuinsAssaultVariant_HouseBurning, 0xD400, 0xDE80
AncientRuinsDestructibleHousePlacement_02:
    ObjectPlacement 0x039B, 0x0738, ObjectSelector_AncientRuinsDestructibleHouse, AncientRuinsHouseVariant_WideHouse, 0xC9E0, 0xC9E0
ItemBugPlacement_01:
    ObjectPlacement 0x03A0, 0x0770, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
AncientRuinsSandbagPilePlacement_01:
    ObjectPlacement 0x0510, 0x07C8, ObjectSelector_AncientRuinsSandbagPile, 0x0000, 0xCB00, 0xDE80 /* sandbag pile, unused parameter */
AncientRuinsSandbagPilePlacement_02:
    ObjectPlacement 0x0610, 0x07C8, ObjectSelector_AncientRuinsSandbagPile, 0x0000, 0xCB00, 0xDE80 /* sandbag pile, unused parameter */
AncientRuinsPapayaDancePlacement:
    ObjectPlacement 0x0790, 0x0780, ObjectSelector_PapayaDance, 0x0000, 0xC980, 0xC980 /* Ancient Ruins Papaya Dance root, parameter */
ItemBugPlacement_02:
    ObjectPlacement 0x0890, 0x0780, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
AncientRuinsSpawnCycleControllerPlacement_02:
    ObjectPlacement 0x0892, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_AncientRuinsMidStage, 0xA800, 0xA800
AncientRuinsDestructibleHousePlacement_03:
    ObjectPlacement 0x0970, 0x0730, ObjectSelector_AncientRuinsDestructibleHouse, AncientRuinsHouseVariant_ThirdHouse, 0xC980, 0xC980
AncientRuinsSandbagPilePlacement_03:
    ObjectPlacement 0x0A9C, 0x07C8, ObjectSelector_AncientRuinsSandbagPile, 0x0000, 0xCB00, 0xDE80 /* sandbag pile, unused parameter */
AncientRuinsDestructibleHousePlacement_04:
    ObjectPlacement 0x0B90, 0x0770, ObjectSelector_AncientRuinsDestructibleHouse, AncientRuinsHouseVariant_FourthHouse, 0xC9E0, 0xC9E0
/* No confirmed placement list references this retained record. */
UnreferencedAncientRuinsBannerRadialLaunchEffectPlacement:
    ObjectPlacement 0x0BB0, 0x07CA, ObjectSelector_BannerRadialLaunchEffect, 0x0000, 0xC980, 0xC980 /* selector-private parameter */
AncientRuinsBravooManApproachControllerPlacement:
    ObjectPlacement 0x0C90, 0x078A, ObjectSelector_BravooManApproachController, 0x0000, 0xDE80, 0xDE80 /* Ancient Ruins Bravoo Man approach root */
ItemBugPlacement_03:
    ObjectPlacement 0x0E98, 0x06C0, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
ItemBugPlacement_04:
    ObjectPlacement 0x1040, 0x0540, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag+ItemBug_HealthPickupFlag, 0xC800, 0xC980
ItemBugPlacement_05:
    ObjectPlacement 0x1A40, 0x0790, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
AncientRuinsPinkyRoaderApproachControllerPlacement:
    ObjectPlacement 0x1AC0, 0x0730, ObjectSelector_PinkyRoaderApproachController, 0x0000, 0xC980, 0xC980 /* Ancient Ruins Pinky Roader approach root */
AncientRuinsBeeHivePlacement_01:
    ObjectPlacement 0x1B15, 0x0740, ObjectSelector_AncientRuinsBeeHive, 0x0000, 0xCE60, 0xD400 /* hive, parameter */
AncientRuinsBeeHivePlacement_02:
    ObjectPlacement 0x1BB0, 0x0778, ObjectSelector_AncientRuinsBeeHive, 0x0000, 0xCE60, 0xD400 /* hive, parameter */
AncientRuinsBeeHivePlacement_03:
    ObjectPlacement 0x1C52, 0x0740, ObjectSelector_AncientRuinsBeeHive, 0x0000, 0xCE60, 0xD400 /* hive, parameter */
AncientRuinsBeeHivePlacement_04:
    ObjectPlacement 0x1D25, 0x0798, ObjectSelector_AncientRuinsBeeHive, 0x0000, 0xCE60, 0xD400 /* hive, parameter */
ItemBugPlacement_06:
    ObjectPlacement 0x1D40, 0x0760, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag+ItemBug_HealthPickupFlag, 0xC800, 0xC980
PlacementBankEndPointer_02:
    .4byte  ObjectPlacementBankEndRecord /* layout copy; no rooted runtime list points here */

/* Pointers to 12-byte object-placement records. */

/* Sentinel-only copy used by stage-table selection and Underground Mine entry. */
StageTableEmptyObjectPlacementList:
    .4byte  ObjectPlacementListSentinel
PlacementBankEndPointer_03:
    .4byte  ObjectPlacementBankEndRecord /* layout copy; no rooted runtime list points here */

/* Pointers to 12-byte object-placement records. */

FlyingBattleshipObjectPlacementList:
    .4byte  FlyingBattleshipCameraWaveControllerPlacement
    .4byte  FlyingBattleshipRankedShooterPlacement_01
    .4byte  FlyingBattleshipRankedShooterPlacement_02
    .4byte  FlyingBattleshipRankedShooterPlacement_03
    .4byte  FlyingBattleshipRankedShooterPlacement_04
    .4byte  FlyingBattleshipBoardingEnemyPlacement
    .4byte  FlyingBattleshipRankedShooterPlacement_05
    .4byte  FlyingBattleshipRingHazardPlacement
    .4byte  FlyingBattleshipOrbitingShooterPlacement_01
    .4byte  FlyingBattleshipOrbitingShooterPlacement_02
    .4byte  ObjectPlacementListSentinel

/* Twelve-byte level-object placement records. */

FlyingBattleshipCameraWaveControllerPlacement:
    ObjectPlacement 0x10A0, 0x02A0, ObjectSelector_FlyingBattleshipCameraWaveController, FlyingBattleshipPlacementParameter_CameraWaveInitialPhase, 0xDFA0, 0xDFA0
FlyingBattleshipRankedShooterPlacement_01:
    ObjectPlacement 0x11E0, 0x02A0, ObjectSelector_FlyingBattleshipRankedShooter, FlyingBattleshipPlacementParameter_RankedShooterSceneYOffset, 0xCB00, 0xDE80
FlyingBattleshipRankedShooterPlacement_02:
    ObjectPlacement 0x1220, 0x02A0, ObjectSelector_FlyingBattleshipRankedShooter, FlyingBattleshipPlacementParameter_RankedShooterSceneYOffset, 0xCB00, 0xDE80
FlyingBattleshipRankedShooterPlacement_03:
    ObjectPlacement 0x1260, 0x02A0, ObjectSelector_FlyingBattleshipRankedShooter, FlyingBattleshipPlacementParameter_RankedShooterSceneYOffset, 0xCB00, 0xDE80
FlyingBattleshipRankedShooterPlacement_04:
    ObjectPlacement 0x12A0, 0x02A0, ObjectSelector_FlyingBattleshipRankedShooter, FlyingBattleshipPlacementParameter_RankedShooterSceneYOffset, 0xCB00, 0xDE80
FlyingBattleshipBoardingEnemyPlacement:
    ObjectPlacement 0x12E0, 0x02B8, ObjectSelector_FlyingBattleshipBoardingEnemy, FlyingBattleshipPlacementParameter_BoardingEnemyApproachEntry, 0xCB00, 0xDE80
FlyingBattleshipRankedShooterPlacement_05:
    ObjectPlacement 0x1320, 0x02A0, ObjectSelector_FlyingBattleshipRankedShooter, FlyingBattleshipPlacementParameter_RankedShooterSceneYOffset, 0xCB00, 0xDE80
FlyingBattleshipRingHazardPlacement:
    ObjectPlacement 0x1480, 0x02F8, ObjectSelector_FlyingBattleshipRingHazard, FlyingBattleshipPlacementParameter_RingHazardDefaultBounds, 0xCB00, 0xDE80
FlyingBattleshipOrbitingShooterPlacement_01:
    ObjectPlacement 0x14C0, 0x02E0, ObjectSelector_FlyingBattleshipOrbitingShooter, FlyingBattleshipPlacementParameter_OrbitingShooterDefaultAngleSeed, 0xCB00, 0xDE80
FlyingBattleshipOrbitingShooterPlacement_02:
    ObjectPlacement 0x1540, 0x02E0, ObjectSelector_FlyingBattleshipOrbitingShooter, FlyingBattleshipPlacementParameter_OrbitingShooterDefaultAngleSeed, 0xCB00, 0xDE80
PlacementBankEndPointer_04:
    .4byte  ObjectPlacementBankEndRecord /* layout copy; no rooted runtime list points here */

/* Pointers to 12-byte object-placement records. */

DicePalacePrimaryObjectPlacementList:
    .4byte  DicePalaceSpawnCycleControllerPlacement_01
    .4byte  ItemBugPlacement_07
    .4byte  DicePalacePrimaryShieldBarrierPlacement
    .4byte  DicePalaceSpawnCycleControllerPlacement_02
DicePalaceAlternateObjectPlacementList:
    .4byte  ItemBugPlacement_08
    .4byte  DicePalaceAlternateShieldBarrierPlacement
    .4byte  DicePalaceBoardControllerPlacement
    .4byte  ObjectPlacementListSentinel

/* Twelve-byte level-object placement records. */

DicePalaceSpawnCycleControllerPlacement_01:
    ObjectPlacement 0x0100, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_DicePalaceOpening, 0xA800, 0xA800
ItemBugPlacement_07:
    ObjectPlacement 0x0200, 0x0030, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
DicePalacePrimaryShieldBarrierPlacement:
    ObjectPlacement 0x0460, 0x0050, ObjectSelector_ShieldBarrierController, DicePalacePlacementParameter_ShieldBarrierPrimaryVariant, 0xC9E0, 0xC9E0
DicePalaceSpawnCycleControllerPlacement_02:
    ObjectPlacement 0x04D0, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_DicePalaceMidStage, 0xA800, 0xA800
ItemBugPlacement_08:
    ObjectPlacement 0x07F0, 0x00A0, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
DicePalaceAlternateShieldBarrierPlacement:
    ObjectPlacement 0x09C0, 0x0050, ObjectSelector_ShieldBarrierController, DicePalacePlacementParameter_ShieldBarrierAlternateVariant, 0xC9E0, 0xC9E0
DicePalaceBoardControllerPlacement:
    ObjectPlacement 0x0C40, 0x0040, ObjectSelector_DicePalaceBoardController, DicePalacePlacementParameter_BoardEncounterIndex, 0xC980, 0xC980
PlacementBankEndPointer_05:
    .4byte  ObjectPlacementBankEndRecord /* layout copy; no rooted runtime list points here */

/* Pointers to 12-byte object-placement records. */

Stage5ObjectPlacementList:
    .4byte  Stage5PinkyRoaderBannerTriggerPlacement
    .4byte  Stage5SpawnCycleControllerPlacement_01
    .4byte  Stage5RoadBarricadePlacement_01
    .4byte  ItemBugPlacement_09
    .4byte  Stage5RoadBarricadePlacement_02
    .4byte  Stage5RoadBarricadePlacement_03
    .4byte  Stage5RoadBarricadePlacement_04
    .4byte  Stage5ChildFormationLandingControllerPlacement_01
    .4byte  Stage5ChildFormationLandingControllerPlacement_02
    .4byte  Stage5ChildFormationLandingControllerPlacement_03
    .4byte  Stage5ChildFormationLandingControllerPlacement_04
    .4byte  Stage5RoadBarricadePlacement_05
    .4byte  Stage5ChildFormationLandingControllerPlacement_05
    .4byte  Stage5PinkyRoaderOrbitingCompanionPlacement_01
    .4byte  Stage5RoadBarricadePlacement_06
    /* Native pointer order: X=$0520 before X=$0490; not a sorting error. */
    .4byte  ItemBugPlacement_10
    .4byte  Stage5RoadBarricadePlacement_07
    .4byte  Stage5ChildFormationLandingControllerPlacement_06
    .4byte  Stage5ExplodingBarrelPlacement_01
    .4byte  Stage5SpawnCycleControllerPlacement_02
    .4byte  ItemBugPlacement_11
    .4byte  Stage5RoadBarricadePlacement_08
    .4byte  Stage5RoadBarricadePlacement_09
    .4byte  Stage5RoadBarricadePlacement_10
    .4byte  Stage5PinkyRoaderOrbitingCompanionPlacement_02
    .4byte  Stage5ChildFormationLandingControllerPlacement_07
    .4byte  Stage5ChildFormationLandingControllerPlacement_08
    .4byte  Stage5ChildFormationLandingControllerPlacement_09
    .4byte  Stage5ChildFormationLandingControllerPlacement_10
    .4byte  Stage5ChildFormationLandingControllerPlacement_11
    .4byte  Stage5ChildFormationLandingControllerPlacement_12
    .4byte  Stage5ChildFormationLandingControllerPlacement_13
    .4byte  Stage5ChildFormationLandingControllerPlacement_14
    .4byte  Stage5SpawnCycleControllerPlacement_03
    .4byte  ItemBugPlacement_12
    .4byte  Stage5ExplodingBarrelPlacement_02
    .4byte  Stage5ChildFormationLandingControllerPlacement_15
    .4byte  Stage5PinkyRoaderOrbitingCompanionPlacement_03
    .4byte  Stage5SpawnCycleControllerPlacement_04
    .4byte  Stage5ChildFormationLandingControllerPlacement_16
    .4byte  Stage5ArticulatedGiantSoldierFirstActivationPlacement
    .4byte  ItemBugPlacement_13
    .4byte  Stage5ExplodingBarrelPlacement_03
    .4byte  Stage5ArticulatedGiantSoldierSecondActivationPlacement
    .4byte  Stage5ExplodingBarrelPlacement_04
    .4byte  Stage5BarrelDisguiseSoldierPlacement
    .4byte  ItemBugPlacement_14
    .4byte  Stage5ArticulatedGiantSoldierRepeatActivationPlacement_01
    .4byte  Stage5ArticulatedGiantSoldierRepeatActivationPlacement_02
    .4byte  Stage5ArticulatedGiantSoldierRepeatActivationPlacement_03
    .4byte  Stage5ArticulatedGiantSoldierFinalActivationPlacement
    .4byte  Stage5SmashDaisakuEncounterInitializerPlacement
    .4byte  ObjectPlacementListSentinel

/* Twelve-byte level-object placement records. */

Stage5PinkyRoaderBannerTriggerPlacement:
    ObjectPlacement 0x00E0, 0x0000, ObjectSelector_PinkyRoaderBannerTrigger, 0x0000, 0xCB00, 0xDE80 /* Destroy Them All banner text offset */
Stage5SpawnCycleControllerPlacement_01:
    ObjectPlacement 0x0100, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_Stage5Opening, 0xA800, 0xA800
Stage5RoadBarricadePlacement_01:
    ObjectPlacement 0x0140, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
ItemBugPlacement_09:
    ObjectPlacement 0x0150, 0x005A, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
Stage5RoadBarricadePlacement_02:
    ObjectPlacement 0x0160, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5RoadBarricadePlacement_03:
    ObjectPlacement 0x0180, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5RoadBarricadePlacement_04:
    ObjectPlacement 0x0200, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5ChildFormationLandingControllerPlacement_01:
    ObjectPlacement 0x02E0, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnlyWithDefeatDrop, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_02:
    ObjectPlacement 0x0300, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnly, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_03:
    ObjectPlacement 0x0387, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_OneChild, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_04:
    ObjectPlacement 0x03A7, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnly, 0xCB00, 0xDE80
Stage5RoadBarricadePlacement_05:
    ObjectPlacement 0x0440, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5ChildFormationLandingControllerPlacement_05:
    ObjectPlacement 0x0464, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnly, 0xCB00, 0xDE80
Stage5PinkyRoaderOrbitingCompanionPlacement_01:
    ObjectPlacement 0x04C0, 0x0000, ObjectSelector_PinkyRoaderOrbitingCompanion, 0x0000, 0xCA40, 0xCAA0 /* selector-private parameter */
Stage5RoadBarricadePlacement_06:
    ObjectPlacement 0x0520, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
ItemBugPlacement_10:
    ObjectPlacement 0x0490, 0x0160, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag+ItemBug_HealthPickupFlag, 0xC800, 0xC980
Stage5RoadBarricadePlacement_07:
    ObjectPlacement 0x0580, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5ChildFormationLandingControllerPlacement_06:
    ObjectPlacement 0x0648, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_ThreeChildren, 0xCB00, 0xDE80
Stage5ExplodingBarrelPlacement_01:
    ObjectPlacement 0x0800, 0x00BC, ObjectSelector_Stage5ExplodingBarrel, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5SpawnCycleControllerPlacement_02:
    ObjectPlacement 0x08A0, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_Stage5MiddleA, 0xA800, 0xA800
ItemBugPlacement_11:
    ObjectPlacement 0x0980, 0x0070, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
Stage5RoadBarricadePlacement_08:
    ObjectPlacement 0x09C0, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5RoadBarricadePlacement_09:
    ObjectPlacement 0x0A00, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5RoadBarricadePlacement_10:
    ObjectPlacement 0x0A40, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5PinkyRoaderOrbitingCompanionPlacement_02:
    ObjectPlacement 0x0AC0, 0x0000, ObjectSelector_PinkyRoaderOrbitingCompanion, 0x0000, 0xCA40, 0xCAA0 /* selector-private parameter */
Stage5ChildFormationLandingControllerPlacement_07:
    ObjectPlacement 0x0B00, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_OneChild, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_08:
    ObjectPlacement 0x0B20, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_OneChildWithDefeatDrop, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_09:
    ObjectPlacement 0x0BA0, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnlyAllFlags, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_10:
    ObjectPlacement 0x0BD0, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnly, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_11:
    ObjectPlacement 0x0C00, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnlyAllFlags, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_12:
    ObjectPlacement 0x0C30, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnlyAllFlags, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_13:
    ObjectPlacement 0x0C60, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnly, 0xCB00, 0xDE80
Stage5ChildFormationLandingControllerPlacement_14:
    ObjectPlacement 0x0C90, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_LeaderOnly, 0xCB00, 0xDE80
Stage5SpawnCycleControllerPlacement_03:
    ObjectPlacement 0x0CE0, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_Stage5MiddleB, 0xA800, 0xA800
ItemBugPlacement_12:
    ObjectPlacement 0x0D00, 0x00A0, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
/* No confirmed placement list references this retained record. */
UnreferencedStage5RoadBarricadePlacement:
    ObjectPlacement 0x0D20, 0x00BC, ObjectSelector_Stage5RoadBarricade, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5ExplodingBarrelPlacement_02:
    ObjectPlacement 0x0D40, 0x00BC, ObjectSelector_Stage5ExplodingBarrel, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5ChildFormationLandingControllerPlacement_15:
    ObjectPlacement 0x0FC0, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_ShiftedSixChildren, 0xCB00, 0xDE80
Stage5PinkyRoaderOrbitingCompanionPlacement_03:
    ObjectPlacement 0x1100, 0x0000, ObjectSelector_PinkyRoaderOrbitingCompanion, 0x0000, 0xCA40, 0xCAA0 /* selector-private parameter */
Stage5SpawnCycleControllerPlacement_04:
    ObjectPlacement 0x1160, 0x0000, ObjectSelector_PlacementSpawnCycleController, PlacementSpawnCycleProfile_Stage5Late, 0xA800, 0xA800
Stage5ChildFormationLandingControllerPlacement_16:
    ObjectPlacement 0x11A0, 0x00C4, ObjectSelector_ChildFormationLandingController, ChildFormationLandingProfile_TwoChildren, 0xCB00, 0xDE80
Stage5ArticulatedGiantSoldierFirstActivationPlacement:
    ObjectPlacement 0x1200, 0x0000, ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, Stage5ArticulatedGiantSoldier_Command_FirstEncounter, 0xC9E0, 0xC9E0
ItemBugPlacement_13:
    ObjectPlacement 0x1280, 0x0050, ObjectSelector_ItemBug, ItemBug_KeepConfiguredXFlag, 0xC800, 0xC980
Stage5ExplodingBarrelPlacement_03:
    ObjectPlacement 0x13C0, 0x00BC, ObjectSelector_Stage5ExplodingBarrel, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5ArticulatedGiantSoldierSecondActivationPlacement:
    ObjectPlacement 0x1480, 0x0000, ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, Stage5ArticulatedGiantSoldier_Command_SecondEncounter, 0xC9E0, 0xC9E0
Stage5ExplodingBarrelPlacement_04:
    ObjectPlacement 0x14C0, 0x00BC, ObjectSelector_Stage5ExplodingBarrel, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
Stage5BarrelDisguiseSoldierPlacement:
    ObjectPlacement 0x1540, 0x00BC, ObjectSelector_Stage5BarrelDisguiseSoldier, 0x0000, 0xCB00, 0xDE80 /* unused placement parameter */
ItemBugPlacement_14:
    ObjectPlacement 0x15E0, 0x00A4, ObjectSelector_ItemBug, ItemBug_HealthPickupFlag, 0xC800, 0xC980
Stage5ArticulatedGiantSoldierRepeatActivationPlacement_01:
    ObjectPlacement 0x16A0, 0x0000, ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, Stage5ArticulatedGiantSoldier_Command_RepeatEncounter, 0xC9E0, 0xC9E0
Stage5ArticulatedGiantSoldierRepeatActivationPlacement_02:
    ObjectPlacement 0x1720, 0x0000, ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, Stage5ArticulatedGiantSoldier_Command_RepeatEncounter, 0xC9E0, 0xC9E0
Stage5ArticulatedGiantSoldierRepeatActivationPlacement_03:
    ObjectPlacement 0x17A0, 0x0000, ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, Stage5ArticulatedGiantSoldier_Command_RepeatEncounter, 0xC9E0, 0xC9E0
Stage5ArticulatedGiantSoldierFinalActivationPlacement:
    ObjectPlacement 0x1840, 0x0000, ObjectSelector_Stage5ArticulatedGiantSoldierActivationTrigger, Stage5ArticulatedGiantSoldier_Command_FinalEncounter, 0xC9E0, 0xC9E0
Stage5SmashDaisakuEncounterInitializerPlacement:
    ObjectPlacement 0x1882, 0x0000, ObjectSelector_SmashDaisakuEncounterInitializer, 0x0000, 0xCB00, 0xDE80 /* selector-private parameter */
PlacementBankEndPointer_06:
    .4byte  ObjectPlacementBankEndRecord /* layout copy; no rooted runtime list points here */

/* Pointers to 12-byte object-placement records. */

/* Address-stable sentinel-only copy used by late-game direct consumers. */
LateGameEmptyObjectPlacementList:
    .4byte  ObjectPlacementListSentinel

/* Physical record spans include the two retained, unreferenced declarations. */
    .if (PlacementBankEndPointer_02-AncientRuinsBannerImpactEffectPlacement_01) != 29*PlacementRecordSize
        .error "Ancient Ruins placement record span changed"
    .endif
    .if (PlacementBankEndPointer_04-FlyingBattleshipCameraWaveControllerPlacement) != 10*PlacementRecordSize
        .error "Flying Battleship placement record span changed"
    .endif
    .if (PlacementBankEndPointer_05-DicePalaceSpawnCycleControllerPlacement_01) != 7*PlacementRecordSize
        .error "Dice Palace placement record span changed"
    .endif
    .if (PlacementBankEndPointer_06-Stage5PinkyRoaderBannerTriggerPlacement) != 53*PlacementRecordSize
        .error "Stage 5 placement record span changed"
    .endif
