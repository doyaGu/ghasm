"""Optional enhancement switches and the source view each one selects.

The GNU sources carry every enhancement inside ``.if GH_*`` blocks (see
``asm/gnu/enhancements.inc``). Tools that read the sources as text must look
at one build mode at a time; otherwise a label defined in both the ``.if`` and
the ``.else`` branch would look like two definitions.
"""

from __future__ import annotations

import re
from typing import Mapping

SWITCHES = ("GH_OPTIMIZE", "GH_HD_PCM", "GH_PER_STAGE_SAMPLES")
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
