/* MODULE OWNERSHIP */
/* @module scene_camera_and_map_setup $008DEE $008F86 */
/* @region m68k_code scene_camera_and_map_setup $008DEE $008F86 */
/* END MODULE OWNERSHIP */
/*
 * Shared active-player positioning, scene-camera initialization, and fixed
 * RAM transfer helpers.
 *
 * Player and camera values are 16.16. The fixed copy services at the end have
 * no identified callers; they copy resource windows without decoding them.
 */

    .section .rom.scene_camera_and_map_setup,"ax",@progbits

    .global SceneCamera_GetActivePlayerCenter
    .global ActivePlayerRecords_SetIntegerPosition
    .global SceneCamera_ClampStepToFour
    .global SceneCamera_InitializeCoordinateQuartet

    .include "../gnu/game_ram.inc"

/*
 * @input D0.l fallback X register retained if neither low mask bit is set
 * @input D1.l fallback Y register retained in that same no-player domain
 * @input ActivePlayerMask.b; fixed player positions and motion
 * @output D0.w next-frame integer X, or retained fallback
 * @output D1.w next-frame integer Y, or retained fallback
 * @trash D0 D1
 * @preserve D2-D7 A0-A6
 * @note Only mask $03 takes the two-player path; otherwise bit 0 wins over
 *       bit 1. Two-player sums wrap at 32 bits before signed halving, so the
 *       average interpretation requires a nonoverflowing total. Upper words
 *       contain the sums' fractions after SWAP. No RAM writes. Two-player
 *       CCR comes from ASR.W Y; single-player NZ from the whole SWAP Y long;
 *       no-player Z is set by BTST. These flags are not a validity result.
 */
SceneCamera_GetActivePlayerCenter:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  SceneCamera_GetSinglePlayerCenter
    move.l  Player1ScreenX.w, d0
    add.l  Player1MotionX.w, d0
    add.l  Player2ScreenX.w, d0
    add.l  Player2MotionX.w, d0
    swap  d0
    asr.w  #0x1, d0
    move.l  Player1ScreenY.w, d1
    add.l  Player1MotionY.w, d1
    add.l  Player2ScreenY.w, d1
    add.l  Player2MotionY.w, d1
    swap  d1
    asr.w  #0x1, d1
    rts
SceneCamera_GetSinglePlayerCenter:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  SceneCamera_GetPlayer2Center
    move.l  Player1ScreenX.w, d0
    add.l  Player1MotionX.w, d0
    swap  d0
    move.l  Player1ScreenY.w, d1
    add.l  Player1MotionY.w, d1
    swap  d1
    rts
SceneCamera_GetPlayer2Center:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  SceneCamera_GetCenterDone
    move.l  Player2ScreenX.w, d0
    add.l  Player2MotionX.w, d0
    swap  d0
    move.l  Player2ScreenY.w, d1
    add.l  Player2MotionY.w, d1
    swap  d1
SceneCamera_GetCenterDone:
    rts

/*
 * @input D0.w integer X; ActivePlayerMask.b with the same selection rule
 * @input D1.w integer Y
 * @output D0.w input X-16 on mask $03; otherwise unchanged
 * @preserve D1-D7 A0-A6
 * @effect Mask $03 writes P1 X+16, P2 X-16 and both Y integer words;
 *         otherwise writes only the selected player's X/Y. No queue/ports.
 * @note Retains fractions and motion; no-player path writes nothing. D0 upper
 *       word and D1 survive. Selected-path NZ from MOVE.W Y, V/C clear;
 *       no-player Z from BTST. X survives except for two-player X arithmetic.
 */
ActivePlayerRecords_SetIntegerPosition:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  ActivePlayerRecords_SetSinglePosition
    addi.w  #0x10, d0
    move.w  d0, Player1ScreenX.w
    subi.w  #0x20, d0
    move.w  d0, Player2ScreenX.w
    move.w  d1, Player1ScreenY.w
    move.w  d1, Player2ScreenY.w
    rts
ActivePlayerRecords_SetSinglePosition:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_SetPlayer2Position
    move.w  d0, Player1ScreenX.w
    move.w  d1, Player1ScreenY.w
    rts
ActivePlayerRecords_SetPlayer2Position:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.opt  ActivePlayerRecords_PositionDone
    move.w  d0, Player2ScreenX.w
    move.w  d1, Player2ScreenY.w
ActivePlayerRecords_PositionDone:
    rts

/*
 * @input D0.w signed X step; RuntimeControlFlags.b
 * @input D1.w signed Y step
 * @output D0.w clamped to [-4,+4], or unchanged if the gate byte is negative
 * @output D1.w clamped to [-4,+4], or unchanged under the same gate
 * @preserve D2-D7 A0-A6
 * @note Upper words and X preserved; no RAM writes. Other CCR comes from
 *       the last TST/CMP/MOVE, not a changed/bypassed predicate.
 */
SceneCamera_ClampStepToFour:
    tst.b  RuntimeControlFlags.w
    bmi.opt  SceneCamera_ClampStepDone
    cmpi.w  #0x4, d0
    ble.opt  SceneCamera_ClampStepD0Minimum
    move.w  #0x4, d0
SceneCamera_ClampStepD0Minimum:
    cmpi.w  #0xFFFC, d0
    bge.opt  SceneCamera_ClampStepD1Maximum
    move.w  #0xFFFC, d0
SceneCamera_ClampStepD1Maximum:
    cmpi.w  #0x4, d1
    ble.opt  SceneCamera_ClampStepD1Minimum
    move.w  #0x4, d1
SceneCamera_ClampStepD1Minimum:
    cmpi.w  #0xFFFC, d1
    bge.opt  SceneCamera_ClampStepDone
    move.w  #0xFFFC, d1
SceneCamera_ClampStepDone:
    rts

/*
 * @input D0.w Plane A integer X
 * @input D1.w Plane A integer Y
 * @input D2.w Plane B integer X
 * @input D3.w Plane B integer Y
 * @output D0.l input X word << 16
 * @output D1.l input Y word << 16
 * @output D2.l input Plane B X word << 16
 * @output D3.l input Plane B Y word << 16
 * @preserve D4-D7 A0-A6
 * @effect Writes all four coordinate longs in both MapCamera and SceneCamera;
 *         no queue or hardware write.
 * @note Fractions become zero. Velocities and collision origins are untouched.
 *       Other GP registers and X survive; NZ from final Plane B Y long, V/C=0.
 */
SceneCamera_InitializeCoordinateQuartet:
    swap  d0
    swap  d1
    swap  d2
    swap  d3
    clr.w  d0
    clr.w  d1
    clr.w  d2
    clr.w  d3
    move.l  d0, MapCamera_PlaneA_X.w
    move.l  d1, MapCamera_PlaneA_Y.w
    move.l  d2, MapCamera_PlaneB_X.w
    move.l  d3, MapCamera_PlaneB_Y.w
    move.l  d0, SceneCamera_PlaneA_X.w
    move.l  d1, SceneCamera_PlaneA_Y.w
    move.l  d2, SceneCamera_PlaneB_X.w
    move.l  d3, SceneCamera_PlaneB_Y.w
    rts

/* Fixed forward longword copies; no known roots and no overlap handling.
 * @input A0 even readable source for the complete named byte count
 * @output A0 and A1 advanced by that count
 * @output D0.w=$FFFF (upper word retained)
 * @trash D0 A0 A1
 * @preserve D1-D7 A2-A6
 * @note NZ from last copied long, V/C=0, X preserved; no queue/VDP effects.
 *       Each destination is an exclusive resource window, not a decoded size.
 */
SceneData_Copy8192ToMetatileDefinitions:
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a1
    move.w  #0x7FF, d0
SceneData_Copy8192ToMetatileDefinitionsLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, SceneData_Copy8192ToMetatileDefinitionsLoop
    rts

SceneData_Copy4096ToBackgroundMetatileDefinitions:
    lea.l  SceneMap_BackgroundMetatileDefinitions.l, a1
    move.w  #0x3FF, d0
SceneData_Copy4096ToBackgroundMetatileDefinitionsLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, SceneData_Copy4096ToBackgroundMetatileDefinitionsLoop
    rts

SceneData_Copy2048ToMetatileScreens:
    lea.l  SceneMap_ForegroundChunks.l, a1
    move.w  #0x1FF, d0
SceneData_Copy2048ToMetatileScreensLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, SceneData_Copy2048ToMetatileScreensLoop
    rts

SceneData_Copy2048ToAlternateMetatileScreens:
    lea.l  SceneMap_BackgroundChunks.l, a1
    move.w  #0x1FF, d0
SceneData_Copy2048ToAlternateMetatileScreensLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, SceneData_Copy2048ToAlternateMetatileScreensLoop
    rts

SceneData_Copy1024ToScreenMap:
    lea.l  SceneMap_ForegroundScreenLayout.l, a1
    move.w  #0xFF, d0
SceneData_Copy1024ToScreenMapLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, SceneData_Copy1024ToScreenMapLoop
    rts

SceneData_Copy1024ToAlternateScreenMap:
    lea.l  SceneMap_BackgroundScreenLayout.l, a1
    move.w  #0xFF, d0
SceneData_Copy1024ToAlternateScreenMapLoop:
    move.l  (a0)+, (a1)+
    dbra  d0, SceneData_Copy1024ToAlternateScreenMapLoop
    rts
