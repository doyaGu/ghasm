; Four-frame sky-streak animation shared by the Final Stage and spaceflight.
;
; FinalStage_UploadSkyStreakFrame selects one length-prefixed 4x4-tile record and
; replaces VRAM tiles 1-16 at byte address $0020. The stage's two scene variants
; use different CRAM line 1 palettes, so the indexed PNG retains authoritative
; pixel indices and uses $0BBE8C only as a representative preview palette.
; Spaceflight_PrimaryResourceCommands independently uploads frame 0 to the same
; VRAM range; the shared alias records that second confirmed owner.
; @module shared_spaceflight_final_stage_sky_streak_animation $0D5414 $0D5C1C
; @developer_asset assets/source/shared/spaceflight_final_stage/sky_streak_frames.png $0D5414 $0D5C1C

	phase	$0D5414

; @region graphics final_stage_sky_streak_frame_0 $0D5414 $0D5616
SharedSpaceflightFinalStage_SkyStreakFrame0:
FinalStage_SkyStreakFrame0:
	binclude	"../../../assets/generated/shared/spaceflight_final_stage/sky_streak_frames.bin",$000000,$000202

; @region graphics final_stage_sky_streak_frame_1 $0D5616 $0D5818
FinalStage_SkyStreakFrame1:
	binclude	"../../../assets/generated/shared/spaceflight_final_stage/sky_streak_frames.bin",$000202,$000202

; @region graphics final_stage_sky_streak_frame_2 $0D5818 $0D5A1A
FinalStage_SkyStreakFrame2:
	binclude	"../../../assets/generated/shared/spaceflight_final_stage/sky_streak_frames.bin",$000404,$000202

; @region graphics final_stage_sky_streak_frame_3 $0D5A1A $0D5C1C
FinalStage_SkyStreakFrame3:
	binclude	"../../../assets/generated/shared/spaceflight_final_stage/sky_streak_frames.bin",$000606,$000202

	dephase
