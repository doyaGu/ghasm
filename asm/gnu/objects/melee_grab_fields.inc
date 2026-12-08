/* Status byte (+$5E) shared by the type-$0048 melee grab enemy and its variant.
 * Each state installs the low five bits as one profile (andi then ori); the
 * main update tests them one at a time. */

    .ifndef GUNSTAR_GNU_OBJECT_MELEE_GRAB_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_MELEE_GRAB_FIELDS_INC,1

    .equ MeleeGrabStatus_IgnoreHitRecoilBit, 0    /* a damage-2 hit starts no wall or airborne recovery */
    .equ MeleeGrabStatus_NoAggressionBit, 1       /* no aggressive attack when the budget runs out */
    .equ MeleeGrabStatus_NoGrabBit, 2             /* no grab attempt */
    .equ MeleeGrabStatus_DefeatDeferredBit, 3     /* negative vitality is not a defeat yet (carry, death) */
    .equ MeleeGrabStatus_HoldActionBit, 4         /* cadence expiry forces no downward leap */
    .equ MeleeGrabStatus_ProfileMask, 0x1F
    /* Left/Right and B/C/A. Up, Down and Start do not spend the hold budget. */
    .equ MeleeGrabEnemy_HoldInputChangeMask, 0x7C

    .endif
