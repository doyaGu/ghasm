/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module final_stage_smash_daisaku_cached_animation_bank $0CFDFC $0D0524 */
/* @region structured_data final_stage_smash_daisaku_cached_animation_bank $0CFDFC $0D0524 */
/* END MODULE OWNERSHIP */
/* @external SpriteTiles_SharedBankC_Blob036 $0D29EA */
/* @external SpriteTiles_SharedBankC_Blob037 $0D2A6C */
/* @external SpriteTiles_SharedBankC_Blob038 $0D2AEE */
/* @external SpriteTiles_SharedBankC_Blob039 $0D2BB0 */
/* @external SpriteTiles_SharedBankC_Blob040 $0D2C32 */
/* @external SpriteTiles_SharedBankC_Blob041 $0D2CF4 */
/* @external SpriteTiles_SharedBankC_Blob042 $0D2D56 */
/* @external SpriteTiles_SharedBankC_Blob043 $0D2E78 */
/* @external SpriteTiles_SharedBankC_Blob044 $0D2F3A */
/* @external SpriteTiles_SharedBankC_Blob045 $0D2F9C */
/* @external SpriteTiles_SharedBankC_Blob046 $0D2FBE */
/* @external SpriteTiles_SharedBankC_Blob047 $0D30C0 */
/* @external SpriteTiles_SharedBankC_Blob048 $0D30E2 */
/* @external SpriteTiles_SharedBankC_Blob049 $0D3124 */
/* @external SpriteTiles_SharedBankC_Blob050 $0D3226 */
/* @external SpriteTiles_SharedBankC_Blob051 $0D3248 */
/* @external SpriteTiles_SharedBankC_Blob052 $0D328A */
/* @external SpriteTiles_SharedBankC_Blob053 $0D338C */
/* @external SpriteTiles_SharedBankC_Blob054 $0D33CE */
/* @external SpriteTiles_SharedBankC_Blob055 $0D3450 */
/* @external SpriteTiles_SharedBankC_Blob056 $0D3492 */
/* @external SpriteTiles_SharedBankC_Blob057 $0D34D4 */
/* @external SpriteTiles_SharedBankC_Blob058 $0D3536 */
/* @external SpriteTiles_SharedBankC_Blob059 $0D3558 */
/* @external SpriteTiles_SharedBankC_Blob060 $0D361A */
/* @external SpriteTiles_SharedBankC_Blob061 $0D36DC */
/* @external SpriteTiles_SharedBankC_Blob062 $0D36FE */
/* @external SpriteTiles_SharedBankC_Blob063 $0D37C0 */
/* @external SpriteTiles_SharedBankC_Blob064 $0D38C2 */
/* @external SpriteTiles_SharedBankC_Blob065 $0D39C4 */
/* @external SpriteTiles_SharedBankC_Blob066 $0D39E6 */
/* @external SpriteTiles_SharedBankC_Blob067 $0D3A28 */
/* @external SpriteTiles_SharedBankC_Blob068 $0D3A4A */
/* @external SpriteTiles_SharedBankC_Blob069 $0D3ACC */
/* @external SpriteTiles_SharedBankC_Blob070 $0D3B4E */
/* @external SpriteTiles_SharedBankC_Blob071 $0D3BD0 */
/* @external SpriteTiles_SharedBankC_Blob073 $0D3CD4 */
/* @external SpriteTiles_SharedBankC_Blob074 $0D3D56 */
/* @external SpriteTiles_SharedBankC_Blob075 $0D3E18 */
/* @external SpriteTiles_SharedBankC_Blob076 $0D3E9A */


/*
 * Shared cached body animations for Smash Daisaku, Flying's opening display,
 * the Mine's final A800 formation record and the attract final-stage display.
 * The filename is historical, not a claim of Final Stage-exclusive residency.
 * Callers install the mapping cursor/timer and own switches, motion and record
 * retirement. This immutable bank neither allocates nor writes hardware.
 *
 * Four-byte timing rows use a signed row-relative target and word duration.
 * Word-timed callers freeze positive timers on pause; zero still loads.
 * $00FF means 255 ticks, not a hold. The ranked-spawn loop returns to its
 * second row; other loops return to their entry. Physical copies stay separate.
 * Eight-byte pieces expose attributes/final, size-tagged tile source and
 * signed Y/X. Forty blobs belong to the editable shared $0D0524 PNG atlas;
 * their length prefixes equal width*height*32 and offsets are consecutive.
 *
 * A800 preserves piece palette bits, XORs record attributes and adds its tile
 * base as a full word. Normal Smash and the final Mine record use tile base 1,
 * DMA destination $20; Flying/attract use base $6C0, destination $D800.
 * Source tags at record +$E0 refresh on hits and misses. The +$DC frame cache
 * is published before capacity-limited SAT emission, so missing uploads are
 * not retried on a later hit. Constructors may retain the previous cache.
 *
 * Four private streams remain structural: $0D00FC/$0D0220 and the final two
 * one-piece streams have no source-closed caller, pool or timer-mode proof.
 */

    .section .rom.final_stage_smash_daisaku_cached_animation_bank,"a",@progbits

    .global SpriteAnimation_SmashDaisakuController_01
    .global SmashDaisakuExit_CachedIdleAnimation
    .global SpriteAnimation_SmashDaisakuCached_05
    .global SmashDaisakuExit_CachedWalkAnimation
    .global SpriteAnimation_SmashDaisakuController_02
    .global SpriteAnimation_SmashDaisakuCached_06
    .global SmashDaisakuExit_CachedLoweredAnimation
    .global SpriteAnimation_SmashDaisakuCached_07
    .global SmashDaisakuExit_CachedSlideAnimation
    .global SpriteAnimation_SmashDaisakuController_03
    .global SmashDaisakuExit_CachedRaisedAnimation
    .global SpriteAnimation_SmashDaisakuController_04
    .global SpriteAnimation_SmashDaisakuController_05
    .global SpriteAnimation_SmashDaisakuController_06
    .global SmashDaisakuExit_CachedBounceAnimation
    .global SpriteAnimation_SmashDaisakuCached_08
    .global SmashDaisakuExit_CachedAirborneAnimation
    .global SpriteAnimation_SmashDaisakuCached_09
    .global SpriteAnimation_SmashDaisakuCached_10
    .global SpriteAnimation_SmashDaisakuCached_11
    .global SpriteAnimation_SmashDaisakuController_07
    .global SmashDaisakuExit_CachedRevealAnimation
    .global SpriteAnimation_SmashDaisakuController_08
    .global SpriteAnimation_SmashDaisakuController_09
    .global SpriteAnimation_SmashDaisakuController_10

    .include "../../gnu/sprite_formats.inc"
    .extern SpriteTiles_SharedBankC_Blob036
    .extern SpriteTiles_SharedBankC_Blob037
    .extern SpriteTiles_SharedBankC_Blob038
    .extern SpriteTiles_SharedBankC_Blob039
    .extern SpriteTiles_SharedBankC_Blob040
    .extern SpriteTiles_SharedBankC_Blob041
    .extern SpriteTiles_SharedBankC_Blob042
    .extern SpriteTiles_SharedBankC_Blob043
    .extern SpriteTiles_SharedBankC_Blob044
    .extern SpriteTiles_SharedBankC_Blob045
    .extern SpriteTiles_SharedBankC_Blob046
    .extern SpriteTiles_SharedBankC_Blob047
    .extern SpriteTiles_SharedBankC_Blob048
    .extern SpriteTiles_SharedBankC_Blob049
    .extern SpriteTiles_SharedBankC_Blob050
    .extern SpriteTiles_SharedBankC_Blob051
    .extern SpriteTiles_SharedBankC_Blob052
    .extern SpriteTiles_SharedBankC_Blob053
    .extern SpriteTiles_SharedBankC_Blob054
    .extern SpriteTiles_SharedBankC_Blob055
    .extern SpriteTiles_SharedBankC_Blob056
    .extern SpriteTiles_SharedBankC_Blob057
    .extern SpriteTiles_SharedBankC_Blob058
    .extern SpriteTiles_SharedBankC_Blob059
    .extern SpriteTiles_SharedBankC_Blob060
    .extern SpriteTiles_SharedBankC_Blob061
    .extern SpriteTiles_SharedBankC_Blob062
    .extern SpriteTiles_SharedBankC_Blob063
    .extern SpriteTiles_SharedBankC_Blob064
    .extern SpriteTiles_SharedBankC_Blob065
    .extern SpriteTiles_SharedBankC_Blob066
    .extern SpriteTiles_SharedBankC_Blob067
    .extern SpriteTiles_SharedBankC_Blob068
    .extern SpriteTiles_SharedBankC_Blob069
    .extern SpriteTiles_SharedBankC_Blob070
    .extern SpriteTiles_SharedBankC_Blob071
    .extern SpriteTiles_SharedBankC_Blob073
    .extern SpriteTiles_SharedBankC_Blob074
    .extern SpriteTiles_SharedBankC_Blob075
    .extern SpriteTiles_SharedBankC_Blob076

SpriteAnimation_SmashDaisakuController_01:
SmashDaisakuExit_CachedIdleAnimation:
    /* Opening exit flight / defeat landing recovery; caller resets word timer. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_01,0x001B

SpriteTiming_SmashDaisakuCached_01:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_02,0x0007

SpriteTiming_SmashDaisakuCached_02:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_01

SpriteMappingFrame_SmashDaisakuCached_01:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-12,7
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-12,-14
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-18,-2
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_02:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-10,7
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-10,-14
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-16,-2
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,5,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob056,12,-22
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob055,12,10

SpriteAnimation_SmashDaisakuCached_05:
SmashDaisakuExit_CachedWalkAnimation:
    /* Neutral body cycle; shared with Flying reveal and normal opening fade. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_03,0x0009

SpriteTiming_SmashDaisakuCached_03:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_04,0x0006

SpriteTiming_SmashDaisakuCached_04:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_05,0x0009

SpriteTiming_SmashDaisakuCached_05:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_04,0x0006

SpriteTiming_SmashDaisakuCached_06:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_05

SpriteMappingFrame_SmashDaisakuCached_03:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-12,7
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-12,-14
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-18,-2
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_04:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-13,8
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-13,-13
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-19,-1
    CachedSpritePiece 0x480E,0x02,SpriteTiles_SharedBankC_Blob057,3,6
    CachedSpritePiece 0x4811,0x00,SpriteTiles_SharedBankC_Blob058,3,-2
    CachedSpritePiece 0xC812,0x06,SpriteTiles_SharedBankC_Blob059,3,-18

SpriteMappingFrame_SmashDaisakuCached_05:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-16,6
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-16,-15
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-22,-3
    CachedSpritePiece 0x480E,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC814,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteAnimation_SmashDaisakuController_02:
    /* Radial/edge-leap recovery pose; single timed frame, not a direct pointer. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_06,0x0008

SpriteTiming_SmashDaisakuCached_07:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_02

SpriteMappingFrame_SmashDaisakuCached_06:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-12,9
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-12,-12
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-18,0
    CachedSpritePiece 0xC80E,0x09,SpriteTiles_SharedBankC_Blob062,4,-8

SpriteAnimation_SmashDaisakuCached_06:
SmashDaisakuExit_CachedLoweredAnimation:
    /* Grounded landing / opening hold; also Mine scroll and attract final pose. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_07,0x0005

SpriteTiming_SmashDaisakuCached_08:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_08,0x0005

SpriteTiming_SmashDaisakuCached_09:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_06

SpriteMappingFrame_SmashDaisakuCached_07:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob038,-12,-14
    CachedSpritePiece 0x4806,0x05,SpriteTiles_SharedBankC_Blob073,-18,-2
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob037,-14,8
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_08:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob038,-12,-14
    CachedSpritePiece 0x4806,0x05,SpriteTiles_SharedBankC_Blob068,-18,-2
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob037,-13,7
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteAnimation_SmashDaisakuCached_07:
SmashDaisakuExit_CachedSlideAnimation:
    /* Flying combat entry / neutral recovery, Mine defeat and attract setup. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_09,0x0007

SpriteTiming_SmashDaisakuCached_10:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_10,0x0007

SpriteTiming_SmashDaisakuCached_11:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_07

SpriteMappingFrame_SmashDaisakuCached_09:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob039,-12,6
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob040,-12,-18
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob069,-18,-2
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_10:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob039,-12,6
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob040,-12,-18
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob073,-18,-2
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteAnimation_SmashDaisakuController_03:
SmashDaisakuExit_CachedRaisedAnimation:
    /* Landing transition body; reset is owned by Smash's caller. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_11,0x0008

SpriteTiming_SmashDaisakuCached_12:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_03

SpriteMappingFrame_SmashDaisakuCached_11:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob039,-13,6
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob040,-13,-18
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob071,-19,-2
    CachedSpritePiece 0x480E,0x02,SpriteTiles_SharedBankC_Blob057,3,6
    CachedSpritePiece 0x4811,0x00,SpriteTiles_SharedBankC_Blob058,3,-2
    CachedSpritePiece 0xC812,0x06,SpriteTiles_SharedBankC_Blob059,3,-18

SpriteAnimation_SmashDaisakuController_04:
    /* Attack windup / defeat launch pose. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_12,0x0008

SpriteTiming_SmashDaisakuCached_13:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_04

SpriteMappingFrame_SmashDaisakuCached_12:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob039,-12,8
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob040,-12,-16
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob071,-18,0
    CachedSpritePiece 0xC80E,0x09,SpriteTiles_SharedBankC_Blob062,4,-8

SpriteAnimation_SmashDaisakuController_05:
    /* Grounded contact-recovery entry. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_13,0x0008

SpriteTiming_SmashDaisakuCached_14:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_05

SpriteMappingFrame_SmashDaisakuCached_13:
    CachedSpritePiece 0x4800,0x0D,SpriteTiles_SharedBankC_Blob046,-12,-17
    CachedSpritePiece 0x4808,0x05,SpriteTiles_SharedBankC_Blob071,-21,-8
    CachedSpritePiece 0x480C,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4810,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob056,12,-22
    CachedSpritePiece 0xC814,0x00,SpriteTiles_SharedBankC_Blob047,-4,-25

SpriteAnimation_SmashDaisakuController_06:
SmashDaisakuExit_CachedBounceAnimation:
    /* Grounded contact / bounce recovery; also alternate defeat launch. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_14,0x0008

SpriteTiming_SmashDaisakuCached_15:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_06

SpriteMappingFrame_SmashDaisakuCached_14:
    CachedSpritePiece 0x4800,0x0D,SpriteTiles_SharedBankC_Blob046,-12,-15
    CachedSpritePiece 0x4808,0x09,SpriteTiles_SharedBankC_Blob062,4,-8
    CachedSpritePiece 0x480E,0x05,SpriteTiles_SharedBankC_Blob071,-21,-6
    CachedSpritePiece 0x4812,0x00,SpriteTiles_SharedBankC_Blob047,-4,-23
    CachedSpritePiece 0xD013,0x05,SpriteTiles_SharedBankC_Blob075,-8,-6

SpriteAnimation_SmashDaisakuCached_08:
SmashDaisakuExit_CachedAirborneAnimation:
    /* Airborne contact recovery; Mine's fixed-record defeat-fall interface. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_15,0x0008

SpriteTiming_SmashDaisakuCached_16:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_08

SpriteMappingFrame_SmashDaisakuCached_15:
    CachedSpritePiece 0x4800,0x0D,SpriteTiles_SharedBankC_Blob063,-3,-5
    CachedSpritePiece 0x4808,0x0D,SpriteTiles_SharedBankC_Blob046,-12,-15
    CachedSpritePiece 0x4810,0x05,SpriteTiles_SharedBankC_Blob071,-21,-6
    CachedSpritePiece 0x4814,0x00,SpriteTiles_SharedBankC_Blob047,-4,-23
    CachedSpritePiece 0xD015,0x05,SpriteTiles_SharedBankC_Blob075,-9,-9

SpriteAnimation_SmashDaisakuCached_01:
    /* Private body pose; no source-closed caller or timer-mode contract. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_16,0x0008

SpriteTiming_SmashDaisakuCached_17:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_01

SpriteMappingFrame_SmashDaisakuCached_16:
    CachedSpritePiece 0x4800,0x0D,SpriteTiles_SharedBankC_Blob046,-12,-17
    CachedSpritePiece 0x4808,0x05,SpriteTiles_SharedBankC_Blob071,-21,-8
    CachedSpritePiece 0x480C,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4810,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob056,12,-22
    CachedSpritePiece 0x4814,0x00,SpriteTiles_SharedBankC_Blob047,-4,-25
    CachedSpritePiece 0xC815,0x09,SpriteTiles_SharedBankC_Blob074,-14,-4

SpriteAnimation_SmashDaisakuCached_09:
    /* Linked-record setup / opening exit; last selected pose lasts 255 ticks. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_18,0x000D

SpriteTiming_SmashDaisakuCached_18:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_19,0x0005

SpriteTiming_SmashDaisakuCached_19:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_20,0x0004

SpriteTiming_SmashDaisakuCached_20:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_17,0x00FF

SpriteTiming_SmashDaisakuCached_21:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_09

SpriteMappingFrame_SmashDaisakuCached_17:
    CachedSpritePiece 0x4800,0x01,SpriteTiles_SharedBankC_Blob053,-12,-12
    CachedSpritePiece 0x4802,0x07,SpriteTiles_SharedBankC_Blob052,-28,-5
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob069,-20,-8
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0x4814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22
    CachedSpritePiece 0xC816,0x01,SpriteTiles_SharedBankC_Blob051,-19,10

SpriteMappingFrame_SmashDaisakuCached_18:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob043,-8,-6
    CachedSpritePiece 0x4806,0x08,SpriteTiles_SharedBankC_Blob044,-14,-14
    CachedSpritePiece 0x4809,0x00,SpriteTiles_SharedBankC_Blob045,-6,-14
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-15,0
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_19:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob039,-12,6
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob040,-12,-18
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob073,-18,-2
    CachedSpritePiece 0x480E,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4812,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC814,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_20:
    CachedSpritePiece 0x4800,0x02,SpriteTiles_SharedBankC_Blob041,-27,11
    CachedSpritePiece 0x4803,0x0A,SpriteTiles_SharedBankC_Blob042,-19,-13
    CachedSpritePiece 0x480C,0x05,SpriteTiles_SharedBankC_Blob069,-20,-8
    CachedSpritePiece 0x4810,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4814,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC816,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteAnimation_SmashDaisakuCached_02:
    /* Private two-pose stream; its 255-tick row is not a negative hold. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_22,0x0008

SpriteTiming_SmashDaisakuCached_22:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_21,0x00FF

SpriteTiming_SmashDaisakuCached_23:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_02

SpriteMappingFrame_SmashDaisakuCached_21:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob038,-16,-14
    CachedSpritePiece 0x4806,0x05,SpriteTiles_SharedBankC_Blob070,-22,-2
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob037,-18,7
    CachedSpritePiece 0x480E,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC814,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteMappingFrame_SmashDaisakuCached_22:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob036,-16,7
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob038,-16,-14
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob070,-22,-2
    CachedSpritePiece 0x480E,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC814,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteAnimation_SmashDaisakuCached_10:
    /* Linked-record display / second reveal; callers may repeatedly reset it. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_23,0x0008

SpriteTiming_SmashDaisakuCached_24:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_24,0x0005

SpriteTiming_SmashDaisakuCached_25:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_25,0x00FF

SpriteTiming_SmashDaisakuCached_26:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_10

SpriteMappingFrame_SmashDaisakuCached_23:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob038,-16,-14
    CachedSpritePiece 0x4806,0x05,SpriteTiles_SharedBankC_Blob070,-22,-2
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob037,-18,7
    CachedSpritePiece 0x480E,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC814,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteMappingFrame_SmashDaisakuCached_24:
    CachedSpritePiece 0x4800,0x01,SpriteTiles_SharedBankC_Blob051,-23,10
    CachedSpritePiece 0x4802,0x07,SpriteTiles_SharedBankC_Blob052,-32,-5
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob073,-24,-8
    CachedSpritePiece 0x480E,0x01,SpriteTiles_SharedBankC_Blob053,-16,-12
    CachedSpritePiece 0x4810,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC816,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteMappingFrame_SmashDaisakuCached_25:
    CachedSpritePiece 0x4800,0x01,SpriteTiles_SharedBankC_Blob051,-23,10
    CachedSpritePiece 0x4802,0x07,SpriteTiles_SharedBankC_Blob052,-32,-5
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob069,-24,-8
    CachedSpritePiece 0x480E,0x01,SpriteTiles_SharedBankC_Blob053,-16,-12
    CachedSpritePiece 0x4810,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC816,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteAnimation_SmashDaisakuCached_11:
    /* Opening-name advance / Mine defeat settling / attract timer swap. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_26,0x0007

SpriteTiming_SmashDaisakuCached_27:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_27,0x0007

SpriteTiming_SmashDaisakuCached_28:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_11

SpriteMappingFrame_SmashDaisakuCached_26:
    CachedSpritePiece 0x4800,0x01,SpriteTiles_SharedBankC_Blob051,-23,10
    CachedSpritePiece 0x4802,0x07,SpriteTiles_SharedBankC_Blob052,-32,-5
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob073,-24,-8
    CachedSpritePiece 0x480E,0x01,SpriteTiles_SharedBankC_Blob053,-16,-12
    CachedSpritePiece 0x4810,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC816,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteMappingFrame_SmashDaisakuCached_27:
    CachedSpritePiece 0x4800,0x01,SpriteTiles_SharedBankC_Blob051,-23,10
    CachedSpritePiece 0x4802,0x07,SpriteTiles_SharedBankC_Blob052,-32,-5
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob069,-24,-8
    CachedSpritePiece 0x480E,0x01,SpriteTiles_SharedBankC_Blob053,-16,-12
    CachedSpritePiece 0x4810,0x06,SpriteTiles_SharedBankC_Blob060,0,-6
    CachedSpritePiece 0xC816,0x00,SpriteTiles_SharedBankC_Blob061,0,-9

SpriteAnimation_SmashDaisakuController_07:
SmashDaisakuExit_CachedRevealAnimation:
    /* Ranked-minion pose: run the prefix once, then loop only the 255-tick row. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_29,0x0005

SpriteTiming_SmashDaisakuCached_29:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_28,0x00FF

SpriteTiming_SmashDaisakuCached_30:
    SpriteWordLoop SpriteTiming_SmashDaisakuCached_29

SpriteMappingFrame_SmashDaisakuCached_28:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob038,-12,-14
    CachedSpritePiece 0x4806,0x05,SpriteTiles_SharedBankC_Blob069,-18,-2
    CachedSpritePiece 0x480A,0x09,SpriteTiles_SharedBankC_Blob074,-12,9
    CachedSpritePiece 0x4810,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4814,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0xC816,0x04,SpriteTiles_SharedBankC_Blob056,12,-22

SpriteMappingFrame_SmashDaisakuCached_29:
    CachedSpritePiece 0x4800,0x0A,SpriteTiles_SharedBankC_Blob042,-19,-13
    CachedSpritePiece 0x4809,0x02,SpriteTiles_SharedBankC_Blob041,-27,11
    CachedSpritePiece 0x480C,0x05,SpriteTiles_SharedBankC_Blob073,-20,-8
    CachedSpritePiece 0x4810,0x0C,SpriteTiles_SharedBankC_Blob054,4,-14
    CachedSpritePiece 0x4814,0x04,SpriteTiles_SharedBankC_Blob055,12,10
    CachedSpritePiece 0x4816,0x04,SpriteTiles_SharedBankC_Blob056,12,-22
    CachedSpritePiece 0xC018,0x05,SpriteTiles_SharedBankC_Blob075,-32,5

SpriteAnimation_SmashDaisakuController_08:
    /* Aerial attack pose. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_30,0x0008

SpriteTiming_SmashDaisakuCached_31:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_08

SpriteMappingFrame_SmashDaisakuCached_30:
    CachedSpritePiece 0x4800,0x01,SpriteTiles_SharedBankC_Blob048,-6,14
    CachedSpritePiece 0x4802,0x0D,SpriteTiles_SharedBankC_Blob049,-6,-18
    CachedSpritePiece 0x480A,0x00,SpriteTiles_SharedBankC_Blob050,-2,-26
    CachedSpritePiece 0x480B,0x05,SpriteTiles_SharedBankC_Blob069,-13,6
    CachedSpritePiece 0xC80F,0x05,SpriteTiles_SharedBankC_Blob076,-14,-7

SpriteAnimation_SmashDaisakuController_09:
    /* Radial charge / falling set-piece child setup. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_31,0x0008

SpriteTiming_SmashDaisakuCached_32:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_09

SpriteMappingFrame_SmashDaisakuCached_31:
    CachedSpritePiece 0x4800,0x0D,SpriteTiles_SharedBankC_Blob049,-6,-18
    CachedSpritePiece 0x4808,0x00,SpriteTiles_SharedBankC_Blob050,-2,-26
    CachedSpritePiece 0x4809,0x05,SpriteTiles_SharedBankC_Blob073,-13,6
    CachedSpritePiece 0x480D,0x05,SpriteTiles_SharedBankC_Blob076,-14,-7
    CachedSpritePiece 0x4811,0x05,SpriteTiles_SharedBankC_Blob037,-9,15
    CachedSpritePiece 0xC815,0x01,SpriteTiles_SharedBankC_Blob048,-6,14

SpriteAnimation_SmashDaisakuController_10:
    /* Fixed sixteen-record burst preparation: 16, 5, then 255 ticks. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_32,0x0010

SpriteTiming_SmashDaisakuCached_33:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_33,0x0005

SpriteTiming_SmashDaisakuCached_34:
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_34,0x00FF

SpriteTiming_SmashDaisakuCached_35:
    SpriteWordLoop SpriteAnimation_SmashDaisakuController_10

SpriteMappingFrame_SmashDaisakuCached_32:
    CachedSpritePiece 0x4800,0x09,SpriteTiles_SharedBankC_Blob043,-9,-8
    CachedSpritePiece 0x4806,0x08,SpriteTiles_SharedBankC_Blob044,-15,-16
    CachedSpritePiece 0x4809,0x00,SpriteTiles_SharedBankC_Blob045,-7,-16
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob068,-16,-2
    CachedSpritePiece 0x480E,0x09,SpriteTiles_SharedBankC_Blob062,4,-9
    CachedSpritePiece 0xD014,0x05,SpriteTiles_SharedBankC_Blob075,-11,-11

SpriteMappingFrame_SmashDaisakuCached_33:
    CachedSpritePiece 0x4800,0x05,SpriteTiles_SharedBankC_Blob039,-12,7
    CachedSpritePiece 0x4804,0x09,SpriteTiles_SharedBankC_Blob040,-12,-17
    CachedSpritePiece 0x480A,0x05,SpriteTiles_SharedBankC_Blob073,-18,-1
    CachedSpritePiece 0x480E,0x09,SpriteTiles_SharedBankC_Blob062,4,-9
    CachedSpritePiece 0xD014,0x05,SpriteTiles_SharedBankC_Blob075,-9,-11

SpriteMappingFrame_SmashDaisakuCached_34:
/* Normal Smash cache base tile 1 makes the final two pieces tile $1E and
 * $1F/$20. The fixed sixteen-record burst directly reuses their uploaded
 * pixels; it has no tile-DMA producer of its own. Flying's base $6C0 is a
 * different consumer profile. Preserve the piece order and cumulative offsets. */
    CachedSpritePiece 0x4800,0x02,SpriteTiles_SharedBankC_Blob041,-27,11
    CachedSpritePiece 0x4803,0x0A,SpriteTiles_SharedBankC_Blob042,-19,-13
    CachedSpritePiece 0x480C,0x05,SpriteTiles_SharedBankC_Blob069,-20,-8
    CachedSpritePiece 0x4810,0x0D,SpriteTiles_SharedBankC_Blob064,4,-10
    CachedSpritePiece 0x4818,0x00,SpriteTiles_SharedBankC_Blob065,4,-18
    CachedSpritePiece 0x5019,0x05,SpriteTiles_SharedBankC_Blob075,-7,-11
    CachedSpritePiece 0x481D,0x00,SpriteTiles_SharedBankC_Blob067,-5,-3
    CachedSpritePiece 0xC81E,0x01,SpriteTiles_SharedBankC_Blob066,-11,-1

SpriteAnimation_SmashDaisakuCached_03:
    /* Private one-tile cached stream; do not infer a burst-child constructor. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_35,0x0008

SpriteTiming_SmashDaisakuCached_36:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_03

SpriteMappingFrame_SmashDaisakuCached_35:
    CachedSpritePiece 0xC800,0x00,SpriteTiles_SharedBankC_Blob067,-5,-3

SpriteAnimation_SmashDaisakuCached_04:
    /* Private two-tile cached stream; fixed burst children reuse resident VRAM. */
    SpriteWordFrame SpriteMappingFrame_SmashDaisakuCached_36,0x0008

SpriteTiming_SmashDaisakuCached_37:
    SpriteWordLoop SpriteAnimation_SmashDaisakuCached_04

SpriteMappingFrame_SmashDaisakuCached_36:
    CachedSpritePiece 0xC800,0x01,SpriteTiles_SharedBankC_Blob066,-11,-1
