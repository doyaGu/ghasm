/* MODULE OWNERSHIP */
/* @module scene_map_expansion_and_stage_entry_finalize $00A6B2 $00A7B8 */
/* @region m68k_code scene_map_expansion_and_stage_entry_finalize $00A6B2 $00A7B8 */
/* @external MapCompositor_ExpandVisibleArea $0098AC */
/* @external PlayerHud_ClearWindowShadow $00A7B8 */
/* @external PlayerHud_InitializeSatRecords $00A7CC */
/* @external PlayerHud_UpdatePlayers $00A82A */
/* @external SceneMap_ExpandBackgroundVisibleRows $009AD0 */
/* @external SceneMap_UploadBackgroundPlane $009B94 */
/* @external SceneMap_UploadForegroundPlane $009974 */
/* END MODULE OWNERSHIP */
/*
 * Scene-map expansion helpers for the two scrolling planes, followed by the
 * stage-entry HUD/window finalizer.
 */

    .section .rom.scene_map_expansion_and_stage_entry_finalize,"ax",@progbits

    .global SceneMap_ExpandPlaneAVisibleArea
    .global SceneMap_ExpandPlaneBVisibleArea
    .global StageEntry_FinalizePlayerSetup

    .extern PlayerHud_UpdatePlayers
    .extern MapCompositor_ExpandVisibleArea
    .extern PlayerHud_ClearWindowShadow
    .extern PlayerHud_InitializeSatRecords
    .extern SceneMap_ExpandBackgroundVisibleRows
    .extern SceneMap_UploadForegroundPlane
    .extern SceneMap_UploadBackgroundPlane

#include "../gnu/hardware/vdp.inc"
    .include "../gnu/hardware/z80.inc"
    .include "../gnu/game_ram.inc"
    .include "../gnu/game_vdp.inc"

    .equ StageEntry_WindowDmaWords, 48

/* @input Initialized Plane A resources and map camera; all indices valid;
 *        supervisor/VDP cache and exclusive hardware access
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Rebuilds the complete 8192-byte foreground ring, directly uploads
 *         4096 bytes to Plane A and updates cached DMA source/length payloads.
 *         Temporarily biases map-camera X; restores it on normal return.
 * @note Temporary X+$80 moves the left edge to floor32(original X); Y starts
 *       at floor32(Y-$80). Fraction is untouched. This is not atomic and has
 *       no rollback path. Final CCR from SUBI.W camera X; no collision-origin
 *       or velocity writes. Upload masks interrupts for unbounded Z80 bus
 *       waits, restores upper SR, leaves auto-increment 2/DMA disabled, and
 *       does not change queue cursors. Final CCR is not a success predicate.
 */
SceneMap_ExpandPlaneAVisibleArea:
    addi.w  #0x80, MapCamera_PlaneA_X.w
    jsr  MapCompositor_ExpandVisibleArea(pc)
    jsr  SceneMap_UploadForegroundPlane(pc)
    subi.w  #0x80, MapCamera_PlaneA_X.w
    rts
/* @input Initialized Plane B resources and map camera; all indices valid;
 *        supervisor/VDP cache and exclusive hardware access
 * @trash D0-D7 A0-A5
 * @preserve A6
 * @effect Rebuilds the complete 4096-byte background ring, directly uploads
 *         it to Plane B and updates VdpControlCommandScratch. Temporarily
 *         biases map-camera X; restores it on normal return.
 * @note Same temporary X bias and non-atomic restore; Y starts at floor32(Y),
 *       not Y-$80. Fractions, velocities and collision origins untouched.
 *       Final CCR from SUBI.W camera X, not a success predicate. Upload masks
 *       interrupts for unbounded Z80 bus waits, restores upper SR, leaves
 *       auto-increment 2/DMA disabled and retains DMA cache/queue cursors.
 */
SceneMap_ExpandPlaneBVisibleArea:
    addi.w  #0x80, MapCamera_PlaneB_X.w
    jsr  SceneMap_ExpandBackgroundVisibleRows(pc)
    jsr  SceneMap_UploadBackgroundPlane(pc)
    subi.w  #0x80, MapCamera_PlaneB_X.w
    rts
/* @input Supervisor/VDP cache; valid player/HUD state and selection phase
 * @output A4.l P2 Window row-1 half ($FFFFB278)
 * @output A5.l P2 player record ($FFFFA600)
 * @trash D0-D3 D7 A0-A5
 * @preserve D4-D6 A6
 * @effect Fills 120 shadow words with tile $E7EB. Three direct 48-word DMAs
 *         replay the SAME first 48 words, not three separate 40-word rows.
 *         Masks interrupts only for DMA; unbounded Z80 bus waits. Clears
 *         both HUD-entry marker words, reserves six SAT records, then HUD
 *         may enqueue transfers and
 *         update selection, palette, RNG and sound state according to input.
 * @note Six SAT records precede later renderer emissions. Final cached Window
 *       H/V values are 0/3; no immediate register write for those values.
 *       Entry interrupt mask restored before HUD; final NZVC=0, X from HUD.
 */
StageEntry_FinalizePlayerSetup:
    bsr.w  PlayerHud_ClearWindowShadow
    move.w  sr, -(a7)
    move.w  #0x2700, sr
    move.w  #Z80_BusRequest_Take, Z80_BusRequest.l
StageEntry_WaitForZ80Bus:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    bne.s  StageEntry_WaitForZ80Bus
    lea.l  VDP_Control.l, a0
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bset  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(StageEntry_WindowDmaWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow0), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(StageEntry_WindowDmaWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow1), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.w  #VDP_AutoIncrement_2, (a0)
    move.l  #VDP_DmaLengthCommands_LowHigh(StageEntry_WindowDmaWords), (a0)
    move.w  #VDP_DmaSourceLowCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceMidCommand(PlayerHudWindowShadow), (a0)
    move.w  #VDP_DmaSourceHigh_WorkRam, (a0)
    move.l  #VDP_Command_DmaWriteVRAM(GameVram_WindowRow2), VdpControlCommandScratch.w
    move.w  VdpControlCommandScratch.w, (a0)
    move.w  VdpControlCommandScratch_LowWord.w, (a0)
    move.w  VdpRegisterCache_Mode2Command.w, d0
    bclr  #VDP_Mode2_DmaEnabledBit, d0
    move.w  d0, (a0)
    move.w  #Z80_BusRequest_Release, Z80_BusRequest.l
StageEntry_WaitForZ80Release:
    btst  #Z80_BusRequest_GrantedBit, Z80_BusRequest.l
    beq.s  StageEntry_WaitForZ80Release
    move.w  (a7)+, sr
    bsr.w  PlayerHud_InitializeSatRecords
    clr.w  Player1HudEntryMarker.w
    clr.w  Player2HudEntryMarker.w
    bsr.w  PlayerHud_UpdatePlayers
    move.b  #0x0, VdpRegisterCache_WindowHPosValue.w
    move.b  #0x3, VdpRegisterCache_WindowVPosValue.w
    rts
