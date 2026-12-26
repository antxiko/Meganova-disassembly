"""Los datos de Meganova, leidos de la cinta como los lee el juego. Sin numpy ni PIL.

Una fase (0x4268-0x7D00) son siempre las mismas tablas en los mismos sitios:
  0x4268  256 fichas de 9 bytes: ocho lineas de dibujo y un color que el juego no mira (0xB26D lo salta)
  0x4B68  256 columnas de 13 fichas, de arriba abajo (la 0xB20F las lee a base + 13 x numero)
  0x5868  el recorrido: 968 numeros de columna
  0x5C30  cuantas fichas matan, y cuales
  0x5C94  cuantas paran la nave sin matarla al subir o bajar, y cuales
  0x5CF8  los dibujos de 24 x 24, de 147 bytes cada uno
  0x6C98  las fichas de las patrullas (0xBECB)
  0x7210  las fichas de los solitarios (0xA452)
  0x7BD4  en que columna sale cada patrulla (25), 0x7C06 su ficha (25), 0x7C38 y 0x7C9C lo mismo de los solitarios (50 y 50)
Los punteros de esas tablas y las columnas van con 0x35E8 y 0x3780 de menos: el juego se los suma.
"""
import os

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
W = os.path.join(RAIZ, "work")
RESTA, COLUMNA = 0x35E8, 0x3780                                 # 0xA820 y 0xB21F
INICIO, COLS = 0x20E8, 968                                      # 0x9D6E


def crudo(m):
    with open(os.path.join(W, m + ".raw"), "rb") as f:
        return f.read()


class Memoria(bytearray):
    def w(self, a):
        return self[a] | self[a + 1] << 8


def memoria(fase=None):
    """La RAM con la pantalla de carga, el juego y, si se pide, una fase. La 1 deja en 0x7D01-0x7EC2 los iconos que usan las otras dos."""
    m = Memoria(65536)
    for n, org in (("pantalla", 0xB3B0), ("juego", 0x88B8), ("fase1", 0x4268)) + ((("fase%d" % fase, 0x4268),) if fase else ()):
        d = crudo(n)
        m[org:org + len(d)] = d
    return m


class Dibujo:
    """[6][lineas][bytes por linea]; cada linea, la mitad dibujo y la mitad mascara (1: se ve el fondo). El 6 no lo mira nadie."""

    def __init__(self, m, a):
        self.a, self.alto, self.ancho = a, m[a + 1], m[a + 2] // 2
        n, d = self.ancho, a + 3
        self.dib = [bytes(m[d + 2 * n * k:d + 2 * n * k + n]) for k in range(self.alto)]
        self.mas = [bytes(m[d + 2 * n * k + n:d + 2 * n * k + 2 * n]) for k in range(self.alto)]
        self.fin = d + 2 * n * self.alto


def trozo(m, a, alto, ancho):
    """Un dibujo sin mascara (0xB702): lineas de `ancho` bytes, seguidas."""
    return [bytes(m[a + k * ancho:a + (k + 1) * ancho]) for k in range(alto)]


class Patrulla:
    """La ficha de una patrulla: varias naves que repiten el mismo recorrido, una detras de otra (0xBECB)."""

    def __init__(self, m, a):
        self.a = a
        (self.b0, self.dibujo, self.naves, self.pasos, self.retraso, self.dir_salida, self.dy_salida, self.dx_salida, self.y, self.x, self.dy,
         self.dx) = m[a:a + 12]
        self.recorrido = bytes(m[a + 12:a + 12 + self.pasos])
        self.fin = a + 12 + self.pasos


class Solitario:
    """La ficha de un enemigo suelto (0xA452): sus pasos son parejas [direccion y disparo][dibujo]."""

    def __init__(self, m, a):
        self.a = a
        self.cab = bytes(m[a:a + 13])
        self.n, self.y, self.x, self.dy, self.dx = m[a + 2:a + 7]
        self.pasos = [(m[a + 13 + 2 * k], m[a + 14 + 2 * k]) for k in range(self.n)]
        self.fin = a + 13 + 2 * self.n


class Fase:
    def __init__(self, n):
        self.n, self.m = n, memoria(n)
        m = self.m
        self.fichas = [bytes(m[0x4268 + 9 * k:0x4271 + 9 * k]) for k in range(256)]
        self.columnas = [bytes(m[0x4B68 + 13 * k:0x4B75 + 13 * k]) for k in range(256)]
        self.recorrido = bytes(m[0x5868:0x5C30])
        self.matan = set(m[0x5C31:0x5C31 + m[0x5C30]])
        self.paran = set(m[0x5C95:0x5C95 + m[0x5C94]])
        self.patrullas = [(m.w(0x7BD4 + 2 * k), Patrulla(m, m.w(0x7C06 + 2 * k) + RESTA)) for k in range(25) if m.w(0x7BD4 + 2 * k)]
        self.solitarios = [(m.w(0x7C38 + 2 * k), Solitario(m, (m.w(0x7C9C + 2 * k) + RESTA) & 0xFFFF)) for k in range(50) if m.w(0x7C38 + 2 * k)]

    def dibujo(self, k):
        return Dibujo(self.m, 0x5CF8 + 147 * k)
