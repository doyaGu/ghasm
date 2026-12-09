/* Authoritative GNU as data module. */
/* MODULE OWNERSHIP */
/* @module angle_follow_formation_inputs $04E528 $04E7C4 */
/* @region structured_data af_opening_descriptors $04E528 $04E56C */
/* @region structured_data af_opening_radius_limits $04E56C $04E57E */
/* @region structured_data af_opening_angle_targets $04E57E $04E590 */
/* @region structured_data af_attack_drift_targets $04E590 $04E5A2 */
/* @region structured_data af_melee_transition_targets $04E5A2 $04E5B4 */
/* @region structured_data angle_follow_formation_record_batches $04E5B4 $04E6D2 */
/* @region structured_data af_formation_mid_main_batches $04E6D2 $04E7C4 */
/* @external AngleFollowInlineFrame_Tile318 $027AC8 */
/* @external AngleFollowInlineFrame_Tile31C $027ACE */
/* @external AngleFollowInlineFrame_Tile31D $027AD4 */
/* @external AngleFollowOrientationD_ForwardTable $027A16 */
/* @external AngleFollowOrientationB_ReverseTable $0279F6 */
/* @external AngleFollowOrientationA_ForwardTable $027A36 */
/* @external AngleFollowOrientationC_ReverseTable $027A56 */
/* @external AngleFollowOrientationD_ReverseTable $027A76 */
/* @external AngleFollowOrientationA_ReverseTable $027A96 */
/* END MODULE OWNERSHIP */

/*
 * Shared opening inputs for Setup610 and the formation scene; six further
 * formation profiles use the same descriptor/radius constructor contract.
 * A2 record parameters come from angle_follow_data.s. Radius bytes become +$52,
 * not orientation phases; caller start mode controls their initial progress.
 * Preserve the shared suffixes, retained mappings and four authored pad bytes.
 * Three nine-slot angle target rows choose travel direction, not shortest arc.
 */

    .section .rom.angle_follow_formation_inputs,"a",@progbits
    .include "../../gnu/objects/angle_follow_formats.inc"

    .global SharedAngleFollow_OpeningDescriptors
    .global SharedAngleFollow_OpeningSecondaryDescriptors
    .global SharedAngleFollow_OpeningRadiusLimits
    .global SharedAngleFollow_OpeningSecondaryRadiusLimits
    .global SharedAngleFollow_OpeningAngleTargets
    .global AngleFollowFormation_AttackDriftAngleTargets
    .global AngleFollowFormation_MeleeTransitionAngleTargets
    .global AngleFollowFormation_EarlyPrimaryDescriptors
    .global AngleFollowFormation_EarlySecondaryDescriptors
    .global AngleFollowFormation_EarlyPrimaryRadiusLimits
    .global AngleFollowFormation_EarlySecondaryRadiusLimits
    .global AngleFollowFormation_SecondPrimaryDescriptors
    .global AngleFollowFormation_SecondSecondaryDescriptors
    .global AngleFollowFormation_SecondTertiaryDescriptors
    .global AngleFollowFormation_SecondPrimaryRadiusLimits
    .global AngleFollowFormation_SecondSecondaryRadiusLimits
    .global AngleFollowFormation_SecondTertiaryRadiusLimits
    .global AngleFollowFormation_WideDescriptors
    .global AngleFollowFormation_WideRadiusLimits
    .global AngleFollowFormation_MidPrimaryDescriptors
    .global AngleFollowFormation_MidSecondaryDescriptors
    .global AngleFollowFormation_MidPrimaryRadiusLimits
    .global AngleFollowFormation_MidSecondaryRadiusLimits
    .global AngleFollowFormation_MainDescriptors
    .global AngleFollowFormation_MainRadiusLimits
    .global AngleFollowFormation_ExtendedDescriptors
    .global AngleFollowFormation_ExtendedRadiusLimits

    .extern AngleFollowInlineFrame_Tile318
    .extern AngleFollowInlineFrame_Tile31C
    .extern AngleFollowInlineFrame_Tile31D
    .extern AngleFollowOrientationD_ForwardTable
    .extern AngleFollowOrientationB_ReverseTable
    .extern AngleFollowOrientationA_ForwardTable
    .extern AngleFollowOrientationC_ReverseTable
    .extern AngleFollowOrientationD_ReverseTable
    .extern AngleFollowOrientationA_ReverseTable

/* Opening builds 17 records, then 12 more using the suffix at index 5.
 * Setup610 starts at each radius limit; the formation scene starts at zero.
 * Both use tile-base-zero attributes and separate primary/secondary word rows. */

/* Six table descriptors and eleven inline sources. Descriptor phase ordinals
 * and flip tags configure orientation separately from the radius inputs. */
SharedAngleFollow_OpeningDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 10, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationB_ReverseTable, 8, 0, 0
/*
 * Call 2's descriptor base: the same array, five entries in.
 */
SharedAngleFollow_OpeningSecondaryDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 4, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationC_ReverseTable, 4, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 4, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31D, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 1, 0, 0

/* Seventeen radius limits plus a zero alignment byte; index 0 starts at zero. */
SharedAngleFollow_OpeningRadiusLimits:
    .byte  0x00,0x07,0x08,0x0D,0x0C
/*
 * Call 2's parameter-byte base: the same array, five entries in.
 */
SharedAngleFollow_OpeningSecondaryRadiusLimits:
    .byte  0x08,0x0E,0x13,0x04,0x0A,0x04,0x0A,0x10,0x06,0x10,0x0A
    .byte  0x0A,0x00

/* Nine targets per row. Opening uses 18 frames and reentry uses 32; attack
 * drift uses 40 and melee transition uses 12. The caller owns those durations.
 * Target direction is explicit even for equal angles (a negative full turn).
 * Shared spread helpers publish these slots to the rendered records' phases. */

SharedAngleFollow_OpeningAngleTargets:
    AngleTweenTarget 0xD0, 1
    AngleTweenTarget 0x60, 1
    AngleTweenTarget 0x00, 1
    AngleTweenTarget 0x2C, 1
    AngleTweenTarget 0x10, 0
    AngleTweenTarget 0x2C, 0
    AngleTweenTarget 0x50, 0
    AngleTweenTarget 0x10, 0
    AngleTweenTarget 0x48, 0

AngleFollowFormation_AttackDriftAngleTargets:
    AngleTweenTarget 0xA0, 1
    AngleTweenTarget 0xC8, 1
    AngleTweenTarget 0x78, 1
    AngleTweenTarget 0xF0, 1
    AngleTweenTarget 0x80, 1
    AngleTweenTarget 0x54, 0
    AngleTweenTarget 0x54, 0
    AngleTweenTarget 0x44, 0
    AngleTweenTarget 0x44, 1

AngleFollowFormation_MeleeTransitionAngleTargets:
    AngleTweenTarget 0xE0, 0
    AngleTweenTarget 0x88, 0
    AngleTweenTarget 0x88, 0
    AngleTweenTarget 0x44, 0
    AngleTweenTarget 0x00, 0
    AngleTweenTarget 0xE0, 1
    AngleTweenTarget 0x30, 1
    AngleTweenTarget 0x00, 1
    AngleTweenTarget 0x20, 1

/* Early, second and wide formation inputs. Each call supplies descriptors,
 * radius limits and a separate parameter-word row. The second formation's
 * primary 11-entry view contains the six-entry secondary suffix at index 5.
 * Its tertiary view consumes exactly two radii, followed by a zero pad;
 * it does not cross into the wide descriptors. */

AngleFollowFormation_EarlyPrimaryDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationB_ReverseTable, 12, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 11, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 4, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 4, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationC_ReverseTable, 4, 0, 0
    AngleFollowRetainedDescriptor
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 11, 0, 0

AngleFollowFormation_EarlySecondaryDescriptors:
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0

AngleFollowFormation_EarlyPrimaryRadiusLimits:
    .byte  0x00,0x12,0x08,0x10,0x0A,0x0E,0x04,0x0C,0x04,0x06 /* 10 records */

AngleFollowFormation_EarlySecondaryRadiusLimits:
    .byte  0x08,0x08,0x08,0x08 /* 4 records */

AngleFollowFormation_SecondPrimaryDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationB_ReverseTable, 8, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 10, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
AngleFollowFormation_SecondSecondaryDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 8, 1, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31D, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 0, 1, 0

AngleFollowFormation_SecondTertiaryDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0

AngleFollowFormation_SecondPrimaryRadiusLimits:
    .byte  0x00,0x14,0x0C,0x0C,0x0C /* first 5 of 11 records */
AngleFollowFormation_SecondSecondaryRadiusLimits:
    .byte  0x08,0x0C,0x10,0x06,0x12,0x08 /* 6-record subview */
AngleFollowFormation_SecondTertiaryRadiusLimits:
    .byte  0x08,0x05 /* 2 records */
    .byte  0x00 /* alignment before wide descriptors */

AngleFollowFormation_WideDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile31C, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 7, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 8, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 15, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 15, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 1, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 1, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0

AngleFollowFormation_WideRadiusLimits:
    .byte  0x00,0x0E,0x18,0x1C,0x20,0x0B,0x02,0x02,0x10,0x10,0x0C,0x0A,0x08,0x10,0x10
    .byte  0x0C,0x0A,0x08,0x0A,0x14,0x1E,0x0A,0x14,0x1E,0x0A,0x14,0x1E,0x0A,0x14,0x1E

/* Mid formation's secondary view is the eight-entry suffix at index 1.
 * Main retains two previous mappings; all radius/parameter inputs still apply.
 * Extended's final $FF is alignment before the following code, not a radius. */

AngleFollowFormation_MidPrimaryDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
AngleFollowFormation_MidSecondaryDescriptors:
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 0, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 2, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 0, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 2, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 0, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 2, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 0, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 2, 0, 0

AngleFollowFormation_MidPrimaryRadiusLimits:
    .byte  0x00 /* first of 9 records */
AngleFollowFormation_MidSecondaryRadiusLimits:
    .byte  0x0E,0x16,0x0E,0x16,0x0E,0x16,0x0E,0x16 /* 8-record subview */
    .byte  0x00 /* alignment before the next descriptor array */

AngleFollowFormation_MainDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 4, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 7, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 8, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 0, 0, 0
    AngleFollowRetainedDescriptor
    AngleFollowRetainedDescriptor
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 12, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 3, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 0, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 0, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 0, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 12, 1, 0

AngleFollowFormation_MainRadiusLimits:
    .byte  0x00,0x0D,0x06,0x0D,0x1A,0x04,0x08,0x0C,0x07,0x0D,0x08,0x08,0x04,0x00,0x0B,0x04

AngleFollowFormation_ExtendedDescriptors:
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 15, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 2, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 15, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ReverseTable, 2, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 15, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 8, 1, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 8, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 15, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 0, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 0, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationA_ForwardTable, 13, 1, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 0, 1, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 7, 0, 0
    AngleFollowInlineDescriptor AngleFollowInlineFrame_Tile318, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ReverseTable, 7, 0, 0
    AngleFollowTableDescriptor AngleFollowOrientationD_ForwardTable, 0, 1, 0

AngleFollowFormation_ExtendedRadiusLimits:
    .byte  0x00,0x0C,0x0C,0x0C,0x0C,0x0C,0x10,0x0A,0x0C,0x0A,0x10,0x10
    .byte  0x0C,0x0C,0x0C,0x0C,0x0C,0x10,0x0A,0x0C,0x0A,0x10,0x10
    .byte  0xFF /* alignment before code at $04E7C4 */
