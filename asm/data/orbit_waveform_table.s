/* MODULE OWNERSHIP */
/* @module orbit_waveform_table $05818C $05822C */
/* @region structured_data sine_cycle_long $05818C $05822C */
/* END MODULE OWNERSHIP */
/*
 * Forty signed 16.16 longwords form a 32-step sine cycle plus eight repeated
 * entries. CosineCycleLong begins eight entries into the same storage, so
 * callers may index both without an extra wrapped lookup. Both entries take
 * a longword-aligned byte offset $00..$7C; LongwordCycleIndexMask describes
 * that domain in the consumers. Peak $00030000 is 3.0, not unit amplitude.
 * Shared effects, impact bursts, emitters and banner children consume it.
 * These are authored samples: entry 16 is $FFFFFFF4 (-12 fixed-point LSBs),
 * not exact zero. Preserve the samples rather than regenerating an ideal sine.
 */

    .section .rom.orbit_waveform_table,"ax",@progbits

    .global SineCycleLong
    .global CosineCycleLong

SineCycleLong:
    .4byte  0x00000000,0x000095D0,0x000125DC,0x0001AAA8
    .4byte  0x00021F0C,0x00027E88,0x0002C580,0x0002F13C

CosineCycleLong:
    .4byte  0x00030000,0x0002F13C,0x0002C580,0x00027E88
    .4byte  0x00021F0C,0x0001AAA8,0x000125DC,0x000095D0
    .4byte  0xFFFFFFF4,0xFFFF6A30,0xFFFEDA24,0xFFFE5558
    .4byte  0xFFFDE0F4,0xFFFD8178,0xFFFD3A80,0xFFFD0EC4
    .4byte  0xFFFD0000,0xFFFD0EC4,0xFFFD3A80,0xFFFD8178
    .4byte  0xFFFDE0F4,0xFFFE5558,0xFFFEDA24,0xFFFF6A30
    .4byte  0x00000000,0x000095D0,0x000125DC,0x0001AAA8
    .4byte  0x00021F0C,0x00027E88,0x0002C580,0x0002F13C
