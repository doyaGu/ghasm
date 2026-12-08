/* Native Q14 wave shared by SineTable and CosineTable; word samples. */
    .ifndef GUNSTAR_GNU_TRIG_WAVE_INC
    .set GUNSTAR_GNU_TRIG_WAVE_INC,1

    .equ TrigWave_SamplesPerCycle, 256
    .equ TrigWave_SampleBytes, 2
    .equ TrigWave_QuarterCycleBytes, (TrigWave_SamplesPerCycle/4)*TrigWave_SampleBytes
    /* Wraps an even byte offset into the cycle: lookups index SineTable/CosineTable with it. */
    .equ TrigWave_OffsetMask, (TrigWave_SamplesPerCycle-1)*TrigWave_SampleBytes
    /* Step-aligned cycle wrap masks (4/8/16/32-byte angle quantization). */
    .equ TrigWave_Mask4, TrigWave_OffsetMask&~0x03
    .equ TrigWave_Mask8, TrigWave_OffsetMask&~0x07
    .equ TrigWave_Mask16, TrigWave_OffsetMask&~0x0F
    .equ TrigWave_Mask32, TrigWave_OffsetMask&~0x1F

    .endif
