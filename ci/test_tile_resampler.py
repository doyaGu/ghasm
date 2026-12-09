"""ROM-free unit tests for build-time TileResampler pre-baking."""

from __future__ import annotations

from pathlib import Path
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.command_bitstream import (  # noqa: E402
    CommandBitstreamRecipe,
    CommandBitstreamRun,
    encode_command_bitstream_with_recipe,
)
from tools.tile_resampler import (  # noqa: E402
    GOLDEN_SILVER_SCALE_SERIES_BYTES,
    GOLDEN_SILVER_SCALE_SERIES_GENERATED,
    GOLDEN_SILVER_SOURCE_STREAM,
    TILE_RESAMPLER_SOURCE_BYTES,
    TileResamplerError,
    build_golden_silver_scale_series,
    build_scale_series,
    emit_width_bytes,
)


def _synthetic_source() -> bytes:
    """Return a deterministic 512-byte 4bpp tile pattern with full nibble coverage."""

    return bytes(((index * 73 + 19) & 0xFF) for index in range(TILE_RESAMPLER_SOURCE_BYTES))


def _encode_solid_tiles(tile_count: int) -> tuple[bytes, bytes]:
    """Encode synthetic solid-color 4bpp tiles into a valid command bitstream."""

    packed = bytearray()
    tiles = []
    for tile_index in range(tile_count):
        nibble = tile_index & 0x0F
        packed.extend([(nibble << 4) | nibble] * 32)
        tiles.append((CommandBitstreamRun(start=0, repeat_count=63, marker_positions=()),))
    # Each solid-tile run emits 5 + 6 + 6 = 17 bits; pad to the exact 68000
    # 16-bit word refill boundary (1 header byte + 1 initial byte + 2*k refill bytes).
    payload_bits = tile_count * 17
    loaded_bytes = 2 + 2 * max(0, (payload_bits - 8 + 15) // 16)
    tail_len = (loaded_bytes - 1) * 8 - payload_bits
    recipe = CommandBitstreamRecipe(
        tile_count=tile_count,
        tiles=tuple(tiles),
        tail_bits="0" * tail_len,
    )
    encoded = encode_command_bitstream_with_recipe(bytes(packed), recipe)
    return bytes(packed), encoded


class TileResamplerTest(unittest.TestCase):
    def test_build_scale_series_length_and_determinism(self):
        source = _synthetic_source()
        first = build_scale_series(source, width_step=1)
        second = build_scale_series(source, width_step=1)
        self.assertEqual(len(first), GOLDEN_SILVER_SCALE_SERIES_BYTES)
        self.assertEqual(len(first), 240 * 32)
        self.assertEqual(first, second)

    def test_width_32_preserves_input_tiles_bit_for_bit(self):
        source = _synthetic_source()
        self.assertEqual(emit_width_bytes(source, 32), source)
        self.assertEqual(build_scale_series(source, width_step=1)[:512], source)

    def test_width_1_divs_overflow_and_second_sample_clamp(self):
        source = bytearray(TILE_RESAMPLER_SOURCE_BYTES)
        source[0x000] = 0xAB  # top-left byte (x=0..1, y=0): high nibble 0xA
        source[0x183] = 0xCD  # top-right byte (x=30..31, y=0): low nibble 0xD
        expected = bytes([0xAD]) + bytes(31)
        self.assertEqual(emit_width_bytes(bytes(source), 1), expected)
        self.assertEqual(build_scale_series(bytes(source), width_step=1)[-32:], expected)

    def test_persistent_spill_bytes_across_widths(self):
        # Bytes $9A00..$9A01 correspond to output offsets 510..511 of a 512-byte width.
        # Width 30 writes only 31 rows (0..30), leaving $9A00..$9A01 uncleared from width 31.
        source = bytearray(TILE_RESAMPLER_SOURCE_BYTES)
        source[0x1FE] = 0x56
        source[0x1FF] = 0x78
        series = build_scale_series(bytes(source), width_step=1)
        width_31_spill = series[512 + 510 : 512 + 512]
        width_30_spill = series[2 * 512 + 510 : 2 * 512 + 512]
        self.assertNotEqual(width_31_spill, b"\x00\x00")
        self.assertEqual(width_30_spill, width_31_spill)
        # Fresh work buffer for width 30 starts with zeroed spill bytes.
        fresh_width_30 = emit_width_bytes(bytes(source), 30)
        self.assertEqual(fresh_width_30[510:512], b"\x00\x00")

    def test_validation_errors(self):
        source = _synthetic_source()
        for bad_len in (0, 511, 513):
            with self.subTest(bad_len=bad_len):
                with self.assertRaises(TileResamplerError):
                    emit_width_bytes(bytes(bad_len), 32)
                with self.assertRaises(TileResamplerError):
                    build_scale_series(bytes(bad_len), width_step=1)
        for bad_width in (0, -1, 33):
            with self.subTest(bad_width=bad_width):
                with self.assertRaises(TileResamplerError):
                    emit_width_bytes(source, bad_width)
        for bad_step in (0, -1, 33):
            with self.subTest(bad_step=bad_step):
                with self.assertRaises(TileResamplerError):
                    build_scale_series(source, width_step=bad_step)
        with self.assertRaises(TileResamplerError):
            emit_width_bytes(source, 16, bytearray(512))

    def test_build_golden_silver_scale_series_in_tempdir(self):
        packed, encoded = _encode_solid_tiles(16)
        expected = build_scale_series(packed, width_step=1)
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            with self.assertRaises(TileResamplerError):
                build_golden_silver_scale_series(root)

            stream_path = root / GOLDEN_SILVER_SOURCE_STREAM
            stream_path.parent.mkdir(parents=True, exist_ok=True)
            stream_path.write_bytes(encoded)

            result = build_golden_silver_scale_series(root)
            self.assertEqual(len(result), GOLDEN_SILVER_SCALE_SERIES_BYTES)
            self.assertEqual(result, expected)
            generated_path = root / GOLDEN_SILVER_SCALE_SERIES_GENERATED
            self.assertTrue(generated_path.is_file())
            self.assertEqual(generated_path.read_bytes(), expected)

            custom_out = root / "custom" / "series.bin"
            custom_result = build_golden_silver_scale_series(root, output_path=custom_out)
            self.assertEqual(custom_result, expected)
            self.assertEqual(custom_out.read_bytes(), expected)

    def test_build_golden_silver_rejects_wrong_tile_count_stream(self):
        _, encoded_8_tiles = _encode_solid_tiles(8)
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            stream_path = root / GOLDEN_SILVER_SOURCE_STREAM
            stream_path.parent.mkdir(parents=True, exist_ok=True)
            stream_path.write_bytes(encoded_8_tiles)
            with self.assertRaises(TileResamplerError):
                build_golden_silver_scale_series(root)


if __name__ == "__main__":
    unittest.main()
