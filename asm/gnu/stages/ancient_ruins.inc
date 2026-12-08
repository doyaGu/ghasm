/* Ancient Ruins scene-script phases, camera gates, and stage-local handshakes. */

    .ifndef GUNSTAR_GNU_STAGES_ANCIENT_RUINS_INC
    .set GUNSTAR_GNU_STAGES_ANCIENT_RUINS_INC,1

    .equ AncientRuins_PrimaryPhase_Opening, 0x00
    .equ AncientRuins_PrimaryPhase_AlternateEntry, 0x30
    .equ AncientRuins_SecondaryPhase_Opening, 0x00
    .equ AncientRuins_SecondaryPhase_AlternateEntry, 0x08

    /* 16.16 Plane-A camera positions. */
    .equ AncientRuins_CameraX_FirstEventGate, 0x05B00000
    .equ AncientRuins_CameraX_SecondEventGate, 0x06F00000
    .equ AncientRuins_CameraX_ThirdEventGate, 0x0B000000
    .equ AncientRuins_CameraX_TileRefreshGate, 0x0CE00000
    .equ AncientRuins_CameraX_OpposedMotionEnd, 0x0FC00000
    .equ AncientRuins_CameraX_WarpGate, 0x11000000
    .equ AncientRuins_CameraX_WarpDestination, 0x14000000
    .equ AncientRuins_CameraX_FinalEventGate, 0x1D800000
    .equ AncientRuins_CameraX_StageClearGate, 0x1EC00000

    .equ AncientRuins_CameraY_UpperBoundary, 0x03980000
    .equ AncientRuins_CameraY_LowerBoundary, 0x03200000
    .equ AncientRuins_CameraY_WarpDestination, 0x02000000
    .equ AncientRuins_CameraY_EncounterBoundary, 0x03E00000
    .equ AncientRuins_CameraY_WaveSignalGate, 0x05000000
    .equ AncientRuins_CameraY_FinalHeight, 0x07000000

    /* A980 is reused by other stages; this view is valid only on this route. */
    .equ AncientRuins_WaveCompletionSignal, AuxiliaryObjectRecord+0x180

    /* WORD table offsets shared by village placements and their consumers.
     * WideHouse uses vitality as a countdown; other houses have damage stages. */
    .equ AncientRuinsHouseVariant_FirstHouse, 0x0000
    .equ AncientRuinsHouseVariant_WideHouse, 0x0002
    .equ AncientRuinsHouseVariant_ThirdHouse, 0x0004
    .equ AncientRuinsHouseVariant_FourthHouse, 0x0006
    .equ AncientRuinsAssaultVariant_RightAttack, 0x0000
    .equ AncientRuinsAssaultVariant_LeftAttack, 0x0002
    .equ AncientRuinsAssaultVariant_Guard, 0x0004
    .equ AncientRuinsAssaultVariant_HouseBurning, 0x0006

    .endif
