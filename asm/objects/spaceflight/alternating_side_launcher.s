/* MODULE OWNERSHIP */
/* @module alternating_side_launcher $049B4A $049C2E */
/* @region m68k_code alternating_side_launcher_update $049B4A $049B62 */
/* @region pointer_table alternating_side_launcher_phase_table $049B62 $049B6A */
/* @region m68k_code alternating_side_launcher_phases $049B6A $049C2E */
/* @external SharedTwoFrameTileAnimation_Update $04A7CC */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external OrbitingBank_HandleDefeatOrCull $04BB9E */
/* @external OrbitingInitializer_Record0D $04C5D4 */
/* @external OrbitingInitializer_Apply $04C4AC */
/* @external PickTargetPlayerByFrameBit $029E9C */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Arena timeline's alternating emitter creates this downward/rightward body.
 * Two phases install shared record 0D, then animate and attempt side contact
 * orbs on Hard/Expert. The shared orbit service owns defeat and bounds exit;
 * no stronger enemy identity is established by this constructor/resource route.
 */
    .section .rom.alternating_side_launcher,"ax",@progbits
    .global AlternatingSideLauncher_Update
    .extern SharedTwoFrameTileAnimation_Update
    .extern FindFreeRecord_D400
    .extern OrbitingBank_HandleDefeatOrCull
    .extern OrbitingInitializer_Record0D
    .extern OrbitingInitializer_Apply
    .extern PickTargetPlayerByFrameBit
    .extern SoundCommandQueue_Enqueue
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/orbiting_initializer.inc"
    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/scene_projectile_fields.inc"
    .equ AlternatingSideLauncher_LaunchTimerSeed, 64
    .equ AlternatingSideLauncher_VerticalLaunchWindow, 12
    .equ AlternatingSideLauncher_ProjectileSpeed, 0x68000
    .equ AlternatingSideLauncher_MuzzleOffset, 16
    .equ AlternatingSideLauncher_DefeatAwardBcd, 0x4008

/*
 * The $051C producer writes selector, +$06=4 and integer XY only. Startup
 * therefore requires a scheduler-cleared +$04; an empty selector is not enough.
 * @input A5.l $0518 child; lifecycle phase 0/4, startup selection +$06=4
 * @input valid retained fractions/motion/contact policy; normal difficulty 0/2/4/6
 * @input resident 4x4 tile pages at VRAM $6400/$6600 and palette line 3
 * @trash A0 A1 D0 D1 D2 D4 D5 D6 D7
 * @effect phase 0 installs record 0D plus vitality 80, membership $30, damage 10;
 *         phase 4 moves/animates and attempts partial D400 $052C births;
 *         shared post-phase service may publish score, sound, Expert shot and
 *         $0100/$563EE conversion, or mark arena bounds retirement
 * @note preserves A2..A6/D3, balanced stack and upper SR; XNZVC may change,
 *       no public CCR result. Phase work precedes defeat/contact checks, so a
 *       defeated active record can still launch. No PRNG or hardware writes.
 *       Retained XY fractions/Y motion/phase in a child are not initialized.
 */
AlternatingSideLauncher_Update:
    bsr.opt  AlternatingSideLauncher_DispatchLaunchPhase
    move.l  #AlternatingSideLauncher_DefeatAwardBcd, d0
    bra.w  OrbitingBank_HandleDefeatOrCull
AlternatingSideLauncher_DispatchLaunchPhase:
    movea.w  AlternatingSideLauncher_LifecyclePhase(a5), a0
    movea.l  AlternatingSideLauncher_LaunchPhaseTable(pc, a0.w), a0
    jmp  (a0)

AlternatingSideLauncher_LaunchPhaseTable:
    .4byte  AlternatingSideLauncher_Initialize /* phase $00 */
    .4byte  AlternatingSideLauncher_MoveAndLaunchProjectile /* phase $04 */

AlternatingSideLauncher_Initialize:
    /* Full 22-byte descriptor: direct 4x4 sprite, $E320 tile/priority word,
     * two bounds views. Active animation selects resident $E320/$E330 pages.
     * Position/motion/fractions and collision status/policy are retained. */
    move.w  AlternatingSideLauncher_InitialLifecyclePhase(a5), AlternatingSideLauncher_LifecyclePhase(a5)
    movea.l  #OrbitingInitializer_Record0D, a0
    moveq  #OrbitingInitStage_WithDamage, d7
    bsr.w  OrbitingInitializer_Apply
    move.w  #0x50, recVitality(a5)
    clr.w  AlternatingSideLauncher_ProjectileLaunchTimer(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList3Bit), recCollisionMembership(a5)
    move.w  #0xa, recDamage(a5)
    rts
AlternatingSideLauncher_MoveAndLaunchProjectile:
    /* Full X +0.5 carries through its fraction; integer Y +1 leaves its
     * fraction intact. No shared motion flags are enabled by record 0D. */
    addi.l  #0x8000, recScreenX(a5)
    addq.w  #0x1, recScreenY(a5)
    bsr.w  SharedTwoFrameTileAnimation_Update
    /* Difficulty/alignment/direction gates consume subtraction N, not N xor V.
     * Normal/Easy still move and animate, but never tick the launch timer. */
    cmpi.w  #Difficulty_Hard, DifficultySetting.w
    bmi.opt  AlternatingSideLauncher_ReturnAfterProjectileLaunchCheck
    tst.w  AlternatingSideLauncher_ProjectileLaunchTimer(a5)
    bmi.opt  AlternatingSideLauncher_CheckProjectileLaunchAlignment
    /* Test-before-decrement: initial zero waits once; seed 64 waits 65 calls.
     * A ready but unaligned timer stays negative and retries next update. */
    subq.w  #0x1, AlternatingSideLauncher_ProjectileLaunchTimer(a5)
AlternatingSideLauncher_ReturnAfterProjectileLaunchCheck:
    rts
AlternatingSideLauncher_CheckProjectileLaunchAlignment:
    /* Frame bit 10 selects a candidate; the shared fallback is not a guarantee
     * of an active/visible target. No local target-validity check follows. */
    jsr  PickTargetPlayerByFrameBit.l
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bpl.opt  AlternatingSideLauncher_CheckProjectileLaunchVerticalGap
    neg.w  d0
AlternatingSideLauncher_CheckProjectileLaunchVerticalGap:
    cmpi.w  #AlternatingSideLauncher_VerticalLaunchWindow, d0
    bpl.opt  AlternatingSideLauncher_ReturnAfterProjectileLaunchCheck
    /* Sound and reload precede allocation: a full pool consumes this attempt. */
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
    move.w  #AlternatingSideLauncher_LaunchTimerSeed, AlternatingSideLauncher_ProjectileLaunchTimer(a5)
    move.w  recScreenX(a5), d6
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bpl.opt  AlternatingSideLauncher_SelectRightwardProjectileVelocity
    move.l  #-AlternatingSideLauncher_ProjectileSpeed, d5
    subi.w  #AlternatingSideLauncher_MuzzleOffset, d6
    bra.opt  AlternatingSideLauncher_AllocateProjectileRecord
AlternatingSideLauncher_SelectRightwardProjectileVelocity:
    move.l  #AlternatingSideLauncher_ProjectileSpeed, d5
    addi.w  #AlternatingSideLauncher_MuzzleOffset, d6
AlternatingSideLauncher_AllocateProjectileRecord:
    jsr  FindFreeRecord_D400.l
    bne.opt  AlternatingSideLauncher_ReturnAfterProjectileAllocation
    /* Only selector/integer XY/full X motion. Contact-orb startup owns display,
     * damage and sound; Y motion, phase and XY fractions remain slot contents. */
    move.w  #ObjectSelector_BouncingOrbAttack_Contact, recType(a0)
    move.w  d6, recScreenX(a0)
    move.w  recScreenY(a5), recScreenY(a0)
    move.l  d5, recMotionX(a0)
AlternatingSideLauncher_ReturnAfterProjectileAllocation:
    rts
