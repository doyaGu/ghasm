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
    .if GH_OPTIMIZE
    bsr.s  Angle_FromDeltaXY
    .else
    jsr  Angle_FromDeltaXY(pc)
    nop
    .endif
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
/*
 * Fold into the first octant, truncate the slope to 1/256, then restore the
 * quadrant. Axis/diagonal constants are exact; (0,0) returns right ($0000).
 * Word negation of -32768 yields unsigned magnitude $8000. Unsigned compares
 * keep min/max<1 on division paths: no divide by zero or DIVU quotient overflow.
 * For 2 <= max_magnitude <= 329 (all on-screen targets), a bit-exact 3-tier
 * reciprocal LUT + MULU.W replaces DIVU.W; larger magnitudes fall back to DIVU.W.
 * @input D0.w signed X delta; positive right
 * @input D1.w signed Y delta; positive down, same units as X
 * @output D2.w angle ($0000 right, $4000 down); high word unchanged
 * @trash D0 D1 A0
 * @effect reads the local reciprocal/arctangent tables; no RAM/hardware writes
 * @note No uniform public CCR result; D0/D1 high words are path-dependent.
 */
Angle_FromDeltaXY:
    .if GH_OPTIMIZE == 0
    lea.l  ArctangentSlopeTable(pc), a0
    nop
    .endif
    tst.w  d0
    bmi.opt  Angle_FromDeltaXY_LeftHalf
    bne.opt  Angle_FromDeltaXY_RightHalf
    tst.w  d1
    bmi.opt  Angle_FromDeltaXY_Up
    bne.opt  Angle_FromDeltaXY_Down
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
    bmi.opt  Angle_FromDeltaXY_UpperRight
    cmp.w  d0, d1
    bcs.opt  Angle_FromDeltaXY_LowerRight_Shallow
    bne.opt  Angle_FromDeltaXY_LowerRight_Steep
    move.w  #0x2000, d2
    rts
Angle_FromDeltaXY_LowerRight_Shallow:
    clr.w  d2
    .if GH_OPTIMIZE
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_LowerRight_Steep:
    move.w  #0x4001, d2
    exg  d0, d1
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_UpperRight:
    neg.w  d1
    cmp.w  d0, d1
    bcs.s  Angle_FromDeltaXY_UpperRight_Shallow
    bne.s  Angle_FromDeltaXY_UpperRight_Steep
    move.w  #0xe000, d2
    rts
Angle_FromDeltaXY_UpperRight_Shallow:
    move.w  #0x0001, d2
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_UpperRight_Steep:
    move.w  #0xc000, d2
    exg  d0, d1
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_LeftHalf:
    neg.w  d0
    tst.w  d1
    beq.s  Angle_FromDeltaXY_Left
    bmi.s  Angle_FromDeltaXY_UpperLeft
    cmp.w  d0, d1
    bcs.s  Angle_FromDeltaXY_LowerLeft_Shallow
    bne.s  Angle_FromDeltaXY_LowerLeft_Steep
    move.w  #0x6000, d2
    rts
Angle_FromDeltaXY_LowerLeft_Shallow:
    move.w  #0x8001, d2
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_LowerLeft_Steep:
    move.w  #0x4000, d2
    exg  d0, d1
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_UpperLeft:
    neg.w  d1
    cmp.w  d0, d1
    bcs.s  Angle_FromDeltaXY_UpperLeft_Shallow
    bne.s  Angle_FromDeltaXY_UpperLeft_Steep
    move.w  #0xa000, d2
    rts
Angle_FromDeltaXY_UpperLeft_Shallow:
    move.w  #0x8000, d2
    bra.s  Angle_FromDeltaXY_ComputeSlope
Angle_FromDeltaXY_UpperLeft_Steep:
    move.w  #0xc001, d2
    exg  d0, d1

/*
 * Shared slope index: D0.w = max_magnitude (>= 2), D1.w = min_magnitude (1..D0-1),
 * D2.w = base angle | (1 for subtract, 0 for add). Computes D0.w = 2*floor(D1*256/D0).
 */
Angle_FromDeltaXY_ComputeSlope:
    cmpi.w  #145, d0
    bhi.s  Angle_FromDeltaXY_Over145
    cmpi.w  #34, d0
    bcs.s  Angle_FromDeltaXY_TierSmall
    /* Mid tier: 34 <= den <= 145 (scaled by 2^21, >> 13). */
    add.w  d0, d0
    move.w  Angle_RecipTable(pc, d0.w), d0
    mulu.w  d1, d0
    lsl.l  #0x3, d0
    swap  d0
    add.w  d0, d0
    bra.s  Angle_FromDeltaXY_Combine
Angle_FromDeltaXY_Over145:
    cmpi.w  #329, d0
    bhi.s  Angle_FromDeltaXY_SlowDivu
    /* High tier: 146 <= den <= 329 (scaled by 2^23, >> 15). */
    add.w  d0, d0
    move.w  Angle_RecipTable(pc, d0.w), d0
    mulu.w  d1, d0
    add.l  d0, d0
    swap  d0
    add.w  d0, d0
    bra.s  Angle_FromDeltaXY_Combine
Angle_FromDeltaXY_TierSmall:
    /* Small tier: 2 <= den <= 33 (scaled by 2^16, >> 8). */
    add.w  d0, d0
    move.w  Angle_RecipTable(pc, d0.w), d0
    mulu.w  d1, d0
    lsr.w  #0x8, d0
    add.w  d0, d0
    bra.s  Angle_FromDeltaXY_Combine
Angle_FromDeltaXY_SlowDivu:
    .endif
    swap  d1
    clr.w  d1
    divu.w  d0, d1
    lsr.w  #0x8, d1
    add.w  d1, d1
    .if GH_OPTIMIZE
    move.w  d1, d0
Angle_FromDeltaXY_Combine:
    lea.l  ArctangentSlopeTable(pc), a0
    tst.b  d2
    bne.s  Angle_FromDeltaXY_CombineSub
    add.w  (a0, d0.w), d2
    .else
    add.w  (a0, d1.w), d2
    .endif
    rts
    .if GH_OPTIMIZE
Angle_FromDeltaXY_CombineSub:
    subq.w  #0x1, d2
    .else
Angle_FromDeltaXY_LowerRight_Steep:
    move.w  #0x4000, d2
    swap  d0
    clr.w  d0
    divu.w  d1, d0
    lsr.w  #0x8, d0
    add.w  d0, d0
    .endif
    sub.w  (a0, d0.w), d2
    rts
    .if GH_OPTIMIZE

/*
 * 330-word exact reciprocal multipliers for den = 0..329:
 *   den = 2..33:   (num * R) >> 8  == floor(num * 256 / den)
 *   den = 34..145: (num * R) >> 13 == floor(num * 256 / den)
 *   den = 146..329:(num * R) >> 15 == floor(num * 256 / den)
 */
Angle_RecipTable:
    .2byte  0x0000,0x0000,0x8000,0x5500,0x4000,0x3300,0x2AAB,0x2480
    .2byte  0x2000,0x1C6E,0x199A,0x1740,0x1556,0x13AB,0x124A,0x1100
    .2byte  0x1000,0x0F00,0x0E39,0x0D79,0x0CCD,0x0C30,0x0BA3,0x0B20
    .2byte  0x0AAB,0x0A3D,0x09D9,0x097B,0x0925,0x08D4,0x0889,0x0840
    .2byte  0x0800,0x07C0,0xF0F1,0xEA00,0xE38F,0xDD56,0xD795,0xD200
    .2byte  0xCCCD,0xC7C9,0xC30D,0xBE7A,0xBA2F,0xB600,0xB217,0xAE39
    .2byte  0xAAAB,0xA71D,0xA3D8,0xA000,0x9D8A,0x9A8E,0x97B5,0x94ED
    .2byte  0x924A,0x8FB6,0x8D3E,0x8AAB,0x8889,0x864A,0x8422,0x8200
    .2byte  0x8000,0x7E00,0x7C20,0x7A42,0x7879,0x76B6,0x7508,0x735F
    .2byte  0x71C8,0x7000,0x6EB4,0x6D38,0x6BCB,0x6A61,0x6907,0x67AF
    .2byte  0x6667,0x651F,0x63E8,0x62AB,0x6187,0x6000,0x5F42,0x5E28
    .2byte  0x5D18,0x5C00,0x5B06,0x5A00,0x590C,0x5800,0x5727,0x5639
    .2byte  0x5556,0x5472,0x5398,0x52BF,0x51EC,0x511B,0x5051,0x4F88
    .2byte  0x4EC5,0x4E00,0x4D49,0x4C8F,0x4BDB,0x4B27,0x4A7A,0x49CC
    .2byte  0x4925,0x487E,0x47DD,0x473A,0x469F,0x4600,0x456D,0x44D7
    .2byte  0x4445,0x43B2,0x4326,0x4299,0x4211,0x4187,0x4105,0x4080
    .2byte  0x4000,0x3F80,0x3F04,0x3E89,0x3E10,0x3D98,0x3D23,0x3CAE
    .2byte  0x3C3D,0x3BCB,0x3B5D,0x3AEF,0x3A84,0x3A19,0x39B1,0x3949
    .2byte  0x38E4,0x387F,0xE071,0xDEE6,0xDD68,0xDBE6,0xDA75,0xD900
    .2byte  0xD795,0xD628,0xD4C8,0xD365,0xD20E,0xD0B3,0xCF65,0xCE15
    .2byte  0xCCCD,0xCB86,0xCA46,0xC907,0xC7CF,0xC697,0xC566,0xC436
    .2byte  0xC30D,0xC1E2,0xC0C1,0xBFA0,0xBE83,0xBD68,0xBC53,0xBB3E
    .2byte  0xBA2F,0xB920,0xB818,0xB70E,0xB60C,0xB508,0xB40C,0xB30F
    .2byte  0xB217,0xB11E,0xB02D,0xAF3A,0xAE4D,0xAD5E,0xAC77,0xAB8F
    .2byte  0xAAAB,0xA9C8,0xA8E9,0xA800,0xA730,0xA655,0xA57F,0xA493
    .2byte  0xA3D8,0xA305,0xA238,0xA165,0xA0A1,0x9FD8,0x9F12,0x9E4C
    .2byte  0x9D8A,0x9CC8,0x9C0A,0x9B4C,0x9A91,0x99D6,0x9920,0x9862
    .2byte  0x97B5,0x9700,0x9650,0x95A0,0x94F3,0x9445,0x939B,0x92F1
    .2byte  0x924A,0x91A2,0x90FE,0x9058,0x8FB9,0x8F10,0x8E79,0x8DD7
    .2byte  0x8D3E,0x8CA2,0x8C09,0x8B6E,0x8AD9,0x8A3E,0x89AF,0x891B
    .2byte  0x8889,0x87F7,0x8768,0x86D9,0x864C,0x85BF,0x8535,0x84A8
    .2byte  0x8422,0x8399,0x8313,0x828D,0x8209,0x8184,0x8103,0x8000
    .2byte  0x8000,0x7F80,0x7F02,0x7E83,0x7E08,0x7D8A,0x7D12,0x7C97
    .2byte  0x7C20,0x7BA7,0x7B31,0x7AB9,0x7A45,0x79CF,0x795D,0x78E4
    .2byte  0x7879,0x7800,0x7798,0x7728,0x76BA,0x764C,0x75DF,0x7572
    .2byte  0x7508,0x749D,0x7433,0x73CA,0x7362,0x72FA,0x7293,0x722A
    .2byte  0x71C8,0x7160,0x70FF,0x709A,0x7039,0x6FD5,0x6F75,0x6F14
    .2byte  0x6EB4,0x6E55,0x6DF6,0x6D97,0x6D3B,0x6CDD,0x6C81,0x6C24
    .2byte  0x6BCB,0x6B6E,0x6B16,0x6AAB,0x6A64,0x6A0C,0x69B5,0x695D
    .2byte  0x6907,0x68B1,0x685C,0x6800,0x67B3,0x675F,0x670C,0x66B8
    .2byte  0x6667,0x6614,0x65C4,0x6573,0x6523,0x64D3,0x6484,0x6435
    .2byte  0x63E8,0x638F
    .else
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
    .endif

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
 * award and P2 gets its low four BCD digits zeroed. GH_FIX_SHARED_SCORE reloads
 * the award for P2, so a P1 credit then leaves D0 holding it, not D0.w zero.
 * @input D0.l eight valid packed-BCD award digits, not binary points
 * @input A5.l awarding record with recCollisionPolicy credit bits
 * @trash D0 A0 A1
 * @effect adds to selected five-byte scores, caps at 999,999,999, sets each
 *         HUD-refresh bit 1 and writes shared PackedBcdAddScratch
 * @note Any credit clears D0.w; no credit preserves D0/A0/A1. No public CCR.
 *       Score leading nibble must be zero; scratch use is not reentrant.
 */
AwardScore:
    .if GH_FIX_SHARED_SCORE
/* Fix: reload the award after crediting P1, so P2 gets the same points. The
 * BCD adder clears D0.w, and the original passed that to P2 when both players
 * held credit. */
.LFix_SharedScore:
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.s  AwardScore_CheckPlayer2
    bset  #HudRefresh_ScoreBit, Player1HudUpdateFlags.w
    lea.l  Player1ScoreBcdEnd.w, a0
    bsr.s  AwardScore_AddToBcdDigits
    move.l  PackedBcdAddScratch_Digits.w, d0
    fix_pad .LFix_SharedScore, 24
    .else
    btst  #CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    beq.opt  AwardScore_CheckPlayer2
    bset  #HudRefresh_ScoreBit, Player1HudUpdateFlags.w
    lea.l  Player1ScoreBcdEnd.w, a0
    bsr.opt  AwardScore_AddToBcdDigits
    .endif
AwardScore_CheckPlayer2:
    btst  #CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    beq.opt  AwardScore_Return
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
    bcs.opt  AwardScore_Return
    move.l  #0x9999999, (a0)
    move.b  #0x99, PackedBcdCounter_LeastSignificantByteOffset(a0)
AwardScore_Return:
    rts
