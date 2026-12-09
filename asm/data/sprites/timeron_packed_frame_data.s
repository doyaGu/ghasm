/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module timeron_packed_frame_data $0F4DB2 $0F4F26 */
/* @region structured_data timeron_frame_unit0 $0F4DB2 $0F4DF0 */
/* @region structured_data timeron_frame_unit1 $0F4DF0 $0F4E2E */
/* @region structured_data timeron_frame_unit2 $0F4E2E $0F4E6C */
/* @region structured_data timeron_frame_unit3 $0F4E6C $0F4EAA */
/* @region structured_data timeron_frame_unit4 $0F4EAA $0F4EE8 */
/* @region structured_data timeron_frame_unit5 $0F4EE8 $0F4F26 */
/* END MODULE OWNERSHIP */

/*
 * Timeron's six authored packed poses, selected through an eight-slot cycle
 * 0,1,2,3,4,5,3,1. Forward battle selects (SceneFrameCounter & $1C); reverse
 * battle restores that slot offset from position history. The direct renderer
 * reads nine pieces: attributes/final.w, size/link.w and signed Y/X.b.
 *
 * The first six pieces stay fixed; the last three vary tile source and/or Y.
 * The root uses direct mode $CC00 and base $300. Its encounter's editable
 * 84-tile upload at VRAM $6000 covers every pose through tile $353.
 *
 * Six private word-timed wrappers each select one local frame for eight ticks
 * and loop to their own first row. Their grammar is proven, but no live caller,
 * renderer mode or initial timer is known. They do not time the battle cycle.
 */

    .section .rom.timeron_packed_frame_data,"a",@progbits
    .include "../../gnu/sprite_formats.inc"

    .global Timeron_PackedFrame0
    .global Timeron_PackedFrame1
    .global Timeron_PackedFrame2
    .global Timeron_PackedFrame3
    .global Timeron_PackedFrame4
    .global Timeron_PackedFrame5

PackedSpriteAnimation_TimeronPacked_01:
    SpriteWordFrame Timeron_PackedFrame0, 8
PackedSpriteTiming_TimeronPacked_01:
    SpriteWordLoop PackedSpriteAnimation_TimeronPacked_01
Timeron_PackedFrame0:
    PackedSpritePiece 0x0844, 0x0F00, -32, 0
    PackedSpritePiece 0x0044, 0x0F00, -32, -32
    PackedSpritePiece 0x0834, 0x0F00, 0, 0
    PackedSpritePiece 0x0034, 0x0F00, 0, -32
    PackedSpritePiece 0x082E, 0x0600, -8, 32
    PackedSpritePiece 0x002E, 0x0600, -8, -48
    PackedSpritePiece 0x080A, 0x0D00, 24, -16
    PackedSpritePiece 0x0822, 0x0B00, 32, 0
    PackedSpritePiece 0x8022, 0x0B00, 32, -24

PackedSpriteAnimation_TimeronPacked_02:
    SpriteWordFrame Timeron_PackedFrame1, 8
PackedSpriteTiming_TimeronPacked_02:
    SpriteWordLoop PackedSpriteAnimation_TimeronPacked_02
Timeron_PackedFrame1:
    PackedSpritePiece 0x0844, 0x0F00, -32, 0
    PackedSpritePiece 0x0044, 0x0F00, -32, -32
    PackedSpritePiece 0x0834, 0x0F00, 0, 0
    PackedSpritePiece 0x0034, 0x0F00, 0, -32
    PackedSpritePiece 0x082E, 0x0600, -8, 32
    PackedSpritePiece 0x002E, 0x0600, -8, -48
    PackedSpritePiece 0x0812, 0x0D00, 22, -16
    PackedSpritePiece 0x0822, 0x0B00, 30, 0
    PackedSpritePiece 0x8022, 0x0B00, 30, -24

PackedSpriteAnimation_TimeronPacked_03:
    SpriteWordFrame Timeron_PackedFrame2, 8
PackedSpriteTiming_TimeronPacked_03:
    SpriteWordLoop PackedSpriteAnimation_TimeronPacked_03
Timeron_PackedFrame2:
    PackedSpritePiece 0x0844, 0x0F00, -32, 0
    PackedSpritePiece 0x0044, 0x0F00, -32, -32
    PackedSpritePiece 0x0834, 0x0F00, 0, 0
    PackedSpritePiece 0x0034, 0x0F00, 0, -32
    PackedSpritePiece 0x082E, 0x0600, -8, 32
    PackedSpritePiece 0x002E, 0x0600, -8, -48
    PackedSpritePiece 0x081A, 0x0D00, 20, -16
    PackedSpritePiece 0x0822, 0x0B00, 28, 0
    PackedSpritePiece 0x8022, 0x0B00, 28, -24

PackedSpriteAnimation_TimeronPacked_04:
    SpriteWordFrame Timeron_PackedFrame3, 8
PackedSpriteTiming_TimeronPacked_04:
    SpriteWordLoop PackedSpriteAnimation_TimeronPacked_04
Timeron_PackedFrame3:
    PackedSpritePiece 0x0844, 0x0F00, -32, 0
    PackedSpritePiece 0x0044, 0x0F00, -32, -32
    PackedSpritePiece 0x0834, 0x0F00, 0, 0
    PackedSpritePiece 0x0034, 0x0F00, 0, -32
    PackedSpritePiece 0x082E, 0x0600, -8, 32
    PackedSpritePiece 0x002E, 0x0600, -8, -48
    PackedSpritePiece 0x080A, 0x0D00, 19, -16
    PackedSpritePiece 0x0822, 0x0B00, 27, 0
    PackedSpritePiece 0x8022, 0x0B00, 27, -24

PackedSpriteAnimation_TimeronPacked_05:
    SpriteWordFrame Timeron_PackedFrame4, 8
PackedSpriteTiming_TimeronPacked_05:
    SpriteWordLoop PackedSpriteAnimation_TimeronPacked_05
Timeron_PackedFrame4:
    PackedSpritePiece 0x0844, 0x0F00, -32, 0
    PackedSpritePiece 0x0044, 0x0F00, -32, -32
    PackedSpritePiece 0x0834, 0x0F00, 0, 0
    PackedSpritePiece 0x0034, 0x0F00, 0, -32
    PackedSpritePiece 0x082E, 0x0600, -8, 32
    PackedSpritePiece 0x002E, 0x0600, -8, -48
    PackedSpritePiece 0x0812, 0x0D00, 20, -16
    PackedSpritePiece 0x0822, 0x0B00, 28, 0
    PackedSpritePiece 0x8022, 0x0B00, 28, -24

PackedSpriteAnimation_TimeronPacked_06:
    SpriteWordFrame Timeron_PackedFrame5, 8
PackedSpriteTiming_TimeronPacked_06:
    SpriteWordLoop PackedSpriteAnimation_TimeronPacked_06
Timeron_PackedFrame5:
    PackedSpritePiece 0x0844, 0x0F00, -32, 0
    PackedSpritePiece 0x0044, 0x0F00, -32, -32
    PackedSpritePiece 0x0834, 0x0F00, 0, 0
    PackedSpritePiece 0x0034, 0x0F00, 0, -32
    PackedSpritePiece 0x082E, 0x0600, -8, 32
    PackedSpritePiece 0x002E, 0x0600, -8, -48
    PackedSpritePiece 0x081A, 0x0D00, 22, -16
    PackedSpritePiece 0x0822, 0x0B00, 30, 0
    PackedSpritePiece 0x8022, 0x0B00, 30, -24
