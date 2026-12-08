"""Codec for the Treasure logo's editable geometry and palette-control data."""

from __future__ import annotations

from collections.abc import Mapping, Sequence
from typing import Any


class TreasureLogoGeometryError(ValueError):
    """Raised when the Treasure logo developer data is structurally invalid."""


TREASURE_LOGO_GEOMETRY_START = 0x062B62
TREASURE_LOGO_GEOMETRY_END = 0x062CF8
MODEL_END = 0x062BA0
POLYGON_STREAM_RANGES = (
    (0x062BA0, 0x062BC6),
    (0x062BC6, 0x062BEC),
    (0x062BEC, 0x062C12),
    (0x062CB8, 0x062CE2),
)
PALETTE_PARAMETERS_START = 0x062C12
PALETTE_PARAMETERS_END = 0x062C6A
INTERPOLATION_TARGETS_START = 0x062C6A
INTERPOLATION_TARGETS_END = 0x062CB8
PALETTE_UPDATES_START = 0x062CE2
PALETTE_UPDATES_END = TREASURE_LOGO_GEOMETRY_END
FORMAT = "gunstar-treasure-logo-geometry-v1"


def _relative(address: int) -> int:
    return address - TREASURE_LOGO_GEOMETRY_START


def _u16(data: bytes, offset: int, limit: int, context: str) -> int:
    if offset < 0 or offset + 2 > limit:
        raise TreasureLogoGeometryError(f"{context}: truncated word at +0x{offset:X}")
    return int.from_bytes(data[offset : offset + 2], "big")


def _s16(value: int) -> int:
    return value - 0x10000 if value & 0x8000 else value


def _hex(value: int, digits: int) -> str:
    return f"0x{value:0{digits}X}"


def _mapping(value: object, context: str) -> Mapping[str, Any]:
    if not isinstance(value, Mapping):
        raise TreasureLogoGeometryError(f"{context} must be an object")
    return value


def _sequence(value: object, context: str) -> Sequence[Any]:
    if not isinstance(value, list):
        raise TreasureLogoGeometryError(f"{context} must be an array")
    return value


def _integer(value: object, context: str, minimum: int, maximum: int) -> int:
    if isinstance(value, bool):
        raise TreasureLogoGeometryError(f"{context} must be an integer")
    if isinstance(value, int):
        result = value
    elif isinstance(value, str):
        try:
            result = int(value, 0)
        except ValueError as error:
            raise TreasureLogoGeometryError(
                f"{context} has invalid integer {value!r}"
            ) from error
    else:
        raise TreasureLogoGeometryError(f"{context} must be an integer")
    if not minimum <= result <= maximum:
        raise TreasureLogoGeometryError(
            f"{context} must be in {minimum}..{maximum}, got {result}"
        )
    return result


def _word(value: object, context: str) -> bytes:
    integer = _integer(value, context, 0, 0xFFFF)
    return integer.to_bytes(2, "big")


def _signed_word(value: object, context: str) -> bytes:
    integer = _integer(value, context, -0x8000, 0x7FFF)
    return (integer & 0xFFFF).to_bytes(2, "big")


def _byte(value: object, context: str) -> int:
    return _integer(value, context, 0, 0xFF)


def _decode_model(data: bytes) -> list[dict[str, int]]:
    start = 0
    limit = _relative(MODEL_END)
    count = _u16(data, start, limit, "model") + 1
    cursor = 2
    vertices: list[dict[str, int]] = []
    for index in range(count):
        if cursor + 6 > limit:
            raise TreasureLogoGeometryError(
                f"model vertex {index}: record exceeds $062BA0"
            )
        vertices.append(
            {
                "x": _s16(_u16(data, cursor, limit, "model x")),
                "y": _s16(_u16(data, cursor + 2, limit, "model y")),
                "z": _s16(_u16(data, cursor + 4, limit, "model z")),
            }
        )
        cursor += 6
    if cursor != limit:
        raise TreasureLogoGeometryError(
            f"model leaves {limit - cursor} unparsed byte(s)"
        )
    return vertices


def _decode_polygon_stream(
    data: bytes, start_address: int, end_address: int
) -> dict[str, object]:
    start = _relative(start_address)
    limit = _relative(end_address)
    polygon_count = _u16(data, start, limit, "polygon stream") + 1
    cursor = start + 2
    polygons: list[dict[str, object]] = []
    for index in range(polygon_count):
        if cursor + 3 > limit:
            raise TreasureLogoGeometryError(
                f"stream ${start_address:06X} polygon {index}: truncated header"
            )
        vertex_count = data[cursor + 2] + 1
        record_end = cursor + 3 + vertex_count
        if record_end > limit:
            raise TreasureLogoGeometryError(
                f"stream ${start_address:06X} polygon {index}: truncated indices"
            )
        polygons.append(
            {
                "primary_fill": _hex(data[cursor], 2),
                "alternate_fill": _hex(data[cursor + 1], 2),
                "vertex_offsets": [
                    _hex(value, 2) for value in data[cursor + 3 : record_end]
                ],
            }
        )
        cursor = record_end
    return {
        "address": _hex(start_address, 6),
        "polygons": polygons,
        "trailing_bytes": [_hex(value, 2) for value in data[cursor:limit]],
    }


def _decode_palette_parameters(data: bytes) -> list[dict[str, str]]:
    start = _relative(PALETTE_PARAMETERS_START)
    limit = _relative(PALETTE_PARAMETERS_END)
    if (limit - start) % 8:
        raise TreasureLogoGeometryError("palette-parameter section is misaligned")
    result: list[dict[str, str]] = []
    for cursor in range(start, limit, 8):
        result.append(
            {
                "angle_delta": _hex(_u16(data, cursor, limit, "angle delta"), 4),
                "palette_offset": _hex(
                    _u16(data, cursor + 2, limit, "palette offset"), 4
                ),
                "target_color": _hex(
                    _u16(data, cursor + 4, limit, "target color"), 4
                ),
                "source_color": _hex(
                    _u16(data, cursor + 6, limit, "source color"), 4
                ),
            }
        )
    return result


def _decode_interpolation_targets(data: bytes) -> list[dict[str, int]]:
    start = _relative(INTERPOLATION_TARGETS_START)
    limit = _relative(INTERPOLATION_TARGETS_END)
    count = _u16(data, start, limit, "interpolation target count") + 1
    cursor = start + 2
    result: list[dict[str, int]] = []
    for index in range(count):
        if cursor + 4 > limit:
            raise TreasureLogoGeometryError(
                f"interpolation target {index}: truncated coordinate pair"
            )
        result.append(
            {
                "x": _s16(_u16(data, cursor, limit, "target x")),
                "y": _s16(_u16(data, cursor + 2, limit, "target y")),
            }
        )
        cursor += 4
    if cursor != limit:
        raise TreasureLogoGeometryError(
            f"interpolation targets leave {limit - cursor} unparsed byte(s)"
        )
    return result


def _decode_palette_updates(data: bytes) -> list[dict[str, str]]:
    start = _relative(PALETTE_UPDATES_START)
    limit = _relative(PALETTE_UPDATES_END)
    cursor = start
    result: list[dict[str, str]] = []
    while True:
        offset = _u16(data, cursor, limit, "palette update offset")
        cursor += 2
        if offset == 0xFFFF:
            break
        color = _u16(data, cursor, limit, "palette update color")
        cursor += 2
        result.append(
            {
                "palette_offset": _hex(offset, 4),
                "source_color": _hex(color, 4),
            }
        )
    if cursor != limit:
        raise TreasureLogoGeometryError(
            f"palette updates leave {limit - cursor} unparsed byte(s)"
        )
    return result


def decode_treasure_logo_geometry(data: bytes) -> dict[str, object]:
    """Decode the complete $062B62-$062CF8 physical resource."""

    expected_size = TREASURE_LOGO_GEOMETRY_END - TREASURE_LOGO_GEOMETRY_START
    if len(data) != expected_size:
        raise TreasureLogoGeometryError(
            f"Treasure logo geometry must be {expected_size} bytes, got {len(data)}"
        )
    return {
        "format": FORMAT,
        "rom_range": [
            _hex(TREASURE_LOGO_GEOMETRY_START, 6),
            _hex(TREASURE_LOGO_GEOMETRY_END, 6),
        ],
        "model_vertices": _decode_model(data),
        "polygon_streams": [
            _decode_polygon_stream(data, start, end)
            for start, end in POLYGON_STREAM_RANGES
        ],
        "palette_cycle_parameters": _decode_palette_parameters(data),
        "interpolation_targets": _decode_interpolation_targets(data),
        "palette_scale_updates": _decode_palette_updates(data),
        "packing_note": (
            "The decrement-before-test palette loop consumes exactly eleven "
            "records; interpolation_targets begins after them and is not a twelfth record."
        ),
    }


def _require_section_size(
    payload: bytes, start: int, end: int, context: str
) -> bytes:
    expected = end - start
    if len(payload) != expected:
        raise TreasureLogoGeometryError(
            f"{context} must encode to {expected} bytes, got {len(payload)}"
        )
    return payload


def _encode_model(document: Mapping[str, Any]) -> bytes:
    vertices = _sequence(document.get("model_vertices"), "model_vertices")
    if not vertices:
        raise TreasureLogoGeometryError("model_vertices cannot be empty")
    payload = bytearray((len(vertices) - 1).to_bytes(2, "big"))
    for index, raw_vertex in enumerate(vertices):
        vertex = _mapping(raw_vertex, f"model_vertices[{index}]")
        payload += _signed_word(vertex.get("x"), f"model_vertices[{index}].x")
        payload += _signed_word(vertex.get("y"), f"model_vertices[{index}].y")
        payload += _signed_word(vertex.get("z"), f"model_vertices[{index}].z")
    return _require_section_size(
        bytes(payload),
        TREASURE_LOGO_GEOMETRY_START,
        MODEL_END,
        "model_vertices",
    )


def _encode_polygon_stream(
    raw_stream: object, expected_start: int, expected_end: int, stream_index: int
) -> bytes:
    stream = _mapping(raw_stream, f"polygon_streams[{stream_index}]")
    address = _integer(
        stream.get("address"),
        f"polygon_streams[{stream_index}].address",
        0,
        0xFFFFFF,
    )
    if address != expected_start:
        raise TreasureLogoGeometryError(
            f"polygon_streams[{stream_index}].address must be "
            f"${expected_start:06X}"
        )
    polygons = _sequence(
        stream.get("polygons"), f"polygon_streams[{stream_index}].polygons"
    )
    if not polygons:
        raise TreasureLogoGeometryError(
            f"polygon_streams[{stream_index}].polygons cannot be empty"
        )
    payload = bytearray((len(polygons) - 1).to_bytes(2, "big"))
    for polygon_index, raw_polygon in enumerate(polygons):
        context = f"polygon_streams[{stream_index}].polygons[{polygon_index}]"
        polygon = _mapping(raw_polygon, context)
        offsets = _sequence(polygon.get("vertex_offsets"), f"{context}.vertex_offsets")
        if not offsets or len(offsets) > 0x100:
            raise TreasureLogoGeometryError(
                f"{context}.vertex_offsets must contain 1..256 entries"
            )
        payload.append(
            _byte(polygon.get("primary_fill"), f"{context}.primary_fill")
        )
        payload.append(
            _byte(polygon.get("alternate_fill"), f"{context}.alternate_fill")
        )
        payload.append(len(offsets) - 1)
        for offset_index, value in enumerate(offsets):
            offset = _byte(value, f"{context}.vertex_offsets[{offset_index}]")
            if offset & 7:
                raise TreasureLogoGeometryError(
                    f"{context}.vertex_offsets[{offset_index}] must select an "
                    "8-byte transformed record"
                )
            payload.append(offset)
    trailing = _sequence(
        stream.get("trailing_bytes"),
        f"polygon_streams[{stream_index}].trailing_bytes",
    )
    for index, value in enumerate(trailing):
        payload.append(
            _byte(value, f"polygon_streams[{stream_index}].trailing_bytes[{index}]")
        )
    return _require_section_size(
        bytes(payload), expected_start, expected_end, f"polygon stream ${expected_start:06X}"
    )


def _encode_palette_parameters(document: Mapping[str, Any]) -> bytes:
    entries = _sequence(
        document.get("palette_cycle_parameters"), "palette_cycle_parameters"
    )
    payload = bytearray()
    for index, raw_entry in enumerate(entries):
        context = f"palette_cycle_parameters[{index}]"
        entry = _mapping(raw_entry, context)
        payload += _word(entry.get("angle_delta"), f"{context}.angle_delta")
        offset = _integer(
            entry.get("palette_offset"), f"{context}.palette_offset", 0, 0x7E
        )
        if offset & 1:
            raise TreasureLogoGeometryError(
                f"{context}.palette_offset must be an even CRAM byte offset"
            )
        payload += offset.to_bytes(2, "big")
        payload += _word(entry.get("target_color"), f"{context}.target_color")
        payload += _word(entry.get("source_color"), f"{context}.source_color")
    return _require_section_size(
        bytes(payload),
        PALETTE_PARAMETERS_START,
        PALETTE_PARAMETERS_END,
        "palette_cycle_parameters",
    )


def _encode_interpolation_targets(document: Mapping[str, Any]) -> bytes:
    targets = _sequence(
        document.get("interpolation_targets"), "interpolation_targets"
    )
    if not targets:
        raise TreasureLogoGeometryError("interpolation_targets cannot be empty")
    payload = bytearray((len(targets) - 1).to_bytes(2, "big"))
    for index, raw_target in enumerate(targets):
        context = f"interpolation_targets[{index}]"
        target = _mapping(raw_target, context)
        payload += _signed_word(target.get("x"), f"{context}.x")
        payload += _signed_word(target.get("y"), f"{context}.y")
    return _require_section_size(
        bytes(payload),
        INTERPOLATION_TARGETS_START,
        INTERPOLATION_TARGETS_END,
        "interpolation_targets",
    )


def _encode_palette_updates(document: Mapping[str, Any]) -> bytes:
    entries = _sequence(
        document.get("palette_scale_updates"), "palette_scale_updates"
    )
    payload = bytearray()
    for index, raw_entry in enumerate(entries):
        context = f"palette_scale_updates[{index}]"
        entry = _mapping(raw_entry, context)
        offset = _integer(
            entry.get("palette_offset"), f"{context}.palette_offset", 0, 0x7E
        )
        if offset & 1:
            raise TreasureLogoGeometryError(
                f"{context}.palette_offset must be an even CRAM byte offset"
            )
        payload += offset.to_bytes(2, "big")
        payload += _word(entry.get("source_color"), f"{context}.source_color")
    payload += b"\xFF\xFF"
    return _require_section_size(
        bytes(payload),
        PALETTE_UPDATES_START,
        PALETTE_UPDATES_END,
        "palette_scale_updates",
    )


def encode_treasure_logo_geometry(document: object) -> bytes:
    """Encode an editable Treasure logo document to its exact physical layout."""

    root = _mapping(document, "Treasure logo document")
    if root.get("format") != FORMAT:
        raise TreasureLogoGeometryError(f"format must be {FORMAT!r}")
    streams = _sequence(root.get("polygon_streams"), "polygon_streams")
    if len(streams) != len(POLYGON_STREAM_RANGES):
        raise TreasureLogoGeometryError(
            f"polygon_streams must contain {len(POLYGON_STREAM_RANGES)} streams"
        )

    encoded_streams = [
        _encode_polygon_stream(raw, start, end, index)
        for index, (raw, (start, end)) in enumerate(
            zip(streams, POLYGON_STREAM_RANGES, strict=True)
        )
    ]
    payload = bytearray()
    payload += _encode_model(root)
    payload += encoded_streams[0]
    payload += encoded_streams[1]
    payload += encoded_streams[2]
    payload += _encode_palette_parameters(root)
    payload += _encode_interpolation_targets(root)
    payload += encoded_streams[3]
    payload += _encode_palette_updates(root)
    expected = TREASURE_LOGO_GEOMETRY_END - TREASURE_LOGO_GEOMETRY_START
    if len(payload) != expected:
        raise TreasureLogoGeometryError(
            f"encoded Treasure logo geometry is {len(payload)} bytes, expected {expected}"
        )
    return bytes(payload)
