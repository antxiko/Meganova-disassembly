#!/usr/bin/env python3
"""Los secretos y los fallos del juego, comprobados ejecutandolo. Cada funcion devuelve lo que se ve; los tests dicen lo que tiene que salir.

Las que cambian la memoria acaban en _tocada.
"""
import json
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import coteja as C  # noqa: E402
import formatos as F  # noqa: E402
import ruta  # noqa: E402
from partida import BUCLE, MENU, Juego  # noqa: E402


def clave(texto):
    """Con que fase se queda el juego (desde 1) y cuantos bytes ha leido de la cara B."""
    g = Juego(1, "menu")
    g.da_clave(texto)
    return g.fase + 1, g.leidos


def esc():
    """ESC en el menu. Con el 0 que pone el cargador en 0xD5CE no pasa nada; con el 5 que habia, se vuelve al BASIC (0xD46F)."""
    g = Juego(1, "menu")
    g.pulsa("esc")
    r = [g.hasta_pc(0xD46F, MENU) for _ in range(2000)]
    g = Juego(1, "menu")
    g.mem[0xD5CE] = 5
    g.pulsa("esc")
    return set(r) == {MENU}, g.hasta_pc(0xD46F) == 0xD46F


def pausa():
    """RETURN para el juego; el espacio no lo saca de la pausa y SHIFT si, con las teclas de fabrica."""
    g = Juego(1)
    g.vuelta()
    g.pulsa("return")
    g.hasta_pc(0xA311)
    r = []
    for t in ("espacio", "shift"):
        g.pulsa(t)
        r.append(any(g.hasta_pc(0xA311, 0xA318) == 0xA318 for _ in range(3000)))
    return r


def hasta_guardian(n):
    g = Juego(n)
    for t in C.ruta(n):
        r = g.vuelta(t)
        if r == "espera":
            g.pasa_espera()
        if g.guardian:
            return g


def teclas(cam):
    o = []
    while cam:
        o.append(cam[0] or ".")
        cam = cam[1]
    return o[::-1]


def busca_con(g, fuego, valor, para, vueltas):
    """La mejor partida desde donde esta g, con la misma busqueda de ruta.py. Devuelve (maximo de valor, vueltas, teclas)."""
    for a, v in ruta.QUITA.items():
        g.mem[a:a + len(v)] = bytes(v)
    azar, vivos, mejor = random.Random(1), [(0, g.guarda(), None)], 0
    for n in range(vueltas):
        celdas = {}
        for _v, foto, cam in vivos:
            for d in ruta.DIRS:
                g.vuelve(foto)
                t = d + ("F" if fuego and n % 2 else "")
                if g.vuelta(t) != "bucle" or g.chocada or g.explota:
                    continue
                v = valor(g)
                mejor = max(mejor, v)
                if para(g):
                    return mejor, n, teclas((t, cam))
                k, v = (g.nave_x // 2, g.nave_y // 3), v + azar.random() * .5
                if k not in celdas or v > celdas[k][0]:
                    celdas[k] = (v, g.guarda(), (t, cam))
        if not celdas:
            return mejor, n, None
        vivos = list(celdas.values())
    return mejor, vueltas, None


def guardian_sin_tirar():
    """La primera fase sin tirar al guardian, hasta la columna 0x24F0. El recorrido acaba en la 0x24B0: el fondo sigue con los bytes que vienen
    detras y nada acaba la fase. Guarda las teclas en tests/ruta_escapa.json."""
    r = busca_con(hasta_guardian(1), False, lambda g: g.columna, lambda g: g.columna >= 0x24F0, 400)
    if r[2]:
        with open(os.path.join(F.RAIZ, "tests", "ruta_escapa.json"), "w", encoding="utf-8") as f:
            json.dump({"desde": "sale el guardian de la fase 1", "teclas": " ".join(r[2])}, f)
    return r[:2]


def guardian_con_doble_tocada():
    """Los tiros que se le pueden dar al guardian de la primera fase llevando el arma doble (puesta en la memoria al verlo)."""
    g = hasta_guardian(1)
    g.mem[0x8886], g.mem[0x9C78] = 1, 1
    return busca_con(g, True, lambda g: g.tiros_guardian, lambda g: g.guardian != 1 and g.tiros_guardian == 18, 70)[:2]


def leidas(cuales):
    """Bytes que el juego no lee ni ejecuta en las tres fases jugadas enteras, en cada tramo (desde, hasta) del fichero ju."""
    usa = bytearray(65536)
    for n in (1, 2, 3):
        g = Juego(n)
        for a in range(65536):
            g.leida[a] = 0
        for t in C.ruta(n):
            if g.vuelta(t) == "espera":
                if n == 1 and g.columna < 0x2400:
                    g.pasa_espera()
                else:
                    break
        for a in range(65536):
            usa[a] |= g.leida[a]
    return {q: sum(usa[q[0]:q[1]]) for q in cuales}


if __name__ == "__main__":
    for t in ("26719", "16640", "92255", "82176", "-38817", "-48896", "12345"):
        print("clave", t, clave(t))
    print("esc: no hace nada, volveria al BASIC", esc())
    print("pausa (espacio, shift)", pausa())
    print("guardian sin tirar", guardian_sin_tirar())
    print("guardian con el arma doble", guardian_con_doble_tocada())
    print("leidos", leidas([(0x97CB, 0x986E), (0x9ABE, 0x9C40), (0xC865, 0xC92C), (0xBB63, 0xBB80), (0xBE75, 0xBE99)]))
