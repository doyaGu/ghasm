"""Assembled cached-sprite animation frames for the gfx_mod layer.

Cached sprite frames (players, melee actors, Smash Daisaku and scene actors)
are lists of ``CachedSpritePiece`` records. Each piece names an uncompressed
length-prefixed tile blob plus its SAT size, flips, palette line and signed
offset. This module parses those records straight from the GNU ``.s`` data
modules, renders each frame as the VDP would with an unflipped record, and
maps edited frame pixels back to the exact tile nibbles they came from.

Only pixels that differ from the original render are written back, so frames
that share blobs never overwrite each other unless they disagree on the same
pixel, which is reported as a conflict.
"""

from __future__ import annotations

from dataclasses import dataclass
import json
from pathlib import Path
import re

from .resource_pipeline import _BulkGraphicsBank, _bulk_graphics_banks, _read_bulk_graphics_atlas

CACHED_FRAME_MODULES = (
    "asm/data/sprites/shared_cached_sprite_animation_bank.s",
    "asm/data/sprites/final_stage_smash_daisaku_cached_animation_bank.s",
    "asm/data/sprites/shared_word_timed_sprite_mapping_bank.s",
)

_LABEL = re.compile(r"^\s*([A-Za-z_][\w.]*):\s*$")
_PIECE = re.compile(r"^\s*CachedSpritePiece\s+(.+?)\s*$")
_REGION_LABEL = re.compile(r"@region graphics (\S+) .*?\n(?:;.*\n)*\s*(\w+):")

ATTR_FINAL = 0x8000
ATTR_VFLIP = 0x1000
ATTR_HFLIP = 0x0800


class FrameError(RuntimeError):
    """Raised when frame records or edited frame PNGs cannot be mapped."""


@dataclass(frozen=True)
class BlobRef:
    bank: str
    tile_offset: int  # first tile of the blob within the bank atlas
    tile_count: int


@dataclass(frozen=True)
class Piece:
    attributes: int
    size: int
    blob_label: str
    blob: BlobRef
    dy: int
    dx: int

    @property
    def width_tiles(self) -> int:
        return ((self.size >> 2) & 3) + 1

    @property
    def height_tiles(self) -> int:
        return (self.size & 3) + 1

    @property
    def line(self) -> int:
        return (self.attributes >> 13) & 3


@dataclass(frozen=True)
class Frame:
    module: str  # module stem
    name: str
    aliases: tuple[str, ...]
    pieces: tuple[Piece, ...]

    def bounds(self) -> tuple[int, int, int, int]:
        left = min(piece.dx for piece in self.pieces)
        top = min(piece.dy for piece in self.pieces)
        right = max(piece.dx + piece.width_tiles * 8 for piece in self.pieces)
        bottom = max(piece.dy + piece.height_tiles * 8 for piece in self.pieces)
        return left, top, right, bottom

    @property
    def png(self) -> str:
        return f"frames/{self.module}/{self.name}.png"


def _int(text: str, context: str) -> int:
    try:
        return int(text, 0)
    except ValueError as error:
        raise FrameError(f"{context}: expected a numeric literal, got {text!r}") from error


def sprite_blob_index(root: Path) -> dict[str, BlobRef]:
    """Map each length-prefixed sprite blob label to its bank atlas tiles."""

    index: dict[str, BlobRef] = {}
    for bank in _bulk_graphics_banks(root):
        if bank.kind != "length_prefixed_sprite_tiles":
            continue
        text = (root / bank.module_source).read_text(encoding="utf-8")
        labels = dict(_REGION_LABEL.findall(text))
        document = json.loads((root / bank.source_root / "bank.json").read_text(encoding="utf-8"))
        for stream in document["streams"]:
            label = labels.get(stream["name"])
            if label is None:
                raise FrameError(f"{bank.module_source}: no label for region {stream['name']}")
            index[label] = BlobRef(bank.name, int(stream["atlas_tile_offset"]), int(stream["tile_count"]))
    return index


def parse_cached_frames(root: Path) -> tuple[Frame, ...]:
    blobs = sprite_blob_index(root)
    frames: list[Frame] = []
    for module_source in CACHED_FRAME_MODULES:
        path = root / module_source
        stem = Path(module_source).stem
        pieces: list[Piece] = []
        starts: dict[int, list[str]] = {}
        pending: list[str] = []
        for number, raw in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            line = raw.split("/*")[0]
            match = _LABEL.match(line)
            if match:
                pending.append(match.group(1))
                continue
            match = _PIECE.match(line)
            if match is None:
                if line.strip():
                    pending = []
                continue
            context = f"{module_source}:{number}"
            args = [item.strip() for item in match.group(1).split(",")]
            if len(args) != 5:
                raise FrameError(f"{context}: CachedSpritePiece needs 5 arguments")
            blob = blobs.get(args[2])
            if blob is None:
                raise FrameError(f"{context}: {args[2]} is not a known sprite tile blob")
            piece = Piece(
                attributes=_int(args[0], context),
                size=_int(args[1], context),
                blob_label=args[2],
                blob=blob,
                dy=_int(args[3], context),
                dx=_int(args[4], context),
            )
            if piece.width_tiles * piece.height_tiles > blob.tile_count:
                raise FrameError(f"{context}: piece needs more tiles than {args[2]} holds")
            if pending:
                starts.setdefault(len(pieces), []).extend(pending)
                pending = []
            pieces.append(piece)
        for start, labels in sorted(starts.items()):
            end = start
            while not pieces[end].attributes & ATTR_FINAL:
                end += 1
                if end >= len(pieces):
                    raise FrameError(f"{module_source}: frame {labels[0]} has no final piece")
            frames.append(Frame(stem, labels[0], tuple(labels[1:]), tuple(pieces[start : end + 1])))
    return tuple(frames)


def _piece_source(piece: Piece, x: int, y: int) -> tuple[int, int]:
    """Return (bank tile index, nibble index) for piece-local pixel (x, y)."""

    width, height = piece.width_tiles * 8, piece.height_tiles * 8
    if piece.attributes & ATTR_HFLIP:
        x = width - 1 - x
    if piece.attributes & ATTR_VFLIP:
        y = height - 1 - y
    tile = (x // 8) * piece.height_tiles + (y // 8)  # VDP sprites are column-major
    return piece.blob.tile_offset + tile, (y % 8) * 8 + (x % 8)


def _nibble(packed: bytes, tile: int, nibble: int) -> int:
    value = packed[tile * 32 + nibble // 2]
    return value >> 4 if nibble % 2 == 0 else value & 0x0F


@dataclass
class Render:
    width: int
    height: int
    origin: tuple[int, int]  # canvas position of the record's (0, 0)
    colors: bytearray  # 0..15 per pixel (0 = transparent)
    lines: bytearray  # CRAM line of the owning piece (0 if uncovered)
    owner: list[int]  # owning piece index, -1 if uncovered
    top: list[int]  # topmost covering piece index, -1 if uncovered


def render(frame: Frame, tiles: dict[str, bytes]) -> Render:
    left, top, right, bottom = frame.bounds()
    width, height = right - left, bottom - top
    out = Render(
        width, height, (-left, -top), bytearray(width * height), bytearray(width * height),
        [-1] * (width * height), [-1] * (width * height),
    )
    # Earlier SAT entries draw on top, so paint the last piece first.
    for index in range(len(frame.pieces) - 1, -1, -1):
        piece = frame.pieces[index]
        packed = tiles[piece.blob.bank]
        for y in range(piece.height_tiles * 8):
            row = (piece.dy - top + y) * width + piece.dx - left
            for x in range(piece.width_tiles * 8):
                position = row + x
                out.top[position] = index
                tile, nibble = _piece_source(piece, x, y)
                color = _nibble(packed, tile, nibble)
                if color:
                    out.colors[position] = color
                    out.lines[position] = piece.line
                    out.owner[position] = index
    return out


def original_bank_tiles(root: Path, frames: tuple[Frame, ...]) -> dict[str, bytes]:
    banks: dict[str, _BulkGraphicsBank] = {bank.name: bank for bank in _bulk_graphics_banks(root)}
    needed = {piece.blob.bank for frame in frames for piece in frame.pieces}
    result = {}
    for name in needed:
        bank = banks[name]
        document = json.loads((root / bank.source_root / "bank.json").read_text(encoding="utf-8"))
        count = sum(int(item["tile_count"]) for item in document["streams"])
        result[name] = _read_bulk_graphics_atlas(root, bank, tile_count=count)
    return result


@dataclass
class FramePatch:
    """Changed tile nibbles gathered from edited frames, per bank."""

    nibbles: dict[str, dict[tuple[int, int], tuple[int, str]]]
    changed_frames: list[str]
    outside_pixels: dict[str, int]
    off_line_pixels: dict[str, int]
    snapped_pixels: dict[str, int]
    hidden_pixels: dict[str, int]


def diff_frame(
    frame: Frame,
    original: Render,
    edited_colors: bytes,
    patch: FramePatch,
) -> None:
    """Record nibble changes implied by ``edited_colors`` (0..15 per pixel)."""

    changed = False
    for position, new in enumerate(edited_colors):
        old = original.colors[position]
        if new == old:
            continue
        cover = original.top[position]
        if cover < 0:
            if new:
                patch.outside_pixels[frame.name] = patch.outside_pixels.get(frame.name, 0) + 1
            continue
        target = original.owner[position] if old else cover
        piece = frame.pieces[target]
        x = position % original.width - original.origin[0] - piece.dx
        y = position // original.width - original.origin[1] - piece.dy
        key = _piece_source(piece, x, y)
        bank = patch.nibbles.setdefault(piece.blob.bank, {})
        previous = bank.get(key)
        if previous is not None and previous[0] != new:
            raise FrameError(
                f"frames {previous[1]} and {frame.name} paint the same pixel of "
                f"{piece.blob_label} differently ({previous[0]} vs {new})"
            )
        bank[key] = (new, frame.name)
        changed = True
    if changed:
        patch.changed_frames.append(frame.name)
