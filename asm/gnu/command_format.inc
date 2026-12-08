/* Resource command descriptors: opcode.w, source.l, destination.w; $FFFF end. */
    .ifndef GUNSTAR_GNU_COMMAND_FORMAT_INC
    .set GUNSTAR_GNU_COMMAND_FORMAT_INC,1

    .equ CommandOpcode_CopyToRam, 0
    .equ CommandOpcode_CopyToVram, 1
    .equ CommandOpcode_BitstreamToRam, 2
    .equ CommandOpcode_BitstreamToVram, 3
    .equ CommandOpcode_CopyToRamAlias, 4
    .equ CommandOpcode_CopyToVramAlias, 5
    .equ CommandOpcode_ByteTokensToRam, 6
    .equ CommandOpcode_ByteTokensToVram, 7
    .equ CommandOpcode_VramBit, 0
    .equ CommandOpcode_CompressedBit, 1
    .equ CommandOpcode_ByteTokensBit, 2
    .equ CommandControl_ActiveBit, 15
    .equ CommandList_End, 0xFFFF
    .equ CommandDescriptor_Bytes, 8

    .endif
