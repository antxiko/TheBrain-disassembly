# The Brain - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **The Brain** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 14,994 bytes of program and 1,390 of named data; not one byte unassigned.
- All **495 lines of BASIC** explained, 13 named routines.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The whole game is BASIC, with no machine code. As text, in `src/brain.bas`.
- The six boards: [THE BOARDS](docs/THE-BOARDS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/TheBrain-disassembly/>
(in Spanish: <https://antxiko.github.io/TheBrain-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `brain.rom` (sha1 `208ce6cb...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
