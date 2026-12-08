"""ROM configuration, format detection, and Mega Drive header parsing."""

from __future__ import annotations

from dataclasses import dataclass
import hashlib
from pathlib import Path
import tomllib
from typing import Any


HEADER_OFFSET = 0x100
HEADER_END = 0x200
VECTOR_TABLE_SIZE = 0x100
SEGA_SIGNATURES = (b"SEGA", b" SEGA")


class RomError(ValueError):
    """Raised when a configured file is not a usable Mega Drive ROM."""


@dataclass(frozen=True)
class RomConfig:
    game: str
    version: str
    rom_path: Path
    expected_sha256: str
    rom_size: int | None = None
    address_base: int = 0
    cpu: str = "m68000"
    endianness: str = "big"


@dataclass(frozen=True)
class FormatDetection:
    kind: str
    detail: str
    canonical_data: bytes


@dataclass(frozen=True)
class Vector:
    index: int
    name: str
    value: int
    points_into_rom: bool


@dataclass(frozen=True)
class MegaDriveHeader:
    console_name: str
    copyright: str
    domestic_name: str
    international_name: str
    serial_version: str
    checksum: int
    io_support: str
    rom_start: int
    rom_end: int
    ram_start: int
    ram_end: int
    region: str


# Mega Drive's MC68000, not the exception assignments of later 68k CPUs.
VECTOR_NAMES = (
    "Initial stack pointer",
    "Reset",
    "Bus error",
    "Address error",
    "Illegal instruction",
    "Division by zero",
    "CHK",
    "TRAPV",
    "Privilege violation",
    "Trace",
    "Line A emulator",
    "Line F emulator",
    "Reserved 12",
    "Reserved 13",
    "Reserved 14",
    "Uninitialized interrupt",
    *(f"Reserved {index}" for index in range(16, 24)),
    "Spurious interrupt",
    *(f"Interrupt level {level}" for level in range(1, 8)),
    *(f"TRAP #{number}" for number in range(16)),
    *(f"Reserved {index}" for index in range(48, 64)),
)


def _require_string(document: dict[str, Any], field: str, config_path: Path) -> str:
    value = document.get(field)
    if not isinstance(value, str) or not value.strip():
        raise RomError(f"{config_path}: field {field!r} must be a non-empty string")
    return value


def load_rom_config(
    config_path: Path,
    *,
    rom_override: Path | None = None,
    sha256_override: str | None = None,
) -> RomConfig:
    """Load the project ROM configuration with optional command-line overrides."""

    try:
        with config_path.open("rb") as stream:
            document = tomllib.load(stream)
    except tomllib.TOMLDecodeError as error:
        line = getattr(error, "lineno", None)
        column = getattr(error, "colno", None)
        detail = getattr(error, "msg", str(error))
        location = f"{config_path}:{line}:{column}" if line is not None else str(config_path)
        raise RomError(f"{location}: {detail}") from error

    game = _require_string(document, "game", config_path)
    version = _require_string(document, "version", config_path)
    configured_path = Path(_require_string(document, "rom_path", config_path))
    expected_sha256 = (
        sha256_override
        if sha256_override is not None
        else _require_string(document, "expected_sha256", config_path)
    ).lower()
    if len(expected_sha256) != 64 or any(
        character not in "0123456789abcdef" for character in expected_sha256
    ):
        raise RomError(f"{config_path}: expected_sha256 must contain 64 hexadecimal digits")

    rom_path = rom_override if rom_override is not None else configured_path
    if rom_override is not None and not rom_path.is_absolute():
        rom_path = rom_path.resolve()
    elif not rom_path.is_absolute():
        # Project configuration paths are rooted at the repository, one level above config/.
        rom_path = (config_path.parent.parent / rom_path).resolve()

    address_base = document.get("address_base", 0)
    if not isinstance(address_base, int) or address_base < 0:
        raise RomError(f"{config_path}: address_base must be a non-negative integer")
    cpu = _require_string(document, "cpu", config_path)
    endianness = _require_string(document, "endianness", config_path).lower()
    if cpu != "m68000":
        raise RomError(f"{config_path}: unsupported CPU {cpu!r}; expected 'm68000'")
    if endianness != "big":
        raise RomError(f"{config_path}: unsupported endianness {endianness!r}; expected 'big'")
    rom_size = document.get("rom_size")
    if rom_size is not None and (
        not isinstance(rom_size, int)
        or isinstance(rom_size, bool)
        or rom_size <= 0
    ):
        raise RomError(f"{config_path}: rom_size must be a positive integer")

    return RomConfig(
        game=game,
        version=version,
        rom_path=rom_path,
        expected_sha256=expected_sha256,
        rom_size=rom_size,
        address_base=address_base,
        cpu=cpu,
        endianness=endianness,
    )


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def deinterleave_smd(data: bytes) -> bytes:
    """Remove a 512-byte copier header and deinterleave 16 KiB SMD blocks."""

    if len(data) <= 0x200 or (len(data) - 0x200) % 0x4000 != 0:
        raise RomError("SMD image size must be 512 + a whole number of 16 KiB blocks")
    payload = data[0x200:]
    result = bytearray(len(payload))
    for block_start in range(0, len(payload), 0x4000):
        block = payload[block_start : block_start + 0x4000]
        for index in range(0x2000):
            result[block_start + index * 2] = block[0x2000 + index]
            result[block_start + index * 2 + 1] = block[index]
    return bytes(result)


def _has_sega_signature(data: bytes) -> bool:
    if len(data) < HEADER_END:
        return False
    field = data[HEADER_OFFSET : HEADER_OFFSET + 16]
    return any(signature in field for signature in SEGA_SIGNATURES)


def detect_rom_format(data: bytes) -> FormatDetection:
    """Detect canonical BIN, byte-swapped BIN, or copier-header SMD images."""

    if _has_sega_signature(data):
        return FormatDetection("bin", "canonical big-endian ROM image", data)

    if len(data) >= HEADER_END:
        swapped = bytearray(data)
        for offset in range(0, len(swapped) - 1, 2):
            swapped[offset], swapped[offset + 1] = swapped[offset + 1], swapped[offset]
        if _has_sega_signature(swapped):
            return FormatDetection(
                "byteswapped",
                "16-bit byte-swapped image; convert it before matching reconstruction",
                bytes(swapped),
            )

    if len(data) > 0x200 and (len(data) - 0x200) % 0x4000 == 0:
        try:
            deinterleaved = deinterleave_smd(data)
        except RomError:
            pass
        else:
            if _has_sega_signature(deinterleaved):
                return FormatDetection(
                    "smd",
                    "512-byte copier header with interleaved 16 KiB blocks",
                    deinterleaved,
                )

    return FormatDetection("unknown", "no recognized Mega Drive signature", data)


def _decode_text(field: bytes) -> str:
    return field.decode("ascii", errors="replace").rstrip(" \0")


def parse_header(data: bytes) -> MegaDriveHeader:
    if len(data) < HEADER_END:
        raise RomError(f"ROM is too small for a Mega Drive header: {len(data)} bytes")
    if not _has_sega_signature(data):
        rendered = data[0x100:0x110].hex(" ")
        raise RomError(
            "missing a recognized SEGA signature at 0x100; "
            f"header bytes are {rendered}"
        )
    return MegaDriveHeader(
        console_name=_decode_text(data[0x100:0x110]),
        copyright=_decode_text(data[0x110:0x120]),
        domestic_name=_decode_text(data[0x120:0x150]),
        international_name=_decode_text(data[0x150:0x180]),
        serial_version=_decode_text(data[0x180:0x18E]),
        checksum=int.from_bytes(data[0x18E:0x190], "big"),
        io_support=_decode_text(data[0x190:0x1A0]),
        rom_start=int.from_bytes(data[0x1A0:0x1A4], "big"),
        rom_end=int.from_bytes(data[0x1A4:0x1A8], "big"),
        ram_start=int.from_bytes(data[0x1A8:0x1AC], "big"),
        ram_end=int.from_bytes(data[0x1AC:0x1B0], "big"),
        region=_decode_text(data[0x1F0:0x200]),
    )


def parse_vectors(data: bytes, *, address_base: int = 0) -> list[Vector]:
    if len(data) < VECTOR_TABLE_SIZE:
        raise RomError(f"ROM is too small for the vector table: {len(data)} bytes")
    rom_end = address_base + len(data)
    vectors: list[Vector] = []
    for index in range(64):
        value = int.from_bytes(data[index * 4 : index * 4 + 4], "big")
        vectors.append(
            Vector(
                index=index,
                name=VECTOR_NAMES[index],
                value=value,
                points_into_rom=(
                    index != 0
                    and value % 2 == 0
                    and address_base <= value < rom_end
                ),
            )
        )
    return vectors


def validate_rom_structure(data: bytes, *, address_base: int = 0) -> None:
    header = parse_header(data)
    vectors = parse_vectors(data, address_base=address_base)
    initial_sp = vectors[0].value
    reset = vectors[1].value
    if initial_sp == 0 or initial_sp & 1:
        raise RomError(f"invalid initial stack pointer 0x{initial_sp:08X}")
    if not vectors[1].points_into_rom:
        raise RomError(
            f"reset vector 0x{reset:08X} is odd or outside ROM "
            f"0x{address_base:08X}..0x{address_base + len(data) - 1:08X}"
        )
    if header.rom_end >= header.rom_start:
        declared_size = header.rom_end - header.rom_start + 1
        if declared_size > len(data):
            raise RomError(
                f"header declares a {declared_size}-byte ROM, but file has {len(data)} bytes"
            )


def read_configured_rom(
    config: RomConfig,
    *,
    allow_noncanonical: bool = False,
    verify_hash: bool = True,
) -> tuple[bytes, FormatDetection, str]:
    try:
        raw = config.rom_path.read_bytes()
    except OSError as error:
        raise RomError(f"cannot read ROM {config.rom_path}: {error}") from error
    actual_hash = sha256_bytes(raw)
    if verify_hash and actual_hash != config.expected_sha256:
        raise RomError(
            "ROM SHA-256 mismatch: "
            f"expected {config.expected_sha256}, got {actual_hash} ({config.rom_path})"
        )
    detection = detect_rom_format(raw)
    if detection.kind == "unknown":
        raise RomError(f"unrecognized ROM format: {detection.detail}")
    if detection.kind != "bin" and not allow_noncanonical:
        raise RomError(
            f"detected {detection.kind} format ({detection.detail}); matching builds require "
            "a canonical big-endian BIN/MD image"
        )
    validate_rom_structure(detection.canonical_data, address_base=config.address_base)
    return raw, detection, actual_hash
