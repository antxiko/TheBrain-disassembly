# Secrets and bugs

## You can win

Past **10,000 points** the game stops, says GOOD and then "Magnificent!!".

![GOOD](imagenes/good.png)

![magnificent](imagenes/magnifico.png)

*Here we wrote the points into memory: 9,999, plus one right cell.*

Playing alone without a mistake, you would have to remember a list this long:

| Cells | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| Steps | 100 | 82 | 63 | 58 | 53 | 50 |

## What follows the program is from Mole

At the end of the cartridge there are some 1,300 bytes nobody reads. **1,342 of them are also in *Mole***, another ASCII cartridge from the same year, at the same address (0xBAB2 to 0xBFEF). The same happens in [3D Tennis](https://antxiko.github.io/3DTennis-disassembly/) with another game. It looks as if the cartridges were made by copying memory just as it was.

## A question you can't skip

Line 10260 checks a variable, `SD`, to avoid asking about the number keys. **Nothing ever sets it.**

With four cells it doesn't ask either, although the instructions say numbers already work then.

## It wouldn't work well outside Japan

The scoreboards use `PRINT USING "&   &"`. That `&` only works in Japanese BASIC: on other MSX computers it is `\`. There is a recently retouched dump, signed *MSX support improved by GDX*, which fixes it by checking which country the MSX is from.

## A way out with a shortcut

To leave the title screen as soon as you press, the program does `RETURN 19030`: it returns from a routine, but to another line, and from there a second `RETURN` leaves the whole title screen. The author left a comment on it: *from demo sub*.
