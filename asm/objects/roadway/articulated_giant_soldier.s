/* MODULE OWNERSHIP */
/* @module stage5_articulated_giant_soldier $052FFE $0535F2 */
/* @region m68k_code stage5_articulated_giant_soldier_update $052FFE $05309C */
/* @region pointer_table stage5_articulated_giant_soldier_lifecycle_phase_table $05309C $0530CC */
/* @region m68k_code stage5_articulated_giant_soldier_initialization $0530CC $053142 */
/* @region structured_data stage5_articulated_giant_soldier_configuration_by_encounter_variant $053142 $053152 */
/* @region m68k_code stage5_articulated_giant_soldier_body_build $053152 $0531B8 */
/* @region structured_data stage5_articulated_giant_soldier_bounds_by_side $0531B8 $0531C8 */
/* @region m68k_code stage5_articulated_giant_soldier_motion_lifecycle $0531C8 $053400 */
/* @region structured_data stage5_articulated_giant_soldier_offsets_and_mappings $053400 $053422 */
/* @region m68k_code stage5_articulated_giant_soldier_priority_stamping $053422 $05343C */
/* @region structured_data stage5_articulated_giant_soldier_priority_bytes $05343C $053448 */
/* @region m68k_code stage5_articulated_giant_soldier_placement_and_teardown $053448 $0535B2 */
/* @region structured_data stage5_articulated_giant_soldier_mapping_by_angle $0535B2 $0535F2 */
/* @external AwardScore $0035D6 */
/* @external FindFreeRecord_D400 $055FC0 */
/* @external MotionWave_Begin $0296DA */
/* @external MotionWave_BuildNextChunk $0296F6 */
/* @external MoveRecordsWithLeader $043906 */
/* @external Stage5ArticulatedGiantSoldier_LeaderFrame $0E2CA2 */
/* @external PackedSpriteAnimation_PackedBankA_65 $0E0086 */
/* @external PackedSpriteAnimation_PackedBankA_45 $0DF344 */
/* @external PackedSpriteAnimation_PackedBankA_62 $0DFF4E */
/* @external SoundCommandQueue_Enqueue $003196 */
/* END MODULE OWNERSHIP */
/*
 * Stage 5's late placement cycle constructs the $0404 leader and $0400 body
 * records; $0408 activation markers enable one of four encounter variants.
 * The leader builds a motion-wave lookup and the articulated chain, then
 * recycles or tears down the fixed records after defeat. Its variant-specific
 * vitality, wave amplitudes, mappings, and collision fields stay local here.
 */

    .section .rom.stage5_articulated_giant_soldier,"ax",@progbits

    .global Stage5ArticulatedGiantSoldier_Update
    .global Stage5ArticulatedGiantSoldierBodySegment_Update

    .extern AwardScore
    .extern FindFreeRecord_D400
    .extern MotionWave_Begin
    .extern MotionWave_BuildNextChunk
    .extern MoveRecordsWithLeader
    .extern Stage5ArticulatedGiantSoldier_LeaderFrame
    .extern PackedSpriteAnimation_PackedBankA_65
    .extern PackedSpriteAnimation_PackedBankA_45
    .extern PackedSpriteAnimation_PackedBankA_62
    .extern SoundCommandQueue_Enqueue

    .include "../../gnu/shared_routines.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/render_fields.inc"
#include "../../gnu/objects/collision_fields.inc"
    .include "../../gnu/objects/roadway_articulated_giant_soldier.inc"
    .include "../../gnu/objects/formation_translation_fields.inc"
    .include "../../gnu/hardware/vdp.inc"

    .equ Stage5ArticulatedGiantSoldier_EndARecord, Stage5ArticulatedGiantSoldierAnchorRecord+ObjectRecordSize
    .equ GiantSold_FirstMidRec, Stage5ArticulatedGiantSoldierAnchorRecord+2*ObjectRecordSize
    .equ Stage5ArticulatedGiantSoldier_FootARecord, Stage5ArticulatedGiantSoldierAnchorRecord+5*ObjectRecordSize
    .equ Stage5ArticulatedGiantSoldier_FootBRecord, Stage5ArticulatedGiantSoldierAnchorRecord+9*ObjectRecordSize
    .equ Stage5ArticulatedGiantSoldier_EndBRecord, Stage5ArticulatedGiantSoldierAnchorRecord+10*ObjectRecordSize
    .equ Stage5ArticulatedGiantSoldier_WaveXSamples, -0x6C00 /* encounter scratch $FFFF9400 */
    .equ Stage5ArticulatedGiantSoldier_WaveYSamples, Stage5ArticulatedGiantSoldier_WaveXSamples+0x80

    .equ Stage5ArticulatedGiantSoldier_LifecyclePhase, recState
    .equ GiantSold_FormAnchor, FormationTranslation_AnchorRecord
    .equ GiantSold_PlantPause, 0x52
    .equ Stage5ArticulatedGiantSoldier_AngleA, 0x54
    .equ Stage5ArticulatedGiantSoldier_AngleB, 0x56
    .equ Stage5ArticulatedGiantSoldier_AngleC, 0x58
    .equ Stage5ArticulatedGiantSoldier_AngleD, 0x5A
    .equ Stage5ArticulatedGiantSoldier_SegmentOffsetX, FormationTranslation_OffsetX
    .equ Stage5ArticulatedGiantSoldier_SegmentOffsetY, FormationTranslation_OffsetY
    .equ GiantSold_Phase_FootA, 0x08
    .equ GiantSold_Phase_Defeat, 0x28
    .equ Stage5ArticulatedGiantSoldier_PhaseStep, 0x04
    .equ GiantSoldAnim_EndA, PackedSpriteAnimation_PackedBankA_65
    .equ GiantSoldAnim_EndB, PackedSpriteAnimation_PackedBankA_45
    .equ GiantSoldAnim_Launch, PackedSpriteAnimation_PackedBankA_62
    /* ActivationFlags bit 0 suppresses ordinary defeat transition; 0x1FF wraps 9-bit joint angles. */
    .equ GiantSold_SkipDefeatBit, 0
    .equ GiantSold_ActFlags_None, 0x00
    .equ GiantSold_AngleMask, 0x1FF

/* @input A5.l fixed DB80 leader, eleven reserved records; active phase $00..$2C step 4
 * @input variant command byte +$07; phase $04 owns the shared motion-wave builder
 * @trash D0-D7 A0 A1 A2 A3 A4 A6
 * @preserve A5
 * @effect chain poses/contact, 9400..967F wave and builder controls, score, shake/sound
 * @effect nonfinal recycle; final retirement of chain and two placement reservations
 * @note constructor retains phase/motion/fractions; bit 0 defeat suppression unrooted
 * @note no RNG, VDP/DMA or stage-clear request; CCR internal, SP balanced
 */
Stage5ArticulatedGiantSoldier_Update:
    btst  #Stage5ArticulatedGiantSoldier_ActiveBit, Stage5ArticulatedGiantSoldier_ActivationFlags(a5)
    beq.w  Stage5ArticulatedGiantSoldierBodySegment_Update
    tst.w  Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    beq.opt  Stage5ArticulatedGiantSoldier_DispatchLifecyclePhase
    cmpi.w  #0x40, recScreenX(a5)
    bmi.w  Stage5ArticulatedGiantSoldier_RecycleOrFinish
    btst  #Stage5ArticulatedGiantSoldier_BodyBuiltBit, Stage5ArticulatedGiantSoldier_ActivationFlags(a5)
    .if GH_OPTIMIZE
    beq.s  Stage5ArticulatedGiantSoldier_BothFeetInactive
    .else
    beq.w  Stage5ArticulatedGiantSoldier_FootAContactInactive
    .endif
    cmpi.w  #0x10c, (Stage5ArticulatedGiantSoldier_FootARecord+recScreenY).w
    bmi.opt  Stage5ArticulatedGiantSoldier_FootAContactInactive
    move.b  #0x50, (Stage5ArticulatedGiantSoldier_FootARecord+recCollisionMembership).w
    bra.opt  Stage5ArticulatedGiantSoldier_CheckFootBContact
Stage5ArticulatedGiantSoldier_FootAContactInactive:
    .if GH_OPTIMIZE
    clr.b  (Stage5ArticulatedGiantSoldier_FootARecord+recCollisionMembership).w
    .else
    move.b  #0x0, (Stage5ArticulatedGiantSoldier_FootARecord+recCollisionMembership).w
    .endif
Stage5ArticulatedGiantSoldier_CheckFootBContact:
    .if GH_OPTIMIZE == 0
    btst  #Stage5ArticulatedGiantSoldier_BodyBuiltBit, Stage5ArticulatedGiantSoldier_ActivationFlags(a5)
    beq.w  Stage5ArticulatedGiantSoldier_FootBContactInactive
    .endif
    cmpi.w  #0x10c, (Stage5ArticulatedGiantSoldier_FootBRecord+recScreenY).w
    bmi.opt  Stage5ArticulatedGiantSoldier_FootBContactInactive
    move.b  #0x50, (Stage5ArticulatedGiantSoldier_FootBRecord+recCollisionMembership).w
    .if GH_OPTIMIZE
    bra.s  Stage5ArticulatedGiantSoldier_CheckDefeatAfterFootContacts
Stage5ArticulatedGiantSoldier_BothFeetInactive:
    clr.b  (Stage5ArticulatedGiantSoldier_FootARecord+recCollisionMembership).w
    .else
    bra.w  Stage5ArticulatedGiantSoldier_CheckDefeatAfterFootContacts
    .endif
Stage5ArticulatedGiantSoldier_FootBContactInactive:
    .if GH_OPTIMIZE
    clr.b  (Stage5ArticulatedGiantSoldier_FootBRecord+recCollisionMembership).w
    .else
    move.b  #0x0, (Stage5ArticulatedGiantSoldier_FootBRecord+recCollisionMembership).w
    .endif
Stage5ArticulatedGiantSoldier_CheckDefeatAfterFootContacts:
    tst.w  recVitality(a5)
    bpl.opt  Stage5ArticulatedGiantSoldier_DispatchLifecyclePhase
    /* Bit 0 suppresses the ordinary defeat transition.  Its writer has not
     * yet been identified, so keep the bit number evidence-bounded. */
    btst  #GiantSold_SkipDefeatBit, Stage5ArticulatedGiantSoldier_ActivationFlags(a5)
    bne.opt  Stage5ArticulatedGiantSoldier_DispatchLifecyclePhase
    move.w  #GiantSold_Phase_Defeat, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    move.l  #0x6502, d0 /* 6,502 pts (BCD) */
    jsr  AwardScore.l
    move.w  #0x0, recVitality(a5)
    move.b  #CollisionMembership_None, recCollisionMembership(a5)
Stage5ArticulatedGiantSoldier_DispatchLifecyclePhase:
    movea.w  Stage5ArticulatedGiantSoldier_LifecyclePhase(a5), a0
    movea.l  Stage5ArticulatedGiantSoldier_LifecyclePhaseTable(pc, a0.w), a0
    jmp  (a0)

Stage5ArticulatedGiantSoldier_LifecyclePhaseTable:
    .4byte  Stage5ArticulatedGiantSoldier_InitializeEncounter /* phase $00 */
    .4byte  Stage5ArticulatedGiantSoldier_BuildBodySegments /* phase $04 */
    .4byte  Stage5ArticulatedGiantSoldier_PlantFootA /* phase $08 */
    .4byte  Stage5ArticulatedGiantSoldier_AdvanceAnglesPhaseA /* phase $0C */
    .4byte  Stage5ArticulatedGiantSoldier_AdvanceAnglesPhaseB /* phase $10 */
    .4byte  Stage5ArticulatedGiantSoldier_WaitForAnglePhase /* phase $14 */
    .4byte  Stage5ArticulatedGiantSoldier_PlantFootB /* phase $18 */
    .4byte  Stage5ArticulatedGiantSoldier_ReverseAnglesPhaseA /* phase $1C */
    .4byte  Stage5ArticulatedGiantSoldier_ReverseAnglesPhaseB /* phase $20 */
    .4byte  Stage5ArticulatedGiantSoldier_WaitForReturnPhase /* phase $24 */
    .4byte  Stage5ArticulatedGiantSoldier_LaunchBody /* phase $28 */
    .4byte  Stage5ArticulatedGiantSoldier_DescendAndSpawnDebris /* phase $2C */

Stage5ArticulatedGiantSoldier_InitializeEncounter:
/* The activation trigger leaves its command in +$07.  Seed this encounter's
 * vitality and motion-wave amplitude from bits 1-2, then let MotionWave_Begin own
 * the $FFFF9400 lookup used by the articulated-body placement pass. */
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    move.w  a5, GiantSold_FormAnchor(a5)
    move.w  #0x200, recScreenX(a5)
    move.w  #0xf0, recScreenY(a5)
    moveq  #0, d0
    move.l  d0, Stage5ArticulatedGiantSoldier_AngleA(a5)
    move.l  d0, Stage5ArticulatedGiantSoldier_AngleC(a5)
    .if GH_OPTIMIZE
    /* Constant leader/EndA/EndB offsets initialized once per encounter. */
    move.l  d0, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a5)
    move.l  d0, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a5)
    move.l  #-0x200000, (Stage5ArticulatedGiantSoldier_EndARecord+Stage5ArticulatedGiantSoldier_SegmentOffsetX).w
    move.l  #-0x180000, (Stage5ArticulatedGiantSoldier_EndARecord+Stage5ArticulatedGiantSoldier_SegmentOffsetY).w
    move.l  d0, (Stage5ArticulatedGiantSoldier_EndBRecord+Stage5ArticulatedGiantSoldier_SegmentOffsetX).w
    move.l  #-0x180000, (Stage5ArticulatedGiantSoldier_EndBRecord+Stage5ArticulatedGiantSoldier_SegmentOffsetY).w
    .endif
    move.w  #RecControl_RenderPacked, recRenderState(a5)
    move.w  #0x001|VDP_TileHFlip, recTileAttributes(a5)
    move.l  #Stage5ArticulatedGiantSoldier_LeaderFrame, recMappingFrame(a5)
    move.b  #SolidFace_AllFacesFullResponse, recSolidSideMask(a5)
    move.l  #RecBounds(-16, 8, -32, 40), recSecondaryBoundsLocalTop(a5)
    move.l  #RecBounds(-24, 2, -32, 40), recPrimaryBoundsLocalTop(a5)
    movea.l  #Stage5ArticulatedGiantSoldier_VitalityByEncounterVariant, a0
    move.b  Stage5ArticulatedGiantSoldier_ActivationFlags(a5), d0
    andi.w  #Stage5ArticulatedGiantSoldier_EncounterVariantMask, d0
    move.w  d0, Stage5ArticulatedGiantSoldier_EncounterVariant(a5)
    move.w  (a0, d0.w), recVitality(a5)
    movea.l  #Stage5ArticulatedGiantSoldier_WaveAmplitudeByEncounterVariant, a0
    move.w  (a0, d0.w), d1
    move.w  #Stage5ArticulatedGiantSoldier_WaveXSamples, d0
    jmp  MotionWave_Begin.l
/* @note passive $0400 body/reservation, or inactive $0404 leader; no inputs read
 * @preserve D0-D7 A0-A6
 * @note no record, queue or hardware writes; CCR retained, SP balanced
 */
Stage5ArticulatedGiantSoldierBodySegment_Update:
    rts

/*
 * Two adjacent four-WORD rows, both indexed by the encounter variant
 * copied from activation bits 1-2.  The first initializes vitality; the second
 * supplies the motion-wave amplitude passed to MotionWave_Begin (no VDP output).
 */
Stage5ArticulatedGiantSoldier_VitalityByEncounterVariant:
    .2byte  0x004C,0x0056,0x0045,0x0050
Stage5ArticulatedGiantSoldier_WaveAmplitudeByEncounterVariant:
    .2byte  0x0008,0x000C,0x0014,0x0014

Stage5ArticulatedGiantSoldier_BuildBodySegments:
/* Eight builder calls complete the geometry wave, not a resource transfer.
 * Stamp eight middle records (including two foot contacts) and two animated
 * ends. Existing selectors, coordinates/fractions and private fields survive. */
    jsr  MotionWave_BuildNextChunk.l
    bmi.opt  Stage5ArticulatedGiantSoldier_WaitForMotionWave
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    move.b  #(1<<CollisionList2Bit|1<<CollisionList5Bit), recCollisionMembership(a5)
    bset  #Stage5ArticulatedGiantSoldier_BodyBuiltBit, Stage5ArticulatedGiantSoldier_ActivationFlags(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_BuildEightSegments
    bsr.w  Stage5ArticulatedGiantSoldier_LoadEndAnimations
    bsr.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_WaitForMotionWave:
    rts
Stage5ArticulatedGiantSoldier_PlantFootA:
    move.w  #Stage5ArticulatedGiantSoldier_FootARecord, GiantSold_FormAnchor(a5)
    move.w  #0x13c, (Stage5ArticulatedGiantSoldier_FootARecord+recScreenY).w
    movea.l  #Stage5ArticulatedGiantSoldier_LeftPlantAngles, a0
    bra.opt  Stage5ArticulatedGiantSoldier_InstallPlantAnglesAndPlace
Stage5ArticulatedGiantSoldier_PlantFootB:
    move.w  #Stage5ArticulatedGiantSoldier_FootBRecord, GiantSold_FormAnchor(a5)
    move.w  #0x13c, (Stage5ArticulatedGiantSoldier_FootBRecord+recScreenY).w
    movea.l  #Stage5ArticulatedGiantSoldier_RightPlantAngles, a0
Stage5ArticulatedGiantSoldier_InstallPlantAnglesAndPlace:
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    movea.w  a5, a1
    adda.w  #Stage5ArticulatedGiantSoldier_AngleA, a1
    move.w  (a0)+, (a1)+
    move.w  (a0)+, (a1)+
    move.w  (a0)+, (a1)+
    move.w  (a0)+, (a1)+
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles

/* Four angle WORDs per planted foot; adjacent rows, copied to +$54..+$5A. */
Stage5ArticulatedGiantSoldier_LeftPlantAngles:
    .2byte  0x01C0,0x01E0,0x0020,0x0040
Stage5ArticulatedGiantSoldier_RightPlantAngles:
    .2byte  0x0020,0x0040,0x01C0,0x01E0

Stage5ArticulatedGiantSoldier_AdvanceAnglesPhaseA:
    addq.w  #0x2, Stage5ArticulatedGiantSoldier_AngleA(a5)
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleB(a5)
    subq.w  #0x4, Stage5ArticulatedGiantSoldier_AngleC(a5)
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleD(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_WrapFourAngles
    tst.w  Stage5ArticulatedGiantSoldier_AngleA(a5)
    bne.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_AdvanceAnglesPhaseB:
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleA(a5)
    addq.w  #0x2, Stage5ArticulatedGiantSoldier_AngleB(a5)
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleC(a5)
    subq.w  #0x4, Stage5ArticulatedGiantSoldier_AngleD(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_WrapFourAngles
    cmpi.w  #0x20, Stage5ArticulatedGiantSoldier_AngleA(a5)
    bne.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_EnterReturnPauseAfterAngles:
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    move.w  #0x10, ScreenShakeXCountdown.w
    move.w  #0x7, GiantSold_PlantPause(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    move.b  #0xd0, d0
    jmp  SoundCommandQueue_Enqueue.l
Stage5ArticulatedGiantSoldier_WaitForAnglePhase:
    subq.w  #0x1, GiantSold_PlantPause(a5)
    bpl.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_ReverseAnglesPhaseA:
    subq.w  #0x4, Stage5ArticulatedGiantSoldier_AngleA(a5)
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleB(a5)
    addq.w  #0x2, Stage5ArticulatedGiantSoldier_AngleC(a5)
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleD(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_WrapFourAngles
    tst.w  Stage5ArticulatedGiantSoldier_AngleC(a5)
    bne.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_ReverseAnglesPhaseB:
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleA(a5)
    subq.w  #0x4, Stage5ArticulatedGiantSoldier_AngleB(a5)
    addq.w  #0x1, Stage5ArticulatedGiantSoldier_AngleC(a5)
    addq.w  #0x2, Stage5ArticulatedGiantSoldier_AngleD(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_WrapFourAngles
    cmpi.w  #0x20, Stage5ArticulatedGiantSoldier_AngleC(a5)
    bne.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    bra.opt  Stage5ArticulatedGiantSoldier_EnterReturnPauseAfterAngles
Stage5ArticulatedGiantSoldier_WaitForReturnPhase:
    subq.w  #0x1, GiantSold_PlantPause(a5)
    bpl.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    move.w  #GiantSold_Phase_FootA, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_LaunchBody:
    addq.w  #Stage5ArticulatedGiantSoldier_PhaseStep, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    move.w  a5, GiantSold_FormAnchor(a5)
    move.w  #RecControl_RenderMovingPacked|RecControl_CameraLinked, recRenderState(a5)
    move.l  #-0x44000, recMotionY(a5)
    move.l  #0x22000, recMotionX(a5)
    move.w  #0x1a0, Stage5ArticulatedGiantSoldier_AngleA(a5)
    move.w  #0x1d0, Stage5ArticulatedGiantSoldier_AngleB(a5)
    move.w  #0x160, Stage5ArticulatedGiantSoldier_AngleC(a5)
    move.w  #0x1a0, Stage5ArticulatedGiantSoldier_AngleD(a5)
    move.l  #GiantSoldAnim_Launch, (Stage5ArticulatedGiantSoldier_EndARecord+recMappingFrame).w
    move.l  #GiantSoldAnim_Launch, (Stage5ArticulatedGiantSoldier_EndBRecord+recMappingFrame).w
    move.w  #0x0, (Stage5ArticulatedGiantSoldier_EndARecord+recWordMappingTimer).w
    move.w  #0x0, (Stage5ArticulatedGiantSoldier_EndBRecord+recWordMappingTimer).w
    bsr.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
    move.b  #0xef, d0
    jmp  SoundCommandQueue_Enqueue.l
Stage5ArticulatedGiantSoldier_DescendAndSpawnDebris:
    subq.w  #0x2, Stage5ArticulatedGiantSoldier_AngleA(a5)
    addq.w  #0x3, Stage5ArticulatedGiantSoldier_AngleB(a5)
    subq.w  #0x4, Stage5ArticulatedGiantSoldier_AngleC(a5)
    addq.w  #0x3, Stage5ArticulatedGiantSoldier_AngleD(a5)
    bsr.opt  Stage5ArticulatedGiantSoldier_WrapFourAngles
    addi.l  #0x5000, recMotionY(a5)
    cmpi.w  #0x14c, recScreenY(a5)
    bpl.opt  Stage5ArticulatedGiantSoldier_EmitLandingDebris
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_EmitLandingDebris:
    /* One attempt, then recycle even when allocation fails. Selector and
     * integer X/Y alone are written; phase/render/fractions are inherited. */
    move.w  #0x10, ScreenShakeXCountdown.w
    jsr  FindFreeRecord_D400.l
    bne.opt  Stage5ArticulatedGiantSoldier_RecycleOrFinish
    move.w  #ObjectSelector_SevenChildBurstSetup, recType(a0)
    move.w  recScreenX(a5), recScreenX(a0)
    subi.w  #0x10, recScreenX(a0)
    move.w  #0x154, recScreenY(a0)
Stage5ArticulatedGiantSoldier_RecycleOrFinish:
    cmpi.w  #Stage5ArticulatedGiantSoldier_FinalEncounterVariant, Stage5ArticulatedGiantSoldier_EncounterVariant(a5)
    beq.w  Stage5ArticulatedGiantSoldier_TeardownFinalChain
    moveq  #0, d0
    move.w  d0, Stage5ArticulatedGiantSoldier_LifecyclePhase(a5)
    move.b  #GiantSold_ActFlags_None, Stage5ArticulatedGiantSoldier_ActivationFlags(a5)
    move.w  #0x300, recScreenX(a5)
    move.l  d0, recMotionX(a5)
    move.l  d0, recMotionY(a5)
    move.w  d0, recVitality(a5)
    move.b  d0, recCollisionMembership(a5)
    bsr.w  Stage5ArticulatedGiantSoldier_HideRecordChain
    bra.w  Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles
Stage5ArticulatedGiantSoldier_WrapFourAngles:
    andi.w  #GiantSold_AngleMask, Stage5ArticulatedGiantSoldier_AngleA(a5)
    andi.w  #GiantSold_AngleMask, Stage5ArticulatedGiantSoldier_AngleB(a5)
    andi.w  #GiantSold_AngleMask, Stage5ArticulatedGiantSoldier_AngleC(a5)
    andi.w  #GiantSold_AngleMask, Stage5ArticulatedGiantSoldier_AngleD(a5)
    rts
Stage5ArticulatedGiantSoldier_LoadEndAnimations:
    movea.w  #Stage5ArticulatedGiantSoldier_EndARecord, a0
    move.l  #GiantSoldAnim_EndA, recMappingFrame(a0)
    bsr.opt  Stage5ArticulatedGiantSoldier_StampAnimatedEnd
    movea.w  #Stage5ArticulatedGiantSoldier_EndBRecord, a0
    move.l  #GiantSoldAnim_EndB, recMappingFrame(a0)
Stage5ArticulatedGiantSoldier_StampAnimatedEnd:
    move.w  #RecControl_RenderPacked|RecControl_TimedMapping, recRenderState(a0)
    move.w  #0x300|VDP_TileHFlip, recTileAttributes(a0)
    move.w  #0x0, recWordMappingTimer(a0)
    rts
Stage5ArticulatedGiantSoldier_BuildEightSegments:
    movea.w  #GiantSold_FirstMidRec, a0
    movea.l  #Stage5ArticulatedGiantSoldier_InitialPoseOffsets, a2
    moveq  #0, d1
    move.w  #Stage5ArticulatedGiantSoldier_ArticulatedMiddleSegmentCount-1, d7
Stage5ArticulatedGiantSoldier_BuildSegmentRecordLoop:
    moveq  #0, d2
    move.w  (a2, d1.w), d2
    addq.w  #0x2, d1
    movea.l  d2, a1
    adda.l  #Stage5ArticulatedGiantSoldier_InitialPoses, a1
    move.w  #RecControl_RenderEnabled|RecControl_CameraLinked, recRenderState(a0)
    move.w  (a1)+, recTileAttributes(a0)
    move.w  (a1)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a1)+, recSingleSpriteOffsets(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, Stage5ArticulatedGiantSoldier_BuildSegmentRecordLoop
    bsr.w  Stage5ArticulatedGiantSoldier_InitFootContacts
    bra.opt  Stage5ArticulatedGiantSoldier_StampSegmentPriorities

/*
 * Eight word offsets into Stage5ArticulatedGiantSoldier_InitialPoses, read as
 * `move.w (a2,d1.w),d2` and then used as a longword displacement - so
 * each middle record picks one of three six-byte single-sprite poses:
 * tile attributes, size/link, packed signed X/Y offsets.
 */
Stage5ArticulatedGiantSoldier_InitialPoseOffsets:
    .2byte  0x0000,0x0006,0x0000,0x000C,0x0000,0x0006,0x0000,0x000C
Stage5ArticulatedGiantSoldier_InitialPoses:
    .2byte  0x203F,0x0100,0xFCF8
    .2byte  0x2036,0x0A00,0xF4F4
    .2byte  0x26C3,0x0F00,0xECF4

Stage5ArticulatedGiantSoldier_StampSegmentPriorities:
    movea.w  a5, a0
    movea.l  #Stage5ArticulatedGiantSoldier_RenderPriorityBytes, a1
    move.w  #Stage5ArticulatedGiantSoldier_RecordCount-1, d7
Stage5ArticulatedGiantSoldier_StampPriorityLoop:
    move.b  (a1)+, recRenderPriorityBucket(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, Stage5ArticulatedGiantSoldier_StampPriorityLoop
    rts

/*
 * Eleven priority bytes in chain order; the final zero byte is alignment.
 */
Stage5ArticulatedGiantSoldier_RenderPriorityBytes:
    .byte  0x70,0x80,0x88,0x84,0x88,0x84,0x68,0x64,0x68,0x64,0x80,0x00

Stage5ArticulatedGiantSoldier_HideRecordChain:
    movea.w  a5, a0
    move.w  #Stage5ArticulatedGiantSoldier_RecordCount-1, d7
Stage5ArticulatedGiantSoldier_HideRecordChainLoop:
    move.w  #RecControl_Hidden, recRenderState(a0)
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, Stage5ArticulatedGiantSoldier_HideRecordChainLoop
    rts
Stage5ArticulatedGiantSoldier_TeardownFinalChain:
/* Final exit also retires CB00/CB60 reservations, not extra foot contacts.
 * X<$40 takes this exit without requiring descent; selectors clear later. */
    movea.w  a5, a0
    move.w  #Stage5ArticulatedGiantSoldier_RecordCount-1, d7
Stage5ArticulatedGiantSoldier_MarkRecordChainForRemovalLoop:
    move.w  #RecControl_Retire, recRenderState(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, Stage5ArticulatedGiantSoldier_MarkRecordChainForRemovalLoop
    move.w  #0x1000, (Stage5ArticulatedGiantSoldier_ReservedPlacementSlotA+recRenderState).w
    move.w  #0x1000, (Stage5ArticulatedGiantSoldier_ReservedPlacementSlotB+recRenderState).w
    rts
Stage5ArticulatedGiantSoldier_InitFootContacts:
    movea.w  #Stage5ArticulatedGiantSoldier_FootARecord, a0
    bsr.opt  Stage5ArticulatedGiantSoldier_InitFootContact
    movea.w  #Stage5ArticulatedGiantSoldier_FootBRecord, a0
Stage5ArticulatedGiantSoldier_InitFootContact:
    move.b  #CollisionMembership_None, recCollisionMembership(a0)
    move.l  #RecBounds(8, 16, -16, 16), recSecondaryBoundsLocalTop(a0)
    move.w  #0x14, recDamage(a0)
    move.b  #CollisionPolicy_AttackTagMask, recCollisionPolicy(a0)
    rts
Stage5ArticulatedGiantSoldier_PlaceBodyAlongAngles:
    .if GH_OPTIMIZE
    /* MoveRecordsWithLeader reads only the high word of OffsetX/OffsetY.
     * Signed Q8.8 wave samples (|sample| <= $1400, max 4*sample <= $5000 < $7FFF)
     * accumulate in 16-bit Q8.8 without overflow and shift right 8 to exact word
     * offsets for A/2A, 2A+B/2A+2B, C/2C, 2C+D/2C+2D. */
    lea.l  Stage5ArticulatedGiantSoldier_WaveXSamples.w, a3
    lea.l  Stage5ArticulatedGiantSoldier_WaveYSamples.w, a4
    lea.l  Stage5ArticulatedGiantSoldier_JointPoseByAngle(pc), a6
    .else
    /* Signed Q8.8 wave samples become 16.16 offsets by EXT.L/ASL.L #8.
     * Four angle pairs describe A/2A, 2A+B/2A+2B, C/2C, 2C+D/2C+2D.
     * Even indices only; the shared translation preserves position fractions. */
    movea.l  #Stage5ArticulatedGiantSoldier_WaveXSamples, a3
    movea.l  #Stage5ArticulatedGiantSoldier_WaveYSamples, a4
    move.l  #0x0, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a5)
    move.l  #0x0, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a5)
    move.l  #-0x200000, (Stage5ArticulatedGiantSoldier_EndARecord+Stage5ArticulatedGiantSoldier_SegmentOffsetX).w
    move.l  #-0x180000, (Stage5ArticulatedGiantSoldier_EndARecord+Stage5ArticulatedGiantSoldier_SegmentOffsetY).w
    move.l  #0x0, (Stage5ArticulatedGiantSoldier_EndBRecord+Stage5ArticulatedGiantSoldier_SegmentOffsetX).w
    move.l  #-0x180000, (Stage5ArticulatedGiantSoldier_EndBRecord+Stage5ArticulatedGiantSoldier_SegmentOffsetY).w
    .endif
    movea.w  #GiantSold_FirstMidRec, a0
    move.w  Stage5ArticulatedGiantSoldier_AngleA(a5), d2
    bsr.opt  Stage5ArticulatedGiantSoldier_PlaceTwoFromAngle
    move.w  Stage5ArticulatedGiantSoldier_AngleB(a5), d2
    bsr.opt  Stage5ArticulatedGiantSoldier_PlaceTwoSteppingFromAngle
    move.w  Stage5ArticulatedGiantSoldier_AngleC(a5), d2
    bsr.opt  Stage5ArticulatedGiantSoldier_PlaceTwoFromAngle
    move.w  Stage5ArticulatedGiantSoldier_AngleD(a5), d2
    bsr.opt  Stage5ArticulatedGiantSoldier_PlaceTwoSteppingFromAngle
    .if GH_OPTIMIZE
    moveq  #Stage5ArticulatedGiantSoldier_RecordCount-1, d7
    .else
    move.w  #Stage5ArticulatedGiantSoldier_RecordCount-1, d7
    .endif
    jmp  MoveRecordsWithLeader.l
Stage5ArticulatedGiantSoldier_PlaceTwoFromAngle:
    andi.w  #0x1fe, d2
    move.w  (a3, d2.w), d3
    move.w  (a4, d2.w), d4
    .if GH_OPTIMIZE
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d5
    asr.w  #0x8, d6
    move.w  d5, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.w  d6, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .else
    ext.l  d3
    ext.l  d4
    asl.l  #0x8, d3
    asl.l  #0x8, d4
    move.l  d3, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.l  d4, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .endif
    bsr.opt  Stage5ArticulatedGiantSoldier_SetPoseFromAngle
    lea.l  ObjectRecordSize(a0), a0
    .if GH_OPTIMIZE
    add.w  d3, d3
    add.w  d4, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d5
    asr.w  #0x8, d6
    move.w  d5, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.w  d6, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .else
    asl.l  #0x1, d3
    asl.l  #0x1, d4
    move.l  d3, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.l  d4, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .endif
    lea.l  ObjectRecordSize(a0), a0
    rts
Stage5ArticulatedGiantSoldier_PlaceTwoSteppingFromAngle:
    andi.w  #0x1fe, d2
    .if GH_OPTIMIZE == 0
    move.l  d3, d5
    move.l  d4, d6
    .endif
    move.w  (a3, d2.w), d0
    move.w  (a4, d2.w), d1
    .if GH_OPTIMIZE
    add.w  d0, d3
    add.w  d1, d4
    move.w  d3, d5
    move.w  d4, d6
    asr.w  #0x8, d5
    asr.w  #0x8, d6
    move.w  d5, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.w  d6, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .else
    ext.l  d0
    ext.l  d1
    asl.l  #0x8, d0
    asl.l  #0x8, d1
    add.l  d0, d3
    add.l  d1, d4
    move.l  d3, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.l  d4, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .endif
    bsr.opt  Stage5ArticulatedGiantSoldier_SetPoseFromAngle
    lea.l  ObjectRecordSize(a0), a0
    .if GH_OPTIMIZE
    add.w  d0, d3
    add.w  d1, d4
    asr.w  #0x8, d3
    asr.w  #0x8, d4
    move.w  d3, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.w  d4, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .else
    asl.l  #0x1, d0
    asl.l  #0x1, d1
    add.l  d0, d5
    add.l  d1, d6
    move.l  d5, Stage5ArticulatedGiantSoldier_SegmentOffsetX(a0)
    move.l  d6, Stage5ArticulatedGiantSoldier_SegmentOffsetY(a0)
    .endif
    lea.l  ObjectRecordSize(a0), a0
    rts
Stage5ArticulatedGiantSoldier_SetPoseFromAngle:
    .if GH_OPTIMIZE == 0
    moveq  #0, d7
    .endif
    move.w  d2, d7
    addq.w  #0x8, d7
    andi.w  #0xe0, d7
    .if GH_OPTIMIZE
    lsr.w  #0x2, d7
    lea.l  (a6, d7.w), a1
    move.w  (a1)+, recTileAttributes(a0)
    move.l  (a1), recSingleSpriteSizeAndLink(a0)
    .else
    asr.w  #0x2, d7
    movea.l  d7, a6
    adda.l  #Stage5ArticulatedGiantSoldier_JointPoseByAngle, a6
    move.w  (a6)+, recTileAttributes(a0)
    move.w  (a6)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a6)+, recSingleSpriteOffsets(a0)
    .endif
    rts

/* Eight eight-byte orientation rows: attributes, size/link, packed offsets,
 * unused WORD. ((even angle + 8) & $E0) >> 2 gives byte offsets 0..56.
 * Only the first three WORDs are copied; the zero pads remain native data. */
Stage5ArticulatedGiantSoldier_JointPoseByAngle:
    .2byte  0x283F,0x0100,0xFCF8,0x0000
    .2byte  0x2EB5,0x0500,0xF8F8,0x0000
    .2byte  0x2EB9,0x0500,0xF8F8,0x0000
    .2byte  0x2EBD,0x0500,0xF8F8,0x0000
    .2byte  0x2EC1,0x0400,0xF8FC,0x0000
    .2byte  0x26BD,0x0500,0xF8F8,0x0000
    .2byte  0x26B9,0x0500,0xF8F8,0x0000
    .2byte  0x26B5,0x0500,0xF8F8,0x0000
