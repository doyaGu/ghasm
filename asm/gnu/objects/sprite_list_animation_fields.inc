/* Four-word sprite-list animation cursor fields. */

    .ifndef GUNSTAR_GNU_OBJECT_SPRITE_LIST_ANIMATION_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_SPRITE_LIST_ANIMATION_FIELDS_INC,1

    .equ SpriteListAnimation_FrameTimer, 0x56
    .equ SpriteListAnimation_CurrentCursor, 0x58
    .equ SpriteListAnimation_LoopCursor, 0x5C

    .endif
