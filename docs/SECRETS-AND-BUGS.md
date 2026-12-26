# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## Read it backwards

The names of the places are Spanish words backwards. **SANMULOC is COLUMNAS**, "columns", and inside there is a hall of columns. And **HOTNIREBAL is LABERINTOH**, "labyrinth" with an odd H: the maze of corridors in the second stage.

## The codes, and others that work

The codes are **26719** and **16640**, always the same. The program only compares the bottom two bytes of the number (0xBA71 and 0xBAEC in `juego.asm`), so there are more that work:

| Stage | The one it gives | These work too |
|---|---|---|
| Second | 26719 | 92255 and -38817 |
| Third | 16640 | 82176 and -48896 |

## If the guardian gets away

![the guardian gets away](imagenes/guardian_se_escapa.gif)

In the first stage, if you do not beat the guardian before it leaves, **the stage can no longer end** (0xAD79). The map runs out, but the background keeps moving and the program paints whatever it finds in the memory. Only losing a life puts it right.

And mind the weapon: the double shots do not count. With the double shot on (put there by hand, in the memory), the best game we have found lands 16 of the 18 shots needed. It is no proof that it is impossible, but it looks like it.

## The pause is lifted with another key

The pause is set with RETURN and **lifted with SHIFT** (0xA311). The program means it to be lifted with the fire key, but that place is only filled in if you have chosen the keys or the joystick on the menu.

## Seven ships that never come out

In the first stage, seven enemies are down to come out at a point on the map **that does not exist** (0x7C38 in `fase1.asm`). And the last patrol of the third is **three clouds of smoke**: they wear the drawing of an explosion instead of a ship's.

## ESC went out to BASIC

The library the game uses goes back to BASIC with ESC. The loader covers it up with one statement, `POKE 54734,0`. Without it, ESC on the menu takes you out of the game.

## The weapon you no longer have

On losing a life you lose the weapon, but the drawing on the panel **does not change until a key is pressed** (0x9FAE).

## Left behind on the tape

![the guardian, the other way round](imagenes/guardian_sin_usar.png)

*The guardian, facing the other way. It never appears.*

- The part that changed the colour of the window, **covered up with a `ret`** (0x8C15): that is why each stage has a single colour.
- A value written to the fixed memory, where it does nothing (0xAAB1).
- Scraps of **MSX-DOS** and a file name, `pantallagra`. We suppose the tape was prepared on an MSX with a disk drive.
