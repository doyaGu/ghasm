/*
 * Standard Mega Drive VDP definitions used by GNU assembly modules.
 *
 * GAS reads the .equ constants through .include. GNU sources which use the
 * expression encoders below use C-preprocessor #include instead; lines
 * beginning with # remain comments to direct GAS include users.
 */

#define VDP_RegisterValue(reg,value) (0x8000+(((reg)&0x1F)<<8)+((value)&0xFF))
#define VDP_RegisterPair(reg1,value1,reg2,value2) ((VDP_RegisterValue((reg1),(value1))<<16)+VDP_RegisterValue((reg2),(value2)))
#define VDP_DmaLengthCommands_HighLow(words) ((VDP_RegisterValue(VDP_Reg_DmaLengthHigh,((words)>>8))<<16)+VDP_RegisterValue(VDP_Reg_DmaLengthLow,(words)))
#define VDP_DmaLengthCommands_LowHigh(words) ((VDP_RegisterValue(VDP_Reg_DmaLengthLow,(words))<<16)+VDP_RegisterValue(VDP_Reg_DmaLengthHigh,((words)>>8)))
#define VDP_DmaSourceLowCommand(address) VDP_RegisterValue(VDP_Reg_DmaSourceLow,(((address)>>1)&0xFF))
#define VDP_DmaSourceMidCommand(address) VDP_RegisterValue(VDP_Reg_DmaSourceMid,(((address)>>9)&0xFF))
#define VDP_PlaneARegisterValue(address) (((address)&0xE000)/0x0400)
#define VDP_WindowRegisterValue_H40(address) (((address)&0xF000)/0x0400)
#define VDP_PlaneBRegisterValue(address) (((address)&0xE000)/0x2000)
#define VDP_SpriteTableRegisterValue_H40(address) (((address)&0xFC00)/0x0200)
#define VDP_HScrollTableRegisterValue(address) (((address)&0xFC00)/0x0400)
#define VDP_Command_ReadVRAM(address) ((((address)&0x3FFF)<<16)+(((address)>>14)&0x0003))
#define VDP_Command_ReadCRAM(address) ((((address)&0x007F)<<16)+0x0020)
#define VDP_Command_ReadVSRAM(address) ((((address)&0x007F)<<16)+0x0010)
#define VDP_Command_WriteVRAM(address) (((0x4000+((address)&0x3FFF))<<16)+(((address)>>14)&0x0003))
#define VDP_Command_WriteCRAM(address) ((0xC000+((address)&0x007F))<<16)
#define VDP_Command_WriteVSRAM(address) (((0x4000+((address)&0x007F))<<16)+0x0010)
#define VDP_Command_DmaWriteVRAM(address) (((0x4000+((address)&0x3FFF))<<16)+(((address)>>14)&0x0003)+0x0080)
#define VDP_Command_DmaWriteCRAM(address) (((0xC000+((address)&0x007F))<<16)+0x0080)
#define VDP_Command_DmaWriteVSRAM(address) (((0x4000+((address)&0x007F))<<16)+0x0090)
#define VDP_Command_DmaCopyVRAM(address) (((0x4000+((address)&0x3FFF))<<16)+(((address)>>14)&0x0003)+0x00C0)

    .ifndef GUNSTAR_GNU_HARDWARE_VDP_INC
    .set GUNSTAR_GNU_HARDWARE_VDP_INC,1

    .equ VDP_Data, 0xC00000
    .equ VDP_Control, 0xC00004
    .equ VDP_PSG, 0xC00011
    .equ VDP_AutoIncrement2_DmaSourceWorkRam, 0x8F02977F
    .equ VDP_StatusVBlank, 0x0008
    .equ VDP_Command_WriteCRAM_000A, 0xC00A0000
    .equ VDP_Command_WriteVSRAM_0002, 0x40020010
    .equ VDP_Command_DmaWriteCRAM_0000, 0xC0000080
    .equ VDP_Command_DmaWriteVRAM_0000, 0x40000080
    .equ VDP_DmaMode_VramFill, 0x80

    .equ VDP_Reg_Mode1, 0x00
    .equ VDP_Reg_Mode2, 0x01
    .equ VDP_Reg_PlaneA, 0x02
    .equ VDP_Reg_Window, 0x03
    .equ VDP_Reg_PlaneB, 0x04
    .equ VDP_Reg_SpriteTable, 0x05
    .equ VDP_Reg_Backdrop, 0x07
    .equ VDP_Reg_HIntCounter, 0x0A
    .equ VDP_Reg_ScrollMode, 0x0B
    .equ VDP_Reg_Mode4, 0x0C
    .equ VDP_Reg_HScrollTable, 0x0D
    .equ VDP_Reg_AutoIncrement, 0x0F
    .equ VDP_Reg_PlaneSize, 0x10
    .equ VDP_Reg_WindowHPos, 0x11
    .equ VDP_Reg_WindowVPos, 0x12
    .equ VDP_Reg_DmaLengthLow, 0x13
    .equ VDP_Reg_DmaLengthHigh, 0x14
    .equ VDP_Reg_DmaSourceLow, 0x15
    .equ VDP_Reg_DmaSourceMid, 0x16
    .equ VDP_Reg_DmaSourceHigh, 0x17

    .equ VDP_RegCommandStride, 0x0100
    .equ VDP_RegCommand_Mode1, 0x8000
    .equ VDP_RegCommand_Mode2, 0x8100
    .equ VDP_RegCommand_PlaneA, 0x8200
    .equ VDP_RegCommand_Window, 0x8300
    .equ VDP_RegCommand_PlaneB, 0x8400
    .equ VDP_RegCommand_SpriteTable, 0x8500
    .equ VDP_RegCommand_Backdrop, 0x8700
    .equ VDP_RegCommand_HIntCounter, 0x8A00
    .equ VDP_RegCommand_ScrollMode, 0x8B00
    .equ VDP_RegCommand_Mode4, 0x8C00
    .equ VDP_RegCommand_HScrollTable, 0x8D00
    .equ VDP_RegCommand_AutoIncrement, 0x8F00
    .equ VDP_RegCommand_PlaneSize, 0x9000
    .equ VDP_RegCommand_WindowHPos, 0x9100
    .equ VDP_RegCommand_WindowVPos, 0x9200
    .equ VDP_RegCommand_DmaSourceLow, 0x9500
    .equ VDP_RegCommand_DmaSourceMid, 0x9600
    .equ VDP_RegCommand_DmaSourceHigh, 0x9700
    .equ VDP_RegCommand_DmaLengthLow, 0x9300
    .equ VDP_RegCommand_DmaLengthHigh, 0x9400

    .equ VDP_Mode1_MegaDriveMode, 0x04
    .equ VDP_Mode1_HIntEnabled, 0x10
    .equ VDP_Mode1_HIntEnabledBit, 4
    .equ VDP_Mode1_HIntDisabledMask, 0xEF
    .equ VDP_Mode2_MegaDriveMode, 0x04
    .equ VDP_Mode2_DmaEnabled, 0x10
    .equ VDP_Mode2_VIntEnabled, 0x20
    .equ VDP_Mode2_DisplayEnabled, 0x40
    .equ VDP_Mode2_DmaEnabledBit, 4
    .equ VDP_Mode2_DisplayEnabledBit, 6
    .equ VDP_Mode4_H40, 0x81
    .equ VDP_PlaneSize_64x32, 0x01

    /* Register 11 horizontal/vertical scroll-mode bit indices. */
    .equ VDP_HScroll_WholePlane, 0
    .equ VDP_HScroll_PerTile, 2
    .equ VDP_HScroll_PerLine, 3
    .equ VDP_HScroll_ModeBit0, 0
    .equ VDP_HScroll_ModeBit1, 1
    .equ VDP_VScroll_WholePlane, 0
    .equ VDP_VScroll_PerTwoTiles, 4
    .equ VDP_VScroll_PerTwoTilesBit, 2

    .equ VDP_AutoIncrement_2, 0x8F02
    .equ VDP_AutoIncrement_128, 0x8F80
    .equ VDP_DmaSourceHigh_WorkRam, 0x977F

    .equ VDP_CommandAddressLowMask, 0x3FFF
    .equ VDP_CommandFirstWord_Write, 0x4000
    .equ VDP_CommandSecondWord_Dma, 0x0080
    .equ VDP_Command_WriteCRAM_0000, 0xC0000000
    .equ VDP_Command_WriteVSRAM_0000, 0x40000010

    /* Plane/SAT tile attribute fields and their bit indices. */
    .equ VDP_TileIndexMask, 0x07FF
    .equ VDP_TileAttributeMask, 0xF800
    .equ VDP_TileIndexAndFlipMask, 0x1FFF
    .equ VDP_TilePriority, 0x8000
    .equ VDP_TilePriorityClearMask, 0x7FFF
    .equ VDP_TileHFlipBit, 0x000B
    .equ VDP_TileVFlipBit, 0x000C
    /* The same flips as byte bits of the attribute word's high byte (bset/btst on memory). */
    .equ VDP_TileHFlipHighByteBit, VDP_TileHFlipBit-8
    .equ VDP_TileVFlipHighByteBit, VDP_TileVFlipBit-8
    .equ VDP_TilePriorityHighByteBit, 7
    .equ VDP_TileHFlip, 1<<VDP_TileHFlipBit
    .equ VDP_TileVFlip, 1<<VDP_TileVFlipBit
    .equ VDP_TileHFlipClearMask, ~VDP_TileHFlip&0xFFFF
    .equ VDP_TileVFlipClearMask, ~VDP_TileVFlip&0xFFFF
    .equ VDP_TileFlipMask, VDP_TileHFlip|VDP_TileVFlip
    /* Palette line in bits 14-13; ORing the whole field selects line 3. */
    .equ VDP_TilePalette1, 0x2000
    .equ VDP_TilePalette2, 0x4000
    .equ VDP_TilePalette3, 0x6000
    .equ VDP_TilePaletteClearMask, ~VDP_TilePalette3&0xFFFF

    .endif
