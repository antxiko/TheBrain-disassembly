# El juego

![la portada](../imagenes/portada.png)

*The BRAIN* es un juego de memoria de ASCII. Se encienden unas casillas, cada una con su nota, y tienes que **repetirlas en el mismo orden**. Cada vez hay una más.

![una partida](../imagenes/uno_solo.gif)

*Cuatro casillas. Juega un programa nuestro, con las teclas, y se equivoca aposta en la quinta vuelta.*

Al principio te pregunta cuántas casillas quieres, **de 3 a 8**, y cuántos vais a jugar, **de 1 a 6**. Si aprietas RETURN sin escribir nada, son cuatro casillas y un jugador.

Si nadie toca nada, enseña una partida de muestra:

![la partida de muestra](../imagenes/muestra.gif)

## Los mandos

| | |
|---|---|
| Teclado | **cursores**, y **espacio** de botón |
| Joystick 1 | palanca y botón |
| Números | **1** a **8**, solo con cinco casillas o más |

Se juega con lo que aprietes para empezar. Las cuatro casillas de arriba van con las direcciones; las de abajo, con las mismas direcciones **y el botón apretado**. El dibujo de la derecha enseña qué direcciones valen en cada momento.

![con números](../imagenes/numeros.png)

*Con las teclas de números, cada casilla lleva el suyo.*

## Los puntos

Cada casilla acertada da puntos según cuántas haya en juego:

| Casillas | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| Puntos | 2 | 3 | 5 | 6 | 7 | 8 |

Las instrucciones dicen que da tantos puntos como casillas, pero con 3 y con 4 da uno menos.

## Uno solo

El MSX añade una casilla al azar en cada vuelta. Al primer fallo se acaba.

## Varios

![tres jugadores](../imagenes/tres.gif)

*Tres jugadores y ocho casillas.*

El orden sale a suertes. La primera casilla la pone el MSX y, a partir de ahí, **quien acierta elige la siguiente**. El que falla queda eliminado, con una calavera. El último sigue jugando solo hasta que falla, y sus casillas las pone ya el azar.

![el último jugador](../imagenes/ultimo.png)

![la clasificación](../imagenes/clasificacion.png)

## Cada vez más deprisa

Las notas se van acortando con los pasos:

| Pasos | 1 | 5 | 10 | 20 | 40 | 60 | 80 | 100 |
|---|---|---|---|---|---|---|---|---|
| Segundos | 0,60 | 0,43 | 0,32 | 0,21 | 0,12 | 0,07 | 0,04 | 0,03 |

*Segundos por nota, calculados con las cuentas del programa.*
