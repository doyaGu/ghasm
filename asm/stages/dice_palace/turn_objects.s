/* MODULE OWNERSHIP */
/* @module dice_palace_turn_objects $041F1E $042358 */
/* @region m68k_code dice_palace_player_marker $041F1E $041FD8 */
/* @region pointer_table dice_palace_turn_phase_table $041FD8 $041FF0 */
/* @region m68k_code dice_palace_turn_prompt_phases $041FF0 $042086 */
/* @region structured_data dice_palace_turn_prompt_messages $042086 $04209E */
/* @region m68k_code dice_palace_turn_die_roll_and_resolution_phases $04209E $042262 */
/* @region structured_data dice_palace_turn_rolling_tiles $042262 $04226A */
/* @region m68k_code dice_palace_turn_die_face_setup $04226A $042288 */
/* @region structured_data dice_palace_turn_die_face_tiles $042288 $04228E */
/* @region m68k_code dice_palace_turn_die_physics $04228E $042358 */
/* @external BannerText_PlayerOne_01 $03A36C */
/* @external BannerText_PlayerOne_02 $03A3B7 */
/* @external BannerText_PlayerTwo_01 $03A38A */
/* @external BannerText_PlayerTwo_02 $03A3D3 */
/* @external BannerText_ThrowAgain $03A3A8 */
/* @external BannerText_ThrowTheDie_01 $03A34A */
/* @external BannerText_ThrowTheDie_02 $03A35B */
/* @external Player1_MarkerFrame $0E0B82 */
/* @external Player2_MarkerFrame $0E0B8E */
/* @external Random_Next $003630 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external DicePalaceTurnPalettePatch_Player1 $041C72 */
/* @external DicePalaceTurnPalettePatch_Player2 $041C7A */
/* @external DicePalaceTurnPalettePatch_BothPlayers $041C82 */
/* @external DicePalaceTurn_ApplyPalettePatch $041C50 */
/* END MODULE OWNERSHIP */
/*
 * Fixed Dice Palace markers ($0320) and turn/die controller ($027C).
 * Board setup partially rebuilds DE80/DEE0/DF40; the board owns their movement
 * and eventual retirement. Markers refresh linked player-number lettering.
 * The six turn phases handle prompt, throw, contact-based player selection and
 * publication of a ready-tagged 0/2/4 board-move offset (one/two/three steps).
 * Die art is the board overlay's 91-tile $6000 run; lettering uses the shared
 * banner font. Scheduler motion and collision pairing are external services.
 */

    .section .rom.dice_palace_turn_objects,"ax",@progbits
    .global DicePalacePlayerMarker_Update
    .global DicePalaceTurnController_Update

    .extern SoundCommandQueue_Enqueue
    .extern Random_Next
    .extern BannerText_ThrowTheDie_01
    .extern BannerText_ThrowTheDie_02
    .extern BannerText_PlayerOne_01
    .extern BannerText_PlayerTwo_01
    .extern BannerText_ThrowAgain
    .extern BannerText_PlayerOne_02
    .extern BannerText_PlayerTwo_02
    .extern DicePalaceTurn_ApplyPalettePatch
    .extern DicePalaceTurnPalettePatch_Player1
    .extern DicePalaceTurnPalettePatch_Player2
    .extern DicePalaceTurnPalettePatch_BothPlayers
    .extern Player1_MarkerFrame
    .extern Player2_MarkerFrame

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/banner_modes.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/sound/sound_control.inc"

    .equ DicePalaceTurn_Clear, 0x0
    .equ DicePrompt_ThrowAgainBit, 2

/*
 * @input A5.l fixed player-marker record at DE80 or DEE0
 * @trash D0 D1 A0
 * @effect active markers OR render-enabled and copy integer XY to C9E0/CA40,
 * label Y minus 16. Every sixteenth frame partially installs selector $057C,
 * packed font mapping, priority and lifetime 8; other fields/fractions survive.
 * TimedRetireEffect_Update decrements to -1 on its ninth call, then pool cleanup
 * clears the label. Label slots precede markers in the board's pool scan.
 * Inactive markers clear their saved/live board slot, clear rendering and park
 * integer XY at ($B0,$D0), without clearing the old lettering or motion.
 * Any non-DE80 input takes the P2 route; callers supply DE80/DEE0 only.
 * No queue/port write; other GP registers preserved, SP balanced, CCR internal.
 * @evidence Confirmed
 */
DicePalacePlayerMarker_Update:
    cmpa.w  #DicePalacePlayer1MarkerRecord, a5
    bne.opt  DicePalacePlayerMarker_UpdatePlayer2
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.opt  DicePalacePlayerMarker_DisablePlayer1
    movea.w  #DicePalacePlayer1LabelRecord, a0
    move.l  #Player1_MarkerFrame, d1
DicePalacePlayerMarker_UpdateLinkedLettering:
    ori.w  #RecControl_RenderEnabled, recRenderState(a5)
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    subi.w  #0x10, recScreenY(a0)
    move.w  SceneFrameCounter.w, d0
    andi.w  #0xf, d0
    bne.opt  DicePalacePlayerMarker_UpdateReturn
    move.w  #ObjectSelector_DicePalacePlayerLabel, recType(a0)
    move.w  #0x7B4|VDP_TilePriority, recTileAttributes(a0)
    move.w  #RecControl_RenderEnabled+RecControl_PackedMapping, recRenderState(a0)
    move.l  d1, recMappingFrame(a0)
    move.b  #0xbc, recRenderPriorityBucket(a0)
    move.w  #0x8, dicePalacePlayerLabelLifetime(a0)
DicePalacePlayerMarker_UpdateReturn:
    rts
DicePalacePlayerMarker_DisablePlayer1:
    clr.w  DicePalacePlayer1BoardSlot.w
    bra.opt  DicePalacePlayerMarker_ResetInactiveMarker
DicePalacePlayerMarker_UpdatePlayer2:
    movea.w  #DicePalacePlayer2LabelRecord, a0
    move.l  #Player2_MarkerFrame, d1
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  DicePalacePlayerMarker_UpdateLinkedLettering
    clr.w  DicePalacePlayer2BoardSlot.w
DicePalacePlayerMarker_ResetInactiveMarker:
    bclr  #RecControl_RenderEnabledBit, recRenderState(a5)
    clr.w  dicePalaceMarkerBoardSlot(a5)
    move.w  #0xb0, recScreenX(a5)
    move.w  #0xd0, recScreenY(a5)
    rts
/*
 * @input A5.l fixed Dice Palace turn/die controller record at DF40
 * phase is $00..$14 in steps of four; nonzero two-player prompts are 1..6.
 * @trash D0 D7 A0
 * @preserve D1
 * @effect contact status bit 1 preempts any phase into player selection; policy
 * bit 1 defers it one call. +$42 is compared with A400/A600, not dereferenced.
 * Ready is bit 15 of the flags WORD (bit 7 at its high-byte address); publication
 * ORs the whole retained flag word with the 0/2/4 roll, without retiring the die.
 * Roll draws advance the shared PRNG; boundary/floor bounces may enqueue $E6.
 * Palette patches affect current/target RAM only. Motion integration, contact
 * delivery and board consumption/retirement are external. No direct port write;
 * other GP registers preserved, SP balanced, CCR internal.
 * @evidence Confirmed
 */
DicePalaceTurnController_Update:
    btst  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    beq.opt  DicePalaceTurnController_DispatchPhase
    bclr  #CollisionStatus_MutualSubjectBit, recCollisionStatus(a5)
    move.w  #DicePalaceTurnController_Phase_PlayerSelection_SelectActive, dicePalaceTurnPhase(a5)
DicePalaceTurnController_DispatchPhase:
    movea.w  dicePalaceTurnPhase(a5), a0
    movea.l  DicePalaceTurnController_PhaseTable(pc, a0.w), a0
    jmp  (a0)

DicePalaceTurnController_PhaseTable:
    .4byte  DicePalaceTurnController_Prompt_Initialize /* phase $00 */
    .4byte  DicePalaceTurnController_Prompt_Show /* phase $04 */
    .4byte  DicePalaceTurnController_DieRoll_Launch /* phase $08 */
    .4byte  DicePalaceTurnController_DieRoll_Animate /* phase $0C */
    .4byte  DicePalaceTurnController_PublishRoll /* phase $10 */
    .4byte  DicePalaceTurnController_PlayerSelection_SelectActive /* phase $14 */

DicePalaceTurnController_Prompt_Initialize:
    addq.w  #0x4, dicePalaceTurnPhase(a5)
    cmpi.w  #0x0, DicePalaceTurnPrompt.w
    bne.opt  DicePalaceTurnController_InitializePrompt
    move.w  #DicePalaceTurn_Ready, dicePalaceTurnFlags(a5)
    move.w  #0x0, dicePalaceTurnPromptDelay(a5)
    rts
DicePalaceTurnController_InitializePrompt:
    move.w  #DicePalaceTurn_Clear, dicePalaceTurnFlags(a5)
    move.w  #0x40, dicePalaceTurnPromptDelay(a5)
    movea.l  #DicePalaceTurnPalettePatch_Player1, a0
    bra.w  DicePalaceTurn_ApplyPalettePatch
DicePalaceTurnController_Prompt_Show:
    subq.w  #0x1, dicePalaceTurnPromptDelay(a5)
    bpl.opt  DicePalaceTurnController_WaitForPromptReturn
    addq.w  #0x4, dicePalaceTurnPhase(a5)
    move.w  DicePalaceTurnPrompt.w, d0
    beq.opt  DicePalaceTurnController_WaitForPromptReturn
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #0x100, BannerTimer.w
    move.w  #BannerTiming_Steady, BannerTimingMask.w
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.opt  DicePalaceTurnController_SelectMultiplayerPrompt
    btst  #DicePrompt_ThrowAgainBit, DicePalaceTurnPromptFlags.w
    bne.opt  DicePalaceTurnController_UseThrowAgainPrompt
    move.l  #BannerText_ThrowTheDie_02, BannerMessageListCursor.w
    rts
DicePalaceTurnController_UseThrowAgainPrompt:
    move.l  #BannerText_ThrowAgain, BannerMessageListCursor.w
    rts
DicePalaceTurnController_SelectMultiplayerPrompt:
    andi.w  #0x7, d0
    asl.w  #0x2, d0
    subq.w  #0x4, d0
    movea.l  #DicePalaceTurnController_PromptMessages, a0
    move.l  (a0, d0.w), BannerMessageListCursor.w
DicePalaceTurnController_WaitForPromptReturn:
    rts

/*
 * Two-player prompt rows 1..6, indexed by ((prompt & 7)-1)*4.
 * SelectNextPlayerPrompt produces 1/2/3 from the committed-player mask; bit 2
 * selects repeat-turn wording. Rows 3/4 share the player-agnostic message.
 * Prompt zero bypasses this table; row 7 is outside the caller contract.
 */
DicePalaceTurnController_PromptMessages:
    .4byte  BannerText_PlayerOne_01 /* prompt 1 */
    .4byte  BannerText_PlayerTwo_01 /* prompt 2 */
    .4byte  BannerText_ThrowTheDie_01 /* prompt 3 */
    .4byte  BannerText_ThrowTheDie_01 /* prompt 4 */
    .4byte  BannerText_PlayerOne_02 /* prompt 5 */
    .4byte  BannerText_PlayerTwo_02 /* prompt 6 */

DicePalaceTurnController_DieRoll_Launch:
    /* Bounds/render mode and integer XY only: motion, fractions, flags,
       priority, contact policy/link and neutral membership remain retained. */
    addq.w  #0x4, dicePalaceTurnPhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.l  #RecBounds(-6, 6, -6, 6), recPrimaryBoundsLocalTop(a5)
    cmpi.w  #0x0, DicePalaceTurnPrompt.w
    beq.opt  DicePalaceTurnController_UseLinkedRecordPosition
    move.b  #(1<<CollisionList6Bit), recCollisionMembership(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x80, recScreenY(a5)
    rts
DicePalaceTurnController_UseLinkedRecordPosition:
    move.w  DicePalaceTurnLinkedDisplayX.w, recScreenX(a5)
    move.w  DicePalaceTurnLinkedDisplayY.w, recScreenY(a5)
    rts
DicePalaceTurnController_DieRoll_Animate:
    bsr.w  DicePalaceTurnController_SetRollingAnimation
    bsr.w  DicePalaceTurnController_BounceWithinLane
    bsr.w  DicePalaceTurnController_DecelerateHorizontalMotion
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  DicePalaceTurnController_UpdateBounceReturn
    cmpi.w  #0x0, DicePalaceTurnPrompt.w
    bne.opt  DicePalaceTurnController_CheckActivePromptBounceHeight
    cmpi.w  #0x144, recScreenY(a5)
    bmi.opt  DicePalaceTurnController_UpdateBounceReturn
    bra.opt  DicePalaceTurnController_BounceDie
DicePalaceTurnController_CheckActivePromptBounceHeight:
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  DicePalaceTurnController_UpdateBounceReturn
DicePalaceTurnController_BounceDie:
    move.l  recMotionY(a5), d0
    cmpi.l  #0xa000, d0
    bmi.opt  DicePalaceTurnController_CompleteThrow
    asr.l  #0x1, d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionY(a5)
    bsr.w  DicePalaceTurnController_DecelerateHorizontalMotion
    move.b  #Dpcm_Bounce, d0
    jsr  SoundCommandQueue_Enqueue.l
    bra.opt  DicePalaceTurnController_RollAndAnimateDie
DicePalaceTurnController_UpdateBounceReturn:
    rts
DicePalaceTurnController_CompleteThrow:
    /* Only ready throws leave the collision list; flags are not cleared. */
    btst  #DicePalaceTurn_ReadyBit, dicePalaceTurnFlags(a5)
    beq.opt  DicePalaceTurnController_AdvanceAfterThrow
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
DicePalaceTurnController_AdvanceAfterThrow:
    addq.w  #0x4, dicePalaceTurnPhase(a5)
    move.l  #0x0, recMotionY(a5)
DicePalaceTurnController_RollAndAnimateDie:
    bsr.w  DicePalaceTurnController_RollDie
    bra.w  DicePalaceTurnController_SetDieFaceAnimation
DicePalaceTurnController_PublishRoll:
    /* Repeats every update until board retirement/reinitialization. */
    move.w  #0x5, d7
DicePalaceTurnController_StepSpeedLoop:
    bsr.w  DicePalaceTurnController_DecelerateHorizontalMotion
    dbra  d7, DicePalaceTurnController_StepSpeedLoop
    bsr.w  DicePalaceTurnController_BounceWithinLane
    move.w  dicePalaceTurnRoll(a5), DicePalaceDieResult.w
    move.w  dicePalaceTurnFlags(a5), d0
    or.w  d0, DicePalaceDieResult.w
    rts
DicePalaceTurnController_PlayerSelection_SelectActive:
    bsr.w  DicePalaceTurnController_SetRollingAnimation
    bclr  #CollisionPolicy_HeldBit, recCollisionPolicy(a5)
    bne.opt  DicePalaceTurnController_SelectPlayerReturn
    move.w  #DicePalaceTurnController_Phase_DieRoll_Animate, dicePalaceTurnPhase(a5)
    cmpi.w  #DicePalacePlayer1Record, dicePalaceTurnLinkedPlayerRecord(a5)
    beq.opt  DicePalaceTurnController_SelectPlayer1
    cmpi.w  #DicePalacePlayer2Record, dicePalaceTurnLinkedPlayerRecord(a5)
    beq.opt  DicePalaceTurnController_SelectPlayer2
    clr.w  dicePalaceTurnFlags(a5)
    movea.l  #DicePalaceTurnPalettePatch_Player1, a0
    bra.w  DicePalaceTurn_ApplyPalettePatch
DicePalaceTurnController_SelectPlayer1:
    movea.l  #DicePalaceTurnPalettePatch_Player2, a0
    bsr.w  DicePalaceTurn_ApplyPalettePatch
    btst  #ActivePlayer1Bit, DicePalaceTurnPromptFlags.w
    beq.opt  DicePalaceTurnController_PromptPlayer2
    move.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    move.w  #DicePalacePlayer1MarkerRecord, DicePalaceActiveMarkerRecord.w
    move.w  #DicePalaceTurn_Ready, dicePalaceTurnFlags(a5)
    rts
DicePalaceTurnController_SelectPlayer2:
    movea.l  #DicePalaceTurnPalettePatch_BothPlayers, a0
    bsr.w  DicePalaceTurn_ApplyPalettePatch
    btst  #ActivePlayer2Bit, DicePalaceTurnPromptFlags.w
    beq.opt  DicePalaceTurnController_PromptPlayer1
    move.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    move.w  #DicePalacePlayer2MarkerRecord, DicePalaceActiveMarkerRecord.w
    move.w  #DicePalaceTurn_Ready, dicePalaceTurnFlags(a5)
DicePalaceTurnController_SelectPlayerReturn:
    rts
DicePalaceTurnController_PromptPlayer2:
    move.l  #BannerText_PlayerTwo_01, BannerMessageListCursor.w
    bra.opt  DicePalaceTurnController_BeginPlayerPrompt
DicePalaceTurnController_PromptPlayer1:
    move.l  #BannerText_PlayerOne_01, BannerMessageListCursor.w
DicePalaceTurnController_BeginPlayerPrompt:
    move.w  #BannerMode_ShowUntilTimeout, BannerMode.w
    move.w  #0x80, BannerTimer.w
    move.w  #BannerTiming_Steady, BannerTimingMask.w
    move.w  #DicePalaceTurn_Clear, dicePalaceTurnFlags(a5)
    rts
DicePalaceTurnController_SetRollingAnimation:
    move.w  #SingleSprite_Size32x32, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center32x32, recSingleSpriteOffsets(a5)
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x1, d0
    andi.w  #0x6, d0
    movea.l  #DicePalaceTurnController_RollingAnimationTiles, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    rts

/*
 * Four 4x4-tile frames in the resident board overlay; palette 1, no priority.
 * Hold each four scene frames: byte offset (frame >> 1) & 6.
 * Signed X/Y offsets (-16,-16).
 */
DicePalaceTurnController_RollingAnimationTiles:
    .2byte  0x231B,0x232B,0x233B,0x234B

DicePalaceTurnController_SetDieFaceAnimation:
    move.w  #SingleSprite_Size24x24, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center24x24, recSingleSpriteOffsets(a5)
    move.w  dicePalaceTurnRoll(a5), d0
    movea.l  #DicePalaceTurnController_DieFaceTiles, a0
    move.w  (a0, d0.w), recTileAttributes(a5)
    rts

/*
 * Three 3x3-tile faces at overlay tile offsets 0/9/18; palette 1, no priority.
 * Roll is an even byte offset 0/2/4, not a displayed number or a six-face die.
 * Signed X/Y offsets (-12,-12); rolling art follows at overlay offset 27.
 */
DicePalaceTurnController_DieFaceTiles:
    .2byte  0x2300,0x2309,0x2312

DicePalaceTurnController_RollDie:
    /* Advance shared RNG once, then ((new high word's low byte + 2) % 3)*2. */
    jsr  Random_Next.l
    moveq  #0x0, d0
    move.w  RandomState.w, d0
    andi.w  #0xff, d0
    addq.w  #0x2, d0
    divs.w  #0x3, d0
    swap  d0
    asl.w  #0x1, d0
    move.w  d0, dicePalaceTurnRoll(a5)
    rts
DicePalaceTurnController_DecelerateHorizontalMotion:
    /* N-only wrapped comparisons, not a saturating signed-magnitude clamp. */
    btst  #0x7, recMotionX(a5)
    bne.opt  DicePalaceTurnController_DecelerateNegativeMotion
    subi.l  #0x200, recMotionX(a5)
    cmpi.l  #0x400, recMotionX(a5)
    bmi.opt  DicePalaceTurnController_ClearHorizontalMotion
    rts
DicePalaceTurnController_DecelerateNegativeMotion:
    addi.l  #0x200, recMotionX(a5)
    cmpi.l  #-0x400, recMotionX(a5)
    bmi.opt  DicePalaceTurnController_StepSpeedReturn
DicePalaceTurnController_ClearHorizontalMotion:
    move.l  #0x0, recMotionX(a5)
DicePalaceTurnController_StepSpeedReturn:
    rts
DicePalaceTurnController_BounceWithinLane:
    cmpi.w  #0x0, DicePalaceTurnPrompt.w
    bne.opt  DicePalaceTurnController_CheckPlayerLaneBounds
    btst  #0x7, recMotionX(a5)
    bne.opt  DicePalaceTurnController_CheckNeutralLaneLeftBound
    cmpi.w  #0x198, recScreenX(a5)
    bpl.opt  DicePalaceTurnController_ReverseHorizontalMotion
    rts
DicePalaceTurnController_CheckNeutralLaneLeftBound:
    cmpi.w  #0xa8, recScreenX(a5)
    bmi.opt  DicePalaceTurnController_ReverseHorizontalMotion
    rts
DicePalaceTurnController_CheckPlayerLaneBounds:
    btst  #0x7, recMotionX(a5)
    bne.opt  DicePalaceTurnController_CheckPlayerLaneLeftBound
    cmpi.w  #0x1b0, recScreenX(a5)
    bpl.opt  DicePalaceTurnController_ReverseHorizontalMotion
    rts
DicePalaceTurnController_CheckPlayerLaneLeftBound:
    cmpi.w  #0x90, recScreenX(a5)
    bmi.opt  DicePalaceTurnController_ReverseHorizontalMotion
DicePalaceTurnController_ClampToLaneReturn:
    rts
DicePalaceTurnController_ReverseHorizontalMotion:
    move.l  recMotionX(a5), d0
    eori.l  #0xffffffff, d0
    addq.l  #0x1, d0
    move.l  d0, recMotionX(a5)
    beq.opt  DicePalaceTurnController_ClampToLaneReturn
    move.b  #Dpcm_Bounce, d0
    jmp  SoundCommandQueue_Enqueue.l
