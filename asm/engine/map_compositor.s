/* MODULE OWNERSHIP */
/* @module map_compositor $0098AC $009974 */
/* @region m68k_code map_compositor_expand_visible_area $0098AC $009974 */
/* END MODULE OWNERSHIP */
/*
 * Shared Plane A map compositor.
 *
 * Expand a 16x16-metatile window through screen indices, 8x8 chunks and
 * 4x4 tile-word definitions into the 64x64 foreground RAM ring. Resource
 * counts belong to each scene's command stream, not this shared service.
 */

    .section .rom.map_compositor,"ax",@progbits

    .global MapCompositor_ExpandVisibleArea

    .include "../gnu/game_ram.inc"

    .equ MapCompositor_MetatilePixels, 32
    .equ MapCompositor_WindowMetatiles, 16

/*
 * @input MapCamera_PlaneA_X/Y integer words; all selected resource indices valid
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Rebuilds the complete 8192-byte foreground ring only;
 *         no VDP or queue publication and no camera/resource writes.
 * @note Start at floor32(camera-$80) on both axes. Screen coordinates wrap
 *       modulo 32x32; output coordinates modulo 512x512. D0/D1/D4-D7 retain
 *       upper words; D2/D3 end at $0000FFFF. CCR is final Y-step arithmetic,
 *       not success. A5 is scratch even for callers using a player record.
 */
MapCompositor_ExpandVisibleArea:
    lea.l  SceneMap_ForegroundScreenLayout.l, a0
    lea.l  SceneMap_ForegroundChunks.l, a1
    lea.l  SceneMap_ForegroundMetatileDefinitions.l, a2
    lea.l  SceneMap_ForegroundExpandedTileMap.l, a3
    move.w  MapCamera_PlaneA_Y.w, d1
    subi.w  #0x80, d1
    moveq  #MapCompositor_WindowMetatiles-1, d3
MapCompositor_RowLoop:
    move.w  MapCamera_PlaneA_X.w, d0
    subi.w  #0x80, d0
    moveq  #MapCompositor_WindowMetatiles-1, d2
MapCompositor_MetatileLoop:
/*
 * D4 = ((Y / 256) * 32) + (X / 256), wrapped to 32x32 screens.
 */
    move.w  d1, d4
    lsr.w  #0x3, d4
    andi.w  #0x3E0, d4
    move.w  d0, d6
    lsr.w  #0x8, d6
    andi.w  #0x1F, d6
    add.w  d6, d4
MapCompositor_ReadScreenCell:
    clr.w  d7
    move.b  (a0, d4.w), d7
    lsl.w  #0x6, d7
/*
 * D5 = screen_index * 64 + (Y / 32 % 8) * 8 + (X / 32 % 8).
 */
    move.w  d1, d5
    lsr.w  #0x2, d5
    andi.w  #0x38, d5
    move.w  d0, d6
    lsr.w  #0x5, d6
    andi.w  #0x7, d6
    add.w  d6, d5
    add.w  d7, d5
    move.w  d1, d7
    lsl.w  #0x4, d7
    andi.w  #0x1E00, d7
    move.w  d0, d6
    lsr.w  #0x2, d6
    andi.w  #0x78, d6
    add.w  d6, d7
    lea.l  (a3, d7.w), a5
MapCompositor_CopyMetatile:
    clr.w  d7
    move.b  (a1, d5.w), d7
    lsl.w  #0x5, d7
    lea.l  (a2, d7.w), a4
/*
 * Copy one 4x4 metatile into four ring rows. After its first row, A5 has
 * advanced by MetatileRowBytes; subsequent rows retain the ring's stride.
 */
    move.l  (a4)+, (a5)+
    move.l  (a4)+, (a5)+
    move.l  (a4)+, SceneMap_TileRowBytes-SceneMap_MetatileRowBytes(a5)
    move.l  (a4)+, SceneMap_TileRowBytes-SceneMap_MetatileRowBytes+SceneMap_TilePairBytes(a5)
    move.l  (a4)+, 2*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes(a5)
    move.l  (a4)+, 2*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes+SceneMap_TilePairBytes(a5)
    move.l  (a4)+, 3*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes(a5)
    move.l  (a4)+, 3*SceneMap_TileRowBytes-SceneMap_MetatileRowBytes+SceneMap_TilePairBytes(a5)
    dbra  d2, MapCompositor_NextMetatileColumn
    bra.opt  MapCompositor_NextMetatileRow
MapCompositor_NextMetatileColumn:
    addi.w  #MapCompositor_MetatilePixels, d0
    addq.w  #0x1, d5
    move.w  d5, d7
    andi.w  #0x7, d7
    bne.s  MapCompositor_CopyMetatile
    addq.w  #0x1, d4
    move.w  d4, d7
    andi.w  #0x1F, d7
    bne.s  MapCompositor_ReadScreenCell
    /* A coarse X wrap must not carry into the next screen-map Y row. */
    tst.w  d2
    bra.w  MapCompositor_MetatileLoop
MapCompositor_NextMetatileRow:
    addi.w  #MapCompositor_MetatilePixels, d1
    dbra  d3, MapCompositor_RowLoop
    rts
