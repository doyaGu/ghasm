/* Conventional active-high Mega Drive controller bit positions. */

    .ifndef GUNSTAR_GNU_HARDWARE_INPUT_INC
    .set GUNSTAR_GNU_HARDWARE_INPUT_INC,1

    .equ PadButton_UpBit, 0
    .equ PadButton_DownBit, 1
    .equ PadButton_LeftBit, 2
    .equ PadButton_RightBit, 3
    .equ PadButton_BBit, 4
    .equ PadButton_CBit, 5
    .equ PadButton_ABit, 6
    .equ PadButton_StartBit, 7
    .equ PadButton_ZBit, 8
    .equ PadButton_YBit, 9
    .equ PadButton_XBit, 10
    .equ PadButton_ModeBit, 11
    .equ PadButton_UpMask, 0x0001
    .equ PadButton_DownMask, 0x0002
    .equ PadButton_LeftMask, 0x0004
    .equ PadButton_RightMask, 0x0008
    .equ PadButton_BMask, 0x0010
    .equ PadButton_CMask, 0x0020
    .equ PadButton_AMask, 0x0040
    .equ PadButton_StartMask, 0x0080
    .equ PadButton_ZMask, 0x0100
    .equ PadButton_YMask, 0x0200
    .equ PadButton_XMask, 0x0400
    .equ PadButton_ModeMask, 0x0800
    .equ PadButton_DirectionMask, 0x0F
    .equ PadButton_HorizontalMask, 0x000C
    .equ PadButton_CAndAMask, 0x0060
    .equ PadButton_BCAndAMask, 0x0070
    .equ PadButton_CAndAStartMask, 0x00E0
    .equ PadButton_ActionByteMask, 0x00F0
    .equ PadButton_ActionMask, 0x0FF0
    .equ PadButton_AllMask, 0x0FFF

    .endif
