/* Treasure startup scene; these views expire at the next scene reset.
 * Cartesian input: count-minus-one.w, then signed X/Y/Z words (6 bytes).
 * Polar input: negative mode.w, count-minus-one.w, then angle/radius/Z words.
 * Projected output: depth/X/Y/flags words (8 bytes), then an 8-byte zero tail.
 */
    .ifndef GUNSTAR_GNU_GAME_TREASURE_LOGO_INC
    .set GUNSTAR_GNU_GAME_TREASURE_LOGO_INC,1

    .equ TreasureLogoPhase_Setup, 0x00
    .equ TreasureLogoPhase_InitializeWork, 0x02
    .equ TreasureLogoPhase_Expand, 0x04
    .equ TreasureLogoPhase_Rotate, 0x06
    .equ TreasureLogoPhase_Finalize, 0x08
    .equ TreasureLogoPhase_Contract, 0x0A
    .equ TreasureLogoPhase_Hold, 0x0C

    .equ TreasureLogo_AngleXY, SceneWorkspace8000+0x1200
    .equ TreasureLogo_AngleYZ, SceneWorkspace8000+0x1202
/* The two projection longs overlap; DepthBias is BiasY's low word. */
    .equ TreasureLogo_ProjectionBiasX, SceneWorkspace8000+0x1206
    .equ TreasureLogo_ProjectionBiasY, SceneWorkspace8000+0x1208
    .equ TreasureLogo_DepthBias, SceneWorkspace8000+0x120A
/* GeometrySource: vertices in expand/rotate; polygon stream in contract. */
    .equ TreasureLogo_GeometrySource, SceneWorkspace8000+0x120C
    .equ TreasureLogo_ActivePolygonStream, SceneWorkspace8000+0x1210
    .equ TreasureLogo_HoldCounter, SceneWorkspace8000+0x121A
    .equ TreasureLogo_FoldAngle, SceneWorkspace8000+0x121C
    .equ TreasureLogo_InterpolationWeight, SceneWorkspace8000+0x121E
    .equ TreasureLogo_ProjectedCount, SceneWorkspace8000+0x1400
    .equ TreasureLogo_ProjectedVertices, SceneWorkspace8000+0x1402
/* SecondaryWork: counted 6-byte vertices, then uncounted 8-byte snapshots. */
    .equ TreasureLogo_SecondaryWork, SceneWorkspace8000+0x1600
    .equ TreasureLogo_FoldVertex8Y, TreasureLogo_SecondaryWork+2+8*6+2
    .equ TreasureLogo_FoldVertex8Z, TreasureLogo_SecondaryWork+2+8*6+4
    .equ TreasureLogo_FoldVertex9Y, TreasureLogo_SecondaryWork+2+9*6+2
    .equ TreasureLogo_FoldVertex9Z, TreasureLogo_SecondaryWork+2+9*6+4
    .equ TreasureLogo_SineTable, WorkRamStart+0x3000
    .equ TreasureLogo_RAMRenderer, WorkRamStart+0x2000
    .equ TreasureLogo_TilePixels, WorkRamStart
    .equ TreasureLogo_PlaneBuffer, SceneWorkspace8000
    .equ TreasureLogo_RightShiftPatterns, SceneWorkspace8000+0xE00
    .equ TreasureLogo_LeftShiftPatterns, SceneWorkspace8000+0xE58
    .equ TreasureLogo_LeftPatternCenter, SceneWorkspace8000+0xE84
    .equ TreasureLogo_InitialPatternCursor, SceneWorkspace8000+0xE24
    .equ TreasureLogo_EdgeTileIndices, SceneWorkspace8000+0xF00
    .equ TreasureLogo_NextTileIndex, SceneWorkspace8000+0x1000
/* Setup uses FillPatternSeed.l; rendering uses primary/alternate packed bytes.
 * Uniform fill c uses $cc. The selected byte is duplicated into both positions.
 */
    .equ TreasureLogo_FillPatternSeed, SceneWorkspace8000+0x1002
    .equ TreasureLogo_PrimaryFill, SceneWorkspace8000+0x1002
    .equ TreasureLogo_AlternateFill, SceneWorkspace8000+0x1003
    .equ TreasureLogo_LeftEdge, SceneWorkspace8000+0x1100
    .equ TreasureLogo_RightEdge, SceneWorkspace8000+0x1110
    .equ TreasureLogo_PlaneRowCursor, SceneWorkspace8000+0x1120
    .equ TreasureLogo_MinEdgeCursor, SceneWorkspace8000+0x1122
    .equ TreasureLogo_MaxEdgeCursor, SceneWorkspace8000+0x1124
    .equ TreasureLogo_UniformFillNibble, SceneWorkspace8000+0x1126
    .equ TreasureLogo_NextTileCursor, SceneWorkspace8000+0x112A

/* Two 10-byte edge states, spaced 16 bytes apart; all fields are words. */
    .equ TreasureLogoEdge_ColumnCursor, 0x00
    .equ TreasureLogoEdge_PatternCursor, 0x02
    .equ TreasureLogoEdge_VertexCursor, 0x04
    .equ TreasureLogoEdge_ColumnStep, 0x06
    .equ TreasureLogoEdge_ShiftPatternBase, 0x08
    .equ TreasureLogo_VertexBytes, 6
    .equ TreasureLogo_ScreenRecordBytes, 8
    .equ TreasureLogo_PaletteCycleCount, 11
    .equ TreasureLogo_InterpolationOne, 0x4000
    .equ TreasureLogo_PlaneBytes, 0xE00
    .equ TreasureLogo_PlaneRowBytes, 0x80
    .equ TreasureLogo_FirstDynamicTile, 0x10
    .equ TreasureLogo_MinEdgeSentinel, 0x8F80
    .equ TreasureLogo_HoldLimit, 0x80
    .equ TreasureLogo_EmitMoveOpcode, 0x2CC2
    .equ TreasureLogo_EmitAndOpcode, 0xC59E

    .endif
