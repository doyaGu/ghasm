/* MODULE OWNERSHIP */
/* @module shared_math_and_score $0031F2 $003630 */
/* @region m68k_code angle_from_delta_xy $0031F2 $003326 */
/* @region structured_data arctangent_slope_table $003326 $003526 */
/* @region m68k_code integer_square_root $003526 $0035D6 */
/* @region m68k_code award_score $0035D6 $003630 */
/* END MODULE OWNERSHIP */
/*
 * Shared Cartesian angle, integer distance and packed-BCD score services.
 * Angle/distance use integer word deltas or caller-supplied squared distances;
 * score inputs are already BCD. These are synchronous helpers, not object
 * handlers. Only scoring writes shared RAM and requests deferred HUD refresh.
 */

    .section .rom.shared_math_and_score,"ax",@progbits

    .global Angle_FromDeltaXY
    .global IntegerSquareRoot
    .global AwardScore

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/hud.inc"
    .include "../gnu/objects/collision_fields.inc"

    .equ IntegerSquareRoot_SmallMaximum, 0x271
    .equ IntegerSquareRoot_WordLimit, 0x10000
    .equ IntegerSquareRoot_WordPairsMinusOne, 0x7
    .equ IntegerSquareRoot_LongWordPairsMinusOne, 0xd

/*
 * Same angle/CCR behavior as the worker; full input registers are restored.
 * No static caller is currently rooted for this entry.
 * @input D0.w signed X delta
 * @input D1.w signed Y delta
 * @output D2.w angle; incoming high word unchanged
 * @preserve D0 D1 A0
 * @effect no RAM/hardware mutation beyond balanced stack saves
 */
Angle_FromDeltaXY_PreserveInputs:
    movem.l  d0-d1/a0, -(a7)
    jsr  Angle_FromDeltaXY(pc)
    nop
    movem.l  (a7)+, d0-d1/a0
    rts
/*
 * Fold into the first octant, truncate the slope to 1/256, then restore the
 * quadrant. Axis/diagonal constants are exact; (0,0) returns right ($0000).
 * Word negation of -32768 yields unsigned magnitude $8000. Unsigned compares
 * keep min/max<1 on division paths: no divide by zero or DIVU quotient overflow.
 * @input D0.w signed X delta; positive right
 * @input D1.w signed Y delta; positive down, same units as X
 * @output D2.w angle ($0000 right, $4000 down); high word unchanged
 * @trash D0 D1 A0
 * @effect reads the local arctangent table; no persistent RAM/hardware writes
 * @note No uniform public CCR result; D0/D1 high words are path-dependent.
 */
Angle_FromDeltaXY:
    lea.l  ArctangentSlopeTable(pc), a0
    nop
    tst.w  d0
    bmi.w  Angle_FromDeltaXY_LeftHalf
    bne.w  Angle_FromDeltaXY_RightHalf
    tst.w  d1
    bmi.w  Angle_FromDeltaXY_Up
    bne.w  Angle_FromDeltaXY_Down
Angle_FromDeltaXY_Right:
    clr.w  d2
    rts
Angle_FromDeltaXY_Down:
    move.w  #0x4000, d2
    rts
Angle_FromDeltaXY_Up:
    move.w  #0xc000, d2
    rts
Angle_FromDeltaXY_Left:
    move.w  #0x8000, d2
    rts
Angle_FromDeltaXY_RightHalf:
    tst.w  d1
    beq.s  Angle_FromDeltaXY_Right
    bmi.w  Angle_FromDeltaXY_UpperRight
    cmp.w  d0, d1
    bcs.w  Angle_FromDeltaXY_LowerRight_Shallow
    bne.w  Angle_FromDeltaXY_LowerRight_Steep
    move.w  #0x2000, d2
    rts
Angle_FromDeltaXY_LowerRight_Shallow:
    clr.w  d2
    swap  d1
    clr.w  d1
    divu.w  d0, d1
    lsr.w  #0x8, d1
    add.w  d1, d1
    add.w  (a0, d1.w), d2
    rts
Angle_FromDeltaXY_LowerRight_Steep:
    move.w  #0x4000, d2
    swap  d0
    clr.w  d0
    divu.w  d1, d0
    lsr.w  #0x8, d0
    add.w  d0, d0
    sub.w  (a0, d0.w), d2
    rts
Angle_FromDeltaXY_UpperRight:
    neg.w  d1
    cmp.w  d0, d1
    bcs.w  Angle_FromDeltaXY_UpperRight_Shallow
    bne.w  Angle_FromDeltaXY_UpperRight_Steep
    move.w  #0xe000, d2
    rts
Angle_FromDeltaXY_UpperRight_Shallow:
    clr.w  d2
    swap  d1
    clr.w  d1
    divu.w  d0, d1
    lsr.w  #0x8, d1
    add.w  d1, d1
    sub.w  (a0, d1.w), d2
    rts
Angle_FromDeltaXY_UpperRight_Steep:
    move.w  #0xc000, d2
    swap  d0
    clr.w  d0
    divu.w  d1, d0
    lsr.w  #0x8, d0
    add.w  d0, d0
    add.w  (a0, d0.w), d2
    rts
Angle_FromDeltaXY_LeftHalf:
    neg.w  d0
    tst.w  d1
    beq.w  Angle_FromDeltaXY_Left
    bmi.w  Angle_FromDeltaXY_UpperLeft
    cmp.w  d0, d1
    bcs.w  Angle_FromDeltaXY_LowerLeft_Shallow
    bne.w  Angle_FromDeltaXY_LowerLeft_Steep
    move.w  #0x6000, d2
    rts
Angle_FromDeltaXY_LowerLeft_Shallow:
    move.w  #0x8000, d2
    swap  d1
    clr.w  d1
    divu.w  d0, d1
    lsr.w  #0x8, d1
    add.w  d1, d1
    sub.w  (a0, d1.w), d2
    rts
Angle_FromDeltaXY_LowerLeft_Steep:
    move.w  #0x4000, d2
    swap  d0
    clr.w  d0
    divu.w  d1, d0
    lsr.w  #0x8, d0
    add.w  d0, d0
    add.w  (a0, d0.w), d2
    rts
Angle_FromDeltaXY_UpperLeft:
    neg.w  d1
    cmp.w  d0, d1
    bcs.w  Angle_FromDeltaXY_UpperLeft_Shallow
    bne.w  Angle_FromDeltaXY_UpperLeft_Steep
    move.w  #0xa000, d2
    rts
Angle_FromDeltaXY_UpperLeft_Shallow:
    move.w  #0x8000, d2
    swap  d1
    clr.w  d1
    divu.w  d0, d1
    lsr.w  #0x8, d1
    add.w  d1, d1
    add.w  (a0, d1.w), d2
    rts
Angle_FromDeltaXY_UpperLeft_Steep:
    move.w  #0xc000, d2
    swap  d0
    clr.w  d0
    divu.w  d1, d0
    lsr.w  #0x8, d0
    add.w  d0, d0
    sub.w  (a0, d0.w), d2
    rts

/*
 * 256 words: floor(atan(n/256) * 65536/(2*pi)), n=0..255.
 * Reader byte index is 2*floor(min_magnitude*256/max_magnitude), $000..$1FE.
 * Equality bypasses the table for the exact $2000 diagonal.
 */
ArctangentSlopeTable:
    .2byte  0x0000,0x0028,0x0051,0x007A,0x00A2,0x00CB,0x00F4,0x011D
    .2byte  0x0145,0x016E,0x0197,0x01BF,0x01E8,0x0211,0x0239,0x0262
    .2byte  0x028B,0x02B3,0x02DC,0x0304,0x032D,0x0355,0x037E,0x03A6
    .2byte  0x03CE,0x03F7,0x041F,0x0448,0x0470,0x0498,0x04C0,0x04E8
    .2byte  0x0511,0x0539,0x0561,0x0589,0x05B1,0x05D9,0x0601,0x0628
    .2byte  0x0650,0x0678,0x06A0,0x06C7,0x06EF,0x0716,0x073E,0x0765
    .2byte  0x078D,0x07B4,0x07DB,0x0803,0x082A,0x0851,0x0878,0x089F
    .2byte  0x08C6,0x08ED,0x0913,0x093A,0x0961,0x0987,0x09AE,0x09D4
    .2byte  0x09FB,0x0A21,0x0A47,0x0A6D,0x0A94,0x0ABA,0x0AE0,0x0B05
    .2byte  0x0B2B,0x0B51,0x0B77,0x0B9C,0x0BC2,0x0BE7,0x0C0C,0x0C32
    .2byte  0x0C57,0x0C7C,0x0CA1,0x0CC6,0x0CEB,0x0D0F,0x0D34,0x0D58
    .2byte  0x0D7D,0x0DA1,0x0DC6,0x0DEA,0x0E0E,0x0E32,0x0E56,0x0E7A
    .2byte  0x0E9E,0x0EC1,0x0EE5,0x0F08,0x0F2C,0x0F4F,0x0F72,0x0F95
    .2byte  0x0FB8,0x0FDB,0x0FFE,0x1021,0x1044,0x1066,0x1089,0x10AB
    .2byte  0x10CD,0x10EF,0x1111,0x1133,0x1155,0x1177,0x1199,0x11BA
    .2byte  0x11DC,0x11FD,0x121E,0x123F,0x1260,0x1281,0x12A2,0x12C3
    .2byte  0x12E4,0x1304,0x1325,0x1345,0x1365,0x1385,0x13A5,0x13C5
    .2byte  0x13E5,0x1405,0x1424,0x1444,0x1463,0x1483,0x14A2,0x14C1
    .2byte  0x14E0,0x14FF,0x151E,0x153C,0x155B,0x1579,0x1598,0x15B6
    .2byte  0x15D4,0x15F2,0x1610,0x162E,0x164C,0x166A,0x1687,0x16A5
    .2byte  0x16C2,0x16DF,0x16FC,0x1719,0x1736,0x1753,0x1770,0x178C
    .2byte  0x17A9,0x17C5,0x17E2,0x17FE,0x181A,0x1836,0x1852,0x186E
    .2byte  0x188A,0x18A5,0x18C1,0x18DC,0x18F7,0x1913,0x192E,0x1949
    .2byte  0x1964,0x197F,0x1999,0x19B4,0x19CE,0x19E9,0x1A03,0x1A1D
    .2byte  0x1A37,0x1A51,0x1A6B,0x1A85,0x1A9F,0x1AB9,0x1AD2,0x1AEC
    .2byte  0x1B05,0x1B1E,0x1B37,0x1B50,0x1B69,0x1B82,0x1B9B,0x1BB4
    .2byte  0x1BCC,0x1BE5,0x1BFD,0x1C16,0x1C2E,0x1C46,0x1C5E,0x1C76
    .2byte  0x1C8E,0x1CA5,0x1CBD,0x1CD5,0x1CEC,0x1D04,0x1D1B,0x1D32
    .2byte  0x1D49,0x1D60,0x1D77,0x1D8E,0x1DA5,0x1DBB,0x1DD2,0x1DE9
    .2byte  0x1DFF,0x1E15,0x1E2C,0x1E42,0x1E58,0x1E6E,0x1E84,0x1E99
    .2byte  0x1EAF,0x1EC5,0x1EDA,0x1EF0,0x1F05,0x1F1B,0x1F30,0x1F45
    .2byte  0x1F5A,0x1F6F,0x1F84,0x1F99,0x1FAD,0x1FC2,0x1FD7,0x1FEB

/*
 * Unsigned floor square root: 0 returns directly; 1..625 subtract consecutive
 * odd numbers; 626..65535 restore eight bit pairs; larger inputs restore sixteen.
 * The long path widens the remainder for its last two pairs before it can
 * exceed a word. Preserve these widths and the unsigned BLS trial comparison.
 * @input D0.l unsigned radicand, full $00000000..$FFFFFFFF domain
 * @output D0.l zero-extended floor(sqrt(input)), $0000..$FFFF
 * @trash D0 D1 D2 D3 D4
 * @effect no persistent RAM/hardware mutation; stack is balanced
 * @note Zero/small/long paths preserve D1-D4.l. Word path restores their low
 *       words but sign-extends each into the full register via MOVEM.W.
 *       No uniform public CCR result; address registers are preserved.
 */
IntegerSquareRoot:
    tst.l  d0
    beq.s  IntegerSquareRoot_Return
    cmpi.l  #IntegerSquareRoot_WordLimit, d0
    bcc.s  IntegerSquareRoot_Long
    cmpi.w  #IntegerSquareRoot_SmallMaximum, d0
    bhi.s  IntegerSquareRoot_Word
    move.w  d1, -(a7)
    move.w  #0xffff, d1
IntegerSquareRoot_SmallLoop:
    addq.w  #0x2, d1
    sub.w  d1, d0
    bpl.s  IntegerSquareRoot_SmallLoop
    asr.w  #0x1, d1
    move.w  d1, d0
    move.w  (a7)+, d1
IntegerSquareRoot_Return:
    rts
IntegerSquareRoot_Word:
    movem.w  d1-d4, -(a7)
    move.w  #IntegerSquareRoot_WordPairsMinusOne, d4
    clr.w  d1
    clr.w  d2
IntegerSquareRoot_WordLoop:
    add.w  d0, d0
    addx.w  d1, d1
    add.w  d0, d0
    addx.w  d1, d1
    add.w  d2, d2
    move.w  d2, d3
    add.w  d3, d3
    cmp.w  d3, d1
    bls.s  IntegerSquareRoot_WordNext
    addq.w  #0x1, d2
    addq.w  #0x1, d3
    sub.w  d3, d1
IntegerSquareRoot_WordNext:
    dbra  d4, IntegerSquareRoot_WordLoop
    move.w  d2, d0
    movem.w  (a7)+, d1-d4
    rts
IntegerSquareRoot_Long:
    movem.l  d1-d4, -(a7)
    moveq  #IntegerSquareRoot_LongWordPairsMinusOne, d4
    moveq  #0x0, d1
    moveq  #0x0, d2
IntegerSquareRoot_LongLoop:
    add.l  d0, d0
    addx.w  d1, d1
    add.l  d0, d0
    addx.w  d1, d1
    add.w  d2, d2
    move.w  d2, d3
    add.w  d3, d3
    cmp.w  d3, d1
    bls.s  IntegerSquareRoot_LongNext
    addq.w  #0x1, d2
    addq.w  #0x1, d3
    sub.w  d3, d1
IntegerSquareRoot_LongNext:
    dbra  d4, IntegerSquareRoot_LongLoop
    add.l  d0, d0
    addx.w  d1, d1
    add.l  d0, d0
    addx.l  d1, d1
    add.w  d2, d2
    move.l  d2, d3
    add.w  d3, d3
    cmp.l  d3, d1
    bls.s  IntegerSquareRoot_LongBitPair15Done
    addq.w  #0x1, d2
    addq.w  #0x1, d3
    sub.l  d3, d1
IntegerSquareRoot_LongBitPair15Done:
    add.l  d0, d0
    addx.l  d1, d1
    add.l  d0, d0
    addx.l  d1, d1
    add.w  d2, d2
    move.l  d2, d3
    add.l  d3, d3
    cmp.l  d3, d1
    bls.s  IntegerSquareRoot_LongBitPair16Done
    addq.w  #0x1, d2
IntegerSquareRoot_LongBitPair16Done:
    move.w  d2, d0
    movem.l  (a7)+, d1-d4
    rts

/*
 * Credit P1 then P2 by collision-policy bits 7/6, without an active-player test.
 * The adder clears D0.w to seed X=0. If BOTH bits are set, P1 gets the original
 * award and P2 gets its low four BCD digits zeroed. Preserve this asymmetry.
 * @input D0.l eight valid packed-BCD award digits, not binary points
 * @input A5.l awarding record with recCollisionPolicy credit bits
 * @trash D0 A0 A1
 * @effect adds to selected five-byte scores, caps at 999,999,999, sets each
 *         HUD-refresh bit 1 and writes shared PackedBcdAddScratch
 * @note Any credit clears D0.w; no credit preserves D0/A0/A1. No public CCR.
 *       Score leading nibble must be zero; scratch use is not reentrant.
 */
AwardScore:
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.w  AwardScore_CheckPlayer2
    bset  #HudRefresh_ScoreBit, Player1HudUpdateFlags.w
    lea.l  Player1ScoreBcdEnd.w, a0
    bsr.w  AwardScore_AddToBcdDigits
AwardScore_CheckPlayer2:
    btst  #CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    beq.w  AwardScore_Return
    bset  #HudRefresh_ScoreBit, Player2HudUpdateFlags.w
    lea.l  Player2ScoreBcdEnd.w, a0
AwardScore_AddToBcdDigits:
/*
 * Copy the four input bytes below a cleared leading byte, then add all five
 * packed-BCD bytes from least to most significant.  ABCD propagates decimal
 * carry across the chain; a tenth leading digit triggers saturation.
 */
    clr.b  PackedBcdAddScratch_LeadingByte.w
    move.l  d0, PackedBcdAddScratch_Digits.w
    lea.l  PackedBcdAddScratch_End.w, a1
    sub.w  d0, d0
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    cmpi.b  #0x10, (a0)
    bcs.w  AwardScore_Return
    move.l  #0x9999999, (a0)
    move.b  #0x99, PackedBcdCounter_LeastSignificantByteOffset(a0)
AwardScore_Return:
    rts
