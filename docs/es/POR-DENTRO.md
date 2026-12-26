# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `meganova_a.tsx` (45.543 bytes, sha1 `8af2d72a33c0c35b20eb77a2ad6604c97fdaf05b`) y `meganova_b.tsx` (30.334 bytes):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los cinco listados, vuelve a montar las dos cintas con ellos y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los cinco listados | 74.855 |
| de ellos, código | 11.882 |
| y datos, con nombre | 62.973 |
| bytes sin identificar | 0 |
| instrucciones | 5.599 |
| instrucciones comentadas | 2.970 (53,0 %) |
| rutinas y etiquetas | 678 |

El ritmo sale de contar ciclos en nuestro emulador, a 50 Hz: no está comparado con un MSX.

## Las cintas

| | Listado | Qué es |
|---|---|---|
| cara A, pa | `pantalla.asm` | la pantalla de carga, una biblioteca de rutinas y las letras |
| cara A, ju | `juego.asm` | el juego |
| cara A, A | `fase1.asm` | la primera fase |
| cara B, b y c | `fase2.asm` y `fase3.asm` | las otras dos |

El juego lee las fases de la cinta **él solo**, y no hace caso de lo que dicen sus cabeceras: las pone donde quiere (0x9C4D de `juego.asm`). La biblioteca es la de [Army Moves](https://antxiko.github.io/ArmyMoves-disassembly/es/), con un byte cambiado.

| En `juego.asm` | |
|---|---|
| `bucle` (0x9CC8) | el bucle |
| `mando` (0xA118) | leer los mandos |
| `tiro_triple` (0xA2ED) | el disparo triple |
| `mueve_tiros` (0xA323) | los tiros |
| `solitario` (0xA452) | los enemigos sueltos |
| `premio_velocidad` (0xAA48) | la velocidad |
| `entra_en_sanmuloc` (0xB065) | la entrada en Sanmuloc |
| `corre_ventana` (0xB1A9) | el fondo corre |
| `acaba_fase3` (0xB37D) | el final |
| `ficha_en` (0xB56C) | chocar con el fondo |
| `menu` (0xB80E) | el menú |
| `pide_clave` (0xBA11) | la clave |
| `v_efecto` (0xBB80) | los efectos |
| `v_para_musica` (0xBCAC) | la música |
| `patrulla` (0xBECB) | las patrullas |
| `se_tocan` (0xC254) | chocar con otra cosa |

## Una fase, en listas

- **El fondo son 968 columnas.** Cada una apunta a una de 256 columnas distintas de 13 piezas, y las piezas son 256 (0x5868 de `fase1.asm`).
- **Todo está apuntado por columna**: cada patrulla, cada enemigo suelto y cada cápsula salen al llegar el mapa a la suya.
- **Los enemigos siguen una lista de pasos**, dirección a dirección, y en cada paso se dice si disparan. **El juego no usa el azar**: con las mismas teclas pasa siempre lo mismo.
- **Hay una lista de piezas que matan y otra de piezas que solo paran.**

## Correr medio carácter

El fondo avanza de cuatro en cuatro puntos con una instrucción del Z80 que casi nadie usa, `rld`: pasa medio byte de cada uno al de al lado, 29 veces por línea y en 104 líneas (0xB1AE). Así salen unas ocho imágenes por segundo.
