/* Smash Daisaku uses one shared lifecycle, not a record-local phase.
 * The placed initializer clears +$04 before installing A800; Flying Battleship
 * retains that word as its OUTER phase. Neither combat initializer clears
 * unmentioned scratch, motion, fractions or link fields.
 */
    .ifndef GUNSTAR_GNU_SMASH_DAISAKU_FIELDS_INC
    .set GUNSTAR_GNU_SMASH_DAISAKU_FIELDS_INC,1

    .equ SmashDaisaku_DisplayRecordPhase, 0x04
    .equ SmashDaisaku_LifecyclePhaseStride, 4
    .equ SmashDaisaku_LifecyclePhaseCount, 58
    .equ SmashDaisaku_Phase_Initialize, 0x00
    .equ SmashDaisaku_Phase_AttackCountdown, 0x04
    .equ SmashDaisaku_Phase_LandingCountdown, 0x08
    .equ SmashDaisaku_Phase_FallAndLand, 0x0C
    .equ SmashDaisaku_Phase_Combat, 0x10
    .equ SmashDaisaku_Phase_JumpRise, 0x14
    .equ SmashDaisaku_Phase_JumpRecovery, 0x18
    .equ SmashDaisaku_Phase_ImpactLaunch, 0x1C
    .equ SmashDaisaku_Phase_ImpactBounce, 0x20
    .equ SmashDaisaku_Phase_AerialImpact, 0x24
    .equ SmashDaisaku_Phase_Charge, 0x28
    .equ SmashDaisaku_Phase_RadialAttack, 0x2C
    .equ SmashDaisaku_Phase_AttackMotion, 0x30
    .equ SmashDaisaku_Phase_AttackSpawn, 0x34
    .equ SmashDaisaku_Phase_RadialApproach, 0x38
    .equ SmashDaisaku_Phase_RadialFire, 0x3C
    .equ SmashDaisaku_Phase_RadialFinish, 0x40
    .equ SmashDaisaku_Phase_RadialTraverse, 0x44
    .equ SmashDaisaku_Phase_EdgeLeap, 0x48
    .equ SmashDaisaku_Phase_LeapLanding, 0x4C
    .equ SmashDaisaku_Phase_GrabSetup, 0x50
    .equ SmashDaisaku_Phase_GrabRelease, 0x54
    .equ SmashDaisaku_Phase_GrabHold, 0x58
    .equ SmashDaisaku_Phase_Approach, 0x5C
    .equ SmashDaisaku_Phase_Retreat, 0x60
    .equ SmashDaisaku_Phase_BurstDecision, 0x64
    .equ SmashDaisaku_Phase_BurstPreparation, 0x68
    .equ SmashDaisaku_Phase_BurstRecovery, 0x6C
    .equ SmashDaisaku_Phase_EscortSpawn, 0x70
    .equ SmashDaisaku_Phase_BannerSetup, 0x74
    .equ SmashDaisaku_Phase_BannerWait, 0x78
    .equ SmashDaisaku_Phase_BannerRelease, 0x7C
    .equ SmashDaisaku_Phase_BannerSlide, 0x80
    .equ SmashDaisaku_Phase_BannerHold, 0x84
    .equ SmashDaisaku_Phase_BannerFade, 0x88
    .equ SmashDaisaku_Phase_BannerExit, 0x8C
    .equ SmashDaisaku_Phase_BannerImpulse, 0x90
    .equ SmashDaisaku_Phase_BannerFlight, 0x94
    .equ SmashDaisaku_Phase_BannerRemovalWait, 0x98
    .equ SmashDaisaku_Phase_NameAdvance, 0x9C
    .equ SmashDaisaku_Phase_NameBanner, 0xA0
    .equ SmashDaisaku_Phase_NameWait, 0xA4
    .equ SmashDaisaku_Phase_FirstDefeatLaunch, 0xA8
    .equ SmashDaisaku_Phase_FirstDefeatLanding, 0xAC
    .equ SmashDaisaku_Phase_SecondCombatEntry, 0xB0
    .equ SmashDaisaku_Phase_SecondDefeatLanding, 0xB4
    .equ SmashDaisaku_Phase_SecondDefeatFacing, 0xB8
    .equ SmashDaisaku_Phase_SecondDefeatExit, 0xBC
    .equ SmashDaisaku_Phase_SecondDefeatBounce, 0xC0
    .equ SmashDaisaku_Phase_FinalDefeatLaunch, 0xC4
    .equ SmashDaisaku_Phase_FinalDefeatFall, 0xC8
    .equ SmashDaisaku_Phase_FinalDefeatOuterWait, 0xCC
    .equ SmashDaisaku_Phase_FinalDefeatPlaneEntry, 0xD0
    .equ SmashDaisaku_Phase_FinalDefeatPlaneHold, 0xD4
    .equ SmashDaisaku_Phase_FinalDefeatDescent, 0xD8
    .equ SmashDaisaku_Phase_FinalDefeatTargetHold, 0xDC
    .equ SmashDaisaku_Phase_FinalDefeatDisplayHold, 0xE0
    .equ SmashDaisaku_Phase_FinalDefeatDone, 0xE4
    .equ SmashDaisaku_Behaviour_Opening, 0x4022
    .equ SmashDaisaku_Behaviour_InitialCombat, 0x4020
    .equ SmashDaisaku_Behaviour_FlyingBattleship, 0x8020
    .equ SmashDaisaku_Behaviour_SecondCombat, 0x6000
    .equ SmashDaisaku_Behaviour_Grab, 0x6001
    .equ SmashDaisaku_Behaviour_FirstDefeat, 0x6011
    .equ SmashDaisaku_Behaviour_SecondDefeat, 0x6013
    .equ SmashDaisaku_Behaviour_FinalDefeat, 0x8033

    /* Boss-only WORD/BYTE views. The appearance and escort record types use
     * different views at +48/+58/+5C; never pass these as child velocities. */
    .equ SmashDaisaku_TargetY, 0x48
    .equ SmashDaisaku_BehaviourFlags, 0x56
    .equ SmashDaisaku_BehaviourFlagsByte, 0x57
    /* Low-byte behaviour bits, from their readers in SmashDaisaku_DispatchPhase. */
    .equ SmashDaisaku_Behaviour_CaptureActiveBit, 0 /* a player is held; contact is ignored */
    .equ SmashDaisaku_Behaviour_ArenaUnclampedBit, 1 /* skip the arena X/floor clamp */
    .equ SmashDaisaku_Behaviour_AtRightArenaEdgeBit, 2 /* X >= $1AC this frame */
    .equ SmashDaisaku_Behaviour_AtLeftArenaEdgeBit, 3 /* X < $94 this frame */
    .equ SmashDaisaku_Behaviour_DefeatSequenceBit, 4 /* vitality check skipped */
    .equ SmashDaisaku_Behaviour_AirborneBit, 5 /* low byte; combat reset keeps only this bit */
    /* High byte at BehaviourFlags. Bit 7 is the flying/final form; bit 5 selects the later defeat. */
    .equ SmashDaisaku_Behaviour_SecondaryFormBit, 5
    .equ SmashDaisaku_Behaviour_FlyingFormBit, 7
    .equ SmashDaisaku_Behaviour_ArenaEdgeMask, (1<<SmashDaisaku_Behaviour_AtRightArenaEdgeBit)|(1<<SmashDaisaku_Behaviour_AtLeftArenaEdgeBit)
    .equ SmashDaisaku_ContactCooldown, 0x58
    .equ SmashDaisaku_VisibilityCountdown, 0x5A
    .equ SmashDaisaku_VisibilityCountdownByte, 0x5B
    .equ SmashDaisaku_ContactBudget, 0x5C
    .equ SmashDaisaku_ArcEscort_SinePhaseStep, 0x48
    /* Scene-effect records have local install/update state, unlike the boss.
     * Trail children use AppearanceRecord's independent script/timer views. */
    .equ SmashDaisaku_FallingSetPiece_LifecyclePhase, 0x04
    .equ SmashDaisaku_ArcEscort_LifecyclePhase, 0x04
    .equ SmashDaisaku_TargetedArcEscort_LifecyclePhase, 0x04
    .equ SmashDaisaku_ArcEscort_ArcCenterY, 0x4A
    .equ SmashDaisaku_ArcEscort_SinePhase, 0x56
    .equ SmashDaisaku_FallingSetPiece_TrackedTargetY, AuxiliaryObjectRecord+SmashDaisaku_TargetY
    .equ SharedCombat_VisibilityCountdown, 0x5A
    .equ SmashDaisaku_RadialRecordCount, 16

    .equ SmashDaisaku_LifecyclePhase, SceneWorkspace8000+0x1C00
    .equ SmashDaisaku_PhaseTimer, SceneWorkspace8000+0x1C02
    .equ SmashDaisaku_PhaseTimerFlags, SceneWorkspace8000+0x1C03
    .equ SmashDaisaku_FramePhase, SceneWorkspace8000+0x1C08
    .equ SmashDaisaku_ArenaMotionFlags, SceneWorkspace8000+0x1C14
    .equ SmashDaisaku_ArenaMotionFlagsByte, SceneWorkspace8000+0x1C15
    /* Arena direction persists between 32-frame samples. In the middle Y
     * band the random bit is ORed in: zero does not cancel a downward leg. */
    .equ SmashDaisaku_ArenaDownwardBit, 1
    /* Short address of captured P1/P2, distinct from the +40 grab-subject link. */
    .equ SmashDaisaku_CapturedPlayerLink, SceneWorkspace8000+0x1C16
    .equ SmashDaisaku_AttackPhase, SceneWorkspace8000+0x1C18
    .equ SmashDaisaku_ActionFlags, SceneWorkspace8000+0x1C19
    /* Pursuit hysteresis, not a phase index. Bits 2/3 latch completed turns;
     * phase $38 enters its firing leg only after both have been observed. */
    .equ SmashDaisaku_Action_HorizontalReturnLegBit, 0
    .equ SmashDaisaku_Action_VerticalDescendingBit, 1
    .equ SmashDaisaku_Action_HorizontalTurnedBit, 2
    .equ SmashDaisaku_Action_VerticalTurnedBit, 3
    .equ SmashDaisaku_Action_TurnLatchMask, 0x0C
    .equ SmashDaisaku_SavedMotionX, SceneWorkspace8000+0x1C1A
    .equ SmashDaisaku_ActiveRecordPointer, SceneWorkspace8000+0xD6
    /* Scheduler decrements nonnegative values once per live pass, then leaves
     * negative values alone. Opt-in actors read nonnegative values to exit or
     * convert; the scheduler does not clear the pool because this word is set. */
    .equ SmashDaisaku_ObjectPoolRetirementCountdown, ObjectPoolRetirementCountdown

    /* Opening presentation owns the last ordinary pool slot without allocation.
     * Selector $0010 is a no-op handler, not an empty slot: the scheduler still
     * integrates its motion, animates/renders it and clears it after culling. */
    .equ SmashDaisaku_OpeningCompanionRecord, -0x2060
    .equ SmashDaisaku_OpeningCompanionRenderState, SmashDaisaku_OpeningCompanionRecord+0x02
    .equ SmashDaisaku_OpeningCompanionMapping, SmashDaisaku_OpeningCompanionRecord+0x08
    .equ SmashDaisaku_OpeningCompanionMappingTimer, SmashDaisaku_OpeningCompanionRecord+0x0C
    .equ SmashDaisaku_OpeningCompanionTileAttributes, SmashDaisaku_OpeningCompanionRecord+0x0E
    .equ SmashDaisaku_OpeningCompanionX, SmashDaisaku_OpeningCompanionRecord+0x10
    .equ SmashDaisaku_OpeningCompanionY, SmashDaisaku_OpeningCompanionRecord+0x14
    .equ SmashDaisaku_OpeningCompanionMotionX, SmashDaisaku_OpeningCompanionRecord+0x18
    .equ SmashDaisaku_OpeningCompanionMotionY, SmashDaisaku_OpeningCompanionRecord+0x1C
    .equ SmashDaisaku_OpeningCompanionCollisionStatus, SmashDaisaku_OpeningCompanionRecord+0x21
    /* This is a scene-local view; other encounter owners reuse $8080. */
    .equ SmashDaisaku_OpeningSceneFlags, -0x7F80

    .endif
