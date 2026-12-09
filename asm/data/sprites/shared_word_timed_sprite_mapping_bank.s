/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module shared_word_timed_sprite_mapping_bank $0BFB06 $0C0252 */
/* @region structured_data shared_word_timed_sprite_mapping_bank $0BFB06 $0C0252 */
/* END MODULE OWNERSHIP */
/* @external SpriteTiles_SharedBankC_Blob001 $0D0524 */
/* @external SpriteTiles_SharedBankC_Blob002 $0D0626 */
/* @external SpriteTiles_SharedBankC_Blob003 $0D0748 */
/* @external SpriteTiles_SharedBankC_Blob004 $0D086A */
/* @external SpriteTiles_SharedBankC_Blob005 $0D09EC */
/* @external SpriteTiles_SharedBankC_Blob006 $0D0AEE */
/* @external SpriteTiles_SharedBankC_Blob007 $0D0C70 */
/* @external SpriteTiles_SharedBankC_Blob008 $0D0D92 */
/* @external SpriteTiles_SharedBankC_Blob009 $0D0DD4 */
/* @external SpriteTiles_SharedBankC_Blob010 $0D0F56 */
/* @external SpriteTiles_SharedBankC_Blob011 $0D10D8 */
/* @external SpriteTiles_SharedBankC_Blob012 $0D11DA */
/* @external SpriteTiles_SharedBankC_Blob013 $0D135C */
/* @external SpriteTiles_SharedBankC_Blob014 $0D155E */
/* @external SpriteTiles_SharedBankC_Blob015 $0D16E0 */
/* @external SpriteTiles_SharedBankC_Blob016 $0D1862 */
/* @external SpriteTiles_SharedBankC_Blob017 $0D19E4 */
/* @external SpriteTiles_SharedBankC_Blob018 $0D1AE6 */
/* @external SpriteTiles_SharedBankC_Blob019 $0D1BE8 */
/* @external SpriteTiles_SharedBankC_Blob020 $0D1D6A */
/* @external SpriteTiles_SharedBankC_Blob021 $0D1E2C */
/* @external SpriteTiles_SharedBankC_Blob022 $0D1FAE */
/* @external SpriteTiles_SharedBankC_Blob023 $0D2130 */
/* @external SpriteTiles_SharedBankC_Blob024 $0D21F2 */
/* @external SpriteTiles_SharedBankC_Blob025 $0D22B4 */
/* @external SpriteTiles_SharedBankC_Blob026 $0D2376 */


/*
 * Shared word-timed streams and direct cached-piece frames.
 *
 * Command-list and final-encounter controllers write entry addresses from this
 * shared bank to the record mapping field at +$08. The word-timed selector
 * chooses each cached-piece frame, and the sprite renderer consumes the
 * resulting eight-byte records. Orange's sweep, landing and defeat rows select
 * direct frames with timing disabled; the linked-arena poses share those frame
 * starts. These are not six-byte packed mappings.
 *
 * Native records name relative timing/loop targets and each piece's attributes,
 * size byte, length-prefixed tile source and signed dy/dx. The tile blobs live
 * in the editable shared atlas at $0D0524; A800 publishes sources in its cached
 * extension and queues consecutive VRAM transfers only on a resolved-frame miss.
 * Consumer names describe selection, not exclusive ownership of shared art.
 * Word durations are signed: negative holds, zero redirects, $00FF is 255.
 * A frame is published to the cache before SAT capacity is checked: a partial
 * miss can become a later hit, which does not retry the omitted tile uploads.
 */

    .section .rom.shared_word_timed_sprite_mapping_bank,"a",@progbits

    .global SharedWordTimedSpriteMapping_Entry
    .global SharedWordTimedSpriteMapping_Final
    .global SharedWordTimedSpriteMapping_FinalContinuation
    .global SharedWordTimedSpriteMapping_FinalDescent
    .global SharedCachedSpriteFrame_FinalTargetImpact
    .global SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact
    .global SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation
    .global SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase
    .global SharedWordTimedSpriteMapping_LinkedArenaChargePhase
    .global SharedWordTimedSpriteMapping_LinkedArenaTargetedDescent
    .global SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease
    .global SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery
    .global SharedWordTimedSpriteMapping_LinkedArenaImpact
    .global OrangeBossCachedFrame_SweepPhaseA
    .global OrangeBossCachedFrame_SweepPhaseB
    .global SharedWordTimedSpriteMapping_OrangeBossMoveScriptA
    .global SharedWordTimedSpriteMapping_OrangeBossMoveScriptB
    .global OrangeBossCachedFrame_DefeatFall
    .global CachedSpriteFrame_LinkedArenaCombatPhaseController_01
    .global CachedSpriteFrame_LinkedArenaCombatPhaseController_02
    .global CachedSpriteFrame_LinkedArenaCombatPhaseController_03
    .global CachedSpriteFrame_LinkedArenaCombatPhaseController_04
    .global OrangeBossCachedFrame_LeapLanding
    .global SharedWordTimedSpriteMapping_FlyingBattleshipAuxiliaryRiseContinuation
    .global SharedWordTimedSpriteMapping_Idle
    .global SharedWordTimedSpriteMapping_Approach
    .global SharedWordTimedSpriteMapping_Rise
    .global SharedWordTimedSpriteMapping_RiseContinuation
    .global SharedWordTimedSpriteMapping_Alternate

    .include "../../gnu/sprite_formats.inc"
    .extern SpriteTiles_SharedBankC_Blob001
    .extern SpriteTiles_SharedBankC_Blob002
    .extern SpriteTiles_SharedBankC_Blob003
    .extern SpriteTiles_SharedBankC_Blob004
    .extern SpriteTiles_SharedBankC_Blob005
    .extern SpriteTiles_SharedBankC_Blob006
    .extern SpriteTiles_SharedBankC_Blob007
    .extern SpriteTiles_SharedBankC_Blob008
    .extern SpriteTiles_SharedBankC_Blob009
    .extern SpriteTiles_SharedBankC_Blob010
    .extern SpriteTiles_SharedBankC_Blob011
    .extern SpriteTiles_SharedBankC_Blob012
    .extern SpriteTiles_SharedBankC_Blob013
    .extern SpriteTiles_SharedBankC_Blob014
    .extern SpriteTiles_SharedBankC_Blob015
    .extern SpriteTiles_SharedBankC_Blob016
    .extern SpriteTiles_SharedBankC_Blob017
    .extern SpriteTiles_SharedBankC_Blob018
    .extern SpriteTiles_SharedBankC_Blob019
    .extern SpriteTiles_SharedBankC_Blob020
    .extern SpriteTiles_SharedBankC_Blob021
    .extern SpriteTiles_SharedBankC_Blob022
    .extern SpriteTiles_SharedBankC_Blob023
    .extern SpriteTiles_SharedBankC_Blob024
    .extern SpriteTiles_SharedBankC_Blob025
    .extern SpriteTiles_SharedBankC_Blob026

SharedWordTimedSpriteMapping_Entry:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_01,0x0011

SpriteTiming_SharedWordTimed_01:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_02,0x000E

SpriteTiming_SharedWordTimed_02:
    SpriteWordLoop SharedWordTimedSpriteMapping_Entry

CachedSpriteFrame_SharedWordTimed_01:
    CachedSpritePiece 0x6800,0x0B,SpriteTiles_SharedBankC_Blob006,-18,-29
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-22,-10
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-17,-17
    CachedSpritePiece 0x681E,0x07,SpriteTiles_SharedBankC_Blob001,-18,10
    CachedSpritePiece 0xE826,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

CachedSpriteFrame_SharedWordTimed_02:
    CachedSpritePiece 0x6800,0x0B,SpriteTiles_SharedBankC_Blob006,-16,-28
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-19,-10
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-15,-17
    CachedSpritePiece 0x681E,0x07,SpriteTiles_SharedBankC_Blob001,-16,9
    CachedSpritePiece 0xE826,0x0E,SpriteTiles_SharedBankC_Blob021,4,-17

SharedWordTimedSpriteMapping_Final:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_03,0x000C

SpriteTiming_SharedWordTimed_03:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_04,0x0007

SpriteTiming_SharedWordTimed_04:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_05,0x000C

SpriteTiming_SharedWordTimed_05:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_04,0x0007

SpriteTiming_SharedWordTimed_06:
    SpriteWordLoop SharedWordTimedSpriteMapping_Final

CachedSpriteFrame_SharedWordTimed_03:
    CachedSpritePiece 0x6800,0x0A,SpriteTiles_SharedBankC_Blob002,-7,0
    CachedSpritePiece 0x6809,0x09,SpriteTiles_SharedBankC_Blob023,-16,-11
    CachedSpritePiece 0x600F,0x0F,SpriteTiles_SharedBankC_Blob013,-16,-11
    CachedSpritePiece 0x681F,0x0A,SpriteTiles_SharedBankC_Blob007,-18,-29
    CachedSpritePiece 0xE828,0x0D,SpriteTiles_SharedBankC_Blob018,8,-16

CachedSpriteFrame_SharedWordTimed_04:
    CachedSpritePiece 0x6800,0x0A,SpriteTiles_SharedBankC_Blob002,-8,-1
    CachedSpritePiece 0x6809,0x09,SpriteTiles_SharedBankC_Blob023,-19,-11
    CachedSpritePiece 0x600F,0x0F,SpriteTiles_SharedBankC_Blob013,-19,-11
    CachedSpritePiece 0x681F,0x0A,SpriteTiles_SharedBankC_Blob007,-21,-27
    CachedSpritePiece 0xE828,0x0E,SpriteTiles_SharedBankC_Blob022,3,-18

CachedSpriteFrame_SharedWordTimed_05:
    CachedSpritePiece 0x6800,0x04,SpriteTiles_SharedBankC_Blob008,-7,-23
    CachedSpritePiece 0x6802,0x0A,SpriteTiles_SharedBankC_Blob002,-9,-2
    CachedSpritePiece 0x680B,0x09,SpriteTiles_SharedBankC_Blob023,-21,-11
    CachedSpritePiece 0x6011,0x0F,SpriteTiles_SharedBankC_Blob013,-21,-11
    CachedSpritePiece 0x6821,0x0A,SpriteTiles_SharedBankC_Blob007,-23,-24
    CachedSpritePiece 0xE82A,0x06,SpriteTiles_SharedBankC_Blob020,0,-8

SharedWordTimedSpriteMapping_FinalContinuation:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_06,0x0008

SpriteTiming_SharedWordTimed_07:
    SpriteWordLoop SharedWordTimedSpriteMapping_FinalContinuation

CachedSpriteFrame_SharedWordTimed_06:
    CachedSpritePiece 0x6000,0x0D,SpriteTiles_SharedBankC_Blob011,-9,-5
    CachedSpritePiece 0x6808,0x04,SpriteTiles_SharedBankC_Blob008,-8,-15
    CachedSpritePiece 0x680A,0x09,SpriteTiles_SharedBankC_Blob023,-19,-4
    CachedSpritePiece 0x6810,0x0E,SpriteTiles_SharedBankC_Blob019,4,-15
    CachedSpritePiece 0x601C,0x0F,SpriteTiles_SharedBankC_Blob013,-18,-5
    CachedSpritePiece 0xE82C,0x0A,SpriteTiles_SharedBankC_Blob007,-24,-16

SharedWordTimedSpriteMapping_FinalDescent:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_07,0x0008

SpriteTiming_SharedWordTimed_08:
    SpriteWordLoop SharedWordTimedSpriteMapping_FinalDescent

CachedSpriteFrame_SharedWordTimed_07:
    CachedSpritePiece 0x6000,0x0D,SpriteTiles_SharedBankC_Blob011,-5,-7
    CachedSpritePiece 0x6808,0x04,SpriteTiles_SharedBankC_Blob008,-4,-16
    CachedSpritePiece 0x680A,0x09,SpriteTiles_SharedBankC_Blob023,-17,-6
    CachedSpritePiece 0x6810,0x0D,SpriteTiles_SharedBankC_Blob017,8,-21
    CachedSpritePiece 0x6018,0x0F,SpriteTiles_SharedBankC_Blob013,-14,-8
    CachedSpritePiece 0xE828,0x0A,SpriteTiles_SharedBankC_Blob007,-20,-17

SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_08,0x0008

SpriteTiming_SharedWordTimed_09:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaAirborneImpact

CachedSpriteFrame_SharedWordTimed_08:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob004,-15,14
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-18,-5
    CachedSpritePiece 0x6812,0x0D,SpriteTiles_SharedBankC_Blob017,5,-22
    CachedSpritePiece 0x601A,0x0F,SpriteTiles_SharedBankC_Blob013,-15,-6
    CachedSpritePiece 0xE02A,0x0E,SpriteTiles_SharedBankC_Blob004,-23,-21

SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_09,0x0008

SpriteTiming_SharedWordTimed_10:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaDefeatPresentation

CachedSpriteFrame_SharedWordTimed_09:
    CachedSpritePiece 0x6800,0x0D,SpriteTiles_SharedBankC_Blob011,-10,-30
    CachedSpritePiece 0x6808,0x0E,SpriteTiles_SharedBankC_Blob022,3,-18
    CachedSpritePiece 0x6814,0x0E,SpriteTiles_SharedBankC_Blob015,-12,-26
    CachedSpritePiece 0x6820,0x0D,SpriteTiles_SharedBankC_Blob005,-16,-8
    CachedSpritePiece 0xE828,0x05,SpriteTiles_SharedBankC_Blob026,-16,-25

SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_10,0x0008

SpriteTiming_SharedWordTimed_11:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaDescendingPhase

CachedSpriteFrame_SharedWordTimed_10:
    CachedSpritePiece 0x6800,0x0D,SpriteTiles_SharedBankC_Blob011,-1,-25
    CachedSpritePiece 0x6008,0x0D,SpriteTiles_SharedBankC_Blob017,8,-2
    CachedSpritePiece 0x6810,0x0E,SpriteTiles_SharedBankC_Blob015,-1,-22
    CachedSpritePiece 0x681C,0x0D,SpriteTiles_SharedBankC_Blob005,-6,-4
    CachedSpritePiece 0xE824,0x05,SpriteTiles_SharedBankC_Blob026,-5,-21

SharedWordTimedSpriteMapping_LinkedArenaChargePhase:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_11,0x0008

SpriteTiming_SharedWordTimed_12:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaChargePhase

OrangeBossCachedFrame_SweepPhaseA:
CachedSpriteFrame_SharedWordTimed_11:
    CachedSpritePiece 0x6000,0x0E,SpriteTiles_SharedBankC_Blob009,-17,-9
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-16,-3
    CachedSpritePiece 0x6812,0x0D,SpriteTiles_SharedBankC_Blob017,8,-21
    CachedSpritePiece 0x601A,0x0F,SpriteTiles_SharedBankC_Blob013,-12,-4
    CachedSpritePiece 0xE02A,0x0E,SpriteTiles_SharedBankC_Blob004,-21,-19

SharedWordTimedSpriteMapping_LinkedArenaTargetedDescent:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_12,0x0008

SpriteTiming_SharedWordTimed_13:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaTargetedDescent

OrangeBossCachedFrame_SweepPhaseB:
CachedSpriteFrame_SharedWordTimed_12:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-17,-23
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-15,-22
    CachedSpritePiece 0x6812,0x0D,SpriteTiles_SharedBankC_Blob017,8,-35
    CachedSpritePiece 0x681A,0x0F,SpriteTiles_SharedBankC_Blob013,-12,-28
    CachedSpritePiece 0xE82A,0x0E,SpriteTiles_SharedBankC_Blob004,-21,-12

SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_13,0x0008

SpriteTiming_SharedWordTimed_14:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_14,0x0006

SpriteTiming_SharedWordTimed_15:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_15,0x00FF

SpriteTiming_SharedWordTimed_16:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaLinkedRelease

CachedSpriteFrame_SharedWordTimed_13:
    CachedSpritePiece 0x6000,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-19
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-24,-14
    CachedSpritePiece 0x6012,0x0E,SpriteTiles_SharedBankC_Blob014,-16,-14
    CachedSpritePiece 0x601E,0x0D,SpriteTiles_SharedBankC_Blob005,-22,-24
    CachedSpritePiece 0xE826,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

CachedSpriteFrame_SharedWordTimed_14:
    CachedSpritePiece 0x6800,0x0A,SpriteTiles_SharedBankC_Blob002,-8,-4
    CachedSpritePiece 0x6809,0x09,SpriteTiles_SharedBankC_Blob023,-19,-11
    CachedSpritePiece 0x680F,0x04,SpriteTiles_SharedBankC_Blob008,-7,-22
    CachedSpritePiece 0x6011,0x0F,SpriteTiles_SharedBankC_Blob013,-17,-11
    CachedSpritePiece 0x6821,0x0A,SpriteTiles_SharedBankC_Blob007,-23,-23
    CachedSpritePiece 0xE82A,0x0E,SpriteTiles_SharedBankC_Blob021,4,-17

CachedSpriteFrame_SharedWordTimed_15:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-21,10
    CachedSpritePiece 0x680C,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17
    CachedSpritePiece 0x6818,0x0E,SpriteTiles_SharedBankC_Blob012,-18,-5
    CachedSpritePiece 0x6824,0x09,SpriteTiles_SharedBankC_Blob025,-20,2
    CachedSpritePiece 0xE82A,0x0D,SpriteTiles_SharedBankC_Blob005,-17,0

SharedWordTimedSpriteMapping_OrangeBossMoveScriptA:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_16,0x0008

SpriteTiming_SharedWordTimed_17:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_17,0x0006

SpriteTiming_SharedWordTimed_18:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_18,0x00FF

SpriteTiming_SharedWordTimed_19:
    SpriteWordLoop SharedWordTimedSpriteMapping_OrangeBossMoveScriptA

CachedSpriteFrame_SharedWordTimed_16:
    CachedSpritePiece 0x7000,0x0B,SpriteTiles_SharedBankC_Blob006,-33,-21
    CachedSpritePiece 0x680C,0x05,SpriteTiles_SharedBankC_Blob026,-17,-25
    CachedSpritePiece 0x6810,0x0E,SpriteTiles_SharedBankC_Blob015,-13,-26
    CachedSpritePiece 0x681C,0x0B,SpriteTiles_SharedBankC_Blob010,-37,-18
    CachedSpritePiece 0xE828,0x0E,SpriteTiles_SharedBankC_Blob022,3,-18

CachedSpriteFrame_SharedWordTimed_17:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-10
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-16,-7
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-12,-16
    CachedSpritePiece 0x681E,0x0E,SpriteTiles_SharedBankC_Blob004,-18,3
    CachedSpritePiece 0xE82A,0x0D,SpriteTiles_SharedBankC_Blob018,8,-15

CachedSpriteFrame_SharedWordTimed_18:
    CachedSpritePiece 0x6800,0x07,SpriteTiles_SharedBankC_Blob001,-6,13
    CachedSpritePiece 0x6808,0x09,SpriteTiles_SharedBankC_Blob024,-15,-9
    CachedSpritePiece 0x680E,0x04,SpriteTiles_SharedBankC_Blob008,-1,-20
    CachedSpritePiece 0x6010,0x0F,SpriteTiles_SharedBankC_Blob013,-15,-9
    CachedSpritePiece 0x6820,0x0D,SpriteTiles_SharedBankC_Blob018,8,-15
    CachedSpritePiece 0xE828,0x0A,SpriteTiles_SharedBankC_Blob007,-17,-21

SharedWordTimedSpriteMapping_OrangeBossMoveScriptB:
    SpriteWordFrame CachedSpriteFrame_LinkedArenaCombatPhaseController_02,0x0008

SpriteTiming_SharedWordTimed_20:
    SpriteWordFrame CachedSpriteFrame_LinkedArenaCombatPhaseController_01,0x0007

SpriteTiming_SharedWordTimed_21:
    SpriteWordFrame CachedSpriteFrame_LinkedArenaCombatPhaseController_03,0x0006

SpriteTiming_SharedWordTimed_22:
    SpriteWordFrame CachedSpriteFrame_LinkedArenaCombatPhaseController_04,0x000C

SpriteTiming_SharedWordTimed_23:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_19,0x00FF

SpriteTiming_SharedWordTimed_24:
    SpriteWordLoop SharedWordTimedSpriteMapping_OrangeBossMoveScriptB

CachedSpriteFrame_LinkedArenaCombatPhaseController_01:
    CachedSpritePiece 0x7000,0x0B,SpriteTiles_SharedBankC_Blob006,-33,-21
    CachedSpritePiece 0x680C,0x05,SpriteTiles_SharedBankC_Blob026,-17,-25
    CachedSpritePiece 0x6810,0x0E,SpriteTiles_SharedBankC_Blob015,-13,-26
    CachedSpritePiece 0x681C,0x0B,SpriteTiles_SharedBankC_Blob010,-37,-18
    CachedSpritePiece 0xE828,0x0E,SpriteTiles_SharedBankC_Blob022,3,-18

CachedSpriteFrame_LinkedArenaCombatPhaseController_02:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-10
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-16,-7
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-12,-16
    CachedSpritePiece 0x681E,0x0E,SpriteTiles_SharedBankC_Blob004,-18,3
    CachedSpritePiece 0xE82A,0x0D,SpriteTiles_SharedBankC_Blob018,8,-15

CachedSpriteFrame_LinkedArenaCombatPhaseController_03:
OrangeBossCachedFrame_DefeatFall:
    CachedSpritePiece 0x6000,0x0A,SpriteTiles_SharedBankC_Blob003,-22,-29
    CachedSpritePiece 0x6009,0x0D,SpriteTiles_SharedBankC_Blob017,-2,-10
    CachedSpritePiece 0x6811,0x0E,SpriteTiles_SharedBankC_Blob015,-12,-31
    CachedSpritePiece 0x681D,0x05,SpriteTiles_SharedBankC_Blob026,-16,-29
    CachedSpritePiece 0xF821,0x0A,SpriteTiles_SharedBankC_Blob002,-26,-32

CachedSpriteFrame_LinkedArenaCombatPhaseController_04:
    CachedSpritePiece 0x7000,0x0E,SpriteTiles_SharedBankC_Blob009,3,-53
    CachedSpritePiece 0x600C,0x0D,SpriteTiles_SharedBankC_Blob017,11,-12
    CachedSpritePiece 0x6814,0x0E,SpriteTiles_SharedBankC_Blob015,1,-36
    CachedSpritePiece 0x6820,0x05,SpriteTiles_SharedBankC_Blob026,-2,-34
    CachedSpritePiece 0xF024,0x0D,SpriteTiles_SharedBankC_Blob005,6,-36

SharedCachedSpriteFrame_FinalTargetImpact:
OrangeBossCachedFrame_LeapLanding:
CachedSpriteFrame_SharedWordTimed_19:
    CachedSpritePiece 0x6000,0x07,SpriteTiles_SharedBankC_Blob001,-6,-24
    CachedSpritePiece 0x6808,0x09,SpriteTiles_SharedBankC_Blob024,-17,-16
    CachedSpritePiece 0x600E,0x04,SpriteTiles_SharedBankC_Blob008,-1,9
    CachedSpritePiece 0x6810,0x0F,SpriteTiles_SharedBankC_Blob013,-15,-20
    CachedSpritePiece 0x6820,0x0D,SpriteTiles_SharedBankC_Blob018,8,-15
    CachedSpritePiece 0xE028,0x0A,SpriteTiles_SharedBankC_Blob007,-17,2

SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_20,0x0011

SpriteTiming_SharedWordTimed_25:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_21,0x0008

SpriteTiming_SharedWordTimed_26:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_22,0x0005

SpriteTiming_SharedWordTimed_27:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_23,0x00FF

SpriteTiming_SharedWordTimed_28:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaImpactRecovery

SharedWordTimedSpriteMapping_LinkedArenaImpact:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_19,0x00FF

SpriteTiming_SharedWordTimed_29:
    SpriteWordLoop SharedWordTimedSpriteMapping_LinkedArenaImpact

CachedSpriteFrame_SharedWordTimed_20:
    CachedSpritePiece 0x7000,0x0B,SpriteTiles_SharedBankC_Blob006,-33,-21
    CachedSpritePiece 0x680C,0x05,SpriteTiles_SharedBankC_Blob026,-17,-25
    CachedSpritePiece 0x6810,0x0E,SpriteTiles_SharedBankC_Blob015,-13,-26
    CachedSpritePiece 0x681C,0x0B,SpriteTiles_SharedBankC_Blob010,-37,-18
    CachedSpritePiece 0xE828,0x0E,SpriteTiles_SharedBankC_Blob022,3,-18

CachedSpriteFrame_SharedWordTimed_21:
    CachedSpritePiece 0x6000,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-19
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-24,-14
    CachedSpritePiece 0x6012,0x0E,SpriteTiles_SharedBankC_Blob014,-16,-14
    CachedSpritePiece 0x601E,0x0D,SpriteTiles_SharedBankC_Blob005,-22,-24
    CachedSpritePiece 0xE826,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

CachedSpriteFrame_SharedWordTimed_22:
    CachedSpritePiece 0x6800,0x0A,SpriteTiles_SharedBankC_Blob002,-8,-4
    CachedSpritePiece 0x6809,0x09,SpriteTiles_SharedBankC_Blob023,-19,-11
    CachedSpritePiece 0x680F,0x04,SpriteTiles_SharedBankC_Blob008,-7,-22
    CachedSpritePiece 0x6011,0x0F,SpriteTiles_SharedBankC_Blob013,-17,-11
    CachedSpritePiece 0x6821,0x0A,SpriteTiles_SharedBankC_Blob007,-23,-23
    CachedSpritePiece 0xE82A,0x0E,SpriteTiles_SharedBankC_Blob021,4,-17

CachedSpriteFrame_SharedWordTimed_23:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-21,10
    CachedSpritePiece 0x680C,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17
    CachedSpritePiece 0x6818,0x0E,SpriteTiles_SharedBankC_Blob012,-18,-5
    CachedSpritePiece 0x6824,0x09,SpriteTiles_SharedBankC_Blob025,-20,2
    CachedSpritePiece 0xE82A,0x0D,SpriteTiles_SharedBankC_Blob005,-17,0

SharedWordTimedSpriteMapping_Idle:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_24,0x0003

SpriteTiming_SharedWordTimed_30:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_25,0x0003

SpriteTiming_SharedWordTimed_31:
    SpriteWordLoop SharedWordTimedSpriteMapping_Idle

CachedSpriteFrame_SharedWordTimed_24:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-23,11
    CachedSpritePiece 0x680C,0x06,SpriteTiles_SharedBankC_Blob020,0,-7
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob012,-19,-6
    CachedSpritePiece 0x681E,0x0A,SpriteTiles_SharedBankC_Blob003,-30,-16
    CachedSpritePiece 0xE827,0x09,SpriteTiles_SharedBankC_Blob025,-23,2

CachedSpriteFrame_SharedWordTimed_25:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-22,10
    CachedSpritePiece 0x680C,0x06,SpriteTiles_SharedBankC_Blob020,0,-7
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob012,-19,-6
    CachedSpritePiece 0x681E,0x0A,SpriteTiles_SharedBankC_Blob003,-29,-17
    CachedSpritePiece 0xE827,0x09,SpriteTiles_SharedBankC_Blob025,-23,1

SharedWordTimedSpriteMapping_Approach:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_26,0x0009

SpriteTiming_SharedWordTimed_32:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_27,0x000F

SpriteTiming_SharedWordTimed_33:
    SpriteWordLoop SharedWordTimedSpriteMapping_Approach

CachedSpriteFrame_SharedWordTimed_26:
    CachedSpritePiece 0x6800,0x09,SpriteTiles_SharedBankC_Blob024,-25,-13
    CachedSpritePiece 0x6806,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob016,-16,-15
    CachedSpritePiece 0x681E,0x0D,SpriteTiles_SharedBankC_Blob005,-20,9
    CachedSpritePiece 0xE026,0x0D,SpriteTiles_SharedBankC_Blob005,-19,-40

CachedSpriteFrame_SharedWordTimed_27:
    CachedSpritePiece 0x6800,0x09,SpriteTiles_SharedBankC_Blob024,-23,-13
    CachedSpritePiece 0x6806,0x0E,SpriteTiles_SharedBankC_Blob021,4,-17
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob016,-15,-15
    CachedSpritePiece 0x681E,0x0E,SpriteTiles_SharedBankC_Blob004,-25,5
    CachedSpritePiece 0xE02A,0x0E,SpriteTiles_SharedBankC_Blob004,-25,-34

SharedWordTimedSpriteMapping_Rise:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_28,0x000D

SpriteTiming_SharedWordTimed_34:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_29,0x0014

SpriteTiming_SharedWordTimed_35:
    SpriteWordLoop SharedWordTimedSpriteMapping_Rise

CachedSpriteFrame_SharedWordTimed_28:
    CachedSpritePiece 0x6800,0x0B,SpriteTiles_SharedBankC_Blob006,-17,-27
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob025,-22,-7
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-17,-17
    CachedSpritePiece 0x681E,0x07,SpriteTiles_SharedBankC_Blob001,-17,8
    CachedSpritePiece 0xE826,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

CachedSpriteFrame_SharedWordTimed_29:
    CachedSpritePiece 0x6800,0x0B,SpriteTiles_SharedBankC_Blob006,-17,-28
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-20,-8
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-16,-17
    CachedSpritePiece 0x681E,0x0E,SpriteTiles_SharedBankC_Blob004,-22,4
    CachedSpritePiece 0xE82A,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

SharedWordTimedSpriteMapping_RiseContinuation:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_31,0x000B

SpriteTiming_SharedWordTimed_36:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_30,0x001B

SpriteTiming_SharedWordTimed_37:
    SpriteWordLoop SharedWordTimedSpriteMapping_RiseContinuation

CachedSpriteFrame_SharedWordTimed_30:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-10
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-16,-7
    CachedSpritePiece 0x6812,0x0E,SpriteTiles_SharedBankC_Blob014,-12,-16
    CachedSpritePiece 0x681E,0x0E,SpriteTiles_SharedBankC_Blob004,-18,3
    CachedSpritePiece 0xE82A,0x0D,SpriteTiles_SharedBankC_Blob018,8,-15

CachedSpriteFrame_SharedWordTimed_31:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-16
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-24,-14
    CachedSpritePiece 0x6812,0x0F,SpriteTiles_SharedBankC_Blob013,-19,-19
    CachedSpritePiece 0x6822,0x0B,SpriteTiles_SharedBankC_Blob010,-40,-10
    CachedSpritePiece 0xE82E,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

SharedWordTimedSpriteMapping_FlyingBattleshipAuxiliaryRiseContinuation:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_32,0x0013

SpriteTiming_SharedWordTimed_38:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_33,0x000D

SpriteTiming_SharedWordTimed_39:
    SpriteWordLoop SharedWordTimedSpriteMapping_FlyingBattleshipAuxiliaryRiseContinuation

CachedSpriteFrame_SharedWordTimed_32:
    CachedSpritePiece 0x6000,0x0E,SpriteTiles_SharedBankC_Blob009,-23,-19
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-24,-14
    CachedSpritePiece 0x6012,0x0E,SpriteTiles_SharedBankC_Blob014,-16,-14
    CachedSpritePiece 0x601E,0x0D,SpriteTiles_SharedBankC_Blob005,-22,-24
    CachedSpritePiece 0xE826,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

CachedSpriteFrame_SharedWordTimed_33:
    CachedSpritePiece 0x6800,0x0A,SpriteTiles_SharedBankC_Blob002,-8,-4
    CachedSpritePiece 0x6809,0x09,SpriteTiles_SharedBankC_Blob023,-19,-11
    CachedSpritePiece 0x680F,0x04,SpriteTiles_SharedBankC_Blob008,-7,-22
    CachedSpritePiece 0x6011,0x0F,SpriteTiles_SharedBankC_Blob013,-17,-11
    CachedSpritePiece 0x6821,0x0A,SpriteTiles_SharedBankC_Blob007,-23,-23
    CachedSpritePiece 0xE82A,0x0E,SpriteTiles_SharedBankC_Blob021,4,-17

SharedWordTimedSpriteMapping_Alternate:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_34,0x0007

SpriteTiming_SharedWordTimed_40:
    SpriteWordFrame CachedSpriteFrame_SharedWordTimed_35,0x0007

SpriteTiming_SharedWordTimed_41:
    SpriteWordLoop SharedWordTimedSpriteMapping_Alternate

CachedSpriteFrame_SharedWordTimed_34:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-20,-13
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-21,-13
    CachedSpritePiece 0x6812,0x0F,SpriteTiles_SharedBankC_Blob013,-18,-19
    CachedSpritePiece 0x6822,0x0E,SpriteTiles_SharedBankC_Blob004,-29,-5
    CachedSpritePiece 0xE82E,0x0E,SpriteTiles_SharedBankC_Blob022,3,-17

CachedSpriteFrame_SharedWordTimed_35:
    CachedSpritePiece 0x6800,0x0E,SpriteTiles_SharedBankC_Blob009,-20,-14
    CachedSpritePiece 0x680C,0x09,SpriteTiles_SharedBankC_Blob023,-20,-13
    CachedSpritePiece 0x6812,0x0F,SpriteTiles_SharedBankC_Blob013,-17,-19
    CachedSpritePiece 0x6822,0x0E,SpriteTiles_SharedBankC_Blob004,-27,-4
    CachedSpritePiece 0xE82E,0x0E,SpriteTiles_SharedBankC_Blob021,4,-17
