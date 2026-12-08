# Developer resource sources

This gitignored directory holds local editable assets extracted from your
legally obtained USA ROM (`make import-assets`) that deterministically rebuild
the ROM's graphics, palettes, maps, text scripts, and audio payloads.

The extracted files remain local because they are derived from copyrighted
commercial assets. The repository commits only the bidirectional converters,
metadata schemas, and assembly integration modules. Rebuilt binary payloads
are placed in gitignored `assets/generated/` by `make assets`.
