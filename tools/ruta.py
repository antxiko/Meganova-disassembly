#!/usr/bin/env python3
"""Busca las teclas de cada fase entera sin perder una vida (tests/ruta_1.json, ruta_2.json y ruta_3.json).

El juego no usa el azar: con las mismas teclas pasa siempre lo mismo. Se prueban a la vez muchas partidas, una vuelta cada vez, con las nueve
direcciones, y se queda la mejor de cada zona de la ventana (mas puntos, premios cogidos y tiros al guardian). Para ir deprisa, en la copia de
la busqueda se quitan las rutinas que solo pintan, suenan o esperan; la ruta que sale se juega luego entera en el juego sin tocar.

Uso: ruta.py [fase ...]
"""
import json
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from partida import BUCLE, ESPERA, MENU, RAIZ, Juego  # noqa: E402

DIRS = ["", "U", "D", "L", "R", "UL", "UR", "DL", "DR"]
RET = 0xC9
# lo que no cambia el juego: volcar, pintar y quitar dibujos, estrellas, correr la ventana, pintar la columna, los sonidos y las pausas. En
# vez de esperar al cuadro (0x9CDD), que es cuando la interrupcion mira las teclas, se llama a la rutina que las lee (0xD564)
QUITA = {0x88C1: (RET,), 0x88BB: (RET,), 0x88BE: (RET,), 0xA059: (RET,), 0xB1A9: (RET,), 0xB23F: (0x18, 0x31), 0xBB80: (RET,),
         0x9CDD: (0xCD, 0x64, 0xD5, 0x18, 0x06), 0xB04F: (RET,), 0xB9FF: (RET,), 0xD7E2: (RET,), 0xB702: (RET,)}


def valor(g, cogidos):
    return g.puntos + 4000 * cogidos + 1500 * g.tiros_guardian


def busca(fase, fino=1, cada=100):
    g = Juego(fase)
    g.vuelta()
    for a, v in QUITA.items():
        g.mem[a:a + len(v)] = bytes(v)
    vivos = [(0, g.guarda(), None, 0)]                          # valor, foto, camino (enlazado), premios
    n, t0, fin, azar = 0, time.time(), None, random.Random(1)
    while vivos and not fin:
        celdas = {}
        for _v, foto, camino, cog in vivos:
            for d in DIRS:
                t = d + ("F" if n % 2 else "")
                g.vuelve(foto)
                antes = (g.arma, g.satelites == 1, g.vidas, g.paso)
                r = g.vuelta(t)
                cam = (t, camino)
                while r == "espera":
                    if g.fase == 0 and g.columna < 0x2400 and g.columna > 0x2330 and not g.guardian:
                        r = g.pasa_espera()                     # Sanmuloc
                    else:
                        fin = cam
                        break
                if fin:
                    break
                if r != "bucle" or g.chocada or g.explota:
                    continue
                ahora = (g.arma, g.satelites == 1, g.vidas, g.paso)
                c = cog + (ahora[0] > antes[0]) + (ahora[1] > antes[1]) + (ahora[2] > antes[2]) + (ahora[3] > antes[3])
                k = (g.nave_x * fino // 4, g.nave_y * fino // 6)
                v = valor(g, c) + azar.random() * 30     # a igualdad, al azar: si no, nadie cruza de zona
                if k not in celdas or v > celdas[k][0]:
                    celdas[k] = (v, g.guarda(), cam, c)
            if fin:
                break
        vivos = sorted(celdas.values(), key=lambda x: -x[0])
        n += 1
        if n % cada == 0:
            m = vivos[0] if vivos else None
            g.vuelve(m[1]) if m else None
            print("fase %d: vuelta %d, columna %04X, %d partidas, la mejor %d con %d premios, guardian %d/%d, %.0f s" % (
                fase, n, g.columna, len(vivos), m[0] if m else -1, m[3] if m else 0, g.guardian, g.tiros_guardian, time.time() - t0), flush=True)
    if not fin:
        print("fase %d: se acaban las partidas en la vuelta %d" % (fase, n))
        return None
    out = []
    while fin:
        out.append(fin[0] or ".")
        fin = fin[1]
    return ["."] + out[::-1]


def main():
    for n in [int(x) for x in sys.argv[1:]] or (1, 2, 3):
        t = busca(n) or busca(n, 2)                            # si la malla gorda se queda sin partidas, una mas fina
        if t:
            with open(os.path.join(RAIZ, "tests", "ruta_%d.json" % n), "w", encoding="utf-8") as f:
                json.dump({"fase": n, "teclas": " ".join(t)}, f)
            print("fase %d: %d vueltas" % (n, len(t)))


if __name__ == "__main__":
    main()
