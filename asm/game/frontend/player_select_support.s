/* MODULE OWNERSHIP */
/* @module player_select_support $00EB58 $00F0E2 */
/* @region m68k_code player_select_support_code_a $00EB58 $00EFC8 */
/* @region structured_data stage_progress_health_tables $00EFC8 $00EFF6 */
/* @region m68k_code player_select_support_code_b $00EFF6 $00F016 */
/* @region structured_data player_select_variant_tables $00F016 $00F02A */
/* @region m68k_code player_select_support_code_c $00F02A $00F0E2 */
/* @external PlayerDamage_RandomizeEventGrace $012B8E */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Player Select record initialization and handoff support.
 *
 * The active-player mask at ActivePlayerMask selects the fixed player records at
 * $FFFFA400 and $FFFFA600. This module clears or preserves shot variants and
 * weapon choices, constructs the gameplay records after selection, chooses
 * record selectors from two small word tables, and places the active
 * records.
 */

    .section .rom.player_select_support,"ax",@progbits

    .global PlayerSelect_InitializeSelectionRecords
    .global PlayerSelect_ResetCurrentPlayerSelection
    .global PlayerSelect_ResetPlayer0Selection
    .global PlayerSelect_ActivateCurrentPlayer
    .global PlayerSelect_RestoreSelectionRecords
    .global PlayerSelect_SaveLoadoutChoices
    .global PlayerSelect_InitializeActivePlayerRecords
    .global StageProgress_ConfigurePlayerHealth
    .global PlayerSelect_ApplyRecordTypeSet
    .global PlayerSelect_PlaceActivePlayerRecords
    .global PlayerSelect_PlacePlayer0Record
    .global PlayerSelect_PlacePlayer1Record

    .extern PlayerDamage_RandomizeEventGrace
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/game/frontend.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/game/player_fields.inc"
    .include "../../gnu/system/vblank_tasks.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game/hud.inc"
    .include "../../gnu/game/player_states.inc"

    .equ PlayerBoundary_BothAxes, (1<<PlayerBoundary_VerticalClampBit)|(1<<PlayerBoundary_HorizontalClampBit)
    .equ PlayerEncounter_ClearLatch, ~(1<<(PlayerEncounterTransitionLatchBit+8))&0xFFFF
    .equ CompletedStage_AllFourMask, 0xF

/*
 * Initialize P1, P2, or both from the mode committed by the title menu.
 * @input PlayerModeSelectionOffset $00/$04/$08; saved loadouts
 * @trash D0 A5
 * @preserve D1-D7 A0-A4 A6
 * @effect Active mask, selection fields, saved loadouts, HUD phase and counter
 * @note D0.w is mode minus $04; A5 is the last initialized fixed record.
 *       P1 precedes P2. Upper SR retained; CCR/X follow the final counter add.
 */
PlayerSelect_InitializeSelectionRecords:
    move.w  PlayerModeSelectionOffset.w, d0
    subq.w  #PlayerMode_SoloController2, d0
    beq.ps  PlayerSelect_InitializePlayer2Only
    bpl.ps  PlayerSelect_InitializeTwoPlayers
    move.b  #ActivePlayer1Mask, ActivePlayerMask.w
    jsr  PlayerSelect_ResetPlayer0Selection(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.w  playerShotVariant(a5), SavedPlayer1ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer1Weapon.w
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    rts
PlayerSelect_InitializePlayer2Only:
    move.b  #ActivePlayer2Mask, ActivePlayerMask.w
    jsr  PlayerSelect_ResetPlayer1Selection(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.w  playerShotVariant(a5), SavedPlayer2ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer2Weapon.w
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    rts
PlayerSelect_InitializeTwoPlayers:
    move.b  #ActivePlayerBothMask, ActivePlayerMask.w
    jsr  PlayerSelect_ResetPlayer0Selection(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.w  playerShotVariant(a5), SavedPlayer1ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer1Weapon.w
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    jsr  PlayerSelect_ResetPlayer1Selection(pc)
    .if GH_PERF == 0
    nop
    .endif
    move.w  playerShotVariant(a5), SavedPlayer2ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer2Weapon.w
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    rts

/*
 * Restore the saved shot/weapon pair for the fixed player record supplied
 * in A5, then clear the remaining selection fields.
 * @input A5 canonical sign-extended Player1Record or Player2Record
 * @output A5 selected fixed record
 * @preserve D0-D7 A0-A4 A6
 * @effect Live loadout, secondary weapon, byte selection mode, BCD score,
 *         reset byte $6C and selection step; other record fields retained
 * @note CMPA.w compares full A5 with sign-extended $A400; every other
 *       address selects P2, including a zero-extended P1 bus alias.
 *       Upper SR and X retained; NZVC = $04.
 */
PlayerSelect_ResetCurrentPlayerSelection:
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerSelect_ResetPlayer1Selection
/* @output A5 canonical Player1Record
 * @preserve D0-D7 A0-A4 A6
 * @effect Same selection-field reset as ResetCurrentPlayerSelection, for P1
 * @note Upper SR and X retained; NZVC = $04. */
PlayerSelect_ResetPlayer0Selection:
    lea.l  Player1Record.w, a5
    move.w  SavedPlayer1ShotVariant.w, playerShotVariant(a5)
    move.w  SavedPlayer1Weapon.w, playerPrimaryWeapon(a5)
    bra.ps  PlayerSelect_ClearSelectionFields
PlayerSelect_ResetPlayer1Selection:
    lea.l  Player2Record.w, a5
    move.w  SavedPlayer2ShotVariant.w, playerShotVariant(a5)
    move.w  SavedPlayer2Weapon.w, playerPrimaryWeapon(a5)
PlayerSelect_ClearSelectionFields:
    clr.w  playerSecondaryWeapon(a5)
    move.b  #PlayerWeaponMode_Both, playerWeaponSelectionMode(a5)
    move.l  #0x0, playerScoreBcd(a5)
    move.b  #0x0, playerScoreBcdLastByte(a5)
    clr.b  playerSelectionResetByte6C(a5)
    clr.w  playerSelectionStep(a5)
    rts

/*
 * Mark the A5 player active, preserve its chosen loadout, and rebuild the
 * corresponding gameplay record.
 * @input A5 canonical fixed player record; live loadout; valid record type set
 * @trash D0 A5
 * @preserve D1-D7 A0-A4 A6
 * @effect Active mask, saved loadout, gameplay rebuild, PRNG, sound queue,
 *         copied partner runtime fields and (only in Gameplay) both vitalities
 * @note Signed ASR splits partner vitality without clamping; outside Gameplay
 *       destination vitality is retained. Exact mask $03 shifts X by -$20.
 *       Upper SR retained; CCR/X path-dependent. No hardware writes.
 */
PlayerSelect_ActivateCurrentPlayer:
    addq.w  #0x1, playerEncounterTransitionField(a5)
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerSelect_ActivatePlayer2
    bset  #ActivePlayer1Bit, ActivePlayerMask.w
    move.w  playerShotVariant(a5), SavedPlayer1ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer1Weapon.w
    bra.ps  PlayerSelect_CopyPlayer2StateToPlayer1
PlayerSelect_ActivatePlayer2:
    bset  #ActivePlayer2Bit, ActivePlayerMask.w
    move.w  playerShotVariant(a5), SavedPlayer2ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer2Weapon.w
    bra.w  PlayerSelect_CopyPlayer1StateToPlayer2
/* Retained instructions: neither normal activation branch falls through here. */
    cmpa.w  #Player1Record, a5
    bne.w  PlayerSelect_CopyPlayer1StateToPlayer2
PlayerSelect_CopyPlayer2StateToPlayer1:
    bsr.w  PlayerSelect_InitializePlayer0Record
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  (Player2Record+playerState).w, playerState(a5)
    cmpi.w  #GameState_Gameplay, GameStateTableOffset.w
    bne.ps  PlayerSelect_CopyPlayer2RuntimeToPlayer1
    clr.w  playerState(a5)
    move.w  Player2Vitality.w, d0
    asr.w  #0x1, d0
    sub.w  d0, Player2Vitality.w
    move.w  d0, recVitality(a5)
PlayerSelect_CopyPlayer2RuntimeToPlayer1:
    move.w  (Player2Record+recScreenX).w, recScreenX(a5)
    move.w  (Player2Record+recScreenY).w, recScreenY(a5)
    move.l  (Player2Record+recMotionX).w, recMotionX(a5)
    move.l  (Player2Record+recMotionY).w, recMotionY(a5)
    move.w  (Player2Record+recRenderState).w, d0
    ori.w  #0x8000, d0
    move.w  d0, recRenderState(a5)
    move.b  (Player2Record+playerBoundarySurfaceFlags).w, playerBoundarySurfaceFlags(a5)
    move.w  (Player2Record+recTileAttributes).w, d0
    andi.w  #0x9800, d0
    or.w  d0, recTileAttributes(a5)
    move.b  (Player2Record+recRenderPriorityBucket).w, recRenderPriorityBucket(a5)
    move.w  (Player2Record+playerSelectionStep).w, playerSelectionStep(a5)
    move.w  (Player2Record+playerActivationCopiedWordD8).w, playerActivationCopiedWordD8(a5)
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.ps  PlayerSelect_ActivatePlayer1_Return
    subi.w  #0x20, recScreenX(a5)
PlayerSelect_ActivatePlayer1_Return:
    rts
PlayerSelect_CopyPlayer1StateToPlayer2:
    bsr.w  PlayerSelect_InitializePlayer1Record
    move.b  #0xA1, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  (Player1Record+playerState).w, playerState(a5)
    cmpi.w  #GameState_Gameplay, GameStateTableOffset.w
    bne.ps  PlayerSelect_CopyPlayer1RuntimeToPlayer2
    clr.w  playerState(a5)
    move.w  Player1Vitality.w, d0
    asr.w  #0x1, d0
    sub.w  d0, Player1Vitality.w
    move.w  d0, recVitality(a5)
PlayerSelect_CopyPlayer1RuntimeToPlayer2:
    move.w  (Player1Record+recScreenX).w, recScreenX(a5)
    move.w  (Player1Record+recScreenY).w, recScreenY(a5)
    move.l  (Player1Record+recMotionX).w, recMotionX(a5)
    move.l  (Player1Record+recMotionY).w, recMotionY(a5)
    move.w  (Player1Record+recRenderState).w, d0
    ori.w  #0x8000, d0
    move.w  d0, recRenderState(a5)
    move.b  (Player1Record+playerBoundarySurfaceFlags).w, playerBoundarySurfaceFlags(a5)
    move.w  (Player1Record+recTileAttributes).w, d0
    andi.w  #0x9800, d0
    or.w  d0, recTileAttributes(a5)
    move.b  (Player1Record+recRenderPriorityBucket).w, recRenderPriorityBucket(a5)
    move.w  (Player1Record+playerSelectionStep).w, playerSelectionStep(a5)
    move.w  (Player1Record+playerActivationCopiedWordD8).w, playerActivationCopiedWordD8(a5)
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.ps  PlayerSelect_ActivatePlayer2_Return
    subi.w  #0x20, recScreenX(a5)
PlayerSelect_ActivatePlayer2_Return:
    rts
/*
 * CONTINUE enters here to rebuild the active selection record(s) from the
 * player/controller mode previously committed by the title menu.
 * @input PlayerModeSelectionOffset $00/$04/$08; saved loadouts
 * @trash D0 A5
 * @preserve D1-D7 A0-A4 A6
 * @effect Same selection reset/mask/HUD/counter as initialization, but no
 *         writes to the saved loadout copies
 * @note P1 precedes P2; D0.w mode minus $04. Upper SR retained; CCR/X
 *       follow the final counter add. Does not rebuild gameplay records.
 */
PlayerSelect_RestoreSelectionRecords:
    move.w  PlayerModeSelectionOffset.w, d0
    subq.w  #PlayerMode_SoloController2, d0
    beq.ps  PlayerSelect_RestorePlayer2Only
    bpl.ps  PlayerSelect_RestoreTwoPlayers
    move.b  #ActivePlayer1Mask, ActivePlayerMask.w
    jsr  PlayerSelect_ResetPlayer0Selection(pc)
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    rts
PlayerSelect_RestorePlayer2Only:
    move.b  #ActivePlayer2Mask, ActivePlayerMask.w
    jsr  PlayerSelect_ResetPlayer1Selection(pc)
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    rts
PlayerSelect_RestoreTwoPlayers:
    move.b  #ActivePlayerBothMask, ActivePlayerMask.w
    jsr  PlayerSelect_ResetPlayer0Selection(pc)
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    jsr  PlayerSelect_ResetPlayer1Selection(pc)
    move.w  #PlayerHud_PhaseActiveStatus, playerHudLifecyclePhase(a5)
    addq.w  #0x1, playerEncounterTransitionField(a5)
    rts
/*
 * Preserve each active record's shot variant ($CA) and weapon ($6E).
 * @output A5 last saved record, or unchanged if neither low mask bit is set
 * @preserve D0-D7 A0-A4 A6
 * @effect Saved loadouts only; P2 precedes P1
 * @note Upper SR and X retained; NZVC path-dependent.
 */
PlayerSelect_SaveLoadoutChoices:
    bsr.ps  PlayerSelect_SavePlayer2Loadout
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  PlayerSelect_SavePlayer1Loadout_Return
    lea.l  Player1Record.w, a5
    move.w  playerShotVariant(a5), SavedPlayer1ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer1Weapon.w
PlayerSelect_SavePlayer1Loadout_Return:
    rts
PlayerSelect_SavePlayer2Loadout:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  PlayerSelect_SavePlayer2Loadout_Return
    lea.l  Player2Record.w, a5
    move.w  playerShotVariant(a5), SavedPlayer2ShotVariant.w
    move.w  playerPrimaryWeapon(a5), SavedPlayer2Weapon.w
PlayerSelect_SavePlayer2Loadout_Return:
    rts
/*
 * Rebuild active player records while retaining the selected variants.
 * @input Low mask bits select P1/P2; live loadouts; record type set
 * @trash D0 A5
 * @preserve D1-D7 A0-A4 A6
 * @effect Clear both encounter word bit-15 latches, then rebuild P1 before P2;
 *         one PRNG draw per active player and corresponding runtime flag bit
 * @note Does not read saved loadouts or derive vitality. Retains score, HUD
 *       lifecycle, loadout and unspecified extension fields. Upper SR retained;
 *       CCR/X path-dependent. No hardware writes.
 */
PlayerSelect_InitializeActivePlayerRecords:
    bclr  #PlayerEncounterTransitionLatchBit, Player1EncounterTransitionField.w
    bclr  #PlayerEncounterTransitionLatchBit, Player2EncounterTransitionField.w
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  PlayerSelect_InitializePlayer2IfActive
    bsr.ps  PlayerSelect_InitializePlayer0Record
PlayerSelect_InitializePlayer2IfActive:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.ps  PlayerSelect_InitializePlayer1Record
    rts
PlayerSelect_InitializePlayer0Record:
    lea.l  Player1Record.w, a5
    bsr.ps  PlayerSelect_ClearGameplayRecord
    move.w  #PlayerSpriteCache_Player1TileBase|VDP_TilePalette2, recTileAttributes(a5)
    move.b  #1<<CollisionPolicy_Player1OwnerBit, recCollisionPolicy(a5)
    move.w  #PlayerSpriteCache_Player1Vram, recCachedTileDestination(a5)
    bset  #VBlankControl_Player1Bit, RuntimeControlFlags.w
    rts
PlayerSelect_InitializePlayer1Record:
    lea.l  Player2Record.w, a5
    bsr.ps  PlayerSelect_ClearGameplayRecord
    move.w  #PlayerSpriteCache_Player2TileBase|VDP_TilePalette3, recTileAttributes(a5)
    move.b  #1<<CollisionPolicy_Player2OwnerBit, recCollisionPolicy(a5)
    move.w  #PlayerSpriteCache_Player2Vram, recCachedTileDestination(a5)
    bset  #VBlankControl_Player2Bit, RuntimeControlFlags.w
    rts
PlayerSelect_ClearGameplayRecord:
/*
 * Apply the live record variant, then reset the explicit gameplay fields below.
 * This is a partial record rebuild, not a block clear or saved-loadout restore.
 */
    bsr.w  PlayerSelect_ApplyRecordTypeSet
    move.w  #PlayerState_Initialize, playerState(a5)
    clr.b  playerHeldInput(a5)
    clr.b  playerPressedInput(a5)
    clr.b  playerReleasedInput(a5)
    clr.l  recScreenX(a5)
    clr.l  recScreenY(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  playerInputAimAngle(a5)
    move.w  #RecControl_RenderMovingTimedPackedCamera, recRenderState(a5)
    move.b  #0x80, recRenderPriorityBucket(a5)
    clr.w  recTileAttributes(a5)
    move.w  #CollisionBoundsMode_Player, recCollisionBoundsMode(a5)
    clr.b  recSolidSideMask(a5)
    clr.b  recSolidContactFlags(a5)
    clr.w  playerInputProviderOffset(a5)
    clr.w  playerSurfaceSideClass(a5)
    clr.w  playerAirDirectionSelector(a5)
    clr.w  playerInputInhibitTimer(a5)
    clr.w  playerTimedEffectTimer(a5)
    bsr.w  PlayerDamage_RandomizeEventGrace
    clr.b  playerPoseFacingCorrectionFlags(a5)
    move.b  #HudRefresh_Dirty, playerHudUpdateFlags(a5)
    clr.w  playerSurfaceContact(a5)
    clr.w  playerHorizontalContactCode(a5)
    move.b  #PlayerBoundary_BothAxes, playerBoundarySurfaceFlags(a5)
    clr.l  playerLinkedMotionX(a5)
    clr.l  playerLinkedMotionY(a5)
    clr.w  playerRequestedPose(a5)
    clr.w  playerActionTimer(a5)
    clr.w  playerAttackStep(a5)
    clr.b  playerAttackFlags(a5)
    clr.b  playerLinkedRecordSideFlags(a5)
    clr.w  playerWeaponSequenceCounter(a5)
    clr.w  playerWeaponAimAngle(a5)
    clr.w  playerFrameOffsetX(a5)
    clr.w  playerFrameOffsetY(a5)
    move.w  a5, playerWeaponTargetCursor(a5)
    clr.w  playerWeaponPathProgress(a5)
    clr.w  playerWeaponAimDelta(a5)
    clr.b  playerAirborneAttackLatch(a5)
    clr.b  playerAirPoseTransitionLatch(a5)
    clr.w  playerAttackDirectionAngle(a5)
    clr.w  playerBoundRecord(a5)
    clr.l  playerQueuedMotionX(a5)
    clr.l  playerQueuedMotionY(a5)
    clr.w  playerInstalledPose(a5)
    clr.w  playerWeaponLoopSoundTimer(a5)
    clr.w  playerHudPortraitCacheState(a5)
    clr.w  playerHealthMirror(a5)
    andi.w  #PlayerEncounter_ClearLatch, playerEncounterTransitionField(a5)
    clr.b  playerSurfaceInputProtocol(a5)
    clr.b  playerSurfaceInputProtocolLowByte(a5)
    clr.w  playerDirectionSequenceState(a5)
    clr.b  playerDirectionSequenceAcceptedInput(a5)
    clr.b  playerDirectionSequenceTimer(a5)
    clr.w  playerContactTimer(a5)
    clr.w  playerHudEntryMarker(a5)
    clr.l  recCachedMappingFrame(a5)
    rts
/*
 * @input CompletedStageMask byte; fallback StageSelectionOffset $00..$18 by $04
 * @trash D0 A5
 * @preserve D1-D7 A0-A4 A6
 * @effect Both vitalities, irrespective of active mask; A5 ends on P2
 * @note Signed byte BGE selects fallback for $0F..$7F. $00..$0E and $80..$FF
 *       use 100 + 20 * popcount(low four bits). Fallback index is offset / 4.
 *       Indices are unchecked. Upper SR retained; valid-domain CCR/X = $00.
 */
StageProgress_ConfigurePlayerHealth:
    lea.l  Player1Record.w, a5
    bsr.ps  StageProgress_ConfigureOnePlayerHealth
    lea.l  Player2Record.w, a5
StageProgress_ConfigureOnePlayerHealth:
    move.b  CompletedStageMask.w, d0
    cmpi.b  #CompletedStage_AllFourMask, d0
    bge.ps  StageProgress_UseSelectionHealth
    andi.w  #CompletedStage_AllFourMask, d0
    asl.w  #0x1, d0
    move.w  StageProgress_HealthByCompletedMask(pc, d0.w), recVitality(a5)
    rts
StageProgress_UseSelectionHealth:
    move.w  StageSelectionOffset.w, d0
    asr.w  #0x1, d0
    move.w  StageProgress_HealthBySelectionOffset(pc, d0.w), recVitality(a5)
    rts

StageProgress_HealthByCompletedMask:
    .2byte  0x0064,0x0078,0x0078,0x008C,0x0078,0x008C,0x008C,0x00A0
    .2byte  0x0078,0x008C,0x008C,0x00A0,0x008C,0x00A0,0x00A0,0x00B4
StageProgress_HealthBySelectionOffset:
    .2byte  0x0064,0x0078,0x008C,0x00A0,0x00B4,0x00C8,0x00DC

/*
 * Ordinary and mine-cart records use the shot variant for both transition delay
 * and record-selector variant. The linked-player set at offset $0C has its
 * own arrangement logic below and bypasses both tables.
 * @input A5 canonical fixed player; shot variant $00/$04; type set $00/$04/$08/$0C
 * @trash D0
 * @preserve D1-D7 A0-A6
 * @effect Record selector; ordinary/cart shot delay, or linked arrangement
 * @note Linked path preserves D0 and shot delay. Exact mask $03 chooses driver
 *       and partner by arrangement; other masks choose a solo driver.
 *       Upper SR retained; CCR/X path-dependent. No index validation.
 */
PlayerSelect_ApplyRecordTypeSet:
    cmpi.w  #PlayerRecordTypeSet_LinkedPair, PlayerRecordTypeTableOffset.w
    beq.ps  PlayerSelect_SelectLinkedPlayerRecordSelector
    move.w  playerShotVariant(a5), d0
    asr.w  #0x1, d0
    move.w  PlayerSelect_ShotTransitionDelayByShotVariant(pc, d0.w), playerShotTransitionDelay(a5)
    add.w  PlayerRecordTypeTableOffset.w, d0
    move.w  PlayerSelect_RecordSelectorBySetAndShotVariant(pc, d0.w), recType(a5)
    rts

PlayerSelect_ShotTransitionDelayByShotVariant:
    .2byte  0x0004,0x0000
PlayerSelect_RecordSelectorBySetAndShotVariant:
    .2byte  0x0008,0x000C,0x03EC,0x03F0,0x0008,0x000C
    .2byte  ObjectSelector_LinkedPlayerDriver,ObjectSelector_LinkedPlayerDriver

PlayerSelect_SelectLinkedPlayerRecordSelector:
/*
 * Select the one-player/two-player linked-player record selector for A5.
 */
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    beq.ps  PlayerSelect_SelectTwoPlayerLinkedRecordSelector
    move.w  #ObjectSelector_LinkedPlayerDriver, recType(a5)
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerSelect_SetPlayer2Arrangement
    clr.w  PlayerPairArrangementOffset.w
    rts
PlayerSelect_SetPlayer2Arrangement:
    move.w  #0x4, PlayerPairArrangementOffset.w
    rts
PlayerSelect_SelectTwoPlayerLinkedRecordSelector:
    cmpa.w  #Player1Record, a5
    bne.ps  PlayerSelect_CheckPlayer2Arrangement
    tst.w  PlayerPairArrangementOffset.w
    bne.ps  PlayerSelect_UseLinkedPlayerOrbitingPartnerRecord
PlayerSelect_UseLinkedPlayerDriverRecord:
    move.w  #ObjectSelector_LinkedPlayerDriver, recType(a5)
    rts
PlayerSelect_CheckPlayer2Arrangement:
    tst.w  PlayerPairArrangementOffset.w
    bne.s  PlayerSelect_UseLinkedPlayerDriverRecord
PlayerSelect_UseLinkedPlayerOrbitingPartnerRecord:
    move.w  #ObjectSelector_LinkedPlayerOrbitingPartner, recType(a5)
    rts
/*
 * D0/D1 are the base point and D2 is the initial state word.
 * @input D0.w base X; low mask bits select active players
 * @input D1.w base Y
 * @input D2.w initial state
 * @output A5 last placed record, unchanged if neither is active
 * @preserve D0-D7 A0-A4 A6
 * @effect P2 before P1: integer position/state, zero fractions/motion/aim/contact
 * @note Exact mask $03 adds $10 to P1 X and subtracts $10 from P2 X, with
 *       word wrap. Upper SR retained; CCR/X path-dependent.
 */
PlayerSelect_PlaceActivePlayerRecords:
    bsr.ps  PlayerSelect_PlacePlayer1Record
/*
 * Entry used when the caller has already chosen player 0.  It deliberately
 * skips the player-1 pass performed by PlayerSelect_PlaceActivePlayerRecords.
 */
/* @input D0.w base X; active-mask bit 0
 * @input D1.w base Y
 * @input D2.w initial state
 * @output A5 Player1Record if active, otherwise unchanged
 * @preserve D0-D7 A0-A4 A6
 * @effect P1 placement only, as above; inactive path changes only CCR.Z
 * @note Upper SR retained; active-path CCR/X follow mask compare or X add. */
PlayerSelect_PlacePlayer0Record:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    beq.ps  PlayerSelect_PlacePlayer1_Return
    lea.l  Player1Record.w, a5
    bsr.ps  PlayerSelect_PlaceOneRecord
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.ps  PlayerSelect_PlacePlayer1_Return
    addi.w  #0x10, recScreenX(a5)
PlayerSelect_PlacePlayer1_Return:
    rts
/* @input D0.w base X; active-mask bit 1
 * @input D1.w base Y
 * @input D2.w initial state
 * @output A5 Player2Record if active, otherwise unchanged
 * @preserve D0-D7 A0-A4 A6
 * @effect P2 placement only, as above; inactive path changes only CCR.Z
 * @note Upper SR retained; active-path CCR/X follow mask compare or X subtract. */
PlayerSelect_PlacePlayer1Record:
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    beq.ps  PlayerSelect_PlacePlayer2_Return
    lea.l  Player2Record.w, a5
    bsr.ps  PlayerSelect_PlaceOneRecord
    cmpi.b  #ActivePlayerBothMask, ActivePlayerMask.w
    bne.ps  PlayerSelect_PlacePlayer2_Return
    subi.w  #0x10, recScreenX(a5)
PlayerSelect_PlacePlayer2_Return:
    rts
PlayerSelect_PlaceOneRecord:
    move.w  d0, recScreenX(a5)
    move.w  d1, recScreenY(a5)
    move.w  d2, playerState(a5)
    clr.w  recScreenXFraction(a5)
    clr.w  recScreenYFraction(a5)
    clr.l  recMotionX(a5)
    clr.l  recMotionY(a5)
    clr.w  playerInputAimAngle(a5)
    clr.b  recCollisionStatus(a5)
    rts
