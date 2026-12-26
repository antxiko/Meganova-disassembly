#!/usr/bin/env python3
"""La musica y los sonidos de Meganova: se ejecuta el motor del juego, se apunta lo que escribe en el PSG cuadro a cuadro y se sintetiza.

La cancion, solo en el menu, es una vuelta entera de su lista (hasta 0xBCE7, donde vuelve a empezar). Los sonidos se piden como los pide el
juego (0xBB80, con el canal en 0xD098 y las notas en 0xD09A) y duran hasta que su canal queda libre.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import CUADRO, HZ  # noqa: E402
from partida import Juego  # noqa: E402

# notas: (fichero, canal, quien lo pide)
SONIDOS = {0xCF6C: ("disparo", 1, 0xA284), 0xCFAD: ("disparo_enemigo", 0, 0xA543), 0xCFDA: ("tiro_contra_el_fondo", 1, 0xA438),
           0xCFEE: ("explosion", 1, 0x9EA5), 0xD034: ("coger_capsula", 2, 0xAB52)}
CANAL = {0: 0xBC8F, 1: 0xBC97, 2: 0xBC9F}


def por_cuadros(log, t0, t1):
    out = [[] for _ in range(int((t1 - t0) // CUADRO) + 1)]
    for t, r, v in log:
        if t0 <= t <= t1:
            out[int((t - t0) // CUADRO)].append((r, v))
    return out


def parado(g):
    """El programa, en un bucle de una instruccion: solo queda la interrupcion."""
    g.mem[0xFF00], g.mem[0xFF01], g.z.pc = 0x18, 0xFE, 0xFF00


def cancion():
    g = Juego(1, "menu")
    g.mem[0xD098], g.mem[0xD099] = 0x2C, 0xC9
    g.llama(0xBCAE)
    g.sonido()
    t0 = g.ciclos
    parado(g)
    g.hasta_pc(0xBCE7, tope=2_000_000_000)
    return por_cuadros(g.sonido(), t0, g.ciclos)


def sonido(a):
    g = Juego(1)
    _f, canal, _q = SONIDOS[a]
    g.mem[0xBB87], g.mem[0xD098], g.mem[0xD09A], g.mem[0xD09B] = 1, canal, a & 255, a >> 8
    g.sonido()
    t0 = g.ciclos
    g.llama(0xBB80)
    parado(g)
    for _ in range(2000):
        if not g.mem[CANAL[canal]]:
            break
        g.instrucciones(1000)
    assert not g.mem[CANAL[canal]]
    return por_cuadros(g.sonido(), t0, g.ciclos)


def main(c):
    from psg_sintesis import MUESTREO, a_mp3, sintetiza
    import numpy as np
    os.makedirs(c, exist_ok=True)
    todo = [("musica_menu", cancion(), True)] + [(f, sonido(n), False) for n, (f, _c, _q) in SONIDOS.items()]
    for f, cu, larga in todo:
        w = sintetiza(cu, hz=HZ / CUADRO, psg0={7: 0xB8})
        if not larga:                                          # los muy cortos llevan silencio detras
            w = np.concatenate([w, np.zeros(max(int(0.12 * MUESTREO), int(0.6 * MUESTREO) - len(w)), np.int16)])
        a_mp3(w, os.path.join(c, f + ".mp3"))
        print("%-24s %5d cuadros %6.2f s, pico %d" % (f, len(cu), len(w) / MUESTREO, abs(w.astype(int)).max()))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
