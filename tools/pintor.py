#!/usr/bin/env python3
"""Pinta las pantallas de Meganova con los datos de la cinta y las reglas del listado. No ejecuta nada.

Pantalla es la SCREEN 2 entera (patrones y colores); Ventana, el bufer de 0xDEA8: 104 lineas de 28 caracteres y uno mas que no se ve, donde
entra el fondo de medio en medio caracter.
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

JUEGO = F.memoria(1)
COLOR_FASE = {1: 0x71, 2: 0xA1, 3: 0xF1}                        # 0x9C96, 0xAF97 y 0xB036
CAMBIO = {4: 0x21, 6: 0xA1, 7: 0xF1, 1: 0xA1}                   # 0xB54B
LETRAS = [0x51] * 4 + [0x31] * 4                                # 0x9C9B y 0x9CA9
ICONO = {0: 0x7D02, 1: 0x7D94, 2: 0x7E26}


class Pantalla:
    def __init__(self, borde=1):
        self.pat, self.col, self.borde = bytearray(6144), bytearray([0x51] * 6144), borde

    def letras(self, fila, col, texto, colores=LETRAS):
        """El texto con las letras de la pantalla de carga (0xD9C0 + 8 x codigo). Sin colores, los que haya."""
        for ch in texto.encode("ascii"):
            a = (fila << 8) + col * 8
            self.pat[a:a + 8] = JUEGO[0xD9C0 + 8 * ch:0xD9C8 + 8 * ch]
            if colores:
                self.col[a:a + 8] = bytes(colores)
            col += 1
            if col == 32:                                       # 0xD95E: linea nueva, en la primera columna
                fila, col = fila + 1, 0

    def trozo(self, linea, col, lineas, color):
        """0xB702: un dibujo sin mascara. La biblioteca lo pone por caracteres enteros: la linea 1 es la 0."""
        linea &= ~7
        for k, fila in enumerate(lineas):
            for j, b in enumerate(fila):
                a = ((linea + k) >> 3 << 8) + (col + j) * 8 + ((linea + k) & 7)
                self.pat[a], self.col[a] = b, color

    def cuadro(self, ventana):
        """0xB48E: 32 columnas de 24 fichas."""
        for c in range(32):
            for f in range(24):
                q = JUEGO[0xC544 + 24 * c + f]
                a, d = (f << 8) + 8 * c, 0xC350 + 9 * q
                self.pat[a:a + 8] = JUEGO[d:d + 8]
                v = ventana if q == 0 else JUEGO[d + 8]
                self.col[a:a + 8] = bytes([CAMBIO.get(v, v)]) * 8

    def pon_ventana(self, v):
        """0x8C57: 13 filas de 28 caracteres desde la fila 2 y la columna 2."""
        b = v.bytes()
        for f in range(13):
            for c in range(28):
                a = ((f + 2) << 8) + (c + 2) * 8
                self.pat[a:a + 8] = b[8 * f:8 * f + 8, c].tobytes()

    def indices(self):
        vram = bytearray(16384)
        vram[:6144], vram[0x2000:0x3800], vram[0x1800:0x1B00] = self.pat, self.col, bytes(range(256)) * 3
        vram[0x1B00] = 0xD0
        return pantalla.indices(vram, bytes([2, 0x62, 6, 0xFF, 3, 0x36, 7, self.borde]))

    def imagen(self, escala=1):
        return pantalla.a_imagen(self.indices(), escala)


def bits(filas):
    return np.unpackbits(np.frombuffer(b"".join(filas), np.uint8).reshape(len(filas), -1), axis=1)


class Ventana:
    """[104 lineas][232 puntos], un 1 por punto encendido."""

    def __init__(self, fase):
        self.f = fase if isinstance(fase, F.Fase) else F.Fase(fase)
        self.p = np.zeros((104, 232), np.uint8)
        self.medio = 1                                          # 0x8863

    def vacia(self):
        self.p[:] = 0

    def fondo(self, col):
        """0xB20F: cada dos veces entra una columna, y siempre se corre cuatro puntos. `col` es la columna que toca; devuelve la siguiente."""
        self.medio -= 1
        if self.medio == 0:
            d = 0x5868 + col - F.INICIO
            n = self.f.m[d]                                     # sin tope: el juego tampoco lo tiene
            a = 0x4B68 + 13 * n
            for k in range(13):
                t = 0x4268 + 9 * self.f.m[a + k]
                self.p[8 * k:8 * k + 8, 224:] = np.unpackbits(np.frombuffer(bytes(self.f.m[t:t + 8]), np.uint8)[:, None], axis=1)
            self.medio, col = 2, col + 1
        self.p[:, :228] = self.p[:, 4:]
        return col

    def llena(self, col):
        """0x9D4D: la ventana con el fondo que hay desde esa columna."""
        self.vacia()
        self.medio = 1
        for _ in range(57):
            col = self.fondo(col)
        return col

    def dibujo(self, d, x, y):
        """0x8912, con X en medios caracteres desde 0x44 e Y en lineas desde 0x4C. Se recorta a los 28 caracteres que se ven."""
        pon, mas = bits(d.dib), bits(d.mas)
        x0, y0 = (x - 0x44) * 4, y - 0x4C
        for k in range(d.alto):
            if 0 <= y0 + k < 104:
                a, b = max(0, x0), min(224, x0 + 8 * d.ancho)
                if a < b:
                    s = slice(a - x0, b - x0)
                    self.p[y0 + k, a:b] = self.p[y0 + k, a:b] & mas[k, s] | pon[k, s]

    def bytes(self):
        return np.packbits(self.p, axis=1)

    def copia(self):
        o = Ventana(self.f)
        o.p, o.medio = self.p.copy(), self.medio
        return o


class Estrellas:
    """0xA059: doce puntos; los lentos avanzan uno y los rapidos tres. Solo se ponen donde el byte de la ventana esta vacio."""

    def __init__(self):
        self.t = [list(JUEGO[0x9FF5 + 4 * k:0x9FF9 + 4 * k]) for k in range(12)]

    def mueve(self, v):
        b = v.bytes()
        for e in self.t:
            y, x, rapida, bit = e
            q = divmod(x + 29 * y, 29)                          # una empieza en la columna 32: sale en la linea de abajo
            if b[q] == 0:
                b[q] = bit
            n = 3 if rapida == 1 else 1
            bit = (bit << n | bit >> (8 - n)) & 255
            e[3] = bit
            if bit & 7 if rapida == 1 else bit == 1:
                e[1] = 27 if x == 0 else x - 1
        v.p = np.unpackbits(b, axis=1)


# ---------------------------------------------------------------- las pantallas fijas
def carga():
    """La pantalla de carga (0xD012): el dibujo por lineas de 32 bytes y un color por caracter."""
    m, s = b"\0" * 0xB3B0 + F.crudo("pantalla"), Pantalla()      # el juego se carga luego encima
    for y in range(192):
        for c in range(32):
            s.pat[(y >> 3 << 8) + 8 * c + (y & 7)] = m[0xB3B0 + 32 * y + c]
    for k in range(768):
        s.col[8 * k:8 * k + 8] = bytes([m[0xCBB0 + k]]) * 8
    return s


def flecha():
    """0xB6F6: ocho bytes de la ROM del MSX, 0x1DAF: el signo > de sus letras."""
    from maquina import bios
    return [bytes([b]) for b in bios()[0x1DAF:0x1DB7]]


def menu(joystick=False, extra=()):
    s = Pantalla()
    s.letras(5, 6, "    1-TECLADO")
    s.letras(7, 6, "    2-JOYSTICK")
    for f, c, t in ((9, 10, "3-EMPEZAR"), (11, 10, "4-PASAR FASE"), (17, 3, "PROGRAMA POR ANTONIO RUIZ"), (19, 2, "GRAFICOS POR ROBERTO HERRERA"),
                    (23, 5, "COPYRIGHT DINAMIC.1988")):
        s.letras(f, c, t)
    s.trozo(0x38 if joystick else 0x28, 9, flecha(), 0x71)
    dinamic = F.trozo(JUEGO, 0x9A2E, 24, 6)
    s.trozo(0, 0, dinamic, 0x41)
    s.trozo(0, 26, dinamic, 0x41)
    s.trozo(1, 7, F.trozo(JUEGO, 0x9876, 24, 18), 0x81)
    for f, c, t in extra:
        s.letras(f, c, t)
    return s


def partida(fase, puntos=0, vidas=5, arma=0, ventana=None):
    """La pantalla del juego: el cuadro, el marcador y la ventana."""
    s = Pantalla()
    s.cuadro(COLOR_FASE[fase])
    for f, c, t in ((19, 2, "PUNTOS"), (21, 2, "000000"), (17, 12, "MUNICION"), (19, 25, "VIDA"), (21, 26, "00")):
        s.letras(f, c, t)
    if puntos:
        s.letras(21, 2, "%05d" % puntos)
    s.letras(21, 27, str(vidas))
    s.trozo(152, 13, F.trozo(JUEGO, ICONO[arma], 24, 6), 0xA1)
    if ventana is not None:
        s.pon_ventana(ventana)
    return s


# las pantallas con texto dentro de la ventana, ya vacia: (fila, columna, texto) y, sin colores, las letras salen del color de la ventana
TEXTOS = {"clave_segunda": ([(6, 6, "LA CLAVE DE ACCESO A"), (8, 6, "HOTNIREBAL ES-26719-")], LETRAS),
          "clave_tercera": ([(6, 2, "HAS LLEGADO A LA ULTIMA FASE"), (8, 2, "LA CLAVE DE ACCESO ES-16640-")], LETRAS),
          "final": ([(5, 3, "HAS DEMOSTRADO QUE ERES EL"), (7, 3, "MEJOR PERO ESTO NO A HECHO"), (9, 3, "MAS QUE EMPEZAR TE ESPERO")], LETRAS),
          "sanmuloc": ([(8, 5, "HAS ENTRADO EN SANMULOC")], None), "player": ([(6, 12, "PLAYER 1"), (8, 13, "READY")], None),
          "game_over": ([(7, 11, "GAME OVER")], LETRAS)}


def con_texto(s, nombre):
    """La pantalla s con la ventana vacia y ese texto."""
    for f in range(2, 15):
        s.pat[(f << 8) + 16:(f << 8) + 240] = bytes(224)
    for f, c, t in TEXTOS[nombre][0]:
        s.letras(f, c, t, TEXTOS[nombre][1])
    return s


def color_ventana(fase):
    return CAMBIO.get(COLOR_FASE[fase], COLOR_FASE[fase])


if __name__ == "__main__":
    carga().imagen(2).save(sys.argv[1] + "_carga.png")
    menu().imagen(2).save(sys.argv[1] + "_menu.png")
    for n in (1, 2, 3):
        v = Ventana(n)
        v.llena(F.INICIO + (0, 100, 150, 100)[n])
        partida(n, ventana=v).imagen(2).save(sys.argv[1] + "_f%d.png" % n)
