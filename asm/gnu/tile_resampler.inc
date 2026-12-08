/*
 * Shared tile-resampler workspace. Live only during synchronous resampling;
 * later scene controllers may reuse these words for unrelated scratch state.
 * BuildScaleSeries starts at 32 and subtracts WidthStep (1..32). EmitCurrentWidth
 * accepts CurrentWidth (1..32) without advancing it. Column pointers address
 * four vertically stacked source tiles in each eight-pixel column.
 */
    .ifndef GUNSTAR_GNU_TILE_RESAMPLER_INC
    .set GUNSTAR_GNU_TILE_RESAMPLER_INC,1

    .equ TileResampler_CurrentWidth, -0x7FC0
    .equ TileResampler_SourceStartColumnPointer, -0x7FBE
    .equ TileResampler_SourceEndColumnPointer, -0x7FBC
    .equ TileResampler_WidthStep, -0x7FBA

    .endif
