"""Decoder for the tile-oriented bitstream consumed at ROM $002712."""

from __future__ import annotations

from dataclasses import dataclass


class CommandBitstreamError(ValueError):
    """Raised when a command bitstream is truncated or structurally invalid."""


class _BitReader:
    def __init__(self, data: bytes, start: int) -> None:
        self._data = data
        self._start = start
        self.bits_read = 0

    def read(self, count: int) -> int:
        if count < 0:
            raise CommandBitstreamError("bit count cannot be negative")
        value = 0
        for _ in range(count):
            absolute_bit = self._start * 8 + self.bits_read
            byte_offset = absolute_bit // 8
            if byte_offset >= len(self._data):
                raise CommandBitstreamError(
                    f"truncated bitstream after {self.bits_read} payload bit(s)"
                )
            bit_offset = 7 - absolute_bit % 8
            value = (value << 1) | ((self._data[byte_offset] >> bit_offset) & 1)
            self.bits_read += 1
        return value


class _BitWriter:
    def __init__(self) -> None:
        self._bits: list[int] = []

    def write(self, value: int, count: int) -> None:
        if count < 0 or value < 0 or value >= 1 << count:
            raise CommandBitstreamError(
                f"value {value} does not fit in {count} bit(s)"
            )
        self._bits.extend(
            (value >> bit) & 1 for bit in range(count - 1, -1, -1)
        )

    def write_text(self, bits: str) -> None:
        if any(bit not in "01" for bit in bits):
            raise CommandBitstreamError("tail bits must contain only 0 and 1")
        self._bits.extend(int(bit) for bit in bits)

    def to_bytes(self) -> bytes:
        if len(self._bits) % 8:
            raise CommandBitstreamError("encoded bitstream is not byte aligned")
        output = bytearray()
        for start in range(0, len(self._bits), 8):
            value = 0
            for bit in self._bits[start : start + 8]:
                value = (value << 1) | bit
            output.append(value)
        return bytes(output)


@dataclass(frozen=True)
class CommandBitstreamRun:
    """One literal/run command, without duplicating its editable pixel value."""

    start: int
    repeat_count: int
    marker_positions: tuple[int, ...]
    marker_table_present: bool = False


@dataclass(frozen=True)
class CommandBitstreamRecipe:
    """Compression decisions needed to reproduce an existing stream exactly."""

    tile_count: int
    tiles: tuple[tuple[CommandBitstreamRun, ...], ...]
    tail_bits: str


@dataclass(frozen=True)
class CommandBitstreamResult:
    tile_count: int
    nibbles: bytes
    packed: bytes
    bits_consumed: int
    logical_size: int
    loaded_size: int


def _decode_tile(
    reader: _BitReader,
) -> tuple[bytes, tuple[CommandBitstreamRun, ...]]:
    output: list[int] = []
    markers: dict[int, int] = {}
    runs: list[CommandBitstreamRun] = []
    while len(output) < 64:
        start = len(output)
        code = reader.read(5)
        value = code >> 1
        output.append(value)
        current_value = value
        marker_value = value
        marker_positions: list[int] = []

        if code & 1:
            marker_position = len(output) - 1
            while True:
                spacing_code = reader.read(2)
                if spacing_code:
                    marker_position += spacing_code + 6
                else:
                    if reader.read(1) == 0:
                        break
                    marker_position += 10 if reader.read(1) else 6
                markers[marker_position] = marker_value
                marker_positions.append(marker_position)

        prefix_ones = 0
        while reader.read(1):
            prefix_ones += 1
            if prefix_ones > 15:
                raise CommandBitstreamError("run prefix exceeds 15 bits")
        value_width = prefix_ones + 1
        suffix = reader.read(value_width)
        repeat_count = (1 << value_width) + suffix - 2
        if repeat_count < 0:
            repeat_count = 0
        for _ in range(repeat_count):
            position = len(output)
            if position in markers:
                current_value = markers[position]
            output.append(current_value)
        runs.append(
            CommandBitstreamRun(
                start=start,
                repeat_count=repeat_count,
                marker_positions=tuple(marker_positions),
                marker_table_present=bool(code & 1),
            )
        )
    return bytes(output[:64]), tuple(runs)


def pack_nibbles(nibbles: bytes) -> bytes:
    if len(nibbles) % 2:
        raise CommandBitstreamError("nibble count must be even")
    if any(value > 0x0F for value in nibbles):
        raise CommandBitstreamError("nibble value exceeds 0x0F")
    return bytes(
        (nibbles[index] << 4) | nibbles[index + 1]
        for index in range(0, len(nibbles), 2)
    )


def decode_command_bitstream(data: bytes) -> CommandBitstreamResult:
    """Decode one header-counted stream without guessing its surrounding extent."""

    if len(data) < 2:
        raise CommandBitstreamError("stream needs a count byte and initial bit byte")
    tile_count = data[0] + 1
    reader = _BitReader(data, 1)
    tiles = bytearray()
    for _ in range(tile_count):
        tile, _ = _decode_tile(reader)
        tiles.extend(tile)
    logical_size = 1 + (reader.bits_read + 7) // 8
    loaded_size = 2 + 2 * max(0, (reader.bits_read - 8 + 15) // 16)
    if loaded_size > len(data):
        raise CommandBitstreamError(
            f"68000 word refill requires {loaded_size} byte(s), only {len(data)} supplied"
        )
    nibbles = bytes(tiles)
    return CommandBitstreamResult(
        tile_count=tile_count,
        nibbles=nibbles,
        packed=pack_nibbles(nibbles),
        bits_consumed=reader.bits_read,
        logical_size=logical_size,
        loaded_size=loaded_size,
    )


def extract_command_bitstream_recipe(data: bytes) -> CommandBitstreamRecipe:
    """Capture compression choices while leaving literal values in the PNG."""

    if len(data) < 2:
        raise CommandBitstreamError("stream needs a count byte and initial bit byte")
    tile_count = data[0] + 1
    reader = _BitReader(data, 1)
    tiles: list[tuple[CommandBitstreamRun, ...]] = []
    for _ in range(tile_count):
        _, runs = _decode_tile(reader)
        tiles.append(runs)
    loaded_size = 2 + 2 * max(0, (reader.bits_read - 8 + 15) // 16)
    if loaded_size > len(data):
        raise CommandBitstreamError(
            f"68000 word refill requires {loaded_size} byte(s), only {len(data)} supplied"
        )
    tail_start = 8 + reader.bits_read
    tail_end = loaded_size * 8
    tail_bits = "".join(
        str((data[bit // 8] >> (7 - bit % 8)) & 1)
        for bit in range(tail_start, tail_end)
    )
    return CommandBitstreamRecipe(
        tile_count=tile_count,
        tiles=tuple(tiles),
        tail_bits=tail_bits,
    )


def _write_repeat_count(writer: _BitWriter, repeat_count: int) -> None:
    if repeat_count < 0:
        raise CommandBitstreamError("repeat count cannot be negative")
    width = max(1, (repeat_count + 2).bit_length() - 1)
    while repeat_count > (1 << (width + 1)) - 3:
        width += 1
    suffix = repeat_count - (1 << width) + 2
    if not 0 <= suffix < 1 << width:
        raise CommandBitstreamError(
            f"repeat count {repeat_count} has no valid prefix encoding"
        )
    writer.write((1 << width) - 2, width)
    writer.write(suffix, width)


def encode_command_bitstream_with_recipe(
    packed_tiles: bytes, recipe: CommandBitstreamRecipe
) -> bytes:
    """Encode editable packed 4bpp tiles using a preserved compression layout.

    The recipe deliberately contains no pixel values. Edits are accepted when
    they retain the original run/marker topology; incompatible edits fail with
    the exact tile and nibble that would require recompressing the stream.
    """

    expected_size = recipe.tile_count * 32
    if len(packed_tiles) != expected_size:
        raise CommandBitstreamError(
            f"expected {expected_size} packed tile byte(s), got {len(packed_tiles)}"
        )
    nibbles = bytes(
        nibble
        for value in packed_tiles
        for nibble in (value >> 4, value & 0x0F)
    )
    writer = _BitWriter()
    markers: dict[int, int]
    for tile_index, runs in enumerate(recipe.tiles):
        tile = nibbles[tile_index * 64 : (tile_index + 1) * 64]
        markers = {}
        cursor = 0
        for run_index, run in enumerate(runs):
            if run.start != cursor or cursor >= 64:
                raise CommandBitstreamError(
                    f"tile {tile_index} recipe run {run_index} starts at "
                    f"{run.start}, expected {cursor}"
                )
            value = tile[cursor]
            marker_table_present = (
                run.marker_table_present or bool(run.marker_positions)
            )
            writer.write((value << 1) | marker_table_present, 5)
            previous = cursor
            for marker_position in run.marker_positions:
                spacing = marker_position - previous
                if spacing in (7, 8, 9):
                    writer.write(spacing - 6, 2)
                elif spacing in (6, 10):
                    writer.write(0, 2)
                    writer.write(1, 1)
                    writer.write(spacing == 10, 1)
                else:
                    raise CommandBitstreamError(
                        f"tile {tile_index} marker spacing {spacing} is invalid"
                    )
                markers[marker_position] = value
                previous = marker_position
            if marker_table_present:
                writer.write(0, 2)
                writer.write(0, 1)
            _write_repeat_count(writer, run.repeat_count)

            current_value = value
            cursor += 1
            for _ in range(run.repeat_count):
                if cursor in markers:
                    current_value = markers[cursor]
                if cursor < 64 and tile[cursor] != current_value:
                    raise CommandBitstreamError(
                        f"tile {tile_index} nibble {cursor} changes the preserved "
                        "compression topology"
                    )
                cursor += 1
        if cursor < 64:
            raise CommandBitstreamError(
                f"tile {tile_index} recipe covers only {cursor} of 64 nibbles"
            )
    writer.write_text(recipe.tail_bits)
    return bytes((recipe.tile_count - 1,)) + writer.to_bytes()
