"""MAME checks for the practice menu (``--practice``).

The start points come from the start lists in ``extra/practice/practice.s``, so
a new start is checked without touching this file. Every run boots a practice
ROM, opens the practice menu, writes the menu settings into RAM and presses
Start, then plays with scripted input:

``load``      every start point. Holding Right and B with infinite vitality,
              the game must stay in gameplay for ``LOAD_UPDATES`` game updates.
              The start state ``ENTRY_UPDATES`` updates in (stage, scene step,
              cameras, player position, auxiliary record) must be the same in
              the vanilla and the optimized code, since the practice setup code
              differs between the two layouts. Later state is not compared: the
              random state advances on every VBlank, loads included, and the
              optimized code loads faster. Every start after a stage's first
              must also enter in a different state from that first start,
              so a start that ignores its setup is caught too.
``clear``     every boss start. The bosses are forced down while P1 walks right
              and fires; the fight must end (see ``BOSS_STARTS``).
``continue``  a few boss starts. Normal vitality, P1 is left with 1 vitality
              and walks into the fight; after the game over, CONTINUE must
              bring back the same stage at the same scene step.
``replay``    REPLAY (see ``REPLAY_RUNS``), in three MAME sessions that share
              SRAM: PLAY with empty SRAM must be refused; RECORD plays two
              players on 6-button pads with random buttons, a pause with
              single steps, then B+C back to the menu; after a reboot, PLAY
              with other menu rows, SHOT CHANGE / 6 BUTTON off and a scrambled
              random state must repeat the recorded game exactly: the same
              number of game updates and the same per-update state (random
              state, both players' position and vitality, camera, scene step).

Game updates are counted with a MAME write tap on ``SceneFrameCounter``, which
the gameplay loop advances once per update, so slowdown in the vanilla code
does not shift where the state is sampled. Right and B are held from before the
stage loads, so the first update sees them in both layouts.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re
from typing import Mapping, Sequence

from tools.bug_fix_checks import evaluate

LOAD_UPDATES = 900
ENTRY_UPDATES = 10
CLEAR_FRAMES = 24000
CONTINUE_FRAMES = 16000

# Boss starts: with the bosses forced down, the fight must end. It has ended when
# the stage's scene step reaches the value given here (the step the stage script
# moves to once that fight is over), or when the stage clears back to the
# practice menu (None: only the stage clear counts). A scripted player cannot
# finish every stage after its boss, so the step is the usual test. Guard Device
# is left out: forcing its parts down does not end that fight.
BOSS_STARTS = {
    "Text_PapayaDance": 0x0C, "Text_BravooMan": 0x40, "Text_PinkyRoader": 0x58,
    "Text_SevenForce": 0x58, "Text_SoldierForce": 0x58, "Text_TigerForce": 0x58, "Text_CrabForce": 0x58,
    "Text_BlasterForce": 0x58, "Text_TailsForce": 0x58, "Text_UrchinForce": 0x58, "Text_EagleForce": 0x58,
    "Text_SpinCarrier": 0x2C, "Text_SwappingReg": None, "Text_SmashDaisaku": None,
    "Text_PinkLobster": 0x14, "Text_Orange": 0x20, "Text_BlackFly": 0x24, "Text_Green": None,
    "Text_GoldenSilver": None,
}
# Boss starts whose CONTINUE is checked (stage list name, start text).
CONTINUE_STARTS = (("Practice_StartsMine", "Text_SoldierForce"), ("Practice_StartsBattleship", "Text_SmashDaisaku"),
                   ("Practice_StartsFinal", "Text_PinkLobster"), ("Practice_StartsFinal", "Text_BlackFly"))

# (start list, start text, SPEED row): a stage opening, a boss start at half
# speed, and a Seven Force form at quarter speed.
REPLAY_RUNS = (("Practice_StartsRuins", "Text_Opening", 0), ("Practice_StartsRuins", "Text_PapayaDance", 1),
               ("Practice_StartsMine", "Text_TigerForce", 2))
REPLAY_FRAMES = 3000
REPLAY_PASSES = ("refuse", "record", "play")
# 6-button pads in both ports, for X/Y/Z/MODE.
REPLAY_OPTIONS = ("-ctrl1", "md6button", "-ctrl2", "md6button")

FINGERPRINT = ("stage", "step", "camx", "camy", "p1x", "p1y", "aux")


@dataclass(frozen=True)
class Start:
    stage: int          # Row_Stage value
    index: int          # Row_Start value
    stage_list: str     # e.g. Practice_StartsMine
    text: str           # e.g. Text_SevenForce

    @property
    def name(self) -> str:
        return f"{self.stage_list.removeprefix('Practice_Starts').lower()}-{self.index}-" \
               f"{self.text.removeprefix('Text_').lower()}"


@dataclass(frozen=True)
class Run:
    mode: str           # load / clear / continue / replay
    start: Start
    speed: int = 0      # SPEED row (replay runs)

    @property
    def name(self) -> str:
        return f"{self.mode}-{self.start.name}"


def parse_starts(source: str) -> list[Start]:
    """Every start entry of every stage, in menu order."""
    order = re.search(r"^Practice_StartLists:\s*\n((?:\s*\.4byte[^\n]*\n)+)", source, re.M)
    if not order:
        raise ValueError("Practice_StartLists not found")
    lists = re.findall(r"Practice_Starts\w+", order.group(1))
    starts = []
    for stage, label in enumerate(lists):
        block = re.search(rf"^{label}:\s*\n\s*\.2byte\s+(\d+)\s*\n((?:\s*start_entry[^\n]*\n)+)", source, re.M)
        if not block:
            raise ValueError(f"{label} not found")
        texts = re.findall(r"start_entry\s+(\w+)", block.group(2))
        if len(texts) != int(block.group(1)):
            raise ValueError(f"{label}: count {block.group(1)} but {len(texts)} entries")
        starts += [Start(stage, index, label, text) for index, text in enumerate(texts)]
    return starts


def runs(starts: Sequence[Start]) -> list[Run]:
    out = [Run("load", s) for s in starts]
    out += [Run("clear", s) for s in starts if s.text in BOSS_STARTS]
    wanted = set(CONTINUE_STARTS)
    out += [Run("continue", s) for s in starts if (s.stage_list, s.text) in wanted]
    out += [Run("replay", s, speed) for stage_list, text, speed in REPLAY_RUNS
            for s in starts if (s.stage_list, s.text) == (stage_list, text)]
    return out


_LUA = r'''
local mem = manager.machine.devices[":maincpu"].spaces["program"]
local pad = manager.machine.ioport.ports[":ctrl1:mdpad:PAD"]
local function key(n, v) pad.fields[n]:set_value(v) end
local function r8(a) return mem:read_u8(a) end
local function r16(a) return mem:read_u16(a) end
local function w8(a, v) mem:write_u8(a, v) end
local function w16(a, v) mem:write_u16(a, v) end
local GS, SUB, SFC = {GameStateTableOffset}, {GameStateSubstate}, {SceneFrameCounter}
local P1, AUX = {Player1Record}, {AuxiliaryObjectRecord}
local VIT = {recVitality}
local MODE, LIMIT, UPDATES, EXPECT = "@MODE@", @LIMIT@, @UPDATES@, @EXPECT@
local frame, phase, t, ticks, n, base = 0, "title", 0, 0, 0, ""
local function out(k, v) print(string.format("RESULT %s=%X", k, v)) end
local function finish(code) out("status", code) manager.machine:exit() end
local function updates() return ticks end
local function fingerprint(prefix)
  out(prefix .. "stage", r16({StageSelectionOffset}))
  out(prefix .. "step", r16({ScenePrimarySequenceStep}))
  out(prefix .. "camx", r16({SceneCamera_PlaneA_X}))
  out(prefix .. "camy", r16({SceneCamera_PlaneA_Y}))
  out(prefix .. "p1x", r16(P1 + {recScreenX}))
  out(prefix .. "p1y", r16(P1 + {recScreenY}))
  out(prefix .. "aux", r16(AUX))
end
-- count gameplay updates exactly: the gameplay loop adds 1 to SceneFrameCounter at the end of each update
sfc_tap = mem:install_write_tap(SFC, SFC + 1, "practice-check", function(offset, data, mask)
  if r16(GS) == {GameState_Gameplay} then
    ticks = ticks + 1
    -- sample here, at the end of an update: at frame end a heavy update may still be running
    if MODE == "load" and ticks == {ENTRY} then fingerprint("") end
    if MODE == "continue" and phase == "play" and ticks == 120 then
      -- a player only dies from a hit that lands, so go to the game-over state directly
      fingerprint("first_"); w16(GS, {GameState_GameOver}); w16(SUB, 0)
    end
  end
end)
-- every 30 frames any record with vitality above 1 gets 1, so one shot ends it;
-- every 300 frames records still above 1 get -1, for parts the shots cannot reach
local function kill(hard)
  local function hit(a)
    local v = r16(a + VIT)
    if r16(a) ~= 0 and v < 0x8000 and (v > 1 or hard) then w16(a + VIT, hard and 0xFFFF or 1) end
  end
  for a = {MainObjectPoolStart}, {MainObjectPoolEnd-ObjectRecordSize}, {ObjectRecordSize} do hit(a) end
  hit(AUX)
end
emu.register_frame_done(function()
  frame = frame + 1
  if frame > LIMIT then fingerprint("stuck_") out("stuck_gs", r16(GS)) out("stuck_p1vit", r16(P1 + VIT)) finish(0xEE) return end
  if phase == "title" then
    -- tap Start until the title menu is up, then Up (to PRACTICE, the last item) and Start
    if r16(GS) == {GameState_TitleMenu} and r16({GameStateAuxiliaryState}) == 4 then
      t = t + 1
      key("P1 Start", 0)
      if t == 30 then key("P1 Up", 1) elseif t == 34 then key("P1 Up", 0)
      elseif t == 40 then key("P1 Start", 1) elseif t == 44 then key("P1 Start", 0); t = 0; phase = "menu" end
    else
      key("P1 Start", (frame % 30) < 4 and 1 or 0)
    end
  elseif phase == "menu" then
    if t > 0 or (r16(GS) == {GameState_Practice} and r16(SUB) == {Phase_Run}) then
      t = t + 1
      if t == 20 then
        local s = {Practice_Settings}
        w8(s + {Row_Stage}, @STAGE@); w8(s + {Row_Start}, @START@); w8(s + {Row_Players}, 0)
        w8(s + {Row_Vitality}, @VITALITY@); w8(s + {Row_Speed}, 0)
        key("P1 Start", 1)
      elseif t == 26 then key("P1 Start", 0); key("P1 Right", 1); key("P1 B", 1); phase = "enter" end
    end
  elseif phase == "enter" then
    if r16(GS) == {GameState_Gameplay} then phase = "play"
    else mem:write_u32({RandomState}, 0x2A6D365A) end  -- same seed in both layouts, however long the load
  elseif phase == "play" then
    if MODE == "load" then
      if r16(GS) ~= {GameState_Gameplay} then out("left", r16(GS)) finish(0xE1) return end
      if updates() >= UPDATES then finish(1) end
    elseif MODE == "clear" then
      n = n + 1
      key("P1 A", (n % 8) < 4 and 1 or 0)
      key("P1 B", (n % 40) < 12 and 1 or 0)
      if n % 300 == 150 then kill(true) elseif n % 30 == 0 then kill(false) end
      if r16(GS) == {GameState_Practice} then out("frame", frame) finish(1) return end
      if EXPECT >= 0 and r16({ScenePrimarySequenceStep}) == EXPECT then out("frame", frame) finish(1) return end
      if r16(GS) == {GameState_GameOver} then finish(0xE2) return end
    else -- continue
      if r16(GS) == {GameState_GameOver} then key("P1 Right", 0); key("P1 B", 0); phase = "dead"; n = 0 end
    end
  elseif phase == "dead" then
    -- tap Start on the CONTINUE screen; stop once it leaves, so no press reaches the stage
    n = n + 1
    if r16(GS) == {GameState_GameOver} then key("P1 Start", (n % 20) < 10 and 1 or 0)
    else key("P1 Start", 0) end
    if r16(GS) == {GameState_Gameplay} then ticks = 0; phase = "again" end
  elseif phase == "again" then
    if updates() >= 120 then fingerprint("again_") finish(1) end
  end
end)
'''


_REPLAY_LUA = r'''
local mem = manager.machine.devices[":maincpu"].spaces["program"]
local p1 = manager.machine.ioport.ports[":ctrl1:md6button:PAD"]
local p2 = manager.machine.ioport.ports[":ctrl2:md6button:PAD"]
local function key(port, n, v) port.fields[n]:set_value(v) end
local function r8(a) return mem:read_u8(a) end
local function r16(a) return mem:read_u16(a) end
local function w8(a, v) mem:write_u8(a, v) end
local GS, SUB, SFC, SET, MM = {GameStateTableOffset}, {GameStateSubstate}, {SceneFrameCounter}, {Practice_Settings}, {Movie_Mode}
local P1, P2, RCF, XC = {Player1Record}, {Player2Record}, {RuntimeControlFlags}, {ExtraControls_Ram}
local PASS, FRAMES = "@PASS@", @FRAMES@
local frame, phase, t, n, seed, ticks, hash = 0, "title", 0, 0, 12345, 0, 0
local BUTTONS = "Up Down Left Right A B C X Y Z Mode Start"
local function out(k, v) print(string.format("RESULT %s=%X", k, v)) end
local function finish(code) out("status", code) out("ticks", ticks) out("hash", hash) manager.machine:exit() end
local function rnd() seed = (seed * 1103515245 + 12345) % 2147483648; return seed end
local function mix(v) hash = (hash * 31 + v) % 4294967296 end
-- one entry per game update, at the end of the update (SceneFrameCounter write)
sfc_tap = mem:install_write_tap(SFC, SFC + 1, "practice-replay", function(offset, data, mask)
  if phase == "game" and r16(GS) == {GameState_Gameplay} then
    ticks = ticks + 1
    mix(mem:read_u32({RandomState})); mix(r16({SceneCamera_PlaneA_X})); mix(r16({ScenePrimarySequenceStep}))
    mix(r16(P1 + {recScreenX})); mix(r16(P1 + {recScreenY})); mix(r16(P1 + {recVitality}))
    mix(r16(P2 + {recScreenX})); mix(r16(P2 + {recScreenY})); mix(r16(P2 + {recVitality}))
  end
end)
local function release()
  for b in BUTTONS:gmatch("%S+") do key(p1, "P1 " .. b, 0); key(p2, "P2 " .. b, 0) end
end
-- random buttons, never Start; X/Y/Z/MODE rarely, Up a quarter as often
local function randomize(port, pfx)
  local r, i = rnd(), 0
  for b in BUTTONS:gmatch("%S+") do
    i = i + 1
    local v = (r >> (i + 3)) & 1
    if b == "X" or b == "Y" or b == "Z" or b == "Mode" then v = ((r >> (i + 10)) % 8 == 0) and 1 or 0 end
    if b == "Up" and ((r >> 20) & 3) ~= 0 then v = 0 end
    if b == "Start" then v = 0 end
    key(port, pfx .. b, v)
  end
end
emu.register_frame_done(function()
  frame = frame + 1
  if frame > FRAMES + 8000 then finish(0xEE) return end
  if phase == "title" then
    if r16(GS) == {GameState_TitleMenu} and r16({GameStateAuxiliaryState}) == 4 then
      t = t + 1; key(p1, "P1 Start", 0)
      if t == 30 then key(p1, "P1 Up", 1) elseif t == 34 then key(p1, "P1 Up", 0)
      elseif t == 40 then key(p1, "P1 Start", 1) elseif t == 44 then key(p1, "P1 Start", 0); t = 0; phase = "menu" end
    else key(p1, "P1 Start", (frame % 30) < 4 and 1 or 0) end
  elseif phase == "menu" then
    if t > 0 or (r16(GS) == {GameState_Practice} and r16(SUB) == {Phase_Run}) then
      t = t + 1
      if t == 20 then
        if PASS == "record" then
          w8(SET + {Row_Stage}, @STAGE@); w8(SET + {Row_Start}, @START@); w8(SET + {Row_Players}, 1)
          w8(SET + {Row_Shot}, 1); w8(SET + {Row_Weapon1}, 2); w8(SET + {Row_Weapon2}, 3)
          w8(SET + {Row_Level}, 2); w8(SET + {Row_Vitality}, 1); w8(SET + {Row_Speed}, @SPEED@)
          w8(SET + {Row_Info}, 1); w8(SET + {Row_Replay}, 1); w8(XC, 0); w8(XC + 1, 0)
        else
          w8(SET + {Row_Stage}, 6); w8(SET + {Row_Start}, 0); w8(SET + {Row_Players}, 0)
          w8(SET + {Row_Shot}, 0); w8(SET + {Row_Weapon1}, 0); w8(SET + {Row_Level}, 0)
          w8(SET + {Row_Speed}, 0); w8(SET + {Row_Replay}, 2); w8(XC, 1); w8(XC + 1, 1)
          mem:write_u32({RandomState}, 0x13579BDF)
        end
        key(p1, "P1 Start", 1)
      elseif t == 26 then key(p1, "P1 Start", 0)
      elseif t == 60 then
        if PASS == "refuse" then
          finish((r8(MM) == 0 and r16(GS) == {GameState_Practice}) and 1 or 0xE3) return
        end
        if r8(MM) == 0 then finish(0xE4) return end
        phase = "fade"
      end
    end
  elseif phase == "fade" then
    if r16(GS) == {GameState_Gameplay} then phase = "game"; n = 0 end
  elseif phase == "game" then
    n = n + 1
    if PASS == "record" then
      local paused = (r8(RCF) & 0x80) ~= 0
      if n < FRAMES then
        if (n >= 900 and n < 904) or (n >= 1000 and n < 1004) then release(); key(p1, "P1 Start", 1)
        elseif n >= 904 and n < 1000 then release(); key(p1, "P1 C", (n % 12) < 3 and 1 or 0)
        elseif paused then release()
        elseif n % 6 == 0 then randomize(p1, "P1 "); randomize(p2, "P2 ") end
      elseif not paused then release(); key(p1, "P1 Start", (n % 16) < 4 and 1 or 0)
      else release(); key(p1, "P1 B", 1); key(p1, "P1 C", 1) end
    end
    if r16(GS) == {GameState_Practice} then phase = "done"; n = 0 end
  elseif phase == "done" then
    -- the next VBlank ends the recording or the replay
    n = n + 1
    if n == 30 then out("mode", r8(MM)) finish(1) return end
  end
end)
'''


def lua_script(run: Run, symbols: Mapping[str, int], replay_pass: str = "") -> str:
    def address(match: re.Match) -> str:
        value = evaluate(match.group(1), symbols)
        return f"0x{value & 0xFFFFFF:X}" if value & 0xFFFFFFFF >= 0x8000 else str(value)

    if run.mode == "replay":
        text = (_REPLAY_LUA.replace("@PASS@", replay_pass).replace("@FRAMES@", str(REPLAY_FRAMES))
                .replace("@STAGE@", str(run.start.stage)).replace("@START@", str(run.start.index))
                .replace("@SPEED@", str(run.speed)))
        return re.sub(r"\{([^{}]+)\}", address, text)

    limits = {"load": LOAD_UPDATES * 3 + 4000, "clear": CLEAR_FRAMES, "continue": CONTINUE_FRAMES}
    text = (_LUA.replace("@MODE@", run.mode).replace("@LIMIT@", str(limits[run.mode]))
            .replace("@UPDATES@", str(LOAD_UPDATES)).replace("{ENTRY}", str(ENTRY_UPDATES)).replace("@STAGE@", str(run.start.stage))
            .replace("@START@", str(run.start.index))
            .replace("@EXPECT@", str(-1 if BOSS_STARTS.get(run.start.text) is None else BOSS_STARTS[run.start.text]))
            .replace("@VITALITY@", "0" if run.mode == "continue" else "1"))
    return re.sub(r"\{([^{}]+)\}", address, text)


def check(run: Run, results: Mapping[str, Mapping[str, int]]) -> list[str]:
    """Problems with one run's results per layout (empty when it passed)."""
    if run.mode == "replay":
        return _check_replay(results)
    problems = []
    for layout, result in results.items():
        status = result.get("status")
        if status != 1:
            why = {0xEE: "timed out at state ${:02X}, scene step ${:02X}, camera {:X},{:X}".format(
                       result.get("stuck_gs", 0), result.get("stuck_step", 0), result.get("stuck_camx", 0),
                       result.get("stuck_camy", 0)), 0xE1: f"left gameplay (state ${result.get('left', 0):02X})",
                   0xE2: "game over"}.get(status, "no result")
            problems.append(f"{layout}: {why}")
        elif run.mode == "continue":
            for key in ("stage", "step"):
                if result.get(f"first_{key}") != result.get(f"again_{key}"):
                    problems.append(f"{layout}: CONTINUE {key} ${result.get(f'again_{key}', 0):X}, "
                                    f"first entry ${result.get(f'first_{key}', 0):X}")
    if run.mode == "load" and not problems and len(results) > 1:
        layouts = list(results)
        first = results[layouts[0]]
        for other in layouts[1:]:
            for key in FINGERPRINT:
                if first.get(key) != results[other].get(key):
                    problems.append(f"{key} differs: {layouts[0]} ${first.get(key, 0):X}, "
                                    f"{other} ${results[other].get(key, 0):X}")
    return problems


_REPLAY_STATUS = {0xEE: "timed out", 0xE3: "PLAY with empty SRAM started a game", 0xE4: "the game did not start"}


def _check_replay(results: Mapping[str, Mapping[str, int]]) -> list[str]:
    """``results`` holds each pass's values with a ``<pass>_`` prefix."""
    problems = []
    for layout, result in results.items():
        failed = [f"{layout}: {p}: {_REPLAY_STATUS.get(result.get(f'{p}_status'), 'no result')}"
                  for p in REPLAY_PASSES if result.get(f"{p}_status") != 1]
        if failed:
            problems += failed
            continue
        for replay_pass in ("record", "play"):
            if result.get(f"{replay_pass}_mode") != 0:
                problems.append(f"{layout}: {replay_pass} still active back in the menu")
        recorded, played = result.get("record_ticks", 0), result.get("play_ticks", 0)
        if recorded < 200:
            problems.append(f"{layout}: only {recorded} game updates recorded")
        elif played != recorded:
            problems.append(f"{layout}: replay ran {played} game updates, recording {recorded}")
        elif result.get("play_hash") != result.get("record_hash"):
            problems.append(f"{layout}: replayed game state differs from the recording")
    return problems


def same_as_opening(run: Run, opening: Mapping[str, Mapping[str, int]],
                    results: Mapping[str, Mapping[str, int]]) -> list[str]:
    """A later start that enters exactly like its stage's first start skipped nothing."""
    problems = []
    for layout, result in results.items():
        first = opening.get(layout, {})
        if result.get("status") == 1 and first.get("status") == 1 and \
                all(result.get(key) == first.get(key) for key in FINGERPRINT):
            problems.append(f"{layout}: enters exactly like the stage's first start")
    return problems


def load_starts(root: Path) -> list[Start]:
    return parse_starts((root / "extra/practice/practice.s").read_text())
