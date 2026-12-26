# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `meganova_a.tsx` (45,543 bytes, sha1 `8af2d72a33c0c35b20eb77a2ad6604c97fdaf05b`) and `meganova_b.tsx` (30,334 bytes):

    make              # trace, listings, the tapes put together byte by byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the five listings, puts both tapes back together with them and compares all of them with the originals.

## The figures

| | |
|---|---|
| bytes in the five listings | 74,855 |
| of which, code | 11,882 |
| and data, all named | 62,973 |
| unidentified bytes | 0 |
| instructions | 5,599 |
| commented instructions | 2,970 (53.0%) |
| routines and labels | 678 |

The pace comes from counting cycles on our emulator, at 50 Hz: it has not been compared with an MSX.

## The tapes

| | Listing | What it is |
|---|---|---|
| side A, pa | `pantalla.asm` | the loading screen, a library of routines and the letters |
| side A, ju | `juego.asm` | the game |
| side A, A | `fase1.asm` | the first stage |
| side B, b and c | `fase2.asm` and `fase3.asm` | the other two |

The game reads the stages off the tape **by itself**, and pays no attention to what their headers say: it puts them where it likes (0x9C4D in `juego.asm`). The library is that of [Army Moves](https://antxiko.github.io/ArmyMoves-disassembly/), with one byte changed.

| In `juego.asm` | |
|---|---|
| `bucle` (0x9CC8) | the loop |
| `mando` (0xA118) | reading the controls |
| `tiro_triple` (0xA2ED) | the triple shot |
| `mueve_tiros` (0xA323) | the shots |
| `solitario` (0xA452) | the lone enemies |
| `premio_velocidad` (0xAA48) | the speed |
| `entra_en_sanmuloc` (0xB065) | the way into Sanmuloc |
| `corre_ventana` (0xB1A9) | the background runs |
| `acaba_fase3` (0xB37D) | the ending |
| `ficha_en` (0xB56C) | crashing into the background |
| `menu` (0xB80E) | the menu |
| `pide_clave` (0xBA11) | the code |
| `v_efecto` (0xBB80) | the effects |
| `v_para_musica` (0xBCAC) | the music |
| `patrulla` (0xBECB) | the patrols |
| `se_tocan` (0xC254) | crashing into something else |

## A stage, in lists

- **The background is 968 columns.** Each points to one of 256 different columns of 13 pieces, and there are 256 pieces (0x5868 in `fase1.asm`).
- **Everything is noted down by column**: each patrol, each lone enemy and each capsule come out when the map reaches theirs.
- **The enemies follow a list of steps**, direction by direction, and each step says whether they fire. **The game does not use chance**: with the same keys the same always happens.
- **There is a list of pieces that kill and another of pieces that only stop you.**

## Shifting half a character

The background moves four dots at a time with a Z80 instruction hardly anybody uses, `rld`: it passes half a byte of each to the next, 29 times per line and over 104 lines (0xB1AE). That gives some eight pictures per second.
