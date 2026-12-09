/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module player_icon_mappings $0E21B4 $0E21E4 */
/* @region structured_data player_icon_default_mapping $0E21B4 $0E21CC */
/* @region structured_data player_icon_alternate_mapping $0E21CC $0E21E4 */
/* END MODULE OWNERSHIP */

/*
 * Shared word-timed player-icon mappings used by Player Select cursors and
 * Dice Palace board markers.
 *
 * Each stream alternates two single-piece frames for 14 ticks and loops to
 * its FIRST timing row. Tile offsets 0..20 use the shared 51-tile $0F2FC2
 * sheet: Player Select installs base $400 after upload to $8000; Dice Palace
 * markers install base $35B after upload to $6B60 (P2 retains palette $2000).
 * Both profiles use word-timed packed rendering with a zero initial timer.
 * Equal physical poses remain separate storage; edits affect only that pose.
 */

    .section .rom.player_icon_mappings,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global PlayerIcon_DefaultAnimation
    .global PlayerIcon_AlternateAnimation

PlayerIcon_DefaultAnimation:
    SpriteWordFrame PlayerIcon_Default_Frame0, 14
    SpriteWordFrame PlayerIcon_Default_Frame1, 14
    SpriteWordLoop PlayerIcon_DefaultAnimation
PlayerIcon_Default_Frame0:
    PackedSpritePiece 0xC000, 0x0600, -16, -8
PlayerIcon_Default_Frame1:
    PackedSpritePiece 0xC006, 0x0A00, -16, -12

PlayerIcon_AlternateAnimation:
    SpriteWordFrame PlayerIcon_Alternate_Frame0, 14
    SpriteWordFrame PlayerIcon_Alternate_Frame1, 14
    SpriteWordLoop PlayerIcon_AlternateAnimation
PlayerIcon_Alternate_Frame0:
    PackedSpritePiece 0xC006, 0x0A00, -16, -12
PlayerIcon_Alternate_Frame1:
    PackedSpritePiece 0xC00F, 0x0600, -16, -8
