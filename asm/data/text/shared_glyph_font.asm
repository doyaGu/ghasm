; Shared menu and results-screen font.
;
; The editable source is a 128x96 indexed PNG atlas plus JSON metadata naming
; each 16x16 cell. Most glyphs are four 8x8 tiles stored column-first; the
; punctuation records retain their smaller one- or two-tile physical layouts.
; The game supplies the active CRAM line at runtime, so the PNG palette is only
; a legibility preview and its pixel indices are authoritative.
; @module shared_glyph_font $0D3F1C $0D5414
; @developer_asset assets/source/shared_glyph_font/font.png $0D3F1C $0D5414
; @developer_asset assets/source/shared_glyph_font/font.json $0D3F1C $0D5414

	phase	$0D3F1C

; @region graphics shared_glyph_a $0D3F1C $0D3F9E
SharedGlyph_A:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000000,$000082
; @region graphics shared_glyph_b $0D3F9E $0D4020
SharedGlyph_B:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000082,$000082
; @region graphics shared_glyph_c $0D4020 $0D40A2
SharedGlyph_C:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000104,$000082
; @region graphics shared_glyph_d $0D40A2 $0D4124
SharedGlyph_D:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000186,$000082
; @region graphics shared_glyph_e $0D4124 $0D41A6
SharedGlyph_E:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000208,$000082
; @region graphics shared_glyph_f $0D41A6 $0D4228
SharedGlyph_F:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00028A,$000082
; @region graphics shared_glyph_g $0D4228 $0D42AA
SharedGlyph_G:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00030C,$000082
; @region graphics shared_glyph_h $0D42AA $0D432C
SharedGlyph_H:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00038E,$000082
; @region graphics shared_glyph_i $0D432C $0D43AE
SharedGlyph_I:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000410,$000082
; @region graphics shared_glyph_j $0D43AE $0D4430
SharedGlyph_J:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000492,$000082
; @region graphics shared_glyph_k $0D4430 $0D44B2
SharedGlyph_K:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000514,$000082
; @region graphics shared_glyph_l $0D44B2 $0D4534
SharedGlyph_L:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000596,$000082
; @region graphics shared_glyph_m $0D4534 $0D45B6
SharedGlyph_M:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000618,$000082
; @region graphics shared_glyph_n $0D45B6 $0D4638
SharedGlyph_N:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00069A,$000082
; @region graphics shared_glyph_o $0D4638 $0D46BA
SharedGlyph_O:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00071C,$000082
; @region graphics shared_glyph_p $0D46BA $0D473C
SharedGlyph_P:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00079E,$000082
; @region graphics shared_glyph_q $0D473C $0D47BE
SharedGlyph_Q:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000820,$000082
; @region graphics shared_glyph_r $0D47BE $0D4840
SharedGlyph_R:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$0008A2,$000082
; @region graphics shared_glyph_s $0D4840 $0D48C2
SharedGlyph_S:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000924,$000082
; @region graphics shared_glyph_t $0D48C2 $0D4944
SharedGlyph_T:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$0009A6,$000082
; @region graphics shared_glyph_u $0D4944 $0D49C6
SharedGlyph_U:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000A28,$000082
; @region graphics shared_glyph_v $0D49C6 $0D4A48
SharedGlyph_V:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000AAA,$000082
; @region graphics shared_glyph_w $0D4A48 $0D4ACA
SharedGlyph_W:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000B2C,$000082
; @region graphics shared_glyph_x $0D4ACA $0D4B4C
SharedGlyph_X:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000BAE,$000082
; @region graphics shared_glyph_y $0D4B4C $0D4BCE
SharedGlyph_Y:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000C30,$000082
; @region graphics shared_glyph_z $0D4BCE $0D4C50
SharedGlyph_Z:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000CB2,$000082
; @region graphics shared_glyph_q_tail $0D4C50 $0D4CD2
SharedGlyph_QTail:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000D34,$000082
; @region graphics shared_glyph_period $0D4CD2 $0D4CF4
SharedGlyph_Period:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000DB6,$000022
; @region graphics shared_glyph_one_wide $0D4CF4 $0D4D76
SharedGlyph_One:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000DD8,$000082
; @region graphics shared_glyph_comma $0D4D76 $0D4D98
SharedGlyph_Comma:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000E5A,$000022
; @region graphics shared_glyph_hyphen $0D4D98 $0D4DDA
SharedGlyph_Hyphen:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000E7C,$000042
; @region graphics shared_glyph_slash $0D4DDA $0D4E5C
SharedGlyph_Slash:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000EBE,$000082
; @region graphics shared_glyph_u_diaeresis $0D4E5C $0D4EDE
SharedGlyph_UDiaeresis:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000F40,$000082
; @region graphics shared_glyph_apostrophe $0D4EDE $0D4F00
SharedGlyph_Apostrophe:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000FC2,$000022
; @region graphics shared_glyph_zero $0D4F00 $0D4F82
SharedGlyph_Zero:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$000FE4,$000082
; @region graphics shared_glyph_one_narrow $0D4F82 $0D5004
SharedGlyph_OneNarrow:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$001066,$000082
; @region graphics shared_glyph_two $0D5004 $0D5086
SharedGlyph_Two:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$0010E8,$000082
; @region graphics shared_glyph_three $0D5086 $0D5108
SharedGlyph_Three:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00116A,$000082
; @region graphics shared_glyph_four $0D5108 $0D518A
SharedGlyph_Four:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$0011EC,$000082
; @region graphics shared_glyph_five $0D518A $0D520C
SharedGlyph_Five:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$00126E,$000082
; @region graphics shared_glyph_six $0D520C $0D528E
SharedGlyph_Six:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$0012F0,$000082
; @region graphics shared_glyph_seven $0D528E $0D5310
SharedGlyph_Seven:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$001372,$000082
; @region graphics shared_glyph_eight $0D5310 $0D5392
SharedGlyph_Eight:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$0013F4,$000082
; @region graphics shared_glyph_nine $0D5392 $0D5414
SharedGlyph_Nine:
	binclude	"../../../assets/generated/shared_glyph_font/font.bin",$001476,$000082

	dephase
