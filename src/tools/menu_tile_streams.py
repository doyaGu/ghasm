"""Front-end text and tile-column authoring for the DMA stream readers."""

from __future__ import annotations

import struct


class MenuTileStreamError(ValueError):
    """A menu record does not fit its reader or physical slot."""


# name, ROM start/end, attributed header, tile column rather than font text.
OPTIONS_TILE_RECORDS = (
    ("options_even_tile_sequence", 0x1C8AC, 0x1C8C2, True, True),
    ("options_odd_tile_sequence", 0x1C8C2, 0x1C8D8, True, True),
    ("options_exit_prompt_text", 0x1C8D8, 0x1C8F2, True, False),
    ("options_level_text", 0x1C8F2, 0x1C8FC, False, False),
    ("options_config_text", 0x1C8FC, 0x1C908, False, False),
    ("options_sound_test_text", 0x1C908, 0x1C918, False, False),
    ("options_sound_effect_test_text", 0x1C918, 0x1C928, False, False),
    ("options_exit_text", 0x1C928, 0x1C932, False, False),
    ("options_easy_text", 0x1C932, 0x1C93E, False, False),
    ("options_normal_text", 0x1C93E, 0x1C94A, False, False),
    ("options_hard_text", 0x1C94A, 0x1C956, False, False),
    ("options_expert_text", 0x1C956, 0x1C962, False, False),
    ("options_config_even_tiles", 0x1CB18, 0x1CB2C, True, True),
    ("options_config_odd_tiles", 0x1CB2C, 0x1CB40, True, True),
    ("options_config_player1_heading", 0x1CB40, 0x1CB50, True, False),
    ("options_config_player2_heading", 0x1CB50, 0x1CB60, True, False),
    ("options_config_exit_prompt", 0x1CB60, 0x1CB7A, True, False),
    ("options_config_player1_select_text", 0x1CB7A, 0x1CB86, False, False),
    ("options_config_player2_select_text", 0x1CB86, 0x1CB92, False, False),
    ("options_config_player1_shot_text", 0x1CB92, 0x1CB9C, False, False),
    ("options_config_player2_shot_text", 0x1CB9C, 0x1CBA6, False, False),
    ("options_config_player1_jump_text", 0x1CBA6, 0x1CBB0, False, False),
    ("options_config_player2_jump_text", 0x1CBB0, 0x1CBBA, False, False),
)
OPTIONS_TILE_SOURCE = "assets/source/menu/options_tile_streams.json"
OPTIONS_TILE_GENERATED = "assets/generated/menu/options_tile_streams"
FORMAT = "gunstar-menu-tile-streams-v1"
REGION_WARNING_TILE_RECORDS = (
    ("region_warning_line1", 0x000506, 0x000528, True, False),
    ("region_warning_line2", 0x000528, 0x00053C, True, False),
    ("region_warning_line3", 0x00053C, 0x00054C, True, False),
)
REGION_WARNING_TILE_SOURCE = "assets/source/menu/region_warning_tile_streams.json"
REGION_WARNING_TILE_GENERATED = "assets/generated/menu/region_warning_tile_streams"


def _integer(value: object, maximum: int, role: str) -> int:
    if isinstance(value, bool) or not isinstance(value, (int, str)):
        raise MenuTileStreamError(f"{role}: expected an integer")
    try:
        result = int(value, 0) if isinstance(value, str) else value
    except ValueError as error:
        raise MenuTileStreamError(f"{role}: invalid integer") from error
    if not 0 <= result <= maximum:
        raise MenuTileStreamError(f"{role}: outside 0..{maximum}")
    return result


def decode_options_tile_streams(
    rom: bytes, glyphs: dict[str, int]
) -> dict[str, object]:
    return _decode_tile_streams(rom, glyphs, OPTIONS_TILE_RECORDS)


def decode_region_warning_tile_streams(
    rom: bytes, glyphs: dict[str, int]
) -> dict[str, object]:
    return _decode_tile_streams(rom, glyphs, REGION_WARNING_TILE_RECORDS)


def _decode_tile_streams(
    rom: bytes, glyphs: dict[str, int],
    catalog: tuple[tuple[str, int, int, bool, bool], ...],
) -> dict[str, object]:
    """Decode physical records, retaining FE continuation and FF alignment."""
    if len(rom) < catalog[-1][2]:
        raise MenuTileStreamError("ROM ends before tile streams")
    characters = {value + 0xB4: character for character, value in glyphs.items()}
    records = []
    for name, start, end, attributed, column in catalog:
        data = rom[start:end]
        header = 6 if attributed else 4
        record: dict[str, object] = {"name": name}
        if attributed:
            record["tile_attributes"] = f"0x{int.from_bytes(data[:2], 'big'):04X}"
        record["vdp_destination_command"] = f"0x{int.from_bytes(data[header-4:header], 'big'):08X}"
        stop = next((i for i in range(header, len(data)) if data[i] >= 0xFE), None)
        if stop is None:
            raise MenuTileStreamError(f"{name}: missing FE/FF terminator")
        if data[stop + 1:] not in (b"", b"\xFF"):
            raise MenuTileStreamError(f"{name}: invalid alignment")
        record["terminator"] = "next" if data[stop] == 0xFE else "end"
        tiles = data[header:stop]
        if column:
            if len(tiles) < 2 or tiles[1] != tiles[0] + 2:
                raise MenuTileStreamError(f"{name}: not an alternating tile column")
            count = 1
            while count < len(tiles) and tiles[count] == tiles[0] + 2 * count:
                count += 1
            record["tile_column"] = {
                "first": tiles[0], "count": count,
                "tail": list(tiles[count:]),
            }
        else:
            try:
                record["text"] = "".join(characters[value] for value in tiles)
            except KeyError as error:
                raise MenuTileStreamError(f"{name}: unknown font tile {error.args[0]:02X}") from error
        records.append(record)
    document = {"format": FORMAT, "records": records}
    rebuilt = _encode_tile_streams(document, glyphs, catalog)
    if any(rebuilt[name] != rom[start:end] for name, start, end, _, _ in catalog):
        raise MenuTileStreamError("tile records did not round-trip")
    return document


def encode_options_tile_streams(
    document: dict[str, object], glyphs: dict[str, int]
) -> dict[str, bytes]:
    return _encode_tile_streams(document, glyphs, OPTIONS_TILE_RECORDS)


def encode_region_warning_tile_streams(
    document: dict[str, object], glyphs: dict[str, int]
) -> dict[str, bytes]:
    return _encode_tile_streams(document, glyphs, REGION_WARNING_TILE_RECORDS)


def _encode_tile_streams(
    document: dict[str, object], glyphs: dict[str, int],
    catalog: tuple[tuple[str, int, int, bool, bool], ...],
) -> dict[str, bytes]:
    """Build authored UTF-8 labels and tile columns without reading the ROM."""
    if not isinstance(document, dict) or document.get("format") != FORMAT:
        raise MenuTileStreamError("unsupported menu tile-stream format")
    records = document.get("records")
    if not isinstance(records, list) or len(records) != len(catalog):
        raise MenuTileStreamError(f"expected {len(catalog)} menu records")
    outputs = {}
    for record, (name, start, end, attributed, column) in zip(records, catalog, strict=True):
        if not isinstance(record, dict) or record.get("name") != name:
            raise MenuTileStreamError(f"expected record {name}")
        expected_fields = {"name", "vdp_destination_command", "terminator", "tile_column" if column else "text"}
        if attributed:
            expected_fields.add("tile_attributes")
        if set(record) != expected_fields:
            raise MenuTileStreamError(f"{name}: unexpected or missing fields")
        data = bytearray()
        if attributed:
            data.extend(struct.pack(">H", _integer(record["tile_attributes"], 0xFFFF, name)))
        data.extend(struct.pack(">I", _integer(record["vdp_destination_command"], 0xFFFFFFFF, name)))
        if column:
            value = record["tile_column"]
            if not isinstance(value, dict) or set(value) != {"first", "count", "tail"}:
                raise MenuTileStreamError(f"{name}: expected first/count/tail tile column")
            first = _integer(value["first"], 0xFD, name)
            count = _integer(value["count"], 0x7F, name)
            tail = value["tail"]
            if count == 0 or not isinstance(tail, list):
                raise MenuTileStreamError(f"{name}: empty column or invalid tail")
            tiles = [first + 2 * i for i in range(count)]
            tiles.extend(_integer(item, 0xFD, name) for item in tail)
            if any(value > 0xFD for value in tiles):
                raise MenuTileStreamError(f"{name}: column reaches a stream terminator")
        else:
            text = record["text"]
            if not isinstance(text, str):
                raise MenuTileStreamError(f"{name}: expected UTF-8 text")
            try:
                tiles = [glyphs[character] + 0xB4 for character in text]
            except KeyError as error:
                raise MenuTileStreamError(f"{name}: unsupported character {error.args[0]!r}") from error
            if any(value >= 0xFE for value in tiles):
                raise MenuTileStreamError(f"{name}: font tile collides with FE/FF")
        data.extend(tiles)
        terminator = record["terminator"]
        if terminator not in ("next", "end"):
            raise MenuTileStreamError(f"{name}: expected next/end terminator")
        data.append(0xFE if terminator == "next" else 0xFF)
        # Both readers align the next header after FE. FF after an end token
        # is physical slot padding, not a second record.
        if len(data) & 1:
            data.append(0xFF)
        if len(data) != end - start:
            raise MenuTileStreamError(f"{name}: encoded {len(data)} bytes, expected {end-start}")
        outputs[name] = bytes(data)
    return outputs
