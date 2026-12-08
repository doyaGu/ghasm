"""Local asset import and ROM-independent build auditing."""

from __future__ import annotations

from dataclasses import dataclass, replace
import hashlib
from pathlib import Path, PurePosixPath
import re
from typing import Iterable

from .manifest import Segment
from .rom import RomConfig


LOCAL_SEGMENT_ROOT = PurePosixPath("assets/extracted/segments")
# A single-line C comment must close on that line; multiline annotations use
# their leading '*'. Keep three capture groups for path/start/end consumers.
_ASSET_COMMENT_PREFIX = r"(?m)^[ \t]*(?:;|\*|/\*(?=[^\r\n]*\*/[ \t]*$))[ \t]*"
_ASSET_COMMENT_SUFFIX = r"[ \t]*(?:\*/)?[ \t]*$"
LOCAL_ASSET_PATTERN = re.compile(
    _ASSET_COMMENT_PREFIX
    + r"@local_asset[ \t]+(\S+)[ \t]+\$([0-9A-Fa-f]+)[ \t]+\$([0-9A-Fa-f]+)"
    + _ASSET_COMMENT_SUFFIX
)
DEVELOPER_ASSET_PATTERN = re.compile(
    _ASSET_COMMENT_PREFIX
    + r"@developer_asset[ \t]+(\S+)[ \t]+\$([0-9A-Fa-f]+)[ \t]+\$([0-9A-Fa-f]+)"
    + _ASSET_COMMENT_SUFFIX
)
BINARY_INCLUDE_PATTERN = re.compile(
    r'(?im)^\s*(?:incbin|binclude)\s+"([^"]+)"'
)


class OfflineBuildError(ValueError):
    """Raised when an offline build would still depend on the original ROM."""


@dataclass(frozen=True)
class LocalAssetRecipe:
    path: str
    start: int
    end: int
    declared_in: Path

    @property
    def size(self) -> int:
        return self.end - self.start


@dataclass(frozen=True)
class OfflineAudit:
    manifest_files: int
    annotated_assets: int
    developer_assets: int
    binary_includes: int


def _safe_name(value: str) -> str:
    rendered = re.sub(r"[^A-Za-z0-9._-]+", "_", value).strip("._")
    return rendered or "segment"


def segment_cache_source(segment: Segment) -> str:
    """Return the deterministic ignored-cache path for one raw segment."""

    filename = (
        f"{segment.start:06X}_{segment.end:06X}_{_safe_name(segment.name)}.bin"
    )
    return (LOCAL_SEGMENT_ROOT / _safe_name(segment.kind) / filename).as_posix()


def repository_rom_source(config: RomConfig, repository_root: Path) -> str | None:
    """Return the configured ROM as a repository-relative path when possible."""

    try:
        return config.rom_path.resolve().relative_to(repository_root.resolve()).as_posix()
    except ValueError:
        return None


def parse_local_asset_recipes(asm_root: Path) -> list[LocalAssetRecipe]:
    """Read extraction recipes stored beside their authored ASM consumers."""

    recipes = _parse_asset_recipes(asm_root, LOCAL_ASSET_PATTERN, "local_asset")
    _require_recipe_root(
        recipes,
        annotation="local_asset",
        root=PurePosixPath("assets/extracted"),
    )
    return recipes


def parse_developer_asset_declarations(asm_root: Path) -> list[LocalAssetRecipe]:
    """Read and validate developer-asset metadata without requiring local files."""

    recipes = _parse_asset_recipes(
        asm_root,
        DEVELOPER_ASSET_PATTERN,
        "developer_asset",
        allow_multiple_ranges=True,
    )
    _require_recipe_root(
        recipes,
        annotation="developer_asset",
        root=PurePosixPath("assets/source"),
    )
    return recipes


def parse_developer_asset_recipes(asm_root: Path) -> list[LocalAssetRecipe]:
    """Read declarations of editable resources that deterministically rebuild ROM bytes.

    These are deliberately distinct from ``@local_asset`` recipes. A local asset
    is an ignored verbatim extraction and remains raw debt; a developer asset is
    a local PNG, WAV, text/music DSL, map, or similar authoring file consumed by
    a deterministic encoder. Commercial-game derivatives stay ignored; the
    converter, schema, ranges, and hashes are committed.
    """

    recipes = parse_developer_asset_declarations(asm_root)
    repository_root = asm_root.parent
    for recipe in recipes:
        path = PurePosixPath(recipe.path)
        source = repository_root.joinpath(*path.parts)
        if not source.is_file():
            raise OfflineBuildError(
                f"{recipe.declared_in}: @developer_asset source is missing: "
                f"{recipe.path}"
            )
    return recipes


def _require_recipe_root(
    recipes: Iterable[LocalAssetRecipe],
    *,
    annotation: str,
    root: PurePosixPath,
) -> None:
    for recipe in recipes:
        path = PurePosixPath(recipe.path)
        if not path.is_relative_to(root):
            raise OfflineBuildError(
                f"{recipe.declared_in}: @{annotation} must live under "
                f"{root.as_posix()}, got {recipe.path!r}"
            )


def _parse_asset_recipes(
    asm_root: Path,
    pattern: re.Pattern[str],
    annotation: str,
    *,
    allow_multiple_ranges: bool = False,
) -> list[LocalAssetRecipe]:
    recipes: list[LocalAssetRecipe] = []
    owners: dict[str, LocalAssetRecipe] = {}
    seen_ranges: set[tuple[str, int, int]] = set()
    source_files = (
        source
        for source in asm_root.rglob("*")
        if source.is_file() and source.suffix.lower() in {".asm", ".s", ".z80"}
    )
    for source in sorted(source_files):
        text = source.read_text(encoding="utf-8")
        for match in pattern.finditer(text):
            path = PurePosixPath(match.group(1).replace("\\", "/"))
            if (
                path.is_absolute()
                or not path.parts
                or ".." in path.parts
                or ":" in path.parts[0]
            ):
                raise OfflineBuildError(
                    f"{source}: unsafe @{annotation} path {match.group(1)!r}"
                )
            start = int(match.group(2), 16)
            end = int(match.group(3), 16)
            if end <= start:
                raise OfflineBuildError(
                    f"{source}: @{annotation} range must be nonempty and ordered"
                )
            recipe = LocalAssetRecipe(path.as_posix(), start, end, source)
            previous = owners.get(recipe.path)
            if not allow_multiple_ranges and previous is not None and (
                previous.start != recipe.start or previous.end != recipe.end
            ):
                raise OfflineBuildError(
                    f"{source}: @{annotation} {recipe.path!r} conflicts with "
                    f"{previous.declared_in}"
                )
            range_key = (recipe.path, recipe.start, recipe.end)
            if range_key not in seen_ranges:
                owners[recipe.path] = recipe
                seen_ranges.add(range_key)
                recipes.append(recipe)
    return recipes


def materialize_local_assets(
    rom: bytes,
    segments: Iterable[Segment],
    *,
    config: RomConfig,
    repository_root: Path,
    asm_root: Path,
) -> tuple[list[Segment], int, int]:
    """Extract ignored per-segment assets and return redirected manifest entries."""

    segment_list = list(segments)
    if config.rom_size is not None and len(rom) != config.rom_size:
        raise OfflineBuildError(
            f"ROM has {len(rom)} bytes, configured rom_size is {config.rom_size}"
        )
    direct_source = repository_rom_source(config, repository_root)
    updated: list[Segment] = []
    files_written = 0
    bytes_written = 0
    for segment in segment_list:
        is_cached = PurePosixPath(segment.source).is_relative_to(LOCAL_SEGMENT_ROOT)
        is_direct = direct_source is not None and segment.source == direct_source
        if segment.source_offset is None or not (is_direct or is_cached):
            updated.append(segment)
            continue
        source = segment_cache_source(segment)
        payload = rom[segment.start : segment.end]
        if len(payload) != segment.size:
            raise OfflineBuildError(
                f"cannot extract {segment.name}: range ends past the ROM"
            )
        output = repository_root.joinpath(*PurePosixPath(source).parts)
        output.parent.mkdir(parents=True, exist_ok=True)
        if not output.is_file() or output.read_bytes() != payload:
            output.write_bytes(payload)
        files_written += 1
        bytes_written += len(payload)
        updated.append(replace(segment, source=source, source_offset=0))

    for recipe in parse_local_asset_recipes(asm_root):
        if recipe.end > len(rom):
            raise OfflineBuildError(
                f"{recipe.declared_in}: @local_asset {recipe.path} ends past the ROM"
            )
        payload = rom[recipe.start : recipe.end]
        output = repository_root.joinpath(*PurePosixPath(recipe.path).parts)
        output.parent.mkdir(parents=True, exist_ok=True)
        if not output.is_file() or output.read_bytes() != payload:
            output.write_bytes(payload)
        files_written += 1
        bytes_written += len(payload)
    return updated, files_written, bytes_written


def _is_rom_path(path: str, configured_source: str | None) -> bool:
    normalized = PurePosixPath(path.replace("\\", "/"))
    lowered = tuple(part.casefold() for part in normalized.parts)
    return (
        (configured_source is not None and normalized.as_posix() == configured_source)
        or "rom" in lowered
        or "baserom" in lowered
    )


def audit_offline_sources(
    segments: Iterable[Segment],
    *,
    config: RomConfig,
    repository_root: Path,
    asm_root: Path,
) -> OfflineAudit:
    """Prove that the build dependency graph contains no original-ROM include."""

    direct_source = repository_rom_source(config, repository_root)
    manifest_files: set[Path] = set()
    for segment in segments:
        if _is_rom_path(segment.source, direct_source):
            raise OfflineBuildError(
                f"segment {segment.name!r} still reads original ROM source "
                f"{segment.source!r}"
            )
        source = repository_root.joinpath(*PurePosixPath(segment.source).parts)
        if not source.is_file():
            raise OfflineBuildError(
                f"segment {segment.name!r} source is missing: {segment.source}"
            )
        manifest_files.add(source.resolve())
        if segment.source_offset is not None:
            required = segment.source_offset + segment.size
            actual = source.stat().st_size
            if actual < required:
                raise OfflineBuildError(
                    f"segment {segment.name!r} needs 0x{required:X} bytes from "
                    f"{segment.source}, which contains 0x{actual:X}"
                )

    binary_includes = 0
    for source in sorted(asm_root.rglob("*.asm")):
        text = source.read_text(encoding="utf-8")
        for match in BINARY_INCLUDE_PATTERN.finditer(text):
            binary_includes += 1
            include = match.group(1)
            if _is_rom_path(include, direct_source):
                raise OfflineBuildError(
                    f"{source}: binary include still references ROM path {include!r}"
                )
            target = (source.parent / Path(include)).resolve()
            if not target.is_file():
                raise OfflineBuildError(
                    f"{source}: binary include is missing: {include}"
                )

    recipes = parse_local_asset_recipes(asm_root)
    for recipe in recipes:
        source = repository_root.joinpath(*PurePosixPath(recipe.path).parts)
        if not source.is_file():
            raise OfflineBuildError(
                f"{recipe.declared_in}: imported asset is missing: {recipe.path}"
            )
        actual = source.stat().st_size
        if actual != recipe.size:
            raise OfflineBuildError(
                f"{recipe.declared_in}: {recipe.path} has 0x{actual:X} bytes; "
                f"expected exactly 0x{recipe.size:X}"
            )
    developer_assets = parse_developer_asset_recipes(asm_root)
    return OfflineAudit(
        manifest_files=len(manifest_files),
        annotated_assets=len(recipes),
        developer_assets=len(developer_assets),
        binary_includes=binary_includes,
    )


def verify_offline_rebuilt(path: Path, config: RomConfig) -> str:
    """Verify a rebuilt image using configured metadata without opening the ROM."""

    if config.rom_size is None:
        raise OfflineBuildError("rom_size is required for offline verification")
    try:
        payload = path.read_bytes()
    except OSError as error:
        raise OfflineBuildError(f"cannot read rebuilt ROM {path}: {error}") from error
    if len(payload) != config.rom_size:
        raise OfflineBuildError(
            f"rebuilt ROM has {len(payload)} bytes; expected {config.rom_size}"
        )
    digest = hashlib.sha256(payload).hexdigest()
    if digest != config.expected_sha256:
        raise OfflineBuildError(
            f"rebuilt SHA-256 {digest} does not match expected "
            f"{config.expected_sha256}"
        )
    return digest
