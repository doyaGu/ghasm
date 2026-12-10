/* MODULE OWNERSHIP */
/* @module game_state_dispatcher $000CCA $000D36 */
/* @region m68k_code game_state_run_vblank_handler $000CCA $000CE2 */
/* @region pointer_table game_state_dispatch_table $000CE2 $000D36 */
/* @external AttractDemo_UpdateState $01CDFE */
/* @external AttractGameplay_Load $01CBF4 */
/* @external AttractGameplay_Run $01CD42 */
/* @external EndingSequence_Update $0231B4 */
/* @external GameOverContinue_Dispatch $01FBEE */
/* @external GameState_RegionMismatchWarning $00048C */
/* @external Gameplay_RunFrame $01F566 */
/* @external OpeningStory_Update $01CEDA */
/* @external OptionsMenu_DispatchPhase $01C18A */
/* @external PlayerSelect_Load $01E18C */
/* @external PlayerSelect_Run $01E2D6 */
/* @external SegaLogo_DispatchPhase $01B45E */
/* @external SmasherChallengeBriefing_Update $01F03E */
/* @external SpaceflightBriefing_Update $01F1FA */
/* @external StageCompletion_RouteNextState $0200AC */
/* @external StageEntry_Transition $01F4DE */
/* @external StageSelect_Load $01E8C4 */
/* @external StageSelect_Run $01EB52 */
/* @external TitleMenu_Update $01B5B0 */
/* @external TreasureLogo_DispatchPhase $062892 */
/* END MODULE OWNERSHIP */
/*
 * Top-level game-state dispatcher.
 *
 * Runs only on VBlank's full-update path, after controller/sound services.
 * The selected handler returns to VBlank for palette and scroll-DMA submission.
 * Both title slots intentionally share one handler but retain distinct offsets.
 */

    .section .rom.game_state_dispatcher,"ax",@progbits
    .global GameState_RunVBlankHandler

    .include "../gnu/game_ram.inc"

    .extern GameState_RegionMismatchWarning
    .extern SegaLogo_DispatchPhase
    .extern TitleMenu_Update
    .extern OptionsMenu_DispatchPhase
    .extern AttractGameplay_Load
    .extern AttractGameplay_Run
    .extern AttractDemo_UpdateState
    .extern PlayerSelect_Load
    .extern PlayerSelect_Run
    .extern StageSelect_Load
    .extern StageSelect_Run
    .extern SmasherChallengeBriefing_Update
    .extern SpaceflightBriefing_Update
    .extern StageEntry_Transition
    .extern Gameplay_RunFrame
    .extern GameOverContinue_Dispatch
    .extern StageCompletion_RouteNextState
    .extern EndingSequence_Update
    .extern TreasureLogo_DispatchPhase
    .extern OpeningStory_Update

/*
 * GameStateTableOffset must be 0x00..0x50 in steps of four; no range guard.
 * Countdown zero stays zero; every other word decrements, including negatives.
 * The frame word increments once before dispatch, both counters wrapping at 16 bits.
 * @trash D0 D1 D2 D3 D4 D5 D6 D7 A0 A1 A2 A3 A4 A5 A6
 * @effect Updates GameStateCountdown/FrameCounter, then inherits selected handler effects.
 * @note Before tail: only D0.w/A0 change; upper D0 retained, A0=handler.
 *       NZVC=4 for offset zero, else 0; X from the frame increment.
 *       No local stack, queue or hardware writes. Return/SR/register/RAM contracts
 *       after the tail belong to the handler, not this dispatch prefix.
 * @evidence Confirmed
 */
GameState_RunVBlankHandler:
    tst.w   GameStateCountdown.w
    beq.s   GameState_AdvanceFrame
    subq.w  #1, GameStateCountdown.w
GameState_AdvanceFrame:
    addq.w  #1, GameStateFrameCounter.w
    move.w  GameStateTableOffset.w, d0
    movea.l GameStateDispatchTable(pc,d0.w), a0
    jmp     (a0)

GameStateDispatchTable:
    .4byte  GameState_RegionMismatchWarning /* GameState_RegionMismatch */
    .4byte  SegaLogo_DispatchPhase          /* GameState_SegaLogo */
    .4byte  TitleMenu_Update                /* GameState_TitleMenu */
    .4byte  OptionsMenu_DispatchPhase       /* GameState_OptionsMenu */
    .4byte  AttractGameplay_Load            /* GameState_AttractLoad */
    .4byte  AttractGameplay_Run             /* GameState_AttractGameplay */
    .4byte  AttractDemo_UpdateState          /* GameState_AttractDemo */
    .4byte  PlayerSelect_Load               /* GameState_PlayerSelectLoad */
    .4byte  PlayerSelect_Run                /* GameState_PlayerSelect */
    .4byte  StageSelect_Load                /* GameState_StageSelectLoad */
    .4byte  StageSelect_Run                 /* GameState_StageSelect */
    .4byte  SmasherChallengeBriefing_Update  /* GameState_SmasherChallengeBriefing */
    .4byte  SpaceflightBriefing_Update      /* GameState_SpaceflightBriefing */
    .4byte  StageEntry_Transition            /* GameState_StageEntry */
    .4byte  Gameplay_RunFrame               /* GameState_Gameplay */
    .4byte  GameOverContinue_Dispatch        /* GameState_GameOver */
    .4byte  StageCompletion_RouteNextState   /* GameState_StageComplete */
    .4byte  EndingSequence_Update           /* GameState_Ending */
    .4byte  TreasureLogo_DispatchPhase       /* GameState_TreasureLogo */
    .4byte  OpeningStory_Update              /* GameState_OpeningStory */
    .4byte  TitleMenu_Update                /* GameState_TitleMenuAlias */
    .if GH_PRACTICE
    .4byte  Practice_MenuDispatch           /* GameState_Practice */
    .endif
