#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py contra lo que hay en la VRAM cuando lo pinta el juego.

Calco sigue una partida: cada vez que el juego pinta un dibujo, corre el fondo, mueve las estrellas o limpia la ventana, hace lo mismo con el
pintor, que lee los dibujos de la cinta, y en cada volcado compara los 2.912 bytes de la ventana con los de la VRAM.
De la memoria del juego solo se leen los parametros: que dibujo, donde y que columna entra.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from partida import BUCLE, ESPERA, MENU, Juego  # noqa: E402

PINTA, FONDO, LIMPIA, ESTRELLAS, VOLCADA, QUITA, ICONO = 0x8912, 0xB20F, 0xD53C, 0xA06A, 0x8C86, 0x88D3, 0xB702
SITIOS = (PINTA, FONDO, LIMPIA, ESTRELLAS, VOLCADA, QUITA, ICONO)
_F = {}


def fase(n):
    if n not in _F:
        _F[n] = F.Fase(n)
    return _F[n]


class Calco:
    def __init__(self, g):
        self.g = g
        self.base = P.Ventana(fase(g.fase + 1))
        self.v, self.estrellas = self.base.copia(), P.Estrellas()
        self.cuadros, self.mal, self.dibujos, self.vistos, self.al_volcar = 0, [], 0, {}, None
        self.icono = 0                                         # tras perder una vida, el icono del arma no cambia hasta que se pulsa una tecla

    def paso(self, pc):
        g, z = self.g, self.g.z
        if pc == PINTA:
            a = z.h << 8 | z.l
            if a not in self.vistos:
                self.vistos[a] = [F.Dibujo(self.base.f.m, a), 0]
            self.vistos[a][1] += 1
            self.v.dibujo(self.vistos[a][0], z.b, z.c)
            self.dibujos += 1
        elif pc == FONDO:
            self.base.medio = g.mem[0x8863]
            self.base.fondo(g.columna)
            self.v = self.base.copia()
        elif pc == LIMPIA:
            if (z.h << 8 | z.l) == 0xDEA8:
                self.base.vacia()
                self.v = self.base.copia()
        elif pc == ESTRELLAS:
            self.estrellas.mueve(self.v)
        elif pc == QUITA:
            self.v = self.base.copia()
        elif pc == ICONO:
            self.icono = {a: k for k, a in P.ICONO.items()}.get(z.d << 8 | z.e, self.icono)
        elif pc == VOLCADA:
            self.compara()

    def compara(self):
        vr = np.frombuffer(bytes(self.g.vram), np.uint8)[512:512 + 13 * 256].reshape(13, 32, 8)[:, 2:30]
        d = int((vr != self.v.bytes()[:, :28].reshape(13, 8, 28).transpose(0, 2, 1)).sum())
        self.cuadros += 1
        if d:
            self.mal.append((self.cuadros, d, self.g.columna))
        if self.al_volcar:
            self.al_volcar(self)

    def pantalla(self):
        """La pantalla entera, dibujada desde la cinta."""
        g = self.g
        return P.partida(g.fase + 1, g.puntos // 10, g.vidas, self.icono, self.v)

    def hasta(self, *fin):
        """Como hasta_pc, calcando por el camino."""
        while True:
            pc = self.g.hasta_pc(*SITIOS, *fin)
            if pc in SITIOS:
                self.paso(pc)
            if pc in fin:
                return pc

    def vuelta(self, t=""):
        from partida import DE
        self.g.pulsa(*[DE[c] for c in t if c in DE])
        return self.g.donde(self.hasta(BUCLE, ESPERA, MENU))

    def pasa_espera(self):
        g = self.g
        g.pulsa()
        self.hasta(0xD7D4)
        g.pulsa("z")
        self.hasta(0xD7DE)
        g.pulsa()
        return g.donde(self.hasta(BUCLE, ESPERA, MENU))


def empieza(n):
    """Una partida de esa fase desde el menu, calcada desde la primera vuelta."""
    g = Juego(n)
    return Calco(g)


def puntos_distintos(s, g):
    return int((s.indices() != g.indices()).sum())


def menus():
    """{pantalla fija: puntos distintos}"""
    from maquina import Maquina
    r = {}
    g = Maquina().carga(hasta=0x9C40)
    r["carga"] = puntos_distintos(P.carga(), g)
    g = Juego(1, "menu")
    r["menu"] = puntos_distintos(P.menu(), g)
    g.pulsa("2")
    g.hasta_pc(0xB851)
    g.pulsa()
    g.hasta_pc(MENU)
    r["menu_joystick"] = puntos_distintos(P.menu(True), g)
    for n in (1, 2, 3):
        k = empieza(n)
        k.al_volcar = lambda k: r.__setitem__("partida_%d" % n, puntos_distintos(k.pantalla(), k.g))
        k.vuelta()
    return r


def ruta(n):
    """Las teclas de la fase entera, vuelta a vuelta (tools/ruta.py)."""
    with open(os.path.join(F.RAIZ, "tests", "ruta_%d.json" % n), encoding="utf-8") as f:
        return ["" if t == "." else t for t in json.load(f)["teclas"].split()]


def entera(n, k=None, cada=None):
    """La fase entera, jugada con su ruta y calcada. Se queda en la espera de despues del final."""
    k = k or empieza(n)
    for t in ruta(n):
        r = k.vuelta(t)
        if cada:
            cada(k)
        if r == "espera":
            if n == 1 and k.g.w(0x885F) < 0x2400:               # la entrada en Sanmuloc
                k.pasa_espera()
                continue
            break
        if r == "menu":
            break
    return k


def main():
    print("pantallas fijas, puntos distintos:", menus())
    for n in [int(x) for x in sys.argv[1:]] or (1, 2, 3):
        k = entera(n)
        print("fase %d: %d volcados calcados con %d dibujos (%d distintos); %d con algun byte distinto %s; vidas %d, puntos %d, columna %04X" % (
            n, k.cuadros, k.dibujos, len(k.vistos), len(k.mal), k.mal[:6], k.g.vidas, k.g.puntos, k.g.columna))


if __name__ == "__main__":
    main()
