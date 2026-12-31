# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Líneas de BASIC | 495, todas explicadas |
| Bytes de programa | 14.994 |
| Todo lo demás | 1.390 bytes |
| Rutinas con nombre | 13 |
| sha1 del volcado | `208ce6cbff7402bfe52b1062e6b10ae09c0a3179` |

**No hay ni una instrucción en código máquina.** Todo el juego es un programa en MSX BASIC, que el MSX ejecuta directamente desde el cartucho.

El listado reensambla en el mismo cartucho, byte a byte. El programa en texto está en `src/brain.bas`, y vuelto a convertir da los mismos bytes. Las notas van a veces por grupos: una para varias líneas seguidas.

## Las rutinas

| Línea | Rutina | |
|---|---|---|
| 10000 | `portada_y_preguntas` (0x8656) | la portada y las preguntas |
| 11000 | `portada` (0x89DF) | la portada |
| 12000 | `instrucciones` (0x8C5F) | las instrucciones |
| 13000 | `muestra` (0x900F) | la partida de muestra |
| 18000 | `carga_caracteres` (0x9437) | los caracteres |
| 19000 | `mira_si_empieza` (0x9544) | ¿han pulsado? |
| 20000 | `juega` (0x95B5) | una partida |
| 21000 | `pon_la_pantalla` (0x98E0) | la pantalla |
| 22000 | `ensena` (0x9A8C) | enseñar la secuencia |
| 23000 | `pide` (0x9C4C) | pedir la respuesta |
| 24000 | `lee_casilla` (0x9F0D) | leer una casilla |
| 25000 | `dibuja_la_palanca` (0xA089) | el dibujo de la palanca |
| 30000 | `clasificacion` (0xA1A7) | la clasificación |

## La portada, a rayas

Las letras grandes no son un dibujo guardado: son 85 renglones de números que dicen **cuánto pintar y cuánto saltar**, por turnos (líneas 40000 a 40840). Se pinta el fondo, y las letras son lo que queda sin pintar.

## Las casillas

Cada casilla son 16 veces el mismo carácter, y encima un sprite con la mano. Para encenderla cambian solo el color del carácter y el dibujo del sprite.

## Qué direcciones valen

Cada tablero lleva una tabla con 18 números: qué casilla toca en cada dirección, sin botón y con él. Un −1 es que ahí no hay nada.

## La limpieza a tiempo

Antes de enseñar la secuencia, el programa pide `FRE("")` (línea 22009). Eso obliga al BASIC a ordenar la memoria de los textos **antes** de tocar. Si le tocara hacerlo a media secuencia, la música se cortaría.

## Qué se ha comprobado

- Los seis tableros, y partidas de uno, dos y tres jugadores, jugadas con las teclas en nuestro emulador.
- Los restos, comparados con el cartucho de *Mole*.
- El otro volcado que tenemos es el retocado.
- No está probado en un MSX de verdad.
