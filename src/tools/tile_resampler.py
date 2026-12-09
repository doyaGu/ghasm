"""Exact build-time replica of TileResampler_BuildScaleSeries ($020686)."""

from __future__ import annotations

from pathlib import Path

from .command_bitstream import decode_command_bitstream


GOLDEN_SILVER_SOURCE_STREAM = (
    "assets/generated/graphics_banks/"
    "final_stage_arena_post_defeat_tile_resources/tile_stream_064022.bin"
)
GOLDEN_SILVER_SCALE_SERIES_GENERATED = (
    "assets/generated/golden_silver_scale_series.bin"
)
GOLDEN_SILVER_SCALE_SERIES_BYTES = 0x1E00  # 240 tiles (widths 32..1, step 1)
TILE_RESAMPLER_SOURCE_BYTES = 512
_WORK_BUFFER_BYTES = 514  # $9800..$9A01; ClearWorkBuffer clears only $9800..$99FF
_SOURCE_COORDINATE_UNIT = 0x8000
_SOURCE_COORDINATE_LIMIT = 0x100000
_OUTPUT_PHASE_LIMIT = 0x800000


class TileResamplerError(ValueError):
    """Raised when tile resampler inputs or generated outputs are invalid."""


def emit_width_bytes(
    source: bytes,
    width: int,
    work: bytearray | None = None,
) -> bytes:
    """Emit the exact VRAM payload bytes produced by TileResampler for one width.

    Matches asm/engine/tile_resampler_support.s bit-for-bit, including:
    - 16-bit integer quotient truncation (0x8000 // width, including width=1
      where 68000 DIVS.W overflows and leaves D0.w = 0x8000),
    - second-sample clamping at 0xFFFFF when D2 reaches 0x100000,
    - clearing only bytes 0..511 ($9800..$99FF) while preserving spill bytes
      512..513 ($9A00..$9A01) across calls when a shared work buffer is passed.
    """

    if len(source) != TILE_RESAMPLER_SOURCE_BYTES:
        raise TileResamplerError(
            f"expected {TILE_RESAMPLER_SOURCE_BYTES} packed source bytes, "
            f"got {len(source)}"
        )
    if not 1 <= width <= 32:
        raise TileResamplerError(f"width must be in 1..32, got {width}")
    if work is None:
        work = bytearray(_WORK_BUFFER_BYTES)
    elif len(work) != _WORK_BUFFER_BYTES:
        raise TileResamplerError(
            f"work buffer must be {_WORK_BUFFER_BYTES} bytes, got {len(work)}"
        )

    # TileResampler_ClearWorkBuffer clears only $9800..$99FF (128 longwords).
    work[:512] = bytes(512)

    d0 = (_SOURCE_COORDINATE_UNIT // width) << 5
    d1 = d0 << 3
    d2 = 0
    a5 = 0  # byte offset relative to $9800

    while d2 < _SOURCE_COORDINATE_LIMIT:
        a6 = a5 + 2
        d5 = 0
        flags = 0
        if (d2 & 0xFFFF) >= _SOURCE_COORDINATE_UNIT:
            flags |= 1
        src_start_col = ((d2 >> 16) & 0xFFFC) << 5
        d3 = (d2 >> 16) & 0x3
        d2 += d0
        if d2 >= _SOURCE_COORDINATE_LIMIT:
            d2 = 0xFFFFF
        if (d2 & 0xFFFF) < _SOURCE_COORDINATE_UNIT:
            flags |= 2
        src_end_col = ((d2 >> 16) & 0xFFFC) << 5
        d4 = (d2 >> 16) & 0x3
        d2 += d0

        a2 = src_start_col
        a3 = src_end_col
        while d5 < _OUTPUT_PHASE_LIMIT:
            first = source[a2 + d3]
            if flags & 1:
                first = (first << 4) & 0xFF
            first &= 0xF0
            second = source[a3 + d4]
            if flags & 2:
                second = (second >> 4) & 0x0F
            else:
                second &= 0x0F
            work[a6] = first | second
            d5 += d1
            row_offset = (d5 >> 16) & 0xFFFC
            a2 = src_start_col + row_offset
            a3 = src_end_col + row_offset
            a6 += 4

        a5 += 1
        if (a5 & 0x3) == 0:
            a5 = a5 - 4 + 0x80

    if width >= 25:
        return bytes(work[0x002 : 0x002 + 0x200])
    if width >= 17:
        return (
            bytes(work[0x002 : 0x002 + 0x60])
            + bytes(work[0x082 : 0x082 + 0x60])
            + bytes(work[0x102 : 0x102 + 0x60])
        )
    if width >= 9:
        return (
            bytes(work[0x002 : 0x002 + 0x40])
            + bytes(work[0x082 : 0x082 + 0x40])
        )
    return bytes(work[0x002 : 0x002 + 0x20])


def build_scale_series(source: bytes, *, width_step: int = 1) -> bytes:
    """Build the concatenated VRAM payload for widths 32, 32-step, ..., >0."""

    if not 1 <= width_step <= 32:
        raise TileResamplerError(
            f"width_step must be in 1..32, got {width_step}"
        )
    work = bytearray(_WORK_BUFFER_BYTES)
    output = bytearray()
    width = 32
    while width > 0:
        output.extend(emit_width_bytes(source, width, work))
        width -= width_step
    return bytes(output)


def build_golden_silver_scale_series(
    repository_root: Path,
    *,
    output_path: Path | None = None,
) -> bytes:
    """Pre-bake Golden Silver's 32..1 tile scale series from local generated art."""

    stream_path = (repository_root / GOLDEN_SILVER_SOURCE_STREAM).resolve()
    if not stream_path.is_file():
        raise TileResamplerError(
            f"missing Golden Silver source tile stream: {stream_path}"
        )
    decoded = decode_command_bitstream(stream_path.read_bytes())
    if len(decoded.packed) != TILE_RESAMPLER_SOURCE_BYTES:
        raise TileResamplerError(
            f"{stream_path}: expected {TILE_RESAMPLER_SOURCE_BYTES} decoded bytes, "
            f"got {len(decoded.packed)}"
        )
    payload = build_scale_series(decoded.packed, width_step=1)
    if len(payload) != GOLDEN_SILVER_SCALE_SERIES_BYTES:
        raise TileResamplerError(
            f"expected 0x{GOLDEN_SILVER_SCALE_SERIES_BYTES:X} pre-baked bytes, "
            f"got 0x{len(payload):X}"
        )
    destination = (
        output_path
        if output_path is not None
        else repository_root / GOLDEN_SILVER_SCALE_SERIES_GENERATED
    )
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_bytes(payload)
    return payload
