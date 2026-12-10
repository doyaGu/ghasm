/* MODULE OWNERSHIP */
/* @module object_record_pools_and_appearance_services $055B6A $05639C */
/* @region structured_data shared_sine_quarter_wave $055B6A $055F6A */
/* @region m68k_code object_record_ce00_allocator $055F6A $055F84 */
/* @region m68k_code object_record_d400_allocator $055F84 $0560DA */
/* @region m68k_code object_record_c980_allocator $0560DA $0560F4 */
/* @region m68k_code appearance_script_services $0560F4 $05639C */
/* END MODULE OWNERSHIP */
/*
 * Shared record allocation, appearance handlers and quarter-wave data.
 * Allocation returns a candidate through Z/A0; only the reclaim path clears
 * storage. The constructor must install the selector and required fields.
 * Appearance handlers preserve A5 and have no public CCR result. They write
 * single-sprite fields, not SAT/VDP output; the common frame pipeline renders
 * and integrates motion. Script-end visibility, retirement and loop behavior
 * belong to the selected handler, not to a guessed marker format.
 */

    .section .rom.object_record_pools_and_appearance_services,"ax",@progbits

    .global SineQuarterWave
    .global FindFreeRecord_CE00
    .global FindFreeRecordAndClearOne_D400
    .global FindFreeRecord_D400
    .global FindFreeRecord_CheckCurrentAndNext23
    .global FindFreeRecord_CheckCurrentAndNext16
    .global FindFreeRecord_CheckCurrentAndNext11
    .global FindFreeRecord_CheckCurrentAndNext8
    .global FindFreeRecord_CheckCurrentAndNext5
    .global FindFreeRecord_CheckCurrentAndNext3
    .global FindFreeRecord_C980
    .global FindFreeRecord_C980_FromA0
    .global AppearanceScript_Step
    .global AppearanceScript_StepFromA0
    .global ScriptedAppearance_Update
    .global ScriptedAppearance_Install
    .global AppearanceScript_StepLooping
    .global GravityFlickerAppearance_Update
    .global FlickeringAppearance_Update
    .global LifetimeRetirement_Update
    .global MaskedScriptAppearance_Update
    .global GravityScriptAppearance_Update
    .global VelocityScriptAppearance_Update
    .global RewindingScriptAppearance_Update
    .global RenderOverrideScriptAppearance_Update
    .global GravityLifetimeScriptAppearance_Update
    .global VelocityLifetimeScriptAppearance_Update
    .global LifetimeScriptAppearance_Update

    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/appearance_record_fields.inc"
    .include "../gnu/hardware/vdp.inc"

/*
 * 512 unsigned word samples: floor($4000 * sin(n * pi / 1024)), n=0..511.
 * Readers use even byte offsets $000..$3FE. The endpoint at pi/2 is omitted;
 * the largest stored value is $3FFF. Spaceflight's sine/cosine folding helpers
 * reflect the index and negate the sample to cover the other quadrants.
 */
SineQuarterWave:
    .2byte  0x0000,0x0032,0x0064,0x0096,0x00C9,0x00FB,0x012D,0x015F
    .2byte  0x0192,0x01C4,0x01F6,0x0228,0x025B,0x028D,0x02BF,0x02F1
    .2byte  0x0323,0x0356,0x0388,0x03BA,0x03EC,0x041E,0x0451,0x0483
    .2byte  0x04B5,0x04E7,0x0519,0x054B,0x057D,0x05AF,0x05E1,0x0613
    .2byte  0x0645,0x0677,0x06A9,0x06DB,0x070D,0x073F,0x0771,0x07A3
    .2byte  0x07D5,0x0807,0x0839,0x086B,0x089C,0x08CE,0x0900,0x0932
    .2byte  0x0964,0x0995,0x09C7,0x09F9,0x0A2A,0x0A5C,0x0A8D,0x0ABF
    .2byte  0x0AF1,0x0B22,0x0B54,0x0B85,0x0BB6,0x0BE8,0x0C19,0x0C4B
    .2byte  0x0C7C,0x0CAD,0x0CDE,0x0D10,0x0D41,0x0D72,0x0DA3,0x0DD4
    .2byte  0x0E05,0x0E36,0x0E67,0x0E98,0x0EC9,0x0EFA,0x0F2B,0x0F5C
    .2byte  0x0F8C,0x0FBD,0x0FEE,0x101F,0x104F,0x1080,0x10B0,0x10E1
    .2byte  0x1111,0x1142,0x1172,0x11A2,0x11D3,0x1203,0x1233,0x1263
    .2byte  0x1294,0x12C4,0x12F4,0x1324,0x1354,0x1383,0x13B3,0x13E3
    .2byte  0x1413,0x1443,0x1472,0x14A2,0x14D1,0x1501,0x1530,0x1560
    .2byte  0x158F,0x15BE,0x15EE,0x161D,0x164C,0x167B,0x16AA,0x16D9
    .2byte  0x1708,0x1737,0x1766,0x1794,0x17C3,0x17F2,0x1820,0x184F
    .2byte  0x187D,0x18AC,0x18DA,0x1908,0x1937,0x1965,0x1993,0x19C1
    .2byte  0x19EF,0x1A1D,0x1A4B,0x1A79,0x1AA6,0x1AD4,0x1B02,0x1B2F
    .2byte  0x1B5D,0x1B8A,0x1BB7,0x1BE5,0x1C12,0x1C3F,0x1C6C,0x1C99
    .2byte  0x1CC6,0x1CF3,0x1D20,0x1D4C,0x1D79,0x1DA6,0x1DD2,0x1DFE
    .2byte  0x1E2B,0x1E57,0x1E83,0x1EB0,0x1EDC,0x1F08,0x1F34,0x1F5F
    .2byte  0x1F8B,0x1FB7,0x1FE2,0x200E,0x2039,0x2065,0x2090,0x20BB
    .2byte  0x20E7,0x2112,0x213D,0x2168,0x2192,0x21BD,0x21E8,0x2212
    .2byte  0x223D,0x2267,0x2292,0x22BC,0x22E6,0x2310,0x233A,0x2364
    .2byte  0x238E,0x23B8,0x23E1,0x240B,0x2434,0x245E,0x2487,0x24B0
    .2byte  0x24DA,0x2503,0x252C,0x2554,0x257D,0x25A6,0x25CF,0x25F7
    .2byte  0x261F,0x2648,0x2670,0x2698,0x26C0,0x26E8,0x2710,0x2738
    .2byte  0x275F,0x2787,0x27AF,0x27D6,0x27FD,0x2824,0x284B,0x2872
    .2byte  0x2899,0x28C0,0x28E7,0x290E,0x2934,0x295A,0x2981,0x29A7
    .2byte  0x29CD,0x29F3,0x2A19,0x2A3F,0x2A65,0x2A8A,0x2AB0,0x2AD5
    .2byte  0x2AFA,0x2B20,0x2B45,0x2B6A,0x2B8E,0x2BB3,0x2BD8,0x2BFC
    .2byte  0x2C21,0x2C45,0x2C6A,0x2C8E,0x2CB2,0x2CD6,0x2CF9,0x2D1D
    .2byte  0x2D41,0x2D64,0x2D88,0x2DAB,0x2DCE,0x2DF1,0x2E14,0x2E37
    .2byte  0x2E5A,0x2E7C,0x2E9F,0x2EC1,0x2EE3,0x2F05,0x2F28,0x2F49
    .2byte  0x2F6B,0x2F8D,0x2FAF,0x2FD0,0x2FF1,0x3013,0x3034,0x3055
    .2byte  0x3076,0x3096,0x30B7,0x30D8,0x30F8,0x3118,0x3138,0x3159
    .2byte  0x3179,0x3198,0x31B8,0x31D8,0x31F7,0x3216,0x3236,0x3255
    .2byte  0x3274,0x3293,0x32B1,0x32D0,0x32EE,0x330D,0x332B,0x3349
    .2byte  0x3367,0x3385,0x33A3,0x33C1,0x33DE,0x33FB,0x3419,0x3436
    .2byte  0x3453,0x3470,0x348C,0x34A9,0x34C6,0x34E2,0x34FE,0x351A
    .2byte  0x3536,0x3552,0x356E,0x3589,0x35A5,0x35C0,0x35DC,0x35F7
    .2byte  0x3612,0x362C,0x3647,0x3662,0x367C,0x3696,0x36B1,0x36CB
    .2byte  0x36E5,0x36FE,0x3718,0x3731,0x374B,0x3764,0x377D,0x3796
    .2byte  0x37AF,0x37C8,0x37E0,0x37F9,0x3811,0x3829,0x3841,0x3859
    .2byte  0x3871,0x3889,0x38A0,0x38B7,0x38CF,0x38E6,0x38FD,0x3913
    .2byte  0x392A,0x3941,0x3957,0x396D,0x3983,0x3999,0x39AF,0x39C5
    .2byte  0x39DA,0x39F0,0x3A05,0x3A1A,0x3A2F,0x3A44,0x3A59,0x3A6D
    .2byte  0x3A82,0x3A96,0x3AAA,0x3ABE,0x3AD2,0x3AE6,0x3AFA,0x3B0D
    .2byte  0x3B20,0x3B34,0x3B47,0x3B59,0x3B6C,0x3B7F,0x3B91,0x3BA3
    .2byte  0x3BB6,0x3BC8,0x3BDA,0x3BEB,0x3BFD,0x3C0E,0x3C20,0x3C31
    .2byte  0x3C42,0x3C53,0x3C63,0x3C74,0x3C84,0x3C95,0x3CA5,0x3CB5
    .2byte  0x3CC5,0x3CD4,0x3CE4,0x3CF3,0x3D02,0x3D12,0x3D21,0x3D2F
    .2byte  0x3D3E,0x3D4D,0x3D5B,0x3D69,0x3D77,0x3D85,0x3D93,0x3DA1
    .2byte  0x3DAE,0x3DBB,0x3DC9,0x3DD6,0x3DE2,0x3DEF,0x3DFC,0x3E08
    .2byte  0x3E14,0x3E21,0x3E2D,0x3E38,0x3E44,0x3E50,0x3E5B,0x3E66
    .2byte  0x3E71,0x3E7C,0x3E87,0x3E92,0x3E9C,0x3EA7,0x3EB1,0x3EBB
    .2byte  0x3EC5,0x3ECE,0x3ED8,0x3EE1,0x3EEB,0x3EF4,0x3EFD,0x3F06
    .2byte  0x3F0E,0x3F17,0x3F1F,0x3F27,0x3F2F,0x3F37,0x3F3F,0x3F47
    .2byte  0x3F4E,0x3F55,0x3F5D,0x3F64,0x3F6A,0x3F71,0x3F78,0x3F7E
    .2byte  0x3F84,0x3F8A,0x3F90,0x3F96,0x3F9C,0x3FA1,0x3FA6,0x3FAC
    .2byte  0x3FB1,0x3FB5,0x3FBA,0x3FBF,0x3FC3,0x3FC7,0x3FCB,0x3FCF
    .2byte  0x3FD3,0x3FD7,0x3FDA,0x3FDE,0x3FE1,0x3FE4,0x3FE7,0x3FE9
    .2byte  0x3FEC,0x3FEE,0x3FF0,0x3FF2,0x3FF4,0x3FF6,0x3FF8,0x3FF9
    .2byte  0x3FFB,0x3FFC,0x3FFD,0x3FFE,0x3FFE,0x3FFF,0x3FFF,0x3FFF

/*
 * Find a zero-selector record in $FFFFCE00..$FFFFD3A0. No slot is cleared.
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, one when the pool is full
 * @trash D0 A0
 * @note Z=1 is the allocation result; A0 is past the pool on failure
 */
FindFreeRecord_CE00:
    movea.w  #ObjectPoolCE00Start, a0
RecordPool_CE00_Probe:
    move.w  recType(a0), d0
    beq.opt  RecordPool_CE00_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #ObjectPoolD400Start, a0
    bmi.opt  RecordPool_CE00_Probe
    moveq  #1, d0
RecordPool_CE00_Return:
    rts

/*
 * First searches $FFFFD400 through FindFreeRecord_D400.  When a free slot is
 * available, it returns that slot without touching any existing record.  Only
 * when the pool is full does it scan for an existing type $0100 or $0104
 * record, clear its twenty-four longwords, and return that reclaimed slot.
 * This is the fixed-population case, used where the effect must not grow.
 * The clear loop leaves D0.w=-1 and clobbers D1/A1, although its last zero
 * store leaves Z=1; callers must test Z rather than assuming D0 is zero.
 * @output A0.l free or reclaimed record only when Z=1
 * @output D0.w zero for a free slot, -1 after reclaim, one on failure
 * @trash D0 D1 A0 A1
 * @effect may clear one existing $0100/$0104 record in the D400 pool
 * @note Z=1 on either success path; Z=0 only if no free or reclaimable slot exists
 */
FindFreeRecordAndClearOne_D400:
    bsr.opt  FindFreeRecord_D400
    beq.opt  RecordPool_D400_Reclaim_Return
    movea.w  #ObjectPoolD400Start, a0
RecordPool_D400_ReclaimableProbe:
    cmpi.w  #ObjectSelector_ScriptedAppearance, recType(a0)
    beq.opt  RecordPool_D400_ClearReclaimable
    cmpi.w  #ObjectSelector_GravityScriptAppearance, recType(a0)
    beq.opt  RecordPool_D400_ClearReclaimable
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #ObjectPoolDE80Start, a0
    bmi.opt  RecordPool_D400_ReclaimableProbe
    moveq  #1, d0
RecordPool_D400_Reclaim_Return:
    rts
RecordPool_D400_ClearReclaimable:
    movea.w  a0, a1
    move.w  #0x17, d0
    moveq  #0, d1
RecordPool_D400_ClearReclaimableLoop:
    move.l  d1, (a1)+
    dbra  d0, RecordPool_D400_ClearReclaimableLoop
    rts

/*
 * The same search as FindFreeRecord_CE00 over $FFFFD400, but unrolled
 * twenty-eight times instead of looped: $FFFFD400..$FFFFDE20. Narrow public
 * entries below accept A0 and test the current slot plus their named number
 * of successors; they do not enforce a main-pool boundary.
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 * @note On full search A0 remains the final candidate ($FFFFDE20)
 */
FindFreeRecord_D400:
    movea.w  #ObjectPoolD400Start, a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot01:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot02:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot03:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot04:
    lea.l  ObjectRecordSize(a0), a0
/*
 * Tests A0 itself and at most twenty-three following records.  The linked
 * formation family at selector $023C supplies $FFFFD580, making the effective
 * range $D580..$DE20.
 * @input A0.l first candidate record
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 */
FindFreeRecord_CheckCurrentAndNext23:
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot05:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot06:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot07:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot08:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot09:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot0A:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot0B:
    lea.l  ObjectRecordSize(a0), a0
/*
 * Tests A0 itself, then at most sixteen following $60-byte records.  The
 * angle-follow formation at selector $0488 supplies $FFFFD820, making the
 * effective range $D820..$DE20.
 * @input A0.l first candidate record
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 */
FindFreeRecord_CheckCurrentAndNext16:
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot0C:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot0D:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot0E:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot0F:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot10:
    lea.l  ObjectRecordSize(a0), a0
/*
 * Tests A0 itself and at most eleven following records. The Ancient Ruins bee
 * hive at selector $0168 supplies $FFFFDA00 when emitting bees, making the
 * effective range $DA00..$DE20.
 * @input A0.l first candidate record
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 */
FindFreeRecord_CheckCurrentAndNext11:
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot11:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot12:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot13:
    lea.l  ObjectRecordSize(a0), a0
/*
 * Tests A0 itself and at most eight following records.  The linked formation
 * helper at selector $035C supplies $FFFFD400, making the deliberately
 * shortened range $D400..$D700.
 * @input A0.l first candidate record
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 */
FindFreeRecord_CheckCurrentAndNext8:
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot14:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot15:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot16:
    lea.l  ObjectRecordSize(a0), a0
/*
 * Tests A0 and five following records.  Type $050C supplies $FFFFDC40.
 * @input A0.l first candidate record
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 */
FindFreeRecord_CheckCurrentAndNext5:
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot17:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot18:
    lea.l  ObjectRecordSize(a0), a0
/*
 * Tests A0 and three following records.  Callers use $FFFFDD00 and
 * $FFFFDE80, yielding four-record fixed sub-pools.
 * @input A0.l first candidate record
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, final occupied selector when full
 * @trash D0 A0
 * @note Z=1 is the allocation result; no slot is cleared
 */
FindFreeRecord_CheckCurrentAndNext3:
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot19:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot1A:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.opt  FindFreeRecord_Full
FindFreeRecord_D400_FromSlot1B:
    lea.l  ObjectRecordSize(a0), a0
    move.w  recType(a0), d0
    beq.w  FindFreeRecord_Full
FindFreeRecord_Full:
    rts

/*
 * Search $FFFFC980..$FFFFDFA0 for a zero selector, or enter at FromA0
 * with a later first candidate. Neither entry clears a record.
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, one when no free record remains
 * @trash D0 A0
 * @note Z=1 is the allocation result
 */
FindFreeRecord_C980:
    movea.w  #FixedRecordC980, a0
/*
 * Search from a caller-supplied aligned record through $FFFFDFA0.
 * The first candidate is probed BEFORE the stop check. An A0 at/above $E000
 * can therefore succeed outside the pool; callers must enforce the input bound.
 * DualOrbitLinkedRecords' second search advances the first candidate by $60
 * without checking this bound. GH_FIX_POOL_BOUND checks the bound first.
 * @input A0.l first candidate record below $FFFFE000
 * @output A0.l free record only when Z=1
 * @output D0.w zero on success, one when no free record remains
 * @trash D0 A0
 * @note Z=1 is the allocation result; A0 is past the pool on failure
 */
FindFreeRecord_C980_FromA0:
    .if GH_FIX_POOL_BOUND
/* Fix: test the bound before the first probe too. The original probed the
 * first candidate unchecked, so a search starting at $E000 (Seven Force's
 * second orbit record after $DFA0) "found" sprite-table RAM. The optimized
 * build checks once at entry and keeps its loop; the vanilla layout has no
 * room for that, so it tests at the top of the loop. */
.LFix_PoolBound:
    .if GH_OPTIMIZE
    cmpa.w  #MainObjectPoolEnd, a0
    bpl.s  RecordPool_C980_Full
RecordPool_C980_Probe:
    move.w  recType(a0), d0
    beq.s  RecordPool_C980_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #MainObjectPoolEnd, a0
    bmi.s  RecordPool_C980_Probe
    .else
RecordPool_C980_Probe:
    cmpa.w  #MainObjectPoolEnd, a0
    bpl.s  RecordPool_C980_Full
    move.w  recType(a0), d0
    beq.s  RecordPool_C980_Return
    lea.l  ObjectRecordSize(a0), a0
    bra.s  RecordPool_C980_Probe
    .endif
RecordPool_C980_Full:
    moveq  #1, d0
RecordPool_C980_Return:
    rts
    fix_pad .LFix_PoolBound, 22
    .else
RecordPool_C980_Probe:
    move.w  recType(a0), d0
    beq.opt  RecordPool_C980_Return
    lea.l  ObjectRecordSize(a0), a0
    cmpa.w  #MainObjectPoolEnd, a0
    bmi.opt  RecordPool_C980_Probe
    moveq  #1, d0
RecordPool_C980_Return:
    rts
    .endif

/*
 * Equality-timed stepper used by the random burst's own appearance. Decrement
 * the word timer and load only at zero, not when negative. An incoming zero
 * therefore wraps and waits 65536 calls; producers must seed a positive timer.
 * Negative row duration clears visibility only, leaving motion/selector alive.
 * @input A5.l record with +$4C timer and +$48 next duration-word cursor
 * @trash D0 A0
 * @effect advances single-sprite appearance or hides at terminal duration
 */
AppearanceScript_Step:
    subq.w  #0x1, AppearanceRecord_FrameTimer(a5)
    bne.opt  AppearanceScript_Step_WaitForFrame
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
/*
 * Direct install bypasses countdown; the orbs supply the first duration word.
 * @input A5.l appearance record
 * @input A0.l row duration address
 * @trash D0 A0
 * @effect loads timer/tile/size/packed offsets, advances cursor, or hides at end
 */
AppearanceScript_StepFromA0:
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    bmi.opt  AppearanceScript_Step_HideOnEnd
    move.w  (a0)+, d0
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    or.w  (SceneWorkspace8000+0x8A).w, d0
    move.w  d0, recTileAttributes(a5)
AppearanceScript_Step_WaitForFrame:
    rts
AppearanceScript_Step_HideOnEnd:
    andi.w  #RecControl_RenderEnabledClearMask, recRenderState(a5)
    rts
/*
 * Packed mapping variant: gravity applies even on the install frame.
 * @input A5.l record with phase and producer-supplied packed mapping/motion
 * @trash D0 D1
 * @effect adds $4000 Y motion, then runs FlickeringAppearance_Update
 */
GravityFlickerAppearance_Update:
    addi.l  #0x4000, recMotionY(a5)
/*
 * This is a renderer-timed packed mapping, NOT an appearance row script.
 * Phase 0 installs $ED00 and seeds word mapping timing with the TILE word
 * $0480 OR scene mask $808A, rather than zero. Preserve that shipped behavior.
 * Later negative mapping timing retires; with two players visibility alternates
 * by record-address bit 5 and frame bit 0. With fewer players leave it unchanged.
 * @input A5.l record with phase +$04 and packed mapping +$08
 * @trash D0 D1
 * @effect installs mapping controls, flashes with two players, or retires
 */
FlickeringAppearance_Update:
    move.w  AppearanceRecord_LifecyclePhase(a5), d0
    bne.opt  FlickeringAppearance_Animate
    addq.w  #0x1, AppearanceRecord_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
    move.w  #0x480, d0
    or.w  (SceneWorkspace8000+0x8A).w, d0
    move.w  d0, recTileAttributes(a5)
    move.w  d0, recWordMappingTimer(a5)
    rts
FlickeringAppearance_Animate:
    move.w  recWordMappingTimer(a5), d0
    bpl.opt  FlickeringAppearance_SelectFrame
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
FlickeringAppearance_SelectFrame:
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.opt  FlickeringAppearance_Return
    move.w  SceneFrameCounter.w, d1
    move.w  a5, d0
    btst  #0x5, d0
    bne.opt  FlickeringAppearance_SelectPlayerTwoFrame
    btst  #0x0, d1
    beq.opt  FlickeringAppearance_SelectDefaultFrame
    move.w  #RecControl_TimedMapping|RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    rts
/* No fall-through from this handler reaches the following shipped fragment. */
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    rts
FlickeringAppearance_SelectPlayerTwoFrame:
    btst  #0x0, d1
    bne.opt  FlickeringAppearance_SelectDefaultFrame
    move.w  #RecControl_TimedMapping|RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    rts
FlickeringAppearance_SelectDefaultFrame:
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
FlickeringAppearance_Return:
    rts
/*
 * Delayed appearance, not immediate retirement.
 * @input A5.l record with script +$48 and delay +$50
 * @preserve D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect enables hidden XY/camera motion; negative decremented WORD retypes to $0100,
 *         resets phase and lets the NEXT dispatch install the appearance
 * @note Delay wraps: $8000 becomes $7FFF without handoff; zero becomes $FFFF.
 * @note NZVC from decrement, or final selector MOVE on handoff; X from decrement.
 * @note No record clear, allocation, queue or hardware write; stack balanced.
 */
LifetimeRetirement_Update:
    move.w  #RecControl_ApplyMotionX|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    subq.w  #0x1, LifetimeRetirement_LifetimeTimer(a5)
    bpl.opt  LifetimeRetirement_Return
    move.w  #0x0, AppearanceRecord_LifecyclePhase(a5)
    move.w  #ObjectSelector_ScriptedAppearance, recType(a5)
LifetimeRetirement_Return:
    rts
/*
 * @input A5.l ordinary scripted-appearance record
 * @trash D0 A0
 * @effect runs install/step, then clears camera-linked control on resulting flags
 */
MaskedScriptAppearance_Update:
    bsr.opt  ScriptedAppearance_Update
    andi.w  #RecControl_CameraLinkedClearMask, recRenderState(a5)
    rts
/*
 * @input A5.l ordinary scripted-appearance record with Y motion
 * @trash D0 A0
 * @effect adds $4000 Y motion even on install/retirement frame, then install/step
 */
GravityScriptAppearance_Update:
    addi.l  #0x4000, recMotionY(a5)
    bra.opt  ScriptedAppearance_Update
/*
 * @input A5.l ordinary scripted appearance with signed motion deltas +$58/+$5C
 * @trash D0 A0
 * @effect accelerates both motion fields before install/step, including expiry
 */
VelocityScriptAppearance_Update:
    move.l  AppearanceRecord_MotionDeltaX(a5), d0
    add.l  d0, recMotionX(a5)
    move.l  AppearanceRecord_MotionDeltaY(a5), d0
    add.l  d0, recMotionY(a5)
/*
 * Phase 0 sets priority $B0 and installs the first row; any nonzero phase
 * equality-steps the cursor. Row duration must be positive for normal playback.
 * A later negative duration marks retirement, unlike the visibility-only helper.
 * @input A5.l record with phase +$04 and duration-first script cursor +$48
 * @trash D0 A0
 * @effect installs single-sprite rendering or advances script/marks retirement
 */
ScriptedAppearance_Update:
    move.w  AppearanceRecord_LifecyclePhase(a5), d0
    bne.opt  AppearanceScript_StepRetireOnEnd
    addq.w  #0x1, AppearanceRecord_LifecyclePhase(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
/*
 * Direct install does NOT change phase or priority. Pinky Roader and linked
 * hitboxes set both before calling; callers must leave phase nonzero to step.
 * First row is loaded unconditionally: terminal durations are not valid heads.
 * @input A5.l record with +$48 pointing at a complete first appearance row
 * @trash D0 A0
 * @effect installs $8D00, first row and next cursor; keeps supplied phase/priority
 */
ScriptedAppearance_Install:
    move.w  #RecControl_RenderMovingCamera, recRenderState(a5)
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    rts

/*
 * Like AppearanceScript_Step but a negative duration sets recRenderState(a5) to
 * $1000, retiring the record instead of just clearing a bit.
 */
AppearanceScript_StepRetireOnEnd:
    subq.w  #0x1, AppearanceRecord_FrameTimer(a5)
    bne.opt  AppearanceScript_StepRetireOnEnd_WaitForFrame
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    bmi.opt  AppearanceScript_StepRetireOnEnd_RetireRecord
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
AppearanceScript_StepRetireOnEnd_WaitForFrame:
    rts
AppearanceScript_StepRetireOnEnd_RetireRecord:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts

/*
 * Selectors $0108/$010C save a head at +$50 on phase-0 install. Equality-timed
 * row stepping rewinds to that head on negative duration, without following an
 * embedded longword. The first row must be a complete positive-duration row.
 * @input A5.l record with phase +$04 and duration-first head +$48
 * @trash D0 A0
 * @effect installs or loops appearance; no normal local retirement path
 */
RewindingScriptAppearance_Update:
    move.w  AppearanceRecord_LifecyclePhase(a5), d0
    bne.opt  RewindingScriptAppearance_Animate
    addq.w  #0x1, AppearanceRecord_LifecyclePhase(a5)
    move.w  #RecControl_RenderMovingCamera, recRenderState(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.l  a0, AppearanceRecord_ScriptHead(a5)
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    rts
RewindingScriptAppearance_Animate:
    subq.w  #0x1, AppearanceRecord_FrameTimer(a5)
    bne.opt  RewindingScriptAppearance_Return
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    bpl.opt  RewindingScriptAppearance_LoadFrame
    move.l  AppearanceRecord_ScriptHead(a5), AppearanceRecord_ScriptCursor(a5)
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
RewindingScriptAppearance_LoadFrame:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
RewindingScriptAppearance_Return:
    rts
/* No fall-through from this handler reaches the following shipped fragment. */
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
/*
 * Retargeting/polar constructors supply the template: ordinary script end
 * ($1000) wins; otherwise replace control flags and clear tile-attribute bit 15.
 * @input A5.l ordinary scripted appearance and +$54 render-state template
 * @trash D0 A0
 * @effect installs/steps appearance, then reapplies template unless retired
 */
RenderOverrideScriptAppearance_Update:
    jsr  ScriptedAppearance_Update(pc)
    cmpi.w  #RecControl_Retire, recRenderState(a5)
    beq.opt  RenderOverrideScriptAppearance_Return
    move.w  RenderOverrideRecord_RenderState(a5), recRenderState(a5)
    andi.w  #VDP_TilePriorityClearMask, recTileAttributes(a5)
RenderOverrideScriptAppearance_Return:
    rts
/*
 * @input A5.l lifetime appearance with Y motion
 * @trash D0 A0
 * @effect adds $4000 Y motion before lifetime install/step, including expiry
 */
GravityLifetimeScriptAppearance_Update:
    addi.l  #0x4000, recMotionY(a5)
    bra.opt  LifetimeScriptAppearance_Update
/*
 * @input A5.l lifetime appearance with signed motion deltas +$58/+$5C
 * @trash D0 A0
 * @effect accelerates X/Y motion before lifetime install/step, including expiry
 */
VelocityLifetimeScriptAppearance_Update:
    move.l  AppearanceRecord_MotionDeltaX(a5), d0
    add.l  d0, recMotionX(a5)
    move.l  AppearanceRecord_MotionDeltaY(a5), d0
    add.l  d0, recMotionY(a5)
/*
 * Phase 0 installs first row and ORs visibility into producer-supplied flags.
 * Subsequent calls decrement whole-script lifetime +$4E first; negative retires
 * before frame stepping. A zero lifetime therefore expires on the first live
 * tick; install itself consumes no lifetime. Row timing uses negative expiry.
 * @input A5.l record with phase, complete first row +$48 and whole lifetime +$4E
 * @trash D0 A0
 * @effect installs or counts down/loops appearance; expires to $1000 retirement
 */
LifetimeScriptAppearance_Update:
    move.w  AppearanceRecord_LifecyclePhase(a5), d0
    bne.opt  LifetimeScriptAppearance_Animate
    addq.w  #0x1, AppearanceRecord_LifecyclePhase(a5)
    move.b  #0xb0, recRenderPriorityBucket(a5)
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    rts
LifetimeScriptAppearance_Animate:
    subq.w  #0x1, AppearanceRecord_LifetimeTimer(a5)
    bmi.opt  LifetimeScriptAppearance_RetireRecord

/*
 * Looping row stepper. Linked/polar/minion callers and the enclosing lifetime
 * handler own retirement; this entry never decrements +$4E or changes control.
 * Decrement the frame timer at word width, then load only when its N bit is
 * set. Zero loads this call; $8000 wraps to $7FFF and waits. Nonnegative row
 * duration N lasts N+1 calls between loads.
 * A negative duration follows its embedded longword ONCE. The target must be
 * a complete row: even a negative target duration is installed, not redirected
 * again. Neither pointer nor row is bounds-checked.
 * @input A5.l record with +$4C frame timer and +$48 duration-first cursor
 * @trash D0 A0
 * @effect updates timer/appearance and cursor; follows loop pointer, never retires
 * @note Wait preserves all GP; load returns A0/cursor just past the row and
 *       D0.w=scene tile mask (high word retained). Other GP and upper SR survive.
 *       X comes from timer subtraction; NZVC from subtraction on wait, final
 *       tile-word OR on load. No public success flag or queue/hardware writes.
 */
AppearanceScript_StepLooping:
    subq.w  #0x1, AppearanceRecord_FrameTimer(a5)
    bpl.opt  AppearanceScript_StepLooping_WaitForFrame
    movea.l  AppearanceRecord_ScriptCursor(a5), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
    bpl.opt  AppearanceScript_StepLooping_LoadFrame
    movea.l  (a0), a0
    move.w  (a0)+, AppearanceRecord_FrameTimer(a5)
AppearanceScript_StepLooping_LoadFrame:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, AppearanceRecord_ScriptCursor(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
AppearanceScript_StepLooping_WaitForFrame:
    rts
LifetimeScriptAppearance_RetireRecord:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
