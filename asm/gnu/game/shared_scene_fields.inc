/* Shared scripted-player display and formation-anchor record views.
 * Attract, story, stage transitions and ending own their scene clocks;
 * these role/phase constants are byte offsets into the shared dispatch tables.
 */
    .ifndef GUNSTAR_GNU_GAME_SHARED_SCENE_FIELDS_INC
    .set GUNSTAR_GNU_GAME_SHARED_SCENE_FIELDS_INC,1

    /* Extended player storage; the renderer owns the cache beyond +$60. */
    .equ scriptedDisplayRole, 0x48
    .equ scriptedDisplayRoleCache, 0x4A
    .equ scriptedDisplayTimer, 0x4C
    .equ ScriptedDisplayRole_AttractHover, 0x00
    .equ ScriptedDisplayRole_AttractDescent, 0x04
    .equ ScriptedDisplayRole_AttractPoses, 0x08
    .equ ScriptedDisplayRole_TransitionApproach, 0x0C
    .equ ScriptedDisplayRole_StoryDrop, 0x10
    .equ ScriptedDisplayRole_TrackedAction, 0x14
    .equ ScriptedDisplayRole_WaitCompletion, 0x18
    .equ ScriptedDisplayRole_EventDeparture, 0x1C

    /* Base-pool anchor; coordinates feed C980, not Plane A/B camera RAM. */
    .equ sceneAnchorRole, 0x48
    .equ sceneAnchorRoleCache, 0x4A
    .equ sceneAnchorTurnTimer, 0x4C
    .equ sceneAnchorBobCounter, 0x4E
    .equ SceneAnchorRole_AttractHover, 0x00
    .equ SceneAnchorRole_AttractDescent, 0x04
    .equ SceneAnchorRole_AttractStatic, 0x08
    .equ SceneAnchorRole_Ending, 0x0C
    .equ SceneAnchorEndingPhase_Initialize, 0x00
    .equ SceneAnchorEndingPhase_WaitForPhase20, 0x04
    .equ SceneAnchorEndingPhase_MoveUntilPhase24, 0x08
    .equ SceneAnchorEndingPhase_RotateUntilPhase28, 0x0C
    .equ SceneAnchorEndingPhase_AccelerateReturn, 0x10
    .equ SceneAnchorEndingPhase_MaintainOrb, 0x14

    .endif
