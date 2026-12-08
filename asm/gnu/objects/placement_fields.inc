/*
 * Twelve-byte static object-placement record.
 *
 * Lists contain longword pointers to these records. The allocator always
 * probes the first slot, then advances while the next address is below the end
 * address. Thus a normal range is half-open [first,end), while first == end
 * deliberately denotes one fixed slot rather than an empty range.
 */

    .ifndef GUNSTAR_GNU_OBJECT_PLACEMENT_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_PLACEMENT_FIELDS_INC,1

    .equ PlacementWorldX, 0x00
    .equ PlacementWorldY, 0x02
    .equ PlacementObjectSelector, 0x04
    .equ PlacementParameter, 0x06
    .equ PlacementFirstRecord, 0x08
    .equ PlacementEndRecord, 0x0A
    .equ PlacementRecordSize, 0x0C
    .equ PlacementListEntrySize, 0x04

    /* Native level declaration; include record_fields.inc before using it.
     * Parameter interpretation stays with selector.
     * The stop is tested only after probing first, including first == stop.
     * Reject authoring mistakes without sorting or expanding the record. */
    .macro ObjectPlacement worldX,worldY,selector,parameter,first,stop
        .if (\selector)&(RecordHandlerEntrySize-1)
            .error "ObjectPlacement selector must be a registry byte offset"
        .endif
        .if (\first)>(\stop)
            .error "ObjectPlacement pool stop precedes first candidate"
        .endif
        .if ((\stop)-(\first))%ObjectRecordSize
            .error "ObjectPlacement pool must advance by whole object records"
        .endif
        .2byte \worldX,\worldY,\selector,\parameter,\first,\stop
    .endm

    .endif
