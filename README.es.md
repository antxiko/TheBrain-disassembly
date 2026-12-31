# The Brain - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **The Brain** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 14.994 bytes de programa y 1.390 de datos con nombre; ni un byte sin asignar.
- Las **495 líneas de BASIC** explicadas, 13 rutinas con nombre.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Todo el juego es BASIC, sin código máquina. En texto, en `src/brain.bas`.
- Los seis tableros: [LOS TABLEROS](docs/es/LOS-TABLEROS.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/TheBrain-disassembly/es/>
(en inglés: <https://antxiko.github.io/TheBrain-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `brain.rom` (sha1 `208ce6cb...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
