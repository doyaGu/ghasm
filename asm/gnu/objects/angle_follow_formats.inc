/* Assembly-native constructor inputs and directional tween rows. No padding. */
    .ifndef GUNSTAR_GNU_ANGLE_FOLLOW_FORMATS_INC
    .set GUNSTAR_GNU_ANGLE_FOLLOW_FORMATS_INC,1

    /* Table address: phase is a sixteenth-turn ordinal, flip is X, palette 0..3.
     * Palette bits remain in the stored address; the 68000 bus ignores them. */
    .macro AngleFollowTableDescriptor table,phase=0,flip=0,palette=0
        .if (\phase)<0 || (\phase)>15 || (\flip)<0 || (\flip)>1 || (\palette)<0 || (\palette)>3
            .error "AngleFollowTableDescriptor invalid phase/flip/palette"
        .endif
        .4byte \table+(\phase<<28)+(\flip<<27)+(\palette<<24)
    .endm

    /* Inline sources use SingleSpriteFrame (attributes, size/link, signed X/Y).
     * Phase and flip tags are not decoded for this form. */
    .macro AngleFollowInlineDescriptor frame,palette=0
        .if (\palette)<0 || (\palette)>3
            .error "AngleFollowInlineDescriptor invalid palette"
        .endif
        .4byte \frame+1+(\palette<<24)
    .endm

    /* Zero retains mapping/orientation fields and the preceding A3 palette source.
     * At the first record that palette source is the caller's incoming A3. */
    .macro AngleFollowRetainedDescriptor
        .4byte 0
    .endm

    /* Base is a RAM address word, only 32-byte alignment is encoded (not $60).
     * Attribute bits are encoded $0000/$4000/$8000/$C000: the constructor's
     * arithmetic shift yields renderer bits $0000/$2000/$C000/$E000. */
    .macro AngleFollowRecordParameters base,priority,attributes
        .if (\base)<0xC000 || (\base)>0xFFE0 || ((\base)&0x1F)!=0
            .error "AngleFollowRecordParameters invalid base record word"
        .endif
        .if (\priority)<0 || (\priority)>31 || ((\attributes)&0x3FFF)!=0 || (\attributes)<0 || (\attributes)>0xC000
            .error "AngleFollowRecordParameters invalid priority/attribute bits"
        .endif
        .2byte ((\base)&0x3FE0)+\priority+\attributes
    .endm

    /* Target is an angle byte; negative selects the negative-going full-turn rule. */
    .macro AngleTweenTarget angle,negative=0
        .if (\angle)<0 || (\angle)>255 || (\negative)<0 || (\negative)>1
            .error "AngleTweenTarget invalid angle/direction"
        .endif
        .2byte \angle+(\negative<<15)
    .endm
    .macro AngleTweenStep row,duration
        .if (\duration)<=0 || (\duration)>32767
            .error "AngleTweenStep requires positive signed duration"
        .endif
        .4byte \row
        .2byte \duration
    .endm
    .macro AngleTweenLoop script
        .4byte \script
        .2byte -1
    .endm

    .endif
