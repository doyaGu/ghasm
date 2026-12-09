/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module appearance_script_bank $05639C $056824 */
/* @region structured_data appearance_script_bank $05639C $056824 */
/* END MODULE OWNERSHIP */

/*
 * Shared single-sprite appearance rows consumed by the record services.
 * Native row layout: duration.w, tile attributes.w, size/link.w, packed signed
 * X/Y offsets.w. Those last three words go to record +$0E, +$08 and +$0A;
 * +$08 is NOT a mapping pointer in this view.
 * A negative duration's meaning belongs to the selected handler: hide, retire,
 * rewind to saved head, or follow the next longword. Only the embedded-loop
 * reader consumes a loop address; it must not infer one by peeking at neighbors.
 * Duration uses equality-expiry or negative-expiry timing according to that
 * reader, so the numeric row duration is not a universal visible-frame count.
 * Interior labels may start at a later duration or at its appearance words;
 * a direct frame loader can read the three appearance words without timing.
 * SingleSpriteFrame exposes signed X then Y (the packed-piece format is Y/X).
 * Tiles $480..$57F and $580..$5BF are installed by SharedStage_CommonResourceCommands
 * from the editable compressed_resources_0E6216 atlas; $7FD/$7FE use the shared
 * text_tile_font atlas loaded at $7B4..$7FF. Scene masks and later overwrites
 * still belong to callers; this bank does not upload graphics or set palettes.
 * Keep duration and appearance labels separate: geometry-only loaders stride
 * eight bytes from an appearance label and deliberately skip the next duration.
 *
 * Shared visual-effect cross-reference (native effect_art.c / world_art_*.c / final_combat_art.c):
 *   AppearanceScript_BurstPal0     10-row pal-0 burst ($04B5..$0532; Step_Shared_03 = row-2 32x32 tail)
 *   AppearanceScript_BurstPal0Flicker     12-row flickering pal-0 burst (Step_Shared_04 = row-1 24x24 tail)
 *   AppearanceScript_SparkPal0Fade      5-row shrinking pal-0 spark ($04B5->$053C)
 *   AppearanceScriptStep_DirectionalOrb16Frames 16-facing stride-8 directional orb table ($048A..$0C8D, geometry-only)
 *   AppearanceScript_SmokePuffPal3Short      6-row short pal-3 smoke puff ($654F..$6D61)
 *   AppearanceScript_SmokePuffPal3Large     10-row large pal-3 smoke puff (peaks at 24x24 $6554)
 *   AppearanceScript_SmokePuffPal3Fast      7-row fast pal-3 smoke puff
 *   AppearanceScript_SmallParticlePal3      3-row 8x8 pal-3 small particle ($6565..$6567)
 *   AppearanceScript_ImpactFlashPal0      4-row pal-0 impact flash ($0584..$0595, dur 2/3/4/6)
 *   AppearanceScript_ImpactFlashPal0Fast      4-row fast pal-0 impact flash (dur 1/2/2/1)
 *   AppearanceScript_BurstPal3     10-row pal-3 burst ($64B5..$6532; Step_Shared_06 = +2 geometry table)
 *   AppearanceScript_FontSparkleLoop      2-row looping font-atlas sparkle ($E7FD/$C7FE)
 *   AppearanceScript_FontSparkleOnce      4-row one-shot font-atlas sparkle ($87FD..$E7FE)
 *   AppearanceScript_PulseFlareLoop      4-row zero-duration looping pulsing flare ($64C2/$64B9/$04B5)
 */

    .section .rom.appearance_script_bank,"a",@progbits

    .global AppearanceScript_BurstPal0
    .global AppearanceScriptStep_MuzzleEscortWeaponFamily_01
    .global AppearanceScriptStep_SpaceflightLateSequenceController_02
    .global AppearanceScriptStep_GoldenSilverCombatFamily_01
    .global AppearanceScriptStep_BurstPal0LargeTail
    .global AppearanceScript_BurstPal0Flicker
    .global AppearanceScriptStep_BurstPal0FlickerMediumTail
    .global AppearanceScriptStep_RetargetingOrbitEmitter_01
    .global AppearanceScript_SparkPal0Fade
    .global AppearanceScript_SharedEffectRecordUpdates_01
    .global AppearanceScriptStep_DirectionalOrb16Frames
    .global AppearanceScript_SmokePuffPal3Short
    .global AppearanceScript_SmokePuffPal3Large
    .global AppearanceScript_SmokePuffPal3Fast
    .global AppearanceScript_SmallParticlePal3
    .global AppearanceScript_ImpactFlashPal0
    .global AppearanceScript_ImpactFlashPal0Fast
    .global AppearanceScript_AngleFollowSceneAndProjectileControllers_01
    .global AppearanceScript_BurstPal3
    .global AppearanceScriptStep_BurstPal3Frames
    .global AppearanceScriptStep_SmashDaisakuController_01
    .global AppearanceScriptStep_GoldenSilverCombatFamily_02
    .global AppearanceScriptStep_SpaceflightLateSequenceController_03
    .global AppearanceScriptStep_SpaceflightLateSequenceController_01
    .global AppearanceScript_FontSparkleLoop
    .global AppearanceScript_FontSparkleOnce
    .global AppearanceScript_PulseFlareLoop
    .global AppearanceScriptStep_LinkedCombatAttachedBodyFamily_01
    .global AppearanceScript_LinkedFormationController_01
    .global AppearanceScript_LinkedFormationController_02
    .global AppearanceScriptStep_SceneCountdownController_01
    .global AppearanceScript_SuperGondolaRisingEffectLoop
    .global AppearanceScript_SmashDaisakuArcTrail

    .include "../../gnu/sprite_formats.inc"

AppearanceScript_BurstPal0:
    .2byte  0x0001
AppearanceScriptStep_SpaceflightLateSequenceController_02:
    SingleSpriteFrame 0x04B5, 0x0500, -8, -8
AppearanceScriptStep_GoldenSilverCombatFamily_01:
    .2byte  0x0002
    SingleSpriteFrame 0x04B9, 0x0A00, -12, -12
AppearanceScriptStep_BurstPal0LargeTail:
    .2byte  0x0003
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x04D2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x04E2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x04F2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0502, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0512, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0522, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0532, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_BurstPal0Flicker:
    .2byte  0x0003
    SingleSpriteFrame 0x04B5, 0x0500, -8, -8
AppearanceScriptStep_BurstPal0FlickerMediumTail:
    .2byte  0x0003
    SingleSpriteFrame 0x04B9, 0x0A00, -12, -12
AppearanceScriptStep_RetargetingOrbitEmitter_01:
    .2byte  0x0003
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -16
    .2byte  0x0002
    SingleSpriteFrame 0x04D2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -16
    .2byte  0x0002
    SingleSpriteFrame 0x04E2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -16
    .2byte  0x0002
    SingleSpriteFrame 0x04F2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0502, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0512, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x0522, 0x0F00, -16, -16
    .2byte  0x0002
    SingleSpriteFrame 0x0532, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SparkPal0Fade:
    .2byte  0x0009
    SingleSpriteFrame 0x04B5, 0x0500, -8, -8
    .2byte  0x0007
    SingleSpriteFrame 0x0546, 0x0500, -8, -8
    .2byte  0x0004
    SingleSpriteFrame 0x053E, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x0542, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x053C, 0x0400, -8, -8
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SharedEffectRecordUpdates_01:
    .2byte  0x0001
AppearanceScriptStep_DirectionalOrb16Frames:
    SingleSpriteFrame 0x048A, 0x0800, -10, -2
    .2byte  0x0001
    SingleSpriteFrame 0x048D, 0x0800, -10, -4
    .2byte  0x0001
    SingleSpriteFrame 0x0490, 0x0900, -10, -6
    .2byte  0x0001
    SingleSpriteFrame 0x0496, 0x0500, -9, -7
    .2byte  0x0001
    SingleSpriteFrame 0x049A, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x049E, 0x0500, -7, -9
    .2byte  0x0001
    SingleSpriteFrame 0x04A2, 0x0600, -5, -9
    .2byte  0x0001
    SingleSpriteFrame 0x04A8, 0x0200, -4, -10
    .2byte  0x0001
    SingleSpriteFrame 0x04AB, 0x0200, -2, -10
    .2byte  0x0001
    SingleSpriteFrame 0x0CA8, 0x0200, -6, -9
    .2byte  0x0001
    SingleSpriteFrame 0x0CA2, 0x0600, -12, -9
    .2byte  0x0001
    SingleSpriteFrame 0x0C9E, 0x0500, -10, -8
    .2byte  0x0001
    SingleSpriteFrame 0x0C9A, 0x0500, -9, -8
    .2byte  0x0001
    SingleSpriteFrame 0x0C96, 0x0500, -9, -7
    .2byte  0x0001
    SingleSpriteFrame 0x0C90, 0x0900, -15, -6
    .2byte  0x0001
    SingleSpriteFrame 0x0C8D, 0x0800, -15, -4
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SmokePuffPal3Short:
    .2byte  0x0006
    SingleSpriteFrame 0x654F, 0x0000, -4, -4
    .2byte  0x0006
    SingleSpriteFrame 0x6550, 0x0500, -8, -8
    .2byte  0x0006
    SingleSpriteFrame 0x6D50, 0x0500, -8, -8
    .2byte  0x0006
    SingleSpriteFrame 0x655D, 0x0500, -8, -8
    .2byte  0x0006
    SingleSpriteFrame 0x6561, 0x0500, -8, -8
    .2byte  0x0006
    SingleSpriteFrame 0x6D61, 0x0500, -8, -8
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SmokePuffPal3Large:
    .2byte  0x0006
    SingleSpriteFrame 0x654F, 0x0000, -4, -4
    .2byte  0x0005
    SingleSpriteFrame 0x6550, 0x0500, -8, -8
    .2byte  0x0004
    SingleSpriteFrame 0x6D50, 0x0500, -8, -8
    .2byte  0x0004
    SingleSpriteFrame 0x6554, 0x0A00, -12, -12
    .2byte  0x0004
    SingleSpriteFrame 0x6554, 0x0A00, -12, -12
    .2byte  0x0004
    SingleSpriteFrame 0x6550, 0x0500, -8, -8
    .2byte  0x0004
    SingleSpriteFrame 0x6D50, 0x0500, -8, -8
    .2byte  0x0006
    SingleSpriteFrame 0x655D, 0x0500, -8, -8
    .2byte  0x0006
    SingleSpriteFrame 0x6561, 0x0500, -8, -8
    .2byte  0x0005
    SingleSpriteFrame 0x6561, 0x0500, -8, -8
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SmokePuffPal3Fast:
    .2byte  0x0001
    SingleSpriteFrame 0x6D50, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x6554, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x6554, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x6550, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x6D50, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x655D, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x6561, 0x0500, -8, -8
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SmallParticlePal3:
    .2byte  0x0006
    SingleSpriteFrame 0x6565, 0x0000, -4, -4
    .2byte  0x0006
    SingleSpriteFrame 0x6566, 0x0000, -4, -4
    .2byte  0x0006
    SingleSpriteFrame 0x6567, 0x0000, -4, -4
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_ImpactFlashPal0:
    .2byte  0x0002
    SingleSpriteFrame 0x0584, 0x0500, -8, -8
    .2byte  0x0003
    SingleSpriteFrame 0x0588, 0x0500, -8, -8
    .2byte  0x0004
    SingleSpriteFrame 0x058C, 0x0A00, -12, -12
    .2byte  0x0006
    SingleSpriteFrame 0x0595, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_ImpactFlashPal0Fast:
    .2byte  0x0001
    SingleSpriteFrame 0x0584, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x0588, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x058C, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x0595, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_AngleFollowSceneAndProjectileControllers_01:
    .2byte  0x0002
    SingleSpriteFrame 0x64B5, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x6546, 0x0500, -8, -8
    .2byte  0x0002
    SingleSpriteFrame 0x658C, 0x0A00, -12, -12
    .2byte  0x0002
    SingleSpriteFrame 0x0595, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_BurstPal3:
    .2byte  0x0001
AppearanceScriptStep_BurstPal3Frames:
    SingleSpriteFrame 0x64B5, 0x0500, -8, -8
AppearanceScriptStep_SmashDaisakuController_01:
    .2byte  0x0002
AppearanceScriptStep_Shared_01:
    SingleSpriteFrame 0x64B9, 0x0A00, -12, -12
    .2byte  0x0003
AppearanceScriptStep_Shared_02:
    SingleSpriteFrame 0x64C2, 0x0F00, -16, -16
AppearanceScriptStep_GoldenSilverCombatFamily_02:
    .2byte  0x0003
AppearanceScriptStep_SpaceflightLateSequenceController_03:
    SingleSpriteFrame 0x64D2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x64E2, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x64F2, 0x0F00, -16, -16
    .2byte  0x0003
AppearanceScriptStep_SpaceflightLateSequenceController_01:
    SingleSpriteFrame 0x6502, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x6512, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x6522, 0x0F00, -16, -16
    .2byte  0x0003
    SingleSpriteFrame 0x6532, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative duration; reader owns the exit */

/* Shared two-pose appearance script. $0100 completion-marker children retire
 * at the negative duration; only the embedded-loop reader uses the tail. */
AppearanceScript_FontSparkleLoop:
    .2byte  2
    SingleSpriteFrame 0xE7FD, 0x0000, -4, -4
    .2byte  2
    SingleSpriteFrame 0xC7FE, 0x0100, -4, -8
    .2byte  0xFFFF
    .4byte  AppearanceScript_FontSparkleLoop

AppearanceScript_LinkedFormationController_01:
    .2byte  0x0002
    SingleSpriteFrame 0xE7FE, 0x0100, -4, -8
    .2byte  0x0002
    SingleSpriteFrame 0xC7FD, 0x0000, -4, -4
    .2byte  0x0001
    SingleSpriteFrame 0x058F, 0x0000, -4, -4
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_FontSparkleOnce:
    .2byte  0x0002
    SingleSpriteFrame 0x87FD, 0x0000, -4, -4
    .2byte  0x0002
    SingleSpriteFrame 0xE7FD, 0x0000, -4, -4
    .2byte  0x0004
    SingleSpriteFrame 0x87FE, 0x0100, -4, -8
    .2byte  0x0004
    SingleSpriteFrame 0xE7FE, 0x0100, -4, -8
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_PulseFlareLoop:
    .2byte  0x0000
AppearanceScriptStep_LinkedCombatAttachedBodyFamily_01:
    SingleSpriteFrame 0x64C2, 0x0F00, -16, -16
    .2byte  0x0000
    SingleSpriteFrame 0x64B9, 0x0A00, -12, -12
    .2byte  0x0000
    SingleSpriteFrame 0x04B5, 0x0500, -8, -8
    .2byte  0x0000
    SingleSpriteFrame 0x04B9, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative: resume from */
    .4byte  AppearanceScript_PulseFlareLoop

/* Retained eight-row loop with no source-closed incoming consumer. The local
 * self-loop proves its format, not a scene identity or live runtime use. */
AppearanceScript_Shared_01:
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -14, -16
    .2byte  0x0004
    SingleSpriteFrame 0x04D2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -14
    .2byte  0x0004
    SingleSpriteFrame 0x0CD2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -18, -16
    .2byte  0x0004
    SingleSpriteFrame 0x14D2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -18
    .2byte  0x0004
    SingleSpriteFrame 0x1CD2, 0x0F00, -16, -16
    .2byte  0xFFFF /* negative: resume from */
    .4byte  AppearanceScript_Shared_01

AppearanceScript_LinkedFormationController_02:
    .2byte  0x0001
AppearanceScriptStep_MuzzleEscortWeaponFamily_01:
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x64C2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04C2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x64C2, 0x0F00, -16, -16
    .2byte  0x0001
    SingleSpriteFrame 0x04B9, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x64B9, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x04B9, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x64B9, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x04B5, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x64B5, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x04B5, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x64B5, 0x0500, -8, -8
    .2byte  0xFFFF /* negative duration; reader owns the exit */

AppearanceScript_SuperGondolaRisingEffectLoop:
    .2byte  0x0001
    SingleSpriteFrame 0x6572, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x657B, 0x0A00, -12, -12
    .2byte  0xFFFF /* negative: resume from */
    .4byte  AppearanceScript_SuperGondolaRisingEffectLoop

AppearanceScript_SmashDaisakuArcTrail:
    .2byte  0x0001
    SingleSpriteFrame 0x0572, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x057B, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x1572, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x157B, 0x0A00, -12, -12
    .2byte  0x0001
    SingleSpriteFrame 0x056A, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x056E, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x156A, 0x0500, -8, -8
    .2byte  0x0001
    SingleSpriteFrame 0x156E, 0x0500, -8, -8
AppearanceScriptStep_SceneCountdownController_01:
    .2byte  0x0001
    SingleSpriteFrame 0x0568, 0x0000, -4, -4
    .2byte  0x0001
    SingleSpriteFrame 0x0569, 0x0000, -4, -4
    .2byte  0x0001
    SingleSpriteFrame 0x1568, 0x0000, -4, -4
    .2byte  0x0001
    SingleSpriteFrame 0x1569, 0x0000, -4, -4
    .2byte  0xFFFF /* negative duration; reader owns the exit */
