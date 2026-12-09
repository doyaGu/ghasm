PYTHON ?= python3
.DEFAULT_GOAL := help

ROM_CONFIG ?= config/rom.toml
SEGMENTS ?= config/segments.toml
REBUILT_ROM ?= build/gas/game.bin
CROSS_COMPILE ?= m68k-elf-
SJASM ?= sjasm
SGDK ?=

ifneq ($(strip $(SGDK)),)
TOOLCHAIN_ARGS = --sgdk "$(SGDK)"
else
TOOLCHAIN_ARGS = --tool-prefix "$(CROSS_COMPILE)"
endif

.PHONY: help import-assets assets build verify reloc public-check check-symbols clean

help:
	@echo "ghasm - Gunstar Heroes (USA) M68K/Z80 Disassembly"
	@echo ""
	@echo "  make import-assets   one-time local asset extraction from your USA ROM"
	@echo "  make assets          rebuild Z80 binaries and local developer resources"
	@echo "  make build           assemble and link exact ROM offline -> $(REBUILT_ROM)"
	@echo "  make verify          build and verify exact USA ROM SHA-256"
	@echo "  make reloc           build and verify shifted relocatable ROM"
	@echo "  make check-symbols   verify symbol declarations (no ROM required)"
	@echo "  make public-check    check tracked files, CLI imports and symbols (no ROM required)"
	@echo "  make clean           remove build/ output directory"

import-assets:
	"$(PYTHON)" tools/import_local_assets.py --config $(ROM_CONFIG) --manifest $(SEGMENTS)
	"$(PYTHON)" tools/resource_pipeline.py extract --config $(ROM_CONFIG)

assets:
	"$(PYTHON)" -c "from pathlib import Path; Path('build/gas').mkdir(parents=True, exist_ok=True)"
	"$(SJASM)" -q asm/system/z80_bootstrap.z80 build/gas/z80_bootstrap.bin
	"$(PYTHON)" tools/resource_pipeline.py build --config $(ROM_CONFIG)
	"$(SJASM)" -q -i./ asm/sound/z80_driver.z80 build/gas/z80_driver.bin

build: assets check-symbols
	"$(PYTHON)" tools/gas_build.py --accepted-root asm \
		--direct-binary-resources \
		--binary-input build/gas/z80_driver.bin,.rom.z80_driver,0x0666B4,0x001F28,Z80Driver_Image \
		--manifest $(SEGMENTS) --bridge-report summary --require-no-bridge \
		--no-external-provide \
		--rom-output $(REBUILT_ROM) --offline \
		--output-dir build/gas/offline $(TOOLCHAIN_ARGS) --config $(ROM_CONFIG)

verify: build
	"$(PYTHON)" tools/audit_offline_build.py --config $(ROM_CONFIG) \
		--manifest $(SEGMENTS) --rebuilt $(REBUILT_ROM)

reloc: assets check-symbols
	"$(PYTHON)" tools/gas_build.py --accepted-root asm \
		--direct-binary-resources \
		--binary-input build/gas/z80_driver.bin,.rom.z80_driver,0x0666B4,0x001F28,Z80Driver_Image \
		--manifest $(SEGMENTS) --require-no-bridge --relocatable --offline \
		--pad-before .rom.interrupt_system.head=0x100 \
		--pad-before .rom.resource.main_rom_dpcm_sample_bank=0x100 \
		--rom-output build/gas/reloc/game-shifted.bin \
		--output-dir build/gas/reloc $(TOOLCHAIN_ARGS) --config $(ROM_CONFIG)

public-check:
	"$(PYTHON)" -m unittest discover -s ci -p 'test_*.py'
	"$(PYTHON)" ci/check_public.py
	$(MAKE) check-symbols PYTHON="$(PYTHON)"

check-symbols:
	"$(PYTHON)" tools/check_symbol_consistency.py --asm-root asm \
		--config $(ROM_CONFIG) --manifest $(SEGMENTS)

clean:
	"$(PYTHON)" -c "from pathlib import Path; import shutil; p=Path('build'); shutil.rmtree(p) if p.is_dir() else None"
