/* MODULE OWNERSHIP */
/* @module stage_entry_transition_reset $002A12 $002A32 */
/* @region m68k_code stage_entry_transition_reset $002A12 $002A32 */
/* @external CommandBufferAndVramTiles_Clear $002AAA */
/* @external SceneWorkspace8000_Clear $002B9C */
/* @external DisplayAndSceneBuffers_Clear $002A32 */
/* @external FrameAndInputBuffers_Initialize $002A7C */
/* @external GameplayRecordAndSpriteBuffers_Clear $002A56 */
/* @external SceneFrameAndScratch_Clear $002BB4 */
/* @external StartupPalette_Initialize $002A6C */
/* @external VdpRegisterCache_LoadAlternate $002ADE */
/* END MODULE OWNERSHIP */
/*
 * Transition reset preserves route/selection state and player extensions while
 * clearing shared display, base records, pools and scene scratch. Alternate
 * VDP settings are staged in the cache for later publication.
 */

    .section .rom.stage_entry_transition_reset,"ax",@progbits

    .global StageEntry_PrepareTransition

    .extern CommandBufferAndVramTiles_Clear
    .extern SceneWorkspace8000_Clear
    .extern DisplayAndSceneBuffers_Clear
    .extern FrameAndInputBuffers_Initialize
    .extern GameplayRecordAndSpriteBuffers_Clear
    .extern SceneFrameAndScratch_Clear
    .extern StartupPalette_Initialize
    .extern VdpRegisterCache_LoadAlternate

/* @input Supervisor state and exclusive VDP/controller port access
 * @output D0.l zero
 * @output D1.w $FFFF; upper word follows controller polling
 * @output A0.l $FFFFA000, exclusive final workspace-clear end
 * @effect Map resources/rings, scene camera/workspaces, VRAM $0000..$F680
 *         (exclusive),
 *         VSRAM, record/pool/SAT windows and frame bookkeeping reset; startup
 *         palettes loaded in RAM, controllers sampled, empty DMA cursors and
 *         default scroll source pointers installed
 * @trash D0-D3 D7 A0-A3
 * @preserve D4-D6 A4-A6
 * @note Preserves A200 selection/route block, player extensions beyond +$60,
 *       line-scroll arrays and HUD shadow. Direct table/tile clears are CPU
 *       writes, not queued DMA. Whole sequence is not atomic: VSRAM forces
 *       SR=$2300 before controller polling's unbounded Z80 waits. Cached
 *       alternate preset is not immediately applied to the VDP.
 *       Final D0=0,D1.w=$FFFF,A0=$FFFFA000; NZVC=$4, X from input polling.
 */
StageEntry_PrepareTransition:
StageEntry_TransitionResetSequence:
    bsr.w  VdpRegisterCache_LoadAlternate
    bsr.w  DisplayAndSceneBuffers_Clear
    bsr.w  GameplayRecordAndSpriteBuffers_Clear
    bsr.w  StartupPalette_Initialize
    bsr.w  CommandBufferAndVramTiles_Clear
    bsr.w  FrameAndInputBuffers_Initialize
    bsr.w  SceneFrameAndScratch_Clear
    bra.w  SceneWorkspace8000_Clear
