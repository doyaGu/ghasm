; 71 length-prefixed sprite tile blobs, 383 tiles in total, stored back to
; back at $0BCA98-$0BFB06.
;
; Confirmed format: a blob is a word byte length followed by that many bytes
; of 4bpp tile data. The loader at $001B86 reads the length with `move.w
; (a1)+,d1` and builds the VDP $93/$94 transfer length and $95/$96/$97 source
; address from it, so the prefix is a field the hardware path acts on, not a
; delimiter this module inferred.
;
; Confirmed extent: the shared cached-piece animation bank
; hold a blob address in the second longword of each eight-byte cached-piece
; record, which `andi.l #$ffffff` masks to a bank address. All 71 blobs are
; addressed that way. The walk also lands on $0BFB06 exactly, so both the
; stride and the end of the bank rest on evidence rather than on a
; plausible-looking prefix at the start.
;
; All blob bodies are editable indexed pixels in one module atlas; bank.json
; retains the original length-prefix boundaries and atlas slice for each blob.
; @module shared_cached_sprite_tile_bank_a $0BCA98 $0BFB06
; @developer_asset assets/source/graphics_banks/shared_cached_sprite_tile_bank_a/bank.json $0BCA98 $0BFB06

	phase	$000BCA98

; @region graphics sprite_tiles_0BCA98 $0BCA98 $0BCB5A
; 6 tiles, 192 bytes; dual-role entry: 8 cached-piece mapping records in
; shared_cached_sprite_animation_bank (Leader / CachedPoseSequenceC) address
; this blob, and Spaceflight ground scenery (spaceflight_plane_b_scroll_controller
; / native spaceflight_art.c) streams all 71 contiguous blobs starting here into
; VRAM $6000..$8FE0.
SpriteTiles_SharedBankA_Blob000:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000002,$0000C0

; @region graphics sprite_tiles_0BCB5A $0BCB5A $0BCC7C
; 9 tiles, 288 bytes; 28 mapping records address this blob.
SpriteTiles_SharedBankA_Blob001:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0000C4,$000120

; @region graphics sprite_tiles_0BCC7C $0BCC7C $0BCD3E
; 6 tiles, 192 bytes; 32 mapping records address this blob.
SpriteTiles_SharedBankA_Blob002:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0001E6,$0000C0

; @region graphics sprite_tiles_0BCD3E $0BCD3E $0BCE00
; 6 tiles, 192 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankA_Blob003:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0002A8,$0000C0

; @region graphics sprite_tiles_0BCE00 $0BCE00 $0BCF02
; 8 tiles, 256 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankA_Blob004:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00036A,$000100

; @region graphics sprite_tiles_0BCF02 $0BCF02 $0BCFC4
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob005:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00046C,$0000C0

; @region graphics sprite_tiles_0BCFC4 $0BCFC4 $0BD086
; 6 tiles, 192 bytes; 25 mapping records address this blob.
SpriteTiles_SharedBankA_Blob006:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00052E,$0000C0

; @region graphics sprite_tiles_0BD086 $0BD086 $0BD148
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankA_Blob007:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0005F0,$0000C0

; @region graphics sprite_tiles_0BD148 $0BD148 $0BD20A
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob008:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0006B2,$0000C0

; @region graphics sprite_tiles_0BD20A $0BD20A $0BD32C
; 9 tiles, 288 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankA_Blob009:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000774,$000120

; @region graphics sprite_tiles_0BD32C $0BD32C $0BD3EE
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankA_Blob010:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000896,$0000C0

; @region graphics sprite_tiles_0BD3EE $0BD3EE $0BD4B0
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankA_Blob011:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000958,$0000C0

; @region graphics sprite_tiles_0BD4B0 $0BD4B0 $0BD572
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankA_Blob012:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000A1A,$0000C0

; @region graphics sprite_tiles_0BD572 $0BD572 $0BD5F4
; 4 tiles, 128 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankA_Blob013:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000ADC,$000080

; @region graphics sprite_tiles_0BD5F4 $0BD5F4 $0BD676
; 4 tiles, 128 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob014:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000B5E,$000080

; @region graphics sprite_tiles_0BD676 $0BD676 $0BD6F8
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankA_Blob015:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000BE0,$000080

; @region graphics sprite_tiles_0BD6F8 $0BD6F8 $0BD7FA
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankA_Blob016:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000C62,$000100

; @region graphics sprite_tiles_0BD7FA $0BD7FA $0BD8FC
; 8 tiles, 256 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob017:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000D64,$000100

; @region graphics sprite_tiles_0BD8FC $0BD8FC $0BD9BE
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankA_Blob018:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000E66,$0000C0

; @region graphics sprite_tiles_0BD9BE $0BD9BE $0BDAC0
; 8 tiles, 256 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob019:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$000F28,$000100

; @region graphics sprite_tiles_0BDAC0 $0BDAC0 $0BDB82
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob020:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00102A,$0000C0

; @region graphics sprite_tiles_0BDB82 $0BDB82 $0BDC04
; 4 tiles, 128 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankA_Blob021:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0010EC,$000080

; @region graphics sprite_tiles_0BDC04 $0BDC04 $0BDCC6
; 6 tiles, 192 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankA_Blob022:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00116E,$0000C0

; @region graphics sprite_tiles_0BDCC6 $0BDCC6 $0BDD48
; 4 tiles, 128 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankA_Blob023:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001230,$000080

; @region graphics sprite_tiles_0BDD48 $0BDD48 $0BDDCA
; 4 tiles, 128 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob024:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0012B2,$000080

; @region graphics sprite_tiles_0BDDCA $0BDDCA $0BDE4C
; 4 tiles, 128 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankA_Blob025:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001334,$000080

; @region graphics sprite_tiles_0BDE4C $0BDE4C $0BDF0E
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankA_Blob026:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0013B6,$0000C0

; @region graphics sprite_tiles_0BDF0E $0BDF0E $0BDFD0
; 6 tiles, 192 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankA_Blob027:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001478,$0000C0

; @region graphics sprite_tiles_0BDFD0 $0BDFD0 $0BE092
; 6 tiles, 192 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankA_Blob028:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00153A,$0000C0

; @region graphics sprite_tiles_0BE092 $0BE092 $0BE154
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob029:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0015FC,$0000C0

; @region graphics sprite_tiles_0BE154 $0BE154 $0BE1D6
; 4 tiles, 128 bytes; 19 mapping records address this blob.
SpriteTiles_SharedBankA_Blob030:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0016BE,$000080

; @region graphics sprite_tiles_0BE1D6 $0BE1D6 $0BE258
; 4 tiles, 128 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankA_Blob031:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001740,$000080

; @region graphics sprite_tiles_0BE258 $0BE258 $0BE2DA
; 4 tiles, 128 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankA_Blob032:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0017C2,$000080

; @region graphics sprite_tiles_0BE2DA $0BE2DA $0BE39C
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankA_Blob033:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001844,$0000C0

; @region graphics sprite_tiles_0BE39C $0BE39C $0BE45E
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankA_Blob034:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001906,$0000C0

; @region graphics sprite_tiles_0BE45E $0BE45E $0BE4E0
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankA_Blob035:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0019C8,$000080

; @region graphics sprite_tiles_0BE4E0 $0BE4E0 $0BE5A2
; 6 tiles, 192 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankA_Blob036:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001A4A,$0000C0

; @region graphics sprite_tiles_0BE5A2 $0BE5A2 $0BE664
; 6 tiles, 192 bytes; 13 mapping records address this blob.
SpriteTiles_SharedBankA_Blob037:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001B0C,$0000C0

; @region graphics sprite_tiles_0BE664 $0BE664 $0BE726
; 6 tiles, 192 bytes; 15 mapping records address this blob.
SpriteTiles_SharedBankA_Blob038:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001BCE,$0000C0

; @region graphics sprite_tiles_0BE726 $0BE726 $0BE7A8
; 4 tiles, 128 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankA_Blob039:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001C90,$000080

; @region graphics sprite_tiles_0BE7A8 $0BE7A8 $0BE86A
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob040:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001D12,$0000C0

; @region graphics sprite_tiles_0BE86A $0BE86A $0BE92C
; 6 tiles, 192 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankA_Blob041:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001DD4,$0000C0

; @region graphics sprite_tiles_0BE92C $0BE92C $0BE9EE
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob042:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001E96,$0000C0

; @region graphics sprite_tiles_0BE9EE $0BE9EE $0BEAB0
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob043:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$001F58,$0000C0

; @region graphics sprite_tiles_0BEAB0 $0BEAB0 $0BEB72
; 6 tiles, 192 bytes; 15 mapping records address this blob.
SpriteTiles_SharedBankA_Blob044:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00201A,$0000C0

; @region graphics sprite_tiles_0BEB72 $0BEB72 $0BEBF4
; 4 tiles, 128 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankA_Blob045:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0020DC,$000080

; @region graphics sprite_tiles_0BEBF4 $0BEBF4 $0BEC76
; 4 tiles, 128 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankA_Blob046:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00215E,$000080

; @region graphics sprite_tiles_0BEC76 $0BEC76 $0BECF8
; 4 tiles, 128 bytes; 50 mapping records address this blob.
SpriteTiles_SharedBankA_Blob047:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0021E0,$000080

; @region graphics sprite_tiles_0BECF8 $0BECF8 $0BED3A
; 2 tiles, 64 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob048:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002262,$000040

; @region graphics sprite_tiles_0BED3A $0BED3A $0BEDBC
; 4 tiles, 128 bytes; 24 mapping records address this blob.
SpriteTiles_SharedBankA_Blob049:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0022A4,$000080

; @region graphics sprite_tiles_0BEDBC $0BEDBC $0BEDFE
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankA_Blob050:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002326,$000040

; @region graphics sprite_tiles_0BEDFE $0BEDFE $0BEE40
; 2 tiles, 64 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob051:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002368,$000040

; @region graphics sprite_tiles_0BEE40 $0BEE40 $0BEEC2
; 4 tiles, 128 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob052:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0023AA,$000080

; @region graphics sprite_tiles_0BEEC2 $0BEEC2 $0BEF04
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankA_Blob053:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00242C,$000040

; @region graphics sprite_tiles_0BEF04 $0BEF04 $0BEF66
; 3 tiles, 96 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankA_Blob054:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00246E,$000060

; @region graphics sprite_tiles_0BEF66 $0BEF66 $0BEFE8
; 4 tiles, 128 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankA_Blob055:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0024D0,$000080

; @region graphics sprite_tiles_0BEFE8 $0BEFE8 $0BF00A
; 1 tiles, 32 bytes; 13 mapping records address this blob.
SpriteTiles_SharedBankA_Blob056:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002552,$000020

; @region graphics sprite_tiles_0BF00A $0BF00A $0BF02C
; 1 tiles, 32 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankA_Blob057:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002574,$000020

; @region graphics sprite_tiles_0BF02C $0BF02C $0BF06E
; 2 tiles, 64 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankA_Blob058:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002596,$000040

; @region graphics sprite_tiles_0BF06E $0BF06E $0BF0B0
; 2 tiles, 64 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankA_Blob059:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$0025D8,$000040

; @region graphics sprite_tiles_0BF0B0 $0BF0B0 $0BF1D2
; 9 tiles, 288 bytes; 13 mapping records address this blob.
SpriteTiles_SharedBankA_Blob060:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00261A,$000120

; @region graphics sprite_tiles_0BF1D2 $0BF1D2 $0BF2F4
; 9 tiles, 288 bytes; 43 mapping records address this blob.
SpriteTiles_SharedBankA_Blob061:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00273C,$000120

; @region graphics sprite_tiles_0BF2F4 $0BF2F4 $0BF416
; 9 tiles, 288 bytes; 21 mapping records address this blob.
SpriteTiles_SharedBankA_Blob062:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00285E,$000120

; @region graphics sprite_tiles_0BF416 $0BF416 $0BF4D8
; 6 tiles, 192 bytes; 34 mapping records address this blob.
SpriteTiles_SharedBankA_Blob063:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002980,$0000C0

; @region graphics sprite_tiles_0BF4D8 $0BF4D8 $0BF5FA
; 9 tiles, 288 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankA_Blob064:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002A42,$000120

; @region graphics sprite_tiles_0BF5FA $0BF5FA $0BF71C
; 9 tiles, 288 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankA_Blob065:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002B64,$000120

; @region graphics sprite_tiles_0BF71C $0BF71C $0BF83E
; 9 tiles, 288 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankA_Blob066:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002C86,$000120

; @region graphics sprite_tiles_0BF83E $0BF83E $0BF900
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankA_Blob067:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002DA8,$0000C0

; @region graphics sprite_tiles_0BF900 $0BF900 $0BFA22
; 9 tiles, 288 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankA_Blob068:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002E6A,$000120

; @region graphics sprite_tiles_0BFA22 $0BFA22 $0BFAE4
; 6 tiles, 192 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankA_Blob069:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$002F8C,$0000C0

; @region graphics sprite_tiles_0BFAE4 $0BFAE4 $0BFB06
; 1 tiles, 32 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankA_Blob070:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_a/bank.bin",$00304E,$000020

	dephase
