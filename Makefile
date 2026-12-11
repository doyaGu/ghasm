# Optional GNU make shortcuts; build.py is the cross-platform build entry.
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

COMMANDS = import-assets assets build verify reloc public-check check-symbols check-fixes check-practice clean
.PHONY: help $(COMMANDS)

help:
	"$(PYTHON)" build.py --help

$(COMMANDS):
	"$(PYTHON)" build.py $@ --config "$(ROM_CONFIG)" --manifest "$(SEGMENTS)" \
		--rom-output "$(REBUILT_ROM)" --sjasm "$(SJASM)" $(TOOLCHAIN_ARGS)
