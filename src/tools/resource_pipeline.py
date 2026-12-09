"""Bidirectional developer-resource pipelines for exact ROM reconstruction."""

from __future__ import annotations

from dataclasses import dataclass
import json
from pathlib import Path
import re
import struct
import unicodedata
import wave
import zlib

from .command_bitstream import (
    CommandBitstreamError,
    CommandBitstreamRecipe,
    CommandBitstreamRun,
    decode_command_bitstream,
    encode_command_bitstream_with_recipe,
    extract_command_bitstream_recipe,
)
from .command_compression import (
    CommandCompressionError,
    CommandTokenRecipe,
    TokenKind,
    decode_length_prefixed_stream,
    encode_command_stream_with_recipe,
    extract_command_stream_recipe,
)
from .manifest import Segment, load_manifest
from .menu_tile_streams import (
    MenuTileStreamError,
    OPTIONS_TILE_GENERATED,
    OPTIONS_TILE_SOURCE,
    decode_options_tile_streams,
    encode_options_tile_streams,
    REGION_WARNING_TILE_GENERATED,
    REGION_WARNING_TILE_SOURCE,
    decode_region_warning_tile_streams,
    encode_region_warning_tile_streams,
)
from .offline_build import BINARY_INCLUDE_PATTERN, DEVELOPER_ASSET_PATTERN
from .rom import load_rom_config
from .sound_banks import (
    SOUND_PAYLOAD_END,
    SOUND_PAYLOAD_START,
    SoundBankError,
    parse_blocks,
    sound_payload_from_document,
    sound_payload_to_document,
)
from .text_script import decode_text_script
from .tile_resampler import build_golden_silver_scale_series
from .treasure_logo_geometry import (
    TREASURE_LOGO_GEOMETRY_END,
    TREASURE_LOGO_GEOMETRY_START,
    TreasureLogoGeometryError,
    decode_treasure_logo_geometry,
    encode_treasure_logo_geometry,
)


class ResourcePipelineError(ValueError):
    """Raised when an editable resource cannot reproduce its ROM payload."""


SEGA_LOGO_START = 0x0D5FD0
SEGA_LOGO_PALETTE_END = 0x0D5FF0
SEGA_LOGO_MAP_END = 0x0D6050
SEGA_LOGO_END = 0x0D6650
SEGA_LOGO_WIDTH_TILES = 12
SEGA_LOGO_HEIGHT_TILES = 4
PALETTE_BANK_START = 0x0BBB0C
PALETTE_BANK_END = 0x0BBF2C
PALETTE_LINE_SIZE = 32
HUD_PALETTE_P1 = 0x0BBEAC
HUD_PALETTE_P2 = 0x0BBECC
HUD_PORTRAITS = (
    ("choice0_normal", 0x08038A, 0x08044C),
    ("choice0_damaged", 0x08044C, 0x08050E),
    ("choice1_normal", 0x08050E, 0x0805D0),
    ("choice1_damaged", 0x0805D0, 0x080692),
)
HUD_SHARED_START = 0x0D5C1C
HUD_SHARED_END = 0x0D5F9E
SPACEFLIGHT_FINAL_STAGE_STREAK_START = 0x0D5414
SPACEFLIGHT_FINAL_STAGE_STREAK_END = 0x0D5C1C
SPACEFLIGHT_FINAL_STAGE_STREAK_FRAME_SIZE = 0x0202
SPACEFLIGHT_FINAL_STAGE_STREAK_PREVIEW_PALETTE = 0x0BBE8C
SHARED_FONT_START = 0x0D3F1C
SHARED_FONT_END = 0x0D5414
SHARED_FONT_ATLAS_COLUMNS = 8
SHARED_FONT_PREVIEW_PALETTE = tuple(
    0x0888 if index == 5 else 0x0EEE if index == 10 else 0
    for index in range(16)
)
JAPANESE_FONT_START = 0x0D6A2E
JAPANESE_FONT_END = 0x0D73B0
JAPANESE_FONT_TILE_COUNT = 136
JAPANESE_FONT_ATLAS_COLUMNS = 16
JAPANESE_FONT_ATLAS_ROWS = 9
JAPANESE_FONT_PREVIEW_PALETTE = SHARED_FONT_PREVIEW_PALETTE
TEXT_TILE_FONT_START = 0x0D6650
TEXT_TILE_FONT_END = 0x0D6A2E
TEXT_TILE_FONT_TILE_COUNT = 76
TEXT_TILE_FONT_ATLAS_COLUMNS = 16
TEXT_TILE_FONT_ATLAS_ROWS = 5
TEXT_TILE_FONT_PREVIEW_PALETTE = SHARED_FONT_PREVIEW_PALETTE
HUD_LIFE_TILES_START = 0x0D5F9E
HUD_LIFE_TILES_END = 0x0D5FD0
HUD_LIFE_TILES_TILE_COUNT = 5
HUD_LIFE_TILES_ATLAS_COLUMNS = 5
HUD_LIFE_TILES_ATLAS_ROWS = 1
HUD_LIFE_TILES_PREVIEW_PALETTE_ADDRESS = 0x0BBC2C
COMMAND_TILE_ATLAS_BANKS = (
    (
        "shared_scene_tiles_0000_080E86",
        "shared VRAM $0000 tile bank",
        0x080E86,
        0x082208,
        256,
        16,
        16,
    ),
    (
        "shared_scene_tiles_2000_082208",
        "shared VRAM $2000 tile bank",
        0x082208,
        0x0829DE,
        106,
        16,
        7,
    ),
    (
        "title_menu_tiles_4000_0829DE",
        "title/menu VRAM $4000 tile bank",
        0x0829DE,
        0x083590,
        148,
        16,
        10,
    ),
)
TILE_INDEX_PREVIEW_PALETTE = (
    0x0000,
    0x0002,
    0x0004,
    0x0006,
    0x0008,
    0x000A,
    0x000C,
    0x000E,
    0x0020,
    0x0040,
    0x0060,
    0x0080,
    0x00A0,
    0x00C0,
    0x00E0,
    0x0EEE,
)
SCENE_MAP_STREAMS = (
    ("foreground_metatiles", 0x083590, 0x0842C4, "metatiles", 4, 4),
    ("background_metatiles", 0x0842C4, 0x0849E0, "metatiles", 4, 4),
    ("foreground_chunks", 0x0849E0, 0x084A53, "chunks", 8, 8),
    ("background_chunks", 0x084A54, 0x084AC4, "chunks", 8, 8),
)
MAP_CORPUS_SOURCE_PREFIX = "assets/source/scene_maps/"
MAP_CORPUS_GENERATED_PREFIX = "assets/generated/scene_maps/"
MAP_LOAD_PATTERN = re.compile(
    r"source \$(?P<start>[0-9A-Fa-f]{6})\.\.\$"
    r"(?P<end>[0-9A-Fa-f]{6}), destination "
    r"(?P<space>RAM|VRAM) \$(?P<ram_prefix>FFFF)?"
    r"(?P<address>[0-9A-Fa-f]{4})"
)
SOUND_BANK_SOURCE = "assets/source/audio/sound_bank.json"
SOUND_BANK_GENERATED = "assets/generated/audio/sound_payload_069128.bin"
TREASURE_LOGO_GEOMETRY_SOURCE = "assets/source/treasure_logo/geometry.json"
TREASURE_LOGO_GEOMETRY_GENERATED = "assets/generated/treasure_logo/geometry.bin"
BULK_GRAPHICS_SOURCE_PREFIX = "assets/source/graphics_banks/"
BULK_GRAPHICS_GENERATED_PREFIX = "assets/generated/graphics_banks/"
BULK_GRAPHICS_ATLAS_COLUMNS = 32
SHARED_GLYPHS = (
    ("SharedGlyph_A", "A", 0x0D3F1C, 0x0D3F9E),
    ("SharedGlyph_B", "B", 0x0D3F9E, 0x0D4020),
    ("SharedGlyph_C", "C", 0x0D4020, 0x0D40A2),
    ("SharedGlyph_D", "D", 0x0D40A2, 0x0D4124),
    ("SharedGlyph_E", "E", 0x0D4124, 0x0D41A6),
    ("SharedGlyph_F", "F", 0x0D41A6, 0x0D4228),
    ("SharedGlyph_G", "G", 0x0D4228, 0x0D42AA),
    ("SharedGlyph_H", "H", 0x0D42AA, 0x0D432C),
    ("SharedGlyph_I", "I", 0x0D432C, 0x0D43AE),
    ("SharedGlyph_J", "J", 0x0D43AE, 0x0D4430),
    ("SharedGlyph_K", "K", 0x0D4430, 0x0D44B2),
    ("SharedGlyph_L", "L", 0x0D44B2, 0x0D4534),
    ("SharedGlyph_M", "M", 0x0D4534, 0x0D45B6),
    ("SharedGlyph_N", "N", 0x0D45B6, 0x0D4638),
    ("SharedGlyph_O", "O", 0x0D4638, 0x0D46BA),
    ("SharedGlyph_P", "P", 0x0D46BA, 0x0D473C),
    ("SharedGlyph_Q", "Q", 0x0D473C, 0x0D47BE),
    ("SharedGlyph_R", "R", 0x0D47BE, 0x0D4840),
    ("SharedGlyph_S", "S", 0x0D4840, 0x0D48C2),
    ("SharedGlyph_T", "T", 0x0D48C2, 0x0D4944),
    ("SharedGlyph_U", "U", 0x0D4944, 0x0D49C6),
    ("SharedGlyph_V", "V", 0x0D49C6, 0x0D4A48),
    ("SharedGlyph_W", "W", 0x0D4A48, 0x0D4ACA),
    ("SharedGlyph_X", "X", 0x0D4ACA, 0x0D4B4C),
    ("SharedGlyph_Y", "Y", 0x0D4B4C, 0x0D4BCE),
    ("SharedGlyph_Z", "Z", 0x0D4BCE, 0x0D4C50),
    ("SharedGlyph_QTail", "Q (alternate tail)", 0x0D4C50, 0x0D4CD2),
    ("SharedGlyph_Period", ".", 0x0D4CD2, 0x0D4CF4),
    ("SharedGlyph_One", "1 (wide)", 0x0D4CF4, 0x0D4D76),
    ("SharedGlyph_Comma", ",", 0x0D4D76, 0x0D4D98),
    ("SharedGlyph_Hyphen", "-", 0x0D4D98, 0x0D4DDA),
    ("SharedGlyph_Slash", "/", 0x0D4DDA, 0x0D4E5C),
    ("SharedGlyph_UDiaeresis", "Ü", 0x0D4E5C, 0x0D4EDE),
    ("SharedGlyph_Apostrophe", "'", 0x0D4EDE, 0x0D4F00),
    ("SharedGlyph_Zero", "0", 0x0D4F00, 0x0D4F82),
    ("SharedGlyph_OneNarrow", "1 (narrow)", 0x0D4F82, 0x0D5004),
    ("SharedGlyph_Two", "2", 0x0D5004, 0x0D5086),
    ("SharedGlyph_Three", "3", 0x0D5086, 0x0D5108),
    ("SharedGlyph_Four", "4", 0x0D5108, 0x0D518A),
    ("SharedGlyph_Five", "5", 0x0D518A, 0x0D520C),
    ("SharedGlyph_Six", "6", 0x0D520C, 0x0D528E),
    ("SharedGlyph_Seven", "7", 0x0D528E, 0x0D5310),
    ("SharedGlyph_Eight", "8", 0x0D5310, 0x0D5392),
    ("SharedGlyph_Nine", "9", 0x0D5392, 0x0D5414),
)
ENGLISH_TEXT_START = 0x00D7EE
ENGLISH_TEXT_END = 0x00EB58
ENGLISH_TEXT_SCRIPTS = (
    ("TextScript_English_PlayerSelectionInstructions", "text_script_english_player_selection_instructions", 0x00D7EE, 0x00D88C),
    ("TextScript_English_WeaponSelectionInstructions", "text_script_english_weapon_selection_instructions", 0x00D88C, 0x00D954),
    ("TextScript_English_ShotVariantAndWeaponSelection", "text_script_english_shot_variant_and_weapon_selection", 0x00D954, 0x00DA94),
    ("TextScript_English_StageSelectionPrompt", "text_script_english_stage_selection_prompt", 0x00DA94, 0x00DACE),
    ("TextScript_English_AncientRuinsMissionBriefing", "text_script_english_ancient_ruins_mission_briefing", 0x00DACE, 0x00DB42),
    ("TextScript_English_UndergroundMineMissionBriefing", "text_script_english_underground_mine_mission_briefing", 0x00DB42, 0x00DBBC),
    ("TextScript_English_FlyingBattleshipMissionBriefing", "text_script_english_flying_battleship_mission_briefing", 0x00DBBC, 0x00DC34),
    ("TextScript_English_DiceMazeMissionBriefing", "text_script_english_dice_maze_mission_briefing", 0x00DC34, 0x00DC94),
    ("TextScript_English_ReturnToStageSelect", "text_script_english_return_to_stage_select", 0x00DC94, 0x00DCCC),
    ("TextScript_English_FreeShotVariantPrompt", "text_script_english_free_shot_variant_prompt", 0x00DCCC, 0x00DD18),
    ("TextScript_English_FixedShotVariantPrompt", "text_script_english_fixed_shot_variant_prompt", 0x00DD18, 0x00DD5C),
    ("TextScript_English_ForceWeaponDescription", "text_script_english_force_weapon_description", 0x00DD5C, 0x00DDA4),
    ("TextScript_English_LightningWeaponDescription", "text_script_english_lightning_weapon_description", 0x00DDA4, 0x00DDEE),
    ("TextScript_English_ChaserWeaponDescription", "text_script_english_chaser_weapon_description", 0x00DDEE, 0x00DE22),
    ("TextScript_English_FlameWeaponDescription", "text_script_english_flame_weapon_description", 0x00DE22, 0x00DE7A),
    ("TextScript_English_AncientRuinsStageDescription", "text_script_english_ancient_ruins_stage_description", 0x00DE7A, 0x00DEF2),
    ("TextScript_English_UndergroundMineStageDescription", "text_script_english_underground_mine_stage_description", 0x00DEF2, 0x00DF62),
    ("TextScript_English_FlyingBattleshipStageDescription", "text_script_english_flying_battleship_stage_description", 0x00DF62, 0x00DFF4),
    ("TextScript_English_DiceMazeStageDescription", "text_script_english_dice_maze_stage_description", 0x00DFF4, 0x00E066),
    ("TextScript_English_RescuePlea", "text_script_english_rescue_plea", 0x00E066, 0x00E08A),
    ("TextScript_English_YellowKidnapped", "text_script_english_yellow_kidnapped", 0x00E08A, 0x00E12E),
    ("TextScript_English_SmashersChallenge", "text_script_english_smashers_challenge", 0x00E12E, 0x00E236),
    ("TextScript_English_SaveYellowAppeal", "text_script_english_save_yellow_appeal", 0x00E236, 0x00E28C),
    ("TextScript_English_SpaceshipControlsPart1", "text_script_english_spaceship_controls_part_1", 0x00E28C, 0x00E4AC),
    ("TextScript_English_SpaceshipControlsPart2", "text_script_english_spaceship_controls_part_2", 0x00E4AC, 0x00E5B6),
    ("TextScript_English_Player1SatelliteControl", "text_script_english_player_1_satellite_control", 0x00E5B6, 0x00E610),
    ("TextScript_English_Player2SatelliteControl", "text_script_english_player_2_satellite_control", 0x00E610, 0x00E66A),
    ("TextScript_English_StopHim", "text_script_english_stop_him", 0x00E66A, 0x00E698),
    ("TextScript_English_JourneyEnds", "text_script_english_journey_ends", 0x00E698, 0x00E6CC),
    ("TextScript_English_DestructorAwakening", "text_script_english_destructor_awakening", 0x00E6CC, 0x00E724),
    ("TextScript_English_EarthUnderControl", "text_script_english_earth_under_control", 0x00E724, 0x00E786),
    ("TextScript_English_OpeningStoryForest", "text_script_english_opening_story_forest", 0x00E786, 0x00E7E0),
    ("TextScript_English_OpeningStoryCreator", "text_script_english_opening_story_creator", 0x00E7E0, 0x00E82E),
    ("TextScript_English_OpeningStoryProfessor", "text_script_english_opening_story_professor", 0x00E82E, 0x00E8F4),
    ("TextScript_English_EndingDestructor", "text_script_english_ending_destructor", 0x00E8F4, 0x00E952),
    ("TextScript_English_EndingScream", "text_script_english_ending_scream", 0x00E952, 0x00E964),
    ("TextScript_English_EndingNoWeapons", "text_script_english_ending_no_weapons", 0x00E964, 0x00E9C0),
    ("TextScript_English_EndingGreenApology", "text_script_english_ending_green_apology", 0x00E9C0, 0x00EA30),
    ("TextScript_English_EndingGreenAmendsPart1", "text_script_english_ending_green_amends_part_1", 0x00EA30, 0x00EAEA),
    ("TextScript_English_EndingGreenAmendsPart2", "text_script_english_ending_green_amends_part_2", 0x00EAEA, 0x00EB28),
    ("TextScript_English_EndingGreenFarewell", "text_script_english_ending_green_farewell", 0x00EB28, 0x00EB58),
)
ENGLISH_TEXT_GLYPHS = {
    " ": 0x00,
    **{chr(ord("0") + index): 0x01 + index for index in range(10)},
    **{chr(ord("A") + index): 0x0B + index for index in range(26)},
    "-": 0x25,
    "?": 0x43,
    "!": 0x44,
    ",": 0x45,
    "'": 0x46,
    ".": 0x47,
}
ENGLISH_TEXT_CALLS = {
    0x00C726: "clear_rows_ea00_ed80",
    0x00C8A0: "clear_rows_ea00_ea80",
}
# Earlier v1 JSON used names that dropped the VDP address's top bit. Accept
# those spellings when rebuilding existing local edits; extraction uses EA00.
_TEXT_CALLBACK_LEGACY_NAMES = {
    "clear_rows_6a00_6d80": 0x00C726,
    "clear_rows_6a00_6a80": 0x00C8A0,
}
ENGLISH_TEXT_ALIASES = (
    ("TextScript_English_PlayerSelectionInstructionsRepeat", 0x00D7EE),
    ("TextScript_English_SaveYellowAppealRepeat", 0x00E236),
    ("TextScript_English_OpeningStoryProfessorTail", 0x00E894),
)
JAPANESE_TEXT_START = 0x00CA1C
JAPANESE_TEXT_END = 0x00D73E
_JAPANESE_TEXT_RANGES = (
    (0x00CA1C, 0x00CA92),
    (0x00CA92, 0x00CB24),
    (0x00CB24, 0x00CC14),
    (0x00CC14, 0x00CC34),
    (0x00CC34, 0x00CC84),
    (0x00CC84, 0x00CCF0),
    (0x00CCF0, 0x00CD48),
    (0x00CD48, 0x00CDA2),
    (0x00CDA2, 0x00CDCA),
    (0x00CDCA, 0x00CE06),
    (0x00CE06, 0x00CE44),
    (0x00CE44, 0x00CE84),
    (0x00CE84, 0x00CEB2),
    (0x00CEB2, 0x00CEDC),
    (0x00CEDC, 0x00CF0A),
    (0x00CF0A, 0x00CF5C),
    (0x00CF5C, 0x00CFAE),
    (0x00CFAE, 0x00D006),
    (0x00D006, 0x00D052),
    (0x00D052, 0x00D076),
    (0x00D076, 0x00D11E),
    (0x00D11E, 0x00D1D6),
    (0x00D1D6, 0x00D228),
    (0x00D228, 0x00D374),
    (0x00D374, 0x00D416),
    (0x00D416, 0x00D450),
    (0x00D450, 0x00D48A),
    (0x00D48A, 0x00D4A6),
    (0x00D4A6, 0x00D4C6),
    (0x00D4C6, 0x00D4FA),
    (0x00D4FA, 0x00D52E),
    (0x00D52E, 0x00D558),
    (0x00D558, 0x00D588),
    (0x00D588, 0x00D5EA),
    (0x00D5EA, 0x00D63C),
    (0x00D63C, 0x00D64A),
    (0x00D64A, 0x00D676),
    (0x00D676, 0x00D6A0),
    (0x00D6A0, 0x00D712),
    (0x00D712, 0x00D72E),
    (0x00D72E, 0x00D73E),
)
JAPANESE_TEXT_SCRIPTS = tuple(
    (
        label.replace("_English_", "_Japanese_"),
        region.replace("_english_", "_japanese_"),
        start,
        end,
    )
    for (label, region, _, _), (start, end) in zip(
        ENGLISH_TEXT_SCRIPTS, _JAPANESE_TEXT_RANGES, strict=True
    )
)
JAPANESE_TEXT_ALIASES = (
    ("TextScript_Japanese_PlayerSelectionInstructionsRepeat", 0x00CA1C),
    ("TextScript_Japanese_SaveYellowAppealRepeat", 0x00D1D6),
    ("TextScript_Japanese_OpeningStoryProfessorTail", 0x00D5C0),
)

# The negative renderer words index the 136-tile font at ROM $0D6A2E.
# Bits 8 and 9 add the font's dakuten and handakuten tiles on the row above.
_HIRAGANA = "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをん"
_KATAKANA = "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲン"
JAPANESE_TEXT_BASE_GLYPHS = {
    **{character: index for index, character in enumerate(_HIRAGANA)},
    "、": 0x30,
    "ー": 0x31,
    "っ": 0x32,
    "ゃ": 0x33,
    "ゅ": 0x34,
    "ょ": 0x35,
    **{character: 0x37 + index for index, character in enumerate(_KATAKANA)},
    "ッ": 0x65,
    "ャ": 0x66,
    "ュ": 0x67,
    "ョ": 0x68,
    "ァ": 0x69,
    "ィ": 0x6A,
    "ゥ": 0x6B,
    "ェ": 0x6C,
    "ォ": 0x6D,
    **{str(index): 0x6E + index for index in range(10)},
    "。": 0x7A,
    "！": 0x7C,
    **{character: 0x7D + index for index, character in enumerate("ABCDEF")},
    "？": 0x83,
}
BANNER_START = 0x039888
BANNER_GLYPH_LIST_END = 0x0398F0
BANNER_MESSAGE_LIST_END = 0x039B6C
BANNER_END = 0x03A53C
BANNER_GLYPH_LISTS = (
    (0x039888, "BannerGlyphs_Warning"),
    (0x0398A4, "BannerGlyphs_GoalIn"),
    (0x0398C0, "BannerGlyphs_StageClearFinish"),
)
BANNER_GLYPH_POINTERS = {
    start: label for label, _, start, _ in SHARED_GLYPHS
}
BANNER_IMMEDIATE_SEEDS = (
    0x03A325,
    0x03A331,
    0x03A343,
    0x03A34A,
    0x03A35B,
    0x03A36C,
    0x03A38A,
    0x03A3A8,
    0x03A3B7,
    0x03A3D3,
    0x03A3EF,
    0x03A3FF,
    0x03A411,
    0x03A41D,
    0x03A42D,
    0x03A438,
    0x03A446,
    0x03A459,
    0x03A46C,
    0x03A47F,
    0x03A48C,
    0x03A49C,
    0x03A4B1,
    0x03A4BB,
    0x03A4CE,
    0x03A4DA,
    0x03A4FB,
    0x03A519,
)
BANNER_PUBLIC_RECORDS = {
    0x03A325: "BannerText_Defeated",
    0x03A331: "BannerText_BossSVitality",
    0x03A34A: "BannerText_ThrowTheDie_01",
    0x03A35B: "BannerText_ThrowTheDie_02",
    0x03A36C: "BannerText_PlayerOne_01",
    0x03A38A: "BannerText_PlayerTwo_01",
    0x03A3A8: "BannerText_ThrowAgain",
    0x03A3B7: "BannerText_PlayerOne_02",
    0x03A3D3: "BannerText_PlayerTwo_02",
    0x03A42D: "BannerText_TimeOut",
    0x03A446: "BannerText_Congratulations",
    0x03A47F: "BannerText_SoulBonus",
    0x03A49C: "BannerText_DestroyThemAll",
}
PALETTE_FRAGMENTS = (
    ("underground_mine_sequence_0", 0x00566A, 0x00567A),
    ("underground_mine_sequence_1", 0x00567A, 0x00568A),
    ("underground_mine_sequence_2", 0x00568A, 0x00569A),
    ("underground_mine_sequence_3", 0x00569A, 0x0056AA),
    ("final_stage_sky_gradient", 0x008D3E, 0x008D52),
    ("final_stage_cloud_colors", 0x008D7E, 0x008D9E),
    ("final_stage_horizon_colors", 0x008DCE, 0x008DEE),
    ("menu_visual_triplets", 0x01BDAA, 0x01BDB6),
    ("menu_visual_option_rows", 0x01BEBC, 0x01BEFC),
    ("attract_demo_line", 0x01E14C, 0x01E16C),
    ("opening_story_line", 0x01E16C, 0x01E18C),
    ("ending_escape_line", 0x023A66, 0x023A86),
    ("angle_follow_pairs", 0x027FC2, 0x027FDA),
    ("seven_force_angle_follow_palette_block_027FDA", 0x027FDA, 0x028016),
    ("shared_primary_triples", 0x02A198, 0x02A1C2),
    ("shared_secondary_triples", 0x02A210, 0x02A22E),
    ("black_beat_stepper_flash_frames", 0x03C89E, 0x03C8D0),
    ("black_beat_stepper_hit_palette_frames", 0x03D428, 0x03D448),
    ("stage_palette_halves", 0x0416AA, 0x0417AA),
    ("dice_palace_palette_fixup_00", 0x0417EC, 0x04182C),
    ("dice_palace_palette_fixup_02", 0x041834, 0x041850),
    ("dice_palace_palette_fixup_03", 0x041854, 0x041870),
    ("dice_palace_palette_fixup_04", 0x041874, 0x04187E),
    ("dice_palace_palette_fixup_05", 0x041882, 0x04189E),
    ("dice_palace_palette_fixup_06", 0x0418A2, 0x0418BE),
    ("dice_palace_palette_fixup_07", 0x0418C2, 0x0418DE),
    ("dice_palace_palette_fixup_08", 0x0418E2, 0x0418FE),
    ("dice_palace_palette_fixup_09", 0x041902, 0x04191E),
    ("dice_palace_palette_fixup_0a", 0x041922, 0x04193E),
    ("dice_palace_palette_fixup_0b", 0x041942, 0x041948),
    ("dice_palace_board_backdrop_cycle", 0x041B86, 0x041B96),
    ("dice_palace_turn_prompt_patches", 0x041C72, 0x041C8A),
    ("abarenbou_gel_palette_frames", 0x048A50, 0x048A70),
    ("spaceflight_timeline_palette_pulses", 0x048FBA, 0x048FEA),
    ("spaceflight_timeline_palette_pair", 0x04904C, 0x04905C),
    ("plane_b_scroll_controller_palette_triple", 0x049848, 0x04984E),
    ("spaceflight_late_sequence_palette_runs", 0x05512C, 0x05513C),
    ("pinky_roader_flash_palette_rows", 0x059434, 0x059444),
    ("smash_daisaku_exit_palette_triple", 0x061E88, 0x061E8E),
    ("treasure_logo", 0x062CF8, 0x062D78),
)
OPTIONS_VISUAL_COMMANDS_START = 0x01BE16
OPTIONS_VISUAL_COMMANDS_END = 0x01BE5E
OPTIONS_VISUAL_COMMAND_RECORD_SIZE = 18
OPTIONS_VISUAL_COMMAND_NAMES = ("option_00", "option_02", "option_04", "option_06")
OPTIONS_VISUAL_ENDING_COLORS_START = 0x01BEFC
OPTIONS_VISUAL_ENDING_COLORS_END = 0x01BF6C
OPTIONS_VISUAL_CURVE_START = 0x01C08A
OPTIONS_VISUAL_CURVE_END = 0x01C18A
OPTIONS_VISUAL_SOURCE = "assets/source/menu/options_visual_data.json"
OPTIONS_VISUAL_GENERATED_ROOT = "assets/generated/menu"
PCM_BANK_START = 0x078914
PCM_DESCRIPTOR_END = 0x0789F8
PCM_DATA_END = 0x07FB0C
PCM_DESCRIPTOR_SIZE = 12
PCM_DESCRIPTOR_COUNT = 19
PCM_PREVIEW_RATE = 16000
PCM_DPCM_DELTAS = (
    0,
    1,
    2,
    4,
    8,
    16,
    32,
    64,
    -128,
    -1,
    -2,
    -4,
    -8,
    -16,
    -32,
    -64,
)
Z80_PCM_BANK_START = 0x06681F
Z80_PCM_DESCRIPTOR_END = 0x06687F
Z80_PCM_DATA_END = 0x0685DC
Z80_PCM_ADDRESS_BASE = 0x0666B4
Z80_PCM_DESCRIPTOR_COUNT = 8


@dataclass(frozen=True)
class DpcmBankLayout:
    """Physical storage and source-directory policy for one DPCM bank."""

    name: str
    table_start: int
    descriptor_end: int
    data_end: int
    address_base: int
    descriptor_count: int


PCM_BANK_LAYOUT = DpcmBankLayout(
    "pcm_bank",
    PCM_BANK_START,
    PCM_DESCRIPTOR_END,
    PCM_DATA_END,
    PCM_BANK_START,
    PCM_DESCRIPTOR_COUNT,
)
Z80_PCM_BANK_LAYOUT = DpcmBankLayout(
    "z80_pcm_bank",
    Z80_PCM_BANK_START,
    Z80_PCM_DESCRIPTOR_END,
    Z80_PCM_DATA_END,
    Z80_PCM_ADDRESS_BASE,
    Z80_PCM_DESCRIPTOR_COUNT,
)


def _repo_path(root: Path, value: str) -> Path:
    return root.joinpath(*value.split("/"))


def _word_to_rgb(word: int) -> tuple[int, int, int]:
    return ((word & 0xE) * 17, ((word >> 4) & 0xE) * 17, ((word >> 8) & 0xE) * 17)


def _png_chunk(kind: bytes, payload: bytes) -> bytes:
    body = kind + payload
    return (
        struct.pack(">I", len(payload))
        + body
        + struct.pack(">I", zlib.crc32(body) & 0xFFFFFFFF)
    )


def write_indexed_png(
    path: Path,
    width: int,
    height: int,
    pixels: bytes,
    palette_words: list[int],
) -> None:
    """Write a deterministic 8-bit indexed PNG using only the standard library."""

    if len(pixels) != width * height:
        raise ResourcePipelineError("indexed PNG pixel count does not match dimensions")
    if not 1 <= len(palette_words) <= 256:
        raise ResourcePipelineError("indexed PNG needs between 1 and 256 colors")
    palette = b"".join(bytes(_word_to_rgb(word)) for word in palette_words)
    palette += bytes((256 - len(palette_words)) * 3)
    rows = b"".join(
        b"\0" + pixels[y * width : (y + 1) * width] for y in range(height)
    )
    png = b"\x89PNG\r\n\x1a\n"
    png += _png_chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 3, 0, 0, 0))
    png += _png_chunk(b"PLTE", palette)
    png += _png_chunk(b"IDAT", zlib.compress(rows, level=9))
    png += _png_chunk(b"IEND", b"")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


def _paeth(left: int, above: int, upper_left: int) -> int:
    estimate = left + above - upper_left
    left_distance = abs(estimate - left)
    above_distance = abs(estimate - above)
    upper_left_distance = abs(estimate - upper_left)
    if left_distance <= above_distance and left_distance <= upper_left_distance:
        return left
    if above_distance <= upper_left_distance:
        return above
    return upper_left


def read_indexed_png(path: Path) -> tuple[int, int, bytes, bytes]:
    """Read a non-interlaced 8-bit indexed PNG, including editor filter choices."""

    data = path.read_bytes()
    if not data.startswith(b"\x89PNG\r\n\x1a\n"):
        raise ResourcePipelineError(f"{path}: not a PNG file")
    offset = 8
    width = height = 0
    palette = b""
    compressed = bytearray()
    while offset < len(data):
        if offset + 12 > len(data):
            raise ResourcePipelineError(f"{path}: truncated PNG chunk")
        size = struct.unpack_from(">I", data, offset)[0]
        kind = data[offset + 4 : offset + 8]
        payload = data[offset + 8 : offset + 8 + size]
        expected_crc = struct.unpack_from(">I", data, offset + 8 + size)[0]
        if zlib.crc32(kind + payload) & 0xFFFFFFFF != expected_crc:
            raise ResourcePipelineError(f"{path}: invalid {kind!r} CRC")
        offset += size + 12
        if kind == b"IHDR":
            width, height, depth, color_type, compression, filtering, interlace = (
                struct.unpack(">IIBBBBB", payload)
            )
            if (depth, color_type, compression, filtering, interlace) != (
                8,
                3,
                0,
                0,
                0,
            ):
                raise ResourcePipelineError(
                    f"{path}: expected non-interlaced 8-bit indexed PNG"
                )
        elif kind == b"PLTE":
            palette = payload
        elif kind == b"IDAT":
            compressed.extend(payload)
        elif kind == b"IEND":
            break
    if not width or not height or not palette:
        raise ResourcePipelineError(f"{path}: missing PNG header or palette")
    raw = zlib.decompress(bytes(compressed))
    stride = width
    if len(raw) != height * (stride + 1):
        raise ResourcePipelineError(f"{path}: unexpected decompressed PNG size")
    pixels = bytearray()
    previous = bytes(stride)
    cursor = 0
    for _ in range(height):
        filter_type = raw[cursor]
        encoded = raw[cursor + 1 : cursor + 1 + stride]
        cursor += stride + 1
        row = bytearray(stride)
        for x, value in enumerate(encoded):
            left = row[x - 1] if x else 0
            above = previous[x]
            upper_left = previous[x - 1] if x else 0
            if filter_type == 0:
                decoded = value
            elif filter_type == 1:
                decoded = value + left
            elif filter_type == 2:
                decoded = value + above
            elif filter_type == 3:
                decoded = value + ((left + above) // 2)
            elif filter_type == 4:
                decoded = value + _paeth(left, above, upper_left)
            else:
                raise ResourcePipelineError(f"{path}: unsupported PNG filter {filter_type}")
            row[x] = decoded & 0xFF
        pixels.extend(row)
        previous = bytes(row)
    return width, height, bytes(pixels), palette


def decode_md_tiles(data: bytes, width_tiles: int, height_tiles: int) -> bytes:
    """Compose row-major Mega Drive 4bpp tiles into indexed pixels."""

    tile_count = width_tiles * height_tiles
    if len(data) != tile_count * 32:
        raise ResourcePipelineError("4bpp tile payload has the wrong size")
    width = width_tiles * 8
    pixels = bytearray(width * height_tiles * 8)
    for tile in range(tile_count):
        tile_x = (tile % width_tiles) * 8
        tile_y = (tile // width_tiles) * 8
        source = tile * 32
        for y in range(8):
            for pair in range(4):
                value = data[source + y * 4 + pair]
                destination = (tile_y + y) * width + tile_x + pair * 2
                pixels[destination] = value >> 4
                pixels[destination + 1] = value & 0xF
    return bytes(pixels)


def encode_md_tiles(
    pixels: bytes, width_tiles: int, height_tiles: int
) -> bytes:
    """Split indexed pixels into row-major Mega Drive packed 4bpp tiles."""

    width = width_tiles * 8
    height = height_tiles * 8
    if len(pixels) != width * height:
        raise ResourcePipelineError("indexed image dimensions do not match tile layout")
    if any(pixel > 0xF for pixel in pixels):
        raise ResourcePipelineError("Mega Drive 4bpp art uses palette indices 0..15")
    output = bytearray()
    for tile in range(width_tiles * height_tiles):
        tile_x = (tile % width_tiles) * 8
        tile_y = (tile // width_tiles) * 8
        for y in range(8):
            row = (tile_y + y) * width + tile_x
            for x in range(0, 8, 2):
                output.append((pixels[row + x] << 4) | pixels[row + x + 1])
    return bytes(output)


def _write_json(path: Path, value: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(
        json.dumps(value, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
        newline="\n",
    )


def _palette_bank_document(rom: bytes) -> dict[str, object]:
    if len(rom) < PALETTE_BANK_END:
        raise ResourcePipelineError("ROM ends before the main palette bank")
    lines = []
    for address in range(PALETTE_BANK_START, PALETTE_BANK_END, PALETTE_LINE_SIZE):
        words = struct.unpack(">16H", rom[address : address + PALETTE_LINE_SIZE])
        lines.append(
            {
                "address": f"0x{address:06X}",
                "colors": [f"0x{word:04X}" for word in words],
            }
        )
    return {"format": "megadrive-cram-0bgr-lines", "lines": lines}


def extract_palette_bank(rom: bytes, repository_root: Path) -> None:
    """Extract the 33-line native CRAM bank as editable hardware-color JSON."""

    path = _repo_path(repository_root, "assets/source/palettes/main_palette_bank.json")
    _write_json(path, _palette_bank_document(rom))
    if build_palette_bank(repository_root) != rom[PALETTE_BANK_START:PALETTE_BANK_END]:
        raise ResourcePipelineError("main palette bank did not round-trip")


def build_palette_bank(repository_root: Path) -> bytes:
    """Encode the editable 33-line native CRAM bank."""

    path = _repo_path(repository_root, "assets/source/palettes/main_palette_bank.json")
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    document = json.loads(path.read_text(encoding="utf-8"))
    lines = document.get("lines")
    expected_count = (PALETTE_BANK_END - PALETTE_BANK_START) // PALETTE_LINE_SIZE
    if not isinstance(lines, list) or len(lines) != expected_count:
        raise ResourcePipelineError(f"{path}: expected {expected_count} palette lines")
    output = bytearray()
    for index, line in enumerate(lines):
        if not isinstance(line, dict):
            raise ResourcePipelineError(f"{path}: palette line {index} is not an object")
        expected_address = PALETTE_BANK_START + index * PALETTE_LINE_SIZE
        try:
            address = int(str(line.get("address")), 0)
        except ValueError as error:
            raise ResourcePipelineError(
                f"{path}: palette line {index} has an invalid address"
            ) from error
        if address != expected_address:
            raise ResourcePipelineError(
                f"{path}: palette line {index} must be at 0x{expected_address:06X}"
            )
        values = line.get("colors")
        if not isinstance(values, list) or len(values) != 16:
            raise ResourcePipelineError(
                f"{path}: palette line 0x{address:06X} must have 16 colors"
            )
        try:
            words = [
                int(value, 0) if isinstance(value, str) else int(value)
                for value in values
            ]
        except (TypeError, ValueError) as error:
            raise ResourcePipelineError(
                f"{path}: palette line 0x{address:06X} has an invalid color"
            ) from error
        if any(word & 0xF111 or word > 0x0EEE for word in words):
            raise ResourcePipelineError(
                f"{path}: palette line 0x{address:06X} is not native 0BGR"
            )
        output.extend(struct.pack(">16H", *words))
    generated = _repo_path(repository_root, "assets/generated/palettes")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "main_palette_bank.bin").write_bytes(output)
    return bytes(output)


def _palette_line(rom: bytes, address: int) -> list[int]:
    if len(rom) < address + PALETTE_LINE_SIZE:
        raise ResourcePipelineError(f"data ends before palette line 0x{address:06X}")
    return list(struct.unpack(">16H", rom[address : address + PALETTE_LINE_SIZE]))


def _extract_length_prefixed_tiles(
    rom: bytes,
    repository_root: Path,
    *,
    name: str,
    start: int,
    end: int,
    width_tiles: int,
    height_tiles: int,
    palette_words: list[int],
) -> None:
    payload = rom[start:end]
    if len(payload) < 2:
        raise ResourcePipelineError(f"{name}: missing length prefix")
    declared = struct.unpack_from(">H", payload)[0]
    expected = width_tiles * height_tiles * 32
    if declared != expected or len(payload) != expected + 2:
        raise ResourcePipelineError(
            f"{name}: expected a {expected}-byte length-prefixed tile payload"
        )
    pixels = decode_md_tiles(payload[2:], width_tiles, height_tiles)
    write_indexed_png(
        _repo_path(repository_root, f"assets/source/player_hud/{name}.png"),
        width_tiles * 8,
        height_tiles * 8,
        pixels,
        palette_words,
    )


def extract_player_hud(rom: bytes, repository_root: Path) -> None:
    """Extract portraits and HUD glyph tiles as real-palette indexed PNGs."""

    palette = _palette_line(rom, HUD_PALETTE_P1)
    for name, start, end in HUD_PORTRAITS:
        _extract_length_prefixed_tiles(
            rom,
            repository_root,
            name=name,
            start=start,
            end=end,
            width_tiles=3,
            height_tiles=2,
            palette_words=palette,
        )
    _extract_length_prefixed_tiles(
        rom,
        repository_root,
        name="shared_tiles",
        start=HUD_SHARED_START,
        end=HUD_SHARED_END,
        width_tiles=14,
        height_tiles=2,
        palette_words=palette,
    )
    portrait_outputs, shared_output = build_player_hud(repository_root)
    if portrait_outputs != tuple(rom[start:end] for _, start, end in HUD_PORTRAITS):
        raise ResourcePipelineError("HUD portraits did not round-trip")
    if shared_output != rom[HUD_SHARED_START:HUD_SHARED_END]:
        raise ResourcePipelineError("shared HUD tiles did not round-trip")


def _build_length_prefixed_png(
    repository_root: Path,
    *,
    name: str,
    width_tiles: int,
    height_tiles: int,
    palette_words: list[int],
) -> bytes:
    path = _repo_path(repository_root, f"assets/source/player_hud/{name}.png")
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    width, height, pixels, png_palette = read_indexed_png(path)
    expected_dimensions = (width_tiles * 8, height_tiles * 8)
    if (width, height) != expected_dimensions:
        raise ResourcePipelineError(
            f"{path}: expected a {expected_dimensions[0]}x{expected_dimensions[1]} image"
        )
    expected_palette = b"".join(bytes(_word_to_rgb(word)) for word in palette_words)
    if png_palette[: len(expected_palette)] != expected_palette:
        raise ResourcePipelineError(
            f"{path}: first 16 colors disagree with HUD palette line 0x{HUD_PALETTE_P1:06X}"
        )
    tiles = encode_md_tiles(pixels, width_tiles, height_tiles)
    return struct.pack(">H", len(tiles)) + tiles


def build_player_hud(repository_root: Path) -> tuple[tuple[bytes, ...], bytes]:
    """Encode all local HUD indexed PNGs into length-prefixed raw tile blocks."""

    palette_bank = build_palette_bank(repository_root)
    offset = HUD_PALETTE_P1 - PALETTE_BANK_START
    palette = list(struct.unpack(">16H", palette_bank[offset : offset + 32]))
    portraits = tuple(
        _build_length_prefixed_png(
            repository_root,
            name=name,
            width_tiles=3,
            height_tiles=2,
            palette_words=palette,
        )
        for name, _, _ in HUD_PORTRAITS
    )
    shared = _build_length_prefixed_png(
        repository_root,
        name="shared_tiles",
        width_tiles=14,
        height_tiles=2,
        palette_words=palette,
    )
    generated = _repo_path(repository_root, "assets/generated/player_hud")
    generated.mkdir(parents=True, exist_ok=True)
    for (name, _, _), payload in zip(HUD_PORTRAITS, portraits, strict=True):
        (generated / f"{name}.bin").write_bytes(payload)
    (generated / "shared_tiles.bin").write_bytes(shared)
    return portraits, shared


def _glyph_tile_positions(tile_count: int) -> tuple[tuple[int, int], ...]:
    if tile_count == 4:
        return ((0, 0), (0, 1), (1, 0), (1, 1))
    if tile_count == 2:
        return ((0, 0), (1, 0))
    if tile_count == 1:
        return ((0, 0),)
    raise ResourcePipelineError(f"unsupported shared-font tile count {tile_count}")


def _decode_glyph_cell(tiles: bytes, tile_count: int) -> bytes:
    cell = bytearray(16 * 16)
    for tile_index, (tile_x, tile_y) in enumerate(
        _glyph_tile_positions(tile_count)
    ):
        pixels = decode_md_tiles(
            tiles[tile_index * 32 : (tile_index + 1) * 32], 1, 1
        )
        for y in range(8):
            destination = (tile_y * 8 + y) * 16 + tile_x * 8
            cell[destination : destination + 8] = pixels[y * 8 : (y + 1) * 8]
    return bytes(cell)


def _encode_glyph_cell(cell: bytes, tile_count: int) -> bytes:
    if len(cell) != 16 * 16:
        raise ResourcePipelineError("shared-font glyph cell must be 16x16")
    output = bytearray()
    for tile_x, tile_y in _glyph_tile_positions(tile_count):
        pixels = bytearray(8 * 8)
        for y in range(8):
            source = (tile_y * 8 + y) * 16 + tile_x * 8
            pixels[y * 8 : (y + 1) * 8] = cell[source : source + 8]
        output.extend(encode_md_tiles(bytes(pixels), 1, 1))
    return bytes(output)


def extract_shared_glyph_font(rom: bytes, repository_root: Path) -> None:
    """Extract all length-prefixed glyph records into one indexed PNG atlas."""

    if len(rom) < SHARED_FONT_END:
        raise ResourcePipelineError("ROM ends before the shared glyph font")
    rows = (len(SHARED_GLYPHS) + SHARED_FONT_ATLAS_COLUMNS - 1) // (
        SHARED_FONT_ATLAS_COLUMNS
    )
    width = SHARED_FONT_ATLAS_COLUMNS * 16
    height = rows * 16
    atlas = bytearray(width * height)
    metadata = []
    for index, (label, display, start, end) in enumerate(SHARED_GLYPHS):
        declared = struct.unpack_from(">H", rom, start)[0]
        if declared != end - start - 2 or declared % 32:
            raise ResourcePipelineError(
                f"{label}: invalid length-prefixed glyph record"
            )
        tile_count = declared // 32
        cell = _decode_glyph_cell(rom[start + 2 : end], tile_count)
        cell_x = (index % SHARED_FONT_ATLAS_COLUMNS) * 16
        cell_y = (index // SHARED_FONT_ATLAS_COLUMNS) * 16
        for y in range(16):
            destination = (cell_y + y) * width + cell_x
            atlas[destination : destination + 16] = cell[y * 16 : (y + 1) * 16]
        metadata.append(
            {
                "label": label,
                "display": display,
                "address": f"0x{start:06X}",
                "tile_count": tile_count,
                "tile_order": (
                    "column-major-2x2"
                    if tile_count == 4
                    else "row-major-2x1"
                    if tile_count == 2
                    else "single"
                ),
                "atlas_cell": [
                    index % SHARED_FONT_ATLAS_COLUMNS,
                    index // SHARED_FONT_ATLAS_COLUMNS,
                ],
            }
        )
    source_root = _repo_path(repository_root, "assets/source/shared_glyph_font")
    write_indexed_png(
        source_root / "font.png",
        width,
        height,
        bytes(atlas),
        list(SHARED_FONT_PREVIEW_PALETTE),
    )
    _write_json(
        source_root / "font.json",
        {
            "format": "gunstar-length-prefixed-glyph-atlas",
            "cell_size": [16, 16],
            "atlas_columns": SHARED_FONT_ATLAS_COLUMNS,
            "preview_palette": [
                f"0x{word:04X}" for word in SHARED_FONT_PREVIEW_PALETTE
            ],
            "glyphs": metadata,
        },
    )
    if build_shared_glyph_font(repository_root) != rom[
        SHARED_FONT_START:SHARED_FONT_END
    ]:
        raise ResourcePipelineError("shared glyph font did not round-trip")


def build_shared_glyph_font(repository_root: Path) -> bytes:
    """Encode the editable shared-font atlas into exact DMA records."""

    source_root = _repo_path(repository_root, "assets/source/shared_glyph_font")
    png_path = source_root / "font.png"
    json_path = source_root / "font.json"
    if not json_path.is_file():
        raise ResourcePipelineError(
            f"missing {json_path}; run make import-assets with the original ROM"
        )
    document = json.loads(json_path.read_text(encoding="utf-8"))
    glyphs = document.get("glyphs")
    if (
        document.get("format") != "gunstar-length-prefixed-glyph-atlas"
        or document.get("cell_size") != [16, 16]
        or document.get("atlas_columns") != SHARED_FONT_ATLAS_COLUMNS
        or document.get("preview_palette")
        != [f"0x{word:04X}" for word in SHARED_FONT_PREVIEW_PALETTE]
        or not isinstance(glyphs, list)
        or len(glyphs) != len(SHARED_GLYPHS)
    ):
        raise ResourcePipelineError(f"{json_path}: invalid shared-font metadata")
    width, height, pixels, png_palette = read_indexed_png(png_path)
    rows = (len(SHARED_GLYPHS) + SHARED_FONT_ATLAS_COLUMNS - 1) // (
        SHARED_FONT_ATLAS_COLUMNS
    )
    if (width, height) != (SHARED_FONT_ATLAS_COLUMNS * 16, rows * 16):
        raise ResourcePipelineError(f"{png_path}: expected a 128x96 font atlas")
    expected_palette = b"".join(
        bytes(_word_to_rgb(word)) for word in SHARED_FONT_PREVIEW_PALETTE
    )
    if png_palette[: len(expected_palette)] != expected_palette:
        raise ResourcePipelineError(
            f"{png_path}: first 16 colors disagree with the preview palette"
        )

    output = bytearray()
    for index, ((label, display, start, end), item) in enumerate(
        zip(SHARED_GLYPHS, glyphs, strict=True)
    ):
        expected_count = (end - start - 2) // 32
        expected_order = (
            "column-major-2x2"
            if expected_count == 4
            else "row-major-2x1"
            if expected_count == 2
            else "single"
        )
        if (
            not isinstance(item, dict)
            or item.get("label") != label
            or item.get("display") != display
            or item.get("address") != f"0x{start:06X}"
            or item.get("tile_count") != expected_count
            or item.get("tile_order") != expected_order
            or item.get("atlas_cell")
            != [index % SHARED_FONT_ATLAS_COLUMNS, index // SHARED_FONT_ATLAS_COLUMNS]
        ):
            raise ResourcePipelineError(
                f"{json_path}: glyph {index} does not match the physical layout"
            )
        cell_x = (index % SHARED_FONT_ATLAS_COLUMNS) * 16
        cell_y = (index // SHARED_FONT_ATLAS_COLUMNS) * 16
        cell = bytearray(16 * 16)
        for y in range(16):
            source = (cell_y + y) * width + cell_x
            cell[y * 16 : (y + 1) * 16] = pixels[source : source + 16]
        tiles = _encode_glyph_cell(bytes(cell), expected_count)
        if _decode_glyph_cell(tiles, expected_count) != cell:
            raise ResourcePipelineError(
                f"{png_path}: {label} has pixels outside its stored tiles"
            )
        output.extend(struct.pack(">H", len(tiles)))
        output.extend(tiles)
    if len(output) != SHARED_FONT_END - SHARED_FONT_START:
        raise ResourcePipelineError("shared-font encoder produced the wrong size")
    generated = _repo_path(repository_root, "assets/generated/shared_glyph_font")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "font.bin").write_bytes(output)
    return bytes(output)


@dataclass(frozen=True)
class _CompressedTileAtlasLayout:
    name: str
    display_name: str
    asset_stem: str
    start: int
    end: int
    tile_count: int
    columns: int
    rows: int
    preview_palette: tuple[int, ...]


@dataclass(frozen=True)
class _BulkGraphicsBank:
    """One authored ASM module whose raw graphics share an editable atlas."""

    module_source: str
    name: str
    kind: str
    segments: tuple[Segment, ...]

    @property
    def source_root(self) -> str:
        return f"{BULK_GRAPHICS_SOURCE_PREFIX}{self.name}"

    @property
    def generated_root(self) -> str:
        return f"{BULK_GRAPHICS_GENERATED_PREFIX}{self.name}"


def _bulk_graphics_banks(repository_root: Path) -> tuple[_BulkGraphicsBank, ...]:
    """Discover supported graphics from the physical manifest.

    The manifest and module annotations already hold the durable inventory.
    Existing hand-authored developer assets are excluded; annotations under the
    bulk graphics root remain discoverable so an offline build does not depend
    on the original ROM.
    """

    config = load_rom_config(repository_root / "config/rom.toml")
    if config.rom_size is None:
        raise ResourcePipelineError("config/rom.toml needs rom_size")
    segments = load_manifest(
        repository_root / "config/segments.toml", config.rom_size
    )
    custom_developer_ranges: list[tuple[int, int]] = []
    source_paths = sorted(
        (
            *(repository_root / "asm").rglob("*.asm"),
            *(repository_root / "asm").rglob("*.s"),
        )
    )
    for asm_path in source_paths:
        text = asm_path.read_text(encoding="utf-8")
        for match in DEVELOPER_ASSET_PATTERN.finditer(text):
            source_path = match.group(1).replace("\\", "/")
            if not source_path.startswith(BULK_GRAPHICS_SOURCE_PREFIX):
                custom_developer_ranges.append(
                    (int(match.group(2), 16), int(match.group(3), 16))
                )

    def covered_by_custom_asset(segment: Segment) -> bool:
        return any(
            start <= segment.start and segment.end <= end
            for start, end in custom_developer_ranges
        )

    grouped: dict[tuple[str, str], list[Segment]] = {}
    for segment in segments:
        if segment.kind != "graphics" or covered_by_custom_asset(segment):
            continue
        if segment.name.startswith("sprite_tiles_") or re.search(
            r"_sprite_tiles_blob[0-9]+\Z", segment.name
        ):
            kind = "length_prefixed_sprite_tiles"
        elif (
            "tile_stream" in segment.name
            or "tile_bitstream" in segment.name
            or re.search(r"_tiles_vram[0-9a-f]+\Z", segment.name.lower()) is not None
        ):
            kind = "command_bitstream_tiles"
        else:
            continue
        grouped.setdefault((segment.source, kind), []).append(segment)

    banks: list[_BulkGraphicsBank] = []
    used_names: dict[str, str] = {}
    for (module_source, kind), bank_segments in sorted(
        grouped.items(), key=lambda item: item[1][0].start
    ):
        name = Path(module_source).stem
        previous = used_names.get(name)
        if previous is not None and previous != module_source:
            raise ResourcePipelineError(
                f"graphics bank name {name!r} is shared by {previous} and "
                f"{module_source}"
            )
        used_names[name] = module_source
        banks.append(
            _BulkGraphicsBank(
                module_source=module_source,
                name=name,
                kind=kind,
                segments=tuple(sorted(bank_segments, key=lambda item: item.start)),
            )
        )
    return tuple(banks)


def _bulk_atlas_rows(tile_count: int) -> int:
    if tile_count <= 0:
        raise ResourcePipelineError("graphics atlas needs at least one tile")
    return (tile_count + BULK_GRAPHICS_ATLAS_COLUMNS - 1) // (
        BULK_GRAPHICS_ATLAS_COLUMNS
    )


def _write_bulk_graphics_atlas(
    repository_root: Path,
    bank: _BulkGraphicsBank,
    packed_tiles: bytes,
) -> None:
    if len(packed_tiles) % 32:
        raise ResourcePipelineError(
            f"{bank.name}: packed graphics size is not a whole number of tiles"
        )
    tile_count = len(packed_tiles) // 32
    rows = _bulk_atlas_rows(tile_count)
    padded = packed_tiles + bytes(
        (BULK_GRAPHICS_ATLAS_COLUMNS * rows - tile_count) * 32
    )
    write_indexed_png(
        _repo_path(repository_root, f"{bank.source_root}/tiles.png"),
        BULK_GRAPHICS_ATLAS_COLUMNS * 8,
        rows * 8,
        decode_md_tiles(
            padded,
            BULK_GRAPHICS_ATLAS_COLUMNS,
            rows,
        ),
        list(TILE_INDEX_PREVIEW_PALETTE),
    )


def _read_bulk_graphics_atlas(
    repository_root: Path,
    bank: _BulkGraphicsBank,
    *,
    tile_count: int,
) -> bytes:
    png_path = _repo_path(repository_root, f"{bank.source_root}/tiles.png")
    if not png_path.is_file():
        raise ResourcePipelineError(
            f"missing {png_path}; run make import-assets with the original ROM"
        )
    rows = _bulk_atlas_rows(tile_count)
    width, height, pixels, png_palette = read_indexed_png(png_path)
    expected_dimensions = (BULK_GRAPHICS_ATLAS_COLUMNS * 8, rows * 8)
    if (width, height) != expected_dimensions:
        raise ResourcePipelineError(
            f"{png_path}: expected {expected_dimensions[0]}x"
            f"{expected_dimensions[1]}, got {width}x{height}"
        )
    expected_palette = b"".join(
        bytes(_word_to_rgb(word)) for word in TILE_INDEX_PREVIEW_PALETTE
    )
    if png_palette[: len(expected_palette)] != expected_palette:
        raise ResourcePipelineError(
            f"{png_path}: first 16 colors disagree with the index palette"
        )
    packed = encode_md_tiles(
        pixels,
        BULK_GRAPHICS_ATLAS_COLUMNS,
        rows,
    )
    used_size = tile_count * 32
    if any(packed[used_size:]):
        raise ResourcePipelineError(
            f"{png_path}: unused atlas cells must remain empty"
        )
    return packed[:used_size]


def _bulk_recipe_value(recipe: CommandBitstreamRecipe) -> dict[str, object]:
    return {
        "tiles": [
            [
                {
                    "start": run.start,
                    "repeat_count": run.repeat_count,
                    "marker_positions": list(run.marker_positions),
                    "marker_table_present": run.marker_table_present,
                }
                for run in tile
            ]
            for tile in recipe.tiles
        ],
        "tail_bits": recipe.tail_bits,
    }


def _parse_bulk_recipe(
    path: Path,
    item: object,
    *,
    tile_count: int,
) -> CommandBitstreamRecipe:
    if not isinstance(item, dict):
        raise ResourcePipelineError(f"{path}: compression recipe is not an object")
    tile_documents = item.get("tiles")
    if not isinstance(tile_documents, list) or len(tile_documents) != tile_count:
        raise ResourcePipelineError(
            f"{path}: expected {tile_count} tile recipes"
        )
    tiles: list[tuple[CommandBitstreamRun, ...]] = []
    for tile_index, tile_document in enumerate(tile_documents):
        if not isinstance(tile_document, list) or not tile_document:
            raise ResourcePipelineError(
                f"{path}: tile {tile_index} needs at least one run"
            )
        runs: list[CommandBitstreamRun] = []
        for run_index, run_document in enumerate(tile_document):
            if not isinstance(run_document, dict):
                raise ResourcePipelineError(
                    f"{path}: tile {tile_index} run {run_index} is not an object"
                )
            start = run_document.get("start")
            repeat_count = run_document.get("repeat_count")
            marker_positions = run_document.get("marker_positions")
            marker_table_present = run_document.get(
                "marker_table_present",
                bool(marker_positions)
                if isinstance(marker_positions, list)
                else False,
            )
            if (
                not isinstance(start, int)
                or not isinstance(repeat_count, int)
                or not isinstance(marker_positions, list)
                or any(not isinstance(value, int) for value in marker_positions)
                or not isinstance(marker_table_present, bool)
            ):
                raise ResourcePipelineError(
                    f"{path}: tile {tile_index} run {run_index} is malformed"
                )
            runs.append(
                CommandBitstreamRun(
                    start=start,
                    repeat_count=repeat_count,
                    marker_positions=tuple(marker_positions),
                    marker_table_present=marker_table_present,
                )
            )
        tiles.append(tuple(runs))
    tail_bits = item.get("tail_bits")
    if not isinstance(tail_bits, str) or any(bit not in "01" for bit in tail_bits):
        raise ResourcePipelineError(f"{path}: invalid tail_bits")
    return CommandBitstreamRecipe(
        tile_count=tile_count,
        tiles=tuple(tiles),
        tail_bits=tail_bits,
    )


def _extract_command_bitstream_bank(
    rom: bytes,
    repository_root: Path,
    bank: _BulkGraphicsBank,
) -> None:
    packed = bytearray()
    streams: list[dict[str, object]] = []
    tile_offset = 0
    for segment in bank.segments:
        if len(rom) < segment.end:
            raise ResourcePipelineError(f"ROM ends before {segment.name}")
        encoded = rom[segment.start : segment.end]
        try:
            result = decode_command_bitstream(encoded)
            recipe = extract_command_bitstream_recipe(encoded)
        except CommandBitstreamError as error:
            raise ResourcePipelineError(f"{segment.name}: {error}") from error
        if result.loaded_size != segment.size:
            raise ResourcePipelineError(
                f"{segment.name}: decoder consumes {result.loaded_size} of "
                f"{segment.size} bytes"
            )
        streams.append(
            {
                "name": segment.name,
                "rom_range": [
                    f"0x{segment.start:06X}",
                    f"0x{segment.end:06X}",
                ],
                "atlas_tile_offset": tile_offset,
                "tile_count": result.tile_count,
                "compression": _bulk_recipe_value(recipe),
            }
        )
        packed.extend(result.packed)
        tile_offset += result.tile_count
    _write_bulk_graphics_atlas(repository_root, bank, bytes(packed))
    _write_json(
        _repo_path(repository_root, f"{bank.source_root}/bank.json"),
        {
            "format": "gunstar-command-bitstream-atlas-v1",
            "module": bank.module_source,
            "atlas": "tiles.png",
            "atlas_columns": BULK_GRAPHICS_ATLAS_COLUMNS,
            "preview_palette": [
                f"0x{word:04X}" for word in TILE_INDEX_PREVIEW_PALETTE
            ],
            "streams": streams,
        },
    )
    rebuilt = _build_command_bitstream_bank(repository_root, bank)
    for segment in bank.segments:
        if rebuilt[segment.name] != rom[segment.start : segment.end]:
            raise ResourcePipelineError(f"{segment.name} did not round-trip")


def _validate_bulk_bank_header(
    path: Path,
    document: object,
    bank: _BulkGraphicsBank,
    *,
    format_name: str,
) -> list[object]:
    if (
        not isinstance(document, dict)
        or document.get("format") != format_name
        or not isinstance(document.get("module"), str) or Path(document["module"]).name != Path(bank.module_source).name
        or document.get("atlas") != "tiles.png"
        or document.get("atlas_columns") != BULK_GRAPHICS_ATLAS_COLUMNS
        or document.get("preview_palette")
        != [f"0x{word:04X}" for word in TILE_INDEX_PREVIEW_PALETTE]
    ):
        raise ResourcePipelineError(f"{path}: invalid graphics-bank header")
    streams = document.get("streams")
    if not isinstance(streams, list) or len(streams) != len(bank.segments):
        raise ResourcePipelineError(
            f"{path}: expected {len(bank.segments)} stream records"
        )
    return streams


def _build_command_bitstream_bank(
    repository_root: Path,
    bank: _BulkGraphicsBank,
) -> dict[str, bytes]:
    json_path = _repo_path(repository_root, f"{bank.source_root}/bank.json")
    if not json_path.is_file():
        raise ResourcePipelineError(
            f"missing {json_path}; run make import-assets with the original ROM"
        )
    document = json.loads(json_path.read_text(encoding="utf-8"))
    stream_documents = _validate_bulk_bank_header(
        json_path,
        document,
        bank,
        format_name="gunstar-command-bitstream-atlas-v1",
    )
    tile_count = 0
    parsed: list[tuple[Segment, int, CommandBitstreamRecipe]] = []
    for segment, item in zip(bank.segments, stream_documents, strict=True):
        if not isinstance(item, dict):
            raise ResourcePipelineError(f"{json_path}: stream is not an object")
        item_tile_count = item.get("tile_count")
        if (
            item.get("name") != segment.name
            or item.get("rom_range")
            != [f"0x{segment.start:06X}", f"0x{segment.end:06X}"]
            or item.get("atlas_tile_offset") != tile_count
            or not isinstance(item_tile_count, int)
            or item_tile_count <= 0
        ):
            raise ResourcePipelineError(
                f"{json_path}: invalid metadata for {segment.name}"
            )
        recipe = _parse_bulk_recipe(
            json_path,
            item.get("compression"),
            tile_count=item_tile_count,
        )
        parsed.append((segment, tile_count, recipe))
        tile_count += item_tile_count
    packed = _read_bulk_graphics_atlas(
        repository_root,
        bank,
        tile_count=tile_count,
    )
    generated = _repo_path(repository_root, bank.generated_root)
    generated.mkdir(parents=True, exist_ok=True)
    outputs: dict[str, bytes] = {}
    for segment, tile_offset, recipe in parsed:
        tile_data = packed[
            tile_offset * 32 : (tile_offset + recipe.tile_count) * 32
        ]
        try:
            encoded = encode_command_bitstream_with_recipe(tile_data, recipe)
        except CommandBitstreamError as error:
            raise ResourcePipelineError(
                f"{json_path}: {segment.name}: {error}"
            ) from error
        if len(encoded) != segment.size:
            raise ResourcePipelineError(
                f"{segment.name}: encoder produced {len(encoded)} bytes, "
                f"expected {segment.size}"
            )
        (generated / f"{segment.name}.bin").write_bytes(encoded)
        outputs[segment.name] = encoded
    return outputs


def _extract_sprite_tile_bank(
    rom: bytes,
    repository_root: Path,
    bank: _BulkGraphicsBank,
) -> None:
    packed = bytearray()
    streams: list[dict[str, object]] = []
    tile_offset = 0
    expected_start = bank.segments[0].start
    for segment in bank.segments:
        if segment.start != expected_start or len(rom) < segment.end:
            raise ResourcePipelineError(
                f"{bank.name}: sprite blobs are not physically contiguous"
            )
        byte_length = int.from_bytes(rom[segment.start : segment.start + 2], "big")
        if byte_length + 2 != segment.size or byte_length % 32:
            raise ResourcePipelineError(
                f"{segment.name}: invalid length-prefixed tile blob"
            )
        tile_count = byte_length // 32
        streams.append(
            {
                "name": segment.name,
                "rom_range": [
                    f"0x{segment.start:06X}",
                    f"0x{segment.end:06X}",
                ],
                "atlas_tile_offset": tile_offset,
                "tile_count": tile_count,
            }
        )
        packed.extend(rom[segment.start + 2 : segment.end])
        tile_offset += tile_count
        expected_start = segment.end
    _write_bulk_graphics_atlas(repository_root, bank, bytes(packed))
    _write_json(
        _repo_path(repository_root, f"{bank.source_root}/bank.json"),
        {
            "format": "gunstar-length-prefixed-sprite-atlas-v1",
            "module": bank.module_source,
            "atlas": "tiles.png",
            "atlas_columns": BULK_GRAPHICS_ATLAS_COLUMNS,
            "preview_palette": [
                f"0x{word:04X}" for word in TILE_INDEX_PREVIEW_PALETTE
            ],
            "streams": streams,
        },
    )
    rebuilt = _build_sprite_tile_bank(repository_root, bank)
    expected = rom[bank.segments[0].start : bank.segments[-1].end]
    if rebuilt != expected:
        raise ResourcePipelineError(f"{bank.name} did not round-trip")


def _build_sprite_tile_bank(
    repository_root: Path,
    bank: _BulkGraphicsBank,
) -> bytes:
    json_path = _repo_path(repository_root, f"{bank.source_root}/bank.json")
    if not json_path.is_file():
        raise ResourcePipelineError(
            f"missing {json_path}; run make import-assets with the original ROM"
        )
    document = json.loads(json_path.read_text(encoding="utf-8"))
    stream_documents = _validate_bulk_bank_header(
        json_path,
        document,
        bank,
        format_name="gunstar-length-prefixed-sprite-atlas-v1",
    )
    tile_offset = 0
    parsed: list[tuple[Segment, int, int]] = []
    for segment, item in zip(bank.segments, stream_documents, strict=True):
        expected_tiles = (segment.size - 2) // 32
        if (
            not isinstance(item, dict)
            or item.get("name") != segment.name
            or item.get("rom_range")
            != [f"0x{segment.start:06X}", f"0x{segment.end:06X}"]
            or item.get("atlas_tile_offset") != tile_offset
            or item.get("tile_count") != expected_tiles
            or segment.size < 2
            or (segment.size - 2) % 32
        ):
            raise ResourcePipelineError(
                f"{json_path}: invalid metadata for {segment.name}"
            )
        parsed.append((segment, tile_offset, expected_tiles))
        tile_offset += expected_tiles
    packed = _read_bulk_graphics_atlas(
        repository_root,
        bank,
        tile_count=tile_offset,
    )
    output = bytearray()
    for segment, start_tile, tile_count in parsed:
        body = packed[start_tile * 32 : (start_tile + tile_count) * 32]
        output.extend(struct.pack(">H", len(body)))
        output.extend(body)
        if len(body) + 2 != segment.size:
            raise ResourcePipelineError(
                f"{segment.name}: rebuilt blob has the wrong size"
            )
    generated = _repo_path(repository_root, bank.generated_root)
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "bank.bin").write_bytes(output)
    return bytes(output)


def extract_bulk_graphics(rom: bytes, repository_root: Path) -> None:
    """Convert every supported raw graphics bank to indexed atlas source."""

    for bank in _bulk_graphics_banks(repository_root):
        if bank.kind == "command_bitstream_tiles":
            _extract_command_bitstream_bank(rom, repository_root, bank)
        elif bank.kind == "length_prefixed_sprite_tiles":
            _extract_sprite_tile_bank(rom, repository_root, bank)
        else:
            raise ResourcePipelineError(
                f"{bank.name}: unsupported graphics bank kind {bank.kind}"
            )


def _validate_command_bitstream_bindings(
    repository_root: Path,
    bank: _BulkGraphicsBank,
) -> None:
    """Require each annotated stream to include the file rebuilt for its name."""

    module_path = _repo_path(repository_root, bank.module_source)
    module_text = module_path.read_text(encoding="utf-8")
    included_paths = {
        (module_path.parent / match.group(1)).resolve()
        for match in BINARY_INCLUDE_PATTERN.finditer(module_text)
    }
    for segment in bank.segments:
        expected = f"{bank.generated_root}/{segment.name}.bin"
        expected_path = (repository_root / expected).resolve()
        if expected_path not in included_paths:
            raise ResourcePipelineError(
                f"{module_path}: @region {segment.name!r} does not include "
                f"its generated asset {expected!r}"
            )


def build_bulk_graphics(repository_root: Path) -> None:
    """Rebuild all automatically inventoried graphics banks."""

    for bank in _bulk_graphics_banks(repository_root):
        if bank.kind == "command_bitstream_tiles":
            _build_command_bitstream_bank(repository_root, bank)
            _validate_command_bitstream_bindings(repository_root, bank)
        elif bank.kind == "length_prefixed_sprite_tiles":
            _build_sprite_tile_bank(repository_root, bank)
        else:
            raise ResourcePipelineError(
                f"{bank.name}: unsupported graphics bank kind {bank.kind}"
            )


def _japanese_font_layout() -> _CompressedTileAtlasLayout:
    return _CompressedTileAtlasLayout(
        name="japanese_text_font",
        display_name="Japanese text font",
        asset_stem="font",
        start=JAPANESE_FONT_START,
        end=JAPANESE_FONT_END,
        tile_count=JAPANESE_FONT_TILE_COUNT,
        columns=JAPANESE_FONT_ATLAS_COLUMNS,
        rows=JAPANESE_FONT_ATLAS_ROWS,
        preview_palette=JAPANESE_FONT_PREVIEW_PALETTE,
    )


def _text_tile_font_layout() -> _CompressedTileAtlasLayout:
    return _CompressedTileAtlasLayout(
        name="text_tile_font",
        display_name="shared text tile font",
        asset_stem="font",
        start=TEXT_TILE_FONT_START,
        end=TEXT_TILE_FONT_END,
        tile_count=TEXT_TILE_FONT_TILE_COUNT,
        columns=TEXT_TILE_FONT_ATLAS_COLUMNS,
        rows=TEXT_TILE_FONT_ATLAS_ROWS,
        preview_palette=TEXT_TILE_FONT_PREVIEW_PALETTE,
    )


def _hud_life_tiles_layout(
    preview_palette: tuple[int, ...],
) -> _CompressedTileAtlasLayout:
    return _CompressedTileAtlasLayout(
        name="player_hud_life_tiles",
        display_name="player HUD LIFE label tiles",
        asset_stem="life",
        start=HUD_LIFE_TILES_START,
        end=HUD_LIFE_TILES_END,
        tile_count=HUD_LIFE_TILES_TILE_COUNT,
        columns=HUD_LIFE_TILES_ATLAS_COLUMNS,
        rows=HUD_LIFE_TILES_ATLAS_ROWS,
        preview_palette=preview_palette,
    )


def _command_tile_atlas_layouts() -> tuple[_CompressedTileAtlasLayout, ...]:
    return tuple(
        _CompressedTileAtlasLayout(
            name=name,
            display_name=display_name,
            asset_stem="tiles",
            start=start,
            end=end,
            tile_count=tile_count,
            columns=columns,
            rows=rows,
            preview_palette=TILE_INDEX_PREVIEW_PALETTE,
        )
        for name, display_name, start, end, tile_count, columns, rows in COMMAND_TILE_ATLAS_BANKS
    )


def _command_bitstream_recipe_document(
    recipe: CommandBitstreamRecipe,
    layout: _CompressedTileAtlasLayout,
) -> dict[str, object]:
    return {
        "format": "gunstar-command-bitstream-recipe-v1",
        "rom_range": [
            f"0x{layout.start:06X}",
            f"0x{layout.end:06X}",
        ],
        "tile_count": recipe.tile_count,
        "atlas_columns": layout.columns,
        "preview_palette": [
            f"0x{word:04X}" for word in layout.preview_palette
        ],
        "tiles": [
            [
                {
                    "start": run.start,
                    "repeat_count": run.repeat_count,
                    "marker_positions": list(run.marker_positions),
                    "marker_table_present": run.marker_table_present,
                }
                for run in tile
            ]
            for tile in recipe.tiles
        ],
        "tail_bits": recipe.tail_bits,
    }


def _extract_compressed_tile_atlas(
    rom: bytes,
    repository_root: Path,
    layout: _CompressedTileAtlasLayout,
) -> None:
    """Extract one command-bitstream tile bank as an indexed PNG."""

    if len(rom) < layout.end:
        raise ResourcePipelineError(f"ROM ends before the {layout.display_name}")
    encoded = rom[layout.start:layout.end]
    try:
        result = decode_command_bitstream(encoded)
        recipe = extract_command_bitstream_recipe(encoded)
    except CommandBitstreamError as error:
        raise ResourcePipelineError(
            f"{layout.display_name} bitstream is invalid: {error}"
        ) from error
    if (
        result.tile_count != layout.tile_count
        or result.loaded_size != len(encoded)
    ):
        raise ResourcePipelineError(
            f"{layout.display_name} has an unexpected tile count or encoded extent"
        )

    padded_tiles = result.packed + bytes(
        (layout.columns * layout.rows - layout.tile_count) * 32
    )
    source_root = _repo_path(repository_root, f"assets/source/{layout.name}")
    write_indexed_png(
        source_root / f"{layout.asset_stem}.png",
        layout.columns * 8,
        layout.rows * 8,
        decode_md_tiles(
            padded_tiles,
            layout.columns,
            layout.rows,
        ),
        list(layout.preview_palette),
    )
    _write_json(
        source_root / "compression.json",
        _command_bitstream_recipe_document(recipe, layout),
    )
    if _build_compressed_tile_atlas(repository_root, layout) != encoded:
        raise ResourcePipelineError(f"{layout.display_name} did not round-trip")


def extract_japanese_text_font(rom: bytes, repository_root: Path) -> None:
    """Extract the compressed 8x8 Japanese glyph bank as an indexed PNG."""

    _extract_compressed_tile_atlas(rom, repository_root, _japanese_font_layout())


def extract_text_tile_font(rom: bytes, repository_root: Path) -> None:
    """Extract the compressed shared 8x8 text font as an indexed PNG."""

    _extract_compressed_tile_atlas(rom, repository_root, _text_tile_font_layout())


def extract_player_hud_life_tiles(rom: bytes, repository_root: Path) -> None:
    """Extract the compressed LIFE label under its confirmed title palette."""

    palette = tuple(_palette_line(rom, HUD_LIFE_TILES_PREVIEW_PALETTE_ADDRESS))
    _extract_compressed_tile_atlas(
        rom, repository_root, _hud_life_tiles_layout(palette)
    )


def extract_command_tile_atlas_banks(rom: bytes, repository_root: Path) -> None:
    """Extract the three adjacent command-loaded tile banks as indexed PNGs."""

    for layout in _command_tile_atlas_layouts():
        _extract_compressed_tile_atlas(rom, repository_root, layout)


def _parse_command_bitstream_recipe(
    path: Path,
    document: object,
    layout: _CompressedTileAtlasLayout,
) -> CommandBitstreamRecipe:
    if not isinstance(document, dict):
        raise ResourcePipelineError(f"{path}: compression recipe is not an object")
    expected_header = {
        "format": "gunstar-command-bitstream-recipe-v1",
        "rom_range": [
            f"0x{layout.start:06X}",
            f"0x{layout.end:06X}",
        ],
        "tile_count": layout.tile_count,
        "atlas_columns": layout.columns,
        "preview_palette": [
            f"0x{word:04X}" for word in layout.preview_palette
        ],
    }
    for key, expected in expected_header.items():
        if document.get(key) != expected:
            raise ResourcePipelineError(f"{path}: invalid {key}")
    tile_documents = document.get("tiles")
    if (
        not isinstance(tile_documents, list)
        or len(tile_documents) != layout.tile_count
    ):
        raise ResourcePipelineError(
            f"{path}: expected {layout.tile_count} tile recipes"
        )
    tiles: list[tuple[CommandBitstreamRun, ...]] = []
    for tile_index, tile_document in enumerate(tile_documents):
        if not isinstance(tile_document, list) or not tile_document:
            raise ResourcePipelineError(
                f"{path}: tile {tile_index} needs at least one run"
            )
        runs: list[CommandBitstreamRun] = []
        for run_index, item in enumerate(tile_document):
            if not isinstance(item, dict):
                raise ResourcePipelineError(
                    f"{path}: tile {tile_index} run {run_index} is not an object"
                )
            markers = item.get("marker_positions")
            if not isinstance(markers, list) or any(
                not isinstance(value, int) for value in markers
            ):
                raise ResourcePipelineError(
                    f"{path}: tile {tile_index} run {run_index} has invalid markers"
                )
            start = item.get("start")
            repeat_count = item.get("repeat_count")
            marker_table_present = item.get(
                "marker_table_present", bool(markers)
            )
            if (
                not isinstance(start, int)
                or not isinstance(repeat_count, int)
                or not isinstance(marker_table_present, bool)
            ):
                raise ResourcePipelineError(
                    f"{path}: tile {tile_index} run {run_index} has invalid bounds"
                )
            runs.append(
                CommandBitstreamRun(
                    start=start,
                    repeat_count=repeat_count,
                    marker_positions=tuple(markers),
                    marker_table_present=marker_table_present,
                )
            )
        tiles.append(tuple(runs))
    tail_bits = document.get("tail_bits")
    if not isinstance(tail_bits, str) or any(bit not in "01" for bit in tail_bits):
        raise ResourcePipelineError(f"{path}: invalid tail_bits")
    return CommandBitstreamRecipe(
        tile_count=layout.tile_count,
        tiles=tuple(tiles),
        tail_bits=tail_bits,
    )


def _build_compressed_tile_atlas(
    repository_root: Path,
    layout: _CompressedTileAtlasLayout,
) -> bytes:
    """Encode one indexed atlas with its exact compression topology."""

    source_root = _repo_path(repository_root, f"assets/source/{layout.name}")
    png_path = source_root / f"{layout.asset_stem}.png"
    recipe_path = source_root / "compression.json"
    for path in (png_path, recipe_path):
        if not path.is_file():
            raise ResourcePipelineError(
                f"missing {path}; run make import-assets with the original ROM"
            )
    recipe = _parse_command_bitstream_recipe(
        recipe_path,
        json.loads(recipe_path.read_text(encoding="utf-8")),
        layout,
    )
    width, height, pixels, png_palette = read_indexed_png(png_path)
    expected_dimensions = (
        layout.columns * 8,
        layout.rows * 8,
    )
    if (width, height) != expected_dimensions:
        raise ResourcePipelineError(
            f"{png_path}: expected a {expected_dimensions[0]}x"
            f"{expected_dimensions[1]} tile atlas"
        )
    expected_palette = b"".join(
        bytes(_word_to_rgb(word)) for word in layout.preview_palette
    )
    if png_palette[: len(expected_palette)] != expected_palette:
        raise ResourcePipelineError(
            f"{png_path}: first 16 colors disagree with the preview palette"
        )
    all_tiles = encode_md_tiles(
        pixels,
        layout.columns,
        layout.rows,
    )
    packed_size = layout.tile_count * 32
    if any(all_tiles[packed_size:]):
        raise ResourcePipelineError(
            f"{png_path}: unused atlas cells after tile "
            f"{layout.tile_count - 1} must remain empty"
        )
    try:
        encoded = encode_command_bitstream_with_recipe(
            all_tiles[:packed_size], recipe
        )
    except CommandBitstreamError as error:
        raise ResourcePipelineError(f"{png_path}: {error}") from error
    if len(encoded) != layout.end - layout.start:
        raise ResourcePipelineError(
            f"{layout.display_name} encoder produced the wrong physical size"
        )
    generated = _repo_path(repository_root, f"assets/generated/{layout.name}")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / f"{layout.asset_stem}.bin").write_bytes(encoded)
    return encoded


def build_japanese_text_font(repository_root: Path) -> bytes:
    """Encode the editable Japanese font with its exact compression topology."""

    return _build_compressed_tile_atlas(repository_root, _japanese_font_layout())


def build_text_tile_font(repository_root: Path) -> bytes:
    """Encode the editable shared text font with exact compression topology."""

    return _build_compressed_tile_atlas(repository_root, _text_tile_font_layout())


def build_player_hud_life_tiles(repository_root: Path) -> bytes:
    """Encode the editable LIFE label with exact compression topology."""

    palette_bank = build_palette_bank(repository_root)
    offset = HUD_LIFE_TILES_PREVIEW_PALETTE_ADDRESS - PALETTE_BANK_START
    palette = tuple(struct.unpack(">16H", palette_bank[offset : offset + 32]))
    return _build_compressed_tile_atlas(
        repository_root, _hud_life_tiles_layout(palette)
    )


def build_command_tile_atlas_banks(repository_root: Path) -> dict[str, bytes]:
    """Encode all three adjacent atlases with exact compression topology."""

    return {
        layout.name: _build_compressed_tile_atlas(repository_root, layout)
        for layout in _command_tile_atlas_layouts()
    }


@dataclass(frozen=True)
class _MapDestination:
    """One decompressor target, retaining its hardware address space."""

    space: str
    address: int

    @property
    def label(self) -> str:
        return f"{self.space}:0x{self.address:04X}"


@dataclass(frozen=True)
class _MapCorpusStream:
    """One compressed map stream and the RAM-buffer contract that types it."""

    segment: Segment
    kind: str
    width: int
    height: int
    destinations: tuple[_MapDestination, ...]

    @property
    def layout(self) -> tuple[str, int, int, str, int, int]:
        return (
            self.segment.name,
            self.segment.start,
            self.segment.end,
            self.kind,
            self.width,
            self.height,
        )


def _map_layout_for_destination(
    destination: _MapDestination,
) -> tuple[str, int, int] | None:
    """Return the format proven by the shared map compositors."""

    if (
        destination.space == "RAM"
        and destination.address
        in {0x3000, 0x3C00, 0x4000, 0x4200, 0x4300, 0x5000}
    ):
        return "metatiles", 4, 4
    if destination.space == "RAM" and destination.address in {0x6000, 0x6800}:
        return "chunks", 8, 8
    if destination.space == "RAM" and destination.address in {0x7000, 0x7400}:
        return "coarse_map_rows", 32, 1
    if destination.space == "RAM" and destination.address == 0x7800:
        return "collision_attributes", 256, 1
    if destination.space == "VRAM" and destination.address == 0xE000:
        # Opcode 7 writes decompressed bytes directly to VDP data. The Game
        # Over/OPTIONS stream is exactly 64 name-table words x 28 visible rows.
        return "plane_tilemap_rows", 64, 1
    return None


def _map_corpus_streams(repository_root: Path) -> tuple[_MapCorpusStream, ...]:
    """Inventory typed map streams from manifest ownership and command lists."""

    config = load_rom_config(repository_root / "config/rom.toml")
    if config.rom_size is None:
        raise ResourcePipelineError("config/rom.toml needs rom_size")
    segments = load_manifest(
        repository_root / "config/segments.toml", config.rom_size
    )

    custom_developer_ranges: list[tuple[int, int]] = []
    loads: dict[int, set[tuple[int, _MapDestination]]] = {}
    source_paths = sorted(
        (
            *(repository_root / "asm").rglob("*.asm"),
            *(repository_root / "asm").rglob("*.s"),
        )
    )
    for asm_path in source_paths:
        text = asm_path.read_text(encoding="utf-8")
        for match in DEVELOPER_ASSET_PATTERN.finditer(text):
            source_path = match.group(1).replace("\\", "/")
            if not source_path.startswith(MAP_CORPUS_SOURCE_PREFIX):
                custom_developer_ranges.append(
                    (int(match.group(2), 16), int(match.group(3), 16))
                )
        for match in MAP_LOAD_PATTERN.finditer(text):
            start = int(match.group("start"), 16)
            end = int(match.group("end"), 16)
            space = match.group("space")
            ram_prefix = match.group("ram_prefix")
            if (space == "RAM") != (ram_prefix == "FFFF"):
                raise ResourcePipelineError(
                    f"{asm_path}: malformed {space} destination in map load comment"
                )
            destination = _MapDestination(
                space=space,
                address=int(match.group("address"), 16),
            )
            loads.setdefault(start, set()).add((end, destination))

    def covered_by_custom_asset(segment: Segment) -> bool:
        return any(
            start <= segment.start and segment.end <= end
            for start, end in custom_developer_ranges
        )

    streams: list[_MapCorpusStream] = []
    for segment in segments:
        if (
            segment.kind not in {"compressed_data", "structured_data"}
            or not (
                "byte_stream" in segment.name
                or "tilemap_stream" in segment.name
                or (
                    segment.name.startswith("stage_select_")
                    and segment.name.endswith("_stream")
                )
            )
            or covered_by_custom_asset(segment)
        ):
            continue
        references = loads.get(segment.start)
        if not references:
            continue
        if any(end != segment.end for end, _ in references):
            raise ResourcePipelineError(
                f"{segment.name}: command-list boundary disagrees with manifest"
            )
        destinations = tuple(
            sorted(
                {destination for _, destination in references},
                key=lambda item: (item.space, item.address),
            )
        )
        layouts = {
            layout
            for destination in destinations
            if (layout := _map_layout_for_destination(destination)) is not None
        }
        if len(layouts) != 1 or len(layouts) != len(
            {
                _map_layout_for_destination(destination)
                for destination in destinations
            }
        ):
            rendered = ", ".join(value.label for value in destinations)
            raise ResourcePipelineError(
                f"{segment.name}: incompatible map destinations {rendered}"
            )
        kind, width, height = layouts.pop()
        streams.append(
            _MapCorpusStream(
                segment=segment,
                kind=kind,
                width=width,
                height=height,
                destinations=destinations,
            )
        )
    return tuple(streams)


def _scene_map_record_document(
    name: str,
    start: int,
    end: int,
    kind: str,
    width: int,
    height: int,
    decoded: bytes,
) -> dict[str, object]:
    word_kinds = {"metatiles", "plane_tilemap_rows"}
    record_size = width * height * (2 if kind in word_kinds else 1)
    if len(decoded) % record_size:
        raise ResourcePipelineError(
            f"{name}: {len(decoded)} decoded bytes do not tile into "
            f"{width}x{height} {kind}"
        )
    records: list[list[object]] = []
    for offset in range(0, len(decoded), record_size):
        record = decoded[offset : offset + record_size]
        if kind in word_kinds:
            records.append(
                [
                    f"0x{value:04X}"
                    for value in struct.unpack(f">{width * height}H", record)
                ]
            )
        else:
            records.append(list(record))
    return {
        "name": name,
        "rom_range": [f"0x{start:06X}", f"0x{end:06X}"],
        "kind": kind,
        "width": width,
        "height": height,
        "records": records,
    }


def extract_map_corpus(rom: bytes, repository_root: Path) -> None:
    """Extract every command-list-owned map stream into structured records."""

    map_streams: list[dict[str, object]] = []
    recipe_streams = []
    streams = _map_corpus_streams(repository_root)
    for stream in streams:
        segment = stream.segment
        if len(rom) < segment.end:
            raise ResourcePipelineError(f"ROM ends before {segment.name}")
        encoded = rom[segment.start : segment.end]
        try:
            consumed, result = decode_length_prefixed_stream(encoded)
        except CommandCompressionError as error:
            raise ResourcePipelineError(f"{segment.name}: {error}") from error
        if consumed > len(encoded):
            raise ResourcePipelineError(
                f"{segment.name}: decoder consumed {consumed} of "
                f"{len(encoded)} bytes"
            )
        trailing = encoded[consumed:]
        map_document = _scene_map_record_document(
            *stream.layout, result.output
        )
        map_document["destinations"] = [
            destination.label for destination in stream.destinations
        ]
        map_streams.append(map_document)
        recipe_streams.append(
            {
                "name": segment.name,
                "rom_range": [
                    f"0x{segment.start:06X}",
                    f"0x{segment.end:06X}",
                ],
                "trailing_bytes": trailing.hex().upper(),
                "tokens": [
                    {
                        "kind": token.kind.value,
                        "output_offset": token.output_offset,
                        "output_size": token.output_size,
                        **(
                            {"distance": token.distance}
                            if token.distance is not None
                            else {}
                        ),
                    }
                    for token in extract_command_stream_recipe(result)
                ],
            }
        )

    source_root = _repo_path(repository_root, MAP_CORPUS_SOURCE_PREFIX)
    _write_json(
        source_root / "maps.json",
        {
            "format": "gunstar-map-resource-corpus-v1",
            "tile_attribute_format": "megadrive-vdp-name-table-word",
            "streams": map_streams,
        },
    )
    _write_json(
        source_root / "compression.json",
        {
            "format": "gunstar-command-token-recipes-v1",
            "streams": recipe_streams,
        },
    )
    rebuilt = build_map_corpus(repository_root)
    for stream in streams:
        segment = stream.segment
        if rebuilt[segment.name] != rom[segment.start : segment.end]:
            raise ResourcePipelineError(f"{segment.name} did not round-trip")


def extract_scene_map_resources(rom: bytes, repository_root: Path) -> None:
    """Extract the paired metatile/chunk streams into structured map JSON."""

    map_streams = []
    recipe_streams = []
    for name, start, end, kind, width, height in SCENE_MAP_STREAMS:
        if len(rom) < end:
            raise ResourcePipelineError(f"ROM ends before {name}")
        encoded = rom[start:end]
        try:
            consumed, result = decode_length_prefixed_stream(encoded)
        except CommandCompressionError as error:
            raise ResourcePipelineError(f"{name}: {error}") from error
        if consumed != len(encoded):
            raise ResourcePipelineError(
                f"{name}: decoder consumed {consumed} of {len(encoded)} bytes"
            )
        map_streams.append(
            _scene_map_record_document(
                name, start, end, kind, width, height, result.output
            )
        )
        recipe_streams.append(
            {
                "name": name,
                "rom_range": [f"0x{start:06X}", f"0x{end:06X}"],
                "tokens": [
                    {
                        "kind": token.kind.value,
                        "output_offset": token.output_offset,
                        "output_size": token.output_size,
                        **(
                            {"distance": token.distance}
                            if token.distance is not None
                            else {}
                        ),
                    }
                    for token in extract_command_stream_recipe(result)
                ],
            }
        )
    source_root = _repo_path(repository_root, "assets/source/scene_map_083590")
    _write_json(
        source_root / "maps.json",
        {
            "format": "gunstar-metatile-chunk-map-v1",
            "tile_attribute_format": "megadrive-vdp-name-table-word",
            "streams": map_streams,
        },
    )
    _write_json(
        source_root / "compression.json",
        {
            "format": "gunstar-command-token-recipes-v1",
            "streams": recipe_streams,
        },
    )
    rebuilt = build_scene_map_resources(repository_root)
    for name, start, end, _, _, _ in SCENE_MAP_STREAMS:
        if rebuilt[name] != rom[start:end]:
            raise ResourcePipelineError(f"{name} did not round-trip")


def _parse_scene_map_records(
    path: Path,
    item: object,
    expected: tuple[str, int, int, str, int, int],
) -> bytes:
    name, start, end, kind, width, height = expected
    if (
        not isinstance(item, dict)
        or item.get("name") != name
        or item.get("rom_range") != [f"0x{start:06X}", f"0x{end:06X}"]
        or item.get("kind") != kind
        or item.get("width") != width
        or item.get("height") != height
    ):
        raise ResourcePipelineError(f"{path}: invalid metadata for {name}")
    records = item.get("records")
    if not isinstance(records, list):
        raise ResourcePipelineError(f"{path}: {name} records must be a list")
    values_per_record = width * height
    output = bytearray()
    for record_index, record in enumerate(records):
        if not isinstance(record, list) or len(record) != values_per_record:
            raise ResourcePipelineError(
                f"{path}: {name} record {record_index} needs "
                f"{values_per_record} values"
            )
        try:
            values = [
                int(value, 0) if isinstance(value, str) else int(value)
                for value in record
            ]
        except (TypeError, ValueError) as error:
            raise ResourcePipelineError(
                f"{path}: {name} record {record_index} has an invalid value"
            ) from error
        word_kinds = {"metatiles", "plane_tilemap_rows"}
        limit = 0xFFFF if kind in word_kinds else 0xFF
        if any(not 0 <= value <= limit for value in values):
            raise ResourcePipelineError(
                f"{path}: {name} record {record_index} value exceeds "
                f"0x{limit:X}"
            )
        if kind in word_kinds:
            output.extend(struct.pack(f">{values_per_record}H", *values))
        else:
            output.extend(values)
    return bytes(output)


def _parse_scene_map_recipe(
    path: Path,
    item: object,
    expected: tuple[str, int, int, str, int, int],
) -> tuple[CommandTokenRecipe, ...]:
    name, start, end, _, _, _ = expected
    if (
        not isinstance(item, dict)
        or item.get("name") != name
        or item.get("rom_range") != [f"0x{start:06X}", f"0x{end:06X}"]
    ):
        raise ResourcePipelineError(f"{path}: invalid recipe metadata for {name}")
    token_items = item.get("tokens")
    if not isinstance(token_items, list) or not token_items:
        raise ResourcePipelineError(f"{path}: {name} needs token recipes")
    recipes = []
    for token_index, token_item in enumerate(token_items):
        if not isinstance(token_item, dict):
            raise ResourcePipelineError(
                f"{path}: {name} token {token_index} is not an object"
            )
        try:
            kind = TokenKind(str(token_item.get("kind")))
        except ValueError as error:
            raise ResourcePipelineError(
                f"{path}: {name} token {token_index} has an invalid kind"
            ) from error
        output_offset = token_item.get("output_offset")
        output_size = token_item.get("output_size")
        distance = token_item.get("distance")
        if (
            not isinstance(output_offset, int)
            or not isinstance(output_size, int)
            or (distance is not None and not isinstance(distance, int))
        ):
            raise ResourcePipelineError(
                f"{path}: {name} token {token_index} has invalid fields"
            )
        recipes.append(
            CommandTokenRecipe(
                kind=kind,
                output_offset=output_offset,
                output_size=output_size,
                distance=distance,
            )
        )
    return tuple(recipes)


def build_map_corpus(repository_root: Path) -> dict[str, bytes]:
    """Encode the complete structured map corpus with original token topology."""

    source_root = _repo_path(repository_root, MAP_CORPUS_SOURCE_PREFIX)
    maps_path = source_root / "maps.json"
    recipe_path = source_root / "compression.json"
    for path in (maps_path, recipe_path):
        if not path.is_file():
            raise ResourcePipelineError(
                f"missing {path}; run make import-assets with the original ROM"
            )
    maps_document = json.loads(maps_path.read_text(encoding="utf-8"))
    recipe_document = json.loads(recipe_path.read_text(encoding="utf-8"))
    map_items = (
        maps_document.get("streams") if isinstance(maps_document, dict) else None
    )
    recipe_items = (
        recipe_document.get("streams")
        if isinstance(recipe_document, dict)
        else None
    )
    streams = _map_corpus_streams(repository_root)
    if (
        not isinstance(maps_document, dict)
        or maps_document.get("format") != "gunstar-map-resource-corpus-v1"
        or maps_document.get("tile_attribute_format")
        != "megadrive-vdp-name-table-word"
        or not isinstance(map_items, list)
        or len(map_items) != len(streams)
        or not isinstance(recipe_document, dict)
        or recipe_document.get("format")
        != "gunstar-command-token-recipes-v1"
        or not isinstance(recipe_items, list)
        or len(recipe_items) != len(streams)
    ):
        raise ResourcePipelineError("map corpus source files have invalid headers")

    generated = _repo_path(repository_root, MAP_CORPUS_GENERATED_PREFIX)
    generated.mkdir(parents=True, exist_ok=True)
    outputs: dict[str, bytes] = {}
    for stream, map_item, recipe_item in zip(
        streams, map_items, recipe_items, strict=True
    ):
        expected = stream.layout
        name, start, end, _, _, _ = expected
        if (
            not isinstance(map_item, dict)
            or map_item.get("destinations")
            != [value.label for value in stream.destinations]
        ):
            raise ResourcePipelineError(
                f"{maps_path}: invalid destinations for {name}"
            )
        decoded = _parse_scene_map_records(maps_path, map_item, expected)
        recipe = _parse_scene_map_recipe(recipe_path, recipe_item, expected)
        trailing_text = (
            recipe_item.get("trailing_bytes")
            if isinstance(recipe_item, dict)
            else None
        )
        if not isinstance(trailing_text, str):
            raise ResourcePipelineError(
                f"{recipe_path}: {name} trailing_bytes must be hexadecimal"
            )
        try:
            trailing = bytes.fromhex(trailing_text)
        except ValueError as error:
            raise ResourcePipelineError(
                f"{recipe_path}: {name} trailing_bytes must be hexadecimal"
            ) from error
        try:
            payload = encode_command_stream_with_recipe(decoded, recipe)
        except CommandCompressionError as error:
            raise ResourcePipelineError(f"{maps_path}: {name}: {error}") from error
        if len(payload) > 0xFFFF:
            raise ResourcePipelineError(f"{name}: compressed payload is too large")
        encoded = struct.pack(">H", len(payload)) + payload + trailing
        if len(encoded) != end - start:
            raise ResourcePipelineError(
                f"{name}: encoder produced {len(encoded)} bytes, expected "
                f"{end - start}"
            )
        (generated / f"{name}.bin").write_bytes(encoded)
        outputs[name] = encoded
    return outputs


def build_scene_map_resources(repository_root: Path) -> dict[str, bytes]:
    """Encode structured metatile/chunk JSON into exact compressed streams."""

    source_root = _repo_path(repository_root, "assets/source/scene_map_083590")
    maps_path = source_root / "maps.json"
    recipe_path = source_root / "compression.json"
    for path in (maps_path, recipe_path):
        if not path.is_file():
            raise ResourcePipelineError(
                f"missing {path}; run make import-assets with the original ROM"
            )
    maps_document = json.loads(maps_path.read_text(encoding="utf-8"))
    recipe_document = json.loads(recipe_path.read_text(encoding="utf-8"))
    map_items = maps_document.get("streams") if isinstance(maps_document, dict) else None
    recipe_items = (
        recipe_document.get("streams")
        if isinstance(recipe_document, dict)
        else None
    )
    if (
        not isinstance(maps_document, dict)
        or maps_document.get("format") != "gunstar-metatile-chunk-map-v1"
        or maps_document.get("tile_attribute_format")
        != "megadrive-vdp-name-table-word"
        or not isinstance(map_items, list)
        or len(map_items) != len(SCENE_MAP_STREAMS)
        or not isinstance(recipe_document, dict)
        or recipe_document.get("format")
        != "gunstar-command-token-recipes-v1"
        or not isinstance(recipe_items, list)
        or len(recipe_items) != len(SCENE_MAP_STREAMS)
    ):
        raise ResourcePipelineError("scene map source files have invalid headers")

    generated = _repo_path(repository_root, "assets/generated/scene_map_083590")
    generated.mkdir(parents=True, exist_ok=True)
    outputs: dict[str, bytes] = {}
    for expected, map_item, recipe_item in zip(
        SCENE_MAP_STREAMS, map_items, recipe_items, strict=True
    ):
        name, start, end, _, _, _ = expected
        decoded = _parse_scene_map_records(maps_path, map_item, expected)
        recipe = _parse_scene_map_recipe(recipe_path, recipe_item, expected)
        try:
            payload = encode_command_stream_with_recipe(decoded, recipe)
        except CommandCompressionError as error:
            raise ResourcePipelineError(f"{maps_path}: {name}: {error}") from error
        if len(payload) > 0xFFFF:
            raise ResourcePipelineError(f"{name}: compressed payload is too large")
        encoded = struct.pack(">H", len(payload)) + payload
        if len(encoded) != end - start:
            raise ResourcePipelineError(
                f"{name}: encoder produced {len(encoded)} bytes, expected "
                f"{end - start}"
            )
        (generated / f"{name}.bin").write_bytes(encoded)
        outputs[name] = encoded
    return outputs


def _flush_english_text(commands: list[dict[str, object]], text: list[str]) -> None:
    if text:
        commands.append({"op": "text", "value": "".join(text)})
        text.clear()


def extract_english_text_scripts(rom: bytes, repository_root: Path) -> None:
    """Extract the complete English word-script bank into editable UTF-8 JSON."""

    if len(rom) < ENGLISH_TEXT_END:
        raise ResourcePipelineError("ROM ends before the English text bank")
    glyph_by_word = {word: glyph for glyph, word in ENGLISH_TEXT_GLYPHS.items()}
    scripts = []
    for label, region, start, end in ENGLISH_TEXT_SCRIPTS:
        commands: list[dict[str, object]] = []
        text: list[str] = []
        cursor = start
        while cursor < end:
            word = struct.unpack_from(">H", rom, cursor)[0]
            cursor += 2
            glyph = glyph_by_word.get(word)
            if glyph is not None:
                text.append(glyph)
                continue
            if word == 0x807B:
                if cursor + 2 > end or struct.unpack_from(">H", rom, cursor)[0] != 0x807B:
                    raise ResourcePipelineError(
                        f"{label}: unmatched dedicated ellipsis half"
                    )
                cursor += 2
                _flush_english_text(commands, text)
                commands.append({"op": "ellipsis"})
                continue

            _flush_english_text(commands, text)
            if word in (0xFFFA, 0xFFFE, 0xFFFD):
                if cursor + 2 > end:
                    raise ResourcePipelineError(f"{label}: truncated control")
                argument = struct.unpack_from(">H", rom, cursor)[0]
                cursor += 2
                operation = {
                    0xFFFA: "reset_cursor",
                    0xFFFE: "set_cursor",
                    0xFFFD: "delay_wait",
                }[word]
                commands.append({"op": operation, "value": f"0x{argument:04X}"})
            elif word == 0xFFFC:
                if cursor + 4 > end:
                    raise ResourcePipelineError(f"{label}: truncated call")
                target = struct.unpack_from(">I", rom, cursor)[0]
                cursor += 4
                target_name = ENGLISH_TEXT_CALLS.get(target)
                if target_name is None:
                    raise ResourcePipelineError(
                        f"{label}: unknown renderer callback 0x{target:06X}"
                    )
                commands.append(
                    {
                        "op": "call",
                        "target": target_name,
                        "address": f"0x{target:06X}",
                    }
                )
            elif word == 0xFFFB:
                commands.append({"op": "next_line_wait"})
            elif word == 0xFFFF:
                commands.append({"op": "end"})
            else:
                raise ResourcePipelineError(
                    f"{label}: unknown English text word 0x{word:04X}"
                )
        _flush_english_text(commands, text)
        if not commands or commands[-1] != {"op": "end"}:
            raise ResourcePipelineError(f"{label}: physical script does not end")
        scripts.append(
            {
                "label": label,
                "region": region,
                "start": f"0x{start:06X}",
                "end": f"0x{end:06X}",
                "commands": commands,
            }
        )

    source = _repo_path(repository_root, "assets/source/text/english.json")
    _write_json(
        source,
        {
            "format": "gunstar-word-script-v1",
            "encoding": "utf-8-with-named-renderer-controls",
            "scripts": scripts,
            "aliases": [
                {"label": label, "address": f"0x{address:06X}"}
                for label, address in ENGLISH_TEXT_ALIASES
            ],
        },
    )
    if build_english_text_scripts(repository_root) != rom[
        ENGLISH_TEXT_START:ENGLISH_TEXT_END
    ]:
        raise ResourcePipelineError("English text scripts did not round-trip")


def _parse_text_word(value: object, path: Path, context: str) -> int:
    try:
        parsed = int(value, 0) if isinstance(value, str) else int(value)
    except (TypeError, ValueError) as error:
        raise ResourcePipelineError(f"{path}: {context} must be a 16-bit value") from error
    if not 0 <= parsed <= 0xFFFF:
        raise ResourcePipelineError(f"{path}: {context} must be a 16-bit value")
    return parsed


def _validate_word_script_entries(
    data: bytes | bytearray,
    path: Path,
    label: str,
    start: int,
    aliases: tuple[tuple[str, int], ...],
) -> None:
    """Keep fixed directory entries on tokens, including shared script tails."""

    try:
        script = decode_text_script(bytes(data), 0, max_words=len(data) // 2)
    except ValueError as error:
        raise ResourcePipelineError(f"{path}: {label}: {error}") from error
    if script.end != len(data):
        raise ResourcePipelineError(f"{path}: {label} has bytes after end")
    token_starts = {start + token.offset for token in script.tokens}
    for alias, address in aliases:
        if start <= address < start + len(data) and address not in token_starts:
            raise ResourcePipelineError(
                f"{path}: {alias} must point to a script token, not a control argument"
            )


def build_english_text_scripts(repository_root: Path) -> bytes:
    """Encode the editable English scripts into the exact renderer word stream."""

    path = _repo_path(repository_root, "assets/source/text/english.json")
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    document = json.loads(path.read_text(encoding="utf-8"))
    scripts = document.get("scripts")
    expected_aliases = [
        {"label": label, "address": f"0x{address:06X}"}
        for label, address in ENGLISH_TEXT_ALIASES
    ]
    if (
        document.get("format") != "gunstar-word-script-v1"
        or document.get("encoding") != "utf-8-with-named-renderer-controls"
        or document.get("aliases") != expected_aliases
        or not isinstance(scripts, list)
        or len(scripts) != len(ENGLISH_TEXT_SCRIPTS)
    ):
        raise ResourcePipelineError(f"{path}: invalid English text metadata")

    call_by_name = {
        **_TEXT_CALLBACK_LEGACY_NAMES,
        **{name: address for address, name in ENGLISH_TEXT_CALLS.items()},
    }
    output = bytearray()
    for index, ((label, region, start, end), script) in enumerate(
        zip(ENGLISH_TEXT_SCRIPTS, scripts, strict=True)
    ):
        if (
            not isinstance(script, dict)
            or script.get("label") != label
            or script.get("region") != region
            or script.get("start") != f"0x{start:06X}"
            or script.get("end") != f"0x{end:06X}"
            or not isinstance(script.get("commands"), list)
        ):
            raise ResourcePipelineError(
                f"{path}: script {index} does not match the physical layout"
            )
        script_bytes = bytearray()
        commands = script["commands"]
        for command_index, command in enumerate(commands):
            if not isinstance(command, dict) or not isinstance(command.get("op"), str):
                raise ResourcePipelineError(
                    f"{path}: {label} command {command_index} is malformed"
                )
            operation = command["op"]
            if operation == "text":
                value = command.get("value")
                if not isinstance(value, str) or not value:
                    raise ResourcePipelineError(
                        f"{path}: {label} text command must be nonempty"
                    )
                try:
                    words = [ENGLISH_TEXT_GLYPHS[glyph] for glyph in value]
                except KeyError as error:
                    raise ResourcePipelineError(
                        f"{path}: {label} contains unsupported glyph {error.args[0]!r}"
                    ) from error
                script_bytes.extend(struct.pack(f">{len(words)}H", *words))
            elif operation == "ellipsis":
                script_bytes.extend(struct.pack(">2H", 0x807B, 0x807B))
            elif operation in {"reset_cursor", "set_cursor", "delay_wait"}:
                opcode = {
                    "reset_cursor": 0xFFFA,
                    "set_cursor": 0xFFFE,
                    "delay_wait": 0xFFFD,
                }[operation]
                argument = _parse_text_word(
                    command.get("value"), path, f"{label} {operation}"
                )
                script_bytes.extend(struct.pack(">2H", opcode, argument))
            elif operation == "call":
                target_name = command.get("target")
                target = call_by_name.get(target_name)
                if (
                    target is None
                    or command.get("address") != f"0x{target:06X}"
                ):
                    raise ResourcePipelineError(
                        f"{path}: {label} has an unknown or inconsistent callback"
                    )
                script_bytes.extend(struct.pack(">HI", 0xFFFC, target))
            elif operation == "next_line_wait":
                script_bytes.extend(struct.pack(">H", 0xFFFB))
            elif operation == "end":
                if command_index != len(commands) - 1:
                    raise ResourcePipelineError(
                        f"{path}: {label} has commands after end"
                    )
                script_bytes.extend(struct.pack(">H", 0xFFFF))
            else:
                raise ResourcePipelineError(
                    f"{path}: {label} has unknown operation {operation!r}"
                )
        expected_size = end - start
        if len(script_bytes) != expected_size:
            raise ResourcePipelineError(
                f"{path}: {label} encodes to {len(script_bytes)} bytes; "
                f"expected {expected_size}"
            )
        _validate_word_script_entries(
            script_bytes, path, label, start, ENGLISH_TEXT_ALIASES
        )
        output.extend(script_bytes)

    generated = _repo_path(repository_root, "assets/generated/text")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "english.bin").write_bytes(output)
    return bytes(output)


def _decode_japanese_character(word: int) -> str:
    glyph_by_code = {
        code: character for character, code in JAPANESE_TEXT_BASE_GLYPHS.items()
    }
    code = word & 0xFF
    character = glyph_by_code.get(code)
    if character is None:
        raise ResourcePipelineError(f"unknown Japanese font tile 0x{code:02X}")
    marks = word & 0x0300
    if marks == 0x0100:
        character = unicodedata.normalize("NFC", character + "\N{COMBINING KATAKANA-HIRAGANA VOICED SOUND MARK}")
    elif marks == 0x0200:
        character = unicodedata.normalize("NFC", character + "\N{COMBINING KATAKANA-HIRAGANA SEMI-VOICED SOUND MARK}")
    elif marks:
        raise ResourcePipelineError(
            f"Japanese glyph word 0x{word:04X} sets both sound marks"
        )
    return character


def _encode_japanese_character(character: str) -> int:
    if character == " ":
        return 0
    code = JAPANESE_TEXT_BASE_GLYPHS.get(character)
    if code is not None:
        return 0x8000 | code
    decomposed = unicodedata.normalize("NFD", character)
    if len(decomposed) == 2:
        base_code = JAPANESE_TEXT_BASE_GLYPHS.get(decomposed[0])
        mark = {
            "\N{COMBINING KATAKANA-HIRAGANA VOICED SOUND MARK}": 0x0100,
            "\N{COMBINING KATAKANA-HIRAGANA SEMI-VOICED SOUND MARK}": 0x0200,
        }.get(decomposed[1])
        if base_code is not None and mark is not None:
            return 0x8000 | mark | base_code
    raise ResourcePipelineError(f"unsupported Japanese glyph {character!r}")


def extract_japanese_text_scripts(rom: bytes, repository_root: Path) -> None:
    """Extract the Japanese word-script bank into editable Unicode JSON."""

    if len(rom) < JAPANESE_TEXT_END:
        raise ResourcePipelineError("ROM ends before the Japanese text bank")
    latin_by_word = {word: glyph for glyph, word in ENGLISH_TEXT_GLYPHS.items()}
    scripts = []
    for label, region, start, end in JAPANESE_TEXT_SCRIPTS:
        commands: list[dict[str, object]] = []
        text: list[str] = []
        text_operation: str | None = None

        def flush_text() -> None:
            nonlocal text_operation
            if text:
                commands.append({"op": text_operation, "value": "".join(text)})
                text.clear()
            text_operation = None

        def append_text(operation: str, character: str) -> None:
            nonlocal text_operation
            if text_operation != operation:
                flush_text()
                text_operation = operation
            text.append(character)

        cursor = start
        while cursor < end:
            word = struct.unpack_from(">H", rom, cursor)[0]
            cursor += 2
            if word == 0x807B:
                flush_text()
                if (
                    cursor + 2 <= end
                    and struct.unpack_from(">H", rom, cursor)[0] == 0x807B
                ):
                    cursor += 2
                    commands.append({"op": "ellipsis"})
                else:
                    commands.append({"op": "ellipsis_half"})
                continue
            if word in (0xFFFA, 0xFFFE, 0xFFFD):
                flush_text()
                if cursor + 2 > end:
                    raise ResourcePipelineError(f"{label}: truncated control")
                argument = struct.unpack_from(">H", rom, cursor)[0]
                cursor += 2
                commands.append(
                    {
                        "op": {
                            0xFFFA: "reset_cursor",
                            0xFFFE: "set_cursor",
                            0xFFFD: "delay_wait",
                        }[word],
                        "value": f"0x{argument:04X}",
                    }
                )
            elif word == 0xFFFC:
                flush_text()
                if cursor + 4 > end:
                    raise ResourcePipelineError(f"{label}: truncated call")
                target = struct.unpack_from(">I", rom, cursor)[0]
                cursor += 4
                target_name = ENGLISH_TEXT_CALLS.get(target)
                if target_name is None:
                    raise ResourcePipelineError(
                        f"{label}: unknown renderer callback 0x{target:06X}"
                    )
                commands.append(
                    {
                        "op": "call",
                        "target": target_name,
                        "address": f"0x{target:06X}",
                    }
                )
            elif word == 0xFFFB:
                flush_text()
                commands.append({"op": "next_line_wait"})
            elif word == 0xFFFF:
                flush_text()
                commands.append({"op": "end"})
            elif word == 0:
                append_text("text", " ")
            elif word < 0x8000:
                glyph = latin_by_word.get(word)
                if glyph is None:
                    raise ResourcePipelineError(
                        f"{label}: unknown shared-font word 0x{word:04X}"
                    )
                append_text("latin", glyph)
            else:
                try:
                    character = _decode_japanese_character(word)
                except ResourcePipelineError as error:
                    raise ResourcePipelineError(f"{label}: {error}") from error
                append_text("text", character)
        flush_text()
        if not commands or commands[-1] != {"op": "end"}:
            raise ResourcePipelineError(f"{label}: physical script does not end")
        scripts.append(
            {
                "label": label,
                "region": region,
                "start": f"0x{start:06X}",
                "end": f"0x{end:06X}",
                "commands": commands,
            }
        )

    source = _repo_path(repository_root, "assets/source/text/japanese.json")
    _write_json(
        source,
        {
            "format": "gunstar-word-script-v1",
            "language": "ja",
            "encoding": "utf-8-with-named-renderer-controls",
            "scripts": scripts,
            "aliases": [
                {"label": label, "address": f"0x{address:06X}"}
                for label, address in JAPANESE_TEXT_ALIASES
            ],
        },
    )
    if build_japanese_text_scripts(repository_root) != rom[
        JAPANESE_TEXT_START:JAPANESE_TEXT_END
    ]:
        raise ResourcePipelineError("Japanese text scripts did not round-trip")


def build_japanese_text_scripts(repository_root: Path) -> bytes:
    """Encode editable Japanese Unicode scripts to exact renderer words."""

    path = _repo_path(repository_root, "assets/source/text/japanese.json")
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    document = json.loads(path.read_text(encoding="utf-8"))
    scripts = document.get("scripts")
    expected_aliases = [
        {"label": label, "address": f"0x{address:06X}"}
        for label, address in JAPANESE_TEXT_ALIASES
    ]
    if (
        document.get("format") != "gunstar-word-script-v1"
        or document.get("language") != "ja"
        or document.get("encoding") != "utf-8-with-named-renderer-controls"
        or document.get("aliases") != expected_aliases
        or not isinstance(scripts, list)
        or len(scripts) != len(JAPANESE_TEXT_SCRIPTS)
    ):
        raise ResourcePipelineError(f"{path}: invalid Japanese text metadata")

    call_by_name = {
        **_TEXT_CALLBACK_LEGACY_NAMES,
        **{name: address for address, name in ENGLISH_TEXT_CALLS.items()},
    }
    output = bytearray()
    for index, ((label, region, start, end), script) in enumerate(
        zip(JAPANESE_TEXT_SCRIPTS, scripts, strict=True)
    ):
        if (
            not isinstance(script, dict)
            or script.get("label") != label
            or script.get("region") != region
            or script.get("start") != f"0x{start:06X}"
            or script.get("end") != f"0x{end:06X}"
            or not isinstance(script.get("commands"), list)
        ):
            raise ResourcePipelineError(
                f"{path}: script {index} does not match the physical layout"
            )
        script_bytes = bytearray()
        commands = script["commands"]
        for command_index, command in enumerate(commands):
            if not isinstance(command, dict) or not isinstance(command.get("op"), str):
                raise ResourcePipelineError(
                    f"{path}: {label} command {command_index} is malformed"
                )
            operation = command["op"]
            if operation in {"text", "latin"}:
                value = command.get("value")
                if not isinstance(value, str) or not value:
                    raise ResourcePipelineError(
                        f"{path}: {label} {operation} command must be nonempty"
                    )
                try:
                    if operation == "text":
                        words = [_encode_japanese_character(glyph) for glyph in value]
                    else:
                        words = [ENGLISH_TEXT_GLYPHS[glyph] for glyph in value]
                except (KeyError, ResourcePipelineError) as error:
                    detail = (
                        f"unsupported shared-font glyph {error.args[0]!r}"
                        if isinstance(error, KeyError)
                        else str(error)
                    )
                    raise ResourcePipelineError(
                        f"{path}: {label} contains {detail}"
                    ) from error
                script_bytes.extend(struct.pack(f">{len(words)}H", *words))
            elif operation == "ellipsis":
                script_bytes.extend(struct.pack(">2H", 0x807B, 0x807B))
            elif operation == "ellipsis_half":
                script_bytes.extend(struct.pack(">H", 0x807B))
            elif operation in {"reset_cursor", "set_cursor", "delay_wait"}:
                opcode = {
                    "reset_cursor": 0xFFFA,
                    "set_cursor": 0xFFFE,
                    "delay_wait": 0xFFFD,
                }[operation]
                argument = _parse_text_word(
                    command.get("value"), path, f"{label} {operation}"
                )
                script_bytes.extend(struct.pack(">2H", opcode, argument))
            elif operation == "call":
                target = call_by_name.get(command.get("target"))
                if target is None or command.get("address") != f"0x{target:06X}":
                    raise ResourcePipelineError(
                        f"{path}: {label} has an unknown or inconsistent callback"
                    )
                script_bytes.extend(struct.pack(">HI", 0xFFFC, target))
            elif operation == "next_line_wait":
                script_bytes.extend(struct.pack(">H", 0xFFFB))
            elif operation == "end":
                if command_index != len(commands) - 1:
                    raise ResourcePipelineError(
                        f"{path}: {label} has commands after end"
                    )
                script_bytes.extend(struct.pack(">H", 0xFFFF))
            else:
                raise ResourcePipelineError(
                    f"{path}: {label} has unknown operation {operation!r}"
                )
        expected_size = end - start
        if len(script_bytes) != expected_size:
            raise ResourcePipelineError(
                f"{path}: {label} encodes to {len(script_bytes)} bytes; "
                f"expected {expected_size}"
            )
        _validate_word_script_entries(
            script_bytes, path, label, start, JAPANESE_TEXT_ALIASES
        )
        output.extend(script_bytes)

    generated = _repo_path(repository_root, "assets/generated/text")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "japanese.bin").write_bytes(output)
    return bytes(output)


def _banner_decode_text(codes: bytes, context: str) -> str:
    glyph_by_code = {code: glyph for glyph, code in ENGLISH_TEXT_GLYPHS.items()}
    try:
        return "".join(glyph_by_code[code] for code in codes)
    except KeyError as error:
        raise ResourcePipelineError(
            f"{context}: unknown banner glyph code 0x{error.args[0]:02X}"
        ) from error


def _banner_encode_text(text: object, path: Path, context: str) -> bytes:
    if not isinstance(text, str) or not text:
        raise ResourcePipelineError(f"{path}: {context} text must be nonempty")
    try:
        return bytes(ENGLISH_TEXT_GLYPHS[glyph] for glyph in text)
    except KeyError as error:
        raise ResourcePipelineError(
            f"{path}: {context} contains unsupported glyph {error.args[0]!r}"
        ) from error


def _decode_paced_banner_record(
    rom: bytes, start: int
) -> tuple[int, dict[str, object]]:
    cursor = start
    clear = rom[cursor] == 0xFE
    if clear:
        cursor += 1
    if cursor + 3 > len(rom):
        raise ResourcePipelineError(
            f"paced banner record 0x{start:06X} is truncated"
        )
    x, y, delay = rom[cursor : cursor + 3]
    cursor += 3
    codes = bytearray()
    continues = False
    while cursor < len(rom):
        code = rom[cursor]
        cursor += 1
        if code == 0xFF:
            break
        if code & 0x80:
            codes.append(code & 0x7F)
            continues = True
            break
        codes.append(code)
    else:
        raise ResourcePipelineError(
            f"paced banner record 0x{start:06X} is unterminated"
        )
    return cursor, {
        "kind": "paced",
        "clear": clear,
        "x": f"0x{x:02X}",
        "y": f"0x{y:02X}",
        "delay": f"0x{delay:02X}",
        "text": _banner_decode_text(
            bytes(codes), f"paced banner record 0x{start:06X}"
        ),
        "continues": continues,
    }


def _decode_immediate_banner_record(
    rom: bytes, start: int
) -> tuple[int, dict[str, object]]:
    if start + 2 > len(rom):
        raise ResourcePipelineError(
            f"immediate banner record 0x{start:06X} is truncated"
        )
    cursor = start + 2
    lines: list[dict[str, str]] = []
    x, y = rom[start : start + 2]
    codes = bytearray()
    while cursor < len(rom):
        code = rom[cursor]
        cursor += 1
        if code == 0xFF:
            lines.append(
                {
                    "x": f"0x{x:02X}",
                    "y": f"0x{y:02X}",
                    "text": _banner_decode_text(
                        bytes(codes),
                        f"immediate banner record 0x{start:06X}",
                    ),
                }
            )
            return cursor, {"kind": "immediate", "lines": lines}
        if code == 0x80:
            lines.append(
                {
                    "x": f"0x{x:02X}",
                    "y": f"0x{y:02X}",
                    "text": _banner_decode_text(
                        bytes(codes),
                        f"immediate banner record 0x{start:06X}",
                    ),
                }
            )
            if cursor + 2 > len(rom):
                break
            x, y = rom[cursor : cursor + 2]
            cursor += 2
            codes.clear()
        else:
            codes.append(code)
    raise ResourcePipelineError(
        f"immediate banner record 0x{start:06X} is unterminated"
    )


def _banner_label(prefix: str, text: str) -> str:
    words = "".join(character if character.isalnum() else " " for character in text)
    suffix = "".join(word.capitalize() for word in words.split()) or "Blank"
    return prefix + suffix


def _name_banner_records(records: dict[int, dict[str, object]]) -> None:
    counts: dict[str, list[int]] = {}
    for address in sorted(records):
        record = records[address]
        if address in BANNER_PUBLIC_RECORDS:
            record["label"] = BANNER_PUBLIC_RECORDS[address]
            continue
        if record["kind"] == "paced":
            base = _banner_label("BannerLine_", str(record["text"]))
        else:
            lines = record["lines"]
            assert isinstance(lines, list) and isinstance(lines[0], dict)
            base = _banner_label("BannerText_", str(lines[0]["text"]))
        counts.setdefault(base, []).append(address)
    for base, addresses in counts.items():
        if len(addresses) == 1:
            records[addresses[0]]["label"] = base
        else:
            for index, address in enumerate(addresses, start=1):
                records[address]["label"] = f"{base}_{index:02d}"


def extract_banner_messages(rom: bytes, repository_root: Path) -> None:
    """Extract banner glyph lists, pointers, and both text record formats."""

    if len(rom) < BANNER_END:
        raise ResourcePipelineError("ROM ends before the banner-message bank")
    glyph_lists = []
    for start, label in BANNER_GLYPH_LISTS:
        cursor = start
        glyphs = []
        while True:
            pointer = struct.unpack_from(">I", rom, cursor)[0]
            cursor += 4
            if pointer == 0xFFFFFFFF:
                break
            glyph_label = BANNER_GLYPH_POINTERS.get(pointer)
            if glyph_label is None:
                raise ResourcePipelineError(
                    f"{label}: unknown shared glyph pointer 0x{pointer:06X}"
                )
            glyphs.append(
                {"label": glyph_label, "address": f"0x{pointer:06X}"}
            )
        glyph_lists.append(
            {"label": label, "address": f"0x{start:06X}", "glyphs": glyphs}
        )
    if cursor != BANNER_GLYPH_LIST_END:
        raise ResourcePipelineError("banner glyph lists do not fill their section")

    message_pointers = [
        struct.unpack_from(">I", rom, address)[0]
        for address in range(
            BANNER_GLYPH_LIST_END, BANNER_MESSAGE_LIST_END, 4
        )
    ]
    records: dict[int, dict[str, object]] = {}
    record_ends: dict[int, int] = {}
    for address in sorted(set(message_pointers)):
        end, record = _decode_paced_banner_record(rom, address)
        records[address] = record
        record_ends[address] = end
    for address in BANNER_IMMEDIATE_SEEDS:
        end, record = _decode_immediate_banner_record(rom, address)
        if address in records:
            raise ResourcePipelineError(
                f"banner record 0x{address:06X} has two renderer formats"
            )
        records[address] = record
        record_ends[address] = end
    _name_banner_records(records)

    owners: dict[int, int] = {}
    for address, end in record_ends.items():
        for byte_address in range(address, end):
            previous = owners.setdefault(byte_address, address)
            if previous != address:
                raise ResourcePipelineError(
                    f"banner records overlap at 0x{byte_address:06X}"
                )
    gaps = [
        address
        for address in range(BANNER_MESSAGE_LIST_END, BANNER_END - 1)
        if address not in owners
    ]
    if gaps or rom[BANNER_END - 1] != 0xFF:
        first = gaps[0] if gaps else BANNER_END - 1
        raise ResourcePipelineError(
            f"banner record coverage fails at 0x{first:06X}"
        )

    record_documents = []
    for address in sorted(records):
        record_documents.append(
            {
                "label": records[address].pop("label"),
                "address": f"0x{address:06X}",
                **records[address],
            }
        )
    label_by_address = {
        int(record["address"], 0): record["label"]
        for record in record_documents
    }
    source = _repo_path(repository_root, "assets/source/text/banner_messages.json")
    _write_json(
        source,
        {
            "format": "gunstar-banner-messages-v1",
            "glyph_uploads": glyph_lists,
            "message_pointers": [
                {
                    "index": index,
                    "target": label_by_address[pointer],
                    "address": f"0x{pointer:06X}",
                }
                for index, pointer in enumerate(message_pointers)
            ],
            "records": record_documents,
            "alignment_padding": "0xFF",
        },
    )
    if build_banner_messages(repository_root) != rom[BANNER_START:BANNER_END]:
        raise ResourcePipelineError("banner messages did not round-trip")


def _parse_banner_byte(value: object, path: Path, context: str) -> int:
    word = _parse_text_word(value, path, context)
    if word > 0xFF:
        raise ResourcePipelineError(f"{path}: {context} must be an 8-bit value")
    return word


def _encode_banner_record(
    record: dict[str, object], path: Path, context: str
) -> bytes:
    kind = record.get("kind")
    if kind == "paced":
        text = _banner_encode_text(record.get("text"), path, context)
        output = bytearray(b"\xFE" if record.get("clear") is True else b"")
        if record.get("clear") not in {True, False}:
            raise ResourcePipelineError(f"{path}: {context} clear must be boolean")
        output.extend(
            (
                _parse_banner_byte(record.get("x"), path, f"{context} x"),
                _parse_banner_byte(record.get("y"), path, f"{context} y"),
                _parse_banner_byte(
                    record.get("delay"), path, f"{context} delay"
                ),
            )
        )
        continues = record.get("continues")
        if continues is True:
            if text[-1] & 0x80:
                raise ResourcePipelineError(f"{path}: {context} invalid final glyph")
            output.extend(text[:-1])
            output.append(text[-1] | 0x80)
        elif continues is False:
            output.extend(text)
            output.append(0xFF)
        else:
            raise ResourcePipelineError(
                f"{path}: {context} continues must be boolean"
            )
        return bytes(output)
    if kind == "immediate":
        lines = record.get("lines")
        if not isinstance(lines, list) or not lines:
            raise ResourcePipelineError(f"{path}: {context} needs visible lines")
        output = bytearray()
        for index, line in enumerate(lines):
            if not isinstance(line, dict):
                raise ResourcePipelineError(
                    f"{path}: {context} line {index} is malformed"
                )
            if index:
                output.append(0x80)
            output.extend(
                (
                    _parse_banner_byte(
                        line.get("x"), path, f"{context} line {index} x"
                    ),
                    _parse_banner_byte(
                        line.get("y"), path, f"{context} line {index} y"
                    ),
                )
            )
            output.extend(
                _banner_encode_text(
                    line.get("text"), path, f"{context} line {index}"
                )
            )
        output.append(0xFF)
        return bytes(output)
    raise ResourcePipelineError(f"{path}: {context} has unknown record kind")


def build_banner_messages(repository_root: Path) -> bytes:
    """Encode the editable banner-message graph into its exact ROM bank."""

    path = _repo_path(repository_root, "assets/source/text/banner_messages.json")
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    document = json.loads(path.read_text(encoding="utf-8"))
    glyph_lists = document.get("glyph_uploads")
    message_pointers = document.get("message_pointers")
    records = document.get("records")
    if (
        document.get("format") != "gunstar-banner-messages-v1"
        or document.get("alignment_padding") != "0xFF"
        or not isinstance(glyph_lists, list)
        or len(glyph_lists) != len(BANNER_GLYPH_LISTS)
        or not isinstance(message_pointers, list)
        or len(message_pointers)
        != (BANNER_MESSAGE_LIST_END - BANNER_GLYPH_LIST_END) // 4
        or not isinstance(records, list)
    ):
        raise ResourcePipelineError(f"{path}: invalid banner-message metadata")

    output = bytearray()
    for item, (start, label) in zip(
        glyph_lists, BANNER_GLYPH_LISTS, strict=True
    ):
        if (
            not isinstance(item, dict)
            or item.get("label") != label
            or item.get("address") != f"0x{start:06X}"
            or not isinstance(item.get("glyphs"), list)
        ):
            raise ResourcePipelineError(f"{path}: invalid glyph upload {label}")
        for glyph in item["glyphs"]:
            if not isinstance(glyph, dict):
                raise ResourcePipelineError(f"{path}: malformed glyph in {label}")
            address_text = glyph.get("address")
            try:
                address = int(address_text, 0)
            except (TypeError, ValueError) as error:
                raise ResourcePipelineError(
                    f"{path}: malformed glyph address in {label}"
                ) from error
            if BANNER_GLYPH_POINTERS.get(address) != glyph.get("label"):
                raise ResourcePipelineError(
                    f"{path}: unknown glyph in upload {label}"
                )
            output.extend(struct.pack(">I", address))
        output.extend(b"\xFF\xFF\xFF\xFF")
    if len(output) != BANNER_GLYPH_LIST_END - BANNER_START:
        raise ResourcePipelineError(f"{path}: glyph upload section changed size")

    records_by_label: dict[str, dict[str, object]] = {}
    records_by_address: dict[int, dict[str, object]] = {}
    for record in records:
        if (
            not isinstance(record, dict)
            or not isinstance(record.get("label"), str)
            or not isinstance(record.get("address"), str)
        ):
            raise ResourcePipelineError(f"{path}: malformed banner record")
        try:
            address = int(record["address"], 0)
        except ValueError as error:
            raise ResourcePipelineError(
                f"{path}: malformed banner record address"
            ) from error
        label = record["label"]
        if label in records_by_label or address in records_by_address:
            raise ResourcePipelineError(f"{path}: duplicate banner record")
        records_by_label[label] = record
        records_by_address[address] = record
    immediate_addresses = {
        address
        for address, record in records_by_address.items()
        if record.get("kind") == "immediate"
    }
    if immediate_addresses != set(BANNER_IMMEDIATE_SEEDS):
        raise ResourcePipelineError(f"{path}: immediate record roots changed")
    for address, label in BANNER_PUBLIC_RECORDS.items():
        if records_by_address.get(address, {}).get("label") != label:
            raise ResourcePipelineError(
                f"{path}: public symbol {label} moved or was renamed"
            )

    for index, pointer in enumerate(message_pointers):
        if (
            not isinstance(pointer, dict)
            or pointer.get("index") != index
            or not isinstance(pointer.get("target"), str)
        ):
            raise ResourcePipelineError(
                f"{path}: malformed message pointer {index}"
            )
        target = records_by_label.get(pointer["target"])
        if target is None or target.get("kind") != "paced":
            raise ResourcePipelineError(
                f"{path}: message pointer {index} does not target paced text"
            )
        address = int(str(target["address"]), 0)
        if pointer.get("address") != f"0x{address:06X}":
            raise ResourcePipelineError(
                f"{path}: message pointer {index} address disagrees with target"
            )
        output.extend(struct.pack(">I", address))
    if len(output) != BANNER_MESSAGE_LIST_END - BANNER_START:
        raise ResourcePipelineError(f"{path}: message pointer section changed size")

    for address in sorted(records_by_address):
        expected_address = BANNER_START + len(output)
        if address != expected_address:
            raise ResourcePipelineError(
                f"{path}: banner record gap at 0x{expected_address:06X}"
            )
        record = records_by_address[address]
        output.extend(
            _encode_banner_record(record, path, str(record["label"]))
        )
    output.append(0xFF)
    if len(output) != BANNER_END - BANNER_START:
        raise ResourcePipelineError(
            f"{path}: banner bank encodes to {len(output)} bytes; "
            f"expected {BANNER_END - BANNER_START}"
        )
    generated = _repo_path(repository_root, "assets/generated/text")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "banner_messages.bin").write_bytes(output)
    return bytes(output)


def extract_options_visual_data(rom: bytes, repository_root: Path) -> None:
    """Extract the Options tile streams, tilemap, and numeric scroll curve."""

    if len(rom) < OPTIONS_VISUAL_CURVE_END:
        raise ResourcePipelineError("ROM ends before the Options visual data")
    commands: list[dict[str, object]] = []
    for index, name in enumerate(OPTIONS_VISUAL_COMMAND_NAMES):
        start = (
            OPTIONS_VISUAL_COMMANDS_START
            + index * OPTIONS_VISUAL_COMMAND_RECORD_SIZE
        )
        record = rom[start : start + OPTIONS_VISUAL_COMMAND_RECORD_SIZE]
        attributes, destination = struct.unpack(">HI", record[:6])
        encoded_tiles = record[6:]
        try:
            terminator = encoded_tiles.index(0xFF)
        except ValueError as error:
            raise ResourcePipelineError(
                f"Options visual command {name} has no 0xFF terminator"
            ) from error
        if any(value != 0xFF for value in encoded_tiles[terminator + 1 :]):
            raise ResourcePipelineError(
                f"Options visual command {name} has non-0xFF alignment bytes"
            )
        commands.append(
            {
                "name": name,
                "tile_attributes": f"0x{attributes:04X}",
                "vdp_destination_command": f"0x{destination:08X}",
                "tile_indices": [
                    f"0x{value:02X}" for value in encoded_tiles[:terminator]
                ],
            }
        )
    ending_color_words = struct.unpack(
        f">{(OPTIONS_VISUAL_ENDING_COLORS_END - OPTIONS_VISUAL_ENDING_COLORS_START) // 2}H",
        rom[OPTIONS_VISUAL_ENDING_COLORS_START:OPTIONS_VISUAL_ENDING_COLORS_END],
    )
    curve_words = struct.unpack(
        f">{(OPTIONS_VISUAL_CURVE_END - OPTIONS_VISUAL_CURVE_START) // 2}H",
        rom[OPTIONS_VISUAL_CURVE_START:OPTIONS_VISUAL_CURVE_END],
    )
    _write_json(
        _repo_path(repository_root, OPTIONS_VISUAL_SOURCE),
        {
            "format": "gunstar-options-visual-data-v2",
            "commands": commands,
            "ending_color_words": [f"0x{value:04X}" for value in ending_color_words],
            "numeric_curve_words": [
                f"0x{value:04X}" for value in curve_words
            ],
        },
    )
    rebuilt = build_options_visual_data(repository_root)
    expected = {
        "option_commands": rom[
            OPTIONS_VISUAL_COMMANDS_START:OPTIONS_VISUAL_COMMANDS_END
        ],
        "ending_color_stream": rom[
            OPTIONS_VISUAL_ENDING_COLORS_START:OPTIONS_VISUAL_ENDING_COLORS_END
        ],
        "numeric_curve": rom[
            OPTIONS_VISUAL_CURVE_START:OPTIONS_VISUAL_CURVE_END
        ],
    }
    if rebuilt != expected:
        raise ResourcePipelineError("Options visual data did not round-trip")


def build_options_visual_data(repository_root: Path) -> dict[str, bytes]:
    """Build menu commands, ending H-Int colors and the title's numeric curve."""

    path = _repo_path(repository_root, OPTIONS_VISUAL_SOURCE)
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    try:
        document = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        raise ResourcePipelineError(f"{path}: {error}") from error
    version = document.get("format")
    if version not in ("gunstar-options-visual-data-v1", "gunstar-options-visual-data-v2"):
        raise ResourcePipelineError(f"{path}: unsupported Options visual format")
    commands = document.get("commands")
    if not isinstance(commands, list) or len(commands) != len(
        OPTIONS_VISUAL_COMMAND_NAMES
    ):
        raise ResourcePipelineError(
            f"{path}: commands must contain "
            f"{len(OPTIONS_VISUAL_COMMAND_NAMES)} records"
        )
    command_payload = bytearray()
    for index, (record, expected_name) in enumerate(
        zip(commands, OPTIONS_VISUAL_COMMAND_NAMES)
    ):
        if not isinstance(record, dict) or record.get("name") != expected_name:
            raise ResourcePipelineError(
                f"{path}: command {index} must be named {expected_name}"
            )
        attributes = _parse_text_word(
            record.get("tile_attributes"),
            path,
            f"{expected_name} tile_attributes",
        )
        destination_value = record.get("vdp_destination_command")
        try:
            destination = (
                int(destination_value, 0)
                if isinstance(destination_value, str)
                else int(destination_value)
            )
        except (TypeError, ValueError) as error:
            raise ResourcePipelineError(
                f"{path}: {expected_name} vdp_destination_command "
                "must be a 32-bit value"
            ) from error
        if not 0 <= destination <= 0xFFFFFFFF:
            raise ResourcePipelineError(
                f"{path}: {expected_name} vdp_destination_command "
                "must be a 32-bit value"
            )
        tiles = record.get("tile_indices")
        if not isinstance(tiles, list) or len(tiles) > 11:
            raise ResourcePipelineError(
                f"{path}: {expected_name} tile_indices must contain "
                "at most 11 bytes"
            )
        encoded_tiles = bytearray()
        for tile_index, value in enumerate(tiles):
            parsed = _parse_text_word(
                value,
                path,
                f"{expected_name} tile_indices[{tile_index}]",
            )
            if parsed > 0xFD:
                raise ResourcePipelineError(
                    f"{path}: {expected_name} tile index {tile_index} "
                    "collides with the stream terminators"
                )
            encoded_tiles.append(parsed)
        record_payload = bytearray(struct.pack(">HI", attributes, destination))
        record_payload.extend(encoded_tiles)
        record_payload.append(0xFF)
        record_payload.extend(
            b"\xFF" * (OPTIONS_VISUAL_COMMAND_RECORD_SIZE - len(record_payload))
        )
        if len(record_payload) != OPTIONS_VISUAL_COMMAND_RECORD_SIZE:
            raise ResourcePipelineError(
                f"{path}: {expected_name} does not fit its "
                f"{OPTIONS_VISUAL_COMMAND_RECORD_SIZE}-byte record"
            )
        command_payload.extend(record_payload)

    def encode_word_list(key: str, expected_bytes: int) -> bytes:
        values = document.get(key)
        expected_count = expected_bytes // 2
        if not isinstance(values, list) or len(values) != expected_count:
            raise ResourcePipelineError(
                f"{path}: {key} must contain {expected_count} words"
            )
        words = [
            _parse_text_word(value, path, f"{key}[{index}]")
            for index, value in enumerate(values)
        ]
        return struct.pack(f">{expected_count}H", *words)

    outputs = {
        "option_commands": bytes(command_payload),
        "ending_color_stream": encode_word_list(
            "tilemap_words" if version == "gunstar-options-visual-data-v1" else "ending_color_words",
            OPTIONS_VISUAL_ENDING_COLORS_END - OPTIONS_VISUAL_ENDING_COLORS_START,
        ),
        "numeric_curve": encode_word_list(
            "numeric_curve_words",
            OPTIONS_VISUAL_CURVE_END - OPTIONS_VISUAL_CURVE_START,
        ),
    }
    if len(command_payload) != (
        OPTIONS_VISUAL_COMMANDS_END - OPTIONS_VISUAL_COMMANDS_START
    ):
        raise ResourcePipelineError(f"{path}: command section changed size")
    generated = _repo_path(repository_root, OPTIONS_VISUAL_GENERATED_ROOT)
    generated.mkdir(parents=True, exist_ok=True)
    for name, payload in outputs.items():
        (generated / f"{name}.bin").write_bytes(payload)
    return outputs


def extract_options_tile_streams(rom: bytes, repository_root: Path) -> None:
    """Import OPTIONS/CONFIG labels and columns, preserving native chaining."""
    try:
        document = decode_options_tile_streams(rom, ENGLISH_TEXT_GLYPHS)
    except MenuTileStreamError as error:
        raise ResourcePipelineError(f"OPTIONS tile streams: {error}") from error
    _write_json(_repo_path(repository_root, OPTIONS_TILE_SOURCE), document)
    build_options_tile_streams(repository_root)


def build_options_tile_streams(repository_root: Path) -> dict[str, bytes]:
    """Build the ignored menu text source without an original-ROM dependency."""
    source = _repo_path(repository_root, OPTIONS_TILE_SOURCE)
    if not source.is_file():
        raise ResourcePipelineError(f"missing {source}; run make import-assets with the original ROM")
    try:
        document = json.loads(source.read_text(encoding="utf-8"))
        outputs = encode_options_tile_streams(document, ENGLISH_TEXT_GLYPHS)
    except (json.JSONDecodeError, MenuTileStreamError) as error:
        raise ResourcePipelineError(f"{source}: {error}") from error
    generated = _repo_path(repository_root, OPTIONS_TILE_GENERATED)
    generated.mkdir(parents=True, exist_ok=True)
    for name, payload in outputs.items():
        (generated / f"{name}.bin").write_bytes(payload)
    return outputs


def extract_region_warning_tile_streams(rom: bytes, repository_root: Path) -> None:
    """Import warning text through the shared attributed-stream codec."""
    try:
        document = decode_region_warning_tile_streams(rom, ENGLISH_TEXT_GLYPHS)
    except MenuTileStreamError as error:
        raise ResourcePipelineError(f"region warning tile streams: {error}") from error
    _write_json(_repo_path(repository_root, REGION_WARNING_TILE_SOURCE), document)
    build_region_warning_tile_streams(repository_root)


def build_region_warning_tile_streams(repository_root: Path) -> dict[str, bytes]:
    """Encode the three warning lines without consulting a ROM."""
    source = _repo_path(repository_root, REGION_WARNING_TILE_SOURCE)
    if not source.is_file():
        raise ResourcePipelineError(f"missing {source}; run make import-assets with the original ROM")
    try:
        document = json.loads(source.read_text(encoding="utf-8"))
        outputs = encode_region_warning_tile_streams(document, ENGLISH_TEXT_GLYPHS)
    except (json.JSONDecodeError, MenuTileStreamError) as error:
        raise ResourcePipelineError(f"{source}: {error}") from error
    generated = _repo_path(repository_root, REGION_WARNING_TILE_GENERATED)
    generated.mkdir(parents=True, exist_ok=True)
    for name, payload in outputs.items():
        (generated / f"{name}.bin").write_bytes(payload)
    return outputs


def extract_palette_fragments(rom: bytes, repository_root: Path) -> None:
    """Extract scattered, semantically named CRAM tables into palette files."""

    if len(rom) < max(end for _, _, end in PALETTE_FRAGMENTS):
        raise ResourcePipelineError("ROM ends before the standalone palettes")
    for name, start, end in PALETTE_FRAGMENTS:
        words = struct.unpack(f">{(end - start) // 2}H", rom[start:end])
        _write_json(
            _repo_path(
                repository_root,
                f"assets/source/palettes/standalone/{name}.json",
            ),
            {
                "format": "megadrive-cram-0bgr-fragment-v1",
                "name": name,
                "start": f"0x{start:06X}",
                "end": f"0x{end:06X}",
                "colors": [f"0x{word:04X}" for word in words],
            },
        )
    rebuilt = build_palette_fragments(repository_root)
    for name, start, end in PALETTE_FRAGMENTS:
        if rebuilt[name] != rom[start:end]:
            raise ResourcePipelineError(
                f"standalone palette {name} did not round-trip"
            )


def build_palette_fragments(repository_root: Path) -> dict[str, bytes]:
    """Encode the editable standalone palette fragments."""

    generated = _repo_path(repository_root, "assets/generated/palettes")
    generated.mkdir(parents=True, exist_ok=True)
    outputs: dict[str, bytes] = {}
    for name, start, end in PALETTE_FRAGMENTS:
        path = _repo_path(
            repository_root,
            f"assets/source/palettes/standalone/{name}.json",
        )
        if not path.is_file():
            raise ResourcePipelineError(
                f"missing {path}; run make import-assets with the original ROM"
            )
        item = json.loads(path.read_text(encoding="utf-8"))
        count = (end - start) // 2
        if (
            item.get("format") != "megadrive-cram-0bgr-fragment-v1"
            or item.get("name") != name
            or item.get("start") != f"0x{start:06X}"
            or item.get("end") != f"0x{end:06X}"
        ):
            raise ResourcePipelineError(
                f"{path}: palette fragment {name} moved or was renamed"
            )
        colors = item.get("colors")
        if not isinstance(colors, list) or len(colors) != count:
            raise ResourcePipelineError(
                f"{path}: palette fragment {name} needs {count} colors"
            )
        words = [
            _parse_text_word(value, path, f"{name} color {index}")
            for index, value in enumerate(colors)
        ]
        payload = struct.pack(f">{count}H", *words)
        outputs[name] = payload
        (generated / f"{name}.bin").write_bytes(payload)
    return outputs


def extract_shared_spaceflight_final_stage_sky_streaks(rom: bytes, repository_root: Path) -> None:
    """Extract the shared Spaceflight/Final Stage streak animation strip."""

    if len(rom) < SPACEFLIGHT_FINAL_STAGE_STREAK_END:
        raise ResourcePipelineError(
            "ROM ends before the shared Spaceflight/Final Stage sky-streak frames"
        )
    frames: list[bytes] = []
    for index in range(4):
        start = (
            SPACEFLIGHT_FINAL_STAGE_STREAK_START
            + index * SPACEFLIGHT_FINAL_STAGE_STREAK_FRAME_SIZE
        )
        block = rom[start : start + SPACEFLIGHT_FINAL_STAGE_STREAK_FRAME_SIZE]
        declared = struct.unpack_from(">H", block)[0]
        if declared != 0x0200:
            raise ResourcePipelineError(
                f"shared sky-streak frame {index} has length 0x{declared:04X}"
            )
        frames.append(decode_md_tiles(block[2:], 4, 4))

    width = 4 * 32
    pixels = bytearray(width * 32)
    for index, frame in enumerate(frames):
        for y in range(32):
            pixels[y * width + index * 32 : y * width + (index + 1) * 32] = (
                frame[y * 32 : (y + 1) * 32]
            )
    write_indexed_png(
        _repo_path(repository_root, "assets/source/shared/spaceflight_final_stage/sky_streak_frames.png"),
        width,
        32,
        bytes(pixels),
        _palette_line(rom, SPACEFLIGHT_FINAL_STAGE_STREAK_PREVIEW_PALETTE),
    )
    if build_shared_spaceflight_final_stage_sky_streaks(repository_root) != rom[
        SPACEFLIGHT_FINAL_STAGE_STREAK_START:SPACEFLIGHT_FINAL_STAGE_STREAK_END
    ]:
        raise ResourcePipelineError("shared sky-streak frames did not round-trip")


def build_shared_spaceflight_final_stage_sky_streaks(repository_root: Path) -> bytes:
    """Encode the editable shared animation strip into four DMA records."""

    path = _repo_path(
        repository_root, "assets/source/shared/spaceflight_final_stage/sky_streak_frames.png"
    )
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    width, height, pixels, png_palette = read_indexed_png(path)
    if (width, height) != (128, 32):
        raise ResourcePipelineError(f"{path}: expected a 128x32 animation strip")

    palette_bank = build_palette_bank(repository_root)
    offset = SPACEFLIGHT_FINAL_STAGE_STREAK_PREVIEW_PALETTE - PALETTE_BANK_START
    palette = list(struct.unpack(">16H", palette_bank[offset : offset + 32]))
    expected_palette = b"".join(bytes(_word_to_rgb(word)) for word in palette)
    if png_palette[: len(expected_palette)] != expected_palette:
        raise ResourcePipelineError(
            f"{path}: first 16 colors disagree with preview palette line "
            f"0x{SPACEFLIGHT_FINAL_STAGE_STREAK_PREVIEW_PALETTE:06X}"
        )

    output = bytearray()
    for index in range(4):
        frame = bytearray(32 * 32)
        for y in range(32):
            frame[y * 32 : (y + 1) * 32] = pixels[
                y * width + index * 32 : y * width + (index + 1) * 32
            ]
        tiles = encode_md_tiles(bytes(frame), 4, 4)
        output.extend(struct.pack(">H", len(tiles)))
        output.extend(tiles)
    generated = _repo_path(
        repository_root, "assets/generated/shared/spaceflight_final_stage"
    )
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "sky_streak_frames.bin").write_bytes(output)
    return bytes(output)


def decode_dpcm4(data: bytes) -> bytes:
    """Decode the Gunstar Z80 driver's high-nibble-first delta stream."""

    level = 0x80
    output = bytearray()
    for packed in data:
        for code in (packed >> 4, packed & 0x0F):
            level = (level + PCM_DPCM_DELTAS[code]) & 0xFF
            output.append(level)
    return bytes(output)


def encode_dpcm4(samples: bytes) -> bytes:
    """Encode exact 8-bit levels accepted by the driver's DPCM delta table."""

    if len(samples) % 2:
        raise ResourcePipelineError("DPCM WAV must contain an even sample count")
    code_by_delta = {delta & 0xFF: code for code, delta in enumerate(PCM_DPCM_DELTAS)}
    level = 0x80
    codes = bytearray()
    for index, sample in enumerate(samples):
        delta = (sample - level) & 0xFF
        code = code_by_delta.get(delta)
        if code is None:
            signed = delta if delta < 0x80 else delta - 0x100
            raise ResourcePipelineError(
                f"DPCM sample {index} changes by {signed}; "
                "allowed deltas are 0, +/-1, +/-2, +/-4, +/-8, +/-16, "
                "+/-32, +/-64, and -128"
            )
        codes.append(code)
        level = sample
    return bytes(
        (codes[index] << 4) | codes[index + 1]
        for index in range(0, len(codes), 2)
    )


def _write_pcm_wav(path: Path, samples: bytes) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(path), "wb") as output:
        output.setnchannels(1)
        output.setsampwidth(1)
        output.setframerate(PCM_PREVIEW_RATE)
        output.writeframes(samples)


def _read_pcm_wav(path: Path) -> bytes:
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    with wave.open(str(path), "rb") as source:
        properties = (
            source.getnchannels(),
            source.getsampwidth(),
            source.getframerate(),
            source.getcomptype(),
        )
        if properties != (1, 1, PCM_PREVIEW_RATE, "NONE"):
            raise ResourcePipelineError(
                f"{path}: expected unsigned 8-bit mono PCM at "
                f"{PCM_PREVIEW_RATE} Hz"
            )
        return source.readframes(source.getnframes())


def _parse_pcm_descriptors(
    data: bytes, layout: DpcmBankLayout
) -> list[dict[str, object]]:
    expected_size = layout.descriptor_count * PCM_DESCRIPTOR_SIZE
    if len(data) != expected_size:
        raise ResourcePipelineError(
            f"{layout.name} descriptor table must contain {expected_size} bytes"
        )
    descriptors: list[dict[str, object]] = []
    for index in range(layout.descriptor_count):
        record = data[
            index * PCM_DESCRIPTOR_SIZE : (index + 1) * PCM_DESCRIPTOR_SIZE
        ]
        start_offset, length = struct.unpack_from("<HH", record)
        start = layout.address_base + start_offset
        end = start + length
        if start < layout.descriptor_end or end > layout.data_end or not length:
            raise ResourcePipelineError(
                f"{layout.name} descriptor {index} points outside the sample payload"
            )
        descriptors.append(
            {
                "index": index,
                "start": f"0x{start:06X}",
                "length_bytes": length,
                "repeat_count": record[4],
                "flags": f"0x{record[5]:02X}",
                "word_06": f"0x{struct.unpack_from('<H', record, 6)[0]:04X}",
                "word_08": f"0x{struct.unpack_from('<H', record, 8)[0]:04X}",
                "byte_0A": f"0x{record[10]:02X}",
                "playback_delay": record[11],
            }
        )
    return descriptors


def _pcm_span_path(
    repository_root: Path,
    layout: DpcmBankLayout,
    start: int,
    end: int,
) -> Path:
    return _repo_path(
        repository_root,
        f"assets/source/{layout.name}/sample_{start:06X}_{end:06X}.wav",
    )


def _extract_dpcm_bank(
    rom: bytes,
    repository_root: Path,
    layout: DpcmBankLayout,
) -> None:
    if len(rom) < layout.data_end:
        raise ResourcePipelineError(
            f"ROM ends before the {layout.name} sample payload"
        )
    descriptors = _parse_pcm_descriptors(
        rom[layout.table_start : layout.descriptor_end], layout
    )
    source_root = _repo_path(repository_root, f"assets/source/{layout.name}")
    _write_json(
        source_root / "descriptors.json",
        {
            "format": "gunstar-z80-dpcm4",
            "address_base": f"0x{layout.address_base:06X}",
            "nibble_order": "high-first",
            "initial_level": "0x80",
            "preview_sample_rate": PCM_PREVIEW_RATE,
            "delta_table": list(PCM_DPCM_DELTAS),
            "descriptors": descriptors,
        },
    )
    spans = sorted(
        {
            (
                int(str(descriptor["start"]), 0),
                int(str(descriptor["start"]), 0)
                + int(descriptor["length_bytes"]),
            )
            for descriptor in descriptors
        }
    )
    for start, end in spans:
        _write_pcm_wav(
            _pcm_span_path(repository_root, layout, start, end),
            decode_dpcm4(rom[start:end]),
        )
    descriptor_bytes, sample_bytes = _build_dpcm_bank(repository_root, layout)
    if descriptor_bytes != rom[layout.table_start : layout.descriptor_end]:
        raise ResourcePipelineError(f"{layout.name} descriptors did not round-trip")
    if sample_bytes != rom[layout.descriptor_end : layout.data_end]:
        raise ResourcePipelineError(f"{layout.name} samples did not round-trip")


def extract_pcm_bank(rom: bytes, repository_root: Path) -> None:
    """Extract the main-ROM DPCM bank into descriptor metadata and WAV views."""

    _extract_dpcm_bank(rom, repository_root, PCM_BANK_LAYOUT)


def extract_z80_pcm_bank(rom: bytes, repository_root: Path) -> None:
    """Extract the copied Z80 driver's DPCM bank into metadata and WAV views."""

    _extract_dpcm_bank(rom, repository_root, Z80_PCM_BANK_LAYOUT)


def _parse_json_int(path: Path, value: object, field: str) -> int:
    try:
        return int(value, 0) if isinstance(value, str) else int(value)
    except (TypeError, ValueError) as error:
        raise ResourcePipelineError(f"{path}: invalid {field}") from error


def _build_dpcm_bank(
    repository_root: Path,
    layout: DpcmBankLayout,
) -> tuple[bytes, bytes]:
    path = _repo_path(
        repository_root, f"assets/source/{layout.name}/descriptors.json"
    )
    if not path.is_file():
        raise ResourcePipelineError(
            f"missing {path}; run make import-assets with the original ROM"
        )
    document = json.loads(path.read_text(encoding="utf-8"))
    if document.get("format") != "gunstar-z80-dpcm4":
        raise ResourcePipelineError(f"{path}: unsupported PCM format")
    if (
        document.get("nibble_order") != "high-first"
        or document.get("initial_level") != "0x80"
        or document.get("preview_sample_rate") != PCM_PREVIEW_RATE
        or document.get("address_base") != f"0x{layout.address_base:06X}"
    ):
        raise ResourcePipelineError(f"{path}: PCM coding metadata was changed")
    if document.get("delta_table") != list(PCM_DPCM_DELTAS):
        raise ResourcePipelineError(f"{path}: DPCM delta table was changed")
    descriptors = document.get("descriptors")
    if (
        not isinstance(descriptors, list)
        or len(descriptors) != layout.descriptor_count
    ):
        raise ResourcePipelineError(
            f"{path}: expected {layout.descriptor_count} descriptors"
        )

    records = bytearray()
    spans: set[tuple[int, int]] = set()
    for index, descriptor in enumerate(descriptors):
        if not isinstance(descriptor, dict) or descriptor.get("index") != index:
            raise ResourcePipelineError(f"{path}: descriptor {index} is out of order")
        start = _parse_json_int(path, descriptor.get("start"), "start")
        length = _parse_json_int(
            path, descriptor.get("length_bytes"), "length_bytes"
        )
        end = start + length
        if start < layout.descriptor_end or end > layout.data_end or not length:
            raise ResourcePipelineError(
                f"{path}: descriptor {index} points outside the sample payload"
            )
        start_offset = start - layout.address_base
        fields = [
            _parse_json_int(path, descriptor.get("repeat_count"), "repeat_count"),
            _parse_json_int(path, descriptor.get("flags"), "flags"),
            _parse_json_int(path, descriptor.get("word_06"), "word_06"),
            _parse_json_int(path, descriptor.get("word_08"), "word_08"),
            _parse_json_int(path, descriptor.get("byte_0A"), "byte_0A"),
            _parse_json_int(
                path, descriptor.get("playback_delay"), "playback_delay"
            ),
        ]
        repeat, flags, word_06, word_08, byte_0a, delay = fields
        if (
            start_offset > 0xFFFF
            or length > 0xFFFF
            or repeat > 0xFF
            or flags > 0xFF
            or word_06 > 0xFFFF
            or word_08 > 0xFFFF
            or byte_0a > 0xFF
            # DJNZ with an initial zero byte runs 256 iterations.
            or not 0 <= delay <= 0xFF
            or any(value < 0 for value in fields)
        ):
            raise ResourcePipelineError(f"{path}: descriptor {index} field overflow")
        records.extend(struct.pack("<HHBBHHBB", start_offset, length, *fields))
        spans.add((start, end))

    payload = bytearray(layout.data_end - layout.descriptor_end)
    owners = bytearray(len(payload))
    for start, end in sorted(spans):
        encoded = encode_dpcm4(
            _read_pcm_wav(_pcm_span_path(repository_root, layout, start, end))
        )
        if len(encoded) != end - start:
            raise ResourcePipelineError(
                f"sample_{start:06X}_{end:06X}.wav: expected "
                f"{2 * (end - start)} PCM frames"
            )
        offset = start - layout.descriptor_end
        for index, value in enumerate(encoded):
            destination = offset + index
            if owners[destination] and payload[destination] != value:
                raise ResourcePipelineError(
                    f"overlapping PCM WAVs disagree at ROM "
                    f"0x{layout.descriptor_end + destination:06X}"
                )
            payload[destination] = value
            owners[destination] = 1
    if not all(owners):
        first = owners.index(0)
        raise ResourcePipelineError(
            f"PCM WAV spans leave ROM "
            f"0x{layout.descriptor_end + first:06X} uncovered"
        )

    generated = _repo_path(repository_root, f"assets/generated/{layout.name}")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "descriptors.bin").write_bytes(records)
    (generated / "sample_data.bin").write_bytes(payload)
    return bytes(records), bytes(payload)


def build_pcm_bank(repository_root: Path) -> tuple[bytes, bytes]:
    """Encode the editable main-ROM DPCM bank exactly."""

    return _build_dpcm_bank(repository_root, PCM_BANK_LAYOUT)


def build_z80_pcm_bank(repository_root: Path) -> tuple[bytes, bytes]:
    """Encode the editable copied-Z80 DPCM bank exactly."""

    return _build_dpcm_bank(repository_root, Z80_PCM_BANK_LAYOUT)


def extract_sound_bank(rom: bytes, repository_root: Path) -> None:
    """Extract the 68000 music/SFX payload as events, channels, and FM voices."""

    if len(rom) < SOUND_PAYLOAD_END:
        raise ResourcePipelineError("ROM ends before the 68000 sound bank")
    try:
        blocks = parse_blocks(rom, SOUND_PAYLOAD_END)
        document = sound_payload_to_document(rom, blocks)
    except SoundBankError as error:
        raise ResourcePipelineError(f"sound bank: {error}") from error
    source_path = _repo_path(repository_root, SOUND_BANK_SOURCE)
    _write_json(source_path, document)
    rebuilt = build_sound_bank(repository_root)
    original = rom[SOUND_PAYLOAD_START:SOUND_PAYLOAD_END]
    if rebuilt != original:
        raise ResourcePipelineError("sound bank did not round-trip")


def build_sound_bank(repository_root: Path) -> bytes:
    """Encode the driver-aware 68000 music/SFX source without using the ROM."""

    source_path = _repo_path(repository_root, SOUND_BANK_SOURCE)
    if not source_path.is_file():
        raise ResourcePipelineError(
            f"missing {source_path}; run make import-assets with the original ROM"
        )
    try:
        document = json.loads(source_path.read_text(encoding="utf-8"))
        encoded = sound_payload_from_document(document)
    except (json.JSONDecodeError, SoundBankError) as error:
        raise ResourcePipelineError(f"{source_path}: {error}") from error
    expected_size = SOUND_PAYLOAD_END - SOUND_PAYLOAD_START
    if len(encoded) != expected_size:
        raise ResourcePipelineError(
            f"{source_path}: encoded {len(encoded)} bytes, expected {expected_size}"
        )
    generated_path = _repo_path(repository_root, SOUND_BANK_GENERATED)
    generated_path.parent.mkdir(parents=True, exist_ok=True)
    generated_path.write_bytes(encoded)
    return encoded


def extract_treasure_logo_geometry(rom: bytes, repository_root: Path) -> None:
    """Extract the logo model, polygon lists, transforms, and palette controls."""

    if len(rom) < TREASURE_LOGO_GEOMETRY_END:
        raise ResourcePipelineError("ROM ends before the Treasure logo geometry")
    original = rom[TREASURE_LOGO_GEOMETRY_START:TREASURE_LOGO_GEOMETRY_END]
    try:
        document = decode_treasure_logo_geometry(original)
    except TreasureLogoGeometryError as error:
        raise ResourcePipelineError(f"Treasure logo geometry: {error}") from error
    source_path = _repo_path(repository_root, TREASURE_LOGO_GEOMETRY_SOURCE)
    _write_json(source_path, document)
    if build_treasure_logo_geometry(repository_root) != original:
        raise ResourcePipelineError("Treasure logo geometry did not round-trip")


def build_treasure_logo_geometry(repository_root: Path) -> bytes:
    """Encode the editable Treasure logo geometry without using the ROM."""

    source_path = _repo_path(repository_root, TREASURE_LOGO_GEOMETRY_SOURCE)
    if not source_path.is_file():
        raise ResourcePipelineError(
            f"missing {source_path}; run make import-assets with the original ROM"
        )
    try:
        document = json.loads(source_path.read_text(encoding="utf-8"))
        encoded = encode_treasure_logo_geometry(document)
    except (json.JSONDecodeError, TreasureLogoGeometryError) as error:
        raise ResourcePipelineError(f"{source_path}: {error}") from error
    generated_path = _repo_path(repository_root, TREASURE_LOGO_GEOMETRY_GENERATED)
    generated_path.parent.mkdir(parents=True, exist_ok=True)
    generated_path.write_bytes(encoded)
    return encoded


def extract_all_resources(rom: bytes, repository_root: Path) -> None:
    """Extract every registered developer resource and prove exact round trips."""

    extract_palette_bank(rom, repository_root)
    extract_sega_logo(rom, repository_root)
    extract_player_hud(rom, repository_root)
    extract_player_hud_life_tiles(rom, repository_root)
    extract_command_tile_atlas_banks(rom, repository_root)
    extract_bulk_graphics(rom, repository_root)
    extract_scene_map_resources(rom, repository_root)
    extract_map_corpus(rom, repository_root)
    extract_text_tile_font(rom, repository_root)
    extract_japanese_text_font(rom, repository_root)
    extract_japanese_text_scripts(rom, repository_root)
    extract_english_text_scripts(rom, repository_root)
    extract_banner_messages(rom, repository_root)
    extract_options_visual_data(rom, repository_root)
    extract_options_tile_streams(rom, repository_root)
    extract_region_warning_tile_streams(rom, repository_root)
    extract_palette_fragments(rom, repository_root)
    extract_shared_glyph_font(rom, repository_root)
    extract_shared_spaceflight_final_stage_sky_streaks(rom, repository_root)
    extract_treasure_logo_geometry(rom, repository_root)
    extract_sound_bank(rom, repository_root)
    extract_pcm_bank(rom, repository_root)
    extract_z80_pcm_bank(rom, repository_root)


def build_all_resources(repository_root: Path) -> None:
    """Build every registered developer resource in dependency order."""

    build_palette_bank(repository_root)
    build_sega_logo(repository_root)
    build_player_hud(repository_root)
    build_player_hud_life_tiles(repository_root)
    build_command_tile_atlas_banks(repository_root)
    build_bulk_graphics(repository_root)
    build_golden_silver_scale_series(repository_root)
    build_scene_map_resources(repository_root)
    build_map_corpus(repository_root)
    build_text_tile_font(repository_root)
    build_japanese_text_font(repository_root)
    build_japanese_text_scripts(repository_root)
    build_english_text_scripts(repository_root)
    build_banner_messages(repository_root)
    build_options_visual_data(repository_root)
    build_options_tile_streams(repository_root)
    build_region_warning_tile_streams(repository_root)
    build_palette_fragments(repository_root)
    build_shared_glyph_font(repository_root)
    build_shared_spaceflight_final_stage_sky_streaks(repository_root)
    build_treasure_logo_geometry(repository_root)
    build_sound_bank(repository_root)
    build_pcm_bank(repository_root)
    build_z80_pcm_bank(repository_root)


def extract_sega_logo(rom: bytes, repository_root: Path) -> None:
    """Create editable local SEGA-logo resources, then prove their round trip."""

    if len(rom) < SEGA_LOGO_END:
        raise ResourcePipelineError("ROM ends before the SEGA logo resource")
    palette_bytes = rom[SEGA_LOGO_START:SEGA_LOGO_PALETTE_END]
    map_bytes = rom[SEGA_LOGO_PALETTE_END:SEGA_LOGO_MAP_END]
    art_bytes = rom[SEGA_LOGO_MAP_END:SEGA_LOGO_END]
    palette_words = list(struct.unpack(">16H", palette_bytes))
    attributes = list(struct.unpack(">48H", map_bytes))
    source_root = _repo_path(repository_root, "assets/source/sega_logo")
    _write_json(
        source_root / "palette.json",
        {"format": "megadrive-cram-0bgr", "colors": [f"0x{x:04X}" for x in palette_words]},
    )
    _write_json(
        source_root / "tilemap.json",
        {
            "format": "megadrive-plane-attributes",
            "width_tiles": SEGA_LOGO_WIDTH_TILES,
            "height_tiles": SEGA_LOGO_HEIGHT_TILES,
            "attributes": [f"0x{x:04X}" for x in attributes],
        },
    )
    pixels = decode_md_tiles(
        art_bytes, SEGA_LOGO_WIDTH_TILES, SEGA_LOGO_HEIGHT_TILES
    )
    write_indexed_png(
        source_root / "logo.png",
        SEGA_LOGO_WIDTH_TILES * 8,
        SEGA_LOGO_HEIGHT_TILES * 8,
        pixels,
        palette_words,
    )
    outputs = build_sega_logo(repository_root)
    expected = (palette_bytes, map_bytes, art_bytes)
    if outputs != expected:
        raise ResourcePipelineError("SEGA logo developer assets did not round-trip")


def _load_hex_words(path: Path, key: str, expected: int) -> list[int]:
    document = json.loads(path.read_text(encoding="utf-8"))
    values = document.get(key)
    if not isinstance(values, list) or len(values) != expected:
        raise ResourcePipelineError(f"{path}: {key} must contain {expected} words")
    try:
        words = [int(value, 0) if isinstance(value, str) else int(value) for value in values]
    except (TypeError, ValueError) as error:
        raise ResourcePipelineError(f"{path}: invalid word value") from error
    if any(not 0 <= value <= 0xFFFF for value in words):
        raise ResourcePipelineError(f"{path}: word outside 0..0xFFFF")
    return words


def build_sega_logo(repository_root: Path) -> tuple[bytes, bytes, bytes]:
    """Encode editable SEGA-logo files into the exact assembly inputs."""

    source_root = _repo_path(repository_root, "assets/source/sega_logo")
    palette_path = source_root / "palette.json"
    tilemap_path = source_root / "tilemap.json"
    png_path = source_root / "logo.png"
    for path in (palette_path, tilemap_path, png_path):
        if not path.is_file():
            raise ResourcePipelineError(
                f"missing {path}; run make import-assets with the original ROM"
            )
    palette_words = _load_hex_words(palette_path, "colors", 16)
    attributes = _load_hex_words(tilemap_path, "attributes", 48)
    tilemap_document = json.loads(tilemap_path.read_text(encoding="utf-8"))
    if (
        tilemap_document.get("width_tiles"),
        tilemap_document.get("height_tiles"),
    ) != (SEGA_LOGO_WIDTH_TILES, SEGA_LOGO_HEIGHT_TILES):
        raise ResourcePipelineError(f"{tilemap_path}: expected a 12x4 tilemap")
    width, height, pixels, png_palette = read_indexed_png(png_path)
    if (width, height) != (
        SEGA_LOGO_WIDTH_TILES * 8,
        SEGA_LOGO_HEIGHT_TILES * 8,
    ):
        raise ResourcePipelineError(f"{png_path}: expected a 96x32 indexed image")
    expected_palette = b"".join(bytes(_word_to_rgb(word)) for word in palette_words)
    if png_palette[: len(expected_palette)] != expected_palette:
        raise ResourcePipelineError(
            f"{png_path}: first 16 colors disagree with palette.json"
        )
    palette_bytes = struct.pack(">16H", *palette_words)
    map_bytes = struct.pack(">48H", *attributes)
    art_bytes = encode_md_tiles(
        pixels, SEGA_LOGO_WIDTH_TILES, SEGA_LOGO_HEIGHT_TILES
    )
    generated = _repo_path(repository_root, "assets/generated/sega_logo")
    generated.mkdir(parents=True, exist_ok=True)
    (generated / "palette.bin").write_bytes(palette_bytes)
    (generated / "tilemap.bin").write_bytes(map_bytes)
    (generated / "tiles.bin").write_bytes(art_bytes)
    return palette_bytes, map_bytes, art_bytes
