/* MODULE OWNERSHIP */
/* @module banner_message_engine $0381B2 $039888 */
/* @region m68k_code banner_impact_effect_update $0381B2 $0381C0 */
/* @region pointer_table banner_impact_phase_dispatch $0381C0 $0381E8 */
/* @region m68k_code banner_impact_effect_init $0381E8 $038236 */
/* @region structured_data banner_impact_effect_initial_variant_data $038236 $038268 */
/* @region m68k_code banner_impact_flight_phase $038268 $03846E */
/* @region pointer_table banner_chase_phase_dispatch $03846E $03847E */
/* @region m68k_code banner_chase_effect_init $03847E $0385D2 */
/* @region pointer_table banner_radial_phase_dispatch $0385D2 $0385F6 */
/* @region m68k_code banner_radial_effect_init $0385F6 $03883E */
/* @region structured_data banneranimations_group0 $03883E $038882 */
/* @region m68k_code gameplay_framestep $038882 $0388BE */
/* @region pointer_table banner_message_controller_mode_dispatch $0388BE $038926 */
/* @region m68k_code banner_message_controller_idle $038926 $039100 */
/* @region pointer_table countdown_timer_phase_dispatch $039100 $03910C */
/* @region m68k_code countdown_timer_init_and_run $03910C $0392AC */
/* @region pointer_table countdown_display_phase_dispatch $0392AC $0392BC */
/* @region m68k_code countdown_display_init_and_run $0392BC $039376 */
/* @region m68k_code timeron_phase_counter_update $039376 $039380 */
/* @region pointer_table timeron_phase_counter_phase_dispatch $039380 $039390 */
/* @region m68k_code timeron_phase_counter_initialize $039390 $03939A */
/* @region m68k_code timeron_phase_counter_hold_before_step $03939A $0393C0 */
/* @region m68k_code timeron_phase_counter_count_up $0393C0 $0393EA */
/* @region m68k_code timeron_phase_counter_count_down $0393EA $039418 */
/* @region m68k_code timeron_phase_counter_draw_counter $039418 $03944C */
/* @region m68k_code banner_controller_label_handlers $03944C $039888 */
/* @external BannerGlyphs_GoalIn $0398A4 */
/* @external BannerGlyphs_StageClearFinish $0398C0 */
/* @external BannerGlyphs_Warning $039888 */
/* @external BannerText_BossSVitality $03A331 */
/* @external BannerText_Defeated $03A325 */
/* @external BannerText_SoulBonus $03A47F */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* @external SineCycleLong $05818C */
/* @external CosineCycleLong $0581AC */
/* @external AppearanceScript_SmallParticlePal3 $0565BA */
/* @external FindFreeRecordAndClearOne_D400 $055F84 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MapCollision_SettleVerticalAtYOffset $029B82 */
/* @external BannerImpactEffect_PackedParticleAnimation $0E0FF2 */
/* @external PackedSpriteAnimation_PackedBankA_47 $0DF4A4 */
/* @external PackedSpriteAnimation_PackedBankA_56 $0DFC34 */
/* @external PackedSpriteFrame_PackedBankA_133 $0DF4E4 */
/* @external RadialParticleEmitter_SpawnChild $057C88 */
/* @external PaletteFade_SetTargetAndStep $00369E */
/* @external PickTargetPlayerByRecordAddress $029F04 */
/* @external SoundCommandQueue_Enqueue $003196 */
/* @external SpriteListAnimation_Advance $05801A */
/* @external SpriteMapping_AdvancePreserveHighBit $00219C */
/* @external SpriteRenderer_AppendRawEntries $00222C */
/* @external VdpDmaQueue_AppendLengthPrefixedTransfer $001B86 */
/* @external SharedGlyph_Comma $0D4D76 */
/* @external SharedGlyph_Zero $0D4F00 */
/* END MODULE OWNERSHIP */
/*
 * Shared sprite captions, boss vitality, score-bonus transfer and counters.
 * BannerMode selects a union of global work views; paced and immediate text
 * have different grammars. Native effect animations and ordinary object
 * handlers share this physical owner. Their structural names do not imply a
 * visible banner decoration or a rooted scene constructor for every selector.
 */

    .section .rom.banner_message_engine,"ax",@progbits

    .global BannerImpactEffect_Update
    .global BannerTargetChaseEffect_Update
    .global BannerRadialLaunchEffect_Update
    .global BannerRadialLaunchPrimaryFollower_Update
    .global BannerRadialLaunchSecondaryFollower_Update
    .global Gameplay_FrameStep
    .global CountdownTimer_Update
    .global CountdownDisplay_Update
    .global TimeronPhaseCounter_Update

    .extern BannerGlyphs_GoalIn
    .extern BannerGlyphs_StageClearFinish
    .extern BannerGlyphs_Warning
    .extern BannerText_BossSVitality
    .extern BannerText_Defeated
    .extern BannerText_SoulBonus
    .extern AppearanceScript_SmallParticlePal3
    .extern FindFreeRecordAndClearOne_D400
    .extern FindFreeRecord_D400
    .extern MapCollision_SettleVerticalAtYOffset
    .extern BannerImpactEffect_PackedParticleAnimation
    .extern PackedSpriteAnimation_PackedBankA_47
    .extern PackedSpriteAnimation_PackedBankA_56
    .extern PackedSpriteFrame_PackedBankA_133
    .extern RadialParticleEmitter_SpawnChild
    .extern SineTable
    .extern CosineTable
    .extern SineCycleLong
    .extern CosineCycleLong
    .extern PaletteFade_SetTargetAndStep
    .extern PickTargetPlayerByRecordAddress
    .extern SoundCommandQueue_Enqueue
    .extern SpriteListAnimation_Advance
    .extern SpriteMapping_AdvancePreserveHighBit
    .extern SpriteRenderer_AppendRawEntries
    .extern VdpDmaQueue_AppendLengthPrefixedTransfer
    .extern SharedGlyph_Comma
    .extern SharedGlyph_Zero

    .include "../gnu/shared_routines.inc"

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/hud.inc"
    .include "../gnu/banner_modes.inc"
    .include "../gnu/hardware/input.inc"
    .include "../gnu/stages/dice_palace.inc"
    .include "../gnu/objects/countdown_fields.inc"
    .include "../gnu/objects/effect_fields.inc"
    .include "../gnu/objects/banner_fields.inc"
    .include "../gnu/objects/sprite_list_animation_fields.inc"
    .include "../gnu/objects/record_fields.inc"
    .include "../gnu/objects/render_fields.inc"
    .include "../gnu/objects/selectors.inc"
    .include "../gnu/hardware/vdp.inc"
    .include "../gnu/trig_wave.inc"
    .include "../gnu/sound/sound_control.inc"
    .include "../gnu/system/vblank_tasks.inc"
    .include "../gnu/game_vdp.inc"

    .equ BannerBcd_LowNibble, 0x0F
    .equ BannerBcd_HighNibble, 0xF0
    .equ Banner_SoulBonusBcd, 0x00065816
    .equ StageClear_Contract, 0
    .equ StageClear_Expand, 1
    .equ StageClear_FadeNormal, 0
    .equ StageClear_FadeDim, -3
    .equ CountdownDisplay_Running, 0


/*
 * Shared small-sprite effect, selector $00BC. A5 is the active record;
 * recObjectParameter is a word offset into five parallel variant entries.
 * The Ancient Ruins placement list constructs Still and ParticleEmitter;
 * the wide-house collapse constructs GravityBounce. On that route the parent
 * sprite tiles come from the shared opening-forest $3800 upload. Every variant
 * enables camera-linked motion/culling. The two remaining table entries are
 * supported states, not rooted scene identities.
 * @input A5.l record; state $00..$24 in steps of four, parameter $00..$08 even
 * @trash D0 D1 D2 D3 D4 D7 A0 A1
 * @effect Timer decrements before dispatch; updates sprite/motion/contact fields
 *         and may install a falling or parent-linked child in D400.
 * @note Parent has no local retirement; scheduler owns motion and bounds cull.
 *       Allocation failure is tested before these child writes. CCR/X is path
 *       dependent, SR mask unchanged; tables and descriptor bases unchecked.
 */
BannerImpactEffect_Update:
    subq.w  #0x1, bannerImpactEffectTimer(a5)
    movea.w  recState(a5), a0
    movea.l  BannerImpactEffect_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

    .equ BannerImpact_Init, 0x00
    .equ BannerImpact_Flight, 0x04
    .equ BannerImpact_Gravity, 0x08
    .equ BannerImpact_Landing, 0x0C
    .equ BannerImpact_PostLandIdle, 0x10
    .equ BannerImpact_SpawnParticle, 0x14
    .equ BannerImpact_SpawnLinked, 0x18
    .equ BannerImpact_ReverseMotion, 0x1C
    .equ BannerImpact_RandomAnim, 0x20
    .equ BannerImpact_FinalBounce, 0x24
BannerImpactEffect_PhaseDispatchTable:
    .4byte  BannerImpactEffect_Initialize /* phase $00 */
    .4byte  BannerImpactEffect_FlightPhase /* phase $04 */
    .4byte  BannerImpactEffect_GravityDescentPhase /* phase $08 */
    .4byte  BannerImpactEffect_LandingPhase /* phase $0C */
    .4byte  BannerImpactEffect_PostLandingIdlePhase /* phase $10 */
    .4byte  BannerImpactEffect_SpawnImpactParticlePhase /* phase $14 */
    .4byte  BannerImpactEffect_SpawnLinkedCompanionPhase /* phase $18 */
    .4byte  BannerImpactEffect_ReverseMotionAfterTimerPhase /* phase $1C */
    .4byte  BannerImpactEffect_LoadRandomAnimationPhase /* phase $20 */
    .4byte  BannerImpactEffect_FinalGravityBouncePhase /* phase $24 */

BannerImpactEffect_Initialize:
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.b  #0xa0, recRenderPriorityBucket(a5)
    move.b  #0x0, recMappingAdvanceTimer(a5)
    move.w  recObjectParameter(a5), d0
    movea.l  #BannerImpactEffect_InitialPhaseByVariant, a0
    move.w  (a0, d0.w), recState(a5)
    asl.w  #0x1, d0
    movea.l  #BannerImpactEffect_InitialVelocityByVariant, a0
    move.l  (a0, d0.w), recMotionX(a5)
    movea.l  #BannerImpactEffect_InitialAnimationByVariant, a0
    move.l  (a0, d0.w), SpriteListAnimation_CurrentCursor(a5)
    move.l  SpriteListAnimation_CurrentCursor(a5), SpriteListAnimation_LoopCursor(a5)
    move.w  #0x0, SpriteListAnimation_FrameTimer(a5)
    jmp  SpriteListAnimation_Advance.l

/* Rows correspond to Flight, Still, ParticleEmitter, LinkedCompanion,
 * GravityBounce. The selector parameter is a word offset here and is doubled
 * for each longword table below. Keep the three tables in the same order.
 */
BannerImpactEffect_InitialPhaseByVariant:
    .2byte  0x0004 /* Flight */
    .2byte  0x0010 /* Still */
    .2byte  0x0014 /* ParticleEmitter */
    .2byte  0x0018 /* LinkedCompanion */
    .2byte  0x0020 /* GravityBounce */
BannerImpactEffect_InitialVelocityByVariant:
    .4byte  0x00000000
    .4byte  0x00000000
    .4byte  0xFFFEC000
    .4byte  0x00000000
    .4byte  0xFFFE0000
BannerImpactEffect_InitialAnimationByVariant:
    .4byte  BannerAnimations_Group0
    .4byte  BannerAnimations_Group2_SecondRecord
    .4byte  BannerAnimations_Group0
    .4byte  BannerAnimations_Group0
    .4byte  BannerAnimations_Group0

BannerImpactEffect_FlightPhase:
    jsr  SpriteListAnimation_Advance.l
    move.w  recMotionX(a5), d0
    bmi.opt  BannerImpactEffect_SetFacingFromVelocity
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    bra.opt  BannerImpactEffect_ProbeGroundContact
BannerImpactEffect_SetFacingFromVelocity:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
BannerImpactEffect_ProbeGroundContact:
    move.w  #0x4, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.w  BannerImpactEffect_SelectPostCollisionPhase
    move.w  bannerImpactEffectTimer(a5), d0
    andi.w  #0x3f, d0
    beq.w  BannerImpactEffect_BeginUpwardBounce
    rts
BannerImpactEffect_GravityDescentPhase:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  BannerImpactEffect_ReturnDuringDescent
    addq.w  #0x4, recState(a5)
BannerImpactEffect_ReturnDuringDescent:
    rts
BannerImpactEffect_LandingPhase:
    move.w  #0x4, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    bne.w  BannerImpactEffect_BeginGroundBounce
    addi.l  #0x4000, recMotionY(a5)
    rts
BannerImpactEffect_PostLandingIdlePhase:
    rts
BannerImpactEffect_SpawnImpactParticlePhase:
    jsr  SpriteListAnimation_Advance.l
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x3, d0
    bne.opt  BannerImpactEffect_ReturnAfterImpactParticleSpawn
    jsr  FindFreeRecord_D400.l
    bne.opt  BannerImpactEffect_ReturnAfterImpactParticleSpawn
    move.w  recScreenX(a5), recScreenX(a0)
    move.w  recScreenY(a5), d0
    subq.w  #0x4, d0
    move.w  d0, recScreenY(a0)
    move.w  #ObjectSelector_GravityFallingChild, recType(a0)
    move.l  #BannerImpactEffect_PackedParticleAnimation, recMappingFrame(a0)
    move.w  #0x8, FallingChild_Lifetime(a0)
    move.w  RandomState.w, d0
    andi.w  #0xc, d0
    addi.w  #0x68, d0
    movea.l  #SineCycleLong, a1
    move.l  (a1, d0.w), d1
    movea.l  #CosineCycleLong, a1
    move.l  (a1, d0.w), d2
    asr.l  #0x1, d1
    asr.l  #0x1, d2
    move.l  d2, recMotionX(a0)
    move.l  d1, recMotionY(a0)
BannerImpactEffect_ReturnAfterImpactParticleSpawn:
    rts
BannerImpactEffect_SpawnLinkedCompanionPhase:
    addq.w  #0x4, recState(a5)
    move.w  #0x20, bannerImpactEffectTimer(a5)
    move.b  #0x0, recMappingAdvanceTimer(a5)
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    jsr  FindFreeRecord_D400.l
    bne.opt  BannerImpactEffect_ReturnAfterLinkedCompanionSpawn
    move.w  #ObjectSelector_ParentRelativeOrbitEffect, recType(a0)
    move.l  #BannerImpactEffect_PackedParticleAnimation, recMappingFrame(a0)
    move.w  #0x200, ParentRelativeOrbitEffect_Lifetime(a0)
    move.w  #0x0, ParentRelativeOrbitEffect_OffsetX(a0)
    move.w  #0xfff4, ParentRelativeOrbitEffect_OffsetY(a0)
    move.w  #0x3, ParentRelativeOrbitEffect_YRadiusScale(a0)
    move.w  #0x8, ParentRelativeOrbitEffect_XRadiusScale(a0)
    move.w  #0x28, ParentRelativeOrbitEffect_AngleStep(a0)
    move.w  #0x0, ParentRelativeOrbitEffect_Angle(a0)
    move.w  a5, ParentRelativeOrbitEffect_ParentRecord(a0)
    move.w  a0, ParentRelativeOrbitEffect_ParentRecord(a5)
BannerImpactEffect_ReturnAfterLinkedCompanionSpawn:
    rts
BannerImpactEffect_ReverseMotionAfterTimerPhase:
    move.w  bannerImpactEffectTimer(a5), d0
    bpl.opt  BannerImpactEffect_ReturnAfterMotionReversal
    move.w  #0xfffe, recMotionX(a5)
BannerImpactEffect_ReturnAfterMotionReversal:
    rts
BannerImpactEffect_LoadRandomAnimationPhase:
    addq.w  #0x4, recState(a5)
    move.w  RandomState.w, d0
    andi.w  #0x7fff, d0
    move.w  d0, recMotionXFraction(a5)
    movea.l  #BannerAnimations_Group3, a0
    jmp  BannerAnimation_LoadRecord(pc)
    vanilla_nop
BannerImpactEffect_FinalGravityBouncePhase:
    addi.l  #0x3000, recMotionY(a5)
    bmi.opt  BannerImpactEffect_ReturnDuringFinalBounce
    move.w  #0x4, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.opt  BannerImpactEffect_ReturnDuringFinalBounce
    move.l  #-0x30000, recMotionY(a5)
BannerImpactEffect_ReturnDuringFinalBounce:
    rts
BannerImpactEffect_BeginGroundBounce:
    move.l  #BannerAnimations_Group0, SpriteListAnimation_CurrentCursor(a5)
    move.l  #BannerAnimations_Group0, SpriteListAnimation_LoopCursor(a5)
    move.w  #0x0, SpriteListAnimation_FrameTimer(a5)
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    move.w  #BannerImpact_Flight, recState(a5)
    move.b  #0x0, recMappingAdvanceTimer(a5)
    move.w  SceneFrameCounter.w, d0
    asr.w  #0x2, d0
    andi.w  #0x1, d0
    beq.opt  BannerImpactEffect_BeginLeftwardGroundBounce
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.l  #0x30000, recMotionX(a5)
    rts
BannerImpactEffect_BeginLeftwardGroundBounce:
    move.l  #-0x30000, recMotionX(a5)
    rts
BannerImpactEffect_SelectPostCollisionPhase:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x40, d0
    bne.opt  BannerImpactEffect_BeginUpwardBounce
    move.w  #BannerImpact_Landing, recState(a5)
    rts
BannerImpactEffect_BeginUpwardBounce:
    move.w  #0xfffb, recMotionY(a5)
    move.w  #BannerImpact_Gravity, recState(a5)
    movea.l  #BannerAnimations_Group3, a0
    bra.w  BannerAnimation_LoadRecord
/*
 * Structural selector $00C0: chase the selected player, descend and recover
 * ground contact through fixed-X vertical probes at offset +4. No scene
 * constructor is established. Z reports response, not an unchanged record.
 * @input A5.l record; state $00/$04/$08/$0C
 * @trash D0 D1 D2 D3 D4 D7 A0
 * @effect Changes facing/priority, motion, Y settlement and recovery timer.
 * @note No local retirement; generic camera-linked motion/cull owns lifetime.
 *       Descriptor advances inherit the current A0; no base validation occurs.
 *       CCR/X path dependent, SR mask unchanged.
 */
BannerTargetChaseEffect_Update:
    movea.w  recState(a5), a0
    movea.l  BannerTargetChaseEffect_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

    .equ BannerChase_Init, 0x00
    .equ BannerChase_Track, 0x04
    .equ BannerChase_Gravity, 0x08
    .equ BannerChase_Recover, 0x0C
BannerTargetChaseEffect_PhaseDispatchTable:
    .4byte  BannerTargetChaseEffect_Initialize /* state $00 */
    .4byte  BannerTargetChaseEffect_TargetChasePhase /* state $04 */
    .4byte  BannerTargetChaseEffect_GravityDescentPhase /* state $08 */
    .4byte  BannerTargetChaseEffect_LandingRecoveryPhase /* state $0C */

BannerTargetChaseEffect_Initialize:
    addq.w  #0x4, recState(a5)
    move.w  #RecControl_RenderMovingCameraCulled, recRenderState(a5)
    move.w  #0x0, SpriteListAnimation_FrameTimer(a5)
    move.l  #BannerAnimations_Group0, SpriteListAnimation_CurrentCursor(a5)
    move.l  #BannerAnimations_Group0, SpriteListAnimation_LoopCursor(a5)
    jmp  SpriteMapping_AdvancePreserveHighBit.l
BannerTargetChaseEffect_TargetChasePhase:
    move.w  recMotionX(a5), d0
    bmi.opt  BannerTargetChaseEffect_SetFacingForLeftwardChase
    andi.w  #VDP_TileHFlipClearMask, recTileAttributes(a5)
    move.b  #0x70, recRenderPriorityBucket(a5)
    bra.opt  BannerTargetChaseEffect_ProbeGroundContact
BannerTargetChaseEffect_SetFacingForLeftwardChase:
    ori.w  #VDP_TileHFlip, recTileAttributes(a5)
    move.b  #0x90, recRenderPriorityBucket(a5)
BannerTargetChaseEffect_ProbeGroundContact:
    move.w  #0x4, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    bne.opt  BannerTargetChaseEffect_UpdateTargetChase
    jsr  PickTargetPlayerByRecordAddress.l
    bsr.w  BannerTargetChaseEffect_UpdateVerticalChase
    cmpi.w  #BannerChase_Track, recState(a5)
    bne.opt  BannerTargetChaseEffect_ArmVerticalChaseDelay
    move.w  #0xffff, bannerTargetChaseLandingRecoveryTimer(a5)
    bra.w  BannerTargetChaseEffect_BeginDownwardChase
BannerTargetChaseEffect_ArmVerticalChaseDelay:
    rts
BannerTargetChaseEffect_GravityDescentPhase:
    addi.l  #0x4000, recMotionY(a5)
    bmi.opt  BannerTargetChaseEffect_ReturnDuringDescent
    addq.w  #0x4, recState(a5)
BannerTargetChaseEffect_ReturnDuringDescent:
    rts
BannerTargetChaseEffect_LandingRecoveryPhase:
    subq.w  #0x1, bannerTargetChaseLandingRecoveryTimer(a5)
    bpl.opt  BannerTargetChaseEffect_ApplyGravityDuringLandingRecovery
    move.w  #0x4, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.opt  BannerTargetChaseEffect_ApplyGravityDuringLandingRecovery
    move.w  #BannerChase_Track, recState(a5)
    move.l  #BannerAnimations_Group0, SpriteListAnimation_CurrentCursor(a5)
    move.l  #BannerAnimations_Group0, SpriteListAnimation_LoopCursor(a5)
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    bra.opt  BannerTargetChaseEffect_UpdateTargetChase
BannerTargetChaseEffect_ApplyGravityDuringLandingRecovery:
    addi.l  #0x4000, recMotionY(a5)
    rts
BannerTargetChaseEffect_UpdateTargetChase:
    jsr  PickTargetPlayerByRecordAddress.l
    move.w  recScreenX(a0), d0
    sub.w  recScreenX(a5), d0
    bmi.opt  BannerTargetChaseEffect_SetLeftwardChaseVelocity
    cmpi.w  #0x20, d0
    bmi.opt  BannerTargetChaseEffect_UpdateVerticalChase
    move.l  #0x22000, recMotionX(a5)
    bra.opt  BannerTargetChaseEffect_UpdateVerticalChase
BannerTargetChaseEffect_SetLeftwardChaseVelocity:
    cmpi.w  #0xffe0, d0
    bpl.opt  BannerTargetChaseEffect_UpdateVerticalChase
    move.l  #-0x22000, recMotionX(a5)
BannerTargetChaseEffect_UpdateVerticalChase:
    move.w  recScreenY(a0), d0
    sub.w  recScreenY(a5), d0
    bmi.opt  BannerTargetChaseEffect_BeginUpwardChase
    cmpi.w  #0x28, d0
    bmi.opt  BannerTargetChaseEffect_ReturnAfterVerticalChase
BannerTargetChaseEffect_BeginDownwardChase:
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    move.w  #BannerChase_Recover, recState(a5)
    move.w  #0x10, bannerTargetChaseLandingRecoveryTimer(a5)
    rts
BannerTargetChaseEffect_BeginUpwardChase:
    cmpi.w  #0xffa0, d0
    bpl.opt  BannerTargetChaseEffect_ReturnAfterVerticalChase
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    move.w  #BannerChase_Gravity, recState(a5)
    move.w  #0xffff, bannerTargetChaseLandingRecoveryTimer(a5)
    move.w  #0xfffa, recMotionY(a5)
BannerTargetChaseEffect_ReturnAfterVerticalChase:
    rts
/*
 * Structural selector $00E4: delayed launch -> ground pause -> particle burst
 * -> packed descent -> stationary completion. Followers track fixed C980,
 * not an allocated parent link. No scene constructor is established.
 * @input A5.l record; state $00..$20 in steps of four
 * @trash D0 D1 D2 D3 D4 D7 A0 A1
 * @effect May reclaim D400 slots; installs two followers, changes motion,
 *         mapping/render format and shake timer, then emits lifetime children.
 * @note Follower allocations are unchecked: failure still writes returned A0.
 *       Burst allocations are checked. Phase $20 stays alive; scheduler handles
 *       motion/cull. Descriptor advances inherit A0. CCR/X path dependent;
 *       no queue, port or SR-mask writes here.
 */
BannerRadialLaunchEffect_Update:
    movea.w  recState(a5), a0
    movea.l  BannerRadialLaunchEffect_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

BannerRadialLaunchEffect_PhaseDispatchTable:
    .4byte  BannerRadialLaunchEffect_Initialize /* state $00 */
    .4byte  BannerRadialLaunchEffect_LaunchDelayPhase /* state $04 */
    .4byte  BannerRadialLaunchEffect_GravityDescentPhase /* state $08 */
    .4byte  BannerRadialLaunchEffect_LandingContactPhase /* state $0C */
    .4byte  BannerRadialLaunchEffect_ImpactPausePhase /* state $10 */
    .4byte  BannerRadialLaunchEffect_ParticleBurstPhase /* state $14 */
    .4byte  BannerRadialLaunchEffect_AnimationTransitionPhase /* state $18 */
    .4byte  BannerRadialLaunchEffect_FinalDescentPhase /* state $1C */
    .4byte  BannerRadialLaunchEffect_CompletePhase /* state $20 */

BannerRadialLaunchEffect_Initialize:
    /* These two child writes use A0 without checking the allocator's Z result. */
    jsr  FindFreeRecordAndClearOne_D400.l
    move.w  #ObjectSelector_BannerRadialLaunchPrimaryFollower, recType(a0)
    jsr  FindFreeRecordAndClearOne_D400.l
    move.w  #ObjectSelector_BannerRadialLaunchSecondaryFollower, recType(a0)
    move.w  #0x1, recMotionX(a5)
    move.w  #0xc0, bannerRadialLaunchPhaseTimer(a5)
    subi.w  #0x140, recScreenX(a5)
BannerRadialLaunchEffect_CompleteInitialization:
    addq.w  #0x4, recState(a5)
    move.b  #0xb4, recRenderPriorityBucket(a5)
    move.b  #0x0, recMappingAdvanceTimer(a5)
    move.w  #RecControl_RenderMovingCamera, recRenderState(a5)
    rts
BannerRadialLaunchEffect_LaunchDelayPhase:
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    subq.w  #0x1, bannerRadialLaunchPhaseTimer(a5)
    bpl.opt  BannerRadialLaunchEffect_ReturnDuringLaunchDelay
    addq.w  #0x4, recState(a5)
    move.l  #-0x4c000, recMotionY(a5)
    move.w  #0x30, bannerRadialLaunchPhaseTimer(a5)
BannerRadialLaunchEffect_ReturnDuringLaunchDelay:
    rts
BannerRadialLaunchEffect_GravityDescentPhase:
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    addi.l  #0x2000, recMotionY(a5)
    bmi.opt  BannerRadialLaunchEffect_ReturnDuringDescent
    addq.w  #0x4, recState(a5)
BannerRadialLaunchEffect_ReturnDuringDescent:
    rts
BannerRadialLaunchEffect_LandingContactPhase:
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    addi.l  #0x2000, recMotionY(a5)
    move.w  #0x4, d1
    jsr  MapCollision_SettleVerticalAtYOffset.l
    beq.opt  BannerRadialLaunchEffect_ReturnDuringLanding
    addq.w  #0x4, recState(a5)
    move.b  #0x0, recMappingAdvanceTimer(a5)
BannerRadialLaunchEffect_ReturnDuringLanding:
    rts
BannerRadialLaunchEffect_ImpactPausePhase:
    jsr  SpriteMapping_AdvancePreserveHighBit.l
    subq.w  #0x1, bannerRadialLaunchPhaseTimer(a5)
    bpl.opt  BannerRadialLaunchEffect_ReturnDuringImpactPause
    move.w  #RecControl_CullOutsideExtendedBounds|RecControl_CameraLinked, recRenderState(a5)
    addq.w  #0x4, recState(a5)
    move.w  #0x168, bannerRadialLaunchPhaseTimer(a5)
    move.l  #AppearanceScript_SmallParticlePal3, RadialParticleEmitter_AppearanceScript(a5)
    move.w  #0x6, RadialParticleEmitter_ChildLifetime(a5)
    subq.w  #0x8, recScreenY(a5)
    subq.w  #0x2, recScreenX(a5)
BannerRadialLaunchEffect_ReturnDuringImpactPause:
    rts
BannerRadialLaunchEffect_ParticleBurstPhase:
    subq.w  #0x1, bannerRadialLaunchPhaseTimer(a5)
    bpl.opt  BannerRadialLaunchEffect_UpdateParticleBurst
    addq.w  #0x4, recState(a5)
    move.w  #0x80, bannerRadialLaunchPhaseTimer(a5)
    rts
BannerRadialLaunchEffect_UpdateParticleBurst:
    move.b  RandomState.w, d0
    andi.w  #0x3, d0
    bne.opt  BannerRadialLaunchEffect_CheckParticleFrame
    move.w  #0x8, ScreenShakeXCountdown.w
BannerRadialLaunchEffect_CheckParticleFrame:
    move.w  SceneFrameCounter.w, d0
    andi.w  #0x7, d0
    bne.opt  BannerRadialLaunchEffect_ReturnAfterParticleBurst
    jsr  RadialParticleEmitter_SpawnChild.l
    bne.opt  BannerRadialLaunchEffect_ReturnAfterParticleBurst
    move.w  RandomState.w, d0
    andi.w  #0x3, d0
    beq.opt  BannerRadialLaunchEffect_ReturnAfterParticleBurst
    move.l  recMotionX(a0), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionX(a0)
    move.l  recMotionY(a0), d0
    asr.l  #0x1, d0
    move.l  d0, recMotionY(a0)
BannerRadialLaunchEffect_ReturnAfterParticleBurst:
    rts
BannerRadialLaunchEffect_AnimationTransitionPhase:
    subq.w  #0x1, bannerRadialLaunchPhaseTimer(a5)
    bpl.opt  BannerRadialLaunchEffect_ReturnDuringAnimationTransition
    addq.w  #0x4, recState(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_47, recMappingFrame(a5)
    move.w  #RecControl_RenderMovingTimedPackedCameraCulled, recRenderState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.w  #0x0, recMappingDescriptorOffset(a5)
    move.w  #0x3, recMotionX(a5)
BannerRadialLaunchEffect_ReturnDuringAnimationTransition:
    rts
BannerRadialLaunchEffect_FinalDescentPhase:
    addi.l  #0x4000, recMotionY(a5)
    cmpi.w  #0x140, recScreenY(a5)
    bmi.opt  BannerRadialLaunchEffect_ReturnDuringFinalDescent
    addq.w  #0x4, recState(a5)
    move.l  #0x0, recMotionY(a5)
    move.l  #0x0, recMotionX(a5)
    move.w  #0x140, recScreenY(a5)
    move.l  #PackedSpriteAnimation_PackedBankA_56, recMappingFrame(a5)
    move.w  #0x0, recMappingDescriptorOffset(a5)
BannerRadialLaunchEffect_ReturnDuringFinalDescent:
    rts
BannerRadialLaunchEffect_CompletePhase:
    rts
/*
 * @input A5.l follower; phase 0 installs, later phases track fixed C980
 * @trash D0 D1 A0
 * @effect Copies anchor X-16/Y; anchor phase $14 sets retirement flag.
 * @note No selector validation; first update returns without positioning.
 *       Mapping advance inherits caller A0. CCR/X path dependent, SR unchanged.
 */
BannerRadialLaunchPrimaryFollower_Update:
    move.w  recState(a5), d0
    beq.w  BannerRadialLaunchEffect_CompleteInitialization
    cmpi.w  #0x14, FixedRecordC980+recState.w
    bne.opt  BannerRadialLaunchPrimaryFollower_FollowSceneAnchor
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
BannerRadialLaunchPrimaryFollower_FollowSceneAnchor:
    movea.w  #FixedRecordC980, a0
    move.w  recScreenX(a0), d0
    subi.w  #0x10, d0
    move.w  d0, recScreenX(a5)
    move.w  recScreenY(a0), recScreenY(a5)
    jmp  SpriteMapping_AdvancePreserveHighBit.l
/*
 * @input A5.l follower; phase 0 installs, nonzero phase tracks fixed C980
 * @trash D0 D1 A0
 * @effect Copies X-8 and Y-14 minus frame-derived 0/2/4/6; anchor phase $14
 *         sets retirement flag. First update only installs the packed frame.
 * @note Anchor selector unchecked; CCR/X path dependent, SR unchanged.
 */
BannerRadialLaunchSecondaryFollower_Update:
    move.w  recState(a5), d0
    bne.opt  BannerRadialLaunchSecondaryFollower_CheckSceneAnchorPhase
    move.b  #0xb0, recRenderPriorityBucket(a5)
    addq.w  #0x1, recState(a5)
    move.w  #GameVram_CommonActorTileBase, recTileAttributes(a5)
    move.w  #RecControl_RenderPacked|RecControl_ApplyMotionY|RecControl_CameraLinked, recRenderState(a5)
    move.l  #PackedSpriteFrame_PackedBankA_133, recMappingFrame(a5)
    rts
BannerRadialLaunchSecondaryFollower_CheckSceneAnchorPhase:
    cmpi.w  #0x14, FixedRecordC980+recState.w
    bne.opt  BannerRadialLaunchSecondaryFollower_FollowSceneAnchor
    move.w  #RecControl_Retire, recRenderState(a5)
    rts
BannerRadialLaunchSecondaryFollower_FollowSceneAnchor:
    movea.w  #FixedRecordC980, a0
    move.w  recScreenX(a0), d0
    subi.w  #0x8, d0
    move.w  d0, recScreenX(a5)
    move.w  SceneFrameCounter.w, d1
    andi.w  #0xc, d1
    asr.w  #0x1, d1
    move.w  recScreenY(a0), d0
    subi.w  #0xe, d0
    sub.w  d1, d0
    move.w  d0, recScreenY(a5)
    rts
/*
 * Load the three-word payload of a single-sprite row: tile, size/link, X/Y.
 * Unlike SpriteListAnimation_Advance, this entry does not read a duration.
 */
BannerAnimation_LoadRecord:
    move.w  (a0)+, recTileAttributes(a5)
    move.w  (a0)+, recSingleSpriteSizeAndLink(a5)
    move.w  (a0)+, recSingleSpriteOffsets(a5)
    rts

/*
 * Timed rows: duration, tile, size/link, packed signed X/Y offsets. Groups 0/1
 * have $FFFF duration sentinels. Group 2 supplies static rows; Group 3 enters
 * inside a zero-duration row for the direct three-word payload reader.
 */
BannerAnimations_Group0:
    .2byte  0x0008, 0x41C8, 0x0500, 0xF8F8
    .2byte  0x0006, 0x41CC, 0x0100, 0xFCF8
    .2byte  0xFFFF
BannerAnimations_Group1:
    .2byte  0x0014, 0x41D4, 0x0500, 0xF8F8
    .2byte  0x0018, 0x41D8, 0x0500, 0xF8F8
    .2byte  0xFFFF
BannerAnimations_Group2:
    .2byte  0x0000, 0x41CE, 0x0400, 0xF8FC
BannerAnimations_Group2_SecondRecord:
    .2byte  0x0000, 0x41D0, 0x0500, 0xF8F8
    .2byte  0x0000 /* duration skipped by the Group3 entry */
BannerAnimations_Group3:
    .2byte  0x41C4, 0x0500, 0xF8F8
    .2byte  0x0000
    .2byte  0x41C0, 0x0500, 0xF8F8

/*
 * Banner/caption frame hook, after StageRuntime and before ordinary objects.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5
 * @effect Latches either pad's pressed B, mirrors both held/pressed bytes unless
 *         inhibited, then dispatches BannerMode ($00..$64, stride four).
 *         Mode may author/append raw SAT rows, queue glyph DMA/sound, transform
 *         palettes, transfer BCD scores or update the banner work union.
 * @note BannerMode/pointers/stream capacity/BCD validity unchecked. A5 may
 *       become the boss record. Runtime bit 7 freezes selected timers, not all
 *       modes or drawing. No direct VDP/SR write; CCR/X path dependent.
 * @note not inputs: D5 - each bonus digit masks four newly shifted bits;
 *       entry bits cannot reach a glyph before all 32 BCD bits are consumed.
 */
Gameplay_FrameStep:
    move.b  Controller1_Pressed.w, d0
    or.b  Controller2_Pressed.w, d0
    btst  #PadButton_BBit, d0
    beq.opt  Gameplay_FrameStep_UpdateInputMirror
    move.w  #0x1, BannerBPressSeen.w
Gameplay_FrameStep_UpdateInputMirror:
    clr.w  BannerHeldInputMirror.w
    clr.w  BannerPressedInputMirror.w
    tst.w  BannerInputInhibit.w
    bne.opt  Gameplay_FrameStep_DispatchBannerMode
    move.w  Controller1_Held.w, BannerHeldInputMirror.w
    move.w  Controller1_Pressed.w, BannerPressedInputMirror.w
Gameplay_FrameStep_DispatchBannerMode:
    movea.w  BannerMode.w, a0
    movea.l  BannerMessageController_ModeDispatchTable(pc, a0.w), a0
    jmp  (a0)

BannerMessageController_ModeDispatchTable:
    .4byte  BannerMessageController_Idle /* mode $00 */
    .4byte  BannerMessageController_HoldThenClear /* mode $04 */
    .4byte  BannerMessageController_BeginMessage /* mode $08 */
    .4byte  BannerMessageController_RevealGlyph /* mode $0C */
    .4byte  BannerMessageController_BossBarBegin /* mode $10 */
    .4byte  BannerMessageController_BossBarHold /* mode $14 */
    .4byte  BannerMessageController_BossBarDraw /* mode $18 */
    .4byte  BannerMessageController_HoldFlashing /* mode $1C */
    .4byte  BannerMessageController_BossBarWaitForTarget /* mode $20 */
    .4byte  BannerMessageController_BossBarDrawUntilDefeated /* mode $24 */
    .4byte  BannerMessageController_ShowUntilTimeout /* mode $28 */
    .4byte  BannerMessageController_StageClearBegin /* mode $2C */
    .4byte  BannerMessageController_StageClearRadial /* mode $30 */
    .4byte  BannerMessageController_WarningBegin /* mode $34 */
    .4byte  BannerMessageController_WarningFlash /* mode $38 */
    .4byte  BannerMessageController_BonusBegin /* mode $3C */
    .4byte  BannerMessageController_BonusDisplay /* mode $40 */
    .4byte  BannerMessageController_BonusTransferToScore /* mode $44 */
    .4byte  BannerMessageController_BonusClear /* mode $48 */
    .4byte  BannerMessageController_DicePalaceBegin /* mode $4C */
    .4byte  BannerMessageController_DicePalaceHold /* mode $50 */
    .4byte  BannerMessageController_DicePalaceReveal /* mode $54 */
    .4byte  BannerMessageController_LabelAt188E8Begin /* mode $58 */
    .4byte  BannerMessageController_DrawConfiguredLabel /* mode $5C */
    .4byte  BannerMessageController_LabelAt114A0Begin /* mode $60 */
    .4byte  BannerMessageController_DrawConfiguredLabel /* mode $64 */

BannerMessageController_Idle:
    rts
/* A list of record pointers; first record is X/Y/delay, without $FE prefix.
 * B latch is reset after this header, so only a later press accelerates. */
BannerMessageController_BeginMessage:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #SpriteRawEntryScratch, BannerRawEntryWriteCursor.w
    move.w  #0x2, BannerRevealInterval.w
    move.w  #0xffff, SpriteRawEntryScratch.w
    movea.l  BannerMessageListCursor.w, a1
    move.l  (a1)+, BannerGlyphCursor.w
    move.l  a1, BannerMessageListCursor.w
    movea.l  BannerGlyphCursor.w, a1
    moveq  #0, d3
    moveq  #0, d4
    moveq  #0, d5
    move.b  (a1)+, d3
    addi.w  #0x80, d3
    move.w  d3, BannerGlyphX.w
    move.b  (a1)+, d4
    addi.w  #0x80, d4
    move.w  d4, BannerGlyphY.w
    move.b  (a1)+, d5
    move.w  d5, BannerTimer.w
    move.l  a1, BannerGlyphCursor.w
    clr.w  BannerBPressSeen.w
    rts
BannerMessageController_HoldThenClear:
    tst.b  RuntimeControlFlags.w
    bmi.w  BannerMessageController_SubmitSpriteEntries
    tst.w  BannerBPressSeen.w
    beq.opt  BannerMessageController_HoldThenClear_TickTimer
    move.b  BannerHeldInputMirror.w, d0
    or.b  BannerHeldInputMirror+1.w, d0
    btst  #PadButton_BBit, d0
    bne.opt  BannerMessageController_ClearMessage
BannerMessageController_HoldThenClear_TickTimer:
    subq.w  #0x1, BannerTimer.w
    bpl.w  BannerMessageController_SubmitSpriteEntries
BannerMessageController_ClearMessage:
    clr.w  BannerMode.w
    move.w  #0xffff, SpriteRawEntryScratch.w
    rts
BannerMessageController_HoldFlashing:
    subq.w  #0x1, BannerTimer.w
    bmi.opt  BannerMessageController_ClearMessage
    move.w  BannerTimer.w, d0
    andi.w  #0x4, d0
    bne.w  BannerMessageController_SubmitSpriteEntries
    rts
/* Predecrement delay; negative emits one non-space glyph (spaces chain).
 * Sound AD is attempted even for an end token. A high-bit final glyph loads
 * the NEXT header before append, but that glyph uses the OLD A0/X/Y. $FE resets
 * the published write cursor only; it does not redirect this last append. */
BannerMessageController_RevealGlyph:
    tst.b  RuntimeControlFlags.w
    bmi.w  BannerMessageController_SubmitSpriteEntries
    tst.w  BannerBPressSeen.w
    beq.opt  BannerMessageController_RevealGlyph_TickDelay
    move.b  BannerHeldInputMirror.w, d0
    or.b  BannerHeldInputMirror+1.w, d0
    btst  #PadButton_BBit, d0
    beq.opt  BannerMessageController_RevealGlyph_TickDelay
    clr.w  BannerTimer.w
BannerMessageController_RevealGlyph_TickDelay:
    subq.w  #0x1, BannerTimer.w
    bpl.w  BannerMessageController_SubmitSpriteEntries
    move.w  BannerRevealInterval.w, BannerTimer.w
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    movea.w  BannerRawEntryWriteCursor.w, a0
    movea.l  BannerGlyphCursor.w, a1
    addq.w  #0x8, BannerRawEntryWriteCursor.w
    move.w  BannerGlyphY.w, d1
    move.w  BannerGlyphX.w, d2
    moveq  #0, d0
BannerMessageController_RevealGlyph_ReadNextCharacter:
    move.b  (a1)+, d0
    bne.opt  BannerMessageController_RevealGlyph_DecodeCharacter
    addq.w  #0x8, d2
    addq.w  #0x8, BannerGlyphX.w
    bra.opt  BannerMessageController_RevealGlyph_ReadNextCharacter
BannerMessageController_RevealGlyph_DecodeCharacter:
    btst  #0x7, d0
    beq.opt  BannerMessageController_RevealGlyph_AdvanceX
    cmpi.w  #0xff, d0
    bne.opt  BannerMessageController_RevealGlyph_LoadNextRecord
    move.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x80, BannerTimer.w
    bra.opt  BannerMessageController_SubmitSpriteEntries
BannerMessageController_RevealGlyph_LoadNextRecord:
    bclr  #0x7, d0
    movea.l  BannerMessageListCursor.w, a1
    move.l  (a1)+, BannerGlyphCursor.w
    move.l  a1, BannerMessageListCursor.w
    movea.l  BannerGlyphCursor.w, a1
    moveq  #0, d3
    moveq  #0, d4
    moveq  #0, d5
    move.b  (a1)+, d3
    cmpi.w  #0xfe, d3
    bne.opt  BannerMessageController_RevealGlyph_LoadRecordHeader
    move.w  #SpriteRawEntryScratch, BannerRawEntryWriteCursor.w
    move.b  (a1)+, d3
BannerMessageController_RevealGlyph_LoadRecordHeader:
    addi.w  #0x80, d3
    move.w  d3, BannerGlyphX.w
    move.b  (a1)+, d4
    addi.w  #0x80, d4
    move.w  d4, BannerGlyphY.w
    move.b  (a1)+, d5
    move.w  d5, BannerTimer.w
    bra.opt  BannerMessageController_RevealGlyph_AppendEntry
BannerMessageController_RevealGlyph_AdvanceX:
    addq.w  #0x8, BannerGlyphX.w
BannerMessageController_RevealGlyph_AppendEntry:
    move.l  a1, BannerGlyphCursor.w
    addi.w  #0x87b4, d0
    move.w  d1, (a0)+
    move.w  #0x0, (a0)+
    move.w  d0, (a0)+
    move.w  d2, (a0)+
    move.w  #0xffff, (a0)
BannerMessageController_SubmitSpriteEntries:
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
BannerMessageController_BossBarBegin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    movea.w  BannerBossRecord.w, a5
    move.w  recVitality(a5), d0
    bmi.w  BannerMessageController_BossBarDraw_ShowDefeated
    move.w  #0x40, BannerTimer.w
    movea.l  #BannerText_BossSVitality, a0
    bra.w  BannerMessage_DrawWholeRecord
BannerMessageController_BossBarHold:
    movea.w  BannerBossRecord.w, a5
    move.w  recVitality(a5), d0
    bmi.opt  BannerMessageController_BossBarDraw_ShowDefeated
    subq.w  #0x1, BannerTimer.w
    bmi.opt  BannerMessageController_BossBarHold_BeginBar
    move.w  BannerTimer.w, d0
    andi.w  #0x4, d0
    bne.opt  BannerMessageController_SubmitSpriteEntries
    rts
BannerMessageController_BossBarHold_BeginBar:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x110, d0
    move.w  #0xa0, d1
    movea.w  #SpriteRawEntryScratch, a0
    move.w  #0x340, d2
    move.w  #0x0, d3
    move.w  #0x3, d7
BannerMessageController_BossBarHold_BuildBarLoop:
    move.w  d1, (a0)+
    move.w  d3, (a0)+
    move.w  d2, (a0)+
    move.w  d0, (a0)+
    addq.w  #0x8, d0
    dbra  d7, BannerMessageController_BossBarHold_BuildBarLoop
    move.w  #0xffff, (a0)
    rts
/* Display vitality+1, low four decimal digits. $FFFF dies at ADDQ zero;
 * $0000 displays 1, and $7FFF wraps negative and takes the defeated path. */
BannerMessageController_BossBarDraw:
    move.w  #0x87b5, d0
    move.w  d0, SpriteRawEntryScratch+0x4.w
    move.w  d0, SpriteRawEntryScratch+0xc.w
    move.w  d0, SpriteRawEntryScratch+0x14.w
    move.w  d0, SpriteRawEntryScratch+0x1c.w
    movea.w  #SpriteRawEntryScratch+0x1C, a0
    movea.w  BannerBossRecord.w, a5
    move.w  recVitality(a5), d0
    addq.w  #0x1, d0
    beq.opt  BannerMessageController_BossBarDraw_ShowDefeated
    bpl.opt  BannerMessageController_BossBarDraw_ConvertVitality
BannerMessageController_BossBarDraw_ShowDefeated:
    move.w  #BannerMode_HoldFlashing, BannerMode.w
    move.w  #0x60, BannerTimer.w
    movea.l  #BannerText_Defeated, a0
    bra.w  BannerMessage_DrawWholeRecord
BannerMessageController_BossBarDraw_ConvertVitality:
    move.w  #0x3, d1
BannerMessageController_BossBarDraw_DigitLoop:
    ext.l  d0
    divu.w  #0xa, d0
    beq.opt  BannerMessageController_BossBarDraw_WriteFinalDigit
    swap  d0
    addi.w  #0x87b5, d0
    move.w  d0, (a0)
    suba.w  #0x8, a0
    swap  d0
    dbra  d1, BannerMessageController_BossBarDraw_DigitLoop
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
    rts
BannerMessageController_BossBarDraw_WriteFinalDigit:
    swap  d0
    addi.w  #0x87b5, d0
    move.w  d0, (a0)
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
BannerMessageController_BossBarWaitForTarget:
    movea.w  BannerBossRecord.w, a5
    move.w  recVitality(a5), d0
    bpl.opt  BannerMessageController_BossBarWaitForTarget_BeginBar
    move.w  #BannerMode_Idle, BannerMode.w
    move.w  #0xffff, SpriteRawEntryScratch.w
    rts
BannerMessageController_BossBarWaitForTarget_BeginBar:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x110, d0
    move.w  #0xa0, d1
    movea.w  #SpriteRawEntryScratch, a0
    move.w  #0x340, d2
    move.w  #0x0, d3
    move.w  #0x3, d7
BannerMessageController_BossBarWaitForTarget_BuildBarLoop:
    move.w  d1, (a0)+
    move.w  d3, (a0)+
    move.w  d2, (a0)+
    move.w  d0, (a0)+
    addq.w  #0x8, d0
    dbra  d7, BannerMessageController_BossBarWaitForTarget_BuildBarLoop
    move.w  #0xffff, (a0)
BannerMessageController_BossBarDrawUntilDefeated:
    move.w  #0x87b5, d0
    move.w  d0, SpriteRawEntryScratch+0x4.w
    move.w  d0, SpriteRawEntryScratch+0xc.w
    move.w  d0, SpriteRawEntryScratch+0x14.w
    move.w  d0, SpriteRawEntryScratch+0x1c.w
    movea.w  #SpriteRawEntryScratch+0x1C, a0
    movea.w  BannerBossRecord.w, a5
    move.w  recVitality(a5), d0
    addq.w  #0x1, d0
    beq.opt  BannerMessageController_BossBarDrawUntilDefeated_Clear
    bpl.opt  BannerMessageController_BossBarDrawUntilDefeated_ConvertVitality
BannerMessageController_BossBarDrawUntilDefeated_Clear:
    move.w  #BannerMode_Idle, BannerMode.w
    rts
BannerMessageController_BossBarDrawUntilDefeated_ConvertVitality:
    move.w  #0x3, d1
BannerMessageController_BossBarDrawUntilDefeated_DigitLoop:
    ext.l  d0
    divu.w  #0xa, d0
    beq.w  BannerMessageController_BossBarDraw_WriteFinalDigit
    swap  d0
    addi.w  #0x87b5, d0
    move.w  d0, (a0)
    suba.w  #0x8, a0
    swap  d0
    dbra  d1, BannerMessageController_BossBarDrawUntilDefeated_DigitLoop
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
BannerMessageController_BonusBegin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x100, BannerTimer.w
BannerMessageController_BonusDisplay:
    tst.b  RuntimeControlFlags.w
    bmi.opt  BannerMessageController_BonusDisplay_DrawMessageAndDigits
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_BonusDisplay_DrawMessageAndDigits
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
BannerMessageController_BonusDisplay_DrawMessageAndDigits:
    movea.l  BannerMessageListCursor.w, a0
    bsr.w  BannerMessage_BuildSpriteEntries
    move.l  BannerBonusPackedBcd.w, d6
    move.w  #0x7, d7
    addi.w  #0x10, d2
BannerMessageController_BonusDisplay_AppendPackedDigitsLoop:
    roxl.l  #0x1, d6
    roxl.l  #0x1, d5
    roxl.l  #0x1, d6
    roxl.l  #0x1, d5
    roxl.l  #0x1, d6
    roxl.l  #0x1, d5
    roxl.l  #0x1, d6
    roxl.l  #0x1, d5
    andi.w  #BannerBcd_LowNibble, d5
    addi.w  #0x87b5, d5
    move.w  d1, (a1)+
    move.w  #0x0, (a1)+
    move.w  d5, (a1)+
    move.w  d2, (a1)+
    addq.w  #0x8, d2
    dbra  d7, BannerMessageController_BonusDisplay_AppendPackedDigitsLoop
    move.w  #0xffff, (a1)
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
/* Consume one unit from the least significant nonzero packed digit per update.
 * Target A600 -> P2, zero -> both, all other values -> P1. The highest nibble
 * (ten millions) is decremented but adds ZERO: preserve that original edge.
 * Remaining seven digits each select one packed-BCD power of ten. */
BannerMessageController_BonusTransferToScore:
    tst.b  RuntimeControlFlags.w
    bmi.opt  BannerMessageController_BonusDisplay_DrawMessageAndDigits
    tst.l  BannerBonusPackedBcd.w
    bne.opt  BannerMessageController_BonusTransferToScore_TransferScoreDigit
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x40, BannerTimer.w
    bra.opt  BannerMessageController_BonusDisplay_DrawMessageAndDigits
BannerMessageController_BonusTransferToScore_TransferScoreDigit:
    cmpi.w  #Player1Record, BannerBonusScoreTarget.w
    bne.opt  BannerMessageController_BonusTransferToScore_SelectScoreTarget
BannerMessageController_BonusTransferToScore_SelectPlayer1Score:
    bset  #HudRefresh_ScoreBit, Player1HudUpdateFlags.w
    lea.l  Player1ScoreBcdEnd.w, a0
    bra.opt  BannerMessageController_BonusTransferToScore_BeginDigitTransfer
BannerMessageController_BonusTransferToScore_SelectScoreTarget:
    cmpi.w  #Player2Record, BannerBonusScoreTarget.w
    bne.opt  BannerMessageController_BonusTransferToScore_SelectPlayer1Score
    bset  #HudRefresh_ScoreBit, Player2HudUpdateFlags.w
    lea.l  Player2ScoreBcdEnd.w, a0
    bra.w  BannerMessageController_BonusTransferToScore_BeginDigitTransfer
BannerMessageController_BonusTransferToScore_BeginDigitTransfer:
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    moveq  #1, d4
    moveq  #16, d5
    move.b  BannerBonusPackedBcd+3.w, d0
    andi.w  #BannerBcd_LowNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CheckTensDigit
    andi.b  #0xef, ccr
    sbcd  d4, d0
    subq.b  #0x1, BannerBonusPackedBcd+3.w
    moveq  #1, d0
    bra.w  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CheckTensDigit:
    move.b  BannerBonusPackedBcd+3.w, d0
    andi.w  #BannerBcd_HighNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CheckHundredsDigit
    andi.b  #0xef, ccr
    sbcd  d5, d0
    sub.b  d5, BannerBonusPackedBcd+3.w
    moveq  #16, d0
    bra.w  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CheckHundredsDigit:
    move.b  BannerBonusPackedBcd+2.w, d0
    andi.w  #BannerBcd_LowNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CheckThousandsDigit
    andi.b  #0xef, ccr
    sbcd  d4, d0
    subq.b  #0x1, BannerBonusPackedBcd+2.w
    move.l  #0x100, d0
    bra.w  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CheckThousandsDigit:
    move.b  BannerBonusPackedBcd+2.w, d0
    andi.w  #BannerBcd_HighNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CheckTenThousandsDigit
    andi.b  #0xef, ccr
    sbcd  d5, d0
    sub.b  d5, BannerBonusPackedBcd+2.w
    move.l  #0x1000, d0
    bra.opt  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CheckTenThousandsDigit:
    move.b  BannerBonusPackedBcd+1.w, d0
    andi.w  #BannerBcd_LowNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CheckHundredThousandsDigit
    andi.b  #0xef, ccr
    sbcd  d4, d0
    subq.b  #0x1, BannerBonusPackedBcd+1.w
    move.l  #0x10000, d0
    bra.opt  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CheckHundredThousandsDigit:
    move.b  BannerBonusPackedBcd+1.w, d0
    andi.w  #BannerBcd_HighNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CheckMillionsDigit
    andi.b  #0xef, ccr
    sbcd  d5, d0
    sub.b  d5, BannerBonusPackedBcd+1.w
    move.l  #0x100000, d0
    bra.opt  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CheckMillionsDigit:
    move.b  BannerBonusPackedBcd.w, d0
    andi.w  #BannerBcd_LowNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_DiscardTenMillionsDigit
    andi.b  #0xef, ccr
    sbcd  d4, d0
    subq.b  #0x1, BannerBonusPackedBcd.w
    move.l  #0x1000000, d0
    bra.opt  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_DiscardTenMillionsDigit:
    move.b  BannerBonusPackedBcd.w, d0
    andi.w  #BannerBcd_HighNibble, d0
    beq.opt  BannerMessageController_BonusTransferToScore_CompleteScoreTransfer
    andi.b  #0xef, ccr
    sbcd  d5, d0
    sub.b  d5, BannerBonusPackedBcd.w
    moveq  #0, d0
    bra.opt  BannerMessageController_BonusTransferToScore_AddTransferredScore
BannerMessageController_BonusTransferToScore_CompleteScoreTransfer:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x40, BannerTimer.w
BannerMessageController_BonusTransferToScore_AddTransferredScore:
    bsr.opt  BannerCounter_AddPackedBcdClamped
    tst.w  BannerBonusScoreTarget.w
    bne.w  BannerMessageController_BonusDisplay_DrawMessageAndDigits
    bset  #HudRefresh_ScoreBit, Player2HudUpdateFlags.w
    lea.l  Player2ScoreBcdEnd.w, a0
    bsr.opt  BannerCounter_AddPackedBcdClamped
    bra.w  BannerMessageController_BonusDisplay_DrawMessageAndDigits
BannerMessageController_BonusClear:
    tst.b  RuntimeControlFlags.w
    bmi.w  BannerMessageController_BonusDisplay_DrawMessageAndDigits
    subq.w  #0x1, BannerTimer.w
    bpl.w  BannerMessageController_BonusDisplay_DrawMessageAndDigits
    move.w  #BannerMode_Idle, BannerMode.w
    move.w  #0xffff, SpriteRawEntryScratch.w
    rts
/*
 * Add D0 to the five-byte packed-BCD counter ending at A0 and clamp overflow to
 * 999,999,999. D0 is already packed BCD; incoming X supplies decimal carry.
 * A0 is one past the destination; A0/A1 finish five bytes lower. Unclamped CCR
 * comes from CMP, clamped CCR from the last MOVE. X keeps the final ABCD carry.
 * Never normalizes invalid BCD.
 */
BannerCounter_AddPackedBcdClamped:
    clr.b  PackedBcdAddScratch_LeadingByte.w
    move.l  d0, PackedBcdAddScratch_Digits.w
    lea.l  PackedBcdAddScratch_End.w, a1
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    abcd  -(a1), -(a0)
    cmpi.b  #0x10, (a0)
    bcs.opt  BannerCounter_AddPackedBcdReturn
    move.l  #0x9999999, (a0)
    move.b  #0x99, PackedBcdCounter_LeastSignificantByteOffset(a0)
BannerCounter_AddPackedBcdReturn:
    rts
BannerMessageController_ShowUntilTimeout:
    tst.b  RuntimeControlFlags.w
    bmi.opt  BannerMessageController_ShowUntilTimeout_CheckFlashPhase
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_ShowUntilTimeout_CheckFlashPhase
    move.w  #BannerMode_Idle, BannerMode.w
    move.w  #0xffff, SpriteRawEntryScratch.w
BannerMessageController_ShowUntilTimeout_Return:
    rts
BannerMessageController_ShowUntilTimeout_CheckFlashPhase:
    move.w  BannerTimer.w, d0
    and.w  BannerTimingMask.w, d0
    bne.opt  BannerMessageController_ShowUntilTimeout_Return
    movea.l  BannerMessageListCursor.w, a0
    bra.w  BannerMessage_DrawWholeRecord
BannerMessage_DrawWholeRecord:
    movea.l  #SpriteRawEntryScratch, a1
BannerMessage_DrawWholeRecord_ReadGroup:
    move.b  (a0)+, d2
    andi.w  #0xff, d2
    addi.w  #0x80, d2
    move.b  (a0)+, d1
    andi.w  #0xff, d1
    addi.w  #0x80, d1
BannerMessage_DrawWholeRecord_ReadGlyph:
    move.b  (a0)+, d0
    andi.w  #0xff, d0
    cmpi.w  #0x80, d0
    beq.opt  BannerMessage_DrawWholeRecord_ReadGroup
    cmpi.w  #0xff, d0
    bne.opt  BannerMessage_DrawWholeRecord_AppendGlyph
    move.w  #0xffff, (a1)
    movea.w  #SpriteRawEntryScratch, a0
    jmp  SpriteRenderer_AppendRawEntries.l
BannerMessage_DrawWholeRecord_AppendGlyph:
    addi.w  #0x87b4, d0
    move.w  d1, (a1)+
    move.w  #0x0, (a1)+
    move.w  d0, (a1)+
    move.w  d2, (a1)+
    addq.w  #0x8, d2
    bra.opt  BannerMessage_DrawWholeRecord_ReadGlyph
/*
 * Begin a message conversion at the shared sprite-entry buffer.
 */
BannerMessage_BuildSpriteEntries:
    movea.l  #SpriteRawEntryScratch, a1
/*
 * Convert message groups from A0 into raw sprite entries at A1. Each group
 * supplies base X/Y bytes, glyph bytes, $80 to begin another group, and $FF to
 * terminate. Zero is a blank tile here, not the paced reader's skipped space.
 * A0 finishes after $FF; A1 is the next write address, D1/Y and D2/next X remain
 * available for appending counters/groups. This builder writes no terminator.
 */
BannerMessage_AppendGroups:
    move.b  (a0)+, d2
    andi.w  #0xff, d2
    addi.w  #0x80, d2
    move.b  (a0)+, d1
    andi.w  #0xff, d1
    addi.w  #0x80, d1
BannerMessage_AppendGroups_ReadGlyph:
    move.b  (a0)+, d0
    andi.w  #0xff, d0
    cmpi.w  #0x80, d0
    beq.opt  BannerMessage_AppendGroups
    cmpi.w  #0xff, d0
    bne.opt  BannerMessage_AppendGroups_AppendGlyph
    rts
BannerMessage_AppendGroups_AppendGlyph:
    addi.w  #0x87b4, d0
    move.w  d1, (a1)+
    move.w  #0x0, (a1)+
    move.w  d0, (a1)+
    move.w  d2, (a1)+
    addq.w  #0x8, d2
    bra.opt  BannerMessage_AppendGroups_ReadGlyph
BannerMessageController_StageClearBegin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    bclr  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    bset  #VBlankControl_PausedBit, RuntimeControlFlags.w
    move.w  #0x168, BannerTimer.w
    move.w  #StageClear_Contract, BannerStageClearExpansionPhase.w
    move.w  #0x0, BannerStageClearAngle.w
    move.w  #0x80, BannerStageClearRadius.w
    move.b  #Song_StageClear, d0
    jmp  SoundCommandQueue_Enqueue.l
BannerMessageController_StageClearRadial:
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_StageClearRadial_AnimateRadialMessage
    move.w  #StageClear_FadeNormal, PaletteEffectLine0Value.w
    move.w  #StageClear_FadeNormal, PaletteEffectLine1Value.w
    move.w  #StageClear_FadeNormal, PaletteEffectLine2Value.w
    move.w  #StageClear_FadeNormal, PaletteEffectLine3Value.w
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    jsr  PaletteFade_SetTargetAndStep.l
    bset  #VBlankControl_EnabledBit, RuntimeControlFlags.w
    bclr  #VBlankControl_PausedBit, RuntimeControlFlags.w
    move.w  #BannerMode_Idle, BannerMode.w
    rts
BannerMessageController_StageClearRadial_AnimateRadialMessage:
    tst.w  BannerStageClearExpansionPhase.w
    bne.opt  BannerMessageController_StageClearRadial_ExpandRadialMessage
    subq.w  #0x8, BannerStageClearAngle.w
    andi.w  #TrigWave_OffsetMask, BannerStageClearAngle.w
    subq.w  #0x4, BannerStageClearRadius.w
    bpl.opt  BannerMessageController_StageClearRadial_DrawRadialMessage
    move.w  #0x0, BannerStageClearAngle.w
    move.w  #StageClear_Expand, BannerStageClearExpansionPhase.w
BannerMessageController_StageClearRadial_ExpandRadialMessage:
    cmpi.w  #0x14, BannerStageClearRadius.w
    bpl.opt  BannerMessageController_StageClearRadial_DrawRadialMessage
    addq.w  #0x2, BannerStageClearRadius.w
BannerMessageController_StageClearRadial_DrawRadialMessage:
    jsr  BannerStageClear_DrawRadialMessage(pc)
    vanilla_nop
    move.w  #StageClear_FadeDim, PaletteEffectLine0Value.w
    move.w  #StageClear_FadeDim, PaletteEffectLine1Value.w
    move.w  #StageClear_FadeDim, PaletteEffectLine2Value.w
    move.w  #StageClear_FadeDim, PaletteEffectLine3Value.w
    move.w  #PaletteEffect_AllLines, PaletteEffectLineMask.w
    jsr  PaletteFade_SetTargetAndStep.l
    move.w  #0xeee, CurrentPaletteBuffer+0x0A.w
    move.w  #0xeee, TargetPaletteBuffer+0x0A.w
    rts
BannerMessageController_WarningBegin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x80, BannerTimer.w
    move.b  #0xd9, d0
    jsr  SoundCommandQueue_Enqueue.l
BannerMessageController_WarningFlash:
    tst.b  RuntimeControlFlags.w
    bmi.opt  BannerMessageController_WarningFlash_DrawWarningPhase
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_WarningFlash_DrawWarningPhase
    move.w  #BannerMode_BeginMessage, BannerMode.w
BannerMessageController_WarningFlash_DrawWarningPhase:
    move.w  BannerTimer.w, d0
    andi.w  #0x8, d0
    bne.opt  BannerMessageController_WarningFlash_Return
    bra.w  Banner_DrawWarningLabel
BannerMessageController_WarningFlash_Return:
    rts
BannerMessageController_DicePalaceBegin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0xb0, BannerTimer.w
    rts
BannerMessageController_DicePalaceHold:
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_DicePalaceReveal_Return
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x100, BannerTimer.w
BannerMessageController_DicePalaceReveal:
    tst.b  RuntimeControlFlags.w
    bmi.opt  BannerMessageController_DicePalaceReveal_DrawVisibleGroups
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_DicePalaceReveal_DrawVisibleGroups
    move.w  #BannerMode_BonusDisplay, BannerMode.w
    move.w  #0x40, BannerTimer.w
    move.l  #BannerText_SoulBonus, BannerMessageListCursor.w
    move.l  #Banner_SoulBonusBcd, BannerBonusPackedBcd.w
    move.w  DicePalaceActivePlayerRecord.w, BannerBonusScoreTarget.w
    move.w  #0xffff, SpriteRawEntryScratch.w
    rts
BannerMessageController_DicePalaceReveal_DrawVisibleGroups:
    cmpi.w  #0xe0, BannerTimer.w
    bpl.opt  BannerMessageController_DicePalaceReveal_Return
    movea.l  BannerMessageListCursor.w, a0
    bsr.w  BannerMessage_BuildSpriteEntries
    cmpi.w  #0xc0, BannerTimer.w
    bpl.opt  BannerMessageController_DicePalaceReveal_SubmitGroups
    bsr.w  BannerMessage_AppendGroups
    cmpi.w  #0xa0, BannerTimer.w
    bpl.opt  BannerMessageController_DicePalaceReveal_SubmitGroups
    bsr.w  BannerMessage_AppendGroups
BannerMessageController_DicePalaceReveal_SubmitGroups:
    move.w  #0xffff, (a1)
    movea.w  #SpriteRawEntryScratch, a0
    jsr  SpriteRenderer_AppendRawEntries.l
BannerMessageController_DicePalaceReveal_Return:
    rts
BannerEngine_ReturnWhenNoActivePlayers:
    rts
/*
 * Packed-BCD countdown used by Dice Palace timed challenges. Constructors
 * select the glyph bank/position through fields $48/$50/$52. When the timer
 * reaches zero, field $4E becomes nonzero; encounter controllers read the
 * fixed $DE80 instance through DicePalaceCountdownExpired.
 * @input A5.l record; state $00/$04/$08, valid BCD mm/ss/hundredths at $4B..$4D
 * @trash D0 D1 D2 D3 D4 D5 D7 A0 A1 A2 A3 A4
 * @effect With active player bits, queues eleven glyph transfers at setup;
 *         decrements by two hundredths, queues AD on seconds borrow, appends
 *         five digits and three markers. Underflow sets $4E and zeros digits.
 * @note Zero itself is not expired; the NEXT decrement underflows. Command
 *       control gates setup only; state $08 blinks on frame bit 3. No retirement,
 *       queue bounds or direct VDP/SR writes; CCR/X path dependent.
 */
CountdownTimer_Update:
    move.b  ActivePlayerMask.w, d0
    andi.w  #ActivePlayerBothMask, d0
    beq.opt  BannerEngine_ReturnWhenNoActivePlayers
    movea.w  recState(a5), a0
    movea.l  CountdownTimer_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

    .equ Countdown_PhaseInit, 0x00
    .equ Countdown_PhaseCount, 0x04
    .equ Countdown_PhaseExpired, 0x08
CountdownTimer_PhaseDispatchTable:
    .4byte  CountdownTimer_InitializePhase /* state $00 */
    .4byte  CountdownTimer_CountDownPhase /* state $04 */
    .4byte  CountdownTimer_DisplayExpiredPhase /* state $08 */

CountdownTimer_InitializePhase:
    tst.w  CommandInterpreterControl.w
    bne.opt  CountdownTimer_ReturnAfterInitialization
    addq.w  #0x4, recState(a5)
    move.w  #CountdownDisplay_Running, countdownDisplayExpirationFlag(a5)
    move.w  countdownDisplayGlyphTileBase(a5), d0
    movea.w  VdpDmaQueue_Cursor.w, a0
    movea.l  #SharedGlyph_Comma, a1
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    movea.l  #SharedGlyph_Zero, a1
    move.w  #0x9, d7
CountdownTimer_QueueGlyphTilesLoop:
    movem.l  d7/a1, -(a7)
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    movem.l  (a7)+, d7/a1
    adda.l  #0x82, a1
    dbra  d7, CountdownTimer_QueueGlyphTilesLoop
    move.w  a0, VdpDmaQueue_Cursor.w
CountdownTimer_ReturnAfterInitialization:
    rts
CountdownTimer_DisplayExpiredPhase:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  CountdownTimer_DrawCountdown
    rts
CountdownTimer_CountDownPhase:
    move.w  #0x39, d0
    moveq  #1, d1
    move.b  countdownDisplayHundredthsBcd(a5), d2
    move.b  countdownDisplaySecondsBcd(a5), d3
    move.b  countdownDisplayMinutesBcd(a5), d4
    moveq  #2, d5
    andi.b  #0xef, ccr
    sbcd  d5, d2
    bcc.opt  CountdownTimer_StorePackedDigits
    movem.l  d0-d7, -(a7)
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    movem.l  (a7)+, d0-d7
    andi.b  #0xef, ccr
    sbcd  d1, d3
    bcc.opt  CountdownTimer_StorePackedDigits
    sbcd  d0, d3
    andi.b  #0xef, ccr
    sbcd  d1, d4
    bcc.opt  CountdownTimer_StorePackedDigits
    move.w  #Countdown_PhaseExpired, recState(a5)
    move.w  #CountdownDisplay_CountComplete, countdownDisplayExpirationFlag(a5)
    moveq  #0, d2
    moveq  #0, d3
    moveq  #0, d4
CountdownTimer_StorePackedDigits:
    move.b  d2, countdownDisplayHundredthsBcd(a5)
    move.b  d3, countdownDisplaySecondsBcd(a5)
    move.b  d4, countdownDisplayMinutesBcd(a5)
CountdownTimer_DrawCountdown:
    lea.l  BannerSingleEntryY.w, a0
    move.w  countdownDisplayPositionX(a5), BannerSingleEntryX.w
    move.w  countdownDisplayPositionY(a5), BannerSingleEntryY.w
    move.w  #SingleSprite_Size16x16, BannerSingleEntrySizeAndLink.w
    move.w  #0xffff, BannerSingleEntryEnd.w
CountdownTimer_DrawCountdownCountdownDigits:
    move.b  countdownDisplayMinutesBcd(a5), d1
    bsr.opt  BannerCounter_AppendHexDigit
    move.b  countdownDisplaySecondsBcd(a5), d1
    lsr.w  #0x4, d1
    addi.w  #0x1c, BannerSingleEntryX.w
    bsr.opt  BannerCounter_AppendHexDigit
    move.b  countdownDisplaySecondsBcd(a5), d1
    addi.w  #0x10, BannerSingleEntryX.w
    bsr.opt  BannerCounter_AppendHexDigit
    move.b  countdownDisplayHundredthsBcd(a5), d1
    lsr.w  #0x4, d1
    addi.w  #0x1c, BannerSingleEntryX.w
    bsr.opt  BannerCounter_AppendHexDigit
    move.b  countdownDisplayHundredthsBcd(a5), d1
    addi.w  #0x10, BannerSingleEntryX.w
    bsr.opt  BannerCounter_AppendHexDigit
    move.w  countdownDisplayPositionX(a5), BannerSingleEntryX.w
    cmpi.w  #ObjectSelector_CountdownDisplay, recType(a5)
    beq.opt  CountdownTimer_SelectWideDigitSpacing
    addi.w  #0x10, BannerSingleEntryX.w
    bra.opt  CountdownTimer_DrawCountdownMarkers
CountdownTimer_SelectWideDigitSpacing:
    addi.w  #0x20, BannerSingleEntryX.w
CountdownTimer_DrawCountdownMarkers:
    move.w  #SingleSprite_Size8x8, BannerSingleEntrySizeAndLink.w
    move.w  countdownDisplayGlyphTileBase(a5), d0
    lsr.w  #0x5, d0
    addi.w  #0x8000, d0
    move.w  d0, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    addi.w  #0x2c, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    addq.w  #0x4, BannerSingleEntryX.w
    jmp  SpriteRenderer_AppendRawEntries.l
/*
 * Append the low nibble of D1 as one counter glyph.  The object frame in $48
 * selects the glyph bank and the caller supplies the sprite-entry position.
 */
BannerCounter_AppendHexDigit:
    andi.w  #BannerBcd_LowNibble, d1
    asl.w  #0x2, d1
    move.w  countdownDisplayGlyphTileBase(a5), d0
    lsr.w  #0x5, d0
    addi.w  #0x8000, d0
    add.w  d1, d0
    addq.w  #0x1, d0
    move.w  d0, BannerSingleEntryTile.w
    jmp  SpriteRenderer_AppendRawEntries.l
/*
 * Six-digit count-up companion (selector $0458), not a countdown.
 * @input A5.l record; state $00/$04/$08/$0C, same digit/position views as timer
 * @trash D0 D1 D2 D3 D4 D7 A0 A1 A2 A3 A4
 * @effect +2 hundredths; seconds roll at $60, minutes carry sets expiration
 *         and zeros digits. $08 blinks, $0C draws continuously. Setup queues
 *         glyphs, then clears the counter EVEN when command control inhibits it.
 * @note Active-player bits gate every phase; no local retirement or bounds
 *       check. No direct VDP/SR writes; CCR/X path dependent.
 * @note not inputs: D1 - LSR.W #4 then the digit helper's AND #$F use only bits 4..7 of the BCD byte just loaded
 */
CountdownDisplay_Update:
    move.b  ActivePlayerMask.w, d0
    andi.w  #ActivePlayerBothMask, d0
    beq.w  BannerEngine_ReturnWhenNoActivePlayers
    movea.w  recState(a5), a0
    movea.l  CountdownDisplay_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

CountdownDisplay_PhaseDispatchTable:
    .4byte  CountdownDisplay_InitializePhase /* state $00 */
    .4byte  CountdownDisplay_CountUpPhase /* state $04 */
    .4byte  CountdownDisplay_RefreshPeriodicPhase /* state $08 */
    .4byte  CountdownDisplay_RefreshContinuousPhase /* state $0C */

CountdownDisplay_InitializePhase:
    bsr.w  CountdownTimer_InitializePhase
    moveq  #0, d0
    move.w  d0, countdownDisplayCounterDigits(a5)
    move.w  d0, countdownDisplaySecondsAndHundredthsBcd(a5)
    rts
CountdownDisplay_RefreshPeriodicPhase:
    btst  #SceneFrame_8FrameToggleBit, SceneFrameCounter_LowByte.w
    bne.opt  CountdownDisplay_DrawCounter
    rts
CountdownDisplay_RefreshContinuousPhase:
    bra.opt  CountdownDisplay_DrawCounter
CountdownDisplay_CountUpPhase:
    move.w  #0x39, d0
    move.b  countdownDisplayHundredthsBcd(a5), d2
    move.b  countdownDisplaySecondsBcd(a5), d3
    move.b  countdownDisplayMinutesBcd(a5), d4
    moveq  #2, d1
    andi.b  #0xef, ccr
    abcd  d1, d2
    bcc.opt  CountdownDisplay_StorePackedDigits
    movem.l  d0-d7, -(a7)
    move.b  #Sfx_MenuCursor, d0
    jsr  SoundCommandQueue_Enqueue.l
    movem.l  (a7)+, d0-d7
    moveq  #1, d1
    andi.b  #0xef, ccr
    abcd  d1, d3
    cmpi.b  #0x60, d3
    bmi.opt  CountdownDisplay_StorePackedDigits
    moveq  #0, d3
    andi.b  #0xef, ccr
    abcd  d1, d4
    bcc.opt  CountdownDisplay_StorePackedDigits
    moveq  #0, d4
    move.w  #CountdownDisplay_Phase_RefreshPeriodic, recState(a5)
    move.w  #CountdownDisplay_CountComplete, countdownDisplayExpirationFlag(a5)
    moveq  #0, d2
    moveq  #0, d3
    moveq  #0, d4
CountdownDisplay_StorePackedDigits:
    move.b  d2, countdownDisplayHundredthsBcd(a5)
    move.b  d3, countdownDisplaySecondsBcd(a5)
    move.b  d4, countdownDisplayMinutesBcd(a5)
CountdownDisplay_DrawCounter:
    lea.l  BannerSingleEntryY.w, a0
    move.w  countdownDisplayPositionX(a5), BannerSingleEntryX.w
    move.w  countdownDisplayPositionY(a5), BannerSingleEntryY.w
    move.w  #SingleSprite_Size16x16, BannerSingleEntrySizeAndLink.w
    move.w  #0xffff, BannerSingleEntryEnd.w
    move.b  countdownDisplayMinutesBcd(a5), d1
    lsr.w  #0x4, d1
    bsr.w  BannerCounter_AppendHexDigit
    addi.w  #0x10, BannerSingleEntryX.w
    bra.w  CountdownTimer_DrawCountdownCountdownDigits
/*
 * Timeron-private 00..10 BCD cycle. It shares glyph setup, not the timer grammar.
 * @input A5.l record; display phase $00/$04/$08/$0C, word value $0000..$0010
 * @trash D0 D1 D4 D7 A0 A1 A2 A3 A4
 * @effect Setup hold $60; hold selects up from zero, down otherwise. Low-byte
 *         decimal step every $32 calls (predecrement $31); endpoint hold $40.
 *         Draws two digits separated by $12. Shared setup clears $4E step timer.
 * @note No active-player gate or retirement; command control gates setup only.
 *       Upper value byte is retained; CCR/X path dependent, no direct VDP/SR.
 */
TimeronPhaseCounter_Update:
    movea.w  timeronPhaseCounterDisplayPhase(a5), a0
    movea.l  TimeronPhaseCounter_PhaseDispatchTable(pc, a0.w), a0
    jmp  (a0)

TimeronPhaseCounter_PhaseDispatchTable:
    .4byte  TimeronPhaseCounter_InitializePhase /* display phase $00 */
    .4byte  TimeronPhaseCounter_HoldBeforeStepPhase /* display phase $04 */
    .4byte  TimeronPhaseCounter_CountUpPhase /* display phase $08 */
    .4byte  TimeronPhaseCounter_CountDownPhase /* display phase $0C */

TimeronPhaseCounter_InitializePhase:
    move.w  #0x60, timeronPhaseCounterHoldTimer(a5)
    bra.w  CountdownTimer_InitializePhase
TimeronPhaseCounter_HoldBeforeStepPhase:
    subq.w  #0x1, timeronPhaseCounterHoldTimer(a5)
    bpl.opt  TimeronPhaseCounter_DrawCounter
    move.w  #0x31, timeronPhaseCounterStepTimer(a5)
    move.w  timeronPhaseCounterPackedBcdValue(a5), d0
    bne.opt  TimeronPhaseCounter_BeginCountdownPhase
    addq.w  #0x4, timeronPhaseCounterDisplayPhase(a5)
    bra.opt  TimeronPhaseCounter_DrawCounter
TimeronPhaseCounter_BeginCountdownPhase:
    addq.w  #0x8, timeronPhaseCounterDisplayPhase(a5)
    bra.opt  TimeronPhaseCounter_DrawCounter
TimeronPhaseCounter_CountUpPhase:
    subq.w  #0x1, timeronPhaseCounterStepTimer(a5)
    bpl.opt  TimeronPhaseCounter_DrawCounter
    move.w  #0x31, timeronPhaseCounterStepTimer(a5)
    move.w  timeronPhaseCounterPackedBcdValue(a5), d0
    moveq  #1, d1
    andi.b  #0xef, ccr
    abcd  d1, d0
    move.w  d0, timeronPhaseCounterPackedBcdValue(a5)
    cmpi.w  #0x10, d0
    beq.opt  TimeronPhaseCounter_RestartCountCyclePhase
    bra.opt  TimeronPhaseCounter_DrawCounter
TimeronPhaseCounter_CountDownPhase:
    subq.w  #0x1, timeronPhaseCounterStepTimer(a5)
    bpl.opt  TimeronPhaseCounter_DrawCounter
    move.w  #0x31, timeronPhaseCounterStepTimer(a5)
    move.w  timeronPhaseCounterPackedBcdValue(a5), d0
    moveq  #1, d1
    andi.b  #0xef, ccr
    sbcd  d1, d0
    move.w  d0, timeronPhaseCounterPackedBcdValue(a5)
    bne.opt  TimeronPhaseCounter_DrawCounter
TimeronPhaseCounter_RestartCountCyclePhase:
    move.w  #TimeronPhaseCounter_Phase_HoldBeforeStepPhase, timeronPhaseCounterDisplayPhase(a5)
    move.w  #0x40, timeronPhaseCounterHoldTimer(a5)
TimeronPhaseCounter_DrawCounter:
    lea.l  BannerSingleEntryY.w, a0
    move.w  timeronPhaseCounterDisplayX(a5), BannerSingleEntryX.w
    move.w  timeronPhaseCounterDisplayY(a5), BannerSingleEntryY.w
    move.w  #SingleSprite_Size16x16, BannerSingleEntrySizeAndLink.w
    move.w  #0xffff, BannerSingleEntryEnd.w
    move.w  timeronPhaseCounterPackedBcdValue(a5), d1
    asr.w  #0x4, d1
    bsr.w  BannerCounter_AppendHexDigit
    addi.w  #0x12, BannerSingleEntryX.w
    move.w  timeronPhaseCounterPackedBcdValue(a5), d1
    bra.w  BannerCounter_AppendHexDigit
BannerMessageController_LabelAt114A0Begin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x80, BannerTimer.w
    move.w  #0x114, BannerGlyphX.w
    move.w  #0xa0, BannerGlyphY.w
    bra.opt  BannerMessageController_DrawConfiguredLabel
BannerMessageController_LabelAt188E8Begin:
    addq.w  #BannerMode_HoldThenClear, BannerMode.w
    move.w  #0x80, BannerTimer.w
    move.w  #0x188, BannerGlyphX.w
    move.w  #0xe8, BannerGlyphY.w
BannerMessageController_DrawConfiguredLabel:
    tst.b  RuntimeControlFlags.w
    bmi.opt  BannerMessageController_DrawConfiguredLabel_DrawActiveLabel
    subq.w  #0x1, BannerTimer.w
    bpl.opt  BannerMessageController_DrawConfiguredLabel_DrawActiveLabel
    move.w  #BannerMode_Idle, BannerMode.w
    rts
BannerMessageController_DrawConfiguredLabel_DrawActiveLabel:
    btst  #0x4, BannerTimer+1.w
    bne.w  BannerMessageController_DrawConfiguredLabel_Return
    move.w  BannerTimer.w, d0
    andi.w  #0xf, d0
    bne.opt  BannerMessageController_DrawConfiguredLabel_SelectLabelLayout
    move.b  #0xc7, d0
    jsr  SoundCommandQueue_Enqueue.l
BannerMessageController_DrawConfiguredLabel_SelectLabelLayout:
    lea.l  BannerSingleEntryY.w, a0
    move.w  #0xffff, BannerSingleEntryEnd.w
    cmpi.w  #BannerMode_LabelAt114A0Draw, BannerMode.w
    beq.opt  BannerMessageController_DrawConfiguredLabel_DrawAlternateLayout
    move.w  BannerGlyphX.w, BannerSingleEntryX.w
    move.w  BannerGlyphY.w, BannerSingleEntryY.w
    move.w  #SingleSprite_Size24x8, BannerSingleEntrySizeAndLink.w
    move.w  #0x86ae, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    addq.w  #0x8, BannerSingleEntryY.w
    move.w  #0x96ae, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    addq.w  #0x8, BannerSingleEntryY.w
    move.w  #0x86ab, BannerSingleEntryTile.w
    jmp  SpriteRenderer_AppendRawEntries.l
BannerMessageController_DrawConfiguredLabel_DrawAlternateLayout:
    move.w  BannerGlyphX.w, BannerSingleEntryX.w
    move.w  BannerGlyphY.w, d0
    addi.w  #0x10, d0
    move.w  d0, BannerSingleEntryY.w
    move.w  #SingleSprite_Size24x8, BannerSingleEntrySizeAndLink.w
    move.w  #0x86ab, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    subq.w  #0x8, BannerSingleEntryY.w
    move.w  #SingleSprite_Size8x8, BannerSingleEntrySizeAndLink.w
    move.w  #0x86b3, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    addi.w  #0x10, BannerSingleEntryX.w
    move.w  #0x8eb3, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  BannerGlyphX.w, d0
    addq.w  #0x8, d0
    move.w  BannerGlyphY.w, d1
    addi.w  #0x18, d1
    move.w  d0, BannerSingleEntryX.w
    move.w  d1, BannerSingleEntryY.w
    move.w  #0x86b4, BannerSingleEntryTile.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  BannerGlyphY.w, BannerSingleEntryY.w
    move.w  #SingleSprite_Size8x16, BannerSingleEntrySizeAndLink.w
    move.w  #0x86b1, BannerSingleEntryTile.w
    jmp  SpriteRenderer_AppendRawEntries.l
BannerMessageController_DrawConfiguredLabel_Return:
    rts
/*
 * Upload the stage-clear glyph set and append its radial sprite pieces. The
 * stage-selection value $18 adds the mirrored extension used by that variant.
 */
BannerStageClear_DrawRadialMessage:
    movea.l  #BannerGlyphs_StageClearFinish, a3
    bsr.w  Banner_QueueGlyphTransferList
    lea.l  BannerSingleEntryY.w, a0
    move.w  #SingleSprite_Size16x16, BannerSingleEntrySizeAndLink.w
    move.w  #0xffff, BannerSingleEntryEnd.w
    move.w  #0x8020, BannerSingleEntryTile.w
    move.w  #0xfffb, BannerStageClearPieceMultiplier.w
    bsr.w  BannerStageClear_AppendRadialPiece
    move.w  #0x8024, BannerSingleEntryTile.w
    move.w  #0xfffc, BannerStageClearPieceMultiplier.w
    bsr.w  BannerStageClear_AppendRadialPiece
    move.w  #0x8028, BannerSingleEntryTile.w
    move.w  #0xfffd, BannerStageClearPieceMultiplier.w
    bsr.w  BannerStageClear_AppendRadialPiece
    move.w  #0x802c, BannerSingleEntryTile.w
    move.w  #0xfffe, BannerStageClearPieceMultiplier.w
    bsr.w  BannerStageClear_AppendRadialPiece
    move.w  #0x8030, BannerSingleEntryTile.w
    move.w  #0xffff, BannerStageClearPieceMultiplier.w
    bsr.w  BannerStageClear_AppendRadialPiece
    move.w  #0x8034, BannerSingleEntryTile.w
    move.w  #0x1, BannerStageClearPieceMultiplier.w
    bsr.w  BannerStageClear_AppendRadialPiece
    move.w  #0x8038, BannerSingleEntryTile.w
    move.w  #0x2, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendRadialPiece
    move.w  #0x8030, BannerSingleEntryTile.w
    move.w  #0x3, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendRadialPiece
    move.w  #0x8028, BannerSingleEntryTile.w
    move.w  #0x4, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendRadialPiece
    move.w  #0x803c, BannerSingleEntryTile.w
    move.w  #0x5, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendRadialPiece
    cmpi.w  #0x18, StageSelectionOffset.w
    bne.opt  BannerStageClear_DrawRadialMessageReturn
    move.w  #0x8040, BannerSingleEntryTile.w
    move.w  #0xfffe, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendMirroredRadialPiece
    move.w  #0x8044, BannerSingleEntryTile.w
    move.w  #0xffff, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendMirroredRadialPiece
    move.w  #0x8048, BannerSingleEntryTile.w
    move.w  #0x0, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendMirroredRadialPiece
    move.w  #0x8028, BannerSingleEntryTile.w
    move.w  #0x1, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendMirroredRadialPiece
    move.w  #0x8038, BannerSingleEntryTile.w
    move.w  #0x2, BannerStageClearPieceMultiplier.w
    bsr.opt  BannerStageClear_AppendMirroredRadialPiece
BannerStageClear_DrawRadialMessageReturn:
    rts
/*
 * Convert the current stage-clear angle, radius, and signed piece multiplier
 * into a SAT position around X=$0120/Y=$00E8, then append the entry.
 */
BannerStageClear_AppendRadialPiece:
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  BannerStageClearAngle.w, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    move.w  BannerStageClearRadius.w, d0
    muls.w  BannerStageClearPieceMultiplier.w, d0
    muls.w  d0, d1
    muls.w  d0, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    addi.w  #0xe8, d1
    addi.w  #0x120, d2
    move.w  d2, BannerSingleEntryX.w
    move.w  d1, BannerSingleEntryY.w
    jmp  SpriteRenderer_AppendRawEntries.l
/*
 * Mirrored radial-piece variant using the negated angle and Y origin $00D0.
 */
BannerStageClear_AppendMirroredRadialPiece:
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  BannerStageClearAngle.w, d0
    neg.w  d0
    andi.w  #TrigWave_OffsetMask, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    move.w  BannerStageClearRadius.w, d0
    muls.w  BannerStageClearPieceMultiplier.w, d0
    muls.w  d0, d1
    muls.w  d0, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    addi.w  #0xd0, d1
    addi.w  #0x120, d2
    move.w  d2, BannerSingleEntryX.w
    move.w  d1, BannerSingleEntryY.w
    jmp  SpriteRenderer_AppendRawEntries.l
Banner_DrawWarningLabel:
    movea.l  #BannerGlyphs_Warning, a3
    bsr.w  Banner_QueueGlyphTransferList
    lea.l  BannerSingleEntryY.w, a0
    move.w  #0xd8, BannerSingleEntryX.w
    move.w  #0xe8, BannerSingleEntryY.w
    move.w  #SingleSprite_Size16x16, BannerSingleEntrySizeAndLink.w
    move.w  #0x8020, BannerSingleEntryTile.w
    move.w  #0xffff, BannerSingleEntryEnd.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8024, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8028, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x802c, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8030, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x802c, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8034, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    rts
/* Resource-backed six-piece label; no direct or mode-table caller is known. */
Banner_DrawGoalInLabel_Unreferenced:
    movea.l  #BannerGlyphs_GoalIn, a3
    bsr.w  Banner_QueueGlyphTransferList
    lea.l  BannerSingleEntryY.w, a0
    move.w  #0xe0, BannerSingleEntryX.w
    move.w  #0xd4, BannerSingleEntryY.w
    move.w  #SingleSprite_Size16x16, BannerSingleEntrySizeAndLink.w
    move.w  #0x8020, BannerSingleEntryTile.w
    move.w  #0xffff, BannerSingleEntryEnd.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8024, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8028, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x802c, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8030, BannerSingleEntryTile.w
    addi.w  #0x20, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    move.w  #0x8034, BannerSingleEntryTile.w
    addi.w  #0x14, BannerSingleEntryX.w
    jsr  SpriteRenderer_AppendRawEntries.l
    rts
/*
 * Queue every length-prefixed transfer referenced by the longword list at A3.
 * The list ends with $FFFFFFFF; publish the updated DMA queue cursor afterward.
 * Destination starts at VRAM $0400, advances by each prefixed byte length.
 * Entries occupy 16 descending queue bytes; neither list nor queue is bounded.
 */
Banner_QueueGlyphTransferList:
    movea.w  VdpDmaQueue_Cursor.w, a0
    move.w  #0x400, d0
Banner_QueueGlyphTransferListLoop:
    movea.l  (a3)+, a1
    cmpa.l  #0xffffffff, a1
    beq.opt  Banner_QueueGlyphTransferListDone
    movem.l  a3, -(a7)
    jsr  VdpDmaQueue_AppendLengthPrefixedTransfer.l
    movem.l  (a7)+, a3
    bra.opt  Banner_QueueGlyphTransferListLoop
Banner_QueueGlyphTransferListDone:
    move.w  a0, VdpDmaQueue_Cursor.w
    rts
