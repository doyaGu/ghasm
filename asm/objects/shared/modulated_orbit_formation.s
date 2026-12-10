/* MODULE OWNERSHIP */
/* @module modulated_orbit_formation $0468BA $0469D4 */
/* @region m68k_code modulated_orbit_formation_orbiter_update $0468BA $04692A */
/* @region m68k_code modulated_orbit_formation_build_orbiters $04692A $04699E */
/* @region structured_data modulated_orbit_formation_orbiter_record_offsets $04699E $0469D4 */
/* @external SineTable $02977C */
/* @external CosineTable $0297FC */
/* END MODULE OWNERSHIP */
/*
 * Selector $04C8: nested Q14 orbit modulation and a fixed anchor-plus-eight
 * constructor with local record views and native templates. No maintained
 * caller establishes the constructor's scene, tile residency or teardown.
 * ROM adjacency does not establish a Timeron combat role; no allocator,
 * retirement policy or missing lifecycle is inferred.
 */

    .section .rom.modulated_orbit_formation,"ax",@progbits

    .global ModulatedOrbitFormation_Update

    .extern SineTable
    .extern CosineTable

    .include "../../gnu/game_ram.inc"
    .include "../../gnu/objects/selectors.inc"
    .include "../../gnu/objects/record_fields.inc"
    .include "../../gnu/objects/render_fields.inc"

    /* Private $04C8 record views and fixed constructor extent. */
    .equ ModulatedOrbitFormation_PhaseLookupMask, 0x1FE
    .equ ModulatedOrbitFormation_PrimaryOrbitPhase, 0x56
    .equ ModOrbit_CosPhase, 0x58
    .equ ModulatedOrbitFormation_SineModulationPhase, 0x5A
    .equ ModulatedOrbitFormation_OrbitCenterRecord, 0x5C
    .equ ModulatedOrbitFormation_OrbitRadius, 0x5E
    .equ ModulatedOrbitFormation_OrbitAnchorRecord, -0x2D20
    .equ ModulatedOrbitFormation_FormationRecordCount, 9

/*
 * @input A5.l unrooted $04C8 record; center WORD is zero or a valid record
 * @trash A0 A1 A2 D0 D1 D2
 * @preserve D3 D4 D5 D6 D7 A3 A4 A5 A6
 * @effect zero center returns unchanged; otherwise advance three WORD phases
 * (mask lookups only) and apply nested Q14 products to full 16.16 position.
 * @note only this integrator is registered; constructor has no maintained caller
 * @evidence Structural
 */
ModulatedOrbitFormation_Update:
    move.w  ModulatedOrbitFormation_OrbitCenterRecord(a5), d0
    beq.opt  ModulatedOrbitFormation_Update_NoCenterRecord
    movea.w  d0, a0
    movea.l  #SineTable, a1
    movea.l  #CosineTable, a2
    move.w  ModulatedOrbitFormation_PrimaryOrbitPhase(a5), d0
    addq.w  #0x8, ModulatedOrbitFormation_PrimaryOrbitPhase(a5)
    andi.w  #ModulatedOrbitFormation_PhaseLookupMask, d0
    move.w  (a1, d0.w), d1
    move.w  (a2, d0.w), d2
    move.w  ModulatedOrbitFormation_OrbitRadius(a5), d0
    muls.w  d0, d1
    muls.w  d0, d2
    asl.l  #0x2, d1
    asl.l  #0x2, d2
    swap  d1
    swap  d2
    move.w  ModOrbit_CosPhase(a5), d0
    addq.w  #0x4, ModOrbit_CosPhase(a5)
    andi.w  #ModulatedOrbitFormation_PhaseLookupMask, d0
    muls.w  (a2, d0.w), d2
    asl.l  #0x2, d2
    move.w  ModulatedOrbitFormation_SineModulationPhase(a5), d0
    addq.w  #0x2, ModulatedOrbitFormation_SineModulationPhase(a5)
    andi.w  #ModulatedOrbitFormation_PhaseLookupMask, d0
    muls.w  (a1, d0.w), d1
    asl.l  #0x2, d1
    add.l  recScreenY(a0), d1
    add.l  recScreenX(a0), d2
    move.l  d1, recScreenY(a5)
    move.l  d2, recScreenX(a5)
ModulatedOrbitFormation_Update_NoCenterRecord:
    rts
/*
 * @input unrooted constructor; fixed D2E0..D5E0 storage
 * @trash A0 A1 A2 A3 D0 D6 D7
 * @preserve D1 D2 D3 D4 D5 A4 A5 A6
 * @effect writes nine partial records, first center=0, eight linked to D2E0;
 * byte template offsets and center/radius WORD pairs are unchecked.
 * @note no allocator/clear or teardown; scene/resource residency unknown
 * @evidence Structural
 */
ModulatedOrbitFormation_BuildAnchorAndEightOrbiters:
    movea.w  #ModulatedOrbitFormation_OrbitAnchorRecord, a0
    move.w  #0xc0, recScreenX(a0)
    move.w  #0x100, recScreenY(a0)
    movea.l  #ModulatedOrbitFormation_CenterAndRadiusBySlot, a3
    movea.l  #ModulatedOrbitFormation_AppearanceTemplateOffsets, a1
    moveq  #0, d0
    moveq  #0, d6
    move.w  #ModulatedOrbitFormation_FormationRecordCount-1, d7
ModulatedOrbitFormation_BuildAnchorAndEightOrbiters_NextOrbiter:
    move.b  (a1)+, d0
    movea.l  d0, a2
    adda.l  #ModulatedOrbitFormation_AppearanceTemplate, a2
    move.w  (a2)+, recRenderState(a0)
    move.w  (a2)+, recTileAttributes(a0)
    move.w  (a2)+, recSingleSpriteSizeAndLink(a0)
    move.w  (a2)+, recSingleSpriteOffsets(a0)
    addi.w  #0x40, d6
    andi.w  #ModulatedOrbitFormation_PhaseLookupMask, d6
    move.w  d6, ModulatedOrbitFormation_PrimaryOrbitPhase(a0)
    move.w  d6, ModOrbit_CosPhase(a0)
    move.w  d6, ModulatedOrbitFormation_SineModulationPhase(a0)
    addi.w  #0x0, ModOrbit_CosPhase(a0)
    addi.w  #0x80, ModulatedOrbitFormation_SineModulationPhase(a0)
    move.w  (a3)+, ModulatedOrbitFormation_OrbitCenterRecord(a0)
    move.w  (a3)+, ModulatedOrbitFormation_OrbitRadius(a0)
    move.w  #ObjectSelector_ModulatedOrbitFormation, recType(a0)
    lea.l  ObjectRecordSize(a0), a0
    dbra  d7, ModulatedOrbitFormation_BuildAnchorAndEightOrbiters_NextOrbiter
    rts

ModulatedOrbitFormation_AppearanceTemplateOffsets:
    .byte  0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00 /* nine byte offsets */
    .byte  0x00 /* unused alignment byte, not a tenth record */
ModulatedOrbitFormation_AppearanceTemplate:
    /* render control, tile attributes, size/link, signed offset pair */
    .2byte  0x8000,0x44C2,0x0F00,0xF0F0
ModulatedOrbitFormation_CenterAndRadiusBySlot:
    /* nine {center record WORD, radius WORD} pairs: anchor, then eight satellites */
    .2byte  0x0000,0x0020,ModulatedOrbitFormation_OrbitAnchorRecord,0x0020,ModulatedOrbitFormation_OrbitAnchorRecord,0x0020,ModulatedOrbitFormation_OrbitAnchorRecord,0x0020
    .2byte  ModulatedOrbitFormation_OrbitAnchorRecord,0x0020,ModulatedOrbitFormation_OrbitAnchorRecord,0x0020,ModulatedOrbitFormation_OrbitAnchorRecord,0x0020,ModulatedOrbitFormation_OrbitAnchorRecord,0x0020
    .2byte  ModulatedOrbitFormation_OrbitAnchorRecord,0x0020
