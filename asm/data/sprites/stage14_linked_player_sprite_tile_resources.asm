; Twelve contiguous length-prefixed cached-sprite tile blobs.
;
; This is not inferred from a permissive graphics decoder. The cached-piece
; records in shared_cached_sprite_animation_bank store each low 24-bit address
; below, and the runtime loader at $001B86 reads the leading word as a byte
; count before programming the VDP DMA length and source. Every body is an
; integral number of standard 32-byte Mega Drive 4bpp tiles.
;
; All twelve blobs feed the 72 linked-player animations at
; $0DC600-$0DD904. The first eleven are known only through those cached-piece
; records. The last blob is shared: the same cached animation bank uses it,
; while Spaceflight_PrimaryResourceCommands also uploads it to VRAM $8B80 during
; stage-selection offset $14 setup. These labels describe confirmed ownership
; without claiming the still-unidentified on-screen character or situation.
;
; The ignored indexed PNG is the editable pixel source. bank.json preserves
; the twelve physical blob boundaries and atlas offsets; the words below make
; the runtime format visible in source.
; @module stage14_linked_player_sprite_tile_resources $0BC000 $0BCA98
; @developer_asset assets/source/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.json $0BC000 $0BCA98

	phase	$0BC000

; @region graphics stage14_linked_player_sprite_tiles_blob01 $0BC000 $0BC202
; 16 tiles, 512 bytes; 27 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob01:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000002,$000200

; @region graphics stage14_linked_player_sprite_tiles_blob02 $0BC202 $0BC244
; 2 tiles, 64 bytes; 79 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob02:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000204,$000040

; @region graphics stage14_linked_player_sprite_tiles_blob03 $0BC244 $0BC286
; 2 tiles, 64 bytes; 79 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob03:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000246,$000040

; @region graphics stage14_linked_player_sprite_tiles_blob04 $0BC286 $0BC488
; 16 tiles, 512 bytes; 25 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob04:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000288,$000200

; @region graphics stage14_linked_player_sprite_tiles_blob05 $0BC488 $0BC50A
; 4 tiles, 128 bytes; 100 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob05:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$00048A,$000080

; @region graphics stage14_linked_player_sprite_tiles_blob06 $0BC50A $0BC54C
; 2 tiles, 64 bytes; 48 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob06:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$00050C,$000040

; @region graphics stage14_linked_player_sprite_tiles_blob07 $0BC54C $0BC5CE
; 4 tiles, 128 bytes; 48 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob07:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$00054E,$000080

; @region graphics stage14_linked_player_sprite_tiles_blob08 $0BC5CE $0BC610
; 2 tiles, 64 bytes; 50 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob08:
	dc.w	$0040
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$0005D0,$000040

; @region graphics stage14_linked_player_sprite_tiles_blob09 $0BC610 $0BC692
; 4 tiles, 128 bytes; 48 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob09:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000612,$000080

; @region graphics stage14_linked_player_sprite_tiles_blob10 $0BC692 $0BC894
; 16 tiles, 512 bytes; 25 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob10:
	dc.w	$0200
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000694,$000200

; @region graphics stage14_linked_player_sprite_tiles_blob11 $0BC894 $0BCA16
; 12 tiles, 384 bytes; 2 cached-piece records address this blob.
Stage14LinkedPlayer_SpriteTiles_Blob11:
	dc.w	$0180
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000896,$000180

; @region graphics stage14_linked_player_shared_sprite_tiles_blob12 $0BCA16 $0BCA98
; 4 tiles, 128 bytes; 3 cached pieces and Spaceflight_PrimaryResourceCommands use it.
Stage14LinkedPlayer_SharedSpriteTiles_Blob12:
	dc.w	$0080
	binclude	"../../../assets/generated/graphics_banks/stage14_linked_player_sprite_tile_resources/bank.bin",$000A18,$000080

	dephase
