/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module valvalion_and_pinky_roader_packed_frames $0E15BE $0E1666 */
/* @region structured_data valvalion_head_facing_frames $0E15BE $0E1606 */
/* @region structured_data valvalion_pinky_direct_frames $0E1606 $0E1636 */
/* @region structured_data pinky_roader_approach_frames $0E1636 $0E1648 */
/* @region structured_data pinky_roader_packed_sprite_frames $0E1648 $0E1666 */
/* END MODULE OWNERSHIP */

/*
 * Direct packed frames for Valvalion's eight head facings and Pinky Roader's
 * approach/attack records. Each piece holds attributes/final.w, size/link.w
 * and signed Y/X.b; bit 15 ends a frame. No timing wrapper is present.
 *
 * Valvalion selects facing slots, not compass directions, at tile base $300.
 * Pinky's approach record and attack anchor use base $6BD and caller-owned
 * flips; its arms use base $330. In normal screen coordinates, Y < $140 selects
 * the upper-screen frame, Y >= $140 the lower-screen frame used at initialization.
 * Eight private one-piece frames retain address names without a proven selector.
 */

    .section .rom.valvalion_and_pinky_roader_packed_frames,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global Valvalion_HeadFacing4Frame
    .global Valvalion_HeadFacing5Frame
    .global Valvalion_HeadFacing6Frame
    .global Valvalion_HeadFacing7Frame
    .global Valvalion_HeadFacing0Frame
    .global Valvalion_HeadFacing1Frame
    .global Valvalion_HeadFacing2Frame
    .global Valvalion_HeadFacing3Frame
    .global PinkyRoaderApproachController_DefaultPackedFrame
    .global PinkyRoaderApproachController_BurstPackedFrame
    .global PinkyRoaderApproachController_LatePhasePackedFrame
    .global PinkyRoader_TrailAnchorAttackFrame
    .global PinkyRoader_ArmLowerScreenMappingFrame
    .global PinkyRoader_ArmUpperScreenMappingFrame

/* Base $300; the encounter's 107 tiles cover through $36A.
 * Keep physical order 4..7,0..3; the caller's table supplies slot order. */
Valvalion_HeadFacing4Frame:
    PackedSpritePiece 0x284C, 0x0B00, -20, -12
    PackedSpritePiece 0xA858, 0x0800, 12, -12
Valvalion_HeadFacing5Frame:
    PackedSpritePiece 0xA83C, 0x0F00, -14, -18
Valvalion_HeadFacing6Frame:
    PackedSpritePiece 0x282D, 0x0E00, -12, -12
    PackedSpritePiece 0xA839, 0x0200, -12, -20
Valvalion_HeadFacing7Frame:
    PackedSpritePiece 0xA85B, 0x0F00, -14, -14
Valvalion_HeadFacing0Frame:
    PackedSpritePiece 0x384C, 0x0B00, -12, -12
    PackedSpritePiece 0xB858, 0x0800, -20, -12
Valvalion_HeadFacing1Frame:
    PackedSpritePiece 0xA05B, 0x0F00, -14, -18
Valvalion_HeadFacing2Frame:
    PackedSpritePiece 0x202D, 0x0E00, -12, -20
    PackedSpritePiece 0xA039, 0x0200, -12, 12
Valvalion_HeadFacing3Frame:
    PackedSpritePiece 0xA03C, 0x0F00, -14, -14

/* Unrooted private frames: layout is known, scene and tile base are not. */
PackedSpriteFrame_ValvalionPinkyPacked_01:
    PackedSpritePiece 0xA800, 0x0A00, -12, -12
PackedSpriteFrame_ValvalionPinkyPacked_02:
    PackedSpritePiece 0xA809, 0x0A00, -12, -12
PackedSpriteFrame_ValvalionPinkyPacked_03:
    PackedSpritePiece 0xA812, 0x0A00, -12, -12
PackedSpriteFrame_ValvalionPinkyPacked_04:
    PackedSpritePiece 0xA81B, 0x0A00, -11, -13
PackedSpriteFrame_ValvalionPinkyPacked_05:
    PackedSpritePiece 0xA824, 0x0A00, -12, -12
PackedSpriteFrame_ValvalionPinkyPacked_06:
    PackedSpritePiece 0xA01B, 0x0A00, -11, -12
PackedSpriteFrame_ValvalionPinkyPacked_07:
    PackedSpritePiece 0xA012, 0x0A00, -12, -12
PackedSpriteFrame_ValvalionPinkyPacked_08:
    PackedSpritePiece 0xA009, 0x0A00, -12, -12

/* Fixed record CDA0: base $6BD, three poses span tiles $6BD..$6E8.
 * The earlier Bravoo Man upload replaces $6B4..$6FF at VRAM $D680;
 * the opening forest/common union also covers these tiles before replacement. */
PinkyRoaderApproachController_DefaultPackedFrame:
    PackedSpritePiece 0xC800, 0x0F00, -11, -6
PinkyRoaderApproachController_BurstPackedFrame:
    PackedSpritePiece 0xC820, 0x0E00, -7, -6
PinkyRoaderApproachController_LatePhasePackedFrame:
    PackedSpritePiece 0xC810, 0x0F00, -26, -10

/* Boss trail anchor C9E0: base $6BD, resident tiles $6E9..$6F4. */
PinkyRoader_TrailAnchorAttackFrame:
    PackedSpritePiece 0xC82C, 0x0B00, -26, -10
/* Base $330; the fight's 153-tile VRAM $6000 upload supplies both arm poses. */
PinkyRoader_ArmLowerScreenMappingFrame:
    PackedSpritePiece 0x4800, 0x0A00, -14, -6
    PackedSpritePiece 0xC809, 0x0900, -6, -30
PinkyRoader_ArmUpperScreenMappingFrame:
    PackedSpritePiece 0x480F, 0x0F00, -14, -18
    PackedSpritePiece 0xC81F, 0x0000, 18, -18
