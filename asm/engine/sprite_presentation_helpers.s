/* MODULE OWNERSHIP */
/* @module sprite_presentation_helpers $057F8E $05818C */
/* @region m68k_code sprite_presentation_and_attribute_editor $057F8E $05818C */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* END MODULE OWNERSHIP */
/*
 * Presentation helpers share sprite-record output rather than an effect
 * lifetime: the banner engine calls SpriteListAnimation_Advance with A5 on a
 * record carrying current/loop cursors, while the selector-dispatched
 * SpriteAttributeEditor reads controller input and retires on its exit bit.
 * The vitality entry builder and digit renderer are structurally present
 * but have no rooted caller in the maintained source; do not infer a scene.
 */

    .section .rom.sprite_presentation_helpers,"ax",@progbits

    .global SpriteListAnimation_Advance
    .global SpriteAttributeEditor_Update

    .extern SpriteRenderer_AppendRawEntries

    .include "../gnu/shared_routines.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/objects/collision_fields.inc"
    .include "../gnu/objects/effect_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/objects/sprite_list_animation_fields.inc"
    .include "../gnu/hardware/input.inc"
    .include "../gnu/hardware/vdp.inc"

    .equ SpriteAttributeEditor_TileAttributeFlags, 0x48
    .equ SpriteEdit_SizeMask, 0x0F00
    .equ SpriteEdit_OffsetYMask, 0x00FF
    .equ SpriteEdit_OffsetXMask, 0xFF00
    .equ VitalityDigits_Entry0Attributes, SpriteRawEntryScratch+0x04
    .equ VitalityDigits_Entry1Attributes, SpriteRawEntryScratch+0x0C
    .equ VitalityDigits_Entry2Attributes, SpriteRawEntryScratch+0x14
    .equ VitalityDigits_Entry3Attributes, SpriteRawEntryScratch+0x1C

/*
 * Unrooted four-digit template: raw SAT rows are Y, size/link, tile attributes,
 * X, followed by a $FFFF sentinel. Scratch is shared with the banner engine;
 * there is no established caller, scene or tile-upload route for this template.
 * @trash D0 D1 D2 D3 D7 A0
 * @effect writes four eight-byte rows and the sentinel into SpriteRawEntryScratch
 * @evidence Structural
 */
VitalityDigits_BuildEntries:
    move.w  #0x110, d0
    move.w  #0xa0, d1
    movea.w  #SpriteRawEntryScratch, a0
    move.w  #0x340, d2
    move.w  #0x0, d3
    move.w  #0x3, d7
VitalityDigits_BuildEntriesLoop:
    move.w  d1, (a0)+
    move.w  d3, (a0)+
    move.w  d2, (a0)+
    move.w  d0, (a0)+
    addq.w  #0x8, d0
    dbra  d7, VitalityDigits_BuildEntriesLoop
    move.w  #0xffff, (a0)
    rts
/*
 * Write the low four decimal digits right-to-left and append the prepared
 * template. A negative vitality leaves the reset tile words in scratch but
 * submits nothing. BuildEntries must have run first; neither helper has a
 * rooted caller, so this is not a confirmed boss HUD or active rendering path.
 * @input A5.l record supplying signed recVitality
 * @trash D0 D1 D4 A0 A1 A2 A3 A4
 * @effect rewrites four scratch tile words; nonnegative input appends through the SAT renderer
 * @evidence Structural
 */
VitalityDigits_Draw:
    move.w  #0x87b5, d0
    move.w  d0, VitalityDigits_Entry0Attributes.w
    move.w  d0, VitalityDigits_Entry1Attributes.w
    move.w  d0, VitalityDigits_Entry2Attributes.w
    move.w  d0, VitalityDigits_Entry3Attributes.w
    movea.w  #VitalityDigits_Entry3Attributes, a0
    move.w  recVitality(a5), d0
    bmi.opt  VitalityDigits_ReturnForNegativeInput
    move.w  #0x3, d1
VitalityDigits_EmitDigitLoop:
    ext.l  d0
    divu.w  #0xa, d0
    beq.opt  VitalityDigits_EmitFinalDigit
    swap  d0
    addi.w  #0x87b5, d0
    move.w  d0, (a0)
    suba.w  #0x8, a0
    swap  d0
    dbra  d1, VitalityDigits_EmitDigitLoop
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
VitalityDigits_ReturnForNegativeInput:
    rts
VitalityDigits_EmitFinalDigit:
    swap  d0
    addi.w  #0x87b5, d0
    move.w  d0, (a0)
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
    rts
/*
 * Advance the four-word sprite-list animation referenced by $58(a5).  Each
 * row supplies duration, tile attributes, single-sprite size/link and packed
 * X/Y offsets. The timer expires when its decremented word is negative; zero
 * therefore lasts one update. A negative row duration reloads the loop cursor
 * immediately, so that cursor must lead to a nonnegative duration row.
 * @input A5.l record with initialized frame timer, current cursor and loop cursor
 * @trash A0
 * @effect advances the cursor and installs one single-sprite row; does not allocate or retire
 * @note CCR has no caller-facing result
 */
SpriteListAnimation_Advance:
    subq.w  #0x1, SpriteListAnimation_FrameTimer(a5)
    bpl.opt  SpriteListAnimation_ReturnWhileTimerActive
SpriteListAnimation_LoadNextRecord:
    movea.l  SpriteListAnimation_CurrentCursor(a5), a0
    move.w  (a0)+, SpriteListAnimation_FrameTimer(a5)
    bmi.opt  SpriteListAnimation_RestartAtLoopCursor
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    move.l  a0, SpriteListAnimation_CurrentCursor(a5)
SpriteListAnimation_ReturnWhileTimerActive:
    rts
SpriteListAnimation_RestartAtLoopCursor:
    move.l  SpriteListAnimation_LoopCursor(a5), SpriteListAnimation_CurrentCursor(a5)
    bra.opt  SpriteListAnimation_LoadNextRecord
/*
 * Selector $0174 edits a single sprite at fixed screen position ($120,$100).
 * Held bit 6 enables tile-index repeat; held bit 4 selects palette/flip edits,
 * and held bit 5 selects sprite size and the two signed offset bytes. Pressed
 * directions otherwise make one-step edits. Held bit 7 requests retirement.
 * The registry reaches this entry, but no scene constructor is established.
 * @input A5.l editable record; +$48 palette-selection word
 * @trash D0
 * @effect reads held/pressed controller 1; edits render, tile, size and offset fields or retires
 * @note the additional tile flags read from $FFFF808A retain their shared scene-owned view
 * @evidence Structural
 */
SpriteAttributeEditor_Update:
    btst  #PadButton_StartBit, Controller1_Held.w
    beq.opt  SpriteAttributeEditor_EditSprite
SpriteAttributeEditor_Retire:
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
SpriteAttributeEditor_EditSprite:
    move.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x100, recScreenY(a5)
    move.w  recTileAttributes(a5), d0
    btst  #PadButton_ABit, Controller1_Held.w
    beq.opt  SpriteAttributeEditor_HandlePressedDirection
    btst  #PadButton_UpBit, Controller1_Held.w
    beq.opt  SpriteAttributeEditor_DecrementTileIndexHeld
    addq.w  #0x1, d0
    bra.opt  SpriteAttributeEditor_CommitTileAttributes
SpriteAttributeEditor_DecrementTileIndexHeld:
    btst  #PadButton_DownBit, Controller1_Held.w
    beq.opt  SpriteAttributeEditor_CommitTileAttributes
    subq.w  #0x1, d0
    bra.opt  SpriteAttributeEditor_CommitTileAttributes
SpriteAttributeEditor_HandlePressedDirection:
    btst  #PadButton_BBit, Controller1_Held.w
    bne.opt  SpriteAttributeEditor_CommitTileAttributes
    btst  #PadButton_CBit, Controller1_Held.w
    bne.opt  SpriteAttributeEditor_CommitTileAttributes
    btst  #PadButton_UpBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_DecrementTileIndexPressed
    addq.w  #0x1, d0
    bra.opt  SpriteAttributeEditor_CommitTileAttributes
SpriteAttributeEditor_DecrementTileIndexPressed:
    btst  #PadButton_DownBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_CommitTileAttributes
    subq.w  #0x1, d0
SpriteAttributeEditor_CommitTileAttributes:
    andi.w  #VDP_TileIndexMask, d0
    andi.w  #VDP_TileFlipMask, recTileAttributes(a5)
    or.w  d0, recTileAttributes(a5)
    btst  #PadButton_BBit, Controller1_Held.w
    beq.opt  SpriteAttributeEditor_UpdateMappingFields
    btst  #PadButton_UpBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_ApplyPaletteSelection
    addi.w  #0x2000, SpriteAttributeEditor_TileAttributeFlags(a5)
SpriteAttributeEditor_ApplyPaletteSelection:
    andi.w  #VDP_TilePalette3, SpriteAttributeEditor_TileAttributeFlags(a5)
    move.w  SpriteAttributeEditor_TileAttributeFlags(a5), d0
    or.w  d0, recTileAttributes(a5)
    move.w  (SceneWorkspace8000+0x8A).w, d0
    or.w  d0, recTileAttributes(a5)
    btst  #PadButton_DownBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_HandleHorizontalFlip
    eori.w  #VDP_TileVFlip, recTileAttributes(a5)
SpriteAttributeEditor_HandleHorizontalFlip:
    btst  #PadButton_RightBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_UpdateMappingFields
    eori.w  #VDP_TileHFlip, recTileAttributes(a5)
SpriteAttributeEditor_UpdateMappingFields:
    btst  #PadButton_CBit, Controller1_Held.w
    beq.opt  SpriteAttributeEditor_Return
    btst  #PadButton_UpBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_CommitSpriteSize
    addi.w  #0x100, recSingleSpriteSizeAndLink(a5)
SpriteAttributeEditor_CommitSpriteSize:
    andi.w  #SpriteEdit_SizeMask, recSingleSpriteSizeAndLink(a5)
    btst  #PadButton_DownBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_IncrementSpriteYOffset
    move.w  recSingleSpriteOffsets(a5), d0
    andi.w  #SpriteEdit_OffsetYMask, recSingleSpriteOffsets(a5)
    addi.w  #0x100, d0
    andi.w  #0xff00, d0
    or.w  d0, recSingleSpriteOffsets(a5)
SpriteAttributeEditor_IncrementSpriteYOffset:
    btst  #PadButton_RightBit, Controller1_Pressed.w
    beq.opt  SpriteAttributeEditor_Return
    move.w  recSingleSpriteOffsets(a5), d0
    andi.w  #SpriteEdit_OffsetXMask, recSingleSpriteOffsets(a5)
    addi.w  #0x1, d0
    andi.w  #0xff, d0
    or.w  d0, recSingleSpriteOffsets(a5)
SpriteAttributeEditor_Return:
    rts
