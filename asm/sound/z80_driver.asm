; Z80 driver storage wrapper. Human-readable source: asm/sound/z80_driver.z80.
; SjASM emits build/gas/z80_driver.bin after developer resources are built.
; The GNU ROM build consumes that 7,976-byte image at its physical storage VMA.

; @module z80_driver $0666B4 $0685DC
; @developer_asset assets/source/z80_pcm_bank/descriptors.json $06681F $06687F
; @developer_asset assets/source/z80_pcm_bank/sample_06687F_066AEF.wav $06687F $066AEF
; @developer_asset assets/source/z80_pcm_bank/sample_066AEF_0672CA.wav $066AEF $0672CA
; @developer_asset assets/source/z80_pcm_bank/sample_0672CA_067941.wav $0672CA $067941
; @developer_asset assets/source/z80_pcm_bank/sample_067941_067ACD.wav $067941 $067ACD
; @developer_asset assets/source/z80_pcm_bank/sample_067ACD_067C1E.wav $067ACD $067C1E
; @developer_asset assets/source/z80_pcm_bank/sample_067C1E_0680D1.wav $067C1E $0680D1
; @developer_asset assets/source/z80_pcm_bank/sample_0680D1_0685DC.wav $0680D1 $0685DC
; @region z80_code z80_driver_init_0666B4 $0666B4 $0666D2
; @region structured_data z80_mask_table_0666D2 $0666D2 $0666E2
; @region z80_code z80_driver_dispatch_0666E2 $0666E2 $0666EC
; @region z80_code z80_driver_main_0666EC $0666EC $06681F
; @region audio z80_pcm_descriptors_06681F $06681F $06687F
; @region audio z80_pcm_samples_06687F $06687F $0685DC

	phase	$0666B4
Z80Driver_Image:
	binclude	"../../build/gas/z80_driver.bin",$000000,$001F28
	dephase
	padding	off
