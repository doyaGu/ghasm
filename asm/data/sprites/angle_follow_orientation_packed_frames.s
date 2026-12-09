/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module angle_follow_orientation_packed_frames $0E0A20 $0E0AE0 */
/* @region structured_data angle_follow_orientation_packed_frames $0E0A20 $0E0AE0 */
/* END MODULE OWNERSHIP */

/*
 * Shared direct packed orientation frames for selector-$0028 angle-follow
 * records. Four eight-pose groups are selected through six pointer tables:
 * A forward/reverse, B reverse, C reverse and D forward/reverse. Lettered
 * groups identify authored pose sets, not characters or compass directions.
 * The Ending starfield route is one observed consumer, not exclusive ownership.
 *
 * All 32 public entries are independent six-byte, one-piece frames; no word
 * timing stream is present. The updater chooses (phase >> 3) & $1C and applies
 * record/camera orientation flips before publishing the frame pointer.
 * Each piece holds relative attributes/final.w, size/link.w and signed Y/X.b.
 * Bit 15 terminates every frame. Preserve B7/C1's separate equal storage.
 *
 * Setup610 seeds attributes $8000 (tile base zero) and direct mode $C080.
 * The 122-tile $0FAD16 sheet at VRAM $6000 supplies relative tiles $300..$369.
 * Other callers own their attribute seed, palette, orientation and residency;
 * geometry coverage alone does not establish every scene or visual identity.
 */

    .section .rom.angle_follow_orientation_packed_frames,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global AngleFollowOrientationA_Frame0
    .global AngleFollowOrientationA_Frame1
    .global AngleFollowOrientationA_Frame2
    .global AngleFollowOrientationA_Frame3
    .global AngleFollowOrientationA_Frame4
    .global AngleFollowOrientationA_Frame5
    .global AngleFollowOrientationA_Frame6
    .global AngleFollowOrientationA_Frame7
    .global AngleFollowOrientationB_Frame0
    .global AngleFollowOrientationB_Frame1
    .global AngleFollowOrientationB_Frame2
    .global AngleFollowOrientationB_Frame3
    .global AngleFollowOrientationB_Frame4
    .global AngleFollowOrientationB_Frame5
    .global AngleFollowOrientationB_Frame6
    .global AngleFollowOrientationB_Frame7
    .global AngleFollowOrientationC_Frame0
    .global AngleFollowOrientationC_Frame1
    .global AngleFollowOrientationC_Frame2
    .global AngleFollowOrientationC_Frame3
    .global AngleFollowOrientationC_Frame4
    .global AngleFollowOrientationC_Frame5
    .global AngleFollowOrientationC_Frame6
    .global AngleFollowOrientationC_Frame7
    .global AngleFollowOrientationD_Frame0
    .global AngleFollowOrientationD_Frame1
    .global AngleFollowOrientationD_Frame2
    .global AngleFollowOrientationD_Frame3
    .global AngleFollowOrientationD_Frame4
    .global AngleFollowOrientationD_Frame5
    .global AngleFollowOrientationD_Frame6
    .global AngleFollowOrientationD_Frame7

AngleFollowOrientationA_Frame0:
    PackedSpritePiece 0xEB00, 0x0100, -5, -4

AngleFollowOrientationA_Frame1:
    PackedSpritePiece 0xEB02, 0x0100, -4, -4

AngleFollowOrientationA_Frame2:
    PackedSpritePiece 0xEB04, 0x0500, -6, -8

AngleFollowOrientationA_Frame3:
    PackedSpritePiece 0xEB08, 0x0500, -7, -4

AngleFollowOrientationA_Frame4:
    PackedSpritePiece 0xEB0C, 0x0400, -4, -4

AngleFollowOrientationA_Frame5:
    PackedSpritePiece 0xEB0E, 0x0400, -4, -4

AngleFollowOrientationA_Frame6:
    PackedSpritePiece 0xEB10, 0x0500, -12, -4

AngleFollowOrientationA_Frame7:
    PackedSpritePiece 0xEB14, 0x0500, -10, -7

AngleFollowOrientationB_Frame0:
    PackedSpritePiece 0xEB1E, 0x0000, -4, -4

AngleFollowOrientationB_Frame1:
    PackedSpritePiece 0xEB1F, 0x0000, -4, -4

AngleFollowOrientationB_Frame2:
    PackedSpritePiece 0xEB20, 0x0000, -4, -4

AngleFollowOrientationB_Frame3:
    PackedSpritePiece 0xEB21, 0x0000, -4, -4

AngleFollowOrientationB_Frame4:
    PackedSpritePiece 0xEB22, 0x0000, -4, -4

AngleFollowOrientationB_Frame5:
    PackedSpritePiece 0xEB23, 0x0000, -4, -4

AngleFollowOrientationB_Frame6:
    PackedSpritePiece 0xEB24, 0x0000, -4, -4

AngleFollowOrientationB_Frame7:
    PackedSpritePiece 0xEB25, 0x0000, -4, -4

AngleFollowOrientationC_Frame0:
    PackedSpritePiece 0xEB26, 0x0000, -4, -4

AngleFollowOrientationC_Frame1:
    PackedSpritePiece 0xEB25, 0x0000, -4, -4

AngleFollowOrientationC_Frame2:
    PackedSpritePiece 0xEB28, 0x0000, -4, -4

AngleFollowOrientationC_Frame3:
    PackedSpritePiece 0xEB29, 0x0000, -4, -4

AngleFollowOrientationC_Frame4:
    PackedSpritePiece 0xEB2A, 0x0000, -4, -4

AngleFollowOrientationC_Frame5:
    PackedSpritePiece 0xEB2B, 0x0000, -4, -4

AngleFollowOrientationC_Frame6:
    PackedSpritePiece 0xEB2C, 0x0000, -4, -4

AngleFollowOrientationC_Frame7:
    PackedSpritePiece 0xEB2D, 0x0000, -4, -4

AngleFollowOrientationD_Frame0:
    PackedSpritePiece 0xEB2E, 0x0900, -7, -16

AngleFollowOrientationD_Frame1:
    PackedSpritePiece 0xEB34, 0x0900, -8, -16

AngleFollowOrientationD_Frame2:
    PackedSpritePiece 0xEB3A, 0x0A00, -9, -16

AngleFollowOrientationD_Frame3:
    PackedSpritePiece 0xEB43, 0x0A00, -9, -16

AngleFollowOrientationD_Frame4:
    PackedSpritePiece 0xEB4C, 0x0600, -8, -8

AngleFollowOrientationD_Frame5:
    PackedSpritePiece 0xEB52, 0x0600, -8, -7

AngleFollowOrientationD_Frame6:
    PackedSpritePiece 0xEB58, 0x0A00, -9, -17

AngleFollowOrientationD_Frame7:
    PackedSpritePiece 0xEB61, 0x0A00, -8, -14
