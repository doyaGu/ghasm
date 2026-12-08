"""Parse and render the 68000 sound driver's music/effect payload blocks.

A block is what one entry of the song table at $068F42 or the effect table at
$069028 points at. Both layouts are Confirmed from their initialization loops in
`sound_command_dispatch_065BC8`, which is also where every field name below comes
from:

    A (songs, $065C56)   6-byte header, then n_non_psg=+$2 descriptors at
                         stride 4, then n_psg=+$3 descriptors at stride 6
    B (effects, $065DE6) 4-byte header, then n=+$3 descriptors at stride 6

The first song descriptor initializes the DAC/Z80-sample record at $FFF840;
the remaining four-byte descriptors initialize FM records. The old ``n_fm``
shorthand therefore describes the stride, not every descriptor's interpreter.

`+$0` is a word offset relative to the block base in both, and `base + w(base)`
is the block's FM instrument table: 25 bytes per definition, consumed by
`sub_0687B4`. Because that table is the block's tail, the next block's base pins
its end, leaving at most one $00 alignment byte.

Between the descriptors and the instrument table lies the note-stream area. Its
commands are variable-length with no resynchronization, and $F8/$F9 are call and
return over a stack inside the channel record, so the reachable set of a block's
streams is a graph rather than a linear run. `stream_reachability` walks that
graph; every byte it cannot reach is reported rather than assumed, because a
plausible linear decode of this range has been wrong six times.
"""

from __future__ import annotations

from dataclasses import dataclass
import struct
from typing import Any


class SoundBankError(ValueError):
    """Raised when bytes do not satisfy a sound block's own consumer code."""


SONG_TABLE = 0x068F42
SONG_ENTRIES = 27
EFFECT_TABLE = 0x069028
EFFECT_ENTRIES = 64
INSTRUMENT_SIZE = 25

DRIVER_TABLES_START = 0x068BB4
MODULATION_POINTER_TABLE = 0x068BD4
PSG_ENVELOPE_POINTER_TABLE = 0x068C98
SONG_PRIORITY_TABLE = 0x068FAE
DRIVER_TABLES_END = 0x069128
SOUND_PAYLOAD_START = 0x069128
SOUND_PAYLOAD_END = 0x078914

# Stream command operand sizes, taken from each handler's (a4)+ reads. Commands
# with their own layout or control flow ($E4, $F6 jump, $F7 loop, $F8 call,
# $F9 return, $E3/$F2 terminate, $FF nested) are handled explicitly instead.
OPERAND_SIZES = {
    0xE0: 1,
    0xE1: 1,
    0xE2: 1,
    0xE6: 1,
    0xE7: 0,
    0xE8: 1,
    0xE9: 2,
    0xEA: 1,
    0xEB: 1,
    0xEC: 1,
    0xED: 2,
    0xEE: 2,
    0xEF: 1,
    0xF0: 4,
    0xF1: 2,
    0xF3: 1,
    0xF4: 1,
    0xF5: 1,
    0xFA: 1,
    0xFB: 1,
    0xFC: 0,
    0xFD: 0,
    0xFE: 4,
}

# Operand sizes of the nested $FF dispatcher's five sub-commands, excluding the
# selector byte itself.
NESTED_OPERAND_SIZES = {0: 4, 1: 1, 2: 1, 3: 2, 4: 0}

SILENCE_AND_TERMINATE = 0xE3
PAN_SEQUENCE = 0xE4
CHANNEL_VOLUME_PAIR = 0xE5
TERMINATOR = 0xF2
JUMP = 0xF6
LOOP = 0xF7
CALL = 0xF8
RETURN = 0xF9
NESTED = 0xFF
FIRST_COMMAND = 0xE0


@dataclass(frozen=True)
class StreamDescriptor:
    """One channel's entry in a block's descriptor array."""

    offset: int
    kind: str
    stream: int
    fields: tuple[int, ...]


@dataclass(frozen=True)
class SoundBlock:
    base: int
    layout: str
    end: int
    prologue_end: int
    instrument_table: int
    descriptors: tuple[StreamDescriptor, ...]

    @property
    def instrument_count(self) -> int:
        return (self.end - self.instrument_table) // INSTRUMENT_SIZE

    @property
    def pad_size(self) -> int:
        return (self.end - self.instrument_table) % INSTRUMENT_SIZE


@dataclass(frozen=True)
class UnreachedRun:
    """One maximal run of stream-area bytes no descriptor edge reaches."""

    start: int
    size: int
    classification: str


@dataclass(frozen=True)
class StreamCoverage:
    """Which stream-area bytes a block's descriptor graph reaches."""

    reached: frozenset[int]
    unreached: tuple[int, ...]
    runs: tuple[UnreachedRun, ...]

    @property
    def unexplained(self) -> tuple[UnreachedRun, ...]:
        return tuple(run for run in self.runs if run.classification == "unexplained")


def _word(rom: bytes, address: int) -> int:
    if address + 2 > len(rom):
        raise SoundBankError(f"word at 0x{address:06X} runs past ROM end")
    return struct.unpack_from(">H", rom, address)[0]


def _signed_word(rom: bytes, address: int) -> int:
    if address + 2 > len(rom):
        raise SoundBankError(f"word at 0x{address:06X} runs past ROM end")
    return struct.unpack_from(">h", rom, address)[0]


def _longword(rom: bytes, address: int) -> int:
    if address + 4 > len(rom):
        raise SoundBankError(f"longword at 0x{address:06X} runs past ROM end")
    return struct.unpack_from(">I", rom, address)[0]


def read_bank_bases(rom: bytes) -> dict[int, str]:
    """Return every block base reachable from the two bank pointer tables."""

    bases: dict[int, str] = {}
    for table, count, layout in (
        (SONG_TABLE, SONG_ENTRIES, "A"),
        (EFFECT_TABLE, EFFECT_ENTRIES, "B"),
    ):
        for index in range(count):
            base = _longword(rom, table + index * 4)
            if not 0 <= base < len(rom):
                raise SoundBankError(
                    f"{layout} bank entry {index} points outside the ROM: 0x{base:08X}"
                )
            bases.setdefault(base, layout)
    return bases


def parse_block(rom: bytes, base: int, layout: str, end: int) -> SoundBlock:
    """Parse one block exactly as its initialization loop reads it."""

    descriptors: list[StreamDescriptor] = []
    if layout == "A":
        cursor = base + 6
        for _ in range(rom[base + 2]):
            descriptors.append(
                StreamDescriptor(
                    offset=cursor,
                    kind="fm",
                    stream=base + _word(rom, cursor),
                    fields=(_word(rom, cursor + 2),),
                )
            )
            cursor += 4
        for _ in range(rom[base + 3]):
            descriptors.append(
                StreamDescriptor(
                    offset=cursor,
                    kind="psg",
                    stream=base + _word(rom, cursor),
                    fields=(_word(rom, cursor + 2), rom[cursor + 4], rom[cursor + 5]),
                )
            )
            cursor += 6
    elif layout == "B":
        cursor = base + 4
        for _ in range(rom[base + 3]):
            descriptors.append(
                StreamDescriptor(
                    offset=cursor,
                    kind="effect",
                    stream=base + _word(rom, cursor + 2),
                    fields=(_word(rom, cursor), _word(rom, cursor + 4)),
                )
            )
            cursor += 6
    else:
        raise SoundBankError(f"unknown block layout {layout!r}")
    instrument_table = base + _word(rom, base)
    if not cursor <= instrument_table <= end:
        raise SoundBankError(
            f"block 0x{base:06X} instrument table 0x{instrument_table:06X} is not "
            f"between its prologue end 0x{cursor:06X} and its end 0x{end:06X}"
        )
    for descriptor in descriptors:
        if not cursor <= descriptor.stream < instrument_table:
            raise SoundBankError(
                f"block 0x{base:06X} descriptor at 0x{descriptor.offset:06X} points at "
                f"0x{descriptor.stream:06X}, outside its own stream area"
            )
    if (end - instrument_table) % INSTRUMENT_SIZE not in (0, 1):
        raise SoundBankError(
            f"block 0x{base:06X} instrument table is neither a multiple of "
            f"{INSTRUMENT_SIZE} nor one alignment byte over"
        )
    return SoundBlock(
        base=base,
        layout=layout,
        end=end,
        prologue_end=cursor,
        instrument_table=instrument_table,
        descriptors=tuple(descriptors),
    )


def parse_blocks(rom: bytes, payload_end: int | None = None) -> tuple[SoundBlock, ...]:
    """Parse every block, each one's end pinned by the next block's base.

    The final block has no successor to bound it. Passing ``payload_end`` sets
    that bound explicitly; leaving it ``None`` ends the final block at its own
    instrument-table offset, which is what the bytes support for the current ROM:
    the last block declares a table at $078914, and the bytes there are not
    instrument definitions — they lack the `1f` rate saturation and the clear
    bits 6-7 of every one of the 503 definitions in the bounded blocks, and 194
    main-program longwords resolve into that range while no driver longword does.
    Like the four other empty-table blocks, its table holds zero definitions.
    """

    bases = read_bank_bases(rom)
    ordered = sorted(bases)
    blocks = []
    for index, base in enumerate(ordered):
        if index + 1 < len(ordered):
            end = ordered[index + 1]
        elif payload_end is not None:
            end = payload_end
        else:
            end = base + _word(rom, base)
        blocks.append(parse_block(rom, base, bases[base], end))
    return tuple(blocks)


def command_size(rom: bytes, address: int) -> int:
    """Return the encoded size of one stream command, operands included."""

    opcode = rom[address]
    if opcode < FIRST_COMMAND:
        return 1
    if opcode in (SILENCE_AND_TERMINATE, TERMINATOR, RETURN):
        return 1
    if opcode == PAN_SEQUENCE:
        # $0686B6 always consumes the mode byte. A zero mode restores the current
        # B4 value immediately; a non-zero mode consumes four configuration bytes.
        return 2 if rom[address + 1] == 0 else 6
    if opcode == CHANNEL_VOLUME_PAIR:
        # $0686DE/$0686EE are one split handler. PSG consumes the first delta and
        # skips the second; FM ignores the first and consumes the second. Both
        # paths advance over the same two-byte operand pair.
        return 3
    if opcode == NESTED:
        selector = rom[address + 1]
        if selector not in NESTED_OPERAND_SIZES:
            raise SoundBankError(
                f"unknown $FF sub-command {selector:#04x} at 0x{address:06X}"
            )
        return 2 + NESTED_OPERAND_SIZES[selector]
    if opcode in (JUMP, CALL):
        return 3
    if opcode == LOOP:
        return 5
    if opcode not in OPERAND_SIZES:
        raise SoundBankError(f"unknown stream command {opcode:#04x} at 0x{address:06X}")
    return 1 + OPERAND_SIZES[opcode]


def _successors(rom: bytes, address: int) -> tuple[int, ...]:
    """Return every address control can reach from the command at ``address``."""

    opcode = rom[address]
    size = command_size(rom, address)
    if opcode in (SILENCE_AND_TERMINATE, TERMINATOR):
        return ()
    if opcode == RETURN:
        # The pop target is the caller's `call_site + 3`, which the caller edge
        # below already contributes, so a return adds no edge of its own.
        return ()
    if opcode == JUMP:
        return (address + _signed_word(rom, address + 1) + 2,)
    if opcode == LOOP:
        return (address + size, address + _signed_word(rom, address + 3) + 4)
    if opcode == CALL:
        return (address + _signed_word(rom, address + 1) + 2, address + size)
    return (address + size,)


def stream_reachability(rom: bytes, block: SoundBlock) -> StreamCoverage:
    """Traverse a block's stream graph from every descriptor entry point."""

    reached: set[int] = set()
    visited: set[int] = set()
    pending = [descriptor.stream for descriptor in block.descriptors]
    while pending:
        address = pending.pop()
        if address in visited:
            continue
        if not block.prologue_end <= address < block.instrument_table:
            raise SoundBankError(
                f"block 0x{block.base:06X} stream leaves its area at 0x{address:06X}"
            )
        visited.add(address)
        size = command_size(rom, address)
        if address + size > block.instrument_table:
            raise SoundBankError(
                f"block 0x{block.base:06X} command at 0x{address:06X} overruns its "
                "instrument table"
            )
        reached.update(range(address, address + size))
        pending.extend(_successors(rom, address))
    unreached = tuple(
        address
        for address in range(block.prologue_end, block.instrument_table)
        if address not in reached
    )
    # Two static forms are emitted per block but reached by no descriptor: an
    # immediately-terminating stream right after the prologue, and one $E3
    # separator after each sub-stream's last byte.
    return StreamCoverage(
        reached=frozenset(reached),
        unreached=unreached,
        runs=_classify_unreached(rom, unreached),
    )


GENERATED_MARKER = "; GENERATED FILE - DO NOT EDIT."

COMMAND_NAMES = {
    0xE0: "set_fm_pan_ams_pms",
    0xE1: "set_pitch_offset",
    0xE2: "set_global_fff803",
    0xE3: "silence_fm_and_end",
    0xE4: "pan_sequence",
    0xE5: "channel_volume_pair",
    0xE6: "add_volume",
    0xE7: "hold_note",
    0xE8: "set_release_frames",
    0xE9: "configure_channel3_mode",
    0xEA: "set_tempo_divider",
    0xEB: "queue_global_request",
    0xEC: "add_volume_deferred",
    0xED: "write_channel_ym_register",
    0xEE: "write_ym_register",
    0xEF: "select_voice",
    0xF0: "configure_pitch_modulation",
    0xF1: "channel_modulation_pair",
    0xF2: "end",
    0xF3: "set_psg_noise",
    0xF4: "set_modulation_flags",
    0xF5: "set_voice_deferred",
    0xF6: "jump",
    0xF7: "loop",
    0xF8: "call",
    0xF9: "return",
    0xFA: "set_duration_multiplier",
    0xFB: "add_transposition",
    0xFC: "enable_pitch_envelope",
    0xFD: "disable_pitch_envelope",
    0xFE: "set_channel3_offsets",
    0xFF: "extended",
}
COMMAND_OPCODES = {name: opcode for opcode, name in COMMAND_NAMES.items()}
# Existing editable documents keep working; new imports name the queue role.
COMMAND_OPCODES["set_global_fff80a"] = 0xEB

EXTENDED_COMMAND_NAMES = {
    0: "write_operator_parameters",
    1: "swap_channel_state",
    2: "broadcast_channel_byte",
    3: "arm_volume_ramp",
    4: "signal_volume_ramp",
}
EXTENDED_COMMAND_SELECTORS = {
    name: selector for selector, name in EXTENDED_COMMAND_NAMES.items()
}


def _hex(value: int, width: int) -> str:
    return f"0x{value:0{width}X}"


def _number(value: object, label: str) -> int:
    if isinstance(value, bool):
        raise SoundBankError(f"{label} must be a number")
    if isinstance(value, int):
        return value
    if isinstance(value, str):
        try:
            return int(value, 0)
        except ValueError as error:
            raise SoundBankError(f"{label} has invalid number {value!r}") from error
    raise SoundBankError(f"{label} must be a number")


def _u8(value: object, label: str) -> int:
    result = _number(value, label)
    if not 0 <= result <= 0xFF:
        raise SoundBankError(f"{label} must fit in one unsigned byte")
    return result


def _s8(value: object, label: str) -> int:
    result = _number(value, label)
    if not -0x80 <= result <= 0x7F:
        raise SoundBankError(f"{label} must fit in one signed byte")
    return result & 0xFF


def _u16(value: object, label: str) -> int:
    result = _number(value, label)
    if not 0 <= result <= 0xFFFF:
        raise SoundBankError(f"{label} must fit in one unsigned word")
    return result


def _relative_u16(target: int, base: int, label: str) -> bytes:
    """Encode a block-relative address with a domain-specific diagnostic."""

    offset = target - base
    if not 0 <= offset <= 0xFFFF:
        raise SoundBankError(
            f"{label} target 0x{target:06X} is outside its block's unsigned-word "
            "offset range"
        )
    return struct.pack(">H", offset)


def _mapping(value: object, label: str) -> dict[str, Any]:
    if not isinstance(value, dict):
        raise SoundBankError(f"{label} must be an object")
    return value


def _sequence(value: object, label: str) -> list[Any]:
    if not isinstance(value, list):
        raise SoundBankError(f"{label} must be an array")
    return value


def _text(value: object, label: str) -> str:
    if not isinstance(value, str):
        raise SoundBankError(f"{label} must be text")
    return value


def _signed_byte(value: int) -> int:
    return value - 0x100 if value & 0x80 else value


def _descriptor_channel_kind(
    block: SoundBlock, descriptor_index: int, descriptor: StreamDescriptor
) -> str:
    """Return the interpreter that consumes a descriptor's stream."""

    if block.layout == "A":
        if descriptor.kind == "fm":
            # The first entry initializes $FFF840. The main update calls the
            # Z80-sample interpreter for that record; the remaining entries use
            # the FM note interpreter.
            return "dac" if descriptor_index == 0 else "fm"
        return "psg"
    selector = descriptor.fields[0] & 0xFF
    return "psg" if selector & 0x80 else "fm"


def _stream_starts_and_contexts(
    rom: bytes, block: SoundBlock
) -> dict[int, str]:
    """Recover a non-overlapping command partition and each entry's interpreter."""

    contexts: dict[int, set[str]] = {}
    pending = [
        (
            descriptor.stream,
            _descriptor_channel_kind(block, index, descriptor),
        )
        for index, descriptor in enumerate(block.descriptors)
    ]
    visited: set[tuple[int, str]] = set()
    while pending:
        address, context = pending.pop()
        if (address, context) in visited:
            continue
        visited.add((address, context))
        contexts.setdefault(address, set()).add(context)
        pending.extend(
            (successor, context) for successor in _successors(rom, address)
        )

    coverage = stream_reachability(rom, block)
    starts: dict[int, str] = {}
    occupied: dict[int, int] = {}

    def add_command(address: int, context: str) -> None:
        size = command_size(rom, address)
        if address + size > block.instrument_table:
            raise SoundBankError(
                f"block 0x{block.base:06X} command at 0x{address:06X} overruns "
                "the stream area"
            )
        for byte_address in range(address, address + size):
            prior = occupied.get(byte_address)
            if prior is not None and prior != address:
                raise SoundBankError(
                    f"block 0x{block.base:06X} has overlapping commands at "
                    f"0x{prior:06X} and 0x{address:06X}"
                )
            occupied[byte_address] = address
        starts[address] = context

    for address, kinds in contexts.items():
        if len(kinds) != 1:
            rendered = ", ".join(sorted(kinds))
            raise SoundBankError(
                f"block 0x{block.base:06X} stream command 0x{address:06X} "
                f"is shared by incompatible interpreters: {rendered}"
            )
        add_command(address, next(iter(kinds)))

    for run in coverage.runs:
        if run.classification not in {"empty_stream", "unreferenced_stream"}:
            continue
        cursor = run.start
        end = run.start + run.size
        while cursor < end:
            # The optional zero after an unreferenced F2 is physical filler, not
            # a zero-duration event.
            if cursor > run.start and rom[cursor - 1] == TERMINATOR:
                break
            add_command(cursor, "untyped")
            cursor += command_size(rom, cursor)

    for address in range(block.prologue_end, block.instrument_table):
        if address not in occupied and address in coverage.reached:
            raise SoundBankError(
                f"block 0x{block.base:06X} reached byte 0x{address:06X} has no "
                "command owner"
            )
    return starts


def _decode_value_event(opcode: int, context: str) -> dict[str, object]:
    if opcode < 0x80:
        return {"op": "duration", "ticks": opcode}
    if opcode == 0x80:
        return {"op": "rest"}
    if context == "dac":
        return {"op": "dac_command", "command": _hex(opcode, 2)}
    if context == "fm":
        return {"op": "fm_note", "semitone": opcode - 0x80}
    if context == "psg":
        return {"op": "psg_note", "semitone": opcode - 0x81}
    return {"op": "untyped_value", "value": _hex(opcode, 2)}


def _decode_stream_command(rom: bytes, address: int, context: str) -> dict[str, object]:
    opcode = rom[address]
    if opcode < FIRST_COMMAND:
        return _decode_value_event(opcode, context)
    op = COMMAND_NAMES[opcode]
    event: dict[str, object] = {"op": op}
    operands = rom[address + 1 : address + command_size(rom, address)]

    if opcode == 0xE0:
        event["value"] = _hex(operands[0], 2)
    elif opcode == 0xE1:
        event["semitones"] = _signed_byte(operands[0])
    elif opcode == 0xE2:
        event["value"] = _hex(operands[0], 2)
    elif opcode == 0xE4:
        event["mode"] = operands[0]
        if operands[0]:
            event.update(
                sequence=operands[1],
                position=operands[2],
                length=operands[3],
                step_frames=operands[4],
            )
    elif opcode == 0xE5:
        event["psg_delta"] = _signed_byte(operands[0])
        event["fm_delta"] = _signed_byte(operands[1])
    elif opcode in (0xE6, 0xEC):
        event["delta"] = _signed_byte(operands[0])
    elif opcode == 0xE8:
        event["frames"] = operands[0]
    elif opcode == 0xE9:
        event["operator_mask"] = _hex(operands[0], 2)
        event["pan_ams_pms"] = _hex(operands[1], 2)
    elif opcode == 0xEA:
        event["ticks"] = operands[0]
    elif opcode == 0xEB:
        event["value"] = _hex(operands[0], 2)
    elif opcode in (0xED, 0xEE):
        event["register"] = _hex(operands[0], 2)
        event["value"] = _hex(operands[1], 2)
    elif opcode in (0xEF, 0xF5):
        event["voice"] = operands[0]
    elif opcode == 0xF0:
        event.update(
            delay=operands[0],
            period=operands[1],
            delta=_signed_byte(operands[2]),
            extent_x2=operands[3],
        )
    elif opcode == 0xF1:
        event["psg_value"] = _hex(operands[0], 2)
        event["fm_value"] = _hex(operands[1], 2)
    elif opcode == 0xF3:
        event["noise_latch"] = _hex(operands[0], 2)
    elif opcode == 0xF4:
        event["value"] = _hex(operands[0], 2)
    elif opcode == JUMP:
        event["target"] = _hex(address + _signed_word(rom, address + 1) + 2, 6)
    elif opcode == LOOP:
        event["slot"] = operands[0]
        event["count"] = operands[1]
        event["target"] = _hex(address + _signed_word(rom, address + 3) + 4, 6)
    elif opcode == CALL:
        event["target"] = _hex(address + _signed_word(rom, address + 1) + 2, 6)
    elif opcode == 0xFA:
        event["multiplier"] = operands[0]
    elif opcode == 0xFB:
        event["semitones"] = _signed_byte(operands[0])
    elif opcode == 0xFE:
        event["indices"] = list(operands)
    elif opcode == NESTED:
        selector = operands[0]
        event["command"] = EXTENDED_COMMAND_NAMES[selector]
        arguments = operands[1:]
        if selector == 0:
            event["operator_values"] = [_hex(value, 2) for value in arguments]
        elif selector == 1:
            event["enabled"] = bool(arguments[0])
        elif selector == 2:
            event["value"] = _hex(arguments[0], 2)
        elif selector == 3:
            event["fm_delta"] = _signed_byte(arguments[0])
            event["psg_delta"] = _signed_byte(arguments[1])
    return event


def _branch_displacement(target: object, address: int, bias: int, label: str) -> bytes:
    displacement = _number(target, label) - address - bias
    if not -0x8000 <= displacement <= 0x7FFF:
        raise SoundBankError(f"{label} is outside signed-word branch range")
    return struct.pack(">h", displacement)


def _encode_stream_event(event: dict[str, Any], address: int) -> bytes:
    op = _text(event.get("op"), f"event at 0x{address:06X}.op")
    label = f"event at 0x{address:06X}"
    if op == "duration":
        value = _u8(event.get("ticks"), f"{label}.ticks")
        if not 1 <= value < 0x80:
            raise SoundBankError(f"{label}.ticks must be 1..127")
        return bytes((value,))
    if op == "rest":
        return b"\x80"
    if op == "dac_command":
        value = _u8(event.get("command"), f"{label}.command")
        if not 0x81 <= value < FIRST_COMMAND:
            raise SoundBankError(f"{label}.command must be 0x81..0xDF")
        return bytes((value,))
    if op == "fm_note":
        semitone = _number(event.get("semitone"), f"{label}.semitone")
        if not 1 <= semitone <= 0x5F:
            raise SoundBankError(f"{label}.semitone must be 1..95")
        return bytes((0x80 + semitone,))
    if op == "psg_note":
        semitone = _number(event.get("semitone"), f"{label}.semitone")
        if not 0 <= semitone <= 0x5E:
            raise SoundBankError(f"{label}.semitone must be 0..94")
        return bytes((0x81 + semitone,))
    if op == "untyped_value":
        value = _u8(event.get("value"), f"{label}.value")
        if value >= FIRST_COMMAND:
            raise SoundBankError(f"{label}.value must be below 0xE0")
        return bytes((value,))
    if op == "padding":
        return bytes((_u8(event.get("value"), f"{label}.value"),))
    if op not in COMMAND_OPCODES:
        raise SoundBankError(f"{label} has unknown operation {op!r}")

    opcode = COMMAND_OPCODES[op]
    result = bytearray((opcode,))
    if opcode == 0xE0:
        result.append(_u8(event.get("value"), f"{label}.value"))
    elif opcode == 0xE1:
        result.append(_s8(event.get("semitones"), f"{label}.semitones"))
    elif opcode == 0xE2:
        result.append(_u8(event.get("value"), f"{label}.value"))
    elif opcode == 0xE4:
        mode = _u8(event.get("mode"), f"{label}.mode")
        result.append(mode)
        if mode:
            result.extend(
                (
                    _u8(event.get("sequence"), f"{label}.sequence"),
                    _u8(event.get("position"), f"{label}.position"),
                    _u8(event.get("length"), f"{label}.length"),
                    _u8(event.get("step_frames"), f"{label}.step_frames"),
                )
            )
    elif opcode == 0xE5:
        result.extend(
            (
                _s8(event.get("psg_delta"), f"{label}.psg_delta"),
                _s8(event.get("fm_delta"), f"{label}.fm_delta"),
            )
        )
    elif opcode in (0xE6, 0xEC):
        result.append(_s8(event.get("delta"), f"{label}.delta"))
    elif opcode == 0xE8:
        result.append(_u8(event.get("frames"), f"{label}.frames"))
    elif opcode == 0xE9:
        result.extend(
            (
                _u8(event.get("operator_mask"), f"{label}.operator_mask"),
                _u8(event.get("pan_ams_pms"), f"{label}.pan_ams_pms"),
            )
        )
    elif opcode == 0xEA:
        result.append(_u8(event.get("ticks"), f"{label}.ticks"))
    elif opcode == 0xEB:
        result.append(_u8(event.get("value"), f"{label}.value"))
    elif opcode in (0xED, 0xEE):
        result.extend(
            (
                _u8(event.get("register"), f"{label}.register"),
                _u8(event.get("value"), f"{label}.value"),
            )
        )
    elif opcode in (0xEF, 0xF5):
        result.append(_u8(event.get("voice"), f"{label}.voice"))
    elif opcode == 0xF0:
        result.extend(
            (
                _u8(event.get("delay"), f"{label}.delay"),
                _u8(event.get("period"), f"{label}.period"),
                _s8(event.get("delta"), f"{label}.delta"),
                _u8(event.get("extent_x2"), f"{label}.extent_x2"),
            )
        )
    elif opcode == 0xF1:
        result.extend(
            (
                _u8(event.get("psg_value"), f"{label}.psg_value"),
                _u8(event.get("fm_value"), f"{label}.fm_value"),
            )
        )
    elif opcode == 0xF3:
        result.append(_u8(event.get("noise_latch"), f"{label}.noise_latch"))
    elif opcode == 0xF4:
        result.append(_u8(event.get("value"), f"{label}.value"))
    elif opcode == JUMP:
        result.extend(_branch_displacement(event.get("target"), address, 2, label))
    elif opcode == LOOP:
        result.extend(
            (
                _u8(event.get("slot"), f"{label}.slot"),
                _u8(event.get("count"), f"{label}.count"),
            )
        )
        result.extend(_branch_displacement(event.get("target"), address, 4, label))
    elif opcode == CALL:
        result.extend(_branch_displacement(event.get("target"), address, 2, label))
    elif opcode == 0xFA:
        result.append(_u8(event.get("multiplier"), f"{label}.multiplier"))
    elif opcode == 0xFB:
        result.append(_s8(event.get("semitones"), f"{label}.semitones"))
    elif opcode == 0xFE:
        indices = _sequence(event.get("indices"), f"{label}.indices")
        if len(indices) != 4:
            raise SoundBankError(f"{label}.indices must have four entries")
        result.extend(_u8(value, f"{label}.indices") for value in indices)
    elif opcode == NESTED:
        command = _text(event.get("command"), f"{label}.command")
        if command not in EXTENDED_COMMAND_SELECTORS:
            raise SoundBankError(f"{label} has unknown extended command {command!r}")
        selector = EXTENDED_COMMAND_SELECTORS[command]
        result.append(selector)
        if selector == 0:
            values = _sequence(
                event.get("operator_values"), f"{label}.operator_values"
            )
            if len(values) != 4:
                raise SoundBankError(
                    f"{label}.operator_values must have four entries"
                )
            result.extend(_u8(value, f"{label}.operator_values") for value in values)
        elif selector == 1:
            enabled = event.get("enabled")
            if not isinstance(enabled, bool):
                raise SoundBankError(f"{label}.enabled must be true or false")
            result.append(1 if enabled else 0)
        elif selector == 2:
            result.append(_u8(event.get("value"), f"{label}.value"))
        elif selector == 3:
            result.extend(
                (
                    _s8(event.get("fm_delta"), f"{label}.fm_delta"),
                    _s8(event.get("psg_delta"), f"{label}.psg_delta"),
                )
            )
    return bytes(result)


def _decode_voice(data: bytes, address: int) -> dict[str, object]:
    if len(data) != INSTRUMENT_SIZE:
        raise SoundBankError(f"voice at 0x{address:06X} is not 25 bytes")
    algorithm_feedback = data[0]
    operators = []
    for index in range(4):
        detune_multiple = data[1 + index]
        rate_attack = data[5 + index]
        am_decay = data[9 + index]
        decay2 = data[13 + index]
        sustain_release = data[17 + index]
        total_level = data[21 + index]
        operators.append(
            {
                "detune": (detune_multiple >> 4) & 7,
                "multiple": detune_multiple & 0x0F,
                "detune_multiple_unused_bit": bool(detune_multiple & 0x80),
                "rate_scale": rate_attack >> 6,
                "attack_rate": rate_attack & 0x1F,
                "rate_attack_unused_bit": bool(rate_attack & 0x20),
                "amplitude_modulation": bool(am_decay & 0x80),
                "decay_rate_1": am_decay & 0x1F,
                "am_decay_unused_bits": (am_decay >> 5) & 3,
                "decay_rate_2": decay2 & 0x1F,
                "decay_2_unused_bits": (decay2 >> 5) & 7,
                "sustain_level": sustain_release >> 4,
                "release_rate": sustain_release & 0x0F,
                "total_level": total_level & 0x7F,
                "total_level_unused_bit": bool(total_level & 0x80),
            }
        )
    return {
        "address": _hex(address, 6),
        "algorithm": algorithm_feedback & 7,
        "feedback": (algorithm_feedback >> 3) & 7,
        "b0_unused_bits": _hex(algorithm_feedback & 0xC0, 2),
        "operators": operators,
    }


def _encode_voice(value: object, expected_address: int, label: str) -> bytes:
    voice = _mapping(value, label)
    address = _number(voice.get("address"), f"{label}.address")
    if address != expected_address:
        raise SoundBankError(
            f"{label}.address is 0x{address:06X}, expected 0x{expected_address:06X}"
        )
    algorithm = _number(voice.get("algorithm"), f"{label}.algorithm")
    feedback = _number(voice.get("feedback"), f"{label}.feedback")
    b0_unused_bits = _u8(voice.get("b0_unused_bits"), f"{label}.b0_unused_bits")
    if not 0 <= algorithm <= 7 or not 0 <= feedback <= 7:
        raise SoundBankError(f"{label} algorithm and feedback must be 0..7")
    if b0_unused_bits & 0x3F:
        raise SoundBankError(f"{label}.b0_unused_bits may only use bits 6-7")
    operators = _sequence(voice.get("operators"), f"{label}.operators")
    if len(operators) != 4:
        raise SoundBankError(f"{label}.operators must have four entries")

    output = bytearray((algorithm | (feedback << 3) | b0_unused_bits,))
    parameter_rows = [[] for _ in range(6)]
    for index, operator_value in enumerate(operators):
        operator = _mapping(operator_value, f"{label}.operators[{index}]")
        amplitude_modulation = operator.get("amplitude_modulation")
        if not isinstance(amplitude_modulation, bool):
            raise SoundBankError(
                f"{label}.operators[{index}].amplitude_modulation must be boolean"
            )
        boolean_unused_fields = {}
        for name in (
            "detune_multiple_unused_bit",
            "rate_attack_unused_bit",
            "total_level_unused_bit",
        ):
            field = operator.get(name)
            if not isinstance(field, bool):
                raise SoundBankError(
                    f"{label}.operators[{index}].{name} must be boolean"
                )
            boolean_unused_fields[name] = field
        fields = {
            name: _number(operator.get(name), f"{label}.operators[{index}].{name}")
            for name in (
                "detune",
                "multiple",
                "rate_scale",
                "attack_rate",
                "decay_rate_1",
                "decay_rate_2",
                "sustain_level",
                "release_rate",
                "total_level",
                "am_decay_unused_bits",
                "decay_2_unused_bits",
            )
        }
        limits = {
            "detune": 7,
            "multiple": 15,
            "rate_scale": 3,
            "attack_rate": 31,
            "decay_rate_1": 31,
            "decay_rate_2": 31,
            "sustain_level": 15,
            "release_rate": 15,
            "total_level": 127,
            "am_decay_unused_bits": 3,
            "decay_2_unused_bits": 7,
        }
        for name, maximum in limits.items():
            if not 0 <= fields[name] <= maximum:
                raise SoundBankError(
                    f"{label}.operators[{index}].{name} must be 0..{maximum}"
                )
        parameter_rows[0].append(
            (fields["detune"] << 4)
            | fields["multiple"]
            | (
                0x80
                if boolean_unused_fields["detune_multiple_unused_bit"]
                else 0
            )
        )
        parameter_rows[1].append(
            (fields["rate_scale"] << 6) | fields["attack_rate"]
            | (0x20 if boolean_unused_fields["rate_attack_unused_bit"] else 0)
        )
        parameter_rows[2].append(
            (0x80 if amplitude_modulation else 0)
            | (fields["am_decay_unused_bits"] << 5)
            | fields["decay_rate_1"]
        )
        parameter_rows[3].append(
            (fields["decay_2_unused_bits"] << 5) | fields["decay_rate_2"]
        )
        parameter_rows[4].append(
            (fields["sustain_level"] << 4) | fields["release_rate"]
        )
        parameter_rows[5].append(
            fields["total_level"]
            | (0x80 if boolean_unused_fields["total_level_unused_bit"] else 0)
        )
    for row in parameter_rows:
        output.extend(row)
    return bytes(output)


def _block_aliases(rom: bytes) -> dict[int, list[str]]:
    aliases: dict[int, list[str]] = {}
    for table, count, command_base in (
        (SONG_TABLE, SONG_ENTRIES, 0x81),
        (EFFECT_TABLE, EFFECT_ENTRIES, 0xA0),
    ):
        for index in range(count):
            base = _longword(rom, table + index * 4)
            aliases.setdefault(base, []).append(_hex(command_base + index, 2))
    return aliases


def sound_payload_to_document(
    rom: bytes, blocks: tuple[SoundBlock, ...]
) -> dict[str, object]:
    """Convert the complete payload to a driver-aware editable document."""

    if not blocks:
        raise SoundBankError("cannot export an empty sound payload")
    aliases = _block_aliases(rom) if len(rom) >= DRIVER_TABLES_END else {}
    block_documents = []
    for block in blocks:
        starts = _stream_starts_and_contexts(rom, block)
        events = []
        cursor = block.prologue_end
        while cursor < block.instrument_table:
            context = starts.get(cursor)
            if context is None:
                events.append(
                    {
                        "address": _hex(cursor, 6),
                        "op": "padding",
                        "value": _hex(rom[cursor], 2),
                    }
                )
                cursor += 1
                continue
            event = {
                "address": _hex(cursor, 6),
                **_decode_stream_command(rom, cursor, context),
            }
            if context != "untyped":
                event["channel"] = context
            events.append(event)
            cursor += command_size(rom, cursor)

        descriptors = []
        for index, descriptor in enumerate(block.descriptors):
            channel = _descriptor_channel_kind(block, index, descriptor)
            if block.layout == "A":
                item: dict[str, object] = {
                    "channel": channel,
                    "stream": _hex(descriptor.stream, 6),
                    "initial_state_word": _hex(descriptor.fields[0], 4),
                }
                if descriptor.kind == "psg":
                    item["modulation_selector"] = descriptor.fields[1]
                    item["envelope_selector"] = descriptor.fields[2]
            else:
                flags_selector = descriptor.fields[0]
                item = {
                    "channel": channel,
                    "record_flags": _hex(flags_selector >> 8, 2),
                    "channel_selector": _hex(flags_selector & 0xFF, 2),
                    "stream": _hex(descriptor.stream, 6),
                    "initial_state_word": _hex(descriptor.fields[1], 4),
                }
            descriptors.append(item)

        header: dict[str, object]
        if block.layout == "A":
            header = {
                "channel_record_byte_2": _hex(rom[block.base + 4], 2),
                "tempo_divider": rom[block.base + 5],
            }
        else:
            header = {
                "channel_record_byte_2": _hex(rom[block.base + 2], 2),
            }
        voices = [
            _decode_voice(
                rom[
                    block.instrument_table
                    + index * INSTRUMENT_SIZE : block.instrument_table
                    + (index + 1) * INSTRUMENT_SIZE
                ],
                block.instrument_table + index * INSTRUMENT_SIZE,
            )
            for index in range(block.instrument_count)
        ]
        block_documents.append(
            {
                "base": _hex(block.base, 6),
                "end": _hex(block.end, 6),
                "bank_commands": aliases.get(block.base, []),
                "layout": "song" if block.layout == "A" else "effect",
                "instrument_table": _hex(block.instrument_table, 6),
                "header": header,
                "descriptors": descriptors,
                "stream_program": events,
                "voices": voices,
                "alignment": [
                    _hex(value, 2)
                    for value in rom[block.end - block.pad_size : block.end]
                ],
            }
        )
    return {
        "format": "gunstar-68000-sound-bank-v1",
        "rom_range": [_hex(blocks[0].base, 6), _hex(blocks[-1].end, 6)],
        "note_encoding": {
            "fm": "0x80=rest, 0x81..0xDF=semitone 1..95",
            "psg": "0x80=rest, 0x81..0xDF=semitone 0..94",
            "dac": "0x80=rest, 0x81..0xDF=Z80 sound command",
            "duration": "0x01..0x7F; omitted after a note to reuse prior duration",
        },
        "blocks": block_documents,
    }


def sound_payload_from_document(document_value: object) -> bytes:
    """Encode a sound-bank document without consulting the original ROM."""

    document = _mapping(document_value, "sound bank")
    if document.get("format") != "gunstar-68000-sound-bank-v1":
        raise SoundBankError("sound bank has an unsupported format")
    rom_range = _sequence(document.get("rom_range"), "sound bank.rom_range")
    if len(rom_range) != 2:
        raise SoundBankError("sound bank.rom_range must have two addresses")
    payload_start = _number(rom_range[0], "sound bank.rom_range[0]")
    payload_end = _number(rom_range[1], "sound bank.rom_range[1]")
    blocks = _sequence(document.get("blocks"), "sound bank.blocks")
    output = bytearray()
    expected_base = payload_start

    for block_index, block_value in enumerate(blocks):
        label = f"sound bank.blocks[{block_index}]"
        block = _mapping(block_value, label)
        base = _number(block.get("base"), f"{label}.base")
        end = _number(block.get("end"), f"{label}.end")
        instrument_table = _number(
            block.get("instrument_table"), f"{label}.instrument_table"
        )
        if base != expected_base or not base < instrument_table <= end:
            raise SoundBankError(
                f"{label} does not continue at 0x{expected_base:06X}"
            )
        layout = _text(block.get("layout"), f"{label}.layout")
        header = _mapping(block.get("header"), f"{label}.header")
        descriptors = _sequence(block.get("descriptors"), f"{label}.descriptors")
        prologue = bytearray(
            _relative_u16(instrument_table, base, f"{label}.instrument_table")
        )

        if layout == "song":
            non_psg = [
                descriptor
                for descriptor in descriptors
                if _mapping(descriptor, f"{label}.descriptors").get("channel")
                in {"dac", "fm"}
            ]
            psg = [
                descriptor
                for descriptor in descriptors
                if _mapping(descriptor, f"{label}.descriptors").get("channel")
                == "psg"
            ]
            if non_psg + psg != descriptors or not non_psg:
                raise SoundBankError(
                    f"{label} song descriptors must be DAC/FM followed by PSG"
                )
            if _mapping(non_psg[0], f"{label}.descriptors[0]").get("channel") != "dac":
                raise SoundBankError(f"{label} first song descriptor must be DAC")
            prologue.extend(
                (
                    _u8(len(non_psg), f"{label}.non_psg_descriptor_count"),
                    _u8(len(psg), f"{label}.psg_descriptor_count"),
                    _u8(
                        header.get("channel_record_byte_2"),
                        f"{label}.header.channel_record_byte_2",
                    ),
                    _u8(
                        header.get("tempo_divider"),
                        f"{label}.header.tempo_divider",
                    ),
                )
            )
            for descriptor_index, descriptor_value in enumerate(descriptors):
                descriptor = _mapping(
                    descriptor_value, f"{label}.descriptors[{descriptor_index}]"
                )
                stream = _number(
                    descriptor.get("stream"),
                    f"{label}.descriptors[{descriptor_index}].stream",
                )
                prologue.extend(
                    _relative_u16(
                        stream,
                        base,
                        f"{label}.descriptors[{descriptor_index}].stream",
                    )
                )
                prologue.extend(
                    struct.pack(
                        ">H",
                        _u16(
                            descriptor.get("initial_state_word"),
                            f"{label}.descriptors[{descriptor_index}].initial_state_word",
                        ),
                    )
                )
                if descriptor.get("channel") == "psg":
                    prologue.extend(
                        (
                            _u8(
                                descriptor.get("modulation_selector"),
                                f"{label}.descriptors[{descriptor_index}].modulation_selector",
                            ),
                            _u8(
                                descriptor.get("envelope_selector"),
                                f"{label}.descriptors[{descriptor_index}].envelope_selector",
                            ),
                        )
                    )
        elif layout == "effect":
            prologue.extend(
                (
                    _u8(
                        header.get("channel_record_byte_2"),
                        f"{label}.header.channel_record_byte_2",
                    ),
                    _u8(len(descriptors), f"{label}.descriptor_count"),
                )
            )
            for descriptor_index, descriptor_value in enumerate(descriptors):
                descriptor = _mapping(
                    descriptor_value, f"{label}.descriptors[{descriptor_index}]"
                )
                flags = _u8(
                    descriptor.get("record_flags"),
                    f"{label}.descriptors[{descriptor_index}].record_flags",
                )
                selector = _u8(
                    descriptor.get("channel_selector"),
                    f"{label}.descriptors[{descriptor_index}].channel_selector",
                )
                expected_channel = "psg" if selector & 0x80 else "fm"
                if descriptor.get("channel") != expected_channel:
                    raise SoundBankError(
                        f"{label}.descriptors[{descriptor_index}] channel disagrees "
                        "with its selector"
                    )
                stream = _number(
                    descriptor.get("stream"),
                    f"{label}.descriptors[{descriptor_index}].stream",
                )
                prologue.extend((flags, selector))
                prologue.extend(
                    _relative_u16(
                        stream,
                        base,
                        f"{label}.descriptors[{descriptor_index}].stream",
                    )
                )
                prologue.extend(
                    struct.pack(
                        ">H",
                        _u16(
                            descriptor.get("initial_state_word"),
                            f"{label}.descriptors[{descriptor_index}].initial_state_word",
                        ),
                    )
                )
        else:
            raise SoundBankError(f"{label}.layout must be song or effect")

        stream_start = base + len(prologue)
        stream_program = _sequence(
            block.get("stream_program"), f"{label}.stream_program"
        )
        stream_bytes = bytearray()
        expected_address = stream_start
        for event_index, event_value in enumerate(stream_program):
            event_label = f"{label}.stream_program[{event_index}]"
            event = _mapping(event_value, event_label)
            address = _number(event.get("address"), f"{event_label}.address")
            if address != expected_address:
                raise SoundBankError(
                    f"{event_label}.address is 0x{address:06X}, expected "
                    f"0x{expected_address:06X}"
                )
            encoded = _encode_stream_event(event, address)
            stream_bytes.extend(encoded)
            expected_address += len(encoded)
        if expected_address != instrument_table:
            raise SoundBankError(
                f"{label} stream program ends at 0x{expected_address:06X}, expected "
                f"instrument table 0x{instrument_table:06X}"
            )

        voices = _sequence(block.get("voices"), f"{label}.voices")
        voice_bytes = bytearray()
        for voice_index, voice in enumerate(voices):
            address = instrument_table + voice_index * INSTRUMENT_SIZE
            voice_bytes.extend(
                _encode_voice(voice, address, f"{label}.voices[{voice_index}]")
            )
        alignment = _sequence(block.get("alignment"), f"{label}.alignment")
        if len(alignment) not in (0, 1):
            raise SoundBankError(f"{label}.alignment may contain at most one byte")
        alignment_bytes = bytes(
            _u8(value, f"{label}.alignment") for value in alignment
        )
        encoded_block = bytes(prologue + stream_bytes + voice_bytes + alignment_bytes)
        if len(encoded_block) != end - base:
            raise SoundBankError(
                f"{label} encodes {len(encoded_block)} bytes, expected {end - base}"
            )
        output.extend(encoded_block)
        expected_base = end

    if expected_base != payload_end:
        raise SoundBankError(
            f"sound bank blocks end at 0x{expected_base:06X}, expected "
            f"0x{payload_end:06X}"
        )
    return bytes(output)


def _byte_lines(rom: bytes, start: int, end: int, *, per_line: int = 16) -> list[str]:
    """Emit a byte range as `dc.b` lines, preserving order exactly."""

    lines = []
    for offset in range(start, end, per_line):
        stop = min(offset + per_line, end)
        values = ",".join(f"${rom[address]:02X}" for address in range(offset, stop))
        lines.append(f"\tdc.b\t{values}")
    return lines


def _pointer(rom: bytes, address: int) -> int:
    """Read one absolute big-endian pointer with the module's normal diagnostics."""

    return _longword(rom, address)


def _pointer_count_from_first_target(
    rom: bytes, table: int, *, maximum: int, label: str
) -> int:
    """Use a table's first target to prove where its pointer array ends."""

    first = _pointer(rom, table)
    size = first - table
    if size <= 0 or size % 4:
        raise SoundBankError(
            f"{label} first target 0x{first:06X} does not follow its pointer table"
        )
    count = size // 4
    if count > maximum:
        raise SoundBankError(f"{label} has implausible pointer count {count}")
    return count


def _render_pointer_lines(
    rom: bytes,
    table: int,
    count: int,
    *,
    target_prefix: str | None = None,
    command_base: int | None = None,
) -> list[str]:
    """Render absolute pointers, using local labels where the targets are local."""

    lines: list[str] = []
    for index in range(count):
        target = _pointer(rom, table + index * 4)
        operand = f"{target_prefix}_{target:06X}" if target_prefix else f"${target:08X}"
        comment = (
            f"\t; command ${command_base + index:02X}" if command_base is not None else ""
        )
        lines.append(f"\tdc.l\t{operand}{comment}")
    return lines


def render_driver_tables_module(rom: bytes) -> str:
    """Render the sound driver's root directory and lookup/index tables.

    The two variable pointer counts are not magic constants: each first pointer
    lands immediately after its own pointer array. The fixed song/effect counts
    come from the command dispatcher's confirmed ranges.
    """

    if len(rom) < DRIVER_TABLES_END:
        raise SoundBankError("ROM ends before the sound driver tables")

    modulation_count = _pointer_count_from_first_target(
        rom,
        MODULATION_POINTER_TABLE,
        maximum=32,
        label="pitch modulation table",
    )
    modulation_data = MODULATION_POINTER_TABLE + modulation_count * 4
    if modulation_data != 0x068BF4:
        raise SoundBankError(
            f"pitch modulation data starts at unexpected 0x{modulation_data:06X}"
        )

    envelope_count = _pointer_count_from_first_target(
        rom,
        PSG_ENVELOPE_POINTER_TABLE,
        maximum=32,
        label="PSG envelope table",
    )
    envelope_data = PSG_ENVELOPE_POINTER_TABLE + envelope_count * 4
    if envelope_data != 0x068CD0:
        raise SoundBankError(
            f"PSG envelope data starts at unexpected 0x{envelope_data:06X}"
        )

    modulation_starts = sorted(
        {
            _pointer(rom, MODULATION_POINTER_TABLE + index * 4)
            for index in range(modulation_count)
        }
    )
    envelope_starts = sorted(
        {
            _pointer(rom, PSG_ENVELOPE_POINTER_TABLE + index * 4)
            for index in range(envelope_count)
        }
    )
    if modulation_starts[0] != modulation_data or modulation_starts[-1] >= PSG_ENVELOPE_POINTER_TABLE:
        raise SoundBankError("pitch modulation pointers escape their data range")
    if envelope_starts[0] != envelope_data or envelope_starts[-1] >= SONG_TABLE:
        raise SoundBankError("PSG envelope pointers escape their data range")

    config_names = (
        "command priority table",
        "first song block",
        "song pointer table",
        "sound-effect pointer table",
        "pitch modulation pointer table",
        "PSG envelope pointer table",
        "driver constant / RAM offset",
        "sound driver entry point",
    )
    lines = [
        GENERATED_MARKER,
        "; Regenerate with tools/generate_sound_payload_source.py.",
        ";",
        "; Lookup and bank-index data used by the 68000 sound driver. Pointer-table",
        "; sizes are established by their first target; the song and sound-effect",
        "; counts are established independently by the command dispatch ranges.",
        ";",
        "; The leading eight-longword directory has no identified direct reader.",
        "; Its pointed-to structures are named from their independently recovered",
        "; consumers; the $000000A0 field deliberately keeps a structural name.",
        f"; @module sound_driver_tables_068BB4 ${DRIVER_TABLES_START:06X} ${DRIVER_TABLES_END:06X}",
        "",
        f"\tphase\t${DRIVER_TABLES_START:08X}",
        "",
        f"; @region structured_data sound_driver_directory ${DRIVER_TABLES_START:06X} ${MODULATION_POINTER_TABLE:06X}",
        "SoundDriverDirectory:",
    ]
    for index, name in enumerate(config_names):
        value = _pointer(rom, DRIVER_TABLES_START + index * 4)
        lines.append(f"\tdc.l\t${value:08X}\t; +${index * 4:02X} {name}")

    lines.extend(
        [
            "",
            f"; @region pointer_table pitch_modulation_pointers ${MODULATION_POINTER_TABLE:06X} ${modulation_data:06X}",
            "PitchModulationPointers:",
            *_render_pointer_lines(
                rom,
                MODULATION_POINTER_TABLE,
                modulation_count,
                target_prefix="PitchModulation",
            ),
            "",
            f"; @region structured_data pitch_modulation_streams ${modulation_data:06X} ${PSG_ENVELOPE_POINTER_TABLE:06X}",
            "; Byte $A in a channel record is a one-based selector. sub_06592E reads",
            "; one signed pitch delta per frame; $80-$84 are stream-control commands.",
        ]
    )
    for index, start in enumerate(modulation_starts):
        end = (
            modulation_starts[index + 1]
            if index + 1 < len(modulation_starts)
            else PSG_ENVELOPE_POINTER_TABLE
        )
        lines.extend([f"PitchModulation_{start:06X}:", *_byte_lines(rom, start, end)])

    lines.extend(
        [
            "",
            f"; @region pointer_table psg_envelope_pointers ${PSG_ENVELOPE_POINTER_TABLE:06X} ${envelope_data:06X}",
            "PsgEnvelopePointers:",
            *_render_pointer_lines(
                rom,
                PSG_ENVELOPE_POINTER_TABLE,
                envelope_count,
                target_prefix="PsgEnvelope",
            ),
            "",
            f"; @region structured_data psg_envelopes ${envelope_data:06X} ${SONG_TABLE:06X}",
            "; Byte $B in a PSG channel record is a one-based selector. Values below",
            "; $80 are per-frame attenuation deltas and $83 terminates an envelope.",
        ]
    )
    for index, start in enumerate(envelope_starts):
        end = envelope_starts[index + 1] if index + 1 < len(envelope_starts) else SONG_TABLE
        lines.extend([f"PsgEnvelope_{start:06X}:", *_byte_lines(rom, start, end)])

    lines.extend(
        [
            "",
            f"; @region pointer_table song_pointer_table ${SONG_TABLE:06X} ${SONG_PRIORITY_TABLE:06X}",
            "SongPointerTable:",
            *_render_pointer_lines(
                rom, SONG_TABLE, SONG_ENTRIES, command_base=0x81
            ),
            "",
            f"; @region structured_data sound_command_priorities ${SONG_PRIORITY_TABLE:06X} ${EFFECT_TABLE:06X}",
            "SoundCommandPriorities:",
            "; Indexed by command-$81 in sub_065B86. The final byte is command $FA.",
            *_byte_lines(rom, SONG_PRIORITY_TABLE, EFFECT_TABLE),
            "",
            f"; @region pointer_table sound_effect_pointer_table ${EFFECT_TABLE:06X} ${DRIVER_TABLES_END:06X}",
            "SoundEffectPointerTable:",
            *_render_pointer_lines(
                rom, EFFECT_TABLE, EFFECT_ENTRIES, command_base=0xA0
            ),
            "",
            "\tdephase",
            "",
        ]
    )
    return "\n".join(lines)


def _decodes_as_whole_stream(rom: bytes, start: int, size: int) -> bool:
    """Report whether ``size`` bytes at ``start`` are exactly whole commands."""

    if size < 2:
        return False
    cursor = start
    last = None
    while cursor < start + size:
        try:
            step = command_size(rom, cursor)
        except SoundBankError:
            return False
        if cursor + step > start + size:
            return False
        last = rom[cursor]
        cursor += step
    # The run must end on a command that ends a stream, not merely fall off it.
    return last in (JUMP, RETURN, TERMINATOR)


def _classify_unreached(rom: bytes, unreached: tuple[int, ...]) -> tuple[UnreachedRun, ...]:
    """Group unreached bytes into maximal runs and name each run's static form.

    Nothing here decides ownership; it decides whether a byte the graph misses is
    a known filler form or something still unaccounted for. ``unexplained`` is
    what must be zero before this range can be reclassified.
    """

    runs: list[UnreachedRun] = []
    index = 0
    while index < len(unreached):
        stop = index
        while stop + 1 < len(unreached) and unreached[stop + 1] == unreached[stop] + 1:
            stop += 1
        start = unreached[index]
        size = stop - index + 1
        # A run may begin with separator filler before an unreferenced form, so
        # split those single bytes off rather than letting them widen the run.
        while size > 1 and rom[start] in (0xE3, 0x00):
            runs.append(UnreachedRun(start=start, size=1, classification="filler"))
            start += 1
            size -= 1
        payload = rom[start : start + size]
        if payload in (bytes((TERMINATOR,)), bytes((TERMINATOR, 0x00))):
            # An immediately-terminating stream, emitted per block whether or not
            # a descriptor selects it.
            classification = "empty_stream"
        elif payload in (b"\xe3", b"\x00"):
            # A single zero-operand command or zero byte between two sub-streams.
            classification = "filler"
        elif _decodes_as_whole_stream(rom, start, size):
            # A complete, well-formed stream that nothing points at: it decodes
            # command by command and its last command ends exactly at the run's
            # end, so it is a sub-stream left unreferenced rather than residue.
            classification = "unreferenced_stream"
        else:
            classification = "unexplained"
        runs.append(UnreachedRun(start=start, size=size, classification=classification))
        index = stop + 1
    return tuple(runs)


DEFAULT_ASSET_PATH = "assets/source/audio/sound_bank.json"
DEFAULT_GENERATED_PAYLOAD = "assets/generated/audio/sound_payload_069128.bin"


def _relative_asset(asset_path: str) -> str:
    """Rewrite a repo-relative asset path for a module two directories deep."""

    return f"../../{asset_path}"


def render_payload_module(
    rom: bytes,
    blocks: tuple[SoundBlock, ...],
    asset_path: str = DEFAULT_ASSET_PATH,
    generated_path: str = DEFAULT_GENERATED_PAYLOAD,
) -> str:
    """Render the short ASM bridge to the driver-aware developer asset."""

    if not blocks:
        raise SoundBankError("cannot render an empty payload")
    start = blocks[0].base
    end = blocks[-1].end
    cursor = start
    for block in blocks:
        if block.base != cursor:
            raise SoundBankError(
                f"payload has a gap at 0x{cursor:06X} before block 0x{block.base:06X}"
            )
        if stream_reachability(rom, block).unexplained:
            raise SoundBankError(
                f"block 0x{block.base:06X} contains unexplained stream bytes"
            )
        cursor = block.end
    lines = [
        GENERATED_MARKER,
        "; Regenerate with tools/generate_sound_payload_source.py.",
        ";",
        "; The 68000 driver's complete song and sound-effect bank. The editable",
        "; source is one driver-aware document containing bank aliases, channel",
        "; descriptors, typed notes/durations/control flow, and decomposed YM2612",
        "; voices. The resource pipeline encodes it without consulting the ROM.",
        ";",
        "; $F6/$F7/$F8 targets remain explicit graph edges. Unused YM2612 bits are",
        "; preserved as named fields rather than cleared. This binclude is generated",
        "; from that source and is not an extracted ROM slice.",
        f"; @module main_sound_bank_payload ${start:06X} ${end:06X}",
        f"; @developer_asset {asset_path} ${start:06X} ${end:06X}",
        "",
        f"; @region structured_data main_sound_bank_payload ${start:06X} ${end:06X}",
        f"\tphase\t${start:08X}",
        "",
        "SoundPayload_MainBank:",
        f'\tbinclude\t"{_relative_asset(generated_path)}",'
        f"$000000,${end - start:06X}",
        "",
        "\tdephase",
        "",
    ]
    return "\n".join(lines)
