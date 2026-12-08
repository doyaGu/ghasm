/* SEGA startup state and its horizontal tile-stretch/raster presentation.
 * State and frame values are byte offsets into native word/long tables.
 * These RAM views are live only while the SEGA scene owns the shared workspace.
 */
    .ifndef GUNSTAR_GNU_GAME_SEGA_LOGO_INC
    .set GUNSTAR_GNU_GAME_SEGA_LOGO_INC,1

    .equ SegaLogoPhase_Setup, 0x00
    .equ SegaLogoPhase_GenerateTiles, 0x04
    .equ SegaLogoPhase_EnableRaster, 0x08
    .equ SegaLogoPhase_Animate, 0x0C
    .equ SegaLogoEffectPhase_Reveal, 0x00
    .equ SegaLogoEffectPhase_Hold, 0x04
    .equ SegaLogoEffectPhase_Contract, 0x08
    .equ SegaLogoEffectPhase_Repeat, 0x0C
    .equ SegaLogoEffectPhase_Finish, 0x10
    .equ SegaLogoEffectPhase_Idle, 0x14

    .equ SEGALogoTileWorkBuffer, WorkRamStart
    .equ SEGALogoPlaneLayoutBuffer, SceneWorkspace8000+0x1000
    .equ SEGALogoScrollLayoutBase, SceneWorkspace8000+0x1600
    .equ SEGALogoScanlineCenter, SceneWorkspace8000+0x1700
    .equ SEGALogo_VScrollWorkBuffer_FirstEntry, VScrollDefaultBuffer+0x2
    .equ SEGALogo_HoldRepeatCountdown, SceneWorkspace8000+0x40
    .equ SEGALogo_GeneratedFrameLimit, 0x1A
    .equ SEGALogo_FinalFrame, 0x1C
    .equ SEGALogo_ContractFrame, 0x06
    .equ SEGALogo_HoldTicks, 0x78
    .equ SEGALogo_InitialCountdown, 0xC0
    .equ SEGALogo_SkipCountdown, 0x40
    .equ SEGALogo_TileUploadLastLongword, 0x1400
    .equ SEGALogo_TileUploadBytes, 4*(SEGALogo_TileUploadLastLongword+1)
    .equ SEGALogo_PlaneRowStride, 0x50
    .equ SEGALogo_ClearPlaneLastLongword, 0x50
    .equ SEGALogo_TileRowBytes, 0x04
    .equ SEGALogo_PackedByteCursorStep, 0x01

    .endif
