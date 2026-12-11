/* MODULE OWNERSHIP */
/* @module header $000100 $000200 */
/* @region header header $000100 $000200 */
/* END MODULE OWNERSHIP */
/*
 * Fixed-width cartridge metadata for the configured USA release.
 * Edit the ASCII fields here; spaces pad them, with no zero terminators.
 * RomEnd is inclusive. Boot checks words from ResetEntry through that end
 * against the shipped checksum; this matching layer does not recompute it.
 * Backup/modem fields are blank, not active RAM/peripheral descriptors,
 * except that --save-settings declares a small SRAM.
 */
    .section .rom.header,"a",@progbits

    .global RomHeader_Checksum
    .global RomHeader_RomEnd

    .extern __rom_end_inclusive

RomHeader:
RomHeader_ConsoleName:
    .ascii "SEGA GENESIS"
    .fill 16-(.-RomHeader_ConsoleName),1,0x20
RomHeader_Copyright:
    .ascii "(C)SEGA 1993.JUN"
    .fill 16-(.-RomHeader_Copyright),1,0x20
RomHeader_DomesticName:
    .ascii "GUNSTAR HEROES"
    .fill 48-(.-RomHeader_DomesticName),1,0x20
RomHeader_InternationalName:
    .ascii "GUNSTAR HEROES"
    .fill 48-(.-RomHeader_InternationalName),1,0x20
RomHeader_SerialVersion:
    .ascii "GM MK-01077-00"
    .fill 14-(.-RomHeader_SerialVersion),1,0x20
RomHeader_Checksum:
    .2byte 0xFD8C
RomHeader_IoSupport:
    .ascii "J"
    .fill 16-(.-RomHeader_IoSupport),1,0x20
RomHeader_RomStart:
    .4byte 0x00000000
RomHeader_RomEnd:
    .4byte __rom_end_inclusive
RomHeader_RamStart:
    .4byte 0x00FF0000
RomHeader_RamEnd:
    .4byte 0x00FFFFFF
RomHeader_BackupRamMetadata:
    .if GH_SAVE_SETTINGS || GH_PRACTICE
    /* Battery-backed SRAM on odd bytes: the settings save's 32 bytes
     * ($200001..$20003F, extra/save), and with --practice the REPLAY
     * recording after them, 32 KiB in all ($200001..$20FFFF). */
    .ascii "RA"
    .byte 0xF8, 0x20
    .4byte 0x00200001
    .if GH_PRACTICE
    .4byte 0x0020FFFF
    .else
    .4byte 0x0020003F
    .endif
    .else
    .fill 12,1,0x20
    .endif
RomHeader_ModemMetadata:
    .fill 12,1,0x20
RomHeader_Memo:
    .fill 40,1,0x20
RomHeader_Region:
    .ascii "U"
    .fill 16-(.-RomHeader_Region),1,0x20
RomHeader_End:

    /* Reject field overflow before it can move boot's fixed-address inputs. */
    .if RomHeader_Checksum-RomHeader != 0x8E
    .error "ROM header checksum field moved"
    .endif
    .if RomHeader_RomEnd-RomHeader != 0xA4
    .error "ROM header inclusive end field moved"
    .endif
    .if RomHeader_Region-RomHeader != 0xF0
    .error "ROM header region field moved"
    .endif
    .if RomHeader_End-RomHeader != 0x100
    .error "ROM header must be exactly 256 bytes"
    .endif
