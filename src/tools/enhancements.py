"""Optional enhancement switches and the source view each one selects.

The GNU sources carry every enhancement inside ``.if GH_*`` blocks (see
``asm/gnu/enhancements.inc``). Tools that read the sources as text must look
at one build mode at a time; otherwise a label defined in both the ``.if`` and
the ``.else`` branch would look like two definitions.
"""

from __future__ import annotations

import re
from typing import Mapping

# Original-game bug fixes: CLI name -> what the fix changes. Each one is the
# assembler switch GH_FIX_<NAME> (upper case, "-" -> "_"); asm/gnu/enhancements.inc
# lists the same switches.
BUG_FIXES = {
    "expert-rank": "Expert publishes its enemy reaction bonus like the other levels",
    "title-menu-fade": "the title menu ignores directions once a choice is confirmed",
    "options-exit-fade": "leaving OPTIONS ignores directions during the fade",
    "stage-select-2p": "two players pressing a direction in one frame move the stage cursor once",
    "weapon-mode-a": "pressing A only resets the attack when the weapon mode actually changes",
    "hang-wall-contact": "a hanging player's upper right probe records the wall contact",
    "finale-2p-tracking": "an active P2 no longer moves the finale tracking object twice",
    "seven-force-cleanup": "Seven Force retires its twenty reveal successors, not one extra record",
    "placement-eviction": "spawn eviction searches the placement window, not the record after it",
    "orbit-spawn-failure": "a failed orbit child spawn no longer retires an unrelated record",
    "papaya-score": "breaking the Papaya Dance arc meter awards its 64 points",
    "shared-score": "both players get the full award when they share credit for a kill",
    "pool-bound": "record pool searches stop at the pool end before probing",
    "sprite-cache-full": "a sprite cut off by a full SAT uploads its tiles on the next frame",
    "sound-test-stop": "B in the sound test also cancels a sound still waiting to start",
    "pickup-share": "P2 can pick up an item P1 is standing on without picking it up",
}


def fix_switch(name: str) -> str:
    return "GH_FIX_" + name.upper().replace("-", "_")


# Text language: GH_LANGUAGE value by --language name ("auto" follows the console).
LANGUAGES = {"auto": 0, "english": 1, "japanese": 2}

SWITCHES = ("GH_OPTIMIZE", "GH_HD_PCM", "GH_PER_STAGE_SAMPLES", "GH_PRACTICE", "GH_REGION_FREE", "GH_LANGUAGE",
            "GH_EXTRA_CONTROLS", "GH_SAVE_SETTINGS", "GH_PAL_TEMPO", "GH_RELOCATED",
            *map(fix_switch, BUG_FIXES))
VANILLA = {name: 0 for name in SWITCHES}
ALL_ENABLED = {name: 1 for name in SWITCHES}

_IF_RE = re.compile(r"^\s*\.if(?P<kind>eq|ne|def|ndef)?\s+(?P<expr>.*?)\s*(?:/\*.*)?$")
_ELSE_RE = re.compile(r"^\s*\.else\b")
_ENDIF_RE = re.compile(r"^\s*\.endif\b")
_SWITCH_RE = re.compile(r"\bGH_[A-Z0-9_]+\b")
_EXPR_RE = re.compile(r"^[\sA-Z0-9_()=!<>&|]*$")


def _evaluate(kind: str | None, expr: str, defines: Mapping[str, int]) -> bool | None:
    """Return the branch taken for a GH_* condition, or None if it is not one."""

    names = _SWITCH_RE.findall(expr)
    if not names or not _EXPR_RE.match(expr):
        return None
    if kind in ("def", "ndef"):
        return (expr.strip() in defines) == (kind == "def")
    python = expr.replace("&&", " and ").replace("||", " or ")
    python = _SWITCH_RE.sub(lambda match: str(int(defines.get(match.group(0), 0))), python)
    try:
        value = int(eval(python, {"__builtins__": {}}, {}))  # digits and operators only
    except (SyntaxError, TypeError, ValueError, NameError) as error:
        raise ValueError(f"unsupported enhancement condition {expr!r}") from error
    if kind == "eq":
        return value == 0
    return value != 0


def select_source(text: str, defines: Mapping[str, int]) -> str:
    """Blank the lines a build with ``defines`` does not assemble.

    Line numbers are preserved. Only conditions on GH_* switches are resolved;
    any other ``.if`` keeps both branches, as an assembler-agnostic reader would.
    """

    stack: list[tuple[bool | None, bool]] = []  # (taken branch or None, else seen)
    out: list[str] = []
    for line in text.splitlines(keepends=True):
        active = all(taken is not False for taken, _ in stack)
        match = _IF_RE.match(line)
        if match is not None:
            stack.append((_evaluate(match.group("kind"), match.group("expr"), defines), False))
            out.append(line if active else _blank(line))
            continue
        if _ELSE_RE.match(line) and stack:
            taken, _ = stack.pop()
            stack.append((None if taken is None else not taken, True))
            out.append(line if all(t is not False for t, _ in stack[:-1]) else _blank(line))
            continue
        if _ENDIF_RE.match(line) and stack:
            stack.pop()
            out.append(line if active else _blank(line))
            continue
        out.append(line if active else _blank(line))
    if stack:
        raise ValueError("unterminated .if block")
    return "".join(out)


def _blank(line: str) -> str:
    return line[len(line.rstrip("\r\n")):]
