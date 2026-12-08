"""Decode the word-oriented text scripts consumed by the ROM's text renderer."""

from __future__ import annotations

from dataclasses import dataclass
import json
from pathlib import Path


CONTROL_ARGUMENT_WORDS = {
    0xFFFA: 1,  # reset line offset and set the tilemap cursor
    0xFFFB: 0,  # advance the global line offset and pause
    0xFFFC: 2,  # call a 32-bit function pointer
    0xFFFD: 1,  # set delay and pause
    0xFFFE: 1,  # set the tilemap cursor
    0xFFFF: 0,  # terminate
}

_GLYPHS = {
    0x00: " ",
    **{0x01 + index: chr(ord("0") + index) for index in range(10)},
    **{0x0B + index: chr(ord("A") + index) for index in range(26)},
    0x25: "-",
    0x43: "?",
    0x44: "!",
    0x45: ",",
    0x46: "'",
    0x47: ".",
}


@dataclass(frozen=True)
class TextToken:
    """One word token and any immediate words consumed with it."""

    offset: int
    value: int
    arguments: tuple[int, ...] = ()

    @property
    def is_control(self) -> bool:
        return self.value in CONTROL_ARGUMENT_WORDS


@dataclass(frozen=True)
class TextScript:
    """One validated script, including its terminating ``0xFFFF`` word."""

    start: int
    end: int
    tokens: tuple[TextToken, ...]

    @property
    def text(self) -> str:
        """Return a conservative readable rendering of known glyph tokens."""

        lines: list[str] = []
        current: list[str] = []
        index = 0
        while index < len(self.tokens):
            token = self.tokens[index]
            if token.value == 0x807B:
                # The English bank uses two adjacent $807B tiles for the
                # rendered ellipsis seen in the opening-story trace.
                if (
                    index + 1 < len(self.tokens)
                    and self.tokens[index + 1].value == 0x807B
                ):
                    current.append("...")
                    index += 2
                    continue
                current.append("<$807B>")
                index += 1
                continue
            if token.value in (0xFFFA, 0xFFFE):
                if current:
                    lines.append("".join(current).rstrip())
                    current = []
                index += 1
                continue
            if token.value == 0xFFFB:
                if current:
                    lines.append("".join(current).rstrip())
                    current = []
                lines.append("")
                index += 1
                continue
            if token.is_control:
                index += 1
                continue
            # Match the whole word, not its low byte: the Japanese bank's kana
            # tiles live at $80xx-$82xx, so masking would render $8043 as the
            # Latin glyph that happens to sit at tile $43.
            glyph = _GLYPHS.get(token.value)
            current.append(glyph if glyph is not None else f"<${token.value:04X}>")
            index += 1
        if current:
            lines.append("".join(current).rstrip())
        return "\n".join(lines).strip()


@dataclass(frozen=True)
class TextScriptIndexEntry:
    """One parallel Japanese/English text-table entry."""

    index: int
    selector: int
    name: str
    japanese: TextScript
    english: TextScript
    japanese_relation: str
    english_relation: str


@dataclass(frozen=True)
class TextObjectSiteEvidence:
    """One confirmed caller-to-selector relationship exported by Ghidra."""

    selector: int
    script_name: str
    caller: str
    call: int


# Names describe visible purpose/content only. They do not claim ownership by a
# particular object or game-state until a static or dynamic caller is found.
TEXT_SCRIPT_NAMES = (
    "player_selection_instructions",
    "return_to_stage_select",
    "player_selection_instructions_repeat",
    "weapon_selection_instructions",
    "shot_variant_and_weapon_selection",
    "stage_selection_prompt",
    "ancient_ruins_mission_briefing",
    "underground_mine_mission_briefing",
    "flying_battleship_mission_briefing",
    "dice_maze_mission_briefing",
    "spaceship_controls_part_1",
    "spaceship_controls_part_2",
    "player_1_satellite_control",
    "player_2_satellite_control",
    "free_shot_variant_prompt",
    "fixed_shot_variant_prompt",
    "force_weapon_description",
    "lightning_weapon_description",
    "chaser_weapon_description",
    "flame_weapon_description",
    "ancient_ruins_stage_description",
    "underground_mine_stage_description",
    "flying_battleship_stage_description",
    "dice_maze_stage_description",
    "rescue_plea",
    "yellow_kidnapped",
    "smashers_challenge",
    "save_yellow_appeal",
    "save_yellow_appeal_repeat",
    "stop_him",
    "journey_ends",
    "destructor_awakening",
    "earth_under_control",
    "opening_story_forest",
    "opening_story_creator",
    "opening_story_professor",
    "opening_story_professor_tail",
    "ending_destructor",
    "ending_scream",
    "ending_no_weapons",
    "ending_green_apology",
    "ending_green_amends_part_1",
    "ending_green_amends_part_2",
    "ending_green_farewell",
)


def _script_relation(
    start: int, previous: tuple[TextScript, ...]
) -> str:
    for index, script in enumerate(previous):
        if start == script.start:
            return f"duplicate of index {index}"
        if script.start < start < script.end:
            return f"tail of index {index}"
    return "root"


def decode_text_script_index(
    rom: bytes,
    *,
    japanese_table: int = 0x00C96C,
    english_table: int = 0x00D73E,
) -> tuple[TextScriptIndexEntry, ...]:
    """Decode and validate the ROM's 44-entry parallel language tables."""

    count = len(TEXT_SCRIPT_NAMES)
    table_size = count * 4
    for name, address in (
        ("Japanese", japanese_table),
        ("English", english_table),
    ):
        if address < 0 or address + table_size > len(rom) or address % 2:
            raise ValueError(f"invalid {name} text pointer table at 0x{address:06X}")

    japanese_scripts: list[TextScript] = []
    english_scripts: list[TextScript] = []
    entries: list[TextScriptIndexEntry] = []
    for index, semantic_name in enumerate(TEXT_SCRIPT_NAMES):
        offset = index * 4
        japanese_start = int.from_bytes(
            rom[japanese_table + offset : japanese_table + offset + 4], "big"
        )
        english_start = int.from_bytes(
            rom[english_table + offset : english_table + offset + 4], "big"
        )
        japanese_relation = _script_relation(
            japanese_start, tuple(japanese_scripts)
        )
        english_relation = _script_relation(english_start, tuple(english_scripts))
        japanese = decode_text_script(rom, japanese_start)
        english = decode_text_script(rom, english_start)
        entries.append(
            TextScriptIndexEntry(
                index,
                offset,
                semantic_name,
                japanese,
                english,
                japanese_relation,
                english_relation,
            )
        )
        japanese_scripts.append(japanese)
        english_scripts.append(english)
    return tuple(entries)


def _assembly_name(name: str) -> str:
    return "".join(part.capitalize() for part in name.split("_"))


def render_text_pointer_module(
    entries: tuple[TextScriptIndexEntry, ...],
    *,
    language: str,
    table_start: int,
    scripts_are_source: bool = False,
) -> str:
    """Render one exact pointer table without embedding script payload bytes.

    `scripts_are_source` says the bank the table points into has been recovered as
    assembly, so the script symbols are real labels defined there. The table then
    declares them `@external` instead of defining them itself; defining both would
    be a double definition in the full-ROM build.
    """

    if language not in {"japanese", "english"}:
        raise ValueError("language must be 'japanese' or 'english'")
    if not entries:
        raise ValueError("text script index must not be empty")
    table_end = table_start + len(entries) * 4
    title = language.capitalize()
    module_name = f"text_script_pointer_table_{language}"
    region_name = f"opening_text_pointer_table_{language}"
    definition = "; @external {symbol} ${address:06X}" if scripts_are_source else (
        "{symbol}\tequ\t${address:06X}"
    )
    lines = [
        "; GENERATED FILE - DO NOT EDIT.",
        "; Semantic names describe script content; payload bytes remain ROM-backed.",
        f"; @module {module_name} ${table_start:06X} ${table_end:06X}",
    ]
    if not scripts_are_source:
        lines.append("")
    for entry in entries:
        script = getattr(entry, language)
        symbol = f"TextScript_{title}_{_assembly_name(entry.name)}"
        lines.append(definition.format(symbol=symbol, address=script.start))
    lines.extend(
        (
            "",
            f"; @region pointer_table {region_name} "
            f"${table_start:06X} ${table_end:06X}",
            f"\tphase\t${table_start:06X}",
            "",
            f"TextScriptPointerTable_{title}:",
        )
    )
    for entry in entries:
        symbol = f"TextScript_{title}_{_assembly_name(entry.name)}"
        relation = getattr(entry, f"{language}_relation")
        lines.append(
            f"\tdc.l\t{symbol}\t; selector ${entry.selector:02X}, {relation}"
        )
    lines.extend(("", "\tdephase", ""))
    return "\n".join(lines)


def load_text_object_sites(path: Path) -> tuple[TextObjectSiteEvidence, ...]:
    """Load only confirmed, semantically indexed Ghidra caller evidence."""

    try:
        lines = path.read_text(encoding="utf-8").splitlines()
    except OSError as error:
        raise ValueError(f"cannot read text-object evidence {path}: {error}") from error
    sites: list[TextObjectSiteEvidence] = []
    for line_number, line in enumerate(lines, 1):
        if not line.strip():
            continue
        try:
            record = json.loads(line)
        except json.JSONDecodeError as error:
            raise ValueError(
                f"{path}:{line_number}: invalid JSON: {error.msg}"
            ) from error
        if (
            not isinstance(record, dict)
            or record.get("record") not in {
                "text_object_site",
                "text_object_helper_call",
            }
        ):
            raise ValueError(f"{path}:{line_number}: invalid text-object record")
        if record.get("confidence") != "confirmed":
            continue
        selector = record.get("selector")
        caller = record.get("caller", record.get("function"))
        call_text = record.get("call", record.get("anchor"))
        if (
            not isinstance(selector, int)
            or selector % 4
            or not 0 <= selector < len(TEXT_SCRIPT_NAMES) * 4
            or not isinstance(caller, str)
            or not isinstance(call_text, str)
        ):
            raise ValueError(
                f"{path}:{line_number}: malformed confirmed text-object site"
            )
        try:
            call = int(call_text, 0)
        except ValueError as error:
            raise ValueError(
                f"{path}:{line_number}: invalid call address {call_text!r}"
            ) from error
        sites.append(
            TextObjectSiteEvidence(
                selector,
                TEXT_SCRIPT_NAMES[selector // 4],
                caller,
                call,
            )
        )
    return tuple(sorted(sites, key=lambda site: (site.selector, site.call)))


def load_runtime_text_sites(
    paths: tuple[Path, ...],
    entries: tuple[TextScriptIndexEntry, ...],
) -> tuple[TextObjectSiteEvidence, ...]:
    """Import dynamically observed selector/table resolutions from traces."""

    sites: set[TextObjectSiteEvidence] = set()
    for path in paths:
        try:
            lines = path.read_text(encoding="utf-8").splitlines()
        except OSError as error:
            raise ValueError(f"cannot read runtime text evidence {path}: {error}") from error
        for line_number, line in enumerate(lines, 1):
            if not line.strip():
                continue
            try:
                record = json.loads(line)
            except json.JSONDecodeError as error:
                raise ValueError(
                    f"{path}:{line_number}: invalid JSON: {error.msg}"
                ) from error
            if not isinstance(record, dict):
                raise ValueError(f"{path}:{line_number}: trace record must be an object")
            if record.get("event") != "text_script_selected":
                continue
            selector = record.get("selector")
            script = record.get("script")
            state = record.get("game_state")
            substate = record.get("substate")
            pc = record.get("pc")
            if (
                not isinstance(selector, int)
                or selector % 4
                or not 0 <= selector < len(entries) * 4
                or not isinstance(script, int)
                or not isinstance(state, int)
                or not isinstance(substate, int)
                or not isinstance(pc, int)
            ):
                # Older traces did not record state context. They remain valid
                # raw evidence but cannot establish an owning game state.
                continue
            entry = entries[selector // 4]
            if script not in {entry.japanese.start, entry.english.start}:
                raise ValueError(
                    f"{path}:{line_number}: selector 0x{selector:02X} "
                    f"resolved to unexpected script 0x{script:06X}"
                )
            sites.add(
                TextObjectSiteEvidence(
                    selector,
                    entry.name,
                    f"runtime game state ${state:04X} substate ${substate:04X}",
                    pc,
                )
            )
    return tuple(sorted(sites, key=lambda site: (site.selector, site.caller)))


def decode_text_script(
    rom: bytes, start: int, *, max_words: int = 4096
) -> TextScript:
    """Decode one script without guessing past malformed or unterminated data."""

    if start < 0 or start >= len(rom) or start % 2:
        raise ValueError(f"invalid text-script start 0x{start:06X}")
    if max_words <= 0:
        raise ValueError("max_words must be positive")
    cursor = start
    tokens: list[TextToken] = []
    words_read = 0
    while words_read < max_words:
        if cursor + 2 > len(rom):
            raise ValueError(f"text script at 0x{start:06X} exceeds the ROM")
        offset = cursor
        value = int.from_bytes(rom[cursor : cursor + 2], "big")
        cursor += 2
        words_read += 1
        argument_count = CONTROL_ARGUMENT_WORDS.get(value, 0)
        if words_read + argument_count > max_words:
            break
        if cursor + argument_count * 2 > len(rom):
            raise ValueError(
                f"text control 0x{value:04X} at 0x{offset:06X} "
                "has truncated arguments"
            )
        arguments = tuple(
            int.from_bytes(rom[cursor + index * 2 : cursor + index * 2 + 2], "big")
            for index in range(argument_count)
        )
        cursor += argument_count * 2
        words_read += argument_count
        tokens.append(TextToken(offset, value, arguments))
        if value == 0xFFFF:
            return TextScript(start, cursor, tuple(tokens))
    raise ValueError(
        f"text script at 0x{start:06X} has no terminator within {max_words} words"
    )
