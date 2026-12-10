/* MODULE OWNERSHIP */
/* @module spaceflight_plane_b_scroll_controller $0497C2 $049B4A */
/* @region m68k_code plane_b_scroll_controller_update $0497C2 $0497E4 */
/* @region pointer_table plane_b_scroll_controller_line_scroll_phase_table $0497E4 $049800 */
/* @region m68k_code plane_b_scroll_controller_initialize_phase $049800 $049848 */
/* @region palette plane_b_scroll_controller_palette_triple $049848 $04984E */
/* @region m68k_code plane_b_scroll_controller_line_scroll_phases $04984E $049A3E */
/* @region structured_data plane_b_scroll_controller_scroll_waveform $049A3E $049A5E */
/* @region m68k_code plane_b_scroll_controller_spawn_and_tile_helpers $049A5E $049B4A */
/* @external FindFreeRecord_C800 $01ABAC */
/* @external ImmediateCommandInterpreter_Run $0022DE */
/* @external PlacementSpawnCycleController_FindFreeRecordFromPoolCursor $032288 */
/* @external Palette_WritePrimaryTripleFromA0 $02A13C */
/* @external RequestSoundCAEveryEighthFrame $02A262 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteTiles_SharedBankA_Blob000 $0BCA98 */
/* END MODULE OWNERSHIP */
/*
 * Spaceflight's fixed C980 ground-background sequence: seven camera/wave
 * phases, synchronous tile setup and threshold births. The last phase stays
 * live until the stage replaces the record with its late-sequence director.
 */
    .section .rom.spaceflight_plane_b_scroll_controller,"ax",@progbits
    .global PlaneBScrollController_Update
    .extern FindFreeRecord_C800
    .extern ImmediateCommandInterpreter_Run
    .extern PlacementSpawnCycleController_FindFreeRecordFromPoolCursor
    .extern Palette_WritePrimaryTripleFromA0
    .extern RequestSoundCAEveryEighthFrame
    .extern SoundCommandQueue_Enqueue
    .extern SpriteTiles_SharedBankA_Blob000
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/item_bug_fields.inc"
    .include "../../gnu/stages/spaceflight.inc"
    .include "../../gnu/command_format.inc"
#include "../../gnu/hardware/vdp.inc"
    .equ PlaneBScroll_LineStride, 0x4
    .equ PlaneBScrollController_InitialWaveVelocity, -0x100000
    .equ PlaneBScrollController_LowerBandDriftStep, 0x8000
    .equ PlaneBScrollController_VerticalAcceleration, 0x400
    .equ PlaneBScroll_WaveRelax, 0xA00
    .equ PlaneBScrollController_ShakeTimerSeed, 0x200
    .equ PlaneBScrollController_TileBlobCount, 71
    .equ PlaneBScrollController_TileVramBase, 0x6000
    .equ PlaneBScrollController_MeleeVariantParameter, 0x88

/*
 * Alternate/ground entry writes selector $0440 and phase zero only.
 * @input A5.l fixed C980 record, phase WORD 0/4/8/$C/$10/$14/$18
 * @input retained lower-band drift LONG and unassigned record fields;
 *        initialized map/scene cameras, HScroll default buffer and command work
 * @input scene frame WORD/low BYTE, PRNG WORD (sampled, not advanced), free pools
 * @trash A0 A1 A2 A3 A4 D0 D1 D2 D3 D6 D7
 * @effect private phase/wave/timers; camera Y velocities and map-only X velocity;
 *         Plane B scroll lane, R11 cache/ownership bit, palette shadows, sound
 *         queue and partial C800/CC80 births. Init copies tiles directly to VDP.
 * @note A5/A6/D4/D5 preserved, balanced stack; CCR/X path-dependent. Init
 *       skips wave/spawn work; later calls spawn before dispatch. No DMA queue
 *       submission or local retirement: stage replacement owns the handoff.
 *       Tile copies restore upper SR; the command workspace is non-reentrant.
 */
PlaneBScrollController_Update:
    tst.w  PlaneBScrollController_LineScrollPhase(a5)
    beq.opt  PlaneBScrollController_DispatchLineScrollPhase
    addi.l  #PlaneBScrollController_LowerBandDriftStep, PlaneBScrollController_LowerBandDrift(a5)
    bsr.w  PlaneBScrollController_SpawnMeleeGrabEnemyInCameraRange
    bsr.w  PlaneBScrollController_SpawnItemBugAtCameraThresholds
PlaneBScrollController_DispatchLineScrollPhase:
    movea.w  PlaneBScrollController_LineScrollPhase(a5), a0
    movea.l  PlaneBScrollController_LineScrollPhaseTable(pc, a0.w), a0
    jmp  (a0)

PlaneBScrollController_LineScrollPhaseTable:
    .4byte  PlaneBScrollController_InitializePlaneBScroll /* phase $00 */
    .4byte  PlaneBScrollController_DescendPlaneB /* phase $04 */
    .4byte  PlaneBScrollController_AcceleratePlaneBReturn /* phase $08 */
    .4byte  PlaneBScrollController_DrivePlaneBHorizontal /* phase $0C */
    .4byte  PlaneBScrollController_SettlePlaneBAtTarget /* phase $10 */
    .4byte  PlaneBScrollController_RelaxWaveAndShake /* phase $14 */
    .4byte  PlaneBScrollController_MaintainPlaneBScroll /* phase $18 */

PlaneBScrollController_InitializePlaneBScroll:
    /* No wave write this call; drift +58, camera positions/X velocities,
     * shake timer and record presentation survive. Only phase zero is rooted. */
    addq.w  #Spaceflight_PhaseStride, PlaneBScrollController_LineScrollPhase(a5)
    clr.w  PlaneBScrollController_ScrollPass(a5)
    move.l  #PlaneBScrollController_InitialWaveVelocity, PlaneBScrollController_WaveVelocity(a5)
    clr.l  PlaneBScrollController_WaveOffset(a5)
    clr.w  PlaneBScrollController_MeleeGrabEnemySpawnCooldown(a5)
    clr.w  PlaneBScrollController_ItemBugSpawnPhase(a5)
    move.l  #0x18000, d0
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    move.b  #VDP_HScroll_PerLine+VDP_VScroll_WholePlane, VdpRegisterCache_ScrollModeValue.w
    bset  #SceneScroll_ExternalHorizontalBufferBit, PlaneB_ScrollControlFlags.w
    bsr.w  PlaneBScrollController_BuildAndRunTileCommandList
    /* Interpreter terminal leaves D0.w=$FFFF, avoiding the palette helper's
     * D0=$18 secondary-line special case. */
    movea.l  #PlaneBScrollController_PaletteTriple, a0
    jsr  Palette_WritePrimaryTripleFromA0.l
PlaneBScrollController_ReturnFromLifecyclePhase:
    rts

/*
 * Three CRAM words for colors 9..11 in current/target palette-shadow line 3.
 * @developer_asset assets/source/palettes/standalone/plane_b_scroll_controller_palette_triple.json $049848 $04984E
 */
PlaneBScrollController_PaletteTriple:
    .incbin "../../../assets/generated/palettes/plane_b_scroll_controller_palette_triple.bin"

PlaneBScrollController_DescendPlaneB:
    /* Camera gates use subtraction N (BMI), not N xor V; no position snap.
     * The stage/scroll engine integrates coordinates outside this handler. */
    bsr.w  PlaneBScrollController_BuildPlaneBLineScrollWave
    cmpi.w  #0x200, MapCamera_PlaneB_Y.w
    bmi.opt  PlaneBScrollController_ReturnFromLifecyclePhase
    addq.w  #Spaceflight_PhaseStride, PlaneBScrollController_LineScrollPhase(a5)
    move.l  #0xfffec000, d0
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    move.w  #0x10, ScreenShakeXCountdown.w
    bra.w  PlaneBScrollController_QueuePlaneBTransitionSound
PlaneBScrollController_AcceleratePlaneBReturn:
    bsr.w  PlaneBScrollController_BuildPlaneBLineScrollWave
    bsr.opt  PlaneBScrollController_AcceleratePlaneBVerticalVelocity
    bmi.opt  PlaneBScrollController_ReturnWhilePlaneBVelocityNegative
    addq.w  #Spaceflight_PhaseStride, PlaneBScrollController_LineScrollPhase(a5)
    move.l  #0x80000, MapCamera_PlaneB_VelocityX.w
    addq.w  #0x1, PlaneBScrollController_ScrollPass(a5)
PlaneBScrollController_ReturnWhilePlaneBVelocityNegative:
    rts
PlaneBScrollController_DrivePlaneBHorizontal:
    bsr.w  PlaneBScrollController_BuildPlaneBLineScrollWave
    bsr.opt  PlaneBScrollController_StopPlaneBHorizontalAt0480
    bsr.opt  PlaneBScrollController_AcceleratePlaneBVerticalVelocity
    cmpi.w  #0x200, MapCamera_PlaneB_Y.w
    bmi.opt  PlaneBScrollController_ReturnFromLifecyclePhase
    addq.w  #Spaceflight_PhaseStride, PlaneBScrollController_LineScrollPhase(a5)
    move.l  #0xffff8000, d0
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    move.w  #0xa, ScreenShakeXCountdown.w
    bra.w  PlaneBScrollController_QueuePlaneBTransitionSound
PlaneBScrollController_SettlePlaneBAtTarget:
    bsr.w  PlaneBScrollController_BuildPlaneBLineScrollWave
    bsr.opt  PlaneBScrollController_AcceleratePlaneBVerticalVelocity
    bmi.opt  PlaneBScrollController_ReturnWhilePlaneBApproachActive
    cmpi.w  #0x200, MapCamera_PlaneB_Y.w
    bmi.opt  PlaneBScrollController_ReturnWhilePlaneBApproachActive
    addq.w  #Spaceflight_PhaseStride, PlaneBScrollController_LineScrollPhase(a5)
    move.w  #PlaneBScrollController_ShakeTimerSeed, PlaneBScrollController_ShakeTimer(a5)
    clr.l  MapCamera_PlaneB_VelocityY.w
    clr.l  SceneCamera_PlaneB_VelocityY.w
PlaneBScrollController_ReturnWhilePlaneBApproachActive:
    rts
PlaneBScrollController_RelaxWaveAndShake:
    /* Seed $200 takes 513 calls through zero to -1. Wave relaxation is before
     * integration; shake samples the old timer. No cleanup on phase advance. */
    bsr.opt  PlaneBScrollController_RelaxWaveVelocity
    bsr.opt  PlaneBScrollController_BuildPlaneBLineScrollWave
    bsr.opt  PlaneBScrollController_UpdateShakeFromCountdown48
    subq.w  #0x1, PlaneBScrollController_ShakeTimer(a5)
    bpl.opt  PlaneBScrollController_ReturnWhilePlaneBShakeActive
    addq.w  #Spaceflight_PhaseStride, PlaneBScrollController_LineScrollPhase(a5)
PlaneBScrollController_ReturnWhilePlaneBShakeActive:
    rts
PlaneBScrollController_MaintainPlaneBScroll:
    /* Persistent final phase: pre-dispatch drift/spawn work remains active. */
    bsr.opt  PlaneBScrollController_BuildPlaneBLineScrollWave
    rts
PlaneBScrollController_AcceleratePlaneBVerticalVelocity:
    move.l  MapCamera_PlaneB_VelocityY.w, d0
    addi.l  #PlaneBScrollController_VerticalAcceleration, d0
    move.l  d0, MapCamera_PlaneB_VelocityY.w
    move.l  d0, SceneCamera_PlaneB_VelocityY.w
    rts
PlaneBScrollController_StopPlaneBHorizontalAt0480:
    /* Map X only; neither scene X velocity nor either coordinate is snapped. */
    cmpi.w  #0x480, MapCamera_PlaneB_X.w
    bmi.opt  PlaneBScrollController_ReturnWhilePlaneBHorizontalTravelActive
    clr.l  MapCamera_PlaneB_VelocityX.w
PlaneBScrollController_ReturnWhilePlaneBHorizontalTravelActive:
    rts
PlaneBScrollController_UpdateShakeFromCountdown48:
    /* Sound CA only while subtraction N says timer >= $80 and frame &7=0.
     * ASR of the pre-decrement timer sets the shared shake countdown. */
    cmpi.w  #0x80, PlaneBScrollController_ShakeTimer(a5)
    bmi.opt  PlaneBScrollController_ApplyPlaneBShakeCountdown
    jsr  RequestSoundCAEveryEighthFrame.l
PlaneBScrollController_ApplyPlaneBShakeCountdown:
    move.w  PlaneBScrollController_ShakeTimer(a5), d0
    asr.w  #0x5, d0
    move.w  d0, ScreenShakeXCountdown.w
    rts
PlaneBScrollController_RelaxWaveVelocity:
    /* Negative velocity approaches zero by $A00. A crossing-positive value
     * integrates once; it is cleared on the NEXT call, not clamped here. */
    tst.l  PlaneBScrollController_WaveVelocity(a5)
    bpl.opt  PlaneBScrollController_ClearPlaneBWaveVelocity
    addi.l  #PlaneBScroll_WaveRelax, PlaneBScrollController_WaveVelocity(a5)
    rts
PlaneBScrollController_ClearPlaneBWaveVelocity:
    clr.l  PlaneBScrollController_WaveVelocity(a5)
    rts
PlaneBScrollController_BuildPlaneBLineScrollWave:
    /* Integrate full Q16.16 offset; MULS below reads its INTEGER high word.
     * Primary lane starts at row 31, nominal end row 161. Center/tail writes
     * precede the cursor guard, so that end is not an inclusive write bound. */
    move.l  PlaneBScrollController_WaveVelocity(a5), d0
    add.l  d0, PlaneBScrollController_WaveOffset(a5)
    moveq  #30, d6
    move.w  #Spaceflight_PlaneBWaveEndWord, d7
    move.w  MapCamera_PlaneB_Y.w, d0
    subi.w  #0x100, d0
    move.w  d0, d1
    asl.w  #0x1, d0
    and.w  d6, d0
    movea.l  #Spaceflight_PlaneBWaveFirstWord, a0
    movea.l  #PlaneBScrollController_ScrollWaveform, a1
PlaneBScrollController_WritePrimaryPlaneBLineScrollRows:
    move.w  PlaneBScrollController_WaveOffset(a5), d2
    muls.w  (a1, d0.w), d2
    swap  d2
    move.w  d2, (a0)
    addq.w  #0x1, d1
    cmpi.w  #0x14e, d1
    bpl.opt  PlaneBScrollController_WriteCenterPlaneBLineScrollRows
    addq.w  #0x2, d0
    and.w  d6, d0
    lea.l  PlaneBScroll_LineStride(a0), a0
    cmpa.w  d7, a0
    bmi.opt  PlaneBScrollController_WritePrimaryPlaneBLineScrollRows
    rts
PlaneBScrollController_WriteCenterPlaneBLineScrollRows:
    /* Three writes advance A0 only twice and do not advance logical row D1;
     * extended output overwrites the third word at the returned cursor. */
    move.w  #0x800, d0
    bsr.opt  PlaneBScrollController_WriteTripleLineScrollValue
PlaneBScrollController_WriteExtendedPlaneBLineScrollRows:
    move.w  PlaneBScrollController_WaveOffset(a5), d2
    muls.w  d0, d2
    asl.l  #0x2, d2
    swap  d2
    move.w  d2, (a0)
    addi.w  #0x140, d0
    addq.w  #0x1, d1
    lea.l  PlaneBScroll_LineStride(a0), a0
    tst.w  PlaneBScrollController_ScrollPass(a5)
    beq.opt  PlaneBScrollController_ContinueExtendedPlaneBLineScroll
    cmpi.w  #0x16a, d1
    bpl.opt  PlaneBScrollController_WritePlaneBScrollPassTransitionRows
PlaneBScrollController_ContinueExtendedPlaneBLineScroll:
    cmpa.w  d7, a0
    bmi.opt  PlaneBScrollController_WriteExtendedPlaneBLineScrollRows
    rts
PlaneBScrollController_WritePlaneBScrollPassTransitionRows:
    /* Relative integer offset times $7FFF, shifted twice, yields two levels.
     * Frame parity swaps full/ASR-half levels; each pair precedes the guard. */
    move.l  PlaneBScrollController_WaveOffset(a5), d2
    sub.l  PlaneBScrollController_LowerBandDrift(a5), d2
    swap  d2
    muls.w  #0x7fff, d2
    asl.l  #0x2, d2
    swap  d2
    move.w  d2, d3
    asr.w  #0x1, d3
    btst  #SceneFrame_ParityBit, SceneFrameCounter_LowByte.w
    beq.opt  PlaneBScrollController_WritePlaneBScrollPassTransitionRow
    exg  d2, d3
PlaneBScrollController_WritePlaneBScrollPassTransitionRow:
    move.w  d3, (a0)
    lea.l  PlaneBScroll_LineStride(a0), a0
    move.w  d2, (a0)
    lea.l  PlaneBScroll_LineStride(a0), a0
    cmpa.w  d7, a0
    bmi.opt  PlaneBScrollController_WritePlaneBScrollPassTransitionRow
    rts
PlaneBScrollController_WriteTripleLineScrollValue:
    move.w  PlaneBScrollController_WaveOffset(a5), d2
    muls.w  d0, d2
    asl.l  #0x2, d2
    swap  d2
    move.w  d2, (a0)
    lea.l  PlaneBScroll_LineStride(a0), a0
    move.w  d2, (a0)
    lea.l  PlaneBScroll_LineStride(a0), a0
    move.w  d2, (a0)
    rts

/* Sixteen signed WORD multipliers; wrapped row index is ((Y-$100)*2)&$1E.
 * This is assembly-native wave data, not an encoded graphics resource. */
PlaneBScrollController_ScrollWaveform:
    .2byte  0x4004,0x6006,0x2002,0x1001,0x3003,0x4004,0x1001,0x2002
    .2byte  0x6006,0x3003,0x1001,0x4004,0x2002,0x6006,0x4004,0x1001

PlaneBScrollController_SpawnMeleeGrabEnemyInCameraRange:
    /* N-only camera window $480..$69F. Timer decrements only in this window;
     * allocation failure keeps its negative value, no reload or PRNG advance.
     * CC80..CDA0 is four slots. Birth retains phase, Y, motion and fractions. */
    cmpi.w  #0x480, MapCamera_PlaneA_X.w
    bmi.opt  PlaneBScrollController_ReturnAfterMeleeGrabEnemySpawnCheck
    cmpi.w  #0x6a0, MapCamera_PlaneA_X.w
    bpl.opt  PlaneBScrollController_ReturnAfterMeleeGrabEnemySpawnCheck
    subq.w  #0x1, PlaneBScrollController_MeleeGrabEnemySpawnCooldown(a5)
    bpl.opt  PlaneBScrollController_ReturnAfterMeleeGrabEnemySpawnCheck
    movea.w  #(MainObjectPoolStart+12*ObjectRecordSize), a0
    jsr  PlacementSpawnCycleController_FindFreeRecordFromPoolCursor.l
    bne.opt  PlaneBScrollController_ReturnAfterMeleeGrabEnemySpawnCheck
    move.w  #ObjectSelector_MeleeGrabEnemy, recType(a0)
    move.w  #0x1c0, recScreenX(a0)
    /* Selector $0048 consumes row $88 of its eight-byte variant table. */
    move.w  #PlaneBScrollController_MeleeVariantParameter, recObjectParameter(a0)
    move.w  RandomState.w, d0
    andi.w  #0x3f, d0
    addi.w  #0x40, d0
    move.w  d0, PlaneBScrollController_MeleeGrabEnemySpawnCooldown(a5)
PlaneBScrollController_ReturnAfterMeleeGrabEnemySpawnCheck:
    rts
PlaneBScrollController_SpawnItemBugAtCameraThresholds:
    /* Attempt stages 0/1/2: weapon at $240, health at $500, then stop.
     * Advance before allocation: failure consumes the attempt. The second
     * threshold is checked only on a later update even if both are passed. */
    tst.w  PlaneBScrollController_ItemBugSpawnPhase(a5)
    bne.opt  PlaneBScrollController_CheckNextItemBugSpawnThreshold
    cmpi.w  #0x240, MapCamera_PlaneA_X.w
    bmi.opt  PlaneBScrollController_ReturnAfterItemBugSpawnCheck
    move.w  #ItemBug_KeepConfiguredXFlag, d1
    bra.opt  PlaneBScrollController_SpawnItemBugAtThreshold
PlaneBScrollController_CheckNextItemBugSpawnThreshold:
    cmpi.w  #0x2, PlaneBScrollController_ItemBugSpawnPhase(a5)
    beq.opt  PlaneBScrollController_ReturnAfterItemBugSpawnCheck
    cmpi.w  #0x500, MapCamera_PlaneA_X.w
    bmi.opt  PlaneBScrollController_ReturnAfterItemBugSpawnCheck
    move.w  #(ItemBug_KeepConfiguredXFlag+ItemBug_HealthPickupFlag), d1
PlaneBScrollController_SpawnItemBugAtThreshold:
    addq.w  #0x1, PlaneBScrollController_ItemBugSpawnPhase(a5)
    jsr  FindFreeRecord_C800.l
    bne.opt  PlaneBScrollController_ReturnAfterItemBugSpawnCheck
    move.w  #ObjectSelector_ItemBug, recType(a0)
    move.w  #0x1c0, recScreenX(a0)
    move.w  #0x100, recScreenY(a0)
    /* Only type/parameter/integer XY: free-slot phase and fractions survive. */
    move.w  d1, ItemBug_PlacementFlags(a0)
PlaneBScrollController_ReturnAfterItemBugSpawnCheck:
    rts
PlaneBScrollController_QueuePlaneBTransitionSound:
    move.b  #0xbd, d0
    jmp  SoundCommandQueue_Enqueue.l
PlaneBScrollController_BuildAndRunTileCommandList:
    /* 71 eight-byte opcode-1 descriptors + terminal WORD occupy $9000..$9239.
     * Contiguous editable blobs total 383 tiles: VRAM $6000..$8FDF. Each <=$200
     * bytes, so the raw backend's chunk-destination restart does not truncate.
     * Immediate execution destroys A5; the native wrapper restores the owner. */
    moveq  #0, d0
    movea.l  #SpriteTiles_SharedBankA_Blob000, a0
    movea.w  #Spaceflight_PlaneBTileCommandWork, a1
    move.w  #PlaneBScrollController_TileVramBase, d1
    move.w  #PlaneBScrollController_TileBlobCount-1, d7
PlaneBScrollController_BuildTileCommandListEntry:
    move.w  #CommandOpcode_CopyToVram, (a1)+
    move.l  a0, (a1)+
    move.w  d1, (a1)+
    move.w  (a0), d0
    addq.l  #0x2, a0
    adda.l  d0, a0
    add.w  d0, d1
    dbra  d7, PlaneBScrollController_BuildTileCommandListEntry
    move.w  #CommandList_End, (a1)
    movea.w  #Spaceflight_PlaneBTileCommandWork, a0
    movem.l  a5, -(a7)
    jsr  ImmediateCommandInterpreter_Run.l
    movem.l  (a7)+, a5
    rts
