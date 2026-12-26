# Meganova - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Meganova** (Dinamic, 1988) para MSX, una cinta de dos caras, con tres fases que se cargan aparte.

- **100 %** del binario explicado: 11.882 bytes de código y 62.973 de datos con nombre; ni un byte sin asignar.
- **53,0 %** de las instrucciones comentadas, 678 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las tres fases, con su mapa y jugadas enteras: [LAS FASES](docs/es/LAS-FASES.md).
- Los nombres escritos al revés, el guardián que se escapa y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Meganova-disassembly/es/>
(en inglés: <https://antxiko.github.io/Meganova-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `meganova_a.tsx` (sha1 `8af2d72a...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
