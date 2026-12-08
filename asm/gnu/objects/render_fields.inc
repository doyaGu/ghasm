/* Renderer-owned views of the shared object record.
 *
 * GAS reads the .equ constants through .include. GNU sources which use
 * SingleSprite_Offset(x,y) use C-preprocessor #include instead;
 * lines beginning with # remain comments to direct GAS .include users.
 */

/* Pack signed byte (X, Y) offsets into the word written at recSingleSpriteOffsets. */
#define SingleSprite_Offset(x,y) ((((x)&0xFF)<<8)+((y)&0xFF))

    .ifndef GUNSTAR_GNU_OBJECT_RENDER_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_RENDER_FIELDS_INC,1

    .equ recRenderState, 0x02
    .equ recRenderPositionFlags, 0x03
    /* Low-byte views, distinct from the high-byte RecControl bits below. */
    .equ RecRenderPosition_DirectPackedBit, 5
    .equ RecRenderPosition_NoRecycleBit, 6
    .equ RecRenderPosition_SuppressShakeBit, 7

/*
 * Bit numbers in the high byte at +$02.  Word constants therefore place these
 * bits at positions 8..15.  The object scheduler, motion pass, and sprite
 * renderer all consume this same byte.
 */
    .equ RecControl_CameraLinkedBit, 0
    .equ RecControl_CullOutsideExtendedBoundsBit, 1
    .equ RecControl_ApplyMotionYBit, 2
    .equ RecControl_ApplyMotionXBit, 3
    .equ RecControl_RetireBit, 4
    .equ RecControl_TimedMappingBit, 5
    .equ RecControl_PackedMappingBit, 6
    .equ RecControl_RenderEnabledBit, 7

    .equ RecControl_CameraLinked, 0x0100
    .equ RecControl_CullOutsideExtendedBounds, 0x0200
    .equ RecControl_ApplyMotionY, 0x0400
    .equ RecControl_ApplyMotionX, 0x0800
    .equ RecControl_Retire, 0x1000
    .equ RecControl_TimedMapping, 0x2000
    .equ RecControl_PackedMapping, 0x4000
    .equ RecControl_RenderEnabled, 0x8000
    .equ RecControl_Hidden, 0 /* not drawn, not moved, not camera-linked */
    .equ RecControl_RenderEnabledClearMask, ~RecControl_RenderEnabled&0xFFFF
    .equ RecControl_CameraLinkedClearMask, ~RecControl_CameraLinked&0xFFFF
    .equ RecControl_TimedMappingClearMask, ~RecControl_TimedMapping&0xFFFF
    /* Recurring whole-word states: a drawn record moved by its X/Y velocity, then the
     * packed and timed mapping forms, then camera-linked and extended-bounds-culled. */
    .equ RecControl_RenderMoving, RecControl_RenderEnabled|RecControl_ApplyMotionX|RecControl_ApplyMotionY
    .equ RecControl_RenderMovingPacked, RecControl_RenderMoving|RecControl_PackedMapping
    .equ RecControl_RenderMovingTimedPacked, RecControl_RenderMovingPacked|RecControl_TimedMapping
    .equ RecControl_RenderMovingTimedPackedCamera, RecControl_RenderMovingTimedPacked|RecControl_CameraLinked
    .equ RecControl_RenderMovingTimedPackedCameraCulled, RecControl_RenderMovingTimedPackedCamera|RecControl_CullOutsideExtendedBounds
    .equ RecControl_RenderPacked, RecControl_RenderEnabled|RecControl_PackedMapping
    .equ RecControl_RenderMovingCameraCulled, RecControl_RenderMoving|RecControl_CameraLinked|RecControl_CullOutsideExtendedBounds
    .equ RecControl_RenderMovingCamera, RecControl_RenderMoving|RecControl_CameraLinked
    .equ RecControl_RenderMovingCulled, RecControl_RenderMoving|RecControl_CullOutsideExtendedBounds
    .equ RecControl_RenderMovingPackedCulled, RecControl_RenderMovingPacked|RecControl_CullOutsideExtendedBounds
    .equ RecControl_RenderMovingPackedCameraCulled, RecControl_RenderMovingPackedCulled|RecControl_CameraLinked

    .equ recSingleSpriteSizeAndLink, 0x08
    /* Descriptor longword view: single size/delay/X/Y or a mapping pointer. */
    .equ recRenderPayload, 0x08
    .equ recMappingAdvanceTimer, 0x09
    .equ recSingleSpriteXOffset, 0x0A
    .equ recSingleSpriteYOffset, 0x0B
    /* Word view: signed X offset in the high byte, Y offset in the low byte. */
    .equ recSingleSpriteOffsets, recSingleSpriteXOffset
    /* One sprite with link 0 (size byte: width-1 in bits 3-2, height-1 in bits 1-0),
     * and the X/Y offsets that centre it. */
    .equ SingleSprite_Size16x16, 0x0500
    .equ SingleSprite_Center16x16, 0xF8F8
    .equ SingleSprite_Size8x8, 0x0000
    .equ SingleSprite_Center8x8, 0xFCFC
    .equ SingleSprite_Size32x32, 0x0F00
    .equ SingleSprite_Center32x32, 0xF0F0
    .equ SingleSprite_Size8x16, 0x0100
    .equ SingleSprite_Size8x24, 0x0200
    .equ SingleSprite_Size8x32, 0x0300
    .equ SingleSprite_Center8x32, 0xFCF0
    .equ SingleSprite_Size16x8, 0x0400
    .equ SingleSprite_Size16x24, 0x0600
    .equ SingleSprite_Center16x24, 0xF8F4
    .equ SingleSprite_Size24x8, 0x0800
    .equ SingleSprite_Size24x16, 0x0900
    .equ SingleSprite_Center24x16, 0xF4F8
    .equ SingleSprite_Size24x24, 0x0A00
    .equ SingleSprite_Center24x24, 0xF4F4
    .equ SingleSprite_Size32x16, 0x0D00
    .equ SingleSprite_Center32x16, 0xF0F8
    .equ SingleSprite_Size32x24, 0x0E00
    .equ SingleSprite_Center32x24, 0xF0F4
    .equ recWordMappingTimer, 0x0C
    .equ recMappingDescriptorOffset, 0x0C
    .equ recByteMappingCursor, 0x0C
    .equ recByteMappingTimer, 0x0D
    /* Word view for resetting both halves of byte-timed playback together. */
    .equ recByteMappingPlaybackState, recByteMappingCursor
    .equ recTileAttributes, 0x0E
    .equ recRenderPriorityBucket, 0x20
    .equ recCachedTileDestination, 0xDA
    /* Cache extension is used by the two player records and A800, not every
     * $60-byte active record. The source list is unbounded and has no sentinel. */
    .equ recCachedMappingFrame, 0xDC
    .equ recCachedTileSourceList, 0xE0
    /* Fixed A800 profiles. Match tile base with +$DA; +$DC compares only the
     * resolved frame, never destination or attributes. Changing these fields
     * does not invalidate +$DC. The source list has no allocation/count guard. */
    .equ AuxiliarySpriteCache_LowTileBase, 0x001
    .equ AuxiliarySpriteCache_LowVram, AuxiliarySpriteCache_LowTileBase*32
    .equ AuxiliarySpriteCache_HighTileBase, 0x6C0
    .equ AuxiliarySpriteCache_HighVram, AuxiliarySpriteCache_HighTileBase*32

    .endif
