/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module spaceflight_late_sequence_resource_commands $055B4C $055B6A */
/* @region structured_data spaceflight_late_sequence_resource_commands $055B4C $055B6A */
/* END MODULE OWNERSHIP */

/*
 * Three immediate lists used by the late-Spaceflight scale-series installer.
 * Each of the first two decodes a distinct 16-tile image into the same raw
 * $FFFF9000..$FFFF91FF buffer. The caller resamples it before replacing it with
 * the second image; neither list uploads to its namesake $6000/$8000 VRAM base.
 * The third list writes 19 tiles to VRAM $8400..$865F directly. Scratch,
 * resampler descriptors and series output belong to the controller/helpers.
 * Edit routing here; indexed PNG/compression inputs belong to the tile owners.
 */

    .section .rom.spaceflight_late_sequence_resource_commands,"a",@progbits

    .include "../../gnu/command_format.inc"

/* @external SpaceflightLateSequence_Scale6000TileGraphics $0F9814 */
/* @external SpaceflightLateSequence_Scale8000TileGraphics $0FA26C */
/* @external SpaceflightLateSequence_VRAM8400TileGraphics $0F9680 */
    .extern SpaceflightLateSequence_Scale6000TileGraphics
    .extern SpaceflightLateSequence_Scale8000TileGraphics
    .extern SpaceflightLateSequence_VRAM8400TileGraphics
    .global SpaceflightLateSequence_Scale6000ResourceCommands
    .global SpaceflightLateSequence_Scale8000ResourceCommands
    .global SpaceflightLateSequence_VRAM8400ResourceCommands

SpaceflightLateSequence_Scale6000ResourceCommands:
/*
 * decode 4bpp tiles to RAM; 16 tiles / 512 packed bytes
 * source $0F9814..$0F9960, destination RAM $FFFF9000
 */
    .2byte  CommandOpcode_BitstreamToRam
    .4byte  SpaceflightLateSequence_Scale6000TileGraphics
    .2byte  0x9000

    .2byte  CommandList_End

SpaceflightLateSequence_Scale8000ResourceCommands:
/*
 * decode 4bpp tiles to RAM; 16 tiles / 512 packed bytes
 * source $0FA26C..$0FA3C6, destination RAM $FFFF9000
 */
    .2byte  CommandOpcode_BitstreamToRam
    .4byte  SpaceflightLateSequence_Scale8000TileGraphics
    .2byte  0x9000

    .2byte  CommandList_End

SpaceflightLateSequence_VRAM8400ResourceCommands:
/*
 * decode 4bpp tiles to VRAM; 19 tiles / 608 packed bytes
 * source $0F9680..$0F9814, destination VRAM $8400
 */
    .2byte  CommandOpcode_BitstreamToVram
    .4byte  SpaceflightLateSequence_VRAM8400TileGraphics
    .2byte  0x8400

    .2byte  CommandList_End
