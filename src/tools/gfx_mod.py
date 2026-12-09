"""Drop-in sprite, tile and palette replacement layer (gfx mod).

This mirrors the HD PCM workflow for graphics. ``export`` writes editable
PNGs plus ``manifest.json`` into the gitignored ``assets/source/gfx_mod/``.
After the normal resource build has regenerated every original payload,
``apply`` compares each PNG with the extracted original and rewrites only the
generated binaries whose pixels or colors actually changed:

* tile atlases may be indexed PNGs (indices used as-is) or RGB/RGBA PNGs
  (colors matched against the bank's assigned palette line);
* palettes are swatch PNGs, snapped to the 9-bit Mega Drive color space;
* edited compressed streams are re-encoded from scratch and must fit the
  original stream's ROM slot; uncompressed sprite blobs keep their tile count.

Without a manifest, or with untouched PNGs, the build stays byte-identical.
"""

from __future__ import annotations

from dataclasses import dataclass, field
import json
from pathlib import Path
import re
import struct
import zlib

from .command_bitstream import CommandBitstreamError, encode_command_bitstream
from .gfx_frames import (
    CACHED_FRAME_MODULES,
    Frame,
    FrameError,
    FramePatch,
    diff_frame,
    original_bank_tiles,
    parse_cached_frames,
    render,
)
from .resource_pipeline import (
    BULK_GRAPHICS_ATLAS_COLUMNS,
    PALETTE_BANK_END,
    PALETTE_BANK_START,
    PALETTE_FRAGMENTS,
    PALETTE_LINE_SIZE,
    TILE_INDEX_PREVIEW_PALETTE,
    ResourcePipelineError,
    _BulkGraphicsBank,
    _bulk_atlas_rows,
    _bulk_graphics_banks,
    _png_chunk,
    _read_bulk_graphics_atlas,
    _word_to_rgb,
    decode_md_tiles,
    encode_md_tiles,
    write_indexed_png,
)

MANIFEST_FORMAT = "gunstar-gfx-mod-v1"
SOURCE_ROOT = "assets/source/gfx_mod"
SWATCH_SIZE = 8
SWATCH_COLUMNS = 16
# Unused swatch cells beyond a fragment's last color.
_EMPTY_SWATCH_RGB = (255, 0, 255)


class GfxModError(RuntimeError):
    """Raised when a replacement asset cannot be applied safely."""


# ---------------------------------------------------------------------------
# Color helpers
# ---------------------------------------------------------------------------


def rgb_to_md_word(red: int, green: int, blue: int) -> int:
    """Snap 8-bit RGB to the nearest native 0BGR CRAM word.

    The inverse of ``_word_to_rgb`` (levels 0, 34, ..., 238).
    """

    def level(component: int) -> int:
        return min(7, max(0, (component + 17) // 34))

    return (level(blue) << 9) | (level(green) << 5) | (level(red) << 1)


def _distance(left: tuple[int, int, int], right: tuple[int, int, int]) -> int:
    # Weighted RGB distance; good enough for snapping to 16 known colors.
    dr, dg, db = left[0] - right[0], left[1] - right[1], left[2] - right[2]
    return 2 * dr * dr + 4 * dg * dg + 3 * db * db


# ---------------------------------------------------------------------------
# PNG reading (any common non-interlaced format) and RGB writing
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class PngImage:
    width: int
    height: int
    rgba: tuple[tuple[int, int, int, int], ...]
    indices: bytes | None  # set only for palette (color type 3) images


_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}


def _unfilter(raw: bytes, width: int, height: int, bits_per_pixel: int, path: Path) -> list[bytes]:
    stride = (width * bits_per_pixel + 7) // 8
    bpp = max(1, bits_per_pixel // 8)
    if len(raw) != height * (stride + 1):
        raise GfxModError(f"{path}: unexpected decompressed PNG size")
    rows: list[bytes] = []
    previous = bytearray(stride)
    cursor = 0
    for _ in range(height):
        filter_type = raw[cursor]
        line = bytearray(raw[cursor + 1 : cursor + 1 + stride])
        cursor += stride + 1
        for x in range(stride):
            left = line[x - bpp] if x >= bpp else 0
            above = previous[x]
            upper_left = previous[x - bpp] if x >= bpp else 0
            if filter_type == 0:
                continue
            if filter_type == 1:
                line[x] = (line[x] + left) & 0xFF
            elif filter_type == 2:
                line[x] = (line[x] + above) & 0xFF
            elif filter_type == 3:
                line[x] = (line[x] + (left + above) // 2) & 0xFF
            elif filter_type == 4:
                estimate = left + above - upper_left
                pa, pb, pc = abs(estimate - left), abs(estimate - above), abs(estimate - upper_left)
                predictor = left if pa <= pb and pa <= pc else above if pb <= pc else upper_left
                line[x] = (line[x] + predictor) & 0xFF
            else:
                raise GfxModError(f"{path}: unsupported PNG filter {filter_type}")
        rows.append(bytes(line))
        previous = line
    return rows


def _samples(row: bytes, count: int, depth: int) -> list[int]:
    if depth == 8:
        return list(row[:count])
    if depth == 16:
        return [row[i * 2] for i in range(count)]  # keep the high byte
    per_byte = 8 // depth
    mask = (1 << depth) - 1
    values = []
    for index in range(count):
        byte = row[index // per_byte]
        shift = 8 - depth * (index % per_byte + 1)
        values.append((byte >> shift) & mask)
    return values


def read_png(path: Path) -> PngImage:
    """Decode a non-interlaced PNG of any standard color type to RGBA."""

    data = path.read_bytes()
    if not data.startswith(b"\x89PNG\r\n\x1a\n"):
        raise GfxModError(f"{path}: not a PNG file")
    offset = 8
    header: tuple[int, ...] | None = None
    palette = b""
    transparency = b""
    compressed = bytearray()
    while offset + 12 <= len(data):
        size = struct.unpack_from(">I", data, offset)[0]
        kind = data[offset + 4 : offset + 8]
        payload = data[offset + 8 : offset + 8 + size]
        offset += size + 12
        if kind == b"IHDR":
            header = struct.unpack(">IIBBBBB", payload)
        elif kind == b"PLTE":
            palette = payload
        elif kind == b"tRNS":
            transparency = payload
        elif kind == b"IDAT":
            compressed.extend(payload)
        elif kind == b"IEND":
            break
    if header is None:
        raise GfxModError(f"{path}: missing PNG header")
    width, height, depth, color_type, _, _, interlace = header
    if interlace:
        raise GfxModError(f"{path}: interlaced PNGs are not supported; re-save without interlacing")
    if color_type not in _CHANNELS:
        raise GfxModError(f"{path}: unsupported PNG color type {color_type}")
    channels = _CHANNELS[color_type]
    rows = _unfilter(zlib.decompress(bytes(compressed)), width, height, channels * depth, path)
    pixels: list[tuple[int, int, int, int]] = []
    indices = bytearray() if color_type == 3 else None
    scale = 255 // ((1 << depth) - 1) if depth < 8 else 1
    for row in rows:
        values = _samples(row, width * channels, depth)
        for x in range(width):
            sample = values[x * channels : (x + 1) * channels]
            if color_type == 3:
                index = sample[0]
                indices.append(index)
                if index * 3 + 3 > len(palette):
                    raise GfxModError(f"{path}: pixel uses palette entry {index} beyond PLTE")
                alpha = transparency[index] if index < len(transparency) else 255
                pixels.append((*palette[index * 3 : index * 3 + 3], alpha))
            elif color_type == 0:
                gray = sample[0] * scale
                pixels.append((gray, gray, gray, 255))
            elif color_type == 4:
                pixels.append((sample[0], sample[0], sample[0], sample[1]))
            elif color_type == 2:
                pixels.append((sample[0], sample[1], sample[2], 255))
            else:
                pixels.append((sample[0], sample[1], sample[2], sample[3]))
    return PngImage(width, height, tuple(pixels), bytes(indices) if indices is not None else None)


def write_rgb_png(path: Path, width: int, height: int, rgb: bytes) -> None:
    if len(rgb) != width * height * 3:
        raise GfxModError("RGB PNG pixel count does not match dimensions")
    stride = width * 3
    rows = b"".join(b"\0" + rgb[y * stride : (y + 1) * stride] for y in range(height))
    png = b"\x89PNG\r\n\x1a\n"
    png += _png_chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
    png += _png_chunk(b"IDAT", zlib.compress(rows, level=9))
    png += _png_chunk(b"IEND", b"")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


# ---------------------------------------------------------------------------
# Palettes
# ---------------------------------------------------------------------------


def _load_words(path: Path, key_lines: bool) -> list[int]:
    document = json.loads(path.read_text(encoding="utf-8"))
    if key_lines:
        return [int(value, 0) for line in document["lines"] for value in line["colors"]]
    return [int(value, 0) for value in document["colors"]]


def main_palette_words(root: Path) -> list[int]:
    return _load_words(root / "assets/source/palettes/main_palette_bank.json", True)


def fragment_palette_words(root: Path, name: str) -> list[int]:
    return _load_words(root / f"assets/source/palettes/standalone/{name}.json", False)


def write_palette_swatches(path: Path, words: list[int]) -> None:
    rows = (len(words) + SWATCH_COLUMNS - 1) // SWATCH_COLUMNS
    width, height = SWATCH_COLUMNS * SWATCH_SIZE, rows * SWATCH_SIZE
    rgb = bytearray(width * height * 3)
    for y in range(height):
        for x in range(width):
            index = (y // SWATCH_SIZE) * SWATCH_COLUMNS + x // SWATCH_SIZE
            color = _word_to_rgb(words[index]) if index < len(words) else _EMPTY_SWATCH_RGB
            rgb[(y * width + x) * 3 : (y * width + x) * 3 + 3] = bytes(color)
    write_rgb_png(path, width, height, bytes(rgb))


def read_palette_swatches(path: Path, count: int) -> list[int]:
    image = read_png(path)
    rows = (count + SWATCH_COLUMNS - 1) // SWATCH_COLUMNS
    expected = (SWATCH_COLUMNS * SWATCH_SIZE, rows * SWATCH_SIZE)
    if (image.width, image.height) != expected:
        raise GfxModError(f"{path}: expected {expected[0]}x{expected[1]}, got {image.width}x{image.height}")
    words = []
    for index in range(count):
        x = (index % SWATCH_COLUMNS) * SWATCH_SIZE + SWATCH_SIZE // 2
        y = (index // SWATCH_COLUMNS) * SWATCH_SIZE + SWATCH_SIZE // 2
        red, green, blue, _ = image.rgba[y * image.width + x]
        words.append(rgb_to_md_word(red, green, blue))
    return words


# ---------------------------------------------------------------------------
# Manifest
# ---------------------------------------------------------------------------


@dataclass
class ApplyReport:
    changed_streams: list[str] = field(default_factory=list)
    changed_palettes: list[str] = field(default_factory=list)
    changed_frames: list[str] = field(default_factory=list)
    snapped_pixels: dict[str, int] = field(default_factory=dict)
    slack: dict[str, tuple[int, int]] = field(default_factory=dict)  # stream -> (used, slot)
    warnings: list[str] = field(default_factory=list)

    def lines(self) -> list[str]:
        out = []
        for name in self.changed_palettes:
            out.append(f"palette  {name}")
        if self.changed_frames:
            shown = ", ".join(self.changed_frames[:4])
            more = f" (+{len(self.changed_frames) - 4} more)" if len(self.changed_frames) > 4 else ""
            out.append(f"frames   {len(self.changed_frames)} edited: {shown}{more}")
        for name in self.changed_streams:
            used = self.slack.get(name)
            suffix = f"  ({used[0]}/{used[1]} bytes)" if used else ""
            out.append(f"graphics {name}{suffix}")
        for name, count in self.snapped_pixels.items():
            out.append(f"warning  {name}: {count} pixel(s) snapped to the nearest palette color")
        out.extend(f"warning  {line}" for line in self.warnings)
        return out


def _bank_png(bank: _BulkGraphicsBank) -> str:
    return f"graphics/{bank.name}.png"


def _default_manifest(root: Path) -> dict[str, object]:
    banks = _bulk_graphics_banks(root)
    return {
        "format": MANIFEST_FORMAT,
        "help": (
            "Edit any PNG listed here and re-run build.py build. Set a graphics "
            "entry's palette to \"main:<line 0-32>\" or \"fragment:<name>:<first color>\" "
            "and re-run export --overwrite <bank> to see real colors. Indexed PNGs keep "
            "their indices; RGB PNGs are matched to that palette. Delete a PNG to "
            "restore the original."
        ),
        "palettes": [
            {"name": "main_palette_bank", "png": "palettes/main_palette_bank.png"},
            *(
                {"name": name, "png": f"palettes/standalone/{name}.png"}
                for name, _, _ in PALETTE_FRAGMENTS
            ),
        ],
        "graphics": [
            {
                "bank": bank.name,
                "kind": bank.kind,
                "png": _bank_png(bank),
                "palette": None,
            }
            for bank in banks
        ],
        "frame_sets": _default_frame_sets(),
    }


def _default_frame_sets() -> list[dict[str, object]]:
    return [
        {
            "module": Path(module).stem,
            "dir": f"frames/{Path(module).stem}",
            # Preview/matching palette per CRAM line 0..3 used by the pieces.
            "palettes": [None, None, None, None],
        }
        for module in CACHED_FRAME_MODULES
    ]


def load_manifest(root: Path) -> dict[str, object] | None:
    path = root / SOURCE_ROOT / "manifest.json"
    if not path.is_file():
        return None
    document = json.loads(path.read_text(encoding="utf-8"))
    if document.get("format") != MANIFEST_FORMAT:
        raise GfxModError(f"{path}: expected format {MANIFEST_FORMAT!r}")
    return document


_PALETTE_SPEC = re.compile(r"\A(?:main:(\d+)|fragment:([a-z0-9_]+):(\d+))\Z")


def resolve_palette(root: Path, spec: object) -> list[int]:
    """Return the 16 colors a graphics entry is previewed and matched with."""

    if spec is None:
        return list(TILE_INDEX_PREVIEW_PALETTE)
    match = _PALETTE_SPEC.match(str(spec))
    if match is None:
        raise GfxModError(f"invalid palette {spec!r}; use main:<line> or fragment:<name>:<first>")
    if match.group(1) is not None:
        line = int(match.group(1))
        words = main_palette_words(root)
        if not 0 <= line < len(words) // 16:
            raise GfxModError(f"palette main:{line} is outside lines 0..{len(words) // 16 - 1}")
        return words[line * 16 : line * 16 + 16]
    name, first = match.group(2), int(match.group(3))
    if name not in {item[0] for item in PALETTE_FRAGMENTS}:
        raise GfxModError(f"unknown palette fragment {name!r}")
    words = fragment_palette_words(root, name)[first : first + 16]
    if len(words) < 16:
        words += [0] * (16 - len(words))
    return words


def _bank_tile_count(root: Path, bank: _BulkGraphicsBank) -> int:
    document = json.loads((root / bank.source_root / "bank.json").read_text(encoding="utf-8"))
    return sum(int(item["tile_count"]) for item in document["streams"])


# ---------------------------------------------------------------------------
# Export
# ---------------------------------------------------------------------------


def export(root: Path, *, banks: tuple[str, ...] = (), overwrite: bool = False) -> list[Path]:
    """Create the manifest (if absent) and write editable PNGs.

    Existing PNGs are kept unless ``overwrite`` is set, so re-running export
    never discards edits by accident.
    """

    source = root / SOURCE_ROOT
    manifest_path = source / "manifest.json"
    manifest = load_manifest(root)
    if manifest is None:
        manifest = _default_manifest(root)
        source.mkdir(parents=True, exist_ok=True)
        manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    elif "frame_sets" not in manifest:
        # Manifests from before frame support gain the new section in place.
        manifest["frame_sets"] = _default_frame_sets()
        manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    written: list[Path] = []
    known = {bank.name: bank for bank in _bulk_graphics_banks(root)}
    wanted = set(banks)
    frame_modules = {str(item["module"]) for item in manifest["frame_sets"]}
    unknown = (
        wanted - known.keys() - {item["name"] for item in manifest["palettes"]} - frame_modules
    )
    if unknown:
        raise GfxModError(f"unknown bank, palette or frame set name(s): {', '.join(sorted(unknown))}")
    written.extend(_export_frames(root, manifest, wanted, overwrite))

    for item in manifest["palettes"]:
        if wanted and item["name"] not in wanted:
            continue
        path = source / item["png"]
        if path.exists() and not overwrite:
            continue
        words = (
            main_palette_words(root)
            if item["name"] == "main_palette_bank"
            else fragment_palette_words(root, item["name"])
        )
        write_palette_swatches(path, words)
        written.append(path)

    for item in manifest["graphics"]:
        if wanted and item["bank"] not in wanted:
            continue
        bank = known.get(item["bank"])
        if bank is None:
            raise GfxModError(f"manifest names unknown graphics bank {item['bank']!r}")
        path = source / item["png"]
        if path.exists() and not overwrite:
            continue
        tile_count = _bank_tile_count(root, bank)
        packed = _read_bulk_graphics_atlas(root, bank, tile_count=tile_count)
        rows = _bulk_atlas_rows(tile_count)
        padded = packed + bytes((BULK_GRAPHICS_ATLAS_COLUMNS * rows - tile_count) * 32)
        write_indexed_png(
            path,
            BULK_GRAPHICS_ATLAS_COLUMNS * 8,
            rows * 8,
            decode_md_tiles(padded, BULK_GRAPHICS_ATLAS_COLUMNS, rows),
            resolve_palette(root, item.get("palette")),
        )
        written.append(path)
    return written


# ---------------------------------------------------------------------------
# Animation frames
# ---------------------------------------------------------------------------


def write_frame_png(path: Path, width: int, height: int, pixels: bytes, lines: list[list[int]]) -> None:
    """Write a 64-entry indexed PNG (index = line * 16 + color).

    Color 0 of every line is marked transparent through tRNS so editors show
    the sprite on a clear background.
    """

    palette = b"".join(bytes(_word_to_rgb(word)) for line in lines for word in line)
    transparency = bytes(0 if index % 16 == 0 else 255 for index in range(64))
    rows = b"".join(b"\0" + pixels[y * width : (y + 1) * width] for y in range(height))
    png = b"\x89PNG\r\n\x1a\n"
    png += _png_chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 3, 0, 0, 0))
    png += _png_chunk(b"PLTE", palette)
    png += _png_chunk(b"tRNS", transparency)
    png += _png_chunk(b"IDAT", zlib.compress(rows, level=9))
    png += _png_chunk(b"IEND", b"")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


def _frame_set_palettes(root: Path, frame_set: dict[str, object]) -> list[list[int]]:
    specs = frame_set.get("palettes") or [None] * 4
    if not isinstance(specs, list) or len(specs) != 4:
        raise GfxModError(f"frame set {frame_set.get('module')}: palettes needs 4 entries (CRAM lines 0..3)")
    return [resolve_palette(root, spec) for spec in specs]


def _frame_path(root: Path, frame_set: dict[str, object], frame: Frame) -> Path:
    return root / SOURCE_ROOT / str(frame_set["dir"]) / f"{frame.name}.png"


def _frame_sets(manifest: dict[str, object]) -> dict[str, dict[str, object]]:
    return {str(item["module"]): item for item in manifest.get("frame_sets", [])}


def _export_frames(
    root: Path, manifest: dict[str, object], wanted: set[str], overwrite: bool
) -> list[Path]:
    sets = _frame_sets(manifest)
    if not sets or (wanted and not wanted & sets.keys()):
        return []
    frames = parse_cached_frames(root)
    tiles = original_bank_tiles(root, frames)
    written: list[Path] = []
    indexes: dict[str, dict[str, object]] = {}
    for frame in frames:
        frame_set = sets.get(frame.module)
        if frame_set is None or (wanted and frame.module not in wanted):
            continue
        path = _frame_path(root, frame_set, frame)
        image = render(frame, tiles)
        indexes.setdefault(frame.module, {})[frame.name] = {
            "png": path.name,
            "aliases": list(frame.aliases),
            "origin": list(image.origin),
            "pieces": [
                {
                    "blob": piece.blob_label,
                    "size": [piece.width_tiles, piece.height_tiles],
                    "offset": [piece.dx, piece.dy],
                    "line": piece.line,
                    "hflip": bool(piece.attributes & 0x0800),
                    "vflip": bool(piece.attributes & 0x1000),
                }
                for piece in frame.pieces
            ],
        }
        if path.exists() and not overwrite:
            continue
        pixels = bytes(
            (line * 16 + color) if color else 0
            for color, line in zip(image.colors, image.lines)
        )
        write_frame_png(path, image.width, image.height, pixels, _frame_set_palettes(root, frame_set))
        written.append(path)
    for module, entries in indexes.items():
        index_path = root / SOURCE_ROOT / str(sets[module]["dir"]) / "index.json"
        index_path.write_text(
            json.dumps({"format": "gunstar-cached-frames-v1", "frames": entries}, indent=1) + "\n",
            encoding="utf-8",
        )
    return written


def _frame_colors(
    image: PngImage,
    original,
    frame: Frame,
    palettes: list[list[int]],
    report: ApplyReport,
) -> bytes:
    """Convert an edited frame PNG to color nibbles 0..15 per pixel."""

    colors = bytearray(len(image.rgba))
    snapped = off_line = 0
    snapped_palettes = [[_word_to_rgb(rgb_to_md_word(*_word_to_rgb(w))) for w in line] for line in palettes]
    for position, (red, green, blue, alpha) in enumerate(image.rgba):
        cover = original.owner[position] if original.colors[position] else original.top[position]
        line = frame.pieces[cover].line if cover >= 0 else 0
        if image.indices is not None:
            value = image.indices[position]
            if value > 63:
                raise GfxModError(f"{frame.name}: palette index {value} is above 63")
            color = value & 15
            if color and cover >= 0 and value >> 4 != line:
                off_line += 1
            colors[position] = color
            continue
        if alpha < 128:
            continue
        snapped_rgb = _word_to_rgb(rgb_to_md_word(red, green, blue))
        options = snapped_palettes[line]
        # Unchanged pixels (including a flattened background in color 0)
        # keep their original index.
        if options[original.colors[position]] == snapped_rgb:
            colors[position] = original.colors[position]
            continue
        exact = [index for index in range(1, 16) if options[index] == snapped_rgb]
        if exact:
            colors[position] = exact[0]
            continue
        if options[0] == snapped_rgb:
            continue  # the line's backdrop color: transparent
        if cover < 0:
            colors[position] = 1  # reported as painted outside every piece
            continue
        nearest = min(
            range(1, 16),
            key=lambda index: _distance(_word_to_rgb(palettes[line][index]), (red, green, blue)),
        )
        colors[position] = nearest
        snapped += 1
    if snapped:
        report.snapped_pixels[frame.name] = snapped
    if off_line:
        report.warnings.append(
            f"{frame.name}: {off_line} pixel(s) use another CRAM line's index; only the color number was kept"
        )
    return bytes(colors)


def collect_frame_patch(
    root: Path, manifest: dict[str, object], report: ApplyReport
) -> tuple[FramePatch, list[tuple[Frame, bytes]]]:
    patch = FramePatch({}, [], {}, {}, {}, {})
    edited: list[tuple[Frame, bytes]] = []
    sets = _frame_sets(manifest)
    if not sets:
        return patch, edited
    frames = parse_cached_frames(root)
    tiles = original_bank_tiles(root, frames)
    for frame in frames:
        frame_set = sets.get(frame.module)
        if frame_set is None:
            continue
        path = _frame_path(root, frame_set, frame)
        if not path.is_file():
            continue
        original = render(frame, tiles)
        image = read_png(path)
        if (image.width, image.height) != (original.width, original.height):
            raise GfxModError(
                f"{path}: expected {original.width}x{original.height}; frame canvases "
                "follow the piece layout and cannot be resized"
            )
        colors = _frame_colors(image, original, frame, _frame_set_palettes(root, frame_set), report)
        if colors == bytes(original.colors):
            continue
        diff_frame(frame, original, colors, patch)
        edited.append((frame, colors))
    for name, count in patch.outside_pixels.items():
        report.warnings.append(f"{name}: {count} painted pixel(s) lie outside every piece and were ignored")
    report.changed_frames.extend(patch.changed_frames)
    return patch, edited


def _check_hidden_pixels(
    edited: list[tuple[Frame, bytes]], tiles: dict[str, bytes], report: ApplyReport
) -> None:
    for frame, colors in edited:
        result = render(frame, tiles)
        mismatched = sum(
            1
            for position, (want, got) in enumerate(zip(colors, result.colors))
            if want != got and result.top[position] >= 0
        )
        if mismatched:
            report.warnings.append(
                f"{frame.name}: {mismatched} pixel(s) still differ in game, usually because erasing "
                "a pixel reveals an overlapping lower piece or a shared blob was edited elsewhere"
            )


# ---------------------------------------------------------------------------
# Apply
# ---------------------------------------------------------------------------


def image_to_indices(
    image: PngImage,
    palette: list[int],
    original: bytes,
) -> tuple[bytes, int]:
    """Map PNG pixels to 4bpp indices; return (indices, snapped pixel count).

    Indexed PNGs keep their indices. RGB pixels keep the original index when
    they still show its color (so duplicate palette entries survive), else use
    the first exact match, else the nearest color. Transparent pixels are 0.
    """

    if image.indices is not None:
        if any(value > 15 for value in image.indices):
            raise GfxModError("indexed PNG uses palette entries above 15")
        return image.indices, 0
    colors = [_word_to_rgb(word) for word in palette]
    snapped_colors = [_word_to_rgb(rgb_to_md_word(*color)) for color in colors]
    lookup: dict[tuple[int, int, int], int] = {}
    # New opaque pixels prefer entries 1..15; color 0 (transparent) last.
    for index in (*range(1, 16), 0):
        lookup.setdefault(snapped_colors[index], index)
    output = bytearray(len(image.rgba))
    snapped = 0
    for position, (red, green, blue, alpha) in enumerate(image.rgba):
        if alpha < 128:
            output[position] = 0
            continue
        color = _word_to_rgb(rgb_to_md_word(red, green, blue))
        if snapped_colors[original[position]] == color:
            output[position] = original[position]
            continue
        index = lookup.get(color)
        if index is None:
            index = min(range(16), key=lambda item: _distance(colors[item], (red, green, blue)))
            snapped += 1
        output[position] = index
    return bytes(output), snapped


def _label_is_referenced(root: Path, bank: _BulkGraphicsBank, segment_name: str) -> bool:
    module = root / bank.module_source
    text = module.read_text(encoding="utf-8")
    match = re.search(
        r"@region graphics " + re.escape(segment_name) + r"\b.*?\n(?:;.*\n)*\s*(\w+):",
        text,
    )
    if match is None:
        return False
    label = re.compile(r"\b" + re.escape(match.group(1)) + r"\b")
    for path in (*(root / "asm").rglob("*.s"), *(root / "asm").rglob("*.asm")):
        if path != module and label.search(path.read_text(encoding="utf-8")):
            return True
    return False


def _edited_bank_tiles(
    root: Path,
    bank: _BulkGraphicsBank,
    item: dict[str, object] | None,
    report: ApplyReport,
) -> tuple[bytes, bytes]:
    """Return (original, atlas-edited) packed tiles for one bank."""

    tile_count = _bank_tile_count(root, bank)
    original_packed = _read_bulk_graphics_atlas(root, bank, tile_count=tile_count)
    path = root / SOURCE_ROOT / str(item["png"]) if item is not None else None
    if path is None or not path.is_file():
        return original_packed, original_packed
    rows = _bulk_atlas_rows(tile_count)
    expected = (BULK_GRAPHICS_ATLAS_COLUMNS * 8, rows * 8)
    image = read_png(path)
    if (image.width, image.height) != expected:
        raise GfxModError(
            f"{path}: expected {expected[0]}x{expected[1]} ({tile_count} tiles); "
            f"got {image.width}x{image.height}. Tile counts cannot change in gfx_mod v1."
        )
    padded = original_packed + bytes((BULK_GRAPHICS_ATLAS_COLUMNS * rows - tile_count) * 32)
    original_indices = decode_md_tiles(padded, BULK_GRAPHICS_ATLAS_COLUMNS, rows)
    indices, snapped = image_to_indices(
        image, resolve_palette(root, item.get("palette")), original_indices
    )
    if snapped:
        report.snapped_pixels[bank.name] = snapped
    edited = encode_md_tiles(indices, BULK_GRAPHICS_ATLAS_COLUMNS, rows)
    if any(edited[tile_count * 32 :]):
        raise GfxModError(f"{path}: cells after tile {tile_count - 1} must stay empty (index 0)")
    return original_packed, edited[: tile_count * 32]


def _apply_nibbles(
    bank: str,
    original: bytes,
    edited: bytes,
    nibbles: dict[tuple[int, int], tuple[int, str]],
) -> bytes:
    """Overlay frame-derived nibble edits onto (possibly atlas-edited) tiles."""

    output = bytearray(edited)
    for (tile, nibble), (value, frame) in sorted(nibbles.items()):
        offset = tile * 32 + nibble // 2
        shift = 4 if nibble % 2 == 0 else 0
        before = (original[offset] >> shift) & 0xF
        current = (output[offset] >> shift) & 0xF
        if current != before and current != value:
            raise GfxModError(
                f"{bank}: tile {tile} pixel {nibble} is edited both in the atlas PNG "
                f"({current}) and in frame {frame} ({value})"
            )
        output[offset] = (output[offset] & ~(0xF << shift) & 0xFF) | (value << shift)
    return bytes(output)


def _write_bank(
    root: Path,
    bank: _BulkGraphicsBank,
    original_packed: bytes,
    edited: bytes,
    report: ApplyReport,
) -> None:
    if edited == original_packed:
        return
    document = json.loads((root / bank.source_root / "bank.json").read_text(encoding="utf-8"))
    streams = document["streams"]
    generated = root / bank.generated_root
    if bank.kind == "length_prefixed_sprite_tiles":
        blob = bytearray((generated / "bank.bin").read_bytes())
        cursor = 0
        for segment, stream in zip(bank.segments, streams, strict=True):
            offset, count = int(stream["atlas_tile_offset"]), int(stream["tile_count"])
            before = original_packed[offset * 32 : (offset + count) * 32]
            after = edited[offset * 32 : (offset + count) * 32]
            if before != after:
                blob[cursor + 2 : cursor + 2 + count * 32] = after
                report.changed_streams.append(f"{bank.name}/{segment.name}")
            cursor += segment.size
        (generated / "bank.bin").write_bytes(bytes(blob))
        return

    for segment, stream in zip(bank.segments, streams, strict=True):
        offset, count = int(stream["atlas_tile_offset"]), int(stream["tile_count"])
        after = edited[offset * 32 : (offset + count) * 32]
        if after == original_packed[offset * 32 : (offset + count) * 32]:
            continue
        name = f"{bank.name}/{segment.name}"
        try:
            encoded = encode_command_bitstream(after)
        except CommandBitstreamError as error:
            raise GfxModError(f"{name}: {error}") from error
        if len(encoded) > segment.size:
            raise GfxModError(
                f"{name}: edited tiles compress to {len(encoded)} bytes but the ROM slot "
                f"holds {segment.size}; simplify the art by {len(encoded) - segment.size} "
                "byte(s) (flat areas and repeated rows compress best)"
            )
        if len(encoded) < segment.size and not _label_is_referenced(root, bank, segment.name):
            raise GfxModError(
                f"{name}: stream is not reached through a label, so it must re-encode to "
                f"exactly {segment.size} bytes (got {len(encoded)})"
            )
        report.slack[name] = (len(encoded), segment.size)
        (generated / f"{segment.name}.bin").write_bytes(
            encoded + bytes(segment.size - len(encoded))
        )
        report.changed_streams.append(name)


def _apply_palette(root: Path, item: dict[str, object], report: ApplyReport) -> None:
    path = root / SOURCE_ROOT / str(item["png"])
    if not path.is_file():
        return
    name = str(item["name"])
    if name == "main_palette_bank":
        original = main_palette_words(root)
        target = root / "assets/generated/palettes/main_palette_bank.bin"
        if len(original) * 2 != PALETTE_BANK_END - PALETTE_BANK_START or PALETTE_LINE_SIZE != 32:
            raise GfxModError("main palette bank layout changed")
    else:
        original = fragment_palette_words(root, name)
        target = root / f"assets/generated/palettes/{name}.bin"
    swatches = read_palette_swatches(path, len(original))
    # Some fragments hold raw words outside native 0BGR (odd bits, counters);
    # keep any entry whose swatch still shows the original color untouched.
    words = [
        old if rgb_to_md_word(*_word_to_rgb(old)) == new else new
        for old, new in zip(original, swatches, strict=True)
    ]
    if words == original:
        return
    target.write_bytes(struct.pack(f">{len(words)}H", *words))
    report.changed_palettes.append(name)


def apply(root: Path) -> ApplyReport | None:
    """Overlay edited PNGs onto the freshly built generated payloads."""

    manifest = load_manifest(root)
    if manifest is None:
        return None
    report = ApplyReport()
    for item in manifest.get("palettes", []):
        _apply_palette(root, item, report)
    try:
        patch, edited_frames = collect_frame_patch(root, manifest, report)
    except FrameError as error:
        raise GfxModError(str(error)) from error
    banks = {bank.name: bank for bank in _bulk_graphics_banks(root)}
    items: dict[str, dict[str, object] | None] = {}
    for item in manifest.get("graphics", []):
        name = str(item.get("bank"))
        if name not in banks:
            raise GfxModError(f"manifest names unknown graphics bank {name!r}")
        items[name] = item
    for name in patch.nibbles:
        items.setdefault(name, None)
    final_tiles: dict[str, bytes] = {}
    for name, item in items.items():
        bank = banks[name]
        try:
            original, edited = _edited_bank_tiles(root, bank, item, report)
            if name in patch.nibbles:
                edited = _apply_nibbles(name, original, edited, patch.nibbles[name])
            _write_bank(root, bank, original, edited, report)
        except ResourcePipelineError as error:
            raise GfxModError(str(error)) from error
        final_tiles[name] = edited
    if edited_frames:
        _check_hidden_pixels(edited_frames, final_tiles, report)
    return report
