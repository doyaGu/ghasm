/* Standard Mega Drive Z80 bus-control definitions. */

    .ifndef GUNSTAR_GNU_HARDWARE_Z80_INC
    .set GUNSTAR_GNU_HARDWARE_Z80_INC,1

    .equ Z80_RAM, 0xA00000
    .equ Z80_RAM_End, 0xA01FFF
    .equ Z80_RAM_Size, 0x2000
    .equ Z80_BusRequest, 0xA11100
    .equ Z80_Reset, 0xA11200
    .equ Z80_BankRegister, 0xA06000
    .equ Z80_BusRequest_Take, 0x0100
    .equ Z80_BusRequest_Release, 0x0000
    .equ Z80_BusRequest_GrantedBit, 0
    .equ Z80_Reset_Assert, 0x0000
    .equ Z80_Reset_Release, 0x0100
    .equ YM2612_Port0Address, 0xA04000
    .equ YM2612_Port0Data, 0xA04001
    .equ YM2612_Port1Address, 0xA04002
    .equ YM2612_Port1Data, 0xA04003
    .equ YM2612_BusyBit, 7
    /* Offsets from a pointer to Port0Address, also used for port 1 writes. */
    .equ YM2612_Port0DataOffset, 1
    .equ YM2612_Port1AddressOffset, 2
    .equ YM2612_Port1DataOffset, 3
    .equ YM2612_KeyOnOffRegister, 0x28
    .equ YM2612_AllOperatorsOn, 0xf0

    .endif
