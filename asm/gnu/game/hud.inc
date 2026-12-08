/* Window shadow and reserved sprite prefix shared by HUD setup/helpers.
 * VRAM row stride is 64 words in H40; the RAM shadow packs only 40 columns.
 * A4 addresses row 1, not the start of the three-row half. */
    .ifndef GUNSTAR_GNU_GAME_HUD_INC
    .set GUNSTAR_GNU_GAME_HUD_INC,1

    .equ HudWindow_Columns, 40
    .equ HudWindow_HalfColumns, 20
    .equ HudWindow_Rows, 3
    .equ HudWindow_RowBytes, HudWindow_Columns*2
    .equ HudWindow_BlankAttributes, 0xE7EB
    .equ HudSat_ReservedEntries, 6
    .equ HudTiles_Player1Vram, 0xB800
    .equ HudTiles_Player2Vram, 0xBC00
    .equ HudPalette_Line2, 0x4000
    .equ HudPalette_Line3, 0x6000
    .equ HudPalette_ClearMask, 0x9FFF
    .equ HudRefresh_PaletteBit, 2
    .equ HudRefresh_VitalityBit, HudRefresh_PaletteBit
    .equ HudRefresh_PortraitBit, 0
    .equ HudRefresh_ScoreBit, 1
    .equ HudRefresh_PromptBit, 5
    .equ HudRefresh_RemoveBit, 6
    .equ HudRefresh_DirtyBit, 7
    .equ HudRefresh_Dirty, 1<<HudRefresh_DirtyBit
    .equ HudRefresh_DirtyPortrait, HudRefresh_Dirty|(1<<HudRefresh_PortraitBit)
    .equ HudRefresh_All, HudRefresh_Dirty|(1<<HudRefresh_PortraitBit)|(1<<HudRefresh_ScoreBit)|(1<<HudRefresh_VitalityBit)
    .equ HudWindow_Player1Row1, PlayerHudWindowShadow+HudWindow_RowBytes
    .equ HudWindow_Player2Row1, HudWindow_Player1Row1+HudWindow_HalfColumns*2

    /* Word byte-offsets into each player's four-longword lifecycle table.
     * Marker zero enters once; any nonzero marker bypasses initialization.
     * Portrait cache keys only normal/damaged state, not character choice. */
    .equ PlayerHud_PhaseInactive, 0x0000
    .equ PlayerHud_PhasePlayerSelection, 0x0004
    .equ PlayerHud_PhaseWeaponSelection, 0x0008
    .equ PlayerHud_PhaseActiveStatus, 0x000C
    .equ PlayerHud_EntryInitialized, 0x0004
    .equ HudPortrait_CacheNormal, 0x0004
    .equ HudPortrait_CacheDamaged, 0x0008
    .equ HudPortrait_Player1Vram, 0xFB40
    .equ HudPortrait_Player2Vram, 0xFCA0

    /* Native tile-attribute rows, not a byte-encoded script. Letters use the
     * alphabet at $B800/$BC00 from shared_tiles.png. Blank/numeral attributes
     * reference the shared-font bank, not either player's uploaded tile block.
     * P2 letters move by $20 tiles, but its numeral 2 is adjacent to 1 in the
     * shared-font bank. Spaces stay $E7EB in both rows. No implicit terminator. */
    .set HudGlyphOrdinal, 0
    .irp glyph,A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z
        .equ HudGlyph_\glyph, HudGlyphOrdinal
        .set HudGlyphOrdinal, HudGlyphOrdinal+1
    .endr
    .macro HudWindowText letter_base,text
        .irpc glyph,"\text"
            .ifc \glyph,
                .2byte HudWindow_BlankAttributes
            .else
                .ifc \glyph,1
                    .2byte 0xE7EE
                .else
                    .ifc \glyph,2
                        .2byte 0xE7EF
                    .else
                        .2byte \letter_base+HudGlyph_\glyph
                    .endif
                .endif
            .endif
        .endr
    .endm

    .endif
