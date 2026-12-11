/* Standard Mega Drive controller-port definitions. */

    .ifndef GUNSTAR_GNU_HARDWARE_IO_INC
    .set GUNSTAR_GNU_HARDWARE_IO_INC,1

    .equ IO_VersionPort, 0xA10001
    .equ IO_Version_PalBit, 6 /* 50 Hz console */
    .equ IO_Version_OverseasBit, 7 /* export (non-Japanese) console */
    .equ IO_Version_OverseasMask, 1 << IO_Version_OverseasBit
    .equ IO_Pad1Data, 0xA10003
    .equ IO_Pad2Data, 0xA10005
    .equ IO_ExtData, 0xA10007
    .equ IO_Pad1Control, 0xA10009
    .equ IO_Pad2Control, 0xA1000B
    .equ IO_ExtControl, 0xA1000D
    .equ IO_Pad1SerialTx, 0xA1000F
    .equ IO_Pad2SerialTx, 0xA10011
    .equ IO_ExtSerialTx, 0xA10013
    .equ IO_Pad1SerialRx, 0xA10015
    .equ IO_Pad2SerialRx, 0xA10017
    .equ IO_ExtSerialRx, 0xA10019
    .equ IO_Pad1SerialControl, 0xA1001B
    .equ IO_Pad2SerialControl, 0xA1001D
    .equ IO_ExtSerialControl, 0xA1001F
    .equ IO_Pad1ControlEven, 0xA10008
    .equ IO_Pad2ControlEven, 0xA1000A
    .equ IO_ExtControlEven, 0xA1000C
    .equ IO_Pad_THHigh, 0x40

    .endif
