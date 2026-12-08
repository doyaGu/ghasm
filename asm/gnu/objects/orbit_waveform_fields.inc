/*
 * Public data interface of the longword sine/cosine cycle owned by
 * orbit_waveform_table. Angles index the tables by byte offset, and this
 * wrap mask keeps every wrapped index on a longword entry inside the
 * 32-step cycle. The authored peak is $00030000 (3.0), not a unit-amplitude
 * waveform; a caller shifting by three therefore gets a nominal radius of 24.
 */

    .ifndef GUNSTAR_GNU_OBJECT_ORBIT_WAVEFORM_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_ORBIT_WAVEFORM_FIELDS_INC,1

    .equ LongwordCycleIndexMask, 0x7C

    .endif
