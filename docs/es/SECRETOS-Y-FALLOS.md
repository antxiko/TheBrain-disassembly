# Secretos y fallos

## Se puede ganar

Al pasar de **10.000 puntos** el juego se para, pone GOOD y luego «¡¡Magnífico!!».

![GOOD](../imagenes/good.png)

![magnífico](../imagenes/magnifico.png)

*Aquí los puntos los hemos escrito en la memoria: 9.999, y una casilla acertada.*

Jugando solo y sin fallar, haría falta recordar una lista así de larga:

| Casillas | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| Pasos | 100 | 82 | 63 | 58 | 53 | 50 |

## Lo que hay detrás del programa es de Mole

Al final del cartucho sobran unos 1.300 bytes que no lee nadie. **1.342 están también en *Mole***, otro cartucho de ASCII del mismo año, y en la misma dirección (0xBAB2 a 0xBFEF). En [3D Tennis](https://antxiko.github.io/3DTennis-disassembly/es/) pasa lo mismo con otro juego. Parece que los cartuchos se grababan copiando la memoria tal como estaba.

## Una pregunta que no se puede saltar

La línea 10260 mira una variable, `SD`, para no preguntar por las teclas de números. **Nadie la pone nunca.**

Con cuatro casillas tampoco pregunta, aunque las instrucciones dicen que entonces ya valen los números.

## Fuera de Japón no iría bien

Los marcadores usan `PRINT USING "&   &"`. Ese `&` solo vale en el BASIC japonés: en los demás MSX es `\`. Hay un volcado retocado hace poco, con la firma *MSX support improved by GDX*, que lo arregla mirando de qué país es el MSX.

## Una salida con atajo

Para dejar la portada en cuanto pulsas, el programa hace `RETURN 19030`: vuelve de una rutina, pero a otra línea, y desde ahí un segundo `RETURN` sale de la portada entera. El autor lo dejó comentado: *from demo sub*.
