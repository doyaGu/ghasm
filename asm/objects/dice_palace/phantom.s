/* MODULE OWNERSHIP */
/* @module dice_palace_phantom $048BDA $048D3C */
/* @region m68k_code phantom_active_player_guard $048BDA $048C1A */
/* @region m68k_code phantom_spawn_actor $048C1A $048C60 */
/* @region m68k_code phantom_monitor_actor $048C60 $048C6E */
/* @region m68k_code phantom_hard_mode_mover_init $048C6E $048CA4 */
/* @region m68k_code phantom_hard_mode_mover_select_angle $048CA4 $048D00 */
/* @region m68k_code phantom_hard_mode_mover_apply_velocity $048D00 $048D3C */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external DicePalaceEncounter_ReturnToBoard $041E10 */
/* END MODULE OWNERSHIP */
/*
 * Dice Palace encounter $1E: a wrapper installs/monitors the A800 melee actor
 * and, on HARD exactly, installs the DE80 mover. The melee owner handles combat;
 * this wrapper handles encounter return. The mover reads PRNG samples without
 * advancing them and uses the resident shared-font tile, not the arena overlay.
 */

    .section .rom.dice_palace_phantom,"ax",@progbits

    .global Phantom_Update
    .global PhantomHardModeMover_Update

    .extern SineTable
    .extern CosineTable
    .extern DicePalaceEncounter_ReturnToBoard

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/hardware/vdp.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/stages/dice_palace.inc"
    .include "../../gnu/trig_wave.inc"

    /* Shared stage resources load 76 font tiles at $F680. Atlas tile 71 is
     * $07FB at $FF60; Phantom's $6000 overlay does not provide this tile. */
    .equ PhantomHardModeMoverRecord_LifecyclePhase, PhantomHardModeMoverRecord+PhantomHardModeMover_LifecyclePhase
    .equ PhantomHardModeMover_ResidentFontTile, 0x07FB

/*
 * Dice Palace encounter $1E installs this wrapper in C980. Phase zero waits
 * for BannerMode to clear, then partially overwrites cached actor A800 and,
 * only at difficulty 4, mover DE80. Other difficulty values retain DE80.
 * Every nonzero phase waits for A800's selector to become zero, not for a
 * particular actor phase or selector. Zero ActivePlayerMask bypasses the guard.
 * The encounter loader owns the banner/shared 87-tile arena overlay; A800's
 * melee owner supplies its cached sprite mappings and variant row nine.
 * @input A5.l C980 board encounter record; active-player selection and valid even
 * board-slot offsets (the common commit tail falls back to P2 for non-A400)
 * @trash A0 D0 D1
 * @effect phase-zero calls write two current palette words, even during banner;
 * actor/mover constructors retain all fields not explicitly written below.
 * Normal completion commits the board cell; invalid/inactive nonzero-mask
 * player sets one-shot stamp suppression before the same return service.
 * That service converts A5 to board phase $48 and flags C9E0..DFA0, A800 and
 * C800..C920 for scheduler retirement, preserving empty slots and other fields.
 * No RNG advance, queue or direct hardware write; SP balanced, CCR internal.
 * @evidence Confirmed
 */
Phantom_Update:
    tst.b  ActivePlayerMask.w
    beq.opt  Phantom_UpdateActorLifecycle
    cmpi.w  #DicePalacePlayer1Record, DicePalaceActivePlayerRecord.w
    beq.opt  Phantom_CheckPlayerOneStillActive
    cmpi.w  #DicePalacePlayer2Record, DicePalaceActivePlayerRecord.w
    bne.opt  Phantom_AbortWhenEncounterPlayerGone
    btst  #ActivePlayer2Bit, ActivePlayerMask.w
    bne.opt  Phantom_UpdateActorLifecycle
    bra.opt  Phantom_AbortWhenEncounterPlayerGone
Phantom_CheckPlayerOneStillActive:
    btst  #ActivePlayer1Bit, ActivePlayerMask.w
    bne.opt  Phantom_UpdateActorLifecycle
Phantom_AbortWhenEncounterPlayerGone:
    move.w  #0x1, DicePalaceSuppressBoardStamp.w
    jmp  DicePalaceEncounter_ReturnToBoard.l
Phantom_UpdateActorLifecycle:
    movea.w  #PhantomActorRecord, a0
    tst.w  Phantom_LifecyclePhase(a5)
    bne.opt  Phantom_CheckActorRetired
    move.w  #0x8, Phantom_CurrentPaletteLine1Color0.w
    move.w  #0xc, Phantom_CurrentPaletteLine1Color14.w
    tst.w  BannerMode.w
    bne.opt  Phantom_UpdateReturnPath
    addq.w  #0x4, Phantom_LifecyclePhase(a5)
    move.w  #PhantomActorSelector, recType(a0)
    clr.w  PhantomActorRecord_LifecyclePhase(a0)
    /* Melee variant row nine supplies the actor's reaction/vitality/XY profile. */
    move.w  #PhantomActorInitialVariantOffset, PhantomActorRecord_InitialVariantOffset(a0)
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bne.opt  Phantom_UpdateReturnPath
    move.w  #ObjectSelector_PhantomHardModeMover, PhantomHardModeMoverRecord
    clr.w  PhantomHardModeMoverRecord_LifecyclePhase
Phantom_CheckActorRetired:
    tst.w  recType(a0)
    bne.opt  Phantom_UpdateReturnPath
    jsr  DicePalaceEncounter_ReturnToBoard.l
Phantom_UpdateReturnPath:
    rts
/*
 * HARD-only fixed DE80 helper. No local defeat gate, cull or lifetime: the
 * wrapper's return service replaces its selector and requests retirement.
 * @input A5.l ordinary mover record; current RandomState.l sample
 * @trash A0 A1 D0 D1 D2
 * @effect zero phase installs single-sprite/XY-motion view then retargets in
 * the same call. Retain position fractions, collision and unrelated scratch.
 * Nonzero phase changes full velocities/timer only when a boundary wins or
 * centre countdown becomes negative. No RNG advance, queue or hardware write.
 * SP balanced; CCR internal. The resident font tile contains nonzero pixels;
 * single-sprite rendering uses size 1x1 and signed offsets (-4,-4). Neither
 * this handler nor its renderer uploads tiles or assigns a visual identity.
 * @evidence Confirmed
 */
PhantomHardModeMover_Update:
    tst.w  PhantomHardModeMover_LifecyclePhase(a5)
    bne.opt  PhantomHardModeMover_ChooseRetargetAngle
    addq.w  #0x4, PhantomHardModeMover_LifecyclePhase(a5)
    move.w  #RecControl_RenderMoving, recRenderState(a5)
    move.w  #PhantomHardModeMover_ResidentFontTile, recTileAttributes(a5)
    move.w  #SingleSprite_Size8x8, recSingleSpriteSizeAndLink(a5)
    move.w  #SingleSprite_Center8x8, recSingleSpriteOffsets(a5)
    move.b  #0xbc, recRenderPriorityBucket(a5)
    move.w  #0x120, recScreenX(a5)
    move.w  #0x40, recScreenY(a5)
PhantomHardModeMover_ChooseRetargetAngle:
    /* N-only word comparisons, in Y-low/Y-high/X-low/X-high priority order.
     * These are geometric bounds for ordinary scene coordinates; wrapped
     * coordinates still follow the original subtraction's N bit. */
    move.w  RandomState.w, d0
    andi.w  #0x7e, d0
    cmpi.w  #0x90, recScreenY(a5)
    bpl.opt  PhantomHardModeMover_CheckUpperYBoundary
    addi.w  #0x40, d0
    bra.opt  PhantomHardModeMover_ApplyVelocityFromAngle
PhantomHardModeMover_CheckUpperYBoundary:
    cmpi.w  #0xc0, recScreenY(a5)
    bmi.opt  PhantomHardModeMover_CheckLeftXBoundary
    addi.w  #0x140, d0
    bra.opt  PhantomHardModeMover_ApplyVelocityFromAngle
PhantomHardModeMover_CheckLeftXBoundary:
    cmpi.w  #0x80, recScreenX(a5)
    bpl.opt  PhantomHardModeMover_CheckRightXBoundary
    addi.w  #0x1c0, d0
    bra.opt  PhantomHardModeMover_ApplyVelocityFromAngle
PhantomHardModeMover_CheckRightXBoundary:
    cmpi.w  #0x1c0, recScreenX(a5)
    bmi.opt  PhantomHardModeMover_TickCenterBoxRetargetTimer
    addi.w  #0xc0, d0
    bra.opt  PhantomHardModeMover_ApplyVelocityFromAngle
PhantomHardModeMover_TickCenterBoxRetargetTimer:
    /* Timer 1 -> 0 holds velocity; 0 -> -1 retargets. Boundaries skip this tick. */
    subq.w  #0x1, PhantomHardModeMover_RetargetTimer(a5)
    bpl.opt  PhantomHardModeMover_Return
    move.w  RandomState.w, d0
PhantomHardModeMover_ApplyVelocityFromAngle:
    andi.w  #TrigWave_OffsetMask, d0
    movea.l  #SineTable, a0
    movea.l  #CosineTable, a1
    move.w  (a0, d0.w), d1
    move.w  (a1, d0.w), d2
    /* Big-endian PRNG high byte supplies speed 0..7; Y uses half speed.
     * Angle uses the high word, timer the low word. Never advance PRNG here. */
    move.b  RandomState.w, d0
    andi.w  #0x7, d0
    muls.w  d0, d2
    asr.w  #0x1, d0
    muls.w  d0, d1
    move.l  d1, recMotionY(a5)
    move.l  d2, recMotionX(a5)
    move.w  RandomState_Byte2.w, d0
    andi.w  #0x3f, d0
    move.w  d0, PhantomHardModeMover_RetargetTimer(a5)
PhantomHardModeMover_Return:
    rts
