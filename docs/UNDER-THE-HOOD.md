# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Lines of BASIC | 495, all explained |
| Bytes of program | 14,994 |
| Everything else | 1,390 bytes |
| Named routines | 13 |
| sha1 of the dump | `208ce6cbff7402bfe52b1062e6b10ae09c0a3179` |

**There isn't a single machine code instruction.** The whole game is an MSX BASIC program, which the MSX runs straight from the cartridge.

The listing reassembles into the same cartridge, byte for byte. The program as text is in `src/brain.bas`, and converting it back gives the same bytes. The notes, in Spanish, sometimes go in groups: one for several lines in a row.

## The routines

| Line | Routine | |
|---|---|---|
| 10000 | `portada_y_preguntas` (0x8656) | the title screen and the questions |
| 11000 | `portada` (0x89DF) | the title screen |
| 12000 | `instrucciones` (0x8C5F) | the instructions |
| 13000 | `muestra` (0x900F) | the sample game |
| 18000 | `carga_caracteres` (0x9437) | the characters |
| 19000 | `mira_si_empieza` (0x9544) | has anyone pressed? |
| 20000 | `juega` (0x95B5) | a game |
| 21000 | `pon_la_pantalla` (0x98E0) | the screen |
| 22000 | `ensena` (0x9A8C) | showing the sequence |
| 23000 | `pide` (0x9C4C) | asking for the answer |
| 24000 | `lee_casilla` (0x9F0D) | reading a cell |
| 25000 | `dibuja_la_palanca` (0xA089) | the drawing of the stick |
| 30000 | `clasificacion` (0xA1A7) | the ranking |

## The title screen, in stripes

The big letters aren't a stored picture: they are 85 rows of numbers saying **how much to paint and how much to skip**, in turns (lines 40000 to 40840). The background is what gets painted, and the letters are what is left unpainted.

## The cells

Each cell is the same character 16 times, with a sprite of the hand on top. To light it up, only the colour of the character and the drawing of the sprite change.

## Which directions work

Each board has a table of 18 numbers: which cell each direction means, without the button and with it. A −1 means there is nothing there.

## Tidying up in time

Before showing the sequence, the program asks for `FRE("")` (line 22009). That makes BASIC tidy its text memory **before** playing. If it had to do it halfway through, the music would stop.

## What we checked

- The six boards, and games with one, two and three players, played with the keys on our emulator.
- The leftovers, compared with the *Mole* cartridge.
- The other dump we have is the retouched one.
- It has not been tried on a real MSX.
