/* Parallel language directories: absolute ROM long pointers, no terminator.
 * Requests are signed byte offsets, not ordinals. Zero means no request;
 * positive aligned $04..$AC selects a slot, negative requests clear activity.
 * The renderer performs no alignment or range check. */
    .ifndef GUNSTAR_GNU_TEXT_SCRIPT_DIRECTORY_INC
    .set GUNSTAR_GNU_TEXT_SCRIPT_DIRECTORY_INC, 1

    .equ TextScriptDirectory_EntryBytes, 4
    .equ TextScriptDirectory_EntryCount, 44
    .equ TextScriptDirectory_ByteSize, TextScriptDirectory_EntryBytes * TextScriptDirectory_EntryCount

    .endif
