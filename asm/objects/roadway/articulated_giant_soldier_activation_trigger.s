/* MODULE OWNERSHIP */
/* @module stage5_articulated_giant_soldier_activation_trigger $0535F2 $05360A */
/* @region m68k_code stage5_articulated_giant_soldier_activation_trigger_update $0535F2 $05360A */
/* END MODULE OWNERSHIP */
/*
 * Map activation trigger for the Stage 5 articulated giant Soldier.
 *
 * Six rooted placements feed four encounter commands into byte +$07 of the
 * fixed leader at $FFFFDB80.  A trigger retires immediately.  It publishes its
 * high-byte command only while the leader is inactive, so repeated `$84`
 * markers cannot restart the same articulated body before it recycles.
 */

    .section .rom.stage5_articulated_giant_soldier_activation_trigger,"ax",@progbits

    .include "../../gnu/objects/render_fields.inc"
    .include "../../gnu/objects/placement_fields.inc"
    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/roadway_articulated_giant_soldier.inc"

    .global Stage5ArticulatedGiantSoldierActivationTrigger_Update

/*
 * Retire the placement record, then publish its high-byte command unless the
 * fixed leader is already active.
 * @input A5.l placed $0408 record; PlacementParameter WORD $8000/$8200/$8400/$8600
 * @preserve D0-D7 A0-A6
 * @effect retire this record; copy parameter high byte into DB80+$07 if inactive
 * @note parameter low byte ignored; active rejection retains flags; SP balanced
 * @note X retained; rejection Z=0, accepted command gives N=1,Z=V=C=0
 * @note no allocation, sound, VDP/DMA or stage-clear request
 */
Stage5ArticulatedGiantSoldierActivationTrigger_Update:
    move.w  #RecControl_Retire, recRenderState(a5)
    btst  #Stage5ArticulatedGiantSoldier_ActiveBit, Stage5ArticulatedGiantSoldierAnchorRecord+Stage5ArticulatedGiantSoldier_ActivationFlags.w
    bne.opt  Stage5ArticulatedGiantSoldierActivationTrigger_Return
    move.b  PlacementParameter(a5), Stage5ArticulatedGiantSoldierAnchorRecord+Stage5ArticulatedGiantSoldier_ActivationFlags.w
Stage5ArticulatedGiantSoldierActivationTrigger_Return:
    rts
