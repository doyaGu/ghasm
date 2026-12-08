/* Authoritative GNU M68000 vector table. */
/* MODULE OWNERSHIP */
/* @module vectors $000000 $000100 */
/* @region vectors vectors $000000 $000100 */
/* @external ResetEntry $000200 */
/* @external VBlankInterrupt $000BB2 */
/* @external DefaultException_Stop $000440 */
/* @external UnhandledInterrupt_Stop $000444 */
/* @external SoftwareTrap_Stop $000448 */
/* @external BusError_Stop $00044C */
/* @external AddressError_Stop $000450 */
/* @external IllegalInstruction_Stop $000454 */
/* @external DivideByZero_Stop $000458 */
/* @external BoundsCheck_Stop $00045C */
/* @external OverflowTrap_Stop $000460 */
/* @external PrivilegeViolation_Stop $000464 */
/* @external TraceException_Stop $000468 */
/* END MODULE OWNERSHIP */
/*
 * Fixed MC68000 hardware vector table, not the later 68010/68020 map.
 * Reset installs SSP/PC; VBlank enters ROM, while H-Int enters writable RAM
 * initialized by the interrupt owner. Other vectors select original STOP
 * sites, not RTE handlers; their original fallthrough has no return/loop branch.
 * Entries 64..255 would occupy the following header/code, not another table.
 */
    .section .rom.vectors,"a",@progbits

    .include "../gnu/game_ram.inc"

    .extern ResetEntry
    .extern VBlankInterrupt
    .extern DefaultException_Stop
    .extern UnhandledInterrupt_Stop
    .extern SoftwareTrap_Stop
    .extern BusError_Stop
    .extern AddressError_Stop
    .extern IllegalInstruction_Stop
    .extern DivideByZero_Stop
    .extern BoundsCheck_Stop
    .extern OverflowTrap_Stop
    .extern PrivilegeViolation_Stop
    .extern TraceException_Stop

    .4byte SystemStackTop       /* 00: Initial stack pointer */
    .4byte ResetEntry           /* 01: Reset */
    .4byte BusError_Stop        /* 02: Bus error */
    .4byte AddressError_Stop        /* 03: Address error */
    .4byte IllegalInstruction_Stop        /* 04: Illegal instruction */
    .4byte DivideByZero_Stop        /* 05: Division by zero */
    .4byte BoundsCheck_Stop        /* 06: CHK */
    .4byte OverflowTrap_Stop        /* 07: TRAPV */
    .4byte PrivilegeViolation_Stop        /* 08: Privilege violation */
    .4byte TraceException_Stop        /* 09: Trace */
    .4byte DefaultException_Stop        /* 10: Line A emulator */
    .4byte DefaultException_Stop        /* 11: Line F emulator */
    .4byte DefaultException_Stop        /* 12: Reserved */
    .4byte DefaultException_Stop        /* 13: Reserved on MC68000 */
    .4byte DefaultException_Stop        /* 14: Reserved on MC68000 (68010 format error) */
    .4byte DefaultException_Stop        /* 15: Uninitialized interrupt */
    .rept 9
    .4byte DefaultException_Stop        /* 16-24: Reserved/spurious */
    .endr
    .4byte UnhandledInterrupt_Stop        /* 25: Interrupt level 1 */
    .4byte UnhandledInterrupt_Stop        /* 26: Interrupt level 2 */
    .4byte UnhandledInterrupt_Stop        /* 27: Interrupt level 3 */
    .4byte HIntRamEntry         /* 28: Interrupt level 4 */
    .4byte UnhandledInterrupt_Stop        /* 29: Interrupt level 5 */
    .4byte VBlankInterrupt      /* 30: Interrupt level 6 */
    .4byte UnhandledInterrupt_Stop        /* 31: Interrupt level 7 */
    .rept 16
    .4byte SoftwareTrap_Stop        /* 32-47: TRAP #0-#15 */
    .endr
    .rept 16
    .4byte DefaultException_Stop        /* 48-63: Reserved */
    .endr
