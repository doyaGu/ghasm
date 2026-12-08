/* Underground Mine views of reused scene scratch and phase offsets. */
    .ifndef GUNSTAR_GNU_STAGES_UNDERGROUND_MINE_INC
    .set GUNSTAR_GNU_STAGES_UNDERGROUND_MINE_INC,1

    /* Early corridor: zero=wait, nonzero=encounter acknowledgement. During
     * Seven Force: byte offset 0/2/4/6 into the current direction's route table.
     * Scheduler publishes 2; boss intro publishes 6; next-form rows publish
     * Tiger=0, Crab/Blaster=4, Tails/Eagle=2, Urchin=6. Low-byte bit 1
     * selects the next horizontal/vertical form pool. Never a global phase. */
    .equ UndergroundMine_RouteModeOffset, -0x5680
    .equ UndergroundMine_RouteModeLowByte, -0x567F
    .equ UndergroundMine_RouteModeTiger, 0
    .equ UndergroundMine_RouteModeTailsOrEagle, 2
    .equ UndergroundMine_RouteModeCrabOrBlaster, 4
    .equ UndergroundMine_RouteModeUrchin, 6
    /* Cleared at the two scroll-mode entries; no maintained-source reader. */
    .equ UndergroundMine_ScrollEntryResetWord, -0x567E
    /* Scene-local WORD at 8080, but BTST/BSET address its HIGH byte.
     * High-byte bit 0 repeatedly forces Soldier defeat; bit 1 drives exit.
     * Other scenes reuse this storage with unrelated meanings. */
    .equ UndergroundMine_SoldierWaveFlags, -0x7F80
    .equ UndergroundMine_ForceSoldierDefeatBit, 0
    .equ UndergroundMine_SoldierBoundaryExitBit, 1
    /* Shared appearance services OR these scene-owned flags into tile words. */
    .equ UndergroundMine_AppearanceTileAttributes, -0x7F76

    .equ UndergroundMine_PhaseStep, 4
    .equ UndergroundMine_PrimaryPhase_Opening, 0x00
    .equ UndergroundMine_PrimaryPhase_RightBoundary, 0x4C
    .equ UndergroundMine_PrimaryPhase_LeftBoundary, 0x50
    .equ UndergroundMine_PrimaryPhase_DownBoundary, 0x54
    .equ UndergroundMine_PrimaryPhase_UpBoundary, 0x58
    .equ UndergroundMine_PrimaryPhase_UpThenRight, 0x5C
    .equ UndergroundMine_PrimaryPhase_RightDispatch, 0x60
    .equ UndergroundMine_PrimaryPhase_RightThenDown, 0x64
    .equ UndergroundMine_PrimaryPhase_DownDispatch, 0x68
    .equ UndergroundMine_PrimaryPhase_DownThenLeft, 0x6C
    .equ UndergroundMine_PrimaryPhase_LeftDispatch, 0x70
    .equ UndergroundMine_PrimaryPhase_LeftThenUp, 0x74
    .equ UndergroundMine_PrimaryPhase_UpDispatch, 0x78
    .equ UndergroundMine_PrimaryPhase_UpThenLeft, 0x7C
    .equ UndergroundMine_PrimaryPhase_FinalLeftDispatch, 0x80
    .equ UndergroundMine_PrimaryPhase_LeftThenDown, 0x84
    .equ UndergroundMine_PrimaryPhase_FinalDownDispatch, 0x88
    .equ UndergroundMine_PrimaryPhase_DownThenRight, 0x8C
    .equ UndergroundMine_PrimaryPhase_FinalRightDispatch, 0x90
    .equ UndergroundMine_PrimaryPhase_RightThenUp, 0x94
    .equ UndergroundMine_PrimaryPhase_FinalUpDispatch, 0x98
    .equ UndergroundMine_PrimaryPhase_Complete, 0x9C
    .equ UndergroundMine_SecondaryPhase_Opening, 0
    .equ UndergroundMine_SecondaryPhase_Parallax, 8

    .equ UndergroundMine_ScrollWrapMask, 0x1FF
    .equ UndergroundMine_ScrollWrapPixels, 0x200
    /* Line 1 colors 1..4 cycle; color 7 is changed at corridor entry/exit
     * in both current and target palettes. These are colors, not HUD fields. */
    .equ UndergroundMine_CycleColor1, CurrentPaletteBuffer+0x22
    .equ UndergroundMine_CycleColor2, CurrentPaletteBuffer+0x24
    .equ UndergroundMine_CycleColor3, CurrentPaletteBuffer+0x26
    .equ UndergroundMine_CycleColor4, CurrentPaletteBuffer+0x28
    .equ UndergroundMine_CorridorCurrentColor7, CurrentPaletteBuffer+0x2E
    .equ UndergroundMine_CorridorTargetColor7, TargetPaletteBuffer+0x2E
    .equ UndergroundMine_PlaneATileScrollRows, HScrollDefaultBuffer
    .equ UndergroundMine_PlaneAColumnScrollWords, VScrollDefaultBuffer

    .endif
