# Copyright and licensing

This project reconstructs the Motorola 68000 and Z80 source of *Gunstar Heroes*
(SEGA / Treasure, 1993). The assembly reconstructs the original game's code and
data structures. Rights in the original game and associated materials remain
with their respective rights holders.

This repository does not grant a license to the original game, its code,
artwork, maps, text, music, audio, or trademarks. The project is not affiliated
with or endorsed by SEGA or Treasure.

## Original tooling

The MIT license in [LICENSE.tools](LICENSE.tools) applies only to the original
Python code in `build.py`, `src/tools/`, `tools/` and `ci/`. These build, conversion,
verification and CI tools are maintained separately from the reconstructed game.

That license does not cover the assembly reconstruction, original game
materials, or other repository files. Publication of the repository does not
grant a blanket license to its contents.

## Local resources

Original ROM images and extracted graphics, maps, text and audio are excluded
from the tracked source tree. Building requires a user-supplied USA ROM matching
the SHA-256 in `config/rom.toml`. Extracted, editable and generated resource
files, along with rebuilt ROMs, remain local and must not be included in source
releases or uploaded as build artifacts.
