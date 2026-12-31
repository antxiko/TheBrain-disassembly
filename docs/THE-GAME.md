# The game

![the title screen](imagenes/portada.png)

*The BRAIN* is a memory game by ASCII. Some cells light up, each with its own note, and you have to **repeat them in the same order**. Each time there is one more.

![a game](imagenes/uno_solo.gif)

*Four cells. A program of ours plays, using the keys, and gets the fifth round wrong on purpose.*

At the start it asks how many cells you want, **3 to 8**, and how many of you are playing, **1 to 6**. Pressing RETURN without typing anything gives you four cells and one player.

If nobody touches anything, it shows a sample game:

![the sample game](imagenes/muestra.gif)

## The controls

| | |
|---|---|
| Keyboard | **cursor keys**, with **space** as the button |
| Joystick 1 | stick and button |
| Numbers | **1** to **8**, only with five cells or more |

You play with whatever you press to start. The four upper cells go with the directions; the lower ones, with the same directions **and the button held down**. The drawing on the right shows which directions work at any moment.

![with numbers](imagenes/numeros.png)

*With the number keys, each cell shows its own.*

## The points

Each cell you get right scores according to how many are in play:

| Cells | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| Points | 2 | 3 | 5 | 6 | 7 | 8 |

The instructions say the points match the number of cells, but with 3 and 4 you get one less.

## On your own

The MSX adds a cell at random each round. The first mistake ends the game.

## Several players

![three players](imagenes/tres.gif)

*Three players and eight cells.*

The order is drawn at random. The MSX sets the first cell and, from then on, **whoever gets it right chooses the next one**. Anyone who fails is out, marked with a skull. The last one plays on alone until they fail, and chance picks their cells.

![the last player](imagenes/ultimo.png)

![the ranking](imagenes/clasificacion.png)

## Faster and faster

The notes get shorter as the steps add up:

| Steps | 1 | 5 | 10 | 20 | 40 | 60 | 80 | 100 |
|---|---|---|---|---|---|---|---|---|
| Seconds | 0.60 | 0.43 | 0.32 | 0.21 | 0.12 | 0.07 | 0.04 | 0.03 |

*Seconds per note, worked out from the program's own sums.*
