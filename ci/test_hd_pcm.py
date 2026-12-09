"""ROM-free unit tests for the 2 MiB 3-channel HD PCM mastering and banking pipeline."""

from __future__ import annotations

import json
import math
from pathlib import Path
import struct
import sys
import tempfile
import unittest
import wave

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from tools.gnu_toolchain import GnuModuleSpec, _group_linker_script  # noqa: E402
from tools.hd_pcm_pipeline import (  # noqa: E402
    CHUNK_BYTES,
    DESCRIPTOR_BYTES,
    DESCRIPTOR_SLOTS,
    EXPANSION_BANK_BASE,
    EXPANSION_BANK_SIZE,
    Z80_MIXER_SAMPLE_RATE,
    HdPcmError,
    master_wav_to_signed_pcm8,
    pack_hd_pcm_bank,
)


def _write_test_wav(path: Path, samples: list[float], sample_rate: int = 44100) -> None:
    pcm16 = b"".join(struct.pack("<h", max(-32767, min(32767, int(round(s * 32767.0))))) for s in samples)
    with wave.open(str(path), "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(sample_rate)
        wf.writeframes(pcm16)


class HdPcmPipelineTests(unittest.TestCase):
    def test_master_wav_chunk_alignment_and_signed_bounds(self) -> None:
        sine = [math.sin(2.0 * math.pi * 440.0 * i / 44100.0) for i in range(4410)]
        pcm = master_wav_to_signed_pcm8(sine, 44100, target_rate=Z80_MIXER_SAMPLE_RATE, gain=0.8, seed=42)
        self.assertGreater(len(pcm), 0)
        self.assertEqual(CHUNK_BYTES, 32)
        self.assertEqual(len(pcm) % CHUNK_BYTES, 0)
        signed = [struct.unpack("<b", bytes([b]))[0] for b in pcm]
        self.assertGreaterEqual(min(signed), -127)
        self.assertLessEqual(max(signed), 127)
        pcm2 = master_wav_to_signed_pcm8(sine, 44100, target_rate=Z80_MIXER_SAMPLE_RATE, gain=0.8, seed=42)
        self.assertEqual(pcm, pcm2)

    def test_master_wav_empty_input(self) -> None:
        self.assertEqual(master_wav_to_signed_pcm8([], 44100), b"")

    def test_pack_bank_3ch_routing_dedup_and_bank_crossing(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            src = Path(tmp) / "src"
            out = Path(tmp) / "out"
            src.mkdir()
            # 36,000 samples @ Z80_MIXER_SAMPLE_RATE (> 32 KiB) forces Slot 1 into bank 0x21.
            long_sig = [0.6 * math.sin(2.0 * math.pi * 220.0 * i / Z80_MIXER_SAMPLE_RATE) for i in range(36000)]
            short_sig = [0.5 * math.sin(2.0 * math.pi * 660.0 * i / Z80_MIXER_SAMPLE_RATE) for i in range(640)]
            _write_test_wav(src / "long.wav", long_sig, Z80_MIXER_SAMPLE_RATE)
            _write_test_wav(src / "short.wav", short_sig, Z80_MIXER_SAMPLE_RATE)

            manifest = {
                "format": "gunstar-hd-pcm8-3ch",
                "target_sample_rate": Z80_MIXER_SAMPLE_RATE,
                "expansion_bank_base": f"0x{EXPANSION_BANK_BASE:06X}",
                "expansion_bank_size": 0x20000,
                "cues": [
                    {"slot": 0, "name": "long", "channel": "drum", "command": "0x81", "wav": "long.wav", "gain": 0.8},
                    {"slot": 1, "name": "short", "channel": "drum", "command": "0x82", "wav": "short.wav", "gain": 0.8},
                    {"slot": 12, "name": "sfx_alias", "channel": "sfx", "command": "0xE0", "wav": "short.wav", "gain": 0.8},
                    {"slot": 14, "name": "voice_cue", "channel": "voice", "command": "0xE2", "wav": "short.wav", "gain": 0.8},
                    {"slot": 30, "name": "sentinel", "channel": "sfx", "command": "0xF2", "wav": None, "gain": 0.0},
                ],
            }
            (src / "manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
            desc_path, bank_path = pack_hd_pcm_bank(src, out, auto_generate=False)

            desc = desc_path.read_bytes()
            bank = bank_path.read_bytes()
            self.assertEqual(len(desc), DESCRIPTOR_SLOTS * DESCRIPTOR_BYTES)
            self.assertEqual(len(bank), 0x20000)

            b0_lo, b0_hi, addr0, chunks0, ch0, _ = struct.unpack_from("<BBHHBB", desc, 0)
            self.assertEqual(b0_lo, EXPANSION_BANK_BASE >> 15)
            self.assertEqual(b0_hi, 0)
            self.assertEqual(addr0, 0x8000)
            self.assertEqual(chunks0, 36000 // CHUNK_BYTES)
            self.assertEqual(ch0, 0)

            b1_lo, b1_hi, addr1, chunks1, ch1, _ = struct.unpack_from("<BBHHBB", desc, 1 * DESCRIPTOR_BYTES)
            self.assertEqual(b1_lo, (EXPANSION_BANK_BASE >> 15) + 1)
            self.assertEqual(b1_hi, 0)
            self.assertEqual(addr1, 0x8000 | (36000 & 0x7FFF))
            self.assertEqual(chunks1, 640 // CHUNK_BYTES)
            self.assertEqual(ch1, 0)

            # Slot 12 (sfx) and Slot 14 (voice) share ROM payload with Slot 1 but carry tags 1 and 2.
            _, _, addr12, chunks12, ch12, _ = struct.unpack_from("<BBHHBB", desc, 12 * DESCRIPTOR_BYTES)
            _, _, addr14, chunks14, ch14, _ = struct.unpack_from("<BBHHBB", desc, 14 * DESCRIPTOR_BYTES)
            self.assertEqual((addr12, chunks12, ch12), (addr1, chunks1, 1))
            self.assertEqual((addr14, chunks14, ch14), (addr1, chunks1, 2))

            _, _, _, chunks30, _, _ = struct.unpack_from("<BBHHBB", desc, 30 * DESCRIPTOR_BYTES)
            self.assertEqual(chunks30, 0)
            self.assertEqual(bank[-16:], b"\xFF" * 16)

    def test_pack_bank_rejects_overflow(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            src = Path(tmp) / "src"
            out = Path(tmp) / "out"
            src.mkdir()
            sig = [0.5] * 2048
            _write_test_wav(src / "too_big.wav", sig, Z80_MIXER_SAMPLE_RATE)
            manifest = {
                "target_sample_rate": Z80_MIXER_SAMPLE_RATE,
                "expansion_bank_base": "0x100000",
                "expansion_bank_size": 1024,
                "cues": [{"slot": 0, "name": "big", "channel": "drum", "wav": "too_big.wav", "gain": 0.8}],
            }
            (src / "manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
            with self.assertRaises(HdPcmError):
                pack_hd_pcm_bank(src, out, auto_generate=False)

    def test_linker_script_pins_hd_pcm_bank_at_1mib(self) -> None:
        base_spec = GnuModuleSpec(Path("base.s"), ".rom.base", 0x000000, 0x0FF000)
        hd_spec = GnuModuleSpec(Path("hd.s"), ".rom.hd_pcm_bank", EXPANSION_BANK_BASE, EXPANSION_BANK_SIZE)
        script = _group_linker_script((base_spec, hd_spec), relocatable=True, allow_external_provide=False)
        self.assertIn("ASSERT((LOADADDR(.rom.base) + SIZEOF(.rom.base)) <= 0x00100000", script)
        self.assertIn(".rom.hd_pcm_bank 0x00100000 :", script)
        self.assertIn("ASSERT(SIZEOF(.rom.hd_pcm_bank) == 0x100000", script)
        self.assertIn("__rom_load_end = LOADADDR(.rom.hd_pcm_bank) + SIZEOF(.rom.hd_pcm_bank);", script)


if __name__ == "__main__":
    unittest.main()
