#!/usr/bin/env python3
"""Los mapas de las tres fases, montados desde la cinta: las 968 columnas del recorrido (0x5868), cada una de 13 fichas.

mapa_faseN.png es la fase entera a tamano real, en tiras de 121 columnas, con lo que sale y en que columna: los solitarios (el primer dibujo de
su ficha, en su sitio), la primera nave de cada patrulla, las capsulas, el guardian y los sitios donde acaba o cambia algo. mapa_faseN_peq.png,
a la mitad. mapa_faseN_limpio.png es la fase sin nada encima, en una sola tira.
Donde se pinta cada cosa: al salir, la columna que entra (0x885F) es la de su lista, y a la vista estan las 28 anteriores.

Uso: mapas.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from vdp import PALETA  # noqa: E402

TIRA = 121                                                     # columnas por tira
# (columna, altura) de cada capsula: las de la fase 1 vienen en la cinta (0xA887...); las otras las ponen 0xAF05 y 0xAF9D. La altura de la vida de
# la fase 3 no la pone nadie: es la de la cinta (0x78) si se entra directamente, y la de la fase 2 (0x6E) si se ha cargado antes esa.
CAPSULAS = {1: {"vida": (0x23A0, 0x78), "triple": (0x2308, 0x50), "doble": (0x21E6, 0x78), "velocidad": (0x2170, 0x4C), "satelites": (0x2282, 0x5A)},
            2: {"vida": (0x2144, 0x6E), "triple": (0x23AB, 0x60), "doble": (0x2272, 0x78), "velocidad": (0x21B6, 0x8C), "satelites": (0x2337, 0x5A)},
            3: {"vida": (0x2404, 0x78), "triple": (0x2334, 0x59), "doble": (0x2200, 0x5A), "velocidad": (0x2190, 0x59), "satelites": (0x22A8, 0x5A)}}
GUARDIAN = {1: (0x245C, 0x6B), 2: (0x21FF, 0x6B)}
NOMBRE = {"es": {"vida": "vida", "triple": "disparo triple", "doble": "disparo doble", "velocidad": "velocidad", "satelites": "satélites", "guardian": "guardián",
                 "patrulla": "patrulla", "sanmuloc": "entrada en Sanmuloc", "fin2": "fin de la fase: clave de la tercera", "fin3": "final del juego",
                 "cartel": "cartel"},
          "en": {"vida": "extra life", "triple": "triple shot", "doble": "double shot", "velocidad": "speed", "satelites": "satellites", "guardian": "guardian",
                 "patrulla": "patrol", "sanmuloc": "entry to Sanmuloc", "fin2": "end of stage: code for the third", "fin3": "end of the game", "cartel": "sign"}}
MARCAS = {1: [(0x2334, "sanmuloc")], 2: [(0x22B1, "cartel"), (0x2440, "fin2")], 3: [(0x2484, "fin3")]}
ROTULO, LIBRE = 26, 5                                          # lineas para los rotulos encima de cada tira y margen


def tipo(n):
    """Una letra con acentos; si no la hay, la de PIL."""
    for r in ("C:/Windows/Fonts/verdana.ttf", "DejaVuSans.ttf"):
        try:
            return ImageFont.truetype(r, n)
        except OSError:
            pass
    return ImageFont.load_default(n)


def rgb(n):
    c = P.color_ventana(n)
    return PALETA[c >> 4]


def puntos_fase(f, desde=0, hasta=968):
    """[104 lineas][8 x columnas]"""
    out = np.zeros((104, 8 * (hasta - desde)), np.uint8)
    for c in range(desde, hasta):
        for k, t in enumerate(f.columnas[f.recorrido[c]]):
            out[8 * k:8 * k + 8, 8 * (c - desde):8 * (c - desde) + 8] = np.unpackbits(np.frombuffer(f.fichas[t][:8], np.uint8)[:, None], axis=1)
    return out


def sitio(col, x, y):
    """La esquina, en puntos del mapa, de algo que sale con X e Y cuando entra la columna col."""
    return (col - F.INICIO - 28) * 8 + (x - 0x44) * 4, y - 0x4C


def primer_paso(cod, y, x, dy, dx):
    """0xA5C7 y 0xC093: lo que se mueve en el primer paso."""
    cod &= 0x3F
    if cod in (1, 2, 8):
        y -= dy
    if cod in (4, 5, 6):
        y += dy
    if cod in (6, 7, 8):
        x -= dx
    if cod in (2, 3, 4):
        x += dx
    return y, x


def mapa(n, lengua):
    f = F.Fase(n)
    base = puntos_fase(f)
    tinta, NEGRO, OTRO = rgb(n), (0, 0, 0), (255, 128, 160)
    im = Image.new("RGB", (base.shape[1], 104), NEGRO)
    im.paste(Image.new("RGB", im.size, tinta), (0, 0), Image.fromarray(base * 255))

    def pon(d, x, y, color):
        p, m = P.bits(d.dib), P.bits(d.mas)
        im.paste(Image.new("RGB", (p.shape[1], p.shape[0]), NEGRO), (x, y), Image.fromarray((1 - m) * 255))
        im.paste(Image.new("RGB", (p.shape[1], p.shape[0]), color), (x, y), Image.fromarray(p * 255))
    marcas = []                                                # (punto del mapa, rotulo, color)
    N = NOMBRE[lengua]
    for c, s in f.solitarios:
        if c >= F.INICIO + F.COLS:
            continue
        y, x = primer_paso(s.pasos[0][0], s.y & 0xFE, s.x & 0xFE, s.dy, s.dx)
        q = sitio(c, x, y)
        pon(f.dibujo(s.pasos[0][1]), q[0], q[1], tinta)
    for k, (c, p) in enumerate(f.patrullas):
        y, x = primer_paso(p.recorrido[0], p.y, p.x, p.dy, p.dx)
        q = sitio(c, x, y)
        pon(f.dibujo(p.dibujo), max(0, min(q[0], im.width - 24)), min(max(q[1], 0), 80), (90, 220, 120))
        marcas.append(((c - F.INICIO) * 8, "%s %d: %d" % (N["patrulla"], k + 1, p.naves), (90, 220, 120)))
    cap = F.Dibujo(P.JUEGO, 0x9596)
    for nom, (c, y) in CAPSULAS[n].items():
        q = sitio(c, 0x7A, y)
        pon(cap, q[0], q[1], (255, 210, 90))
        marcas.append(((c - F.INICIO) * 8, N[nom], (255, 210, 90)))
    if n in GUARDIAN:
        c, y = GUARDIAN[n]
        q = sitio(c, 0x7B, y)
        pon(F.Dibujo(P.JUEGO, 0x9728), q[0], q[1], OTRO)
        marcas.append(((c - F.INICIO) * 8, N["guardian"], OTRO))
    for c, q in MARCAS[n]:
        marcas.append(((c - F.INICIO) * 8, N[q], (255, 255, 255)))
        ImageDraw.Draw(im).line([((c - F.INICIO) * 8, 0), ((c - F.INICIO) * 8, 103)], fill=(255, 255, 255))
    # las tiras
    ntiras, ancho = -(-968 // TIRA), TIRA * 8
    letra = tipo(10)
    out = Image.new("RGB", (ancho + 2 * LIBRE, ntiras * (104 + ROTULO + LIBRE) + LIBRE), (32, 32, 40))
    dib = ImageDraw.Draw(out)
    for t in range(ntiras):
        y0 = LIBRE + t * (104 + ROTULO + LIBRE)
        out.paste(im.crop((t * ancho, 0, (t + 1) * ancho, 104)), (LIBRE, y0 + ROTULO))
        ocupado = [-1, -1]
        for x, txt, color in sorted(marcas):
            if t * ancho <= x < (t + 1) * ancho:
                xx = LIBRE + x - t * ancho
                w = dib.textlength(txt, font=letra)
                x1 = min(xx, ancho + LIBRE - w)
                fila = 1 if ocupado[1] < x1 else 0
                dib.text((max(x1, ocupado[fila] + 4), y0 + 12 * fila), txt, fill=color, font=letra)
                ocupado[fila] = max(x1, ocupado[fila] + 4) + w
                dib.line([(xx, y0 + ROTULO - 2), (xx, y0 + ROTULO + 3)], fill=color)
    return out


def limpio(n):
    im = Image.fromarray(puntos_fase(F.Fase(n)), "P")
    im.putpalette([0, 0, 0] + list(rgb(n)) + [0] * 762)
    return im


def main(c):
    os.makedirs(c, exist_ok=True)
    for n in (1, 2, 3):
        limpio(n).save(os.path.join(c, "mapa_fase%d_limpio.png" % n), optimize=True)
        for lengua, cola in (("es", ""), ("en", "_en")):
            im = mapa(n, lengua)
            im.save(os.path.join(c, "mapa_fase%d%s.png" % (n, cola)), optimize=True)
            im.resize((im.width // 2, im.height // 2), Image.BOX).save(os.path.join(c, "mapa_fase%d%s_peq.png" % (n, cola)), optimize=True)
        print("mapa_fase%d: %d x %d" % (n, im.width, im.height))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
