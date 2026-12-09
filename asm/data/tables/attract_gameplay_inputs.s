/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module attract_gameplay_inputs $0625B2 $062892 */
/* @region structured_data attract_input_ancient_ruins $0625B2 $062682 */
/* @region structured_data attract_input_underground_mine $062682 $062722 */
/* @region structured_data attract_input_flying_battleship $062722 $062802 */
/* @region structured_data attract_input_dice_palace $062802 $062892 */
/* END MODULE OWNERSHIP */

/*
 * Four attract-gameplay input recordings consumed by DemoInput_Update.
 * DemoInputRun heldMask,providerCalls emits the active-high mask then its byte
 * run length. Zero and one both last one provider call; neither ends playback.
 * Neutral tails remain executable runs. The caller's countdown/fade or player
 * retirement ends the demo; the reader has no length guard and can cross into
 * the next stream or the adjacent logo code. Preserve these physical borders.
 */

    .section .rom.attract_gameplay_inputs,"a",@progbits
    .include "../../gnu/hardware/input.inc"
    .include "../../gnu/game/demo_inputs.inc"

    .global AttractGameplay_Input_AncientRuins
    .global AttractGameplay_Input_UndergroundMine
    .global AttractGameplay_Input_FlyingBattleship
    .global AttractGameplay_Input_DicePalace

AttractGameplay_InputRecordings:

/* Ancient Ruins opening-forest replay. */
AttractGameplay_Input_AncientRuins:
    DemoInputRun 0, 15
    DemoInputRun PadButton_RightMask, 14
    DemoInputRun PadButton_RightMask|PadButton_BMask, 28
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 157
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 1
    DemoInputRun PadButton_UpMask, 8
    DemoInputRun PadButton_UpMask|PadButton_CMask, 4
    DemoInputRun PadButton_UpMask, 11
    DemoInputRun 0, 13
    DemoInputRun PadButton_DownMask, 12
    DemoInputRun PadButton_DownMask|PadButton_CMask, 7
    DemoInputRun PadButton_DownMask, 9
    DemoInputRun 0, 12
    DemoInputRun PadButton_BMask, 14
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 7
    DemoInputRun PadButton_UpMask|PadButton_BMask, 6
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 6
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 5
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 2
    DemoInputRun PadButton_DownMask|PadButton_BMask, 5
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_RightMask|PadButton_BMask, 6
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 8
    DemoInputRun PadButton_UpMask|PadButton_BMask, 4
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 4
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 1
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 6
    DemoInputRun PadButton_DownMask|PadButton_BMask, 4
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_RightMask|PadButton_BMask, 9
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 5
    DemoInputRun PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_RightMask, 5
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 2
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_CMask, 7
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 3
    DemoInputRun PadButton_RightMask, 1
    DemoInputRun 0, 19
    DemoInputRun PadButton_RightMask, 15
    DemoInputRun PadButton_RightMask|PadButton_CMask, 7
    DemoInputRun PadButton_RightMask, 3
    DemoInputRun PadButton_RightMask|PadButton_CMask, 12
    DemoInputRun PadButton_RightMask, 13
    DemoInputRun PadButton_RightMask|PadButton_BMask, 48
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 5
    DemoInputRun PadButton_RightMask|PadButton_BMask, 28
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 37
    DemoInputRun PadButton_RightMask|PadButton_BMask, 44
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 13
    DemoInputRun PadButton_UpMask|PadButton_BMask, 21
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 9
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 9
    DemoInputRun PadButton_BMask, 7
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 22
    DemoInputRun PadButton_BMask, 4
    DemoInputRun PadButton_RightMask|PadButton_BMask, 41
    DemoInputRun PadButton_RightMask, 2
    DemoInputRun 0, 4
    DemoInputRun PadButton_DownMask, 6
    DemoInputRun PadButton_DownMask|PadButton_BMask, 5
    DemoInputRun PadButton_BMask, 4
    DemoInputRun PadButton_UpMask, 8
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 5
    DemoInputRun PadButton_LeftMask, 1
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 5
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 11
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_UpMask|PadButton_BMask, 4
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 5
    DemoInputRun PadButton_RightMask|PadButton_BMask, 14
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_DownMask|PadButton_BMask, 2
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 4
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 12
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 9
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_DownMask|PadButton_BMask, 3
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_RightMask|PadButton_BMask, 4
    DemoInputRun PadButton_RightMask, 5
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_CMask, 10
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 7
    DemoInputRun PadButton_UpMask, 10
    DemoInputRun PadButton_UpMask|PadButton_BMask, 14
    DemoInputRun PadButton_UpMask, 9
    DemoInputRun PadButton_UpMask|PadButton_CMask, 10
    DemoInputRun PadButton_UpMask, 18
    DemoInputRun 0, 4
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 3
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_CMask, 5
    DemoInputRun PadButton_RightMask|PadButton_CMask, 3
    DemoInputRun PadButton_RightMask, 16
    DemoInputRun PadButton_RightMask|PadButton_BMask, 18
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 4
    DemoInputRun PadButton_DownMask|PadButton_BMask, 5
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 1
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 5
AttractGameplay_Input_AncientRuins_NeutralTail:
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0

    .if (. - AttractGameplay_Input_AncientRuins) != 208
    .error "attract input recording extent changed"
    .endif

/* Underground Mine cart replay. */
AttractGameplay_Input_UndergroundMine:
    DemoInputRun 0, 24
    DemoInputRun PadButton_RightMask, 21
    DemoInputRun 0, 52
    DemoInputRun PadButton_LeftMask, 49
    DemoInputRun 0, 15
    DemoInputRun PadButton_RightMask, 9
    DemoInputRun 0, 172
    DemoInputRun PadButton_RightMask, 6
    DemoInputRun PadButton_DownMask|PadButton_RightMask, 14
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_CMask, 12
    DemoInputRun PadButton_DownMask|PadButton_RightMask, 8
    DemoInputRun PadButton_DownMask, 9
    DemoInputRun PadButton_DownMask|PadButton_LeftMask, 16
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_CMask, 15
    DemoInputRun PadButton_DownMask|PadButton_LeftMask, 14
    DemoInputRun PadButton_LeftMask, 16
    DemoInputRun 0, 39
    DemoInputRun PadButton_RightMask, 3
    DemoInputRun PadButton_RightMask|PadButton_CMask, 1
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_CMask, 5
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 3
    DemoInputRun PadButton_UpMask|PadButton_CMask, 8
    DemoInputRun PadButton_UpMask, 11
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 33
    DemoInputRun PadButton_UpMask, 7
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 2
    DemoInputRun PadButton_RightMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_BMask, 9
    DemoInputRun PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_BMask, 8
    DemoInputRun PadButton_DownMask|PadButton_BMask, 12
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 10
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 6
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 7
    DemoInputRun PadButton_UpMask|PadButton_BMask, 2
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_RightMask|PadButton_BMask, 9
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 7
    DemoInputRun PadButton_DownMask|PadButton_BMask, 7
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 7
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 4
    DemoInputRun PadButton_RightMask|PadButton_BMask, 60
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_UpMask|PadButton_BMask, 2
    DemoInputRun PadButton_UpMask, 6
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 16
    DemoInputRun PadButton_UpMask, 2
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 2
    DemoInputRun PadButton_LeftMask, 7
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 10
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_CMask, 19
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 9
    DemoInputRun PadButton_UpMask, 4
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 10
    DemoInputRun PadButton_RightMask, 16
    DemoInputRun PadButton_RightMask|PadButton_CMask, 14
    DemoInputRun PadButton_RightMask, 25
    DemoInputRun PadButton_UpMask|PadButton_RightMask, 2
    DemoInputRun PadButton_UpMask, 1
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 6
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_CMask, 25
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 20
    DemoInputRun PadButton_UpMask, 2
    DemoInputRun PadButton_UpMask|PadButton_BMask, 1
    DemoInputRun PadButton_BMask, 15
    DemoInputRun PadButton_DownMask|PadButton_BMask, 2
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 11
    DemoInputRun PadButton_RightMask|PadButton_BMask, 5
    DemoInputRun PadButton_RightMask, 3
    DemoInputRun PadButton_DownMask|PadButton_RightMask, 2
    DemoInputRun PadButton_RightMask, 1
    DemoInputRun PadButton_RightMask|PadButton_BMask, 32
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_DownMask|PadButton_BMask, 13
AttractGameplay_Input_UndergroundMine_NeutralTail:
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0

    .if (. - AttractGameplay_Input_UndergroundMine) != 160
    .error "attract input recording extent changed"
    .endif

/* Flying Battleship alternate-entry deck replay. */
AttractGameplay_Input_FlyingBattleship:
    DemoInputRun 0, 14
    DemoInputRun PadButton_RightMask, 88
    DemoInputRun PadButton_RightMask|PadButton_CMask, 7
    DemoInputRun PadButton_RightMask, 7
    DemoInputRun PadButton_RightMask|PadButton_CMask, 14
    DemoInputRun PadButton_RightMask, 10
    DemoInputRun PadButton_RightMask|PadButton_BMask, 25
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 31
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask|PadButton_CMask, 9
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 2
    DemoInputRun PadButton_RightMask|PadButton_BMask, 7
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 19
    DemoInputRun PadButton_RightMask|PadButton_BMask, 6
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 9
    DemoInputRun PadButton_UpMask|PadButton_BMask, 2
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 4
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 10
    DemoInputRun PadButton_BMask, 1
    DemoInputRun PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 21
    DemoInputRun PadButton_RightMask|PadButton_BMask, 18
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 11
    DemoInputRun PadButton_RightMask|PadButton_BMask, 6
    DemoInputRun PadButton_RightMask, 2
    DemoInputRun 0, 8
    DemoInputRun PadButton_RightMask, 14
    DemoInputRun PadButton_RightMask|PadButton_CMask, 13
    DemoInputRun PadButton_RightMask, 7
    DemoInputRun PadButton_RightMask|PadButton_BMask, 6
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 4
    DemoInputRun PadButton_DownMask|PadButton_BMask, 4
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_BMask, 1
    DemoInputRun PadButton_RightMask|PadButton_BMask, 16
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_DownMask|PadButton_BMask, 3
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 2
    DemoInputRun PadButton_DownMask|PadButton_BMask, 1
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_DownMask|PadButton_BMask, 4
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_RightMask|PadButton_BMask, 12
    DemoInputRun PadButton_RightMask, 2
    DemoInputRun PadButton_DownMask|PadButton_RightMask, 3
    DemoInputRun PadButton_DownMask, 7
    DemoInputRun PadButton_DownMask|PadButton_BMask, 6
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_RightMask, 7
    DemoInputRun PadButton_RightMask|PadButton_BMask, 30
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask|PadButton_CMask, 5
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 7
    DemoInputRun PadButton_RightMask|PadButton_BMask, 14
    DemoInputRun PadButton_UpMask|PadButton_BMask, 2
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 8
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask|PadButton_CMask, 11
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 11
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 41
    DemoInputRun PadButton_BMask, 8
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 12
    DemoInputRun PadButton_BMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 16
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_UpMask|PadButton_BMask, 1
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 2
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 26
    DemoInputRun PadButton_LeftMask, 1
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 1
    DemoInputRun PadButton_LeftMask, 3
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 28
    DemoInputRun PadButton_LeftMask, 1
    DemoInputRun 0, 3
    DemoInputRun PadButton_RightMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 13
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 12
    DemoInputRun PadButton_RightMask|PadButton_BMask, 34
    DemoInputRun PadButton_RightMask, 28
    DemoInputRun 0, 1
    DemoInputRun PadButton_LeftMask, 1
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 7
    DemoInputRun PadButton_BMask, 13
    DemoInputRun PadButton_UpMask|PadButton_BMask, 11
    DemoInputRun PadButton_UpMask, 5
    DemoInputRun PadButton_UpMask|PadButton_CMask, 7
    DemoInputRun PadButton_UpMask, 7
    DemoInputRun 0, 10
    DemoInputRun PadButton_DownMask, 7
    DemoInputRun PadButton_DownMask|PadButton_BMask, 10
    DemoInputRun PadButton_DownMask, 9
    DemoInputRun PadButton_RightMask, 8
    DemoInputRun PadButton_RightMask|PadButton_CMask, 11
    DemoInputRun PadButton_RightMask, 12
    DemoInputRun PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_BMask, 16
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 9
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_BMask, 1
    DemoInputRun PadButton_UpMask|PadButton_BMask, 2
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_DownMask|PadButton_BMask, 1
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 2
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 25
    DemoInputRun PadButton_DownMask|PadButton_LeftMask|PadButton_BMask, 3
    DemoInputRun PadButton_DownMask|PadButton_BMask, 5
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_RightMask|PadButton_BMask, 13
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 15
    DemoInputRun PadButton_RightMask|PadButton_BMask, 4
    DemoInputRun PadButton_DownMask|PadButton_RightMask|PadButton_BMask, 6
AttractGameplay_Input_FlyingBattleship_NeutralTail:
    DemoInputRun 0, 0
    DemoInputRun 0, 0

    .if (. - AttractGameplay_Input_FlyingBattleship) != 224
    .error "attract input recording extent changed"
    .endif

/* Dice Palace opening industrial-section replay. */
AttractGameplay_Input_DicePalace:
    DemoInputRun 0, 21
    DemoInputRun PadButton_RightMask, 10
    DemoInputRun PadButton_RightMask|PadButton_BMask, 28
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 76
    DemoInputRun PadButton_RightMask|PadButton_BMask, 30
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 12
    DemoInputRun PadButton_RightMask|PadButton_BMask, 6
    DemoInputRun PadButton_BMask, 12
    DemoInputRun PadButton_RightMask|PadButton_BMask, 3
    DemoInputRun PadButton_UpMask|PadButton_RightMask|PadButton_BMask, 20
    DemoInputRun PadButton_RightMask|PadButton_BMask, 5
    DemoInputRun PadButton_BMask, 21
    DemoInputRun PadButton_RightMask|PadButton_BMask, 19
    DemoInputRun PadButton_BMask, 2
    DemoInputRun PadButton_RightMask|PadButton_BMask, 7
    DemoInputRun PadButton_BMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 7
    DemoInputRun PadButton_BMask, 3
    DemoInputRun PadButton_RightMask|PadButton_BMask, 11
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 7
    DemoInputRun PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_RightMask, 5
    DemoInputRun PadButton_RightMask|PadButton_BMask, 1
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 2
    DemoInputRun PadButton_RightMask, 36
    DemoInputRun PadButton_RightMask|PadButton_BMask, 28
    DemoInputRun PadButton_RightMask, 6
    DemoInputRun PadButton_RightMask|PadButton_BMask, 17
    DemoInputRun PadButton_RightMask, 47
    DemoInputRun PadButton_RightMask|PadButton_BMask, 27
    DemoInputRun PadButton_RightMask|PadButton_BMask|PadButton_CMask, 9
    DemoInputRun PadButton_RightMask|PadButton_BMask, 86
    DemoInputRun PadButton_BMask, 15
    DemoInputRun PadButton_RightMask|PadButton_BMask, 11
    DemoInputRun PadButton_BMask, 7
    DemoInputRun PadButton_RightMask|PadButton_BMask, 17
    DemoInputRun PadButton_BMask, 15
    DemoInputRun PadButton_RightMask|PadButton_BMask, 51
    DemoInputRun PadButton_BMask, 46
    DemoInputRun PadButton_LeftMask|PadButton_BMask, 6
    DemoInputRun PadButton_BMask, 17
    DemoInputRun PadButton_RightMask|PadButton_BMask, 7
    DemoInputRun PadButton_BMask, 10
    DemoInputRun PadButton_BMask|PadButton_CMask, 9
    DemoInputRun PadButton_BMask, 5
    DemoInputRun 0, 3
    DemoInputRun PadButton_RightMask, 10
    DemoInputRun PadButton_RightMask|PadButton_CMask, 8
    DemoInputRun PadButton_RightMask, 4
    DemoInputRun PadButton_RightMask|PadButton_CMask, 12
    DemoInputRun PadButton_RightMask, 33
    DemoInputRun PadButton_RightMask|PadButton_CMask, 7
    DemoInputRun PadButton_RightMask, 4
    DemoInputRun PadButton_RightMask|PadButton_CMask, 38
    DemoInputRun PadButton_RightMask, 4
    DemoInputRun PadButton_UpMask, 1
    DemoInputRun PadButton_LeftMask, 1
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 4
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_CMask, 6
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 5
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_CMask, 55
    DemoInputRun PadButton_UpMask|PadButton_LeftMask, 9
    DemoInputRun PadButton_UpMask|PadButton_LeftMask|PadButton_CMask, 10
AttractGameplay_Input_DicePalace_NeutralTail:
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    DemoInputRun 0, 0
    .if (. - AttractGameplay_Input_DicePalace) != 144
    .error "attract input recording extent changed"
    .endif
