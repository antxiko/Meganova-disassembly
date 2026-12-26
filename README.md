# Meganova - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Meganova** (Dinamic, 1988) for the MSX, a two-sided tape, with three stages loaded separately.

- **100 %** of the binary explained: 11,882 bytes of code and 62,973 of named data; not one byte unassigned.
- **53.0 %** of the instructions commented, 678 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The three stages, with their maps and played in full: [THE STAGES](docs/THE-STAGES.md).
- The names written backwards, the guardian that gets away and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Meganova-disassembly/>
(in Spanish: <https://antxiko.github.io/Meganova-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `meganova_a.tsx` (sha1 `8af2d72a...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
