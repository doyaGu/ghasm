/* Byte offsets into the shared banner/caption dispatch table. */
    .ifndef GUNSTAR_GNU_BANNER_MODES_INC
    .set GUNSTAR_GNU_BANNER_MODES_INC,1

    .equ BannerMode_Idle, 0x00
    .equ BannerMode_HoldThenClear, 0x04
    .equ BannerMode_BeginMessage, 0x08
    .equ BannerMode_RevealGlyph, 0x0C
    .equ BannerMode_BossBarBegin, 0x10
    .equ BannerMode_BossBarHold, 0x14
    .equ BannerMode_BossBarDraw, 0x18
    .equ BannerMode_HoldFlashing, 0x1C
    .equ BannerMode_BossBarWaitForTarget, 0x20
    .equ BannerMode_BossBarDrawUntilDefeated, 0x24
    .equ BannerMode_ShowUntilTimeout, 0x28
    .equ BannerMode_StageClearBegin, 0x2C
    .equ BannerMode_StageClearRadial, 0x30
    .equ BannerMode_WarningBegin, 0x34
    .equ BannerMode_WarningFlash, 0x38
    .equ BannerMode_BonusBegin, 0x3C
    .equ BannerMode_BonusDisplay, 0x40
    .equ BannerMode_BonusTransferToScore, 0x44
    .equ BannerMode_BonusClear, 0x48
    .equ BannerMode_DicePalaceBegin, 0x4C
    .equ BannerMode_DicePalaceHold, 0x50
    .equ BannerMode_DicePalaceReveal, 0x54
    .equ BannerMode_LabelAt188E8Begin, 0x58
    .equ BannerMode_LabelAt188E8Draw, 0x5C
    .equ BannerMode_LabelAt114A0Begin, 0x60
    .equ BannerMode_LabelAt114A0Draw, 0x64

    .endif
