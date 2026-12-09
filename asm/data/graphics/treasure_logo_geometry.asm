; Treasure logo model, polygon lists, transform targets, and palette controls.
;
; The editable JSON stores signed coordinates, polygon vertex lists, and CRAM
; control records. This file only anchors its deterministic binary encoding at
; the original ROM addresses.
; @module treasure_logo_geometry $062B62 $062CF8
; @developer_asset assets/source/treasure_logo/geometry.json $062B62 $062CF8

	phase	$062B62

; @region structured_data treasure_logo_model_vertices $062B62 $062BA0
TreasureLogo_ModelVertices:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$000000,$00003E

; @region structured_data treasure_logo_polygon_stream_01 $062BA0 $062BC6
TreasureLogo_PolygonStream_01:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$00003E,$000026

; @region structured_data treasure_logo_polygon_stream_02 $062BC6 $062BEC
TreasureLogo_PolygonStream_02:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$000064,$000026

; @region structured_data treasure_logo_polygon_stream_03 $062BEC $062C12
TreasureLogo_PolygonStream_03:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$00008A,$000026

; @region structured_data treasure_logo_palette_cycle_parameters $062C12 $062C6A
TreasureLogo_PaletteCycleParameters:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$0000B0,$000058

; @region structured_data treasure_logo_interpolation_targets $062C6A $062CB8
TreasureLogo_InterpolationTargets:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$000108,$00004E

; @region structured_data treasure_logo_polygon_stream_04 $062CB8 $062CE2
TreasureLogo_PolygonStream_04:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$000156,$00002A

; @region structured_data treasure_logo_palette_scale_updates $062CE2 $062CF8
TreasureLogo_PaletteScaleUpdates:
	binclude	"../../../assets/generated/treasure_logo/geometry.bin",$000180,$000016

	dephase
