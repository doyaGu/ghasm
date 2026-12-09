"""ROM-free unit tests for the gfx_mod replacement layer and bitstream encoder."""

from __future__ import annotations

from pathlib import Path
import random
import struct
import sys
import tempfile
import unittest
import zlib

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.command_bitstream import (  # noqa: E402
    CommandBitstreamError,
    decode_command_bitstream,
    encode_command_bitstream,
)
from tools.gfx_mod import (  # noqa: E402
    PngImage,
    image_to_indices,
    read_palette_swatches,
    read_png,
    resolve_palette,
    rgb_to_md_word,
    write_palette_swatches,
    write_rgb_png,
)
from tools.resource_pipeline import (  # noqa: E402
    TILE_INDEX_PREVIEW_PALETTE,
    _png_chunk,
    _word_to_rgb,
    write_indexed_png,
)


def _pack(nibbles: list[int]) -> bytes:
    return bytes((nibbles[i] << 4) | nibbles[i + 1] for i in range(0, len(nibbles), 2))


class BitstreamEncoderTests(unittest.TestCase):
    def assertRoundTrip(self, packed: bytes) -> bytes:
        encoded = encode_command_bitstream(packed)
        result = decode_command_bitstream(encoded)
        self.assertEqual(result.packed, packed)
        self.assertEqual(result.loaded_size, len(encoded))
        self.assertEqual(len(encoded) % 2, 0)
        return encoded

    def test_flat_tiles_compress_well(self) -> None:
        encoded = self.assertRoundTrip(bytes(32) + bytes([0x55]) * 32)
        self.assertLess(len(encoded), 16)

    def test_random_tiles_round_trip(self) -> None:
        rng = random.Random(1234)
        for count in (1, 3, 17):
            packed = bytes(rng.randrange(256) for _ in range(count * 32))
            self.assertRoundTrip(packed)

    def test_column_patterns_use_markers(self) -> None:
        # Vertical stripes: each row repeats, so markers at spacing 8 pay off.
        rows = [0, 0, 3, 3, 3, 0, 0, 0]
        packed = _pack(rows * 8)
        plain_rle_bits = 8 * (5 + 4 + 5 + 4 + 5 + 4)  # rough upper bound
        encoded = self.assertRoundTrip(packed)
        self.assertLess((len(encoded) - 1) * 8, plain_rle_bits)

    def test_rejects_bad_sizes(self) -> None:
        with self.assertRaises(CommandBitstreamError):
            encode_command_bitstream(b"")
        with self.assertRaises(CommandBitstreamError):
            encode_command_bitstream(bytes(31))
        with self.assertRaises(CommandBitstreamError):
            encode_command_bitstream(bytes(32 * 257))


class ColorTests(unittest.TestCase):
    def test_md_word_round_trip_for_all_512_colors(self) -> None:
        for blue in range(8):
            for green in range(8):
                for red in range(8):
                    word = (blue << 9) | (green << 5) | (red << 1)
                    self.assertEqual(rgb_to_md_word(*_word_to_rgb(word)), word)

    def test_snaps_off_grid_rgb(self) -> None:
        self.assertEqual(rgb_to_md_word(255, 255, 255), 0x0EEE)
        self.assertEqual(rgb_to_md_word(16, 0, 0), 0x0000)
        self.assertEqual(rgb_to_md_word(18, 0, 0), 0x0002)

    def test_preview_palette_when_unassigned(self) -> None:
        self.assertEqual(resolve_palette(ROOT, None), list(TILE_INDEX_PREVIEW_PALETTE))

    def test_rejects_bad_palette_spec(self) -> None:
        from tools.gfx_mod import GfxModError

        with self.assertRaises(GfxModError):
            resolve_palette(ROOT, "line12")


class PngTests(unittest.TestCase):
    def test_reads_indexed_rgb_and_rgba(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            folder = Path(directory)
            write_indexed_png(folder / "i.png", 2, 2, bytes([0, 1, 2, 15]), list(TILE_INDEX_PREVIEW_PALETTE))
            image = read_png(folder / "i.png")
            self.assertEqual(image.indices, bytes([0, 1, 2, 15]))
            self.assertEqual(image.rgba[3][:3], _word_to_rgb(TILE_INDEX_PREVIEW_PALETTE[15]))

            write_rgb_png(folder / "c.png", 2, 1, bytes([10, 20, 30, 40, 50, 60]))
            image = read_png(folder / "c.png")
            self.assertIsNone(image.indices)
            self.assertEqual(image.rgba, ((10, 20, 30, 255), (40, 50, 60, 255)))

            # RGBA with an Up filter on the second row, as editors often emit.
            rows = b"\0" + bytes([1, 2, 3, 0]) + b"\2" + bytes([1, 1, 1, 255])
            png = b"\x89PNG\r\n\x1a\n"
            png += _png_chunk(b"IHDR", struct.pack(">IIBBBBB", 1, 2, 8, 6, 0, 0, 0))
            png += _png_chunk(b"IDAT", zlib.compress(rows))
            png += _png_chunk(b"IEND", b"")
            (folder / "a.png").write_bytes(png)
            image = read_png(folder / "a.png")
            self.assertEqual(image.rgba, ((1, 2, 3, 0), (2, 3, 4, 255)))

    def test_palette_swatches_round_trip_with_partial_row(self) -> None:
        words = [0x0000, 0x0EEE, 0x000E, 0x00E0, 0x0E00, 0x0246] * 3  # 18 colors
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "p.png"
            write_palette_swatches(path, words)
            self.assertEqual(read_palette_swatches(path, len(words)), words)


class IndexMappingTests(unittest.TestCase):
    def _rgb_image(self, colors: list[tuple[int, int, int, int]]) -> PngImage:
        return PngImage(len(colors), 1, tuple(colors), None)

    def test_keeps_original_index_for_duplicate_colors(self) -> None:
        palette = [0x0000] * 16
        palette[5] = 0x0EEE
        black = (*_word_to_rgb(0), 255)
        image = self._rgb_image([black, black, (238, 238, 238, 255)])
        indices, snapped = image_to_indices(image, palette, bytes([10, 0, 5]))
        self.assertEqual(indices, bytes([10, 0, 5]))
        self.assertEqual(snapped, 0)

    def test_new_colors_use_exact_then_nearest_and_alpha_is_zero(self) -> None:
        palette = list(TILE_INDEX_PREVIEW_PALETTE)
        exact = (*_word_to_rgb(palette[9]), 255)
        near = (230, 230, 230, 255)  # closest to 0x0EEE (index 15) but off-grid
        off = (200, 0, 200, 255)  # magenta: not in the gray/green ramp
        clear = (99, 99, 99, 0)
        indices, snapped = image_to_indices(
            self._rgb_image([exact, near, off, clear]), palette, bytes(4)
        )
        self.assertEqual(indices[:2], bytes([9, 15]))
        self.assertEqual(indices[3], 0)
        self.assertEqual(snapped, 1)

    def test_indexed_png_keeps_indices_and_rejects_high_entries(self) -> None:
        from tools.gfx_mod import GfxModError

        image = PngImage(2, 1, ((0, 0, 0, 255),) * 2, bytes([3, 12]))
        self.assertEqual(image_to_indices(image, [0] * 16, bytes(2))[0], bytes([3, 12]))
        with self.assertRaises(GfxModError):
            image_to_indices(PngImage(1, 1, ((0, 0, 0, 255),), bytes([16])), [0] * 16, bytes(1))


class FrameGeometryTests(unittest.TestCase):
    """Synthetic frames: no ROM or extracted assets needed."""

    @staticmethod
    def _tiles(count: int) -> bytes:
        # Tile t is filled with color (t % 15) + 1 except its first row, which
        # counts 1..8 so flips and column order are observable.
        data = bytearray()
        for tile in range(count):
            nibbles = [(tile % 15) + 1] * 64
            nibbles[:8] = [((tile * 8 + i) % 15) + 1 for i in range(8)]
            data += bytes((nibbles[i] << 4) | nibbles[i + 1] for i in range(0, 64, 2))
        return bytes(data)

    @staticmethod
    def _frame(*pieces):
        from tools.gfx_frames import BlobRef, Frame, Piece

        built = []
        for index, (attributes, size, offset, dy, dx) in enumerate(pieces):
            final = 0x8000 if index == len(pieces) - 1 else 0
            built.append(Piece(attributes | final, size, f"Blob{index}", BlobRef("bank", offset, 16), dy, dx))
        return Frame("module", "Frame", (), tuple(built))

    def test_column_major_tiles_and_bounds(self) -> None:
        from tools.gfx_frames import render

        # size 0x04: 2 tiles wide, 1 high -> tiles 0,1 left to right.
        frame = self._frame((0x0000, 0x04, 0, -4, -8))
        result = render(frame, {"bank": self._tiles(4)})
        self.assertEqual((result.width, result.height, result.origin), (16, 8, (8, 4)))
        self.assertEqual(list(result.colors[:16]), [((i) % 15) + 1 for i in range(16)])
        # size 0x01: 1 wide, 2 high -> second tile is below the first.
        frame = self._frame((0x0000, 0x01, 0, 0, 0))
        result = render(frame, {"bank": self._tiles(4)})
        self.assertEqual(result.colors[8 * 8], ((8) % 15) + 1)

    def test_flips_and_first_piece_on_top(self) -> None:
        from tools.gfx_frames import render

        tiles = {"bank": self._tiles(4)}
        flipped = render(self._frame((0x0800, 0x00, 0, 0, 0)), tiles)
        self.assertEqual(list(flipped.colors[:8]), [8, 7, 6, 5, 4, 3, 2, 1])
        vflipped = render(self._frame((0x1000, 0x00, 0, 0, 0)), tiles)
        self.assertEqual(list(vflipped.colors[56:64]), [1, 2, 3, 4, 5, 6, 7, 8])
        stacked = render(self._frame((0x2000, 0x00, 1, 0, 0), (0x4000, 0x00, 2, 0, 0)), tiles)
        self.assertEqual(stacked.owner[10], 0)
        self.assertEqual(stacked.lines[10], 1)

    def test_diff_maps_back_through_flip_and_detects_conflicts(self) -> None:
        from tools.gfx_frames import FrameError, FramePatch, diff_frame, render

        tiles = {"bank": self._tiles(4)}
        frame = self._frame((0x0800, 0x00, 2, 0, 0))
        original = render(frame, tiles)
        edited = bytearray(original.colors)
        edited[0] = 15  # leftmost pixel of an H-flipped piece = source x 7
        patch = FramePatch({}, [], {}, {}, {}, {})
        diff_frame(frame, original, bytes(edited), patch)
        self.assertEqual(patch.nibbles["bank"], {(2, 7): (15, "Frame")})
        edited[0] = 14
        with self.assertRaises(FrameError):
            diff_frame(frame, original, bytes(edited), patch)

    def test_paint_outside_pieces_is_counted(self) -> None:
        from tools.gfx_frames import FramePatch, diff_frame, render

        tiles = {"bank": self._tiles(4)}
        frame = self._frame((0x0000, 0x00, 0, 0, 0), (0x0000, 0x00, 1, 8, 8))
        original = render(frame, tiles)  # 16x16 canvas, top-right 8x8 uncovered
        edited = bytearray(original.colors)
        edited[12] = 5
        patch = FramePatch({}, [], {}, {}, {}, {})
        diff_frame(frame, original, bytes(edited), patch)
        self.assertEqual(patch.outside_pixels, {"Frame": 1})
        self.assertEqual(patch.nibbles, {})


if __name__ == "__main__":
    unittest.main()
