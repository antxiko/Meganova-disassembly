# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## Léelo al revés

Los nombres de los sitios son palabras del revés. **SANMULOC es COLUMNAS**, y dentro hay una sala de columnas. Y **HOTNIREBAL es LABERINTOH**: el laberinto de pasillos de la segunda fase.

## Las claves, y otras que valen

Las claves son **26719** y **16640**, siempre las mismas. El programa solo compara los dos bytes de abajo del número (0xBA71 y 0xBAEC de `juego.asm`), así que hay más que valen:

| Fase | La que da | También valen |
|---|---|---|
| Segunda | 26719 | 92255 y -38817 |
| Tercera | 16640 | 82176 y -48896 |

## Si el guardián se escapa

![el guardián se escapa](../imagenes/guardian_se_escapa.gif)

En la primera fase, si no vences al guardián antes de que se vaya, **la fase ya no puede acabar** (0xAD79). El mapa se termina, pero el fondo sigue avanzando y el programa pinta lo que encuentra en la memoria. Solo se arregla perdiendo una vida.

Y ojo con el arma: los tiros dobles no cuentan. Con el disparo doble puesto (a mano, en la memoria), la mejor partida que hemos encontrado le da 16 de los 18 tiros que hacen falta. No es una prueba de que sea imposible, pero lo parece.

## La pausa se quita con otra tecla

La pausa se pone con RETURN y **se quita con SHIFT** (0xA311). El programa quiere que se quite con la de disparar, pero ese sitio solo se rellena si has elegido las teclas o el joystick en el menú.

## Siete naves que no salen nunca

En la primera fase, siete enemigos están apuntados para salir en un punto del mapa **que no existe** (0x7C38 de `fase1.asm`). Y la última patrulla de la tercera son **tres nubes de humo**: llevan el dibujo de una explosión en vez del de una nave.

## ESC salía al BASIC

La biblioteca que usa el juego vuelve al BASIC con ESC. El cargador lo tapa con una orden, `POKE 54734,0`. Sin ella, ESC en el menú te saca del juego.

## El arma que ya no tienes

Al perder una vida se pierde el arma, pero el dibujo del marcador **no cambia hasta que se pulsa una tecla** (0x9FAE).

## Lo que se quedó por la cinta

![el guardián, del otro lado](../imagenes/guardian_sin_usar.png)

*El guardián, mirando al otro lado. No sale nunca.*

- La orden de cambiar el color de la ventana, **tapada con un `ret`** (0x8C15): por eso cada fase es de un solo color.
- Un valor que se escribe en la memoria fija, donde no hace nada (0xAAB1).
- Pedazos del **MSX-DOS** y un nombre de fichero, `pantallagra`. Suponemos que la cinta se preparó en un MSX con disco.
