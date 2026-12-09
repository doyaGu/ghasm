; Sprite-rendered boss announcements, stage captions, and status messages.
;
; The editable UTF-8 JSON preserves the complete graph: three shared-glyph
; upload lists, 159 paced-message pointers, 108 distinct paced records, and 28
; immediate records. Coordinates, reveal delays, sprite-list clears, line
; continuation, multi-line layout, record sharing, and the final alignment byte
; all encode deterministically into the original bank.
; @module banner_messages $039888 $03A53C
; @developer_asset assets/source/text/banner_messages.json $039B6C $03A53C

; Public roots referenced by the banner engine and gameplay modules.
BannerGlyphs_Warning:			equ	$039888
BannerGlyphs_GoalIn:			equ	$0398A4
BannerGlyphs_StageClearFinish:		equ	$0398C0
BannerMessageLists:			equ	$0398F0
; Ancient Ruins encounter-list roots. Each begins with BOSS IS APPROACHING
; and continues through the named encounter's action records.
BannerMessageList_PapayaDance:		equ	$0398F0
BannerMessageList_BravooMan:		equ	$039904
BannerMessageList_PinkyRoader:		equ	$039918
; Flying Battleship: warning, Swapping Reg, action, Reg Vulcan (entries 15..18).
BannerMessageList_SwappingReg:		equ	$03992C
BannerMessageList_SevenForce:		equ	$039950
; Final Stage's named encounter introduction (list entries 153..155).
BannerMessageList_GoldenSilver:		equ	$039B54
BannerMessageList_DuckBattalion:	equ	$039AF0
; Final Stage rematches (native pointer-table roots, entries 133/139/144/149).
BannerMessageList_FinalStagePinkLobster:	equ	$039B04
BannerMessageList_FinalStageOrange:	equ	$039B1C
BannerMessageList_FinalStageBlackFly:	equ	$039B30
BannerMessageList_FinalStageGreen:	equ	$039B44
; Pacing-record roots, named from the editable banner record registry.
BannerLine_BossIsApproaching:		equ	$039B6C
BannerLine_Action:		equ	$039B83
BannerLine_WarningDangerAhead:		equ	$039B91
BannerLine_DestroyThemAll:		equ	$039BA9
BannerLine_ShootHisHead:		equ	$039BBD
BannerLine_DestroyTheCore:		equ	$039BCF
BannerLine_TheFinalBattle:		equ	$039BE3
BannerLine_GuardDevice:		equ	$039BF6
BannerLine_TheFinalAssault:		equ	$039C0A
BannerLine_HereComesTheClimax:		equ	$039C1F
BannerLine_PapayaDance:		equ	$039C38
BannerLine_BaloonBomber:		equ	$039C4B
BannerLine_MotherAnt:		equ	$039C5B
BannerLine_BravooMan:		equ	$039C69
BannerLine_SpinningDriver:		equ	$039C7A
BannerLine_DragonPunch:		equ	$039C8C
BannerLine_PinkyRoader:		equ	$039C9C
BannerLine_HitmanShot:		equ	$039CAF
BannerLine_IronKnuckle:		equ	$039CBD
BannerLine_SevenForce:		equ	$039CCD
BannerLine_SoldierForce:		equ	$039CDF
BannerLine_ArmVortex:		equ	$039CF4
BannerLine_ArmBoomerang:		equ	$039D01
BannerLine_TailsForce:		equ	$039D11
BannerLine_SomersaultTail:		equ	$039D24
BannerLine_LightningZap:		equ	$039D36
BannerLine_TigerForce:		equ	$039D46
BannerLine_SightLaser:		equ	$039D59
BannerLine_TraceZapper:		equ	$039D67
BannerLine_CrabForce:		equ	$039D76
BannerLine_CrashMine:		equ	$039D88
BannerLine_WillOTheWisp:		equ	$039D95
BannerLine_BlasterForce:		equ	$039DA8
BannerLine_GrenadeShoot:		equ	$039DBD
BannerLine_GoldBullet:		equ	$039DCD
BannerLine_EagleForce:		equ	$039DDB
BannerLine_DanceDance:		equ	$039DEE
BannerLine_SpreadLaser:		equ	$039DFC
BannerLine_UrchinForce:		equ	$039E0B
BannerLine_HyperSonicSpin:		equ	$039E1F
BannerLine_RushAndRoulette:		equ	$039E32
BannerLine_SwappingReg:		equ	$039E46
BannerLine_RegVulcan:		equ	$039E59
BannerLine_Orange:		equ	$039E67
BannerLine_RotorPress:		equ	$039E74
BannerLine_HardShoulder:		equ	$039E82
BannerLine_BreakWind:		equ	$039E92
BannerLine_WelcomeTo:		equ	$039EA0
BannerLine_TheDicePalace:		equ	$039EAD
BannerLine_YouCannotGetAway:		equ	$039EBF
BannerLine_Returned:		equ	$039ED8
BannerLine_CurryAndRice:		equ	$039EE6
BannerLine_MelonBread:		equ	$039EFC
BannerLine_Valvalion:		equ	$039F0F
BannerLine_Pit:		equ	$039F1F
BannerLine_VortexBase:		equ	$039F29
BannerLine_CurryRice:		equ	$039F3B
BannerLine_SuperGondola:		equ	$039F4D
BannerLine_CollectItems:		equ	$039F61
BannerLine_RushAndGo:		equ	$039F76
BannerLine_Destroy:		equ	$039F8C
BannerLine_Timeron:		equ	$039F9D
BannerLine_MelonPan:		equ	$039FAB
BannerLine_AbarenbouGel:		equ	$039FBC
BannerLine_MinionSoldier:		equ	$039FD1
BannerLine_Phantom:		equ	$039FE7
BannerLine_BlackBeatStepper:		equ	$039FF6
BannerLine_RedFireball:		equ	$03A00F
BannerLine_GreenCutter:		equ	$03A01E
BannerLine_BlueCracker:		equ	$03A02D
BannerLine_YellowLaser:		equ	$03A03C
BannerLine_FinalGreatSoldier:		equ	$03A04C
BannerLine_LoveLoveDancing:		equ	$03A066
BannerLine_SmashDaisaku:		equ	$03A07B
BannerLine_SpiralHead:		equ	$03A08F
BannerLine_AfterBurner:		equ	$03A09D
BannerLine_BravooReg:		equ	$03A0AC
BannerLine_VariableEngineOk:		equ	$03A0BA
BannerLine_GunpodUnitOk:		equ	$03A0CF
BannerLine_AtomicBoosterOk:		equ	$03A0E4
BannerLine_SystemAllGreen:		equ	$03A0F9
BannerLine_TargetSighted:		equ	$03A10D
BannerLine_EmpireSSpaceCraft:		equ	$03A11E
BannerLine_HyperDriveModeSet:		equ	$03A139
BannerLine_HowLongCanYouLast:		equ	$03A152
BannerLine_1000mmGun:		equ	$03A16C
BannerLine_CoreGuardSystem:		equ	$03A17D
BannerLine_UnitOfTheHammer:		equ	$03A195
BannerLine_UnitOfTheDragon:		equ	$03A1AA
BannerLine_UnitOfTheRunner:		equ	$03A1BF
BannerLine_DuckBattalion:		equ	$03A1D5
BannerLine_HeavyVulcanShoot:		equ	$03A1EA
BannerLine_WalkingPressEddie:		equ	$03A1FF
BannerLine_PinkLobster:		equ	$03A216
BannerLine_SlashChopper:		equ	$03A229
BannerLine_SlashNipper:		equ	$03A239
BannerLine_BubbleBomb:		equ	$03A248
BannerLine_FinalBigBang:		equ	$03A257
BannerLine_GroundBurningDraft:		equ	$03A268
BannerLine_BlackFly:		equ	$03A280
BannerLine_PsychicGambit:		equ	$03A290
BannerLine_ShadowHurricane:		equ	$03A2A1
BannerLine_Green:		equ	$03A2B5
BannerLine_TheGunstarsAction:		equ	$03A2C1
BannerLine_GoldenSilver:		equ	$03A2D9
BannerLine_GoldenBlastNuclear:		equ	$03A2ED
BannerLine_JewelStrike:		equ	$03A304
BannerLine_EarthResolver:		equ	$03A313
BannerMessageList_DicePalaceWelcome:	equ	$0399C4
BannerMessageList_DicePalaceReturned:	equ	$0399D0
BannerMessageList_DicePalacePit:	equ	$0399D4
BannerMessageList_Valvalion:		equ	$0399E0
BannerMessageList_VortexBase:		equ	$0399EC
BannerMessageList_CurryRice:		equ	$0399F8
BannerMessageList_CurryAndRice:		equ	$039A00
BannerMessageList_SuperGondola:		equ	$039A08
BannerMessageList_CollectItems:		equ	$039A14
BannerMessageList_RushAndGo:		equ	$039A18
BannerMessageList_Destroy:		equ	$039A1C
BannerMessageList_Timeron:		equ	$039A20
BannerMessageList_MelonPan:		equ	$039A2C
BannerMessageList_MelonBread:		equ	$039A34
BannerMessageList_AbarenbouGel:		equ	$039A3C
BannerMessageList_MinionSoldier:	equ	$039A44
BannerMessageList_Phantom:		equ	$039A4C
BannerMessageList_BlackBeatStepper:	equ	$039A54
BannerMessageList_SpaceflightEvent0C:	equ	$039A98
BannerMessageList_SpaceflightEvent70:	equ	$039AA4
BannerMessageList_SpaceflightSevenForce:	equ	$039AB0
BannerMessageList_SpaceflightOpeningEvents:	equ	$039ABC
BannerMessageList_SpaceflightEntry:	equ	$039ACC
BannerText_Defeated:			equ	$03A325
BannerText_BossSVitality:		equ	$03A331
BannerText_Go:			equ	$03A343
BannerText_ThrowTheDie_01:		equ	$03A34A
BannerText_ThrowTheDie_02:		equ	$03A35B
BannerText_PlayerOne_01:		equ	$03A36C
BannerText_PlayerTwo_01:		equ	$03A38A
BannerText_ThrowAgain:			equ	$03A3A8
BannerText_PlayerOne_02:		equ	$03A3B7
BannerText_PlayerTwo_02:		equ	$03A3D3
BannerText_LetsFight:			equ	$03A3EF
BannerText_HappyItemRoom:		equ	$03A3FF
BannerText_ByeBye:			equ	$03A411
BannerText_FinalFight:			equ	$03A41D
BannerText_TimeOut:			equ	$03A42D
BannerText_TimerBonus:			equ	$03A438
BannerText_Congratulations:		equ	$03A446
BannerText_SoulBonus:			equ	$03A47F
BannerText_DestroyThemAll:		equ	$03A49C
; Remaining immediate records are named from their rendered banner text.
BannerText_YouVeCompleted:			equ	$03A459
BannerText_TheDicePalace:			equ	$03A46C
BannerText_INeverDie:			equ	$03A48C
BannerText_Ready:			equ	$03A4B1
BannerText_PushShotButton:			equ	$03A4BB
BannerText_GiveUp:			equ	$03A4CE
BannerText_YouOpenThe:			equ	$03A4DA
BannerText_ReprogrammedBy:			equ	$03A4FB
BannerText_EnergyRegeneration:			equ	$03A519

; @region pointer_table banner_glyph_lists $039888 $0398F0
; @region pointer_table banner_message_lists $0398F0 $039B6C
; @region string banner_message_records $039B6C $03A53C

	phase	$039888
	binclude	"../../../assets/generated/text/banner_messages.bin"
	dephase
