/*
 * PlacementSpawnCycleController route profiles.
 *
 * The placement parameter is both a route-profile selector for the normal
 * wave loop and, when SceneEventFlags bit 7 is set, an index into the scene
 * transition maps.  Keep these values centralized: the same $0040 profile is
 * installed dynamically after WallReboundSpinDefeat, while the other profiles
 * enter through the stage placement lists.
 */

    .ifndef GUNSTAR_GNU_PLACEMENT_SPAWN_CYCLE_PARAMETERS_INC
    .set GUNSTAR_GNU_PLACEMENT_SPAWN_CYCLE_PARAMETERS_INC,1

    .equ PlacementSpawnCycleProfile_AncientRuinsOpening, 0x0000
    .equ PlacementSpawnCycleProfile_AncientRuinsMidStage, 0x0010
    .equ PlacementSpawnCycleProfile_DicePalaceOpening, 0x0020
    .equ PlacementSpawnCycleProfile_DicePalaceMidStage, 0x0030
    .equ PlacementSpawnCycleProfile_PostWallReboundDefeat, 0x0040
    .equ PlacementSpawnCycleProfile_Stage5Opening, 0x0050
    .equ PlacementSpawnCycleProfile_Stage5MiddleA, 0x0060
    .equ PlacementSpawnCycleProfile_Stage5MiddleB, 0x0070
    .equ PlacementSpawnCycleProfile_Stage5Late, 0x0080

    .endif
