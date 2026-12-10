/* MODULE OWNERSHIP */
/* @module stage_loader_dispatch $003900 $003942 */
/* @region m68k_code stage_loader_dispatch $003900 $00390E */
/* @region pointer_table stage_loader_relative_table $00390E $00391C */
/* @region m68k_code stage_runtime_update_dispatch $00391C $003934 */
/* @region pointer_table stage_runtime_relative_table $003934 $003942 */
/* @external AncientRuins_Load $003942 */
/* @external AncientRuins_Update $003B38 */
/* @external DicePalace_Load $006B46 */
/* @external DicePalace_Update $006D1C */
/* @external FinalStage_Load $00855C */
/* @external FinalStage_Update $00872E */
/* @external FlyingBattleship_Load $0056AA */
/* @external FlyingBattleship_Update $0058F4 */
/* @external Spaceflight_Load $00785C */
/* @external Spaceflight_Update $007A3A */
/* @external Stage5_Load $006F66 */
/* @external Stage5_Update $00715C */
/* @external UndergroundMine_Load $0045A6 */
/* @external UndergroundMine_Update $0047FC */
/* END MODULE OWNERSHIP */
/*
 * Stage-load and per-frame stage-update dispatchers.
 *
 * StageSelectionOffset advances by four. Dividing it by two indexes one
 * signed word relative to its own table entry. The loader receives the
 * selected stage's persistent entry option through shared RAM, then chooses
 * its opening or alternate route where implemented.
 */

    .section .rom.stage_loader_dispatch,"ax",@progbits
    .global StageLoader_DispatchSelectedStage
    .global StageRuntime_UpdateSelectedStage

    .include "../gnu/game_ram.inc"
    .include "../gnu/game/frontend.inc"

    .extern AncientRuins_Load
    .extern AncientRuins_Update
    .extern UndergroundMine_Load
    .extern UndergroundMine_Update
    .extern FlyingBattleship_Load
    .extern FlyingBattleship_Update
    .extern DicePalace_Load
    .extern DicePalace_Update
    .extern Stage5_Load
    .extern Stage5_Update
    .extern Spaceflight_Load
    .extern Spaceflight_Update
    .extern FinalStage_Load
    .extern FinalStage_Update

/*
 * Stage Entry and attract setup call the public loader, not an alternate entry.
 * Selection must be 0x00..0x18 in steps of four; persistent options are consumed
 * by the loader, not here. Each signed displacement is relative to its own slot.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Inherits selected loader's scene/player/resource/hardware effects.
 * @note Prefix only: D0.w=selection/2, upper D0 retained, A0=loader;
 *       NZVC=4 for selection zero, else 0; X=0. No local RAM/stack/queue writes.
 *       The callee determines final registers/SR and returns to the original caller.
 *       There is no range guard and no eighth loader at selection 0x1C.
 * @evidence Confirmed
 */
StageLoader_DispatchSelectedStage:
    move.w  StageSelectionOffset.w, d0
    asr.w   #1, d0
    lea.l   StageLoader_RelativeTable(pc,d0.w), a0
    adda.w  (a0), a0
    jmp     (a0)

StageLoader_RelativeTable:
    .2byte  AncientRuins_Load-.        /* StageSelection_AncientRuins */
    .2byte  UndergroundMine_Load-.    /* StageSelection_UndergroundMine */
    .2byte  FlyingBattleship_Load-.   /* StageSelection_FlyingBattleship */
    .2byte  DicePalace_Load-.         /* StageSelection_DicePalace */
    .2byte  Stage5_Load-.             /* StageSelection_SmasherChallenge; no option branch */
    .2byte  Spaceflight_Load-.        /* StageSelection_Spaceflight */
    .2byte  FinalStage_Load-.         /* StageSelection_FinalStage */

/*
 * Gameplay and attract frames share the same selected-stage update protocol.
 * RuntimeControlFlags.7 returns before reading the selection: all GP preserved,
 * NZVC=8 and entering X retained, even if the selection word is invalid.
 * @input D1.w selected update's fallback center Y on no-active-player paths
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Otherwise tail-dispatches with the loader's seven-row domain/order.
 *         Inherits selected update's scene/player/resource/queue/hardware effects.
 * @note Enabled prefix has D0.w=selection/2, upper D0 retained, A0=update;
 *       NZVC=4 for selection zero, else 0; X=0. No local RAM/stack/queue writes.
 *       Full effects/SR/return behavior belong to the selected stage update.
 * @evidence Confirmed
 */
StageRuntime_UpdateSelectedStage:
    tst.b   RuntimeControlFlags.w
    bpl.opt   StageRuntime_DispatchSelectedStage
    rts

StageRuntime_DispatchSelectedStage:
    move.w  StageSelectionOffset.w, d0
    asr.w   #1, d0
    lea.l   StageRuntime_RelativeTable(pc,d0.w), a0
    adda.w  (a0), a0
    jmp     (a0)

StageRuntime_RelativeTable:
    .2byte  AncientRuins_Update-.        /* StageSelection_AncientRuins */
    .2byte  UndergroundMine_Update-.    /* StageSelection_UndergroundMine */
    .2byte  FlyingBattleship_Update-.   /* StageSelection_FlyingBattleship */
    .2byte  DicePalace_Update-.         /* StageSelection_DicePalace */
    .2byte  Stage5_Update-.             /* StageSelection_SmasherChallenge */
    .2byte  Spaceflight_Update-.        /* StageSelection_Spaceflight */
    .2byte  FinalStage_Update-.         /* StageSelection_FinalStage */
