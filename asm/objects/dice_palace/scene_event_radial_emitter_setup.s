/* MODULE OWNERSHIP */
/* @module scene_event_radial_emitter_setup $058562 $0585DC */
/* @region m68k_code converted_radial_emitter_setup $058562 $0585DC */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external VdpDmaQueue_Append4x4Block $001AB0 */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace midpoint's $03C4 companion waits for the scene request to clear,
 * then installs a deferred paired burst and queues two foreground map blocks.
 * The label and shake use shared services; this adapter does not clear the gate.
 */

    .section .rom.scene_event_radial_emitter_setup,"ax",@progbits

    .global ConvertedRadialEmitter_Setup

    .extern SoundCommandQueue_Enqueue
    .extern VdpDmaQueue_Append4x4Block

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game_vdp.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/paired_radial_emitter_fields.inc"
    .include "../../gnu/stages/dice_palace.inc"

    .equ ConvertedRadialEmitter_CenterCycleIndex, 0x40
    .equ ConvertedRadialEmitter_AngleStep, 8
    .equ ConvertedRadialEmitter_RequestedChildren, 9
    /* Board foreground metatiles 51 and 56 (4x4 words each), loaded at $4000
     * by DicePalace_BoardResourceCommands from the editable scene-map source. */
    .equ ConvertedRadialEmitter_UpperMapBlock, SceneMap_ForegroundMetatileDefinitions+51*32
    .equ ConvertedRadialEmitter_LowerMapBlock, SceneMap_ForegroundMetatileDefinitions+56*32
    .equ ConvertedRadialEmitter_UpperMapDestination, GameVram_PlaneA+8*GameVram_NameTableRowBytes+24*2
    .equ ConvertedRadialEmitter_LowerMapDestination, GameVram_PlaneA+12*GameVram_NameTableRowBytes+24*2
    .equ ConvertedRadialEmitter_LabelHoldSeed, 0x4000

/*
 * Profile $30 in the A800 placement scheduler writes only the selector to a
 * DE80/DEE0/DF40/DFA0 free slot. Waiting is read-only within this handler.
 * @input A5.l $03C4 record; retained phase/render/motion/fractions/links
 * @input SceneEventFlags BYTE bit 7; valid board metatiles at RAM $4660/$4700
 * @input serialized DMA queue with 128 bytes free; sources live through VBlank
 * @output active path: D1.l=$0000C630; D0.l=$FFFF47BE sound stored or
 *         $FFFF4700 sound queue full. Busy path keeps every GP register.
 * @trash D0 D1
 * @effect clear-gate path retypes A5 to $008C, writes radial inputs/integer XY;
 *         appends eight DMA records, sets shake/label state and tries sound BE
 * @note A0..A6/D2..D7 preserved, balanced stack; upper SR unchanged. Busy
 *       BTST leaves Z=0, X/N/V/C unchanged; active NZVC=$8 stored/$4 full,
 *       X comes from the DMA helper. No staging/map-shadow/VDP port writes,
 *       PRNG advance or SceneEventFlags write. No queue-capacity guard.
 *       Selector conversion does not dispatch the emitter here. Retained
 *       render flags still participate in the scheduler's post-handler policy.
 */
ConvertedRadialEmitter_Setup:
    btst  #SceneEvent_RequestBit, SceneEventFlags.w
    bne.opt  ConvertedRadialEmitter_Setup_Return
    move.w  #ObjectSelector_PairedRadialEmitter, recType(a5)
    /* Nine requested children, not nine pairs. Phase, render and motion stay
     * unchanged; the shared emitter owns allocation and parent retirement. */
    move.w  #ConvertedRadialEmitter_CenterCycleIndex, PairedRadialEmitter_AnglePhase(a5)
    move.w  #ConvertedRadialEmitter_RequestedChildren-1, PairedRadialEmitter_LastChildIndex(a5)
    move.w  #ConvertedRadialEmitter_AngleStep, PairedRadialEmitter_AngleStep(a5)
    move.w  #0x190, recScreenX(a5)
    move.w  #0xe8, recScreenY(a5)
    /* Non-shadow append: four rows per block, eight queue records total.
     * DMA reads RAM later; neither foreground shadow nor collision map changes. */
    move.l  #ConvertedRadialEmitter_UpperMapDestination, d1
    move.l  #ConvertedRadialEmitter_UpperMapBlock, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    move.l  #ConvertedRadialEmitter_LowerMapDestination, d1
    move.l  #ConvertedRadialEmitter_LowerMapBlock, d0
    jsr  VdpDmaQueue_Append4x4Block.l
    move.w  #0x10, ScreenShakeXCountdown.w
    /* Direct draw mode bypasses the label's usual $80/default-position setup.
     * The banner service decrements/blinks this long hold, not this adapter. */
    move.w  #BannerMode_LabelAt188E8Draw, BannerMode.w
    move.w  #ConvertedRadialEmitter_LabelHoldSeed, BannerTimer.w
    move.w  #0x15c, BannerGlyphX.w
    move.w  #0xc8, BannerGlyphY.w
    move.b  #0xbe, d0
    jmp  SoundCommandQueue_Enqueue.l
ConvertedRadialEmitter_Setup_Return:
    rts
