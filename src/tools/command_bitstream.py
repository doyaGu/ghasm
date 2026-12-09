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


# ---------------------------------------------------------------------------
# Generic encoder for edited tiles (no preserved recipe required).
# ---------------------------------------------------------------------------

# Marker spacing -> encoded bit cost (2-bit codes for 7..9, 4-bit for 6/10).
_MARKER_SPACING_COST = {7: 2, 8: 2, 9: 2, 6: 4, 10: 4}
_MARKER_TERMINATOR_BITS = 3


def _repeat_code_bits(repeat_count: int) -> int:
    width = max(1, (repeat_count + 2).bit_length() - 1)
    while repeat_count > (1 << (width + 1)) - 3:
        width += 1
    return 2 * width


def _choose_marker_chain(
    tile: bytes,
    start: int,
    value: int,
    markers: dict[int, int],
) -> list[int]:
    """Greedily chain markers onto later positions where ``value`` begins again.

    A marker is always pixel-consistent because it is placed only where the
    tile already holds ``value``; it is useful where the pixel to its left
    differs, letting an ongoing run switch value without a new literal.
    """

    chain: list[int] = []
    previous = start
    while True:
        best: int | None = None
        best_cost = 99
        for spacing, cost in _MARKER_SPACING_COST.items():
            position = previous + spacing
            if position >= 64 or tile[position] != value:
                continue
            if markers.get(position) == value:
                continue
            if tile[position - 1] == value:
                continue
            if cost < best_cost or (cost == best_cost and best is not None and position < best):
                best, best_cost = position, cost
        if best is None:
            # Bridge through one harmless same-value position when it reaches
            # a transition on the following hop.
            for spacing in (7, 8, 9):
                bridge = previous + spacing
                if bridge >= 64 or tile[bridge] != value:
                    continue
                for next_spacing in (7, 8, 9):
                    position = bridge + next_spacing
                    if (
                        position < 64
                        and tile[position] == value
                        and tile[position - 1] != value
                        and markers.get(position) != value
                    ):
                        best = bridge
                        break
                if best is not None:
                    break
            if best is None:
                break
        chain.append(best)
        previous = best
    return chain


def _encode_tile(
    writer: _BitWriter | None,
    tile: bytes,
    *,
    use_markers: bool,
    min_chain: int,
) -> int:
    """Encode one 64-nibble tile; return its bit length (write if ``writer``)."""

    bits = 0
    markers: dict[int, int] = {}
    cursor = 0
    while cursor < 64:
        value = tile[cursor]
        chain = (
            _choose_marker_chain(tile, cursor, value, markers)
            if use_markers
            else []
        )
        if len(chain) < min_chain:
            chain = []
        bits += 5
        if writer is not None:
            writer.write((value << 1) | bool(chain), 5)
        previous = cursor
        for position in chain:
            spacing = position - previous
            bits += _MARKER_SPACING_COST[spacing]
            if writer is not None:
                if spacing in (7, 8, 9):
                    writer.write(spacing - 6, 2)
                else:
                    writer.write(0, 2)
                    writer.write(1, 1)
                    writer.write(spacing == 10, 1)
            markers[position] = value
            previous = position
        if chain:
            bits += _MARKER_TERMINATOR_BITS
            if writer is not None:
                writer.write(0, 2)
                writer.write(0, 1)
        current = value
        repeat_count = 0
        position = cursor + 1
        while position < 64:
            expected = markers.get(position, current)
            if tile[position] != expected:
                break
            current = expected
            repeat_count += 1
            position += 1
        bits += _repeat_code_bits(repeat_count)
        if writer is not None:
            _write_repeat_count(writer, repeat_count)
        cursor = position
    return bits


_TILE_STRATEGIES = (
    {"use_markers": False, "min_chain": 0},
    {"use_markers": True, "min_chain": 1},
    {"use_markers": True, "min_chain": 2},
)


def encode_command_bitstream(packed_tiles: bytes) -> bytes:
    """Compress packed 4bpp tiles for the ROM $002712 decoder from scratch.

    Each tile independently picks the smallest of a plain run-length and two
    marker-chain strategies. The result is padded to the decoder's 68000 word
    refill size and always decodes back to ``packed_tiles``; it is not
    required to match the original game's byte layout.
    """

    if not packed_tiles or len(packed_tiles) % 32:
        raise CommandBitstreamError("packed tiles must be a non-zero multiple of 32 bytes")
    tile_count = len(packed_tiles) // 32
    if tile_count > 256:
        raise CommandBitstreamError("one bitstream holds at most 256 tiles")
    nibbles = bytes(
        nibble for value in packed_tiles for nibble in (value >> 4, value & 0x0F)
    )
    writer = _BitWriter()
    for index in range(tile_count):
        tile = nibbles[index * 64 : (index + 1) * 64]
        strategy = min(
            _TILE_STRATEGIES,
            key=lambda item: _encode_tile(None, tile, **item),
        )
        _encode_tile(writer, tile, **strategy)
    payload_bits = len(writer._bits)
    loaded_size = 2 + 2 * max(0, (payload_bits - 8 + 15) // 16)
    pad_bits = (loaded_size - 1) * 8 - payload_bits
    writer.write_text("0" * pad_bits)
    encoded = bytes((tile_count - 1,)) + writer.to_bytes()
    result = decode_command_bitstream(encoded)
    if result.packed != packed_tiles or result.loaded_size != len(encoded):
        raise CommandBitstreamError("internal error: encoder output does not round-trip")
    return encoded
