/* MODULE OWNERSHIP */
/* @module random_number_generator $003630 $00365A */
/* @region m68k_code random_number_generator $003630 $00365A */
/* END MODULE OWNERSHIP */
/*
 * Shared pseudo-random stream, advanced by VBlank and explicit caller draws.
 * Consumers also read bytes directly from RandomState; it is not a private
 * local draw sequence. A zero state substitutes the fixed seed before stepping.
 */

    .section .rom.random_number_generator,"ax",@progbits
    .global Random_Next

    .include "../gnu/game_ram.inc"

/*
 * For effective input s, p=(41*s) mod 2^32; r=(low16(p)+high16(p)) mod 2^16.
 * Store (r<<16)|low16(p). D0 keeps s's high word, not the product's high word.
 * @input RandomState.l current stream state; zero substitutes $2A6D365A
 * @output D0.l (effective input & $FFFF0000) | r
 * @trash D0
 * @preserve D1
 * @effect advances RandomState; balanced D1 stack save, no hardware writes
 * @note Final MOVE.L restores D1: N/Z describe caller D1.l and V/C=0.
 *       X is the carry from low16(p)+high16(p), not the incoming X.
 */
Random_Next:
    move.l  d1,-(a7)
    move.l  RandomState.w,d1
    bne.s   Random_Next_Update
    move.l  #0x2A6D365A,d1
Random_Next_Update:
    move.l  d1,d0
    asl.l   #2,d1
    add.l   d0,d1
    asl.l   #3,d1
    add.l   d0,d1
    move.w  d1,d0
    swap    d1
    add.w   d1,d0
    move.w  d0,d1
    swap    d1
    move.l  d1,RandomState.w
    move.l  (a7)+,d1
    rts
