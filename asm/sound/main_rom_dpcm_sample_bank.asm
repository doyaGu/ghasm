; A bank of 4-bit differential PCM samples: a 19-entry descriptor table
; followed by the sample data it partitions, at $078914-$080000.
;
; Confirmed layout, by structural identity with z80_channel_table_06681F. That
; already recovered array holds the same twelve-byte record, and reading its
; first two words as a little-endian start offset and a little-endian byte
; length makes its eight entries chain head to tail and finish on the Z80
; runtime end $1F28 exactly. The same reading applied here makes these 19
; entries chain and finish on $07FB0C, the first byte of the trailing $FF
; padding, while the lowest start lands on $0789F8, the byte just past the
; table. Offsets are relative to the table's own address, and both ends fall
; out of the data instead of being chosen.
;
; The Z80 player at runtime $00A2-$00F7 proves the coding: high nibble first,
; each nibble indexes delta table $001E-$002D, and an unsigned accumulator
; starts at $80. The table encodes 0, powers of two through +$40, -$80, then
; negative powers through -$40. Descriptor byte +$0B controls the delay loop
; between DAC writes, allowing one stored span to play at several pitches.
;
; Several descriptors deliberately reuse one span with a different +$0B delay,
; producing pitch variants. Two entries describe a single byte, at the first
; and last sample address. Fields +$4 through +$A are zero in every record here;
; descriptors.json keeps their structural offsets because the copied Z80 table
; proves that the player can read them, but their full semantics are not needed
; by this bank and remain unnamed.
;
; Local WAV files hold the decoded 8-bit levels for each distinct descriptor
; span. Their 16 kHz rate is a preview convention; +$0B remains the hardware
; playback-rate authority. Overlapping WAV views must encode to identical DPCM
; bytes. descriptors.json retains fields whose semantics are still unknown.
; @module main_rom_dpcm_sample_bank $078914 $080000
; @developer_asset assets/source/pcm_bank/descriptors.json $078914 $0789F8
; @developer_asset assets/source/pcm_bank/sample_0789F8_07A366.wav $0789F8 $07A366
; @developer_asset assets/source/pcm_bank/sample_07A366_07B1ED.wav $07A366 $07B1ED
; @developer_asset assets/source/pcm_bank/sample_07B1ED_07BE01.wav $07B1ED $07BE01
; @developer_asset assets/source/pcm_bank/sample_07BE01_07BE02.wav $07BE01 $07BE02
; @developer_asset assets/source/pcm_bank/sample_07BE02_07C69D.wav $07BE02 $07C69D
; @developer_asset assets/source/pcm_bank/sample_07BE02_07D636.wav $07BE02 $07D636
; @developer_asset assets/source/pcm_bank/sample_07C69D_07D636.wav $07C69D $07D636
; @developer_asset assets/source/pcm_bank/sample_07D636_07DD1B.wav $07D636 $07DD1B
; @developer_asset assets/source/pcm_bank/sample_07DD1B_07E168.wav $07DD1B $07E168
; @developer_asset assets/source/pcm_bank/sample_07E168_07EFBD.wav $07E168 $07EFBD
; @developer_asset assets/source/pcm_bank/sample_07EFBD_07FB0B.wav $07EFBD $07FB0B
; @developer_asset assets/source/pcm_bank/sample_07FB0B_07FB0C.wav $07FB0B $07FB0C

	phase	$00078914

; @region audio main_rom_dpcm_descriptor_table $078914 $0789F8
; 68K SoundCommand_SendToZ80 maps request $E1-$F2 by +$A8 to Z80 mailbox
; $89-$9A (external descriptors 1..18; index 0 has no mailbox command).
; Static caller evidence from maintained .s modules and
; sound_bank.json $EB ops (16/18 playable cues traced):
;   [ 0] (none)          +$34ED  len    1  delay  1  (unaddressed 1-byte sentinel)
;   [ 1] 68K $E1 Z80 $89 +$34EE  len 6196  delay 10  Dpcm_OrangeBossAction: flying_battleship_finale_controller (capture), linked_arena_combat_phase_controller (charge)
;   [ 2] 68K $E2 Z80 $8A +$1A52  len 3719  delay  5  Dpcm_PlayerGrabFree: player (Free Shot object-grab voice)
;   [ 3] 68K $E3 Z80 $8B +$28D9  len 3092  delay  2  songs $81/$84/$8B/$97/$98 (DAC $EB op)
;   [ 4] 68K $E4 Z80 $8C +$34EE  len 2203  delay  1  SFX $DF (FM $EB op; shared 2203-byte prefix)
;   [ 5] 68K $E5 Z80 $8D +$34EE  len 6196  delay  2  no direct static caller found (delay variant of [1])
;   [ 6] 68K $E6 Z80 $8E +$4D22  len 1765  delay 13  Dpcm_Bounce: dice_palace_turn_objects (die bounce), melon_bread_and_minion_soldier (patrol child bounce)
;   [ 7] 68K $E7 Z80 $8F +$5407  len 1101  delay 17  Dpcm_PlayerDamage: player (8 sites), mine_cart_player (8 sites)
;   [ 8] 68K $E8 Z80 $90 +$5854  len 3669  delay  2  Dpcm_PlayerFixedShotVoice: player (Fixed Shot grab voice), shared_scene_display_system (variant cue)
;   [ 9] 68K $E9 Z80 $91 +$66A9  len 2894  delay  4  SFX $A1 (FM $EB op)
;   [10] 68K $EA Z80 $92 +$00E4  len 6510  delay 20  SFX $A3 (FM $EB op)
;   [11] 68K $EB Z80 $93 +$00E4  len 6510  delay  1  SFX $A5 (FM $EB op; delay variant of [10])
;   [12] 68K $EC Z80 $94 +$34EE  len 2203  delay  3  SFX $DF (FM $EB op; delay variant of [4])
;   [13] 68K $ED Z80 $95 +$34EE  len 2203  delay  4  SFX $DF (FM $EB op; delay variant of [4])
;   [14] 68K $EE Z80 $96 +$34EE  len 2203  delay  5  SFX $DF (FM $EB op; delay variant of [4])
;   [15] 68K $EF Z80 $97 +$3D89  len 3993  delay  1  shared: ancient_ruins_pinky_roader, flying_battleship_finale_controller (Orange contact), linked_arena_combat_phase_controller (Orange descent), stage5_articulated_giant_soldier (companion defeat)
;   [16] 68K $F0 Z80 $98 +$34EE  len 2203  delay  2  SFX $DF (FM $EB op; delay variant of [4])
;   [17] 68K $F1 Z80 $99 +$66A9  len 2894  delay 11  Dpcm_GoldenSilverRingLaunch: golden_silver_combat_family (delay variant of [9])
;   [18] 68K $F2 Z80 $9A +$71F7  len    1  delay  2  no direct static caller found (1-byte tail)
MainRomDpcmDescriptorTable:
	binclude	"../../assets/generated/pcm_bank/descriptors.bin",$000000,$0000E4

; @region audio main_rom_dpcm_sample_payload $0789F8 $07FB0C
; 28948 bytes carrying 57896 nibble samples, partitioned
; by the 12 distinct spans above with no gap:
;   $0789F8..$07A366  6510 bytes
;   $07A366..$07B1ED  3719 bytes
;   $07B1ED..$07BE01  3092 bytes
;   $07BE01..$07BE02  1 byte
;   $07BE02..$07C69D  2203 bytes
;   $07BE02..$07D636  6196 bytes
;   $07C69D..$07D636  3993 bytes
;   $07D636..$07DD1B  1765 bytes
;   $07DD1B..$07E168  1101 bytes
;   $07E168..$07EFBD  3669 bytes
;   $07EFBD..$07FB0B  2894 bytes
;   $07FB0B..$07FB0C  1 byte
MainRomDpcmSamplePayload:
	binclude	"../../assets/generated/pcm_bank/sample_data.bin",$000000,$007114

; @region padding main_rom_dpcm_bank_padding $07FB0C $080000
; 1268 bytes of $FF closing the bank to the $080000 boundary.
MainRomDpcmBankPadding:
	rept	$04F4
	dc.b	$FF
	endm

	dephase
