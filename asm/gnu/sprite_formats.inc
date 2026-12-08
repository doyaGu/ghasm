/* Native sprite streams. Offsets describe bytes consumed by the renderer. */
    .ifndef GUNSTAR_GNU_SPRITE_FORMATS_INC
    .set GUNSTAR_GNU_SPRITE_FORMATS_INC,1

    .equ SpriteSat_EntryBytes, 8
    .equ SpriteSat_Y, 0
    .equ SpriteSat_SizeAndLink, 2
    .equ SpriteSat_LinkByte, 3
    .equ SpriteSat_TileAttributes, 4
    .equ SpriteSat_X, 6
    .equ SpriteSat_End, 0xFFFF
    .equ SpriteSat_MaxEntries, 80
    .equ SpriteSat_CoordinateLimit, 0x200
    .equ SpriteSat_CoordinateMask, 0x1FF
    .equ SpritePriority_Buckets, 64
    .equ SpritePriority_BucketBytes, 4 /* head index WORD, one-past-SAT tail WORD */
    .equ SpritePriority_ByteOffsetMask, 0xFC

    .equ SpriteWordTiming_Duration, 2
    .equ SpriteByteTiming_Duration, 3
    .equ SpriteTiming_EntryBytes, 4
    .equ SpriteAppearance_TileAttributes, 4
    .equ SpriteAppearance_EntryBytes, 6

    /* Packed: attributes/final.w, size/link.w, signed Y.b, signed X.b. */
    .equ PackedSpritePiece_EntryBytes, 6
    .equ PackedSpritePiece_SizeAndLink, 2
    /* Cached: attributes/final.w, size-tagged source.l, signed Y.b, signed X.b. */
    .equ CachedSpritePiece_EntryBytes, 8
    .equ CachedSpritePiece_TaggedTileSource, 2

    /* Native declarations: no alignment, padding, or instruction expansion.
     * Size occupies the high byte of the source tag, not the tile address.
     * Attributes retain palette/flip/priority and bit 15 marks the last piece.
     * Word timing offsets are relative to this four-byte record, not its root. */
    .macro CachedSpritePiece attributes,size,tiles,dy,dx
        .if (\size)<0 || (\size)>0xFF
            .error "CachedSpritePiece size tag must fit a byte"
        .endif
        .if (\dy)<-128 || (\dy)>127 || (\dx)<-128 || (\dx)>127
            .error "CachedSpritePiece offsets must fit signed bytes"
        .endif
        .2byte \attributes
        .4byte (\size<<24)+\tiles
        .byte (\dy)&0xFF,(\dx)&0xFF
    .endm
    .macro SpriteWordFrame frame,duration
        .if (\duration)==0
            .error "zero duration requires SpriteWordLoop"
        .endif
        .2byte \frame-.,\duration
    .endm
    .macro SpriteWordHold frame
        .2byte \frame-.,0xFFFF
    .endm
    .macro PackedSpritePiece attributes,size,dy,dx
        .if (\dy)<-128 || (\dy)>127 || (\dx)<-128 || (\dx)>127
            .error "PackedSpritePiece offsets must fit signed bytes"
        .endif
        .2byte \attributes,\size
        .byte (\dy)&0xFF,(\dx)&0xFF
    .endm
    .macro SpriteWordLoop target
        .2byte \target-.,0
    .endm

    /* Direct record loader: tile attributes, SAT size/link, signed X/Y.
     * The padded form is an eight-byte indexed row; consumers read six. */
    .macro SingleSpriteFrame attributes,size,dx,dy
        .if (\dx)<-128 || (\dx)>127 || (\dy)<-128 || (\dy)>127
            .error "SingleSpriteFrame offsets must fit signed bytes"
        .endif
        .2byte \attributes,\size
        .byte (\dx)&0xFF,(\dy)&0xFF
    .endm
    .macro PaddedSingleSpriteFrame attributes,size,dx,dy
        SingleSpriteFrame \attributes,\size,\dx,\dy
        .2byte 0
    .endm

    .endif
