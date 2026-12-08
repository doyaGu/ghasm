/* 68000 sound-service counts, request states and reset footprints. */
    .ifndef GUNSTAR_SOUND_CONTROL_INC
    .equ GUNSTAR_SOUND_CONTROL_INC, 1

    .equ Sound_PrimaryChannelCount, 10
    .equ Sound_Ch3FrequencyCount, 4 /* three operator pairs plus the channel pair */
    .equ Sound_MusicFmChannelCount, 6
    .equ Sound_MusicPsgChannelCount, 3
    .equ Sound_EffectFmChannelCount, 3
    .equ Sound_EffectPsgChannelCount, 3
    .equ Sound_EffectChannelCount, Sound_EffectFmChannelCount+Sound_EffectPsgChannelCount
    .equ Sound_SpecialConstructorSlotCount, 2
    .equ Sound_SongDacDisableDescriptorCount, 7
    .equ Sound_SpecialSchedulerSlotCount, 8
    .equ Sound_SchedulerChannelCount, 24 /* 1 + 6 + 3 + 3 + 3 + 8 */
    .equ Sound_ContextMusic, 0
    .equ Sound_ContextEffect, 0x80
    .equ Sound_ContextSpecial, 0x40
    .equ Sound_RequestSlotCount, 4

    .equ Sound_CommandIdle, 0x80
    .equ Sound_CommandSongFirst, 0x81
    .equ Sound_CommandSongLast, 0x9b
    .equ Sound_CommandEffectFirst, 0xa0
    .equ Sound_CommandEffectLast, 0xdf
    .equ Sound_CommandDpcmFirst, 0xe0
    .equ Sound_CommandControlFirst, 0xf6
    .equ Sound_CommandControlLast, 0xf9

    /* Control commands, named after the driver's SoundControlCommandTable handlers. */
    .equ Sound_FadeOut, 0xf6
    .equ Sound_StopEffects, 0xf7
    .equ Sound_StopSpecialChannels, 0xf8
    .equ Sound_StopAll, 0xf9
    /* Songs and effects named after the one scene, state or weapon that requests each
     * (sound command table); others stay numeric. */
    .equ Song_AncientRuins, 0x81
    .equ Song_PalaceChallengeClear, 0x82
    .equ Song_PinkyRoader, 0x83
    .equ Song_UndergroundMine, 0x85
    .equ Song_BravooMan, 0x86
    .equ Song_Stage5, 0x89
    .equ Song_DicePalace, 0x8a
    .equ Song_Title, 0x8b
    .equ Song_Ending, 0x8c
    .equ Song_Spaceflight, 0x8d
    .equ Song_StageClear, 0x8e
    .equ Song_SpaceflightLateSequence, 0x92
    .equ Song_FinalArena, 0x94
    .equ Song_Select, 0x95
    .equ Song_EndingCredits, 0x96
    .equ Song_GameOver, 0x97
    .equ Song_Continue, 0x99
    .equ Song_FlyingBattleship, 0x9a
    /* Shared songs that stay numeric because unrelated scenes/encounters share them:
     *   $84  Smash Daisaku finale and Final Stage Orange encounter
     *   $88  Seven Force (Mine/Spaceflight) and Final Stage Green encounter
     *   $8F  Rescue briefing (Stage Select) and Smash Daisaku exit scene
     *   $90  Black Beat Stepper and Final Stage Black Fly encounter
     *   $91  Smash Daisaku battle and Final Stage Pink Lobster encounter
     *   $93  Opening story intro and Spaceflight entry deferred cue
     *   $98  Options menu and Final Stage entry deferred cue
     *   $9B  Attract demo, Options preview, Stepper defeat, and Golden Silver finale */
    .equ Sfx_WeaponForce, 0xa2
    .equ Sfx_PlayerStrike, 0xa4 /* ground/air melee strike or platform drop-flip */
    .equ Sfx_Pickup, 0xa7
    .equ Sfx_WeaponLightning, 0xa8
    .equ Sfx_WeaponChaser, 0xaa
    .equ Sfx_PlayerJump, 0xab
    .equ Sfx_MenuCursor, 0xad
    .equ Sfx_WeaponForceForce, 0xae
    .equ Sfx_CarrierLoop, 0xaf
    .equ Sfx_OrbLaunch, 0xb3
    .equ Sfx_WeaponLightningFlame, 0xb4
    .equ Sfx_DicePalaceTransfer, 0xbb
    .equ Sfx_PlayerDeath, 0xbc
    .equ Sfx_WeaponFlameFlameLoop, 0xbf
    .equ Sfx_WeaponFlameLoop, 0xc0
    .equ Sfx_WeaponChaserFlameLoop, 0xc1
    .equ Sfx_WeaponForceChaser, 0xc2
    .equ Sfx_MenuAccept, 0xc4
    .equ Sfx_BravooManEntry, 0xc9
    .equ Sfx_GoldenSilverHazardCharge, 0xcc
    .equ Sfx_GoldenSilverProjection, 0xcd
    .equ Sfx_WeaponLightningChaserLoop, 0xd3
    .equ Sfx_WeaponChaserChaser, 0xd5
    .equ Sfx_WeaponForceLightning, 0xd6
    .equ Sfx_WeaponLightningLightning, 0xd7
    .equ Sfx_FlightPlayerHurt, 0xde
    .equ Dpcm_OrangeBossAction, 0xe1 /* Orange capture (Battleship) and charge (Final Stage) */
    .equ Dpcm_PlayerGrabFree, 0xe2 /* Free Shot character grab voice */
    .equ Dpcm_Bounce, 0xe6 /* Dice Palace die bounce and Melon Bread patrol child bounce */
    .equ Dpcm_PlayerDamage, 0xe7 /* every requester is a player or mine-cart damage reaction */
    .equ Dpcm_PlayerFixedShotVoice, 0xe8 /* Fixed Shot grab voice and variant display cue */
    .equ Dpcm_GoldenSilverRingLaunch, 0xf1
    /* Shared effects that stay numeric: their requesters are unrelated events, so no
     * role fits them all.
     *   $CE  defeat, debris and burst emitters; also landing shake, floor hit, radial spawn
     *   $C5  blasts, explosion pairs and defeats; also arm launch, descending-shot setup
     *   $CA  defeat effects and burst emitters; also completion banner, formation fire
     *   $BE  boss and large-enemy defeats; also periodic cues, flash timers, intro exit
     *   $A6  landings and screen shakes; also formation entry, target choice, follower spawn
     *   $C7  enemy projectile launches; also the banner label's 16-frame blink
     *   $AC  body impacts, landings and wall bounces; also defeat smoke, grab release
     *   $D1  Seven Force transitions; also title camera stop, landing, plane shake
     *   $B9  attack wind-ups: charge, lunge, aim, minion spawn */
    .equ Sound_FadeCountdownReload, 3 /* three decrements, then a fourth call steps */
    .equ Sound_FadeStepCount, 0x28
    .equ Sound_FullResetClearBytes, 0x390
    .equ Sound_PriorityResetClearBytes, 0x220
    .equ Sound_Z80PayloadBytes, 0x1f28

    .equ Sound_AttenuationIdle, 0
    .equ Sound_AttenuationApply, 1
    .equ Sound_AttenuationLatched, 2
    .equ Sound_AttenuationReverse, 0x80
    .endif
