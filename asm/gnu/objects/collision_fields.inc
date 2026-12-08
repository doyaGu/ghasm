/* Collision-engine views of the shared object record.
 *
 * GAS reads the .equ constants through .include. GNU sources which use
 * RecBounds(top,bottom,left,right) use C-preprocessor #include instead;
 * lines beginning with # remain comments to direct GAS .include users.
 */

/* Pack four signed byte hitbox edges (top, bottom, left, right) into the
 * big-endian longword written at recPrimaryBoundsLocalTop / recSecondaryBoundsLocalTop. */
#define RecBounds(top,bottom,left,right) ((((top)&0xFF)<<24)+(((bottom)&0xFF)<<16)+(((left)&0xFF)<<8)+((right)&0xFF))

    .ifndef GUNSTAR_GNU_OBJECT_COLLISION_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_COLLISION_FIELDS_INC,1

    .equ recCollisionMembership, 0x21
    .equ recCollisionStatus, 0x22
    .equ recCollisionPolicy, 0x23

    .equ recPrimaryBoundsLocalTop, 0x28
    .equ recPrimaryBoundsLocalBottom, 0x29
    .equ recPrimaryBoundsLocalLeft, 0x2A
    .equ recPrimaryBoundsLocalRight, 0x2B
    .equ recSecondaryBoundsLocalTop, 0x2C
    .equ recSecondaryBoundsLocalBottom, 0x2D
    .equ recSecondaryBoundsLocalLeft, 0x2E
    .equ recSecondaryBoundsLocalRight, 0x2F

    .equ recPrimaryBoundsTop, 0x30
    .equ recPrimaryBoundsBottom, 0x32
    .equ recPrimaryBoundsLeft, 0x34
    .equ recPrimaryBoundsRight, 0x36
    .equ recSecondaryBoundsTop, 0x38
    .equ recSecondaryBoundsBottom, 0x3A
    .equ recSecondaryBoundsLeft, 0x3C
    .equ recSecondaryBoundsRight, 0x3E

    .equ recCollisionLink40, 0x40
    .equ recCollisionLink42, 0x42
    .equ recCollisionBoundsMode, 0x44
    .equ recSolidSideMask, 0x46
    .equ recSolidContactFlags, 0x47

    /* Membership bits select lists in reverse order. Even lists use the
       primary box; odd lists use the secondary box. Lists contain short RAM
       links, not selectors, and membership does not imply an active type. */
    .equ CollisionList0Bit, 7
    .equ CollisionList1Bit, 6
    .equ CollisionList2Bit, 5
    .equ CollisionList3Bit, 4
    .equ CollisionList4Bit, 3
    .equ CollisionList5Bit, 2
    .equ CollisionList6Bit, 1
    .equ CollisionList7Bit, 0
    .equ CollisionPrimaryListMask, 0xAA
    .equ CollisionSecondaryListMask, 0x55
    .equ CollisionMembership_None, 0

    /* Status is per pass, not one universal hit flag. Mutual contact runs
       first and reserves both records against subsequent damage pairing. */
    .equ CollisionStatus_MutualTargetBit, 0
    .equ CollisionStatus_MutualSubjectBit, 1
    .equ CollisionStatus_SolidTargetBit, 2
    .equ CollisionStatus_SolidSubjectBit, 3
    .equ CollisionStatus_Damage3TargetBit, 4
    .equ CollisionStatus_Damage2SubjectBit, 5
    .equ CollisionStatus_Damage1TargetBit, 6
    .equ CollisionStatus_Damage0SubjectBit, 7
    .equ CollisionStatus_None, 0

    /* Bit 0 is the player's one-shot platform-snap request; bit 1 is set by the record that
       holds, carries or rides this one and is consumed by the held record. Bit 3 of a
       list-3 target requests linking/owner transfer instead of damage;
       fixed players bypass that request. Links +40/+42 store the current
       subject/target respectively and can be overwritten by later passes. */
    .equ CollisionPolicy_SkipLinkedCompensationBit, 0
    .equ CollisionPolicy_HeldBit, 1
    .equ CollisionPolicy_IgnoreDamageBit, 2
    .equ CollisionPolicy_LinkOnlyBit, 3
    .equ CollisionPolicy_ReceivedAttackTagBit, 4
    .equ CollisionPolicy_AttackTagBit, 5
    .equ CollisionPolicy_Player2OwnerBit, 6
    .equ CollisionPolicy_Player1OwnerBit, 7
    .equ CollisionPolicy_OwnerMask, 0xC0
    .equ CollisionPolicy_KeepNonOwnerMask, 0x3F
    .equ CollisionPolicy_AttackTagMask, 0x20
    .equ CollisionPolicy_KeepNonReceivedTagMask, 0xEF
    .equ CollisionPolicy_None, 0

    /* +44 is a byte offset into two BRA.W tables, not an enum index. */
    .equ CollisionBoundsMode_Standard, 0
    .equ CollisionBoundsMode_Player, 4
    .equ SolidFace_TopBit, 0
    .equ SolidFace_BottomBit, 1
    .equ SolidFace_LeftBit, 2
    .equ SolidFace_RightBit, 3
    /* The sign bit changes vertical crossing tests; standard left response
       requires it, while standard right response deliberately does not. */
    .equ SolidFace_FullResponseBit, 7
    .equ SolidFace_AllFacesFullResponse, 1<<SolidFace_TopBit|1<<SolidFace_BottomBit|1<<SolidFace_LeftBit|1<<SolidFace_RightBit|1<<SolidFace_FullResponseBit
    .equ SolidContact_SubjectAboveBit, 1
    .equ SolidContact_SubjectBelowBit, 0
    .equ SolidContact_SubjectLeftBit, 3
    .equ SolidContact_SubjectRightBit, 2
    .equ SolidContact_TargetTopBit, 4
    .equ SolidContact_TargetBottomBit, 5
    .equ SolidContact_TargetLeftBit, 6
    .equ SolidContact_TargetRightBit, 7

    .endif
