"""HD PCM generation, remastering, and 2 MiB ROM bank packing for Gunstar Heroes.

This pipeline replaces the 4-bit DPCM sample banks with signed 8-bit PCM
streamed by the Z80 3-channel 15.1 kHz mixer from the upper 1 MiB ROM
expansion bank ($100000-$1FFFFF, Z80 banks $20-$3F):
  - Channel 0 (tag 0): BGM Drums ($81-$8C via DrumMailbox $1FFE)
  - Channel 1 (tag 1): BGM Accents ($E3) & Explosions / SFX ($1FFF)
  - Channel 2 (tag 2): Character & Boss Voices / Shouts ($1FFF)

Two subcommands:
  - ``generate``: produce 44.1 kHz 16-bit source WAVs in
    ``assets/source/hd_pcm/`` plus ``manifest.json``. Defaults to
    ``--pack-mode faithful``, restoring all 29 original ROM cues from local
    ``assets/source/z80_pcm_bank/`` and ``assets/source/pcm_bank/`` at their
    exact vanilla Z80 hardware pitch; also supports ``--pack-mode hybrid``
    and ROM-free procedural ``--pack-mode synth``.
  - ``pack``: master every WAV listed in ``assets/source/hd_pcm/manifest.json``
    to 15,135 Hz signed 8-bit PCM with anti-aliased resampling, soft limiting,
    and TPDF dithering, emitting:
      * ``assets/generated/hd_pcm/descriptors.bin`` (32 x 8 = 256 bytes)
      * ``assets/generated/hd_pcm/hd_pcm_bank.bin`` (1,048,576 bytes, 1 MiB)

Per-stage descriptor tables: the bank starts with ``STAGE_TABLE_COUNT`` 256-byte
tables (table 0 = global, tables 1..7 = the seven stage selections). The 68000
copies the active stage's table into Z80 RAM $1400 when gameplay enters a
stage and restores table 0 elsewhere. A manifest ``stages`` object maps
stage keys (``STAGE_TABLE_KEYS``) to cue lists that override global slots;
global cues marked ``"global": true`` cannot be overridden. Byte +7 of slot 31
in each table holds the table's index so the 68000 can identify the resident
table after a driver reload or sound reset.
"""

from __future__ import annotations

from dataclasses import dataclass
import json
import math
from pathlib import Path
import random
import shutil
import struct
import subprocess
import tempfile
import wave

try:
    import numpy as np
    from scipy.signal import butter, filtfilt, istft, lfilter, resample_poly, stft
    _HAS_DSP = True
except ImportError:
    np = None  # type: ignore[assignment]
    _HAS_DSP = False


# Exact Z80 3-channel mixer rate: NTSC Z80 3,579,545 Hz / 236.5 T-states/sample.
Z80_MIXER_SAMPLE_RATE = 15135
SOURCE_SAMPLE_RATE = 44100
EXPANSION_BANK_BASE = 0x100000
EXPANSION_BANK_SIZE = 0x100000  # 1 MiB -> total 2 MiB ROM ($000000-$1FFFFF)
DESCRIPTOR_SLOTS = 32
DESCRIPTOR_BYTES = 8
CHUNK_BYTES = 32  # Matches 64-byte double buffer (two 32-byte halves) per channel.

# Table 0 is global; tables 1..7 follow StageSelectionOffset / 4.
STAGE_TABLE_KEYS = (
    "ancient_ruins",
    "underground_mine",
    "flying_battleship",
    "dice_palace",
    "smasher_challenge",
    "spaceflight",
    "final_stage",
)
STAGE_TABLE_COUNT = 1 + len(STAGE_TABLE_KEYS)
STAGE_TABLE_BYTES = DESCRIPTOR_SLOTS * DESCRIPTOR_BYTES
STAGE_TABLE_REGION_BYTES = STAGE_TABLE_COUNT * STAGE_TABLE_BYTES
STAGE_TABLE_TAG_OFFSET = (DESCRIPTOR_SLOTS - 1) * DESCRIPTOR_BYTES + 7
DRUM_SLOT_COUNT = 12
LAST_CUE_SLOT = 30  # Slot 31 is never addressed by a Z80 command.

CHANNEL_TAG_BY_NAME = {
    "drum": 0,
    "sfx": 1,
    "voice": 2,
}


class HdPcmError(RuntimeError):
    """Raised when HD PCM source assets or packed bank limits are invalid."""


@dataclass(frozen=True)
class CueSpec:
    slot: int
    name: str
    channel: str
    command: str
    filename: str | None
    gain: float
    role: str
    orig_bank: str | None = None  # "z80" or "ext"
    orig_index: int | None = None
    orig_delay_override: int | None = None


DEFAULT_CUES: tuple[CueSpec, ...] = (
    # Channel 0 (tag 0): BGM Drums ($81-$8C via DrumMailbox $1FFE) -> slots 0..11
    CueSpec(0, "drum_kick", "drum", "0x81", "drum_00_kick.wav", 0.88, "Kick drum ($81)", "z80", 0),
    CueSpec(1, "drum_snare", "drum", "0x82", "drum_01_snare.wav", 0.88, "Rock snare ($82)", "z80", 1),
    CueSpec(2, "drum_power_snare", "drum", "0x83", "drum_02_power_snare.wav", 0.86, "Heavy snare ($83)", "z80", 2),
    CueSpec(3, "drum_tom_high", "drum", "0x84", "drum_03_tom_high.wav", 0.86, "High tom ($84)", "z80", 3),
    CueSpec(4, "drum_tom_hi_mid", "drum", "0x85", "drum_04_tom_hi_mid.wav", 0.86, "Upper-mid tom ($85)", "z80", 4),
    CueSpec(5, "drum_hihat_closed", "drum", "0x86", "drum_05_hihat_closed.wav", 0.82, "Closed hi-hat ($86)", "z80", 5),
    CueSpec(6, "drum_crash_accent", "drum", "0x87", "drum_06_crash_accent.wav", 0.86, "Bright accent hit ($87)", "z80", 6),
    CueSpec(7, "drum_rim_hit", "drum", "0x88", "drum_07_rim_hit.wav", 0.86, "Rim / perc hit ($88)", "z80", 7),
    CueSpec(8, "drum_tom_mid", "drum", "0x89", "drum_08_tom_mid.wav", 0.86, "Mid tom ($89, delay 0x11)", "z80", 4, 0x11),
    CueSpec(9, "drum_tom_low_mid", "drum", "0x8A", "drum_09_tom_low_mid.wav", 0.86, "Low-mid tom ($8A, delay 0x15)", "z80", 4, 0x15),
    CueSpec(10, "drum_tom_floor", "drum", "0x8B", "drum_10_tom_floor.wav", 0.88, "Floor tom ($8B, delay 0x1C)", "z80", 4, 0x1C),
    CueSpec(11, "drum_tom_sub", "drum", "0x8C", "drum_11_tom_sub.wav", 0.86, "Sub tom ($8C, delay 0x00)", "z80", 4, 256),
    # Channel 1 (tag 1): SFX / Explosions / BGM Accents; Channel 2 (tag 2): Voices -> slots 12..30
    CueSpec(12, "sfx_rim_global", "sfx", "0xE0", "drum_07_rim_hit.wav", 0.86, "Global rim hit ($E0 -> $88)", "z80", 7),
    CueSpec(13, "sfx_orange_roar", "voice", "0xE1", "sfx_01_orange_roar.wav", 0.88, "Orange boss roar / charge", "ext", 1),
    CueSpec(14, "sfx_grab_free", "voice", "0xE2", "sfx_02_grab_free.wav", 0.84, "Free Shot grab/throw shout", "ext", 2),
    CueSpec(15, "sfx_orch_hit", "sfx", "0xE3", "sfx_03_orch_hit.wav", 0.86, "BGM accent hit ($E3 / $EB op)", "ext", 3),
    CueSpec(16, "sfx_df_hit_p1", "sfx", "0xE4", "sfx_04_df_hit_p1.wav", 0.86, "SFX $DF impact pitch 1", "ext", 4),
    CueSpec(17, "sfx_orange_fast", "voice", "0xE5", "sfx_05_orange_fast.wav", 0.86, "Orange boss fast roar", "ext", 5),
    CueSpec(18, "sfx_bounce", "sfx", "0xE6", "sfx_06_bounce.wav", 0.86, "Dice / Melon Bread bounce", "ext", 6),
    CueSpec(19, "sfx_player_damage", "voice", "0xE7", "sfx_07_player_damage.wav", 0.84, "Player damage grunt", "ext", 7),
    CueSpec(20, "sfx_grab_fixed", "voice", "0xE8", "sfx_08_grab_fixed.wav", 0.84, "Fixed Shot grab/throw shout", "ext", 8),
    CueSpec(21, "sfx_slash_ring", "sfx", "0xE9", "sfx_09_slash_ring.wav", 0.86, "SFX $A1 metallic ring slash", "ext", 9),
    CueSpec(22, "sfx_explosion_heavy", "sfx", "0xEA", "sfx_10_explosion_heavy.wav", 0.92, "SFX $A3 massive explosion", "ext", 10),
    CueSpec(23, "sfx_explosion_fast", "sfx", "0xEB", "sfx_11_explosion_fast.wav", 0.90, "SFX $A5 fast blast", "ext", 11),
    CueSpec(24, "sfx_df_hit_p3", "sfx", "0xEC", "sfx_12_df_hit_p3.wav", 0.86, "SFX $DF impact pitch 3", "ext", 12),
    CueSpec(25, "sfx_df_hit_p4", "sfx", "0xED", "sfx_13_df_hit_p4.wav", 0.86, "SFX $DF impact pitch 4", "ext", 13),
    CueSpec(26, "sfx_df_hit_p5", "sfx", "0xEE", "sfx_14_df_hit_p5.wav", 0.86, "SFX $DF impact pitch 5", "ext", 14),
    CueSpec(27, "sfx_boss_hit", "voice", "0xEF", "sfx_15_boss_hit.wav", 0.86, "Pinky/Orange/Giant impact shout", "ext", 15),
    CueSpec(28, "sfx_df_hit_p2", "sfx", "0xF0", "sfx_16_df_hit_p2.wav", 0.86, "SFX $DF impact pitch 2", "ext", 16),
    CueSpec(29, "sfx_gs_ring", "sfx", "0xF1", "sfx_17_gs_ring.wav", 0.88, "Golden Silver ring launch", "ext", 17),
    CueSpec(30, "sfx_sentinel_tail", "sfx", "0xF2", None, 0.0, "Unused 1-byte sentinel"),
    CueSpec(31, "unused_slot", "sfx", "none", None, 0.0, "Reserved empty slot"),
)


def _write_wav_16bit(path: Path, samples: "np.ndarray", sample_rate: int = SOURCE_SAMPLE_RATE) -> None:
    clipped = np.clip(samples, -1.0, 1.0)
    pcm16 = np.round(clipped * 32767.0).astype("<i2")
    path.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(path), "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(sample_rate)
        wf.writeframes(pcm16.tobytes())


def _read_wav_float(path: Path) -> tuple[list[float], int]:
    """Read 8-bit unsigned, 16-bit signed, or 24-bit signed mono/stereo WAV to [-1, 1]."""
    with wave.open(str(path), "rb") as wf:
        channels = wf.getnchannels()
        width = wf.getsampwidth()
        rate = wf.getframerate()
        nframes = wf.getnframes()
        raw = wf.readframes(nframes)
    if channels < 1 or nframes == 0:
        return [], rate
    if width == 1:
        vals = [(b - 128) / 128.0 for b in raw]
    elif width == 2:
        count = len(raw) // 2
        vals = [v / 32768.0 for v in struct.unpack(f"<{count}h", raw)]
    elif width == 3:
        vals = []
        for idx in range(0, len(raw), 3):
            b0, b1, b2 = raw[idx], raw[idx + 1], raw[idx + 2]
            v = b0 | (b1 << 8) | (b2 << 16)
            if v & 0x800000:
                v -= 0x1000000
            vals.append(v / 8388608.0)
    else:
        raise HdPcmError(f"{path}: unsupported WAV sample width {width * 8}-bit")
    if channels > 1:
        mono = [
            sum(vals[i : i + channels]) / channels
            for i in range(0, len(vals), channels)
        ]
        return mono, rate
    return vals, rate


# ---------------------------------------------------------------------------
# Filter & Remaster DSP Primitives
# ---------------------------------------------------------------------------

def _bp(sig: "np.ndarray", low_hz: float, high_hz: float, sr: int = SOURCE_SAMPLE_RATE, order: int = 2) -> "np.ndarray":
    nyq = sr * 0.5
    lo = max(20.0, low_hz) / nyq
    hi = min(nyq * 0.95, high_hz) / nyq
    if lo >= hi:
        return np.zeros_like(sig)
    b, a = butter(order, [lo, hi], btype="band")
    return lfilter(b, a, sig)


def _hp(sig: "np.ndarray", cutoff_hz: float, sr: int = SOURCE_SAMPLE_RATE, order: int = 2) -> "np.ndarray":
    b, a = butter(order, cutoff_hz / (sr * 0.5), btype="high")
    return lfilter(b, a, sig)


def _lp(sig: "np.ndarray", cutoff_hz: float, sr: int = SOURCE_SAMPLE_RATE, order: int = 2) -> "np.ndarray":
    b, a = butter(order, min(cutoff_hz, sr * 0.45) / (sr * 0.5), btype="low")
    return lfilter(b, a, sig)


def _normalize(sig: "np.ndarray", peak: float = 0.96) -> "np.ndarray":
    m = float(np.max(np.abs(sig))) if len(sig) else 0.0
    if m < 1e-7:
        return sig
    return sig * (peak / m)


def _soft_sat(sig: "np.ndarray", drive: float = 1.6) -> "np.ndarray":
    return np.tanh(sig * drive) / math.tanh(drive)


def _arcade_cabinet_chain(sig: "np.ndarray", sr: int = SOURCE_SAMPLE_RATE, grit: float = 2.0) -> "np.ndarray":
    """90s SEGA/Nazca arcade vocal/SFX punch chain: HPF + presence lift + compression + grit."""
    sig = _hp(sig, 165.0, sr, order=2)
    presence = _bp(sig, 2000.0, 5600.0, sr, order=2)
    sig = sig + 0.50 * presence
    env = np.abs(sig)
    win = max(1, int(sr * 0.008))
    smooth = np.convolve(env, np.ones(win) / win, mode="same")
    sig = sig * (2.1 / (1.0 + 3.0 * smooth))
    sig = _soft_sat(sig, drive=grit)
    sig = _lp(sig, 7300.0, sr, order=3)
    return _normalize(sig, 0.95)


def remaster_original_dpcm_cue(
    bank_dir: Path,
    desc_index: int,
    *,
    category: str = "sfx",
    is_external_rom: bool = True,
    delay_override: int | None = None,
    sr: int = SOURCE_SAMPLE_RATE,
) -> "np.ndarray | None":
    """Faithfully restore any original 4-bit DPCM cue at its exact hardware pitch.

    Uses exact vanilla Z80 DPCM loop timing:
      - Internal Z80 RAM bank: 199.5 + 13 * delay T-states per nibble
      - External ROM bank:     202.5 + 13 * delay T-states per nibble (ROM wait)
    Applies polyphase sinc upsampling to 44.1 kHz, gentle STFT 4-bit DPCM
    quantization de-hissing, and subtle category-appropriate clarity smoothing
    while preserving 100% of the original 1993 Treasure timbre and pitch.
    """
    desc_path = bank_dir / "descriptors.json"
    if not desc_path.is_file():
        return None
    doc = json.loads(desc_path.read_text(encoding="utf-8"))
    descs = doc.get("descriptors", [])
    if desc_index >= len(descs):
        return None
    rec = descs[desc_index]
    start_addr = int(rec["start"], 16)
    length_bytes = int(rec["length_bytes"])
    raw_delay = delay_override if delay_override is not None else int(rec["playback_delay"])
    delay = raw_delay if raw_delay > 0 else 256
    if length_bytes <= 1:
        return None

    wav_match = None
    for candidate in sorted(bank_dir.glob("sample_*.wav")):
        parts = candidate.stem.split("_")
        if len(parts) >= 2 and int(parts[1], 16) == start_addr:
            wav_match = candidate
            break
    if wav_match is None:
        return None

    vals, _ = _read_wav_float(wav_match)
    if len(vals) < 16:
        return None
    raw = np.asarray(vals[: length_bytes * 2], dtype=np.float64)
    raw = raw - float(np.mean(raw))

    # Exact vanilla Z80 hardware nibble rate (3,579,545 Hz / T-states per nibble).
    base_t = 202.5 if is_external_rom else 199.5
    hw_sr = max(1000, int(round(3579545.0 / (base_t + 13.0 * delay))))
    g = math.gcd(sr, hw_sr)
    sig = resample_poly(raw, sr // g, hw_sr // g)

    # Anti-imaging low-pass at 0.45 * hw_sr strips stair-step aliasing from slow-delay cues.
    nyq_cutoff = min(7200.0, hw_sr * 0.45)
    sig = _lp(sig, nyq_cutoff, sr, order=4)
    hp_hz = 40.0 if category == "drum" else (65.0 if category == "voice" else 35.0)
    sig = _hp(sig, hp_hz, sr, order=2)

    # Gentle STFT 4-bit DPCM quantization noise reduction without altering core timbre.
    if len(sig) >= 512:
        nperseg = 512
        freqs, _, spec = stft(sig, fs=sr, nperseg=nperseg, noverlap=384)
        mag = np.abs(spec)
        floor = np.percentile(mag, 12, axis=1, keepdims=True)
        if category == "drum":
            # Keep every crisp drum transient; gently clean only the quietest DPCM hiss floor.
            thresh = floor * np.where(freqs[:, None] > 3200.0, 1.05, 0.55)
            denoise_mask = np.clip((mag - thresh) / (mag + 1e-9), 0.30, 1.0)
            eq_curve = np.ones((len(freqs), 1))
        elif category == "voice":
            # Clean 4-bit rasp and tame only the sharpest 3.5 kHz edge; keep natural voice tone.
            thresh = floor * np.where(freqs[:, None] > 2800.0, 1.20, 0.65)
            denoise_mask = np.clip((mag - thresh) / (mag + 1e-9), 0.25, 1.0)
            warm = 1.0 + 0.16 * np.exp(-0.5 * ((freqs - 360.0) / 240.0) ** 2)
            tame = 1.0 - 0.28 * np.exp(-0.5 * ((freqs - 3500.0) / 1100.0) ** 2)
            roll = 1.0 / (1.0 + (freqs / 5200.0) ** 4)
            eq_curve = (warm * tame * roll)[:, None]
        else:
            # Faithful SFX restoration: clean hiss, preserve original punch & brightness.
            thresh = floor * np.where(freqs[:, None] > 3000.0, 1.15, 0.60)
            denoise_mask = np.clip((mag - thresh) / (mag + 1e-9), 0.28, 1.0)
            eq_curve = np.ones((len(freqs), 1))
        _, cleaned = istft(spec * denoise_mask * eq_curve, fs=sr, nperseg=nperseg, noverlap=384)
        sig = cleaned[: len(sig)]

    # Transparent peak control (no harsh distortion) and click-free edges.
    sig = _soft_sat(sig, drive=1.08)
    fade_in = min(len(sig) // 16, int(sr * (0.0005 if category == "drum" else 0.0015)))
    fade_out = min(len(sig) // 8, int(sr * (0.008 if category == "drum" else 0.015)))
    if fade_in > 1:
        sig[:fade_in] *= np.linspace(0.0, 1.0, fade_in)
    if fade_out > 1:
        sig[-fade_out:] *= np.linspace(1.0, 0.0, fade_out)
    return _normalize(sig, 0.95)


# ---------------------------------------------------------------------------
# Upgraded 90s Japanese Arcade Rock Drums (Roland R-8 / CPS-1) & HD SFX
# ---------------------------------------------------------------------------

def _synth_kick(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE) -> "np.ndarray":
    dur = 0.090
    n = int(sr * dur)
    t = np.arange(n) / sr
    freq = 53.0 + 150.0 * np.exp(-t / 0.0105) + 95.0 * np.exp(-t / 0.0020)
    phase = 2.0 * np.pi * np.cumsum(freq) / sr
    body = np.sin(phase) * np.exp(-t / 0.036)
    harm2 = 0.26 * np.sin(2.0 * phase + 0.3) * np.exp(-t / 0.015)
    click = _bp(rng.standard_normal(n), 2000.0, 5800.0, sr) * np.exp(-t / 0.0028) * 0.92
    sub_click = np.sin(2.0 * np.pi * 1550.0 * t) * np.exp(-t / 0.0016) * 0.48
    out = _soft_sat(body + harm2 + click + sub_click, drive=1.9)
    fade = int(sr * 0.008)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.96)


def _synth_snare(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE, heavy: bool = False) -> "np.ndarray":
    """Upgraded Roland R-8 / CPS-1 rock snare with multi-modal wire resonators & crisp plate."""
    dur = 0.255 if heavy else 0.205
    n = int(sr * dur)
    t = np.arange(n) / sr
    f0 = 160.0 if heavy else 210.0
    freq = f0 + (115.0 if heavy else 150.0) * np.exp(-t / 0.0085)
    phase = 2.0 * np.pi * np.cumsum(freq) / sr
    shell = (
        np.sin(phase) * np.exp(-t / (0.068 if heavy else 0.048))
        + 0.42 * np.sin(1.59 * phase + 0.15) * np.exp(-t / 0.025)
        + 0.22 * np.sin(2.42 * phase) * np.exp(-t / 0.014)
    )
    # Multi-modal snare wire shimmer (6 resonant metallic wire bands for natural sizzle).
    raw_noise = rng.standard_normal(n)
    wire_bands = (1450.0, 2250.0, 3150.0, 4250.0, 5400.0, 6550.0)
    wires = np.zeros(n)
    for idx, fc in enumerate(wire_bands):
        decay = (0.115 if heavy else 0.082) * (1.0 - idx * 0.07)
        wires += _bp(raw_noise, fc * 0.82, fc * 1.18, sr, order=2) * np.exp(-t / decay) * (0.48 - idx * 0.03)
    # Crisp rim/stick transient crack.
    crack = _bp(rng.standard_normal(n), 2800.0, 7100.0, sr, order=2) * np.exp(-t / 0.0038) * 1.35
    rim_ping = np.sin(2.0 * np.pi * (890.0 if heavy else 1120.0) * t) * np.exp(-t / 0.0065) * 0.42
    mix = 0.92 * shell + (1.05 if heavy else 0.95) * wires + crack + rim_ping
    # Tight 90s studio plate early reflections (7 ms, 13 ms, 22 ms).
    plate = np.zeros_like(mix)
    for delay_ms, gain_tap in ((7.0, 0.20), (13.5, 0.15), (22.0, 0.11)):
        d = int(sr * delay_ms / 1000.0)
        plate[d:] += gain_tap * mix[:-d]
    out = _soft_sat(mix + (plate if heavy else 0.72 * plate), drive=2.05)
    gate_start = int(n * 0.70)
    out[gate_start:] *= np.linspace(1.0, 0.0, n - gate_start) ** 1.35
    return _normalize(out, 0.96)


def _synth_tom(
    rng: "np.random.Generator",
    f_start: float,
    f_end: float,
    dur: float,
    sr: int = SOURCE_SAMPLE_RATE,
) -> "np.ndarray":
    n = int(sr * dur)
    t = np.arange(n) / sr
    freq = f_end + (f_start - f_end) * np.exp(-t / 0.023)
    phase = 2.0 * np.pi * np.cumsum(freq) / sr
    body = np.sin(phase) * np.exp(-t / (dur * 0.45))
    overtone = 0.28 * np.sin(1.58 * phase + 0.2) * np.exp(-t / (dur * 0.21))
    stick = _bp(rng.standard_normal(n), 1600.0, 5400.0, sr) * np.exp(-t / 0.0038) * 0.70
    out = _soft_sat(body + overtone + stick, drive=1.7)
    fade = int(sr * 0.014)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _synth_hihat(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE, crash: bool = False) -> "np.ndarray":
    """Upgraded bronze FM metallic hi-hat / crash cymbal with 12 inharmonic partials & stick tip."""
    dur = 0.240 if crash else 0.062
    n = int(sr * dur)
    t = np.arange(n) / sr
    # 12 inharmonic bronze cymbal modal frequencies with FM shimmer.
    base = 1750.0 if crash else 2550.0
    ratios = (1.000, 1.187, 1.342, 1.519, 1.653, 1.811, 1.952, 2.152, 2.381, 2.617, 2.893, 3.141)
    metal = np.zeros(n)
    mod_idx = (2.2 if crash else 1.4) * np.exp(-t / (0.095 if crash else 0.022))
    for idx, r in enumerate(ratios):
        fc = base * r
        if fc < 7300.0:
            fm = mod_idx * np.sin(2.0 * np.pi * (fc * 1.414) * t + idx)
            metal += (0.14 / (1.0 + idx * 0.06)) * np.sin(2.0 * np.pi * fc * t + fm + idx * 0.6)
    noise = rng.standard_normal(n)
    stick_tip = _bp(rng.standard_normal(n), 4200.0, 7200.0, sr, order=2) * np.exp(-t / 0.0022) * 1.1
    if crash:
        shimmer = _bp(metal * 0.95 + noise * 0.85, 2100.0, 7350.0, sr, order=3)
        env = np.exp(-t / 0.095) + 0.55 * np.exp(-t / 0.012)
    else:
        shimmer = _bp(metal * 0.80 + noise * 0.95, 3600.0, 7400.0, sr, order=3)
        env = np.exp(-t / 0.017)
    out = _soft_sat(shimmer * env + stick_tip, drive=1.55)
    fade = int(sr * (0.024 if crash else 0.008))
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _synth_rim_hit(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE) -> "np.ndarray":
    dur = 0.135
    n = int(sr * dur)
    t = np.arange(n) / sr
    tone = (
        np.sin(2.0 * np.pi * 780.0 * t) * np.exp(-t / 0.014)
        + 0.72 * np.sin(2.0 * np.pi * 1840.0 * t) * np.exp(-t / 0.009)
        + 0.45 * np.sin(2.0 * np.pi * 310.0 * t) * np.exp(-t / 0.026)
    )
    n_src = _bp(rng.standard_normal(n), 1300.0, 6800.0, sr)
    env = (
        np.exp(-t / 0.006)
        + 0.7 * np.exp(-np.maximum(0.0, t - 0.008) / 0.007) * (t >= 0.008)
        + 0.6 * np.exp(-np.maximum(0.0, t - 0.016) / 0.032) * (t >= 0.016)
    )
    out = _soft_sat(0.85 * tone + 0.80 * n_src * env, drive=1.9)
    fade = int(sr * 0.015)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _synth_orch_hit(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE) -> "np.ndarray":
    """Classic 90s arcade orchestra/brass power hit (detuned brass+strings + timpani + crash)."""
    dur = 0.345
    n = int(sr * dur)
    t = np.arange(n) / sr
    freqs = (130.81, 196.00, 261.63, 311.13, 392.00, 523.25)
    chord = np.zeros(n)
    for idx, f in enumerate(freqs):
        for detune in (-0.0075, 0.0, 0.0075):
            fd = f * (1.0 + detune)
            for h in range(1, 9):
                if fd * h < 7200.0:
                    chord += (1.0 / (h ** 0.82)) * np.sin(2.0 * np.pi * fd * h * t + idx * 0.4)
    chord_env = (1.0 - np.exp(-t / 0.005)) * np.exp(-t / 0.148)
    timp_f = 65.4 + 48.0 * np.exp(-t / 0.017)
    timp = np.sin(2.0 * np.pi * np.cumsum(timp_f) / sr) * np.exp(-t / 0.095) * 4.8
    cym = _bp(rng.standard_normal(n), 3000.0, 7300.0, sr) * np.exp(-t / 0.115) * 3.4
    out = _arcade_cabinet_chain(chord * chord_env + timp + cym, sr, grit=1.85)
    fade = int(sr * 0.030)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _synth_bounce(sr: int = SOURCE_SAMPLE_RATE) -> "np.ndarray":
    dur = 0.320
    n = int(sr * dur)
    t = np.arange(n) / sr
    wobble = 1.0 + 0.16 * np.sin(2.0 * np.pi * 22.0 * t) * np.exp(-t / 0.15)
    freq = (155.0 + 380.0 * (1.0 - np.exp(-t / 0.095))) * wobble
    phase = 2.0 * np.pi * np.cumsum(freq) / sr
    sig = (np.sin(phase) + 0.25 * np.sin(2.0 * phase) + 0.07 * np.sin(3.0 * phase)) * np.exp(-t / 0.130)
    sig = _lp(sig, 2600.0, sr, order=3)
    fade = int(sr * 0.025)
    sig[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(_soft_sat(sig, drive=1.35), 0.94)


def _synth_ring_slash(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE, deep: bool = False) -> "np.ndarray":
    dur = 0.490 if deep else 0.340
    n = int(sr * dur)
    t = np.arange(n) / sr
    scale = 0.68 if deep else 1.0
    sweep_f = (2400.0 * scale) * np.exp(-t / (0.14 if deep else 0.09)) + (320.0 * scale)
    phase = 2.0 * np.pi * np.cumsum(sweep_f) / sr
    mod = np.sin(2.0 * np.pi * (410.0 * scale) * t) * (2.6 * np.exp(-t / 0.16))
    clang = np.sin(phase + mod) * np.exp(-t / (0.19 if deep else 0.12))
    ring_partials = (
        0.5 * np.sin(2.0 * np.pi * (980.0 * scale) * t)
        + 0.4 * np.sin(2.0 * np.pi * (1470.0 * scale) * t)
        + 0.3 * np.sin(2.0 * np.pi * (2310.0 * scale) * t)
    ) * np.exp(-t / (0.21 if deep else 0.13))
    whoosh = _bp(rng.standard_normal(n), 900.0 * scale, 6400.0 * scale, sr) * np.exp(-t / (0.13 if deep else 0.085))
    out = _arcade_cabinet_chain(clang + ring_partials + 0.85 * whoosh, sr, grit=1.9)
    fade = int(sr * 0.035)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _synth_explosion(rng: "np.random.Generator", sr: int = SOURCE_SAMPLE_RATE, fast: bool = False) -> "np.ndarray":
    dur = 0.640 if fast else 1.450
    n = int(sr * dur)
    t = np.arange(n) / sr
    boom_f = (140.0 if fast else 112.0) * np.exp(-t / (0.055 if fast else 0.105)) + (38.0 if fast else 30.0)
    boom = np.sin(2.0 * np.pi * np.cumsum(boom_f) / sr) * np.exp(-t / (0.28 if fast else 0.58))
    n1 = rng.standard_normal(n)
    n2 = rng.standard_normal(n)
    low_rumble = _lp(n1, 420.0 if fast else 310.0, sr, order=3) * np.exp(-t / (0.36 if fast else 0.82)) * 2.8
    mid_roar = _bp(n2, 280.0, 1750.0 if fast else 1250.0, sr, order=2) * np.exp(-t / (0.26 if fast else 0.66)) * 2.2
    crackle_gate = (np.sin(2.0 * np.pi * (34.0 if fast else 19.0) * t) + 1.15) * 0.5
    hi_crackle = _bp(rng.standard_normal(n), 1400.0, 5200.0, sr, order=2) * crackle_gate * np.exp(-t / (0.18 if fast else 0.44)) * 1.1
    snap = _bp(rng.standard_normal(n), 750.0, 4400.0, sr) * np.exp(-t / 0.014) * 1.5
    raw = boom * 1.5 + low_rumble + mid_roar + hi_crackle + snap
    # Dense arcade fireball saturation boosts sustained RMS to match vanilla's arena rumble.
    out = _soft_sat(raw, drive=3.6)
    out = _lp(out, 5400.0, sr, order=3)
    fade = int(sr * (0.075 if fast else 0.140))
    out[-fade:] *= np.linspace(1.0, 0.0, fade) ** 1.5
    return _normalize(out, 0.98)


def _synth_df_impact(rng: "np.random.Generator", pitch_ratio: float, dur: float, sr: int = SOURCE_SAMPLE_RATE) -> "np.ndarray":
    n = int(sr * dur)
    t = np.arange(n) / sr
    f_body = (240.0 * pitch_ratio) * np.exp(-t / 0.032) + (115.0 * pitch_ratio)
    phase = 2.0 * np.pi * np.cumsum(f_body) / sr
    body = (np.sin(phase) + 0.45 * np.sin(2.0 * phase) + 0.25 * np.sin(3.0 * phase)) * np.exp(-t / (dur * 0.42))
    punch = _bp(rng.standard_normal(n), 600.0 * pitch_ratio, 4600.0 * pitch_ratio, sr) * np.exp(-t / (dur * 0.28)) * 1.1
    out = _arcade_cabinet_chain(body + punch, sr, grit=2.1)
    fade = int(sr * 0.020)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _synth_say_vocal(
    text: str,
    voice: str,
    rate: int,
    pitch_scale: float,
    target_dur: float,
    sr: int = SOURCE_SAMPLE_RATE,
) -> "np.ndarray | None":
    say_bin = shutil.which("say")
    afconvert_bin = shutil.which("afconvert")
    if not say_bin or not afconvert_bin:
        return None
    with tempfile.TemporaryDirectory() as tmp:
        aiff = Path(tmp) / "voice.aiff"
        wav = Path(tmp) / "voice.wav"
        try:
            subprocess.run(
                [say_bin, "-v", voice, "-r", str(rate), "-o", str(aiff), text],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
            )
            subprocess.run(
                [afconvert_bin, "-f", "WAVE", "-d", f"LEI16@{sr}", "-c", "1", str(aiff), str(wav)],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
            )
        except (OSError, subprocess.CalledProcessError):
            return None
        vals, _ = _read_wav_float(wav)
    if not vals:
        return None
    sig = np.array(vals, dtype=np.float64)
    peak = float(np.max(np.abs(sig)))
    if peak < 1e-5:
        return None
    active = np.where(np.abs(sig) > peak * 0.04)[0]
    if len(active) < 64:
        return None
    sig = sig[max(0, active[0] - 80) : min(len(sig), active[-1] + 240)]
    if abs(pitch_scale - 1.0) > 1e-3:
        up = 1000
        down = max(250, int(round(1000 * pitch_scale)))
        g = math.gcd(up, down)
        sig = resample_poly(sig, up // g, down // g)
    max_n = int(sr * target_dur)
    if len(sig) > max_n:
        sig = sig[:max_n]
    fade = min(len(sig) // 5, int(sr * 0.025))
    if fade > 1:
        sig[-fade:] *= np.linspace(1.0, 0.0, fade)
    return sig


def _synth_formant_shout(
    rng: "np.random.Generator",
    f0_start: float,
    f0_end: float,
    formants: tuple[tuple[float, float], ...],
    dur: float,
    grit: float = 2.2,
    sr: int = SOURCE_SAMPLE_RATE,
) -> "np.ndarray":
    n = int(sr * dur)
    t = np.arange(n) / sr
    f0 = f0_end + (f0_start - f0_end) * np.exp(-t / (dur * 0.35))
    f0 *= 1.0 + 0.025 * np.sin(2.0 * np.pi * 16.0 * t)
    phase = np.cumsum(f0 / sr) % 1.0
    glottal = (2.0 * phase - 1.0) + 0.35 * np.sin(2.0 * np.pi * phase)
    breath = rng.standard_normal(n) * (0.28 + 0.55 * np.exp(-t / 0.035))
    src = glottal + breath
    out = np.zeros(n)
    for freq_hz, bw_hz in formants:
        out += _bp(src, max(80.0, freq_hz - bw_hz * 0.5), freq_hz + bw_hz * 0.5, sr, order=2)
    env = (1.0 - np.exp(-t / 0.012)) * np.exp(-np.maximum(0.0, t - dur * 0.25) / (dur * 0.32))
    out = _arcade_cabinet_chain(out * env, sr, grit=grit)
    fade = int(sr * 0.025)
    out[-fade:] *= np.linspace(1.0, 0.0, fade)
    return _normalize(out, 0.95)


def _make_arcade_voice(
    rng: "np.random.Generator",
    *,
    say_text: str,
    say_voice: str,
    say_rate: int,
    pitch_scale: float,
    target_dur: float,
    f0_start: float,
    f0_end: float,
    formants: tuple[tuple[float, float], ...],
    impact_layer: float = 0.25,
    grit: float = 2.2,
    sr: int = SOURCE_SAMPLE_RATE,
) -> "np.ndarray":
    vocal = _synth_say_vocal(say_text, say_voice, say_rate, pitch_scale, target_dur, sr)
    if vocal is None:
        vocal = _synth_formant_shout(rng, f0_start, f0_end, formants, target_dur, grit=grit, sr=sr)
    else:
        body = _synth_formant_shout(rng, f0_start, f0_end, formants, len(vocal) / sr, grit=grit, sr=sr)
        m = min(len(vocal), len(body))
        vocal = _normalize(vocal[:m], 1.0) * 0.72 + body[:m] * 0.35
    if impact_layer > 0.0:
        n = len(vocal)
        t = np.arange(n) / sr
        thump = np.sin(2.0 * np.pi * np.cumsum((190.0 * np.exp(-t / 0.012) + 75.0)) / sr) * np.exp(-t / 0.024)
        burst = _bp(rng.standard_normal(n), 900.0, 3800.0, sr) * np.exp(-t / 0.015)
        vocal = vocal + impact_layer * (0.7 * thump + 0.5 * burst)
    return _arcade_cabinet_chain(vocal, sr, grit=grit)


def generate_default_pack(
    source_dir: Path,
    *,
    overwrite: bool = False,
    pack_mode: str = "faithful",
    orig_pcm_bank_dir: Path | None = None,
    orig_z80_bank_dir: Path | None = None,
) -> Path:
    """Generate all 29 44.1 kHz 16-bit WAV cues and manifest.json.

    Modes:
      - ``faithful`` (default): restore all 29 original ROM cues at exact
        vanilla Z80 hardware pitch (de-hissed, anti-aliased, 8-bit 15.1 kHz
        3-channel playback), falling back to procedural cues if local ROM
        banks are absent.
      - ``hybrid``: procedural 90s R-8 drums + HD SFX + remastered voices.
      - ``synth``: 100% procedural ROM-free pack.
    """
    if not _HAS_DSP:
        raise HdPcmError("generating the default HD PCM pack requires numpy and scipy")
    if pack_mode not in ("faithful", "hybrid", "synth"):
        raise HdPcmError(f"unsupported pack_mode: {pack_mode}")
    source_dir.mkdir(parents=True, exist_ok=True)
    if orig_pcm_bank_dir is None:
        orig_pcm_bank_dir = source_dir.parent / "pcm_bank"
    if orig_z80_bank_dir is None:
        orig_z80_bank_dir = source_dir.parent / "z80_pcm_bank"
    manifest_path = source_dir / "manifest.json"
    rng = np.random.default_rng(19930910)

    cue_by_wav = {cue.filename: cue for cue in DEFAULT_CUES if cue.filename is not None}

    synth_builders = {
        "drum_00_kick.wav": lambda: _synth_kick(rng),
        "drum_01_snare.wav": lambda: _synth_snare(rng, heavy=False),
        "drum_02_power_snare.wav": lambda: _synth_snare(rng, heavy=True),
        "drum_03_tom_high.wav": lambda: _synth_tom(rng, 360.0, 238.0, 0.115),
        "drum_04_tom_hi_mid.wav": lambda: _synth_tom(rng, 295.0, 195.0, 0.125),
        "drum_05_hihat_closed.wav": lambda: _synth_hihat(rng, crash=False),
        "drum_06_crash_accent.wav": lambda: _synth_hihat(rng, crash=True),
        "drum_07_rim_hit.wav": lambda: _synth_rim_hit(rng),
        "drum_08_tom_mid.wav": lambda: _synth_tom(rng, 240.0, 158.0, 0.140),
        "drum_09_tom_low_mid.wav": lambda: _synth_tom(rng, 190.0, 122.0, 0.160),
        "drum_10_tom_floor.wav": lambda: _synth_tom(rng, 142.0, 84.0, 0.190),
        "drum_11_tom_sub.wav": lambda: _synth_tom(rng, 102.0, 58.0, 0.220),
        "sfx_01_orange_roar.wav": lambda: _make_arcade_voice(
            rng, say_text="RAAAH!", say_voice="Ralph", say_rate=135, pitch_scale=0.68,
            target_dur=0.92, f0_start=118.0, f0_end=74.0,
            formants=((540.0, 160.0), (1050.0, 260.0), (2350.0, 420.0)), impact_layer=0.35, grit=2.7,
        ),
        "sfx_02_grab_free.wav": lambda: _make_arcade_voice(
            rng, say_text="HA! YAAH!", say_voice="Samantha", say_rate=250, pitch_scale=1.18,
            target_dur=0.40, f0_start=310.0, f0_end=215.0,
            formants=((780.0, 200.0), (1450.0, 320.0), (2850.0, 460.0)), impact_layer=0.22, grit=2.1,
        ),
        "sfx_03_orch_hit.wav": lambda: _synth_orch_hit(rng),
        "sfx_04_df_hit_p1.wav": lambda: _synth_df_impact(rng, 1.15, 0.215),
        "sfx_05_orange_fast.wav": lambda: _make_arcade_voice(
            rng, say_text="GRAAH!", say_voice="Ralph", say_rate=190, pitch_scale=0.92,
            target_dur=0.58, f0_start=145.0, f0_end=92.0,
            formants=((600.0, 180.0), (1180.0, 280.0), (2550.0, 440.0)), impact_layer=0.32, grit=2.5,
        ),
        "sfx_06_bounce.wav": lambda: _synth_bounce(),
        "sfx_07_player_damage.wav": lambda: _make_arcade_voice(
            rng, say_text="UGH!", say_voice="Ralph", say_rate=230, pitch_scale=1.18,
            target_dur=0.23, f0_start=230.0, f0_end=135.0,
            formants=((560.0, 170.0), (1180.0, 260.0), (2450.0, 400.0)), impact_layer=0.42, grit=2.4,
        ),
        "sfx_08_grab_fixed.wav": lambda: _make_arcade_voice(
            rng, say_text="TOH!", say_voice="Samantha", say_rate=270, pitch_scale=1.24,
            target_dur=0.34, f0_start=345.0, f0_end=240.0,
            formants=((680.0, 180.0), (1320.0, 300.0), (2750.0, 440.0)), impact_layer=0.24, grit=2.2,
        ),
        "sfx_09_slash_ring.wav": lambda: _synth_ring_slash(rng, deep=False),
        "sfx_10_explosion_heavy.wav": lambda: _synth_explosion(rng, fast=False),
        "sfx_11_explosion_fast.wav": lambda: _synth_explosion(rng, fast=True),
        "sfx_12_df_hit_p3.wav": lambda: _synth_df_impact(rng, 0.96, 0.245),
        "sfx_13_df_hit_p4.wav": lambda: _synth_df_impact(rng, 0.88, 0.265),
        "sfx_14_df_hit_p5.wav": lambda: _synth_df_impact(rng, 0.80, 0.285),
        "sfx_15_boss_hit.wav": lambda: _make_arcade_voice(
            rng, say_text="GAAH!", say_voice="Ralph", say_rate=205, pitch_scale=0.86,
            target_dur=0.38, f0_start=175.0, f0_end=98.0,
            formants=((640.0, 190.0), (1220.0, 290.0), (2600.0, 440.0)), impact_layer=0.48, grit=2.6,
        ),
        "sfx_16_df_hit_p2.wav": lambda: _synth_df_impact(rng, 1.05, 0.230),
        "sfx_17_gs_ring.wav": lambda: _synth_ring_slash(rng, deep=True),
    }

    written = 0
    restored_count = 0
    for filename, synth_fn in synth_builders.items():
        target = source_dir / filename
        if not overwrite and target.exists():
            continue
        cue = cue_by_wav[filename]
        sig = None
        want_orig = (
            pack_mode == "faithful"
            or (pack_mode == "hybrid" and cue.channel == "voice")
        )
        if want_orig and cue.orig_bank is not None and cue.orig_index is not None:
            bank_dir = orig_z80_bank_dir if cue.orig_bank == "z80" else orig_pcm_bank_dir
            sig = remaster_original_dpcm_cue(
                bank_dir,
                cue.orig_index,
                category=cue.channel,
                is_external_rom=(cue.orig_bank == "ext"),
                delay_override=cue.orig_delay_override,
            )
            if sig is not None:
                restored_count += 1
        if sig is None:
            sig = synth_fn()
        _write_wav_16bit(target, sig, SOURCE_SAMPLE_RATE)
        written += 1

    if overwrite or not manifest_path.exists():
        manifest = {
            "format": "gunstar-hd-pcm8-3ch",
            "pack_mode": pack_mode,
            "target_sample_rate": Z80_MIXER_SAMPLE_RATE,
            "chunk_bytes": CHUNK_BYTES,
            "expansion_bank_base": f"0x{EXPANSION_BANK_BASE:06X}",
            "expansion_bank_size": EXPANSION_BANK_SIZE,
            "cues": [
                {
                    "slot": cue.slot,
                    "name": cue.name,
                    "channel": cue.channel,
                    "command": cue.command,
                    "wav": cue.filename,
                    "gain": cue.gain,
                    "role": cue.role,
                }
                for cue in DEFAULT_CUES
            ],
        }
        manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8", newline="\n")
    print(
        f"HD PCM source pack ready: {source_dir} "
        f"({written} WAV(s) written, {restored_count} restored from original banks, mode={pack_mode})"
    )
    return manifest_path


# ---------------------------------------------------------------------------
# MD 8-Bit Mastering & 32 KiB Z80 Bank Packer (NumPy fast path + stdlib fallback)
# ---------------------------------------------------------------------------

def master_wav_to_signed_pcm8(
    samples: list[float],
    source_rate: int,
    *,
    target_rate: int = Z80_MIXER_SAMPLE_RATE,
    gain: float = 0.90,
    seed: int = 0,
) -> bytes:
    """Master float mono samples to 32-byte-padded signed 8-bit PCM for YM2612 DAC."""
    if not samples:
        return b""

    if _HAS_DSP:
        arr = np.asarray(samples, dtype=np.float64)
        arr = arr - float(np.mean(arr))
        if len(arr) > 32 and source_rate >= 8000:
            b, a = butter(2, 45.0 / (source_rate * 0.5), btype="high")
            arr = filtfilt(b, a, arr)
        if source_rate != target_rate:
            g = math.gcd(target_rate, source_rate)
            arr = resample_poly(arr, target_rate // g, source_rate // g)
        pk = float(np.max(np.abs(arr))) if len(arr) else 0.0
        if pk > 1e-6:
            arr = arr / pk
        arr = np.tanh(arr * 1.12) / math.tanh(1.12)
        arr = arr * max(0.0, min(1.0, gain))
        fade_in = min(len(arr) // 8, max(2, int(target_rate * 0.0008)))
        fade_out = min(len(arr) // 6, max(4, int(target_rate * 0.003)))
        if fade_in > 1:
            arr[:fade_in] *= np.linspace(0.0, 1.0, fade_in)
        if fade_out > 1:
            arr[-fade_out:] *= np.linspace(1.0, 0.0, fade_out)
        dither_rng = np.random.default_rng(seed)
        dither = (dither_rng.random(len(arr)) - dither_rng.random(len(arr))) / 127.0
        q = np.clip(np.round((arr + dither) * 127.0), -127, 127).astype(np.int8)
        raw = q.tobytes()
    else:
        mean = sum(samples) / len(samples)
        centered = [x - mean for x in samples]
        if source_rate != target_rate:
            out_len = max(1, int(round(len(centered) * target_rate / source_rate)))
            ratio = (len(centered) - 1) / max(1, out_len - 1) if out_len > 1 else 0.0
            resampled: list[float] = []
            for i in range(out_len):
                pos = i * ratio
                lo = int(pos)
                hi = min(len(centered) - 1, lo + 1)
                frac = pos - lo
                resampled.append(centered[lo] * (1.0 - frac) + centered[hi] * frac)
        else:
            resampled = centered
        pk = max((abs(x) for x in resampled), default=0.0)
        scale = (1.0 / pk) if pk > 1e-6 else 1.0
        norm = [math.tanh(x * scale * 1.12) / math.tanh(1.12) * max(0.0, min(1.0, gain)) for x in resampled]
        fade_in = min(len(norm) // 8, max(2, int(target_rate * 0.0008)))
        fade_out = min(len(norm) // 6, max(4, int(target_rate * 0.003)))
        for i in range(fade_in):
            norm[i] *= i / max(1, fade_in - 1)
        for i in range(fade_out):
            norm[len(norm) - fade_out + i] *= (fade_out - 1 - i) / max(1, fade_out - 1)
        prng = random.Random(seed)
        out_bytes = bytearray(len(norm))
        for i, val in enumerate(norm):
            d = (prng.random() - prng.random()) / 127.0
            iv = max(-127, min(127, int(round((val + d) * 127.0))))
            out_bytes[i] = iv & 0xFF
        raw = bytes(out_bytes)

    # Pad to 32-byte chunk boundary with silence (0x00) so Z80 32-byte refills
    # never cross a 32 KiB bank boundary mid-chunk.
    rem = len(raw) % CHUNK_BYTES
    if rem:
        raw += b"\x00" * (CHUNK_BYTES - rem)
    return raw


def _stage_overrides(stages: dict, by_slot: dict[int, dict]) -> dict[str, dict[int, dict]]:
    """Validate manifest ``stages`` and return {stage key: {slot: cue}}."""
    if not isinstance(stages, dict):
        raise HdPcmError("stages must map stage keys to cue lists")
    result: dict[str, dict[int, dict]] = {}
    for key, entries in stages.items():
        if key not in STAGE_TABLE_KEYS:
            raise HdPcmError(
                f"unknown stage table {key!r}; expected one of {', '.join(STAGE_TABLE_KEYS)}"
            )
        overrides: dict[int, dict] = {}
        for entry in entries or []:
            slot = int(entry["slot"])
            if not 0 <= slot <= LAST_CUE_SLOT:
                raise HdPcmError(f"stage table {key}: slot {slot} is not addressable (0..{LAST_CUE_SLOT})")
            if slot in overrides:
                raise HdPcmError(f"stage table {key}: slot {slot} listed twice")
            base = by_slot.get(slot) or {}
            if base.get("global"):
                raise HdPcmError(
                    f"stage table {key}: slot {slot} ({base.get('name', '?')}) is global and cannot be overridden"
                )
            channel = str(entry.get("channel", "drum" if slot < DRUM_SLOT_COUNT else "sfx"))
            if (slot < DRUM_SLOT_COUNT) != (channel == "drum"):
                raise HdPcmError(
                    f"stage table {key}: slot {slot} needs channel "
                    f"{'drum' if slot < DRUM_SLOT_COUNT else 'sfx or voice'}, got {channel!r}"
                )
            overrides[slot] = {**entry, "channel": channel}
        if overrides:
            result[key] = overrides
    return result


def _retag(table: bytearray, index: int) -> bytearray:
    copy = bytearray(table)
    copy[STAGE_TABLE_TAG_OFFSET] = index
    return copy


def _pack_cue(
    entry: dict,
    slot: int,
    source_dir: Path,
    target_rate: int,
    bank_base: int,
    bank_size: int,
    bank_payload: bytearray,
    packed_cache: dict[tuple[str, float], tuple[int, int]],
) -> bytes | None:
    """Master one cue into the bank (deduplicated) and return its 8-byte descriptor."""
    wav_name = str(entry["wav"])
    gain = float(entry.get("gain", 0.90))
    channel_name = str(entry.get("channel", "drum" if slot < DRUM_SLOT_COUNT else "sfx"))
    if channel_name not in CHANNEL_TAG_BY_NAME:
        raise HdPcmError(f"invalid channel {channel_name!r} for slot {slot}")
    channel_tag = CHANNEL_TAG_BY_NAME[channel_name]

    cache_key = (wav_name, round(gain, 4))
    if cache_key in packed_cache:
        rom_addr, chunks = packed_cache[cache_key]
    else:
        wav_path = source_dir / wav_name
        if not wav_path.is_file():
            raise HdPcmError(f"missing HD PCM WAV for slot {slot}: {wav_path}")
        samples, src_rate = _read_wav_float(wav_path)
        pcm = master_wav_to_signed_pcm8(
            samples,
            src_rate,
            target_rate=target_rate,
            gain=gain,
            seed=0x51A0 + slot,
        )
        if not pcm:
            return None
        assert len(pcm) % CHUNK_BYTES == 0
        assert len(bank_payload) % CHUNK_BYTES == 0
        rom_addr = bank_base + len(bank_payload)
        if len(bank_payload) + len(pcm) > bank_size:
            raise HdPcmError(
                f"HD PCM bank overflow on {wav_name}: "
                f"{len(bank_payload) + len(pcm)} > {bank_size}"
            )
        bank_payload.extend(pcm)
        chunks = len(pcm) // CHUNK_BYTES
        if chunks > 0xFFFF:
            raise HdPcmError(f"HD PCM cue {wav_name} exceeds 65535 chunks")
        packed_cache[cache_key] = (rom_addr, chunks)

    bank_num = rom_addr >> 15
    win_addr = 0x8000 | (rom_addr & 0x7FFF)
    return struct.pack("<BBHHBB", bank_num & 0xFF, (bank_num >> 8) & 0x01, win_addr, chunks, channel_tag, 0)


def pack_hd_pcm_bank(
    source_dir: Path,
    output_dir: Path,
    *,
    auto_generate: bool = True,
    pack_mode: str = "faithful",
    bank_size: int | None = None,
) -> tuple[Path, Path]:
    """Master all WAVs in source_dir/manifest.json into descriptors.bin + hd_pcm_bank.bin."""
    manifest_path = source_dir / "manifest.json"
    if not manifest_path.is_file():
        if auto_generate:
            generate_default_pack(source_dir, pack_mode=pack_mode)
        else:
            raise HdPcmError(f"HD PCM manifest not found: {manifest_path}")

    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    target_rate = int(manifest.get("target_sample_rate", Z80_MIXER_SAMPLE_RATE))
    bank_base = int(str(manifest.get("expansion_bank_base", f"0x{EXPANSION_BANK_BASE:X}")), 0)
    manifest_bank_size = int(manifest.get("expansion_bank_size", EXPANSION_BANK_SIZE))
    # A caller may shrink the bank to leave the top of the ROM to other expansion modules.
    bank_size = manifest_bank_size if bank_size is None else min(bank_size, manifest_bank_size)
    if bank_base & 0x7FFF:
        raise HdPcmError(f"expansion_bank_base 0x{bank_base:X} must be 32 KiB aligned")
    if bank_size < STAGE_TABLE_REGION_BYTES:
        raise HdPcmError(f"expansion_bank_size {bank_size} cannot hold the {STAGE_TABLE_REGION_BYTES}-byte stage tables")

    cues = manifest.get("cues", [])
    by_slot: dict[int, dict] = {}
    for entry in cues:
        slot = int(entry["slot"])
        if not 0 <= slot < DESCRIPTOR_SLOTS:
            raise HdPcmError(f"invalid HD PCM slot {slot}")
        by_slot[slot] = entry
    stage_overrides = _stage_overrides(manifest.get("stages") or {}, by_slot)

    # Stage tables occupy the start of the bank; PCM follows (32-byte aligned).
    bank_payload = bytearray(STAGE_TABLE_REGION_BYTES)
    packed_cache: dict[tuple[str, float], tuple[int, int]] = {}

    def build_table(entries: dict[int, dict], index: int) -> bytearray:
        table = bytearray(STAGE_TABLE_BYTES)
        for slot in range(DESCRIPTOR_SLOTS):
            entry = entries.get(slot)
            if entry and entry.get("wav"):
                descriptor = _pack_cue(
                    entry, slot, source_dir, target_rate, bank_base, bank_size,
                    bank_payload, packed_cache,
                )
                if descriptor:
                    table[slot * DESCRIPTOR_BYTES:(slot + 1) * DESCRIPTOR_BYTES] = descriptor
        table[STAGE_TABLE_TAG_OFFSET] = index
        return table

    descriptors = build_table(by_slot, 0)
    tables = [descriptors]
    for index, key in enumerate(STAGE_TABLE_KEYS, start=1):
        overrides = stage_overrides.get(key)
        tables.append(build_table({**by_slot, **overrides}, index) if overrides else
                      _retag(descriptors, index))
    bank_payload[:STAGE_TABLE_REGION_BYTES] = b"".join(tables)

    used_bytes = len(bank_payload) - STAGE_TABLE_REGION_BYTES
    bank_payload.extend(b"\xFF" * (bank_size - len(bank_payload)))

    output_dir.mkdir(parents=True, exist_ok=True)
    desc_path = output_dir / "descriptors.bin"
    bank_path = output_dir / "hd_pcm_bank.bin"
    desc_path.write_bytes(descriptors)
    bank_path.write_bytes(bank_payload)
    print(
        f"HD PCM BANK (3-ch): {used_bytes:,} / {bank_size:,} B used "
        f"({used_bytes / target_rate:.2f}s @ {target_rate} Hz, "
        f"{len(packed_cache)} unique cues, padded to {bank_size:,} B)"
    )
    if stage_overrides:
        summary = ", ".join(
            f"{key}: {', '.join(str(slot) for slot in sorted(slots))}"
            for key, slots in stage_overrides.items()
        )
        print(f"HD PCM stage tables: slot overrides -> {summary}")
    return desc_path, bank_path
