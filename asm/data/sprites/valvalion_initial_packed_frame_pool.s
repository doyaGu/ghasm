/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module valvalion_initial_packed_frame_pool $0E07DC $0E0806 */
/* @region structured_data valvalion_initial_packed_frame_pool $0E07DC $0E0806 */
/* END MODULE OWNERSHIP */

/*
 * Direct packed frame pool containing Valvalion's initial head mapping.
 * Each independent piece declares attributes/final.w, size/link.w, signed Y/X.b;
 * bit 15 of attributes ends the frame. There is no timing wrapper here.
 *
 * Valvalion_InitializeTrailFormationPhase installs the 4x3 initial frame with
 * direct mode $CC00 and tile base $300; its encounter uploads 107 tiles there.
 * The six other starts remain private: no consumer or attribute seed is known.
 * Valvalion's body followers use inline single-sprite fields, not this pool.
 */

    .section .rom.valvalion_initial_packed_frame_pool,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global Valvalion_HeadInitialMappingFrame

PackedSpriteFrame_ValvalionInitPacked_01:
    PackedSpritePiece 0x8000, 0x0000, -4, -4

PackedSpriteFrame_ValvalionInitPacked_02:
    PackedSpritePiece 0x8000, 0x0500, -8, -8

PackedSpriteFrame_ValvalionInitPacked_03:
    PackedSpritePiece 0x8000, 0x0A00, -12, -12

PackedSpriteFrame_ValvalionInitPacked_04:
    PackedSpritePiece 0x8000, 0x0F00, -16, -16

Valvalion_HeadInitialMappingFrame:
    PackedSpritePiece 0x8000, 0x0E00, -16, -12

PackedSpriteFrame_ValvalionInitPacked_05:
    PackedSpritePiece 0x8000, 0x0100, -4, -8

PackedSpriteFrame_ValvalionInitPacked_06:
    PackedSpritePiece 0x8000, 0x0400, -8, -4
