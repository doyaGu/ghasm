; 325 length-prefixed sprite tile blobs, 1993 tiles in total, stored back to
; back at $0C0252-$0CFDFC.
;
; Confirmed format: a blob is a word byte length followed by that many bytes
; of 4bpp tile data. The loader at $001B86 reads the length with `move.w
; (a1)+,d1` and builds the VDP $93/$94 transfer length and $95/$96/$97 source
; address from it, so the prefix is a field the hardware path acts on, not a
; delimiter this module inferred.
;
; Confirmed extent: the shared cached-piece animation bank
; hold a blob address in the second longword of each eight-byte cached-piece
; record, which `andi.l #$ffffff` masks to a bank address. All 325 blobs are
; addressed that way. The walk also lands on $0CFDFC exactly, so both the
; stride and the end of the bank rest on evidence rather than on a
; plausible-looking prefix at the start.
;
; All blob bodies are editable indexed pixels in one module atlas; bank.json
; retains the original length-prefix boundaries and atlas slice for each blob.
; @module shared_cached_sprite_tile_bank_b $0C0252 $0CFDFC
; @developer_asset assets/source/graphics_banks/shared_cached_sprite_tile_bank_b/bank.json $0C0252 $0CFDFC

	phase	$000C0252

; @region graphics sprite_tiles_0C0252 $0C0252 $0C03D4
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob001:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000002,$000180

; @region graphics sprite_tiles_0C03D4 $0C03D4 $0C04F6
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob002:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000184,$000120

; @region graphics sprite_tiles_0C04F6 $0C04F6 $0C0518
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob003:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0002A6,$000020

; @region graphics sprite_tiles_0C0518 $0C0518 $0C05DA
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob004:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0002C8,$0000C0

; @region graphics sprite_tiles_0C05DA $0C05DA $0C069C
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob005:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00038A,$0000C0

; @region graphics sprite_tiles_0C069C $0C069C $0C075E
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob006:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00044C,$0000C0

; @region graphics sprite_tiles_0C075E $0C075E $0C0780
; 1 tiles, 32 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob007:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00050E,$000020

; @region graphics sprite_tiles_0C0780 $0C0780 $0C0982
; 16 tiles, 512 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob008:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000530,$000200

; @region graphics sprite_tiles_0C0982 $0C0982 $0C0B84
; 16 tiles, 512 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob009:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000732,$000200

; @region graphics sprite_tiles_0C0B84 $0C0B84 $0C0BA6
; 1 tiles, 32 bytes; 19 mapping records address this blob.
SpriteTiles_SharedBankB_Blob010:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000934,$000020

; @region graphics sprite_tiles_0C0BA6 $0C0BA6 $0C0D28
; 12 tiles, 384 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankB_Blob011:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000956,$000180

; @region graphics sprite_tiles_0C0D28 $0C0D28 $0C0F2A
; 16 tiles, 512 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob012:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000AD8,$000200

; @region graphics sprite_tiles_0C0F2A $0C0F2A $0C0FAC
; 4 tiles, 128 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob013:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000CDA,$000080

; @region graphics sprite_tiles_0C0FAC $0C0FAC $0C112E
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob014:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000D5C,$000180

; @region graphics sprite_tiles_0C112E $0C112E $0C11F0
; 6 tiles, 192 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob015:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000EDE,$0000C0

; @region graphics sprite_tiles_0C11F0 $0C11F0 $0C1232
; 2 tiles, 64 bytes; 26 mapping records address this blob.
SpriteTiles_SharedBankB_Blob016:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000FA0,$000040

; @region graphics sprite_tiles_0C1232 $0C1232 $0C13B4
; 12 tiles, 384 bytes; 26 mapping records address this blob.
SpriteTiles_SharedBankB_Blob017:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$000FE2,$000180

; @region graphics sprite_tiles_0C13B4 $0C13B4 $0C1476
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob018:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001164,$0000C0

; @region graphics sprite_tiles_0C1476 $0C1476 $0C14F8
; 4 tiles, 128 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob019:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001226,$000080

; @region graphics sprite_tiles_0C14F8 $0C14F8 $0C167A
; 12 tiles, 384 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob020:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0012A8,$000180

; @region graphics sprite_tiles_0C167A $0C167A $0C16FC
; 4 tiles, 128 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob021:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00142A,$000080

; @region graphics sprite_tiles_0C16FC $0C16FC $0C17FE
; 8 tiles, 256 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob022:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0014AC,$000100

; @region graphics sprite_tiles_0C17FE $0C17FE $0C1820
; 1 tiles, 32 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob023:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0015AE,$000020

; @region graphics sprite_tiles_0C1820 $0C1820 $0C19A2
; 12 tiles, 384 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob024:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0015D0,$000180

; @region graphics sprite_tiles_0C19A2 $0C19A2 $0C1A24
; 4 tiles, 128 bytes; 13 mapping records address this blob.
SpriteTiles_SharedBankB_Blob025:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001752,$000080

; @region graphics sprite_tiles_0C1A24 $0C1A24 $0C1BA6
; 12 tiles, 384 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankB_Blob026:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0017D4,$000180

; @region graphics sprite_tiles_0C1BA6 $0C1BA6 $0C1C28
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob027:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001956,$000080

; @region graphics sprite_tiles_0C1C28 $0C1C28 $0C1E2A
; 16 tiles, 512 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob028:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0019D8,$000200

; @region graphics sprite_tiles_0C1E2A $0C1E2A $0C1EEC
; 6 tiles, 192 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob029:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001BDA,$0000C0

; @region graphics sprite_tiles_0C1EEC $0C1EEC $0C206E
; 12 tiles, 384 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob030:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001C9C,$000180

; @region graphics sprite_tiles_0C206E $0C206E $0C2130
; 6 tiles, 192 bytes; 20 mapping records address this blob.
SpriteTiles_SharedBankB_Blob031:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001E1E,$0000C0

; @region graphics sprite_tiles_0C2130 $0C2130 $0C21B2
; 4 tiles, 128 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob032:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001EE0,$000080

; @region graphics sprite_tiles_0C21B2 $0C21B2 $0C21D4
; 1 tiles, 32 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob033:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001F62,$000020

; @region graphics sprite_tiles_0C21D4 $0C21D4 $0C22F6
; 9 tiles, 288 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob034:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$001F84,$000120

; @region graphics sprite_tiles_0C22F6 $0C22F6 $0C2338
; 2 tiles, 64 bytes; 22 mapping records address this blob.
SpriteTiles_SharedBankB_Blob035:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0020A6,$000040

; @region graphics sprite_tiles_0C2338 $0C2338 $0C24BA
; 12 tiles, 384 bytes; 22 mapping records address this blob.
SpriteTiles_SharedBankB_Blob036:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0020E8,$000180

; @region graphics sprite_tiles_0C24BA $0C24BA $0C24FC
; 2 tiles, 64 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob037:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00226A,$000040

; @region graphics sprite_tiles_0C24FC $0C24FC $0C255E
; 3 tiles, 96 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob038:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0022AC,$000060

; @region graphics sprite_tiles_0C255E $0C255E $0C26E0
; 12 tiles, 384 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob039:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00230E,$000180

; @region graphics sprite_tiles_0C26E0 $0C26E0 $0C2702
; 1 tiles, 32 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob040:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002490,$000020

; @region graphics sprite_tiles_0C2702 $0C2702 $0C2724
; 1 tiles, 32 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob041:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0024B2,$000020

; @region graphics sprite_tiles_0C2724 $0C2724 $0C28A6
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob042:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0024D4,$000180

; @region graphics sprite_tiles_0C28A6 $0C28A6 $0C2AA8
; 16 tiles, 512 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob043:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002656,$000200

; @region graphics sprite_tiles_0C2AA8 $0C2AA8 $0C2C2A
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob044:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002858,$000180

; @region graphics sprite_tiles_0C2C2A $0C2C2A $0C2D4C
; 9 tiles, 288 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankB_Blob045:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0029DA,$000120

; @region graphics sprite_tiles_0C2D4C $0C2D4C $0C2D6E
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob046:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002AFC,$000020

; @region graphics sprite_tiles_0C2D6E $0C2D6E $0C2E90
; 9 tiles, 288 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob047:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002B1E,$000120

; @region graphics sprite_tiles_0C2E90 $0C2E90 $0C2F12
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob048:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002C40,$000080

; @region graphics sprite_tiles_0C2F12 $0C2F12 $0C2F54
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob049:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002CC2,$000040

; @region graphics sprite_tiles_0C2F54 $0C2F54 $0C3076
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob050:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002D04,$000120

; @region graphics sprite_tiles_0C3076 $0C3076 $0C3178
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob051:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002E26,$000100

; @region graphics sprite_tiles_0C3178 $0C3178 $0C327A
; 8 tiles, 256 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob052:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$002F28,$000100

; @region graphics sprite_tiles_0C327A $0C327A $0C339C
; 9 tiles, 288 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob053:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00302A,$000120

; @region graphics sprite_tiles_0C339C $0C339C $0C33BE
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob054:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00314C,$000020

; @region graphics sprite_tiles_0C33BE $0C33BE $0C3440
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob055:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00316E,$000080

; @region graphics sprite_tiles_0C3440 $0C3440 $0C3482
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob056:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0031F0,$000040

; @region graphics sprite_tiles_0C3482 $0C3482 $0C3584
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob057:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003232,$000100

; @region graphics sprite_tiles_0C3584 $0C3584 $0C35C6
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob058:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003334,$000040

; @region graphics sprite_tiles_0C35C6 $0C35C6 $0C3688
; 6 tiles, 192 bytes; 28 mapping records address this blob.
SpriteTiles_SharedBankB_Blob059:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003376,$0000C0

; @region graphics sprite_tiles_0C3688 $0C3688 $0C374A
; 6 tiles, 192 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob060:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003438,$0000C0

; @region graphics sprite_tiles_0C374A $0C374A $0C37CC
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob061:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0034FA,$000080

; @region graphics sprite_tiles_0C37CC $0C37CC $0C38CE
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob062:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00357C,$000100

; @region graphics sprite_tiles_0C38CE $0C38CE $0C3990
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob063:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00367E,$0000C0

; @region graphics sprite_tiles_0C3990 $0C3990 $0C3A12
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob064:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003740,$000080

; @region graphics sprite_tiles_0C3A12 $0C3A12 $0C3AD4
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob065:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0037C2,$0000C0

; @region graphics sprite_tiles_0C3AD4 $0C3AD4 $0C3B16
; 2 tiles, 64 bytes; 31 mapping records address this blob.
SpriteTiles_SharedBankB_Blob066:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003884,$000040

; @region graphics sprite_tiles_0C3B16 $0C3B16 $0C3BD8
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob067:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0038C6,$0000C0

; @region graphics sprite_tiles_0C3BD8 $0C3BD8 $0C3CFA
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob068:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003988,$000120

; @region graphics sprite_tiles_0C3CFA $0C3CFA $0C3DBC
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob069:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003AAA,$0000C0

; @region graphics sprite_tiles_0C3DBC $0C3DBC $0C3E3E
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob070:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003B6C,$000080

; @region graphics sprite_tiles_0C3E3E $0C3E3E $0C3F00
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob071:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003BEE,$0000C0

; @region graphics sprite_tiles_0C3F00 $0C3F00 $0C3FC2
; 6 tiles, 192 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob072:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003CB0,$0000C0

; @region graphics sprite_tiles_0C3FC2 $0C3FC2 $0C40C4
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob073:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003D72,$000100

; @region graphics sprite_tiles_0C40C4 $0C40C4 $0C41E6
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob074:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003E74,$000120

; @region graphics sprite_tiles_0C41E6 $0C41E6 $0C42A8
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob075:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$003F96,$0000C0

; @region graphics sprite_tiles_0C42A8 $0C42A8 $0C43CA
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob076:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004058,$000120

; @region graphics sprite_tiles_0C43CA $0C43CA $0C444C
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob077:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00417A,$000080

; @region graphics sprite_tiles_0C444C $0C444C $0C44CE
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob078:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0041FC,$000080

; @region graphics sprite_tiles_0C44CE $0C44CE $0C46D0
; 16 tiles, 512 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob079:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00427E,$000200

; @region graphics sprite_tiles_0C46D0 $0C46D0 $0C47D2
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob080:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004480,$000100

; @region graphics sprite_tiles_0C47D2 $0C47D2 $0C4814
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob081:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004582,$000040

; @region graphics sprite_tiles_0C4814 $0C4814 $0C4996
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob082:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0045C4,$000180

; @region graphics sprite_tiles_0C4996 $0C4996 $0C4A98
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob083:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004746,$000100

; @region graphics sprite_tiles_0C4A98 $0C4A98 $0C4B1A
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob084:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004848,$000080

; @region graphics sprite_tiles_0C4B1A $0C4B1A $0C4B3C
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob085:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0048CA,$000020

; @region graphics sprite_tiles_0C4B3C $0C4B3C $0C4C5E
; 9 tiles, 288 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob086:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0048EC,$000120

; @region graphics sprite_tiles_0C4C5E $0C4C5E $0C4D60
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob087:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004A0E,$000100

; @region graphics sprite_tiles_0C4D60 $0C4D60 $0C4DE2
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob088:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004B10,$000080

; @region graphics sprite_tiles_0C4DE2 $0C4DE2 $0C4E04
; 1 tiles, 32 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob089:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004B92,$000020

; @region graphics sprite_tiles_0C4E04 $0C4E04 $0C4E46
; 2 tiles, 64 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob090:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004BB4,$000040

; @region graphics sprite_tiles_0C4E46 $0C4E46 $0C4FC8
; 12 tiles, 384 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob091:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004BF6,$000180

; @region graphics sprite_tiles_0C4FC8 $0C4FC8 $0C50CA
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob092:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004D78,$000100

; @region graphics sprite_tiles_0C50CA $0C50CA $0C51EC
; 9 tiles, 288 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob093:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004E7A,$000120

; @region graphics sprite_tiles_0C51EC $0C51EC $0C52AE
; 6 tiles, 192 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob094:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$004F9C,$0000C0

; @region graphics sprite_tiles_0C52AE $0C52AE $0C53D0
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob095:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00505E,$000120

; @region graphics sprite_tiles_0C53D0 $0C53D0 $0C5452
; 4 tiles, 128 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob096:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005180,$000080

; @region graphics sprite_tiles_0C5452 $0C5452 $0C55D4
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob097:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005202,$000180

; @region graphics sprite_tiles_0C55D4 $0C55D4 $0C5656
; 4 tiles, 128 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob098:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005384,$000080

; @region graphics sprite_tiles_0C5656 $0C5656 $0C5678
; 1 tiles, 32 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob099:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005406,$000020

; @region graphics sprite_tiles_0C5678 $0C5678 $0C579A
; 9 tiles, 288 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob100:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005428,$000120

; @region graphics sprite_tiles_0C579A $0C579A $0C589C
; 8 tiles, 256 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob101:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00554A,$000100

; @region graphics sprite_tiles_0C589C $0C589C $0C59BE
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob102:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00564C,$000120

; @region graphics sprite_tiles_0C59BE $0C59BE $0C5A00
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob103:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00576E,$000040

; @region graphics sprite_tiles_0C5A00 $0C5A00 $0C5A82
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob104:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0057B0,$000080

; @region graphics sprite_tiles_0C5A82 $0C5A82 $0C5B84
; 8 tiles, 256 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankB_Blob105:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005832,$000100

; @region graphics sprite_tiles_0C5B84 $0C5B84 $0C5D86
; 16 tiles, 512 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob106:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005934,$000200

; @region graphics sprite_tiles_0C5D86 $0C5D86 $0C5F88
; 16 tiles, 512 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob107:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005B36,$000200

; @region graphics sprite_tiles_0C5F88 $0C5F88 $0C60AA
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob108:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005D38,$000120

; @region graphics sprite_tiles_0C60AA $0C60AA $0C616C
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob109:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005E5A,$0000C0

; @region graphics sprite_tiles_0C616C $0C616C $0C61EE
; 4 tiles, 128 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob110:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005F1C,$000080

; @region graphics sprite_tiles_0C61EE $0C61EE $0C6370
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob111:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$005F9E,$000180

; @region graphics sprite_tiles_0C6370 $0C6370 $0C6432
; 6 tiles, 192 bytes; 80 mapping records address this blob.
SpriteTiles_SharedBankB_Blob112:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006120,$0000C0

; @region graphics sprite_tiles_0C6432 $0C6432 $0C64F4
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob113:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0061E2,$0000C0

; @region graphics sprite_tiles_0C64F4 $0C64F4 $0C65B6
; 6 tiles, 192 bytes; 22 mapping records address this blob.
SpriteTiles_SharedBankB_Blob114:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0062A4,$0000C0

; @region graphics sprite_tiles_0C65B6 $0C65B6 $0C6678
; 6 tiles, 192 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankB_Blob115:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006366,$0000C0

; @region graphics sprite_tiles_0C6678 $0C6678 $0C673A
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob116:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006428,$0000C0

; @region graphics sprite_tiles_0C673A $0C673A $0C67FC
; 6 tiles, 192 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankB_Blob117:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0064EA,$0000C0

; @region graphics sprite_tiles_0C67FC $0C67FC $0C68BE
; 6 tiles, 192 bytes; 18 mapping records address this blob.
SpriteTiles_SharedBankB_Blob118:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0065AC,$0000C0

; @region graphics sprite_tiles_0C68BE $0C68BE $0C69C0
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob119:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00666E,$000100

; @region graphics sprite_tiles_0C69C0 $0C69C0 $0C6A02
; 2 tiles, 64 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob120:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006770,$000040

; @region graphics sprite_tiles_0C6A02 $0C6A02 $0C6AC4
; 6 tiles, 192 bytes; 12 mapping records address this blob.
SpriteTiles_SharedBankB_Blob121:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0067B2,$0000C0

; @region graphics sprite_tiles_0C6AC4 $0C6AC4 $0C6C46
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob122:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006874,$000180

; @region graphics sprite_tiles_0C6C46 $0C6C46 $0C6C68
; 1 tiles, 32 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob123:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0069F6,$000020

; @region graphics sprite_tiles_0C6C68 $0C6C68 $0C6CAA
; 2 tiles, 64 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob124:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006A18,$000040

; @region graphics sprite_tiles_0C6CAA $0C6CAA $0C6D2C
; 4 tiles, 128 bytes; 17 mapping records address this blob.
SpriteTiles_SharedBankB_Blob125:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006A5A,$000080

; @region graphics sprite_tiles_0C6D2C $0C6D2C $0C6EAE
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob126:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006ADC,$000180

; @region graphics sprite_tiles_0C6EAE $0C6EAE $0C6ED0
; 1 tiles, 32 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankB_Blob127:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006C5E,$000020

; @region graphics sprite_tiles_0C6ED0 $0C6ED0 $0C6F12
; 2 tiles, 64 bytes; 26 mapping records address this blob.
SpriteTiles_SharedBankB_Blob128:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006C80,$000040

; @region graphics sprite_tiles_0C6F12 $0C6F12 $0C6FD4
; 6 tiles, 192 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob129:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006CC2,$0000C0

; @region graphics sprite_tiles_0C6FD4 $0C6FD4 $0C6FF6
; 1 tiles, 32 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankB_Blob130:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006D84,$000020

; @region graphics sprite_tiles_0C6FF6 $0C6FF6 $0C7038
; 2 tiles, 64 bytes; 29 mapping records address this blob.
SpriteTiles_SharedBankB_Blob131:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006DA6,$000040

; @region graphics sprite_tiles_0C7038 $0C7038 $0C70FA
; 6 tiles, 192 bytes; 26 mapping records address this blob.
SpriteTiles_SharedBankB_Blob132:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006DE8,$0000C0

; @region graphics sprite_tiles_0C70FA $0C70FA $0C717C
; 4 tiles, 128 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob133:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006EAA,$000080

; @region graphics sprite_tiles_0C717C $0C717C $0C723E
; 6 tiles, 192 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob134:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006F2C,$0000C0

; @region graphics sprite_tiles_0C723E $0C723E $0C7280
; 2 tiles, 64 bytes; 22 mapping records address this blob.
SpriteTiles_SharedBankB_Blob135:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$006FEE,$000040

; @region graphics sprite_tiles_0C7280 $0C7280 $0C7342
; 6 tiles, 192 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankB_Blob136:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007030,$0000C0

; @region graphics sprite_tiles_0C7342 $0C7342 $0C7464
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob137:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0070F2,$000120

; @region graphics sprite_tiles_0C7464 $0C7464 $0C74C6
; 3 tiles, 96 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob138:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007214,$000060

; @region graphics sprite_tiles_0C74C6 $0C74C6 $0C7508
; 2 tiles, 64 bytes; 17 mapping records address this blob.
SpriteTiles_SharedBankB_Blob139:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007276,$000040

; @region graphics sprite_tiles_0C7508 $0C7508 $0C768A
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob140:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0072B8,$000180

; @region graphics sprite_tiles_0C768A $0C768A $0C77AC
; 9 tiles, 288 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob141:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00743A,$000120

; @region graphics sprite_tiles_0C77AC $0C77AC $0C786E
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob142:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00755C,$0000C0

; @region graphics sprite_tiles_0C786E $0C786E $0C78F0
; 4 tiles, 128 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob143:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00761E,$000080

; @region graphics sprite_tiles_0C78F0 $0C78F0 $0C79B2
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob144:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0076A0,$0000C0

; @region graphics sprite_tiles_0C79B2 $0C79B2 $0C7B34
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob145:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007762,$000180

; @region graphics sprite_tiles_0C7B34 $0C7B34 $0C7B96
; 3 tiles, 96 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob146:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0078E4,$000060

; @region graphics sprite_tiles_0C7B96 $0C7B96 $0C7D18
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob147:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007946,$000180

; @region graphics sprite_tiles_0C7D18 $0C7D18 $0C7D5A
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob148:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007AC8,$000040

; @region graphics sprite_tiles_0C7D5A $0C7D5A $0C7EDC
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob149:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007B0A,$000180

; @region graphics sprite_tiles_0C7EDC $0C7EDC $0C805E
; 12 tiles, 384 bytes; 42 mapping records address this blob.
SpriteTiles_SharedBankB_Blob150:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007C8C,$000180

; @region graphics sprite_tiles_0C805E $0C805E $0C8120
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob151:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007E0E,$0000C0

; @region graphics sprite_tiles_0C8120 $0C8120 $0C81A2
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob152:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007ED0,$000080

; @region graphics sprite_tiles_0C81A2 $0C81A2 $0C8324
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob153:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$007F52,$000180

; @region graphics sprite_tiles_0C8324 $0C8324 $0C8346
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob154:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0080D4,$000020

; @region graphics sprite_tiles_0C8346 $0C8346 $0C8408
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob155:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0080F6,$0000C0

; @region graphics sprite_tiles_0C8408 $0C8408 $0C852A
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob156:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0081B8,$000120

; @region graphics sprite_tiles_0C852A $0C852A $0C85EC
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob157:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0082DA,$0000C0

; @region graphics sprite_tiles_0C85EC $0C85EC $0C860E
; 1 tiles, 32 bytes; 24 mapping records address this blob.
SpriteTiles_SharedBankB_Blob158:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00839C,$000020

; @region graphics sprite_tiles_0C860E $0C860E $0C8790
; 12 tiles, 384 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob159:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0083BE,$000180

; @region graphics sprite_tiles_0C8790 $0C8790 $0C87D2
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob160:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008540,$000040

; @region graphics sprite_tiles_0C87D2 $0C87D2 $0C88F4
; 9 tiles, 288 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob161:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008582,$000120

; @region graphics sprite_tiles_0C88F4 $0C88F4 $0C89B6
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob162:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0086A4,$0000C0

; @region graphics sprite_tiles_0C89B6 $0C89B6 $0C8BB8
; 16 tiles, 512 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob163:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008766,$000200

; @region graphics sprite_tiles_0C8BB8 $0C8BB8 $0C8BFA
; 2 tiles, 64 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob164:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008968,$000040

; @region graphics sprite_tiles_0C8BFA $0C8BFA $0C8C7C
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob165:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0089AA,$000080

; @region graphics sprite_tiles_0C8C7C $0C8C7C $0C8DFE
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob166:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008A2C,$000180

; @region graphics sprite_tiles_0C8DFE $0C8DFE $0C8E80
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob167:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008BAE,$000080

; @region graphics sprite_tiles_0C8E80 $0C8E80 $0C8FA2
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob168:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008C30,$000120

; @region graphics sprite_tiles_0C8FA2 $0C8FA2 $0C8FE4
; 2 tiles, 64 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob169:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008D52,$000040

; @region graphics sprite_tiles_0C8FE4 $0C8FE4 $0C9046
; 3 tiles, 96 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob170:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008D94,$000060

; @region graphics sprite_tiles_0C9046 $0C9046 $0C9168
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob171:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008DF6,$000120

; @region graphics sprite_tiles_0C9168 $0C9168 $0C918A
; 1 tiles, 32 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob172:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008F18,$000020

; @region graphics sprite_tiles_0C918A $0C918A $0C920C
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob173:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008F3A,$000080

; @region graphics sprite_tiles_0C920C $0C920C $0C932E
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob174:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$008FBC,$000120

; @region graphics sprite_tiles_0C932E $0C932E $0C93B0
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob175:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0090DE,$000080

; @region graphics sprite_tiles_0C93B0 $0C93B0 $0C94B2
; 8 tiles, 256 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob176:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009160,$000100

; @region graphics sprite_tiles_0C94B2 $0C94B2 $0C9574
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob177:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009262,$0000C0

; @region graphics sprite_tiles_0C9574 $0C9574 $0C95D6
; 3 tiles, 96 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob178:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009324,$000060

; @region graphics sprite_tiles_0C95D6 $0C95D6 $0C96D8
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob179:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009386,$000100

; @region graphics sprite_tiles_0C96D8 $0C96D8 $0C97DA
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob180:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009488,$000100

; @region graphics sprite_tiles_0C97DA $0C97DA $0C989C
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob181:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00958A,$0000C0

; @region graphics sprite_tiles_0C989C $0C989C $0C995E
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob182:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00964C,$0000C0

; @region graphics sprite_tiles_0C995E $0C995E $0C9A20
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob183:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00970E,$0000C0

; @region graphics sprite_tiles_0C9A20 $0C9A20 $0C9AE2
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob184:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$0097D0,$0000C0

; @region graphics sprite_tiles_0C9AE2 $0C9AE2 $0C9BA4
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob185:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009892,$0000C0

; @region graphics sprite_tiles_0C9BA4 $0C9BA4 $0C9CA6
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob186:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009954,$000100

; @region graphics sprite_tiles_0C9CA6 $0C9CA6 $0C9D68
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob187:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009A56,$0000C0

; @region graphics sprite_tiles_0C9D68 $0C9D68 $0C9E2A
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob188:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009B18,$0000C0

; @region graphics sprite_tiles_0C9E2A $0C9E2A $0C9FAC
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob189:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009BDA,$000180

; @region graphics sprite_tiles_0C9FAC $0C9FAC $0CA12E
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob190:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009D5C,$000180

; @region graphics sprite_tiles_0CA12E $0CA12E $0CA1F0
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob191:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009EDE,$0000C0

; @region graphics sprite_tiles_0CA1F0 $0CA1F0 $0CA2F2
; 8 tiles, 256 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob192:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$009FA0,$000100

; @region graphics sprite_tiles_0CA2F2 $0CA2F2 $0CA374
; 4 tiles, 128 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob193:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A0A2,$000080

; @region graphics sprite_tiles_0CA374 $0CA374 $0CA3F6
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob194:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A124,$000080

; @region graphics sprite_tiles_0CA3F6 $0CA3F6 $0CA4F8
; 8 tiles, 256 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob195:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A1A6,$000100

; @region graphics sprite_tiles_0CA4F8 $0CA4F8 $0CA53A
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob196:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A2A8,$000040

; @region graphics sprite_tiles_0CA53A $0CA53A $0CA57C
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob197:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A2EA,$000040

; @region graphics sprite_tiles_0CA57C $0CA57C $0CA63E
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob198:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A32C,$0000C0

; @region graphics sprite_tiles_0CA63E $0CA63E $0CA6C0
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob199:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A3EE,$000080

; @region graphics sprite_tiles_0CA6C0 $0CA6C0 $0CA842
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob200:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A470,$000180

; @region graphics sprite_tiles_0CA842 $0CA842 $0CA904
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob201:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A5F2,$0000C0

; @region graphics sprite_tiles_0CA904 $0CA904 $0CAA86
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob202:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A6B4,$000180

; @region graphics sprite_tiles_0CAA86 $0CAA86 $0CAAA8
; 1 tiles, 32 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob203:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A836,$000020

; @region graphics sprite_tiles_0CAAA8 $0CAAA8 $0CACAA
; 16 tiles, 512 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob204:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00A858,$000200

; @region graphics sprite_tiles_0CACAA $0CACAA $0CADCC
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob205:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AA5A,$000120

; @region graphics sprite_tiles_0CADCC $0CADCC $0CAE8E
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob206:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AB7C,$0000C0

; @region graphics sprite_tiles_0CAE8E $0CAE8E $0CAEF0
; 3 tiles, 96 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob207:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AC3E,$000060

; @region graphics sprite_tiles_0CAEF0 $0CAEF0 $0CAFB2
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob208:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00ACA0,$0000C0

; @region graphics sprite_tiles_0CAFB2 $0CAFB2 $0CB074
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob209:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AD62,$0000C0

; @region graphics sprite_tiles_0CB074 $0CB074 $0CB0B6
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob210:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AE24,$000040

; @region graphics sprite_tiles_0CB0B6 $0CB0B6 $0CB0D8
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob211:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AE66,$000020

; @region graphics sprite_tiles_0CB0D8 $0CB0D8 $0CB11A
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob212:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AE88,$000040

; @region graphics sprite_tiles_0CB11A $0CB11A $0CB29C
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob213:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00AECA,$000180

; @region graphics sprite_tiles_0CB29C $0CB29C $0CB31E
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob214:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B04C,$000080

; @region graphics sprite_tiles_0CB31E $0CB31E $0CB360
; 2 tiles, 64 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob215:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B0CE,$000040

; @region graphics sprite_tiles_0CB360 $0CB360 $0CB4E2
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob216:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B110,$000180

; @region graphics sprite_tiles_0CB4E2 $0CB4E2 $0CB524
; 2 tiles, 64 bytes; 9 mapping records address this blob.
SpriteTiles_SharedBankB_Blob217:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B292,$000040

; @region graphics sprite_tiles_0CB524 $0CB524 $0CB566
; 2 tiles, 64 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob218:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B2D4,$000040

; @region graphics sprite_tiles_0CB566 $0CB566 $0CB5A8
; 2 tiles, 64 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob219:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B316,$000040

; @region graphics sprite_tiles_0CB5A8 $0CB5A8 $0CB5CA
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob220:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B358,$000020

; @region graphics sprite_tiles_0CB5CA $0CB5CA $0CB5EC
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob221:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B37A,$000020

; @region graphics sprite_tiles_0CB5EC $0CB5EC $0CB60E
; 1 tiles, 32 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob222:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B39C,$000020

; @region graphics sprite_tiles_0CB60E $0CB60E $0CB650
; 2 tiles, 64 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankB_Blob223:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B3BE,$000040

; @region graphics sprite_tiles_0CB650 $0CB650 $0CB672
; 1 tiles, 32 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob224:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B400,$000020

; @region graphics sprite_tiles_0CB672 $0CB672 $0CB794
; 9 tiles, 288 bytes; 20 mapping records address this blob.
SpriteTiles_SharedBankB_Blob225:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B422,$000120

; @region graphics sprite_tiles_0CB794 $0CB794 $0CB8B6
; 9 tiles, 288 bytes; 8 mapping records address this blob.
SpriteTiles_SharedBankB_Blob226:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B544,$000120

; @region graphics sprite_tiles_0CB8B6 $0CB8B6 $0CB9D8
; 9 tiles, 288 bytes; 14 mapping records address this blob.
SpriteTiles_SharedBankB_Blob227:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B666,$000120

; @region graphics sprite_tiles_0CB9D8 $0CB9D8 $0CB9FA
; 1 tiles, 32 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob228:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B788,$000020

; @region graphics sprite_tiles_0CB9FA $0CB9FA $0CBA3C
; 2 tiles, 64 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob229:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B7AA,$000040

; @region graphics sprite_tiles_0CBA3C $0CBA3C $0CBAFE
; 6 tiles, 192 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob230:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B7EC,$0000C0

; @region graphics sprite_tiles_0CBAFE $0CBAFE $0CBB40
; 2 tiles, 64 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob231:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B8AE,$000040

; @region graphics sprite_tiles_0CBB40 $0CBB40 $0CBC62
; 9 tiles, 288 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob232:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00B8F0,$000120

; @region graphics sprite_tiles_0CBC62 $0CBC62 $0CBCE4
; 4 tiles, 128 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob233:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BA12,$000080

; @region graphics sprite_tiles_0CBCE4 $0CBCE4 $0CBE06
; 9 tiles, 288 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob234:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BA94,$000120

; @region graphics sprite_tiles_0CBE06 $0CBE06 $0CBE88
; 4 tiles, 128 bytes; 24 mapping records address this blob.
SpriteTiles_SharedBankB_Blob235:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BBB6,$000080

; @region graphics sprite_tiles_0CBE88 $0CBE88 $0CBFAA
; 9 tiles, 288 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob236:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BC38,$000120

; @region graphics sprite_tiles_0CBFAA $0CBFAA $0CBFEC
; 2 tiles, 64 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob237:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BD5A,$000040

; @region graphics sprite_tiles_0CBFEC $0CBFEC $0CC10E
; 9 tiles, 288 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob238:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BD9C,$000120

; @region graphics sprite_tiles_0CC10E $0CC10E $0CC150
; 2 tiles, 64 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob239:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BEBE,$000040

; @region graphics sprite_tiles_0CC150 $0CC150 $0CC172
; 1 tiles, 32 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankB_Blob240:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BF00,$000020

; @region graphics sprite_tiles_0CC172 $0CC172 $0CC294
; 9 tiles, 288 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankB_Blob241:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00BF22,$000120

; @region graphics sprite_tiles_0CC294 $0CC294 $0CC416
; 12 tiles, 384 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob242:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C044,$000180

; @region graphics sprite_tiles_0CC416 $0CC416 $0CC498
; 4 tiles, 128 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob243:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C1C6,$000080

; @region graphics sprite_tiles_0CC498 $0CC498 $0CC59A
; 8 tiles, 256 bytes; 28 mapping records address this blob.
SpriteTiles_SharedBankB_Blob244:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C248,$000100

; @region graphics sprite_tiles_0CC59A $0CC59A $0CC5BC
; 1 tiles, 32 bytes; 46 mapping records address this blob.
SpriteTiles_SharedBankB_Blob245:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C34A,$000020

; @region graphics sprite_tiles_0CC5BC $0CC5BC $0CC6BE
; 8 tiles, 256 bytes; 18 mapping records address this blob.
SpriteTiles_SharedBankB_Blob246:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C36C,$000100

; @region graphics sprite_tiles_0CC6BE $0CC6BE $0CC7E0
; 9 tiles, 288 bytes; 36 mapping records address this blob.
SpriteTiles_SharedBankB_Blob247:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C46E,$000120

; @region graphics sprite_tiles_0CC7E0 $0CC7E0 $0CC8A2
; 6 tiles, 192 bytes; 38 mapping records address this blob.
SpriteTiles_SharedBankB_Blob248:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C590,$0000C0

; @region graphics sprite_tiles_0CC8A2 $0CC8A2 $0CC904
; 3 tiles, 96 bytes; 38 mapping records address this blob.
SpriteTiles_SharedBankB_Blob249:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C652,$000060

; @region graphics sprite_tiles_0CC904 $0CC904 $0CCA26
; 9 tiles, 288 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankB_Blob250:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C6B4,$000120

; @region graphics sprite_tiles_0CCA26 $0CCA26 $0CCAE8
; 6 tiles, 192 bytes; 34 mapping records address this blob.
SpriteTiles_SharedBankB_Blob251:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C7D6,$0000C0

; @region graphics sprite_tiles_0CCAE8 $0CCAE8 $0CCB2A
; 2 tiles, 64 bytes; 34 mapping records address this blob.
SpriteTiles_SharedBankB_Blob252:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C898,$000040

; @region graphics sprite_tiles_0CCB2A $0CCB2A $0CCBAC
; 4 tiles, 128 bytes; 19 mapping records address this blob.
SpriteTiles_SharedBankB_Blob253:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C8DA,$000080

; @region graphics sprite_tiles_0CCBAC $0CCBAC $0CCC6E
; 6 tiles, 192 bytes; 18 mapping records address this blob.
SpriteTiles_SharedBankB_Blob254:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00C95C,$0000C0

; @region graphics sprite_tiles_0CCC6E $0CCC6E $0CCD30
; 6 tiles, 192 bytes; 16 mapping records address this blob.
SpriteTiles_SharedBankB_Blob255:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CA1E,$0000C0

; @region graphics sprite_tiles_0CCD30 $0CCD30 $0CCDB2
; 4 tiles, 128 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob256:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CAE0,$000080

; @region graphics sprite_tiles_0CCDB2 $0CCDB2 $0CCE34
; 4 tiles, 128 bytes; 10 mapping records address this blob.
SpriteTiles_SharedBankB_Blob257:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CB62,$000080

; @region graphics sprite_tiles_0CCE34 $0CCE34 $0CCF56
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob258:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CBE4,$000120

; @region graphics sprite_tiles_0CCF56 $0CCF56 $0CD018
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob259:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CD06,$0000C0

; @region graphics sprite_tiles_0CD018 $0CD018 $0CD19A
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob260:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CDC8,$000180

; @region graphics sprite_tiles_0CD19A $0CD19A $0CD21C
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob261:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CF4A,$000080

; @region graphics sprite_tiles_0CD21C $0CD21C $0CD33E
; 9 tiles, 288 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob262:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00CFCC,$000120

; @region graphics sprite_tiles_0CD33E $0CD33E $0CD460
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob263:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D0EE,$000120

; @region graphics sprite_tiles_0CD460 $0CD460 $0CD5E2
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob264:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D210,$000180

; @region graphics sprite_tiles_0CD5E2 $0CD5E2 $0CD704
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob265:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D392,$000120

; @region graphics sprite_tiles_0CD704 $0CD704 $0CD786
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob266:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D4B4,$000080

; @region graphics sprite_tiles_0CD786 $0CD786 $0CD8A8
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob267:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D536,$000120

; @region graphics sprite_tiles_0CD8A8 $0CD8A8 $0CD96A
; 6 tiles, 192 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob268:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D658,$0000C0

; @region graphics sprite_tiles_0CD96A $0CD96A $0CDA2C
; 6 tiles, 192 bytes; 63 mapping records address this blob.
SpriteTiles_SharedBankB_Blob269:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D71A,$0000C0

; @region graphics sprite_tiles_0CDA2C $0CDA2C $0CDB4E
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob270:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D7DC,$000120

; @region graphics sprite_tiles_0CDB4E $0CDB4E $0CDC10
; 6 tiles, 192 bytes; 6 mapping records address this blob.
SpriteTiles_SharedBankB_Blob271:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D8FE,$0000C0

; @region graphics sprite_tiles_0CDC10 $0CDC10 $0CDD32
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob272:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00D9C0,$000120

; @region graphics sprite_tiles_0CDD32 $0CDD32 $0CDDF4
; 6 tiles, 192 bytes; 21 mapping records address this blob.
SpriteTiles_SharedBankB_Blob273:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00DAE2,$0000C0

; @region graphics sprite_tiles_0CDDF4 $0CDDF4 $0CDEB6
; 6 tiles, 192 bytes; 13 mapping records address this blob.
SpriteTiles_SharedBankB_Blob274:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00DBA4,$0000C0

; @region graphics sprite_tiles_0CDEB6 $0CDEB6 $0CE038
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob275:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00DC66,$000180

; @region graphics sprite_tiles_0CE038 $0CE038 $0CE0BA
; 4 tiles, 128 bytes; 11 mapping records address this blob.
SpriteTiles_SharedBankB_Blob276:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00DDE8,$000080

; @region graphics sprite_tiles_0CE0BA $0CE0BA $0CE23C
; 12 tiles, 384 bytes; 5 mapping records address this blob.
SpriteTiles_SharedBankB_Blob277:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00DE6A,$000180

; @region graphics sprite_tiles_0CE23C $0CE23C $0CE3BE
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob278:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00DFEC,$000180

; @region graphics sprite_tiles_0CE3BE $0CE3BE $0CE440
; 4 tiles, 128 bytes; 20 mapping records address this blob.
SpriteTiles_SharedBankB_Blob279:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E16E,$000080

; @region graphics sprite_tiles_0CE440 $0CE440 $0CE502
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob280:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E1F0,$0000C0

; @region graphics sprite_tiles_0CE502 $0CE502 $0CE5C4
; 6 tiles, 192 bytes; 17 mapping records address this blob.
SpriteTiles_SharedBankB_Blob281:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E2B2,$0000C0

; @region graphics sprite_tiles_0CE5C4 $0CE5C4 $0CE6E6
; 9 tiles, 288 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob282:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E374,$000120

; @region graphics sprite_tiles_0CE6E6 $0CE6E6 $0CE868
; 12 tiles, 384 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob283:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E496,$000180

; @region graphics sprite_tiles_0CE868 $0CE868 $0CE9EA
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob284:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E618,$000180

; @region graphics sprite_tiles_0CE9EA $0CE9EA $0CEB6C
; 12 tiles, 384 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob285:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E79A,$000180

; @region graphics sprite_tiles_0CEB6C $0CEB6C $0CEC2E
; 6 tiles, 192 bytes; 4 mapping records address this blob.
SpriteTiles_SharedBankB_Blob286:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E91C,$0000C0

; @region graphics sprite_tiles_0CEC2E $0CEC2E $0CED50
; 9 tiles, 288 bytes; 3 mapping records address this blob.
SpriteTiles_SharedBankB_Blob287:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00E9DE,$000120

; @region graphics sprite_tiles_0CED50 $0CED50 $0CEDB2
; 3 tiles, 96 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob288:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EB00,$000060

; @region graphics sprite_tiles_0CEDB2 $0CEDB2 $0CEEB4
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob289:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EB62,$000100

; @region graphics sprite_tiles_0CEEB4 $0CEEB4 $0CEED6
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob290:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EC64,$000020

; @region graphics sprite_tiles_0CEED6 $0CEED6 $0CEEF8
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob291:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EC86,$000020

; @region graphics sprite_tiles_0CEEF8 $0CEEF8 $0CEF3A
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob292:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00ECA8,$000040

; @region graphics sprite_tiles_0CEF3A $0CEF3A $0CEFFC
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob293:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00ECEA,$0000C0

; @region graphics sprite_tiles_0CEFFC $0CEFFC $0CF03E
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob294:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EDAC,$000040

; @region graphics sprite_tiles_0CF03E $0CF03E $0CF060
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob295:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EDEE,$000020

; @region graphics sprite_tiles_0CF060 $0CF060 $0CF082
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob296:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EE10,$000020

; @region graphics sprite_tiles_0CF082 $0CF082 $0CF1A4
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob297:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EE32,$000120

; @region graphics sprite_tiles_0CF1A4 $0CF1A4 $0CF1C6
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob298:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EF54,$000020

; @region graphics sprite_tiles_0CF1C6 $0CF1C6 $0CF248
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob299:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EF76,$000080

; @region graphics sprite_tiles_0CF248 $0CF248 $0CF2AA
; 3 tiles, 96 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob300:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00EFF8,$000060

; @region graphics sprite_tiles_0CF2AA $0CF2AA $0CF2EC
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob301:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F05A,$000040

; @region graphics sprite_tiles_0CF2EC $0CF2EC $0CF30E
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob302:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F09C,$000020

; @region graphics sprite_tiles_0CF30E $0CF30E $0CF430
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob303:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F0BE,$000120

; @region graphics sprite_tiles_0CF430 $0CF430 $0CF472
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob304:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F1E0,$000040

; @region graphics sprite_tiles_0CF472 $0CF472 $0CF4B4
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob305:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F222,$000040

; @region graphics sprite_tiles_0CF4B4 $0CF4B4 $0CF4D6
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob306:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F264,$000020

; @region graphics sprite_tiles_0CF4D6 $0CF4D6 $0CF598
; 6 tiles, 192 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob307:
	dc.w	$00C0
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F286,$0000C0

; @region graphics sprite_tiles_0CF598 $0CF598 $0CF5DA
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob308:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F348,$000040

; @region graphics sprite_tiles_0CF5DA $0CF5DA $0CF5FC
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob309:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F38A,$000020

; @region graphics sprite_tiles_0CF5FC $0CF5FC $0CF77E
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob310:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F3AC,$000180

; @region graphics sprite_tiles_0CF77E $0CF77E $0CF880
; 8 tiles, 256 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob311:
	dc.w	$0100
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F52E,$000100

; @region graphics sprite_tiles_0CF880 $0CF880 $0CF8A2
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob312:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F630,$000020

; @region graphics sprite_tiles_0CF8A2 $0CF8A2 $0CF8C4
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob313:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F652,$000020

; @region graphics sprite_tiles_0CF8C4 $0CF8C4 $0CF906
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob314:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F674,$000040

; @region graphics sprite_tiles_0CF906 $0CF906 $0CF928
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob315:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F6B6,$000020

; @region graphics sprite_tiles_0CF928 $0CF928 $0CFA4A
; 9 tiles, 288 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob316:
	dc.w	$0120
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F6D8,$000120

; @region graphics sprite_tiles_0CFA4A $0CFA4A $0CFAAC
; 3 tiles, 96 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob317:
	dc.w	$0060
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F7FA,$000060

; @region graphics sprite_tiles_0CFAAC $0CFAAC $0CFACE
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob318:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F85C,$000020

; @region graphics sprite_tiles_0CFACE $0CFACE $0CFAF0
; 1 tiles, 32 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob319:
	dc.w	$0020
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F87E,$000020

; @region graphics sprite_tiles_0CFAF0 $0CFAF0 $0CFC72
; 12 tiles, 384 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob320:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00F8A0,$000180

; @region graphics sprite_tiles_0CFC72 $0CFC72 $0CFCB4
; 2 tiles, 64 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob321:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00FA22,$000040

; @region graphics sprite_tiles_0CFCB4 $0CFCB4 $0CFCF6
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob322:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00FA64,$000040

; @region graphics sprite_tiles_0CFCF6 $0CFCF6 $0CFD38
; 2 tiles, 64 bytes; 2 mapping records address this blob.
SpriteTiles_SharedBankB_Blob323:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00FAA6,$000040

; @region graphics sprite_tiles_0CFD38 $0CFD38 $0CFDBA
; 4 tiles, 128 bytes; 1 mapping record address this blob.
SpriteTiles_SharedBankB_Blob324:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00FAE8,$000080

; @region graphics sprite_tiles_0CFDBA $0CFDBA $0CFDFC
; 2 tiles, 64 bytes; 7 mapping records address this blob.
SpriteTiles_SharedBankB_Blob325:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/shared_cached_sprite_tile_bank_b/bank.bin",$00FB6A,$000040

	dephase
