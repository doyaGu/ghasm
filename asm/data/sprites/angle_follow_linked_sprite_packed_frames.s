/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module angle_follow_linked_sprite_packed_frames $0E142C $0E15BE */
/* @region structured_data angle_follow_linked_sprite_packed_frames $0E142C $0E15BE */
/* END MODULE OWNERSHIP */

/*
 * Shared direct packed poses for angle-follow tables, paired orbit/body effects
 * and Seven Force linked formation records. Seven authored eight-pose groups
 * are A..G; G's pose 4 also serves the formation controller/follower anchor.
 * Group/pose names describe selection, not a mechanical part or compass heading.
 *
 * There are 59 independent frames: 51 single-piece and eight two-piece poses.
 * The nine angle-follow tables select 56 starts (A/G forward and reverse,
 * B/D/E/F reverse, C forward). SharedLinkedOrbitBody_StaticFrame is installed
 * by both paired orbit and descending body; the batch default is separate.
 * PackedSpriteFrame_AngleFollowLinkedPacked_01 has no source-closed pointer; keep it private.
 * No word-timing rows are present. Preserve bit 15 only on each final piece.
 *
 * Under Seven Force's supplied tile base $200, all 67 pieces form one unbroken
 * $200..$3C3 tile run. Editable Set A/Set B uploads at VRAM $4000/$6000 supply
 * 256+196 tiles, including both pieces of the formation anchor.
 * Other angle-follow seeds (including $300/$8000) have separate residency;
 * the default's transient installation does not prove scene-wide artwork use.
 */

    .section .rom.angle_follow_linked_sprite_packed_frames,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global SharedLinkedOrbitBody_StaticFrame
    .global AngleFollowRecordBatch_DefaultPackedMappingFrame
    .global LinkedFormation_SharedAnchorMappingFrame
    .global AngleFollowLinkedOrientationA_Frame0
    .global AngleFollowLinkedOrientationA_Frame1
    .global AngleFollowLinkedOrientationA_Frame2
    .global AngleFollowLinkedOrientationA_Frame3
    .global AngleFollowLinkedOrientationA_Frame4
    .global AngleFollowLinkedOrientationA_Frame5
    .global AngleFollowLinkedOrientationA_Frame6
    .global AngleFollowLinkedOrientationA_Frame7
    .global AngleFollowLinkedOrientationB_Frame0
    .global AngleFollowLinkedOrientationB_Frame1
    .global AngleFollowLinkedOrientationB_Frame2
    .global AngleFollowLinkedOrientationB_Frame3
    .global AngleFollowLinkedOrientationB_Frame4
    .global AngleFollowLinkedOrientationB_Frame5
    .global AngleFollowLinkedOrientationB_Frame6
    .global AngleFollowLinkedOrientationB_Frame7
    .global AngleFollowLinkedOrientationC_Frame0
    .global AngleFollowLinkedOrientationC_Frame1
    .global AngleFollowLinkedOrientationC_Frame2
    .global AngleFollowLinkedOrientationC_Frame3
    .global AngleFollowLinkedOrientationC_Frame4
    .global AngleFollowLinkedOrientationC_Frame5
    .global AngleFollowLinkedOrientationC_Frame6
    .global AngleFollowLinkedOrientationC_Frame7
    .global AngleFollowLinkedOrientationD_Frame0
    .global AngleFollowLinkedOrientationD_Frame1
    .global AngleFollowLinkedOrientationD_Frame2
    .global AngleFollowLinkedOrientationD_Frame3
    .global AngleFollowLinkedOrientationD_Frame4
    .global AngleFollowLinkedOrientationD_Frame5
    .global AngleFollowLinkedOrientationD_Frame6
    .global AngleFollowLinkedOrientationD_Frame7
    .global AngleFollowLinkedOrientationE_Frame0
    .global AngleFollowLinkedOrientationE_Frame1
    .global AngleFollowLinkedOrientationE_Frame2
    .global AngleFollowLinkedOrientationE_Frame3
    .global AngleFollowLinkedOrientationE_Frame4
    .global AngleFollowLinkedOrientationE_Frame5
    .global AngleFollowLinkedOrientationE_Frame6
    .global AngleFollowLinkedOrientationE_Frame7
    .global AngleFollowLinkedOrientationF_Frame0
    .global AngleFollowLinkedOrientationF_Frame1
    .global AngleFollowLinkedOrientationF_Frame2
    .global AngleFollowLinkedOrientationF_Frame3
    .global AngleFollowLinkedOrientationF_Frame4
    .global AngleFollowLinkedOrientationF_Frame5
    .global AngleFollowLinkedOrientationF_Frame6
    .global AngleFollowLinkedOrientationF_Frame7
    .global AngleFollowLinkedOrientationG_Frame0
    .global AngleFollowLinkedOrientationG_Frame1
    .global AngleFollowLinkedOrientationG_Frame2
    .global AngleFollowLinkedOrientationG_Frame3
    .global AngleFollowLinkedOrientationG_Frame5
    .global AngleFollowLinkedOrientationG_Frame6
    .global AngleFollowLinkedOrientationG_Frame7

AngleFollowLinkedOrientationA_Frame0:
    PackedSpritePiece 0xE800, 0x0700, -17, -7

AngleFollowLinkedOrientationA_Frame1:
    PackedSpritePiece 0xE808, 0x0B00, -16, -16

AngleFollowLinkedOrientationA_Frame2:
    PackedSpritePiece 0xE814, 0x0B00, -15, -13

AngleFollowLinkedOrientationA_Frame3:
    PackedSpritePiece 0xE820, 0x0F00, -20, -14

AngleFollowLinkedOrientationA_Frame4:
    PackedSpritePiece 0xE830, 0x0D00, -10, -15

AngleFollowLinkedOrientationA_Frame5:
    PackedSpritePiece 0xE838, 0x0E00, -8, -15

AngleFollowLinkedOrientationA_Frame6:
    PackedSpritePiece 0xE844, 0x0E00, -12, -16

AngleFollowLinkedOrientationA_Frame7:
    PackedSpritePiece 0xE850, 0x0F00, -17, -19

SharedLinkedOrbitBody_StaticFrame:
    PackedSpritePiece 0xE860, 0x0F00, -16, -16

AngleFollowRecordBatch_DefaultPackedMappingFrame:
    PackedSpritePiece 0xE870, 0x0500, -8, -6

PackedSpriteFrame_AngleFollowLinkedPacked_01:
    PackedSpritePiece 0xE874, 0x0500, -9, -7

AngleFollowLinkedOrientationB_Frame0:
    PackedSpritePiece 0xE878, 0x0500, -8, -8

AngleFollowLinkedOrientationB_Frame1:
    PackedSpritePiece 0xE87C, 0x0500, -9, -8

AngleFollowLinkedOrientationB_Frame2:
    PackedSpritePiece 0xE880, 0x0500, -8, -8

AngleFollowLinkedOrientationB_Frame3:
    PackedSpritePiece 0xE884, 0x0500, -9, -9

AngleFollowLinkedOrientationB_Frame4:
    PackedSpritePiece 0xE888, 0x0500, -8, -8

AngleFollowLinkedOrientationB_Frame5:
    PackedSpritePiece 0xE88C, 0x0500, -8, -8

AngleFollowLinkedOrientationB_Frame6:
    PackedSpritePiece 0xE890, 0x0500, -8, -8

AngleFollowLinkedOrientationB_Frame7:
    PackedSpritePiece 0xE894, 0x0500, -8, -8

AngleFollowLinkedOrientationC_Frame0:
    PackedSpritePiece 0xE898, 0x0500, -8, -8

AngleFollowLinkedOrientationC_Frame1:
    PackedSpritePiece 0xE89C, 0x0500, -8, -8

AngleFollowLinkedOrientationC_Frame2:
    PackedSpritePiece 0xE8A0, 0x0500, -8, -7

AngleFollowLinkedOrientationC_Frame3:
    PackedSpritePiece 0xE8A4, 0x0500, -7, -8

AngleFollowLinkedOrientationC_Frame4:
    PackedSpritePiece 0xE8A8, 0x0500, -8, -7

AngleFollowLinkedOrientationC_Frame5:
    PackedSpritePiece 0xE8AC, 0x0500, -8, -7

AngleFollowLinkedOrientationC_Frame6:
    PackedSpritePiece 0xE8B0, 0x0500, -9, -7

AngleFollowLinkedOrientationC_Frame7:
    PackedSpritePiece 0xE8B4, 0x0500, -8, -6

AngleFollowLinkedOrientationD_Frame0:
    PackedSpritePiece 0xE8B8, 0x0500, -8, -7

AngleFollowLinkedOrientationD_Frame1:
    PackedSpritePiece 0xE8BC, 0x0500, -8, -7

AngleFollowLinkedOrientationD_Frame2:
    PackedSpritePiece 0xE8C0, 0x0500, -8, -6

AngleFollowLinkedOrientationD_Frame3:
    PackedSpritePiece 0xE8C4, 0x0500, -7, -6

AngleFollowLinkedOrientationD_Frame4:
    PackedSpritePiece 0xE8C8, 0x0500, -8, -7

AngleFollowLinkedOrientationD_Frame5:
    PackedSpritePiece 0xE8CC, 0x0500, -8, -7

AngleFollowLinkedOrientationD_Frame6:
    PackedSpritePiece 0xE8D0, 0x0500, -10, -7

AngleFollowLinkedOrientationD_Frame7:
    PackedSpritePiece 0xE8D4, 0x0500, -10, -6

AngleFollowLinkedOrientationE_Frame0:
    PackedSpritePiece 0xE8D8, 0x0500, -8, -9

AngleFollowLinkedOrientationE_Frame1:
    PackedSpritePiece 0xE8DC, 0x0500, -9, -8

AngleFollowLinkedOrientationE_Frame2:
    PackedSpritePiece 0xE8E0, 0x0500, -9, -8

AngleFollowLinkedOrientationE_Frame3:
    PackedSpritePiece 0xE8E4, 0x0500, -8, -8

AngleFollowLinkedOrientationE_Frame4:
    PackedSpritePiece 0xE8E8, 0x0500, -7, -8

AngleFollowLinkedOrientationE_Frame5:
    PackedSpritePiece 0xE8EC, 0x0500, -8, -8

AngleFollowLinkedOrientationE_Frame6:
    PackedSpritePiece 0xE8F0, 0x0500, -8, -8

AngleFollowLinkedOrientationE_Frame7:
    PackedSpritePiece 0xE8F4, 0x0500, -8, -6

AngleFollowLinkedOrientationF_Frame0:
    PackedSpritePiece 0xE8F8, 0x0500, -8, -10

AngleFollowLinkedOrientationF_Frame1:
    PackedSpritePiece 0xE8FC, 0x0500, -9, -9

AngleFollowLinkedOrientationF_Frame2:
    PackedSpritePiece 0xE900, 0x0500, -8, -8

AngleFollowLinkedOrientationF_Frame3:
    PackedSpritePiece 0xE904, 0x0500, -7, -9

AngleFollowLinkedOrientationF_Frame4:
    PackedSpritePiece 0xE908, 0x0500, -6, -7

AngleFollowLinkedOrientationF_Frame5:
    PackedSpritePiece 0xE90C, 0x0500, -7, -7

AngleFollowLinkedOrientationF_Frame6:
    PackedSpritePiece 0xE910, 0x0500, -7, -7

AngleFollowLinkedOrientationF_Frame7:
    PackedSpritePiece 0xE914, 0x0500, -7, -5

AngleFollowLinkedOrientationG_Frame0:
    PackedSpritePiece 0x6918, 0x0F00, -15, -12
    PackedSpritePiece 0xE928, 0x0100, -15, -20

AngleFollowLinkedOrientationG_Frame1:
    PackedSpritePiece 0x692A, 0x0F00, -18, -15
    PackedSpritePiece 0xE93A, 0x0500, -7, -31

AngleFollowLinkedOrientationG_Frame2:
    PackedSpritePiece 0x693E, 0x0F00, -20, -15
    PackedSpritePiece 0xE94E, 0x0E00, -10, -23

AngleFollowLinkedOrientationG_Frame3:
    PackedSpritePiece 0x695A, 0x0F00, -19, -14
    PackedSpritePiece 0xE96A, 0x0500, 2, -19

LinkedFormation_SharedAnchorMappingFrame:
    PackedSpritePiece 0x696E, 0x0F00, -19, -12
    PackedSpritePiece 0xE97E, 0x0400, 13, -12

AngleFollowLinkedOrientationG_Frame5:
    PackedSpritePiece 0x6980, 0x0F00, -17, -16
    PackedSpritePiece 0xE990, 0x0500, 11, -7

AngleFollowLinkedOrientationG_Frame6:
    PackedSpritePiece 0x6994, 0x0F00, -18, -17
    PackedSpritePiece 0xE9A4, 0x0B00, -10, -7

AngleFollowLinkedOrientationG_Frame7:
    PackedSpritePiece 0x69B0, 0x0F00, -18, -17
    PackedSpritePiece 0xE9C0, 0x0500, 3, 4
