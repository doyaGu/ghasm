; 76 length-prefixed sprite tile blobs, 459 tiles in total, stored back to
; back at $0D0524-$0D3F1C.
;
; Confirmed format: a blob is a word byte length followed by that many bytes
; of 4bpp tile data. The loader at $001B86 reads the length with `move.w
; (a1)+,d1` and builds the VDP $93/$94 transfer length and $95/$96/$97 source
; address from it, so the prefix is a field the hardware path acts on, not a
; delimiter this module inferred.
;
; Confirmed extent: the cached-piece banks at $0CFDFC, $0BFB06 and $0D73B0
; hold a blob address in the second longword of each eight-byte cached-piece
; record, which `andi.l #$ffffff` masks to a bank address. 66 of the 76 blobs
; are addressed that way; the remaining 10 carry no reference anywhere in the
; ROM and are noted per region, because a bank that names them may simply not
; be recovered yet. The walk also lands on $0D3F1C exactly, so both the stride
; and the end of the bank rest on evidence rather than on a plausible-looking
; prefix at the start.
;
; All blob bodies are editable indexed pixels in one module atlas; bank.json
; retains the original length-prefix boundaries and atlas slice for each blob.
; @module shared_cached_sprite_tile_bank_c $0D0524 $0D3F1C
; @developer_asset assets/source/graphics_banks/shared_cached_sprite_tile_bank_c/bank.json $0D0524 $0D3F1C

	phase	$000D0524

; @region graphics sprite_tiles_0D0524 $0D0524 $0D0626
; 8 tiles, 256 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob001:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000002,$000100

; @region graphics sprite_tiles_0D0626 $0D0626 $0D0748
; 9 tiles, 288 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankC_Blob002:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000104,$000120

; @region graphics sprite_tiles_0D0748 $0D0748 $0D086A
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankC_Blob003:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000226,$000120

; @region graphics sprite_tiles_0D086A $0D086A $0D09EC
; 12 tiles, 384 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankC_Blob004:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000348,$000180

; @region graphics sprite_tiles_0D09EC $0D09EC $0D0AEE
; 8 tiles, 256 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankC_Blob005:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0004CA,$000100

; @region graphics sprite_tiles_0D0AEE $0D0AEE $0D0C70
; 12 tiles, 384 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankC_Blob006:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0005CC,$000180

; @region graphics sprite_tiles_0D0C70 $0D0C70 $0D0D92
; 9 tiles, 288 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankC_Blob007:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00074E,$000120

; @region graphics sprite_tiles_0D0D92 $0D0D92 $0D0DD4
; 2 tiles, 64 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankC_Blob008:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000870,$000040

; @region graphics sprite_tiles_0D0DD4 $0D0DD4 $0D0F56
; 12 tiles, 384 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankC_Blob009:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0008B2,$000180

; @region graphics sprite_tiles_0D0F56 $0D0F56 $0D10D8
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankC_Blob010:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000A34,$000180

; @region graphics sprite_tiles_0D10D8 $0D10D8 $0D11DA
; 8 tiles, 256 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankC_Blob011:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000BB6,$000100

; @region graphics sprite_tiles_0D11DA $0D11DA $0D135C
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankC_Blob012:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000CB8,$000180

; @region graphics sprite_tiles_0D135C $0D135C $0D155E
; 16 tiles, 512 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankC_Blob013:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$000E3A,$000200

; @region graphics sprite_tiles_0D155E $0D155E $0D16E0
; 12 tiles, 384 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankC_Blob014:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00103C,$000180

; @region graphics sprite_tiles_0D16E0 $0D16E0 $0D1862
; 12 tiles, 384 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankC_Blob015:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0011BE,$000180

; @region graphics sprite_tiles_0D1862 $0D1862 $0D19E4
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob016:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001340,$000180

; @region graphics sprite_tiles_0D19E4 $0D19E4 $0D1AE6
; 8 tiles, 256 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankC_Blob017:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0014C2,$000100

; @region graphics sprite_tiles_0D1AE6 $0D1AE6 $0D1BE8
; 8 tiles, 256 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankC_Blob018:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0015C4,$000100

; @region graphics sprite_tiles_0D1BE8 $0D1BE8 $0D1D6A
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankC_Blob019:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0016C6,$000180

; @region graphics sprite_tiles_0D1D6A $0D1D6A $0D1E2C
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankC_Blob020:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001848,$0000C0

; @region graphics sprite_tiles_0D1E2C $0D1E2C $0D1FAE
; 12 tiles, 384 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankC_Blob021:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00190A,$000180

; @region graphics sprite_tiles_0D1FAE $0D1FAE $0D2130
; 12 tiles, 384 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankC_Blob022:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001A8C,$000180

; @region graphics sprite_tiles_0D2130 $0D2130 $0D21F2
; 6 tiles, 192 bytes; 23 mapping records address this blob.
SpriteTiles_SharedBankC_Blob023:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001C0E,$0000C0

; @region graphics sprite_tiles_0D21F2 $0D21F2 $0D22B4
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankC_Blob024:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001CD0,$0000C0

; @region graphics sprite_tiles_0D22B4 $0D22B4 $0D2376
; 6 tiles, 192 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob025:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001D92,$0000C0

; @region graphics sprite_tiles_0D2376 $0D2376 $0D23F8
; 4 tiles, 128 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankC_Blob026:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001E54,$000080

; @region graphics sprite_tiles_0D23F8 $0D23F8 $0D24BA
; 6 tiles, 192 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob027:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001ED6,$0000C0

; @region graphics sprite_tiles_0D24BA $0D24BA $0D257C
; 6 tiles, 192 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob028:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$001F98,$0000C0

; @region graphics sprite_tiles_0D257C $0D257C $0D263E
; 6 tiles, 192 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob029:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00205A,$0000C0

; @region graphics sprite_tiles_0D263E $0D263E $0D26C0
; 4 tiles, 128 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob030:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00211C,$000080

; @region graphics sprite_tiles_0D26C0 $0D26C0 $0D2782
; 6 tiles, 192 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob031:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00219E,$0000C0

; @region graphics sprite_tiles_0D2782 $0D2782 $0D2844
; 6 tiles, 192 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob032:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002260,$0000C0

; @region graphics sprite_tiles_0D2844 $0D2844 $0D2906
; 6 tiles, 192 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob033:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002322,$0000C0

; @region graphics sprite_tiles_0D2906 $0D2906 $0D2988
; 4 tiles, 128 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob034:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0023E4,$000080

; @region graphics sprite_tiles_0D2988 $0D2988 $0D29EA
; 3 tiles, 96 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob035:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002466,$000060

; @region graphics sprite_tiles_0D29EA $0D29EA $0D2A6C
; 4 tiles, 128 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankC_Blob036:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0024C8,$000080

; @region graphics sprite_tiles_0D2A6C $0D2A6C $0D2AEE
; 4 tiles, 128 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob037:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00254A,$000080

; @region graphics sprite_tiles_0D2AEE $0D2AEE $0D2BB0
; 6 tiles, 192 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankC_Blob038:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0025CC,$0000C0

; @region graphics sprite_tiles_0D2BB0 $0D2BB0 $0D2C32
; 4 tiles, 128 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankC_Blob039:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00268E,$000080

; @region graphics sprite_tiles_0D2C32 $0D2C32 $0D2CF4
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankC_Blob040:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002710,$0000C0

; @region graphics sprite_tiles_0D2CF4 $0D2CF4 $0D2D56
; 3 tiles, 96 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankC_Blob041:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0027D2,$000060

; @region graphics sprite_tiles_0D2D56 $0D2D56 $0D2E78
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankC_Blob042:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002834,$000120

; @region graphics sprite_tiles_0D2E78 $0D2E78 $0D2F3A
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob043:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002956,$0000C0

; @region graphics sprite_tiles_0D2F3A $0D2F3A $0D2F9C
; 3 tiles, 96 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob044:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002A18,$000060

; @region graphics sprite_tiles_0D2F9C $0D2F9C $0D2FBE
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob045:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002A7A,$000020

; @region graphics sprite_tiles_0D2FBE $0D2FBE $0D30C0
; 8 tiles, 256 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankC_Blob046:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002A9C,$000100

; @region graphics sprite_tiles_0D30C0 $0D30C0 $0D30E2
; 1 tiles, 32 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankC_Blob047:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002B9E,$000020

; @region graphics sprite_tiles_0D30E2 $0D30E2 $0D3124
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob048:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002BC0,$000040

; @region graphics sprite_tiles_0D3124 $0D3124 $0D3226
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob049:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002C02,$000100

; @region graphics sprite_tiles_0D3226 $0D3226 $0D3248
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob050:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002D04,$000020

; @region graphics sprite_tiles_0D3248 $0D3248 $0D328A
; 2 tiles, 64 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob051:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002D26,$000040

; @region graphics sprite_tiles_0D328A $0D328A $0D338C
; 8 tiles, 256 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob052:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002D68,$000100

; @region graphics sprite_tiles_0D338C $0D338C $0D33CE
; 2 tiles, 64 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob053:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002E6A,$000040

; @region graphics sprite_tiles_0D33CE $0D33CE $0D3450
; 4 tiles, 128 bytes; 15 mapping records address this blob.
SpriteTiles_SharedBankC_Blob054:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002EAC,$000080

; @region graphics sprite_tiles_0D3450 $0D3450 $0D3492
; 2 tiles, 64 bytes; 15 mapping records address this blob.
SpriteTiles_SharedBankC_Blob055:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002F2E,$000040

; @region graphics sprite_tiles_0D3492 $0D3492 $0D34D4
; 2 tiles, 64 bytes; 15 mapping records address this blob.
SpriteTiles_SharedBankC_Blob056:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002F70,$000040

; @region graphics sprite_tiles_0D34D4 $0D34D4 $0D3536
; 3 tiles, 96 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob057:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$002FB2,$000060

; @region graphics sprite_tiles_0D3536 $0D3536 $0D3558
; 1 tiles, 32 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankC_Blob058:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003014,$000020

; @region graphics sprite_tiles_0D3558 $0D3558 $0D361A
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob059:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003036,$0000C0

; @region graphics sprite_tiles_0D361A $0D361A $0D36DC
; 6 tiles, 192 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankC_Blob060:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0030F8,$0000C0

; @region graphics sprite_tiles_0D36DC $0D36DC $0D36FE
; 1 tiles, 32 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankC_Blob061:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0031BA,$000020

; @region graphics sprite_tiles_0D36FE $0D36FE $0D37C0
; 6 tiles, 192 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankC_Blob062:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0031DC,$0000C0

; @region graphics sprite_tiles_0D37C0 $0D37C0 $0D38C2
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankC_Blob063:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00329E,$000100

; @region graphics sprite_tiles_0D38C2 $0D38C2 $0D39C4
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankC_Blob064:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0033A0,$000100

; @region graphics sprite_tiles_0D39C4 $0D39C4 $0D39E6
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankC_Blob065:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0034A2,$000020

; @region graphics sprite_tiles_0D39E6 $0D39E6 $0D3A28
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob066:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0034C4,$000040

; @region graphics sprite_tiles_0D3A28 $0D3A28 $0D3A4A
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob067:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003506,$000020

; @region graphics sprite_tiles_0D3A4A $0D3A4A $0D3ACC
; 4 tiles, 128 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankC_Blob068:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003528,$000080

; @region graphics sprite_tiles_0D3ACC $0D3ACC $0D3B4E
; 4 tiles, 128 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankC_Blob069:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0035AA,$000080

; @region graphics sprite_tiles_0D3B4E $0D3B4E $0D3BD0
; 4 tiles, 128 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankC_Blob070:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$00362C,$000080

; @region graphics sprite_tiles_0D3BD0 $0D3BD0 $0D3C52
; 4 tiles, 128 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankC_Blob071:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0036AE,$000080

; @region graphics sprite_tiles_0D3C52 $0D3C52 $0D3CD4
; 4 tiles, 128 bytes; no reference to this blob exists anywhere in the ROM.
SpriteTiles_SharedBankC_Blob072:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003730,$000080

; @region graphics sprite_tiles_0D3CD4 $0D3CD4 $0D3D56
; 4 tiles, 128 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankC_Blob073:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0037B2,$000080

; @region graphics sprite_tiles_0D3D56 $0D3D56 $0D3E18
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob074:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003834,$0000C0

; @region graphics sprite_tiles_0D3E18 $0D3E18 $0D3E9A
; 4 tiles, 128 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankC_Blob075:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$0038F6,$000080

; @region graphics sprite_tiles_0D3E9A $0D3E9A $0D3F1C
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankC_Blob076:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_c/bank.bin",$003978,$000080

	dephase
