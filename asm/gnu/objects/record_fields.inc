/*
 * Shared fields in Gunstar Heroes' 0x60-byte object records.
 *
 * Type-specific unions remain numeric in their owning modules.
 */

    .ifndef GUNSTAR_GNU_OBJECT_RECORD_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_RECORD_FIELDS_INC,1

    /* Pool stride and base-clear extent. Fixed player/A800 storage continues
     * beyond this prefix; clearing it does not reset their extensions. */
    .equ ObjectRecordSize, 0x60
    .equ RecordHandlerEntrySize, 0x04

    .equ recType, 0x00
    .equ recState, 0x04
    /* Standard 4-byte-strided lifecycle states for init/active records. */
    .equ RecState_Init, 0x00
    .equ RecState_Active, 0x04
    /* Object-specific argument copied from a placement record; each routine may interpret it differently. */
    .equ recObjectParameter, 0x06
    .equ recMappingFrame, 0x08
    /* Screen coordinates are 16.16 fixed-point; these names address the
       low-word fractions used when a collision or placement snaps a record. */
    .equ recScreenX, 0x10
    .equ recScreenXFraction, 0x12
    .equ recScreenY, 0x14
    .equ recScreenYFraction, 0x16
    .equ recMotionX, 0x18
    .equ recMotionXFraction, 0x1A
    .equ recMotionY, 0x1C
    .equ recMotionYFraction, 0x1E
    .equ recVitality, 0x24
    .equ recDamage, 0x26
    .equ recAngle, 0x48

    .endif
