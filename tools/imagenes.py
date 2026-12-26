#!/usr/bin/env python3
"""Las pantallas fijas, los dibujos y las animaciones sueltas, dibujados desde la cinta (tools/pintor.py). Los mapas, en tools/mapas.py.

Cada animacion lleva los dibujos en el orden en que los pone el juego, uno por vuelta del bucle, y dura lo que en el: VUELTA es la media, en
segundos, de una vuelta en las tres fases jugadas enteras (tests/test_juego.py la mide).

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from PIL import Image  # noqa: E402

import formatos as F  # noqa: E402
import mapas  # noqa: E402
import pintor as P  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from vdp import PALETA  # noqa: E402

VUELTA = 0.128
J = P.JUEGO
FONDO = (72, 24, 60)                                           # donde la mascara deja ver el fondo


def color(n):
    return PALETA[P.color_ventana(n) >> 4]


def dibujo(d, tinta, escala=3, fondo=FONDO):
    """Un dibujo con mascara: tinta, negro y, donde se ve lo de detras, el fondo."""
    p, m = P.bits(d.dib), P.bits(d.mas)
    im = np.zeros(p.shape + (3,), np.uint8)
    im[(m == 1) & (p == 0)] = fondo
    im[p == 1] = tinta
    i = Image.fromarray(im)
    return i.resize((i.width * escala, i.height * escala), Image.NEAREST)


def liso(lineas, tinta, escala=3):
    p = P.bits(lineas)
    im = np.zeros(p.shape + (3,), np.uint8)
    im[p == 1] = tinta
    i = Image.fromarray(im)
    return i.resize((i.width * escala, i.height * escala), Image.NEAREST)


def rejilla(ims, n, hueco=8, papel=(32, 32, 40)):
    an, al = max(i.width for i in ims) + hueco, max(i.height for i in ims) + hueco
    r = Image.new("RGB", (an * min(n, len(ims)) + hueco, al * -(-len(ims) // n) + hueco), papel)
    for k, i in enumerate(ims):
        r.paste(i, (hueco + k % n * an, hueco + k // n * al))
    return r


def gif(ruta, ims, seg=VUELTA):
    """Una imagen por paso. El GIF cuenta en centesimas: se redondea el tiempo acumulado. Las iguales seguidas se juntan."""
    pal, dur = [], []
    for k, i in enumerate(ims):
        d = round((k + 1) * seg * 100) - round(k * seg * 100)
        if pal and i.tobytes() == pal[-1].tobytes():
            dur[-1] += d
        else:
            pal.append(i)
            dur.append(d)
    q = [i.quantize(16, dither=Image.Dither.NONE) for i in pal]
    q[0].save(ruta, save_all=True, append_images=q[1:], duration=[10 * d for d in dur], loop=0, disposal=1, optimize=False)
    print("%-32s %3d imagenes %5.2f s" % (os.path.basename(ruta), len(q), sum(dur) / 100))


def fijas():
    """{nombre: Pantalla}. tests/test_juego.py las compara con el juego."""
    o = {"carga": P.carga(), "menu": P.menu(), "menu_joystick": P.menu(True),
         "menu_elegir_teclas": P.menu(extra=[(14, 11, "ARRIBA")]),
         "menu_pide_codigo": P.menu(extra=[(13, 0, "INTRODUCE CODIGO DE ACCESO ")]),
         "menu_pulsa_play": P.menu(extra=[(13, 5, "PULSA PLAY")]), "menu_error": P.menu(extra=[(13, 5, "ERROR DE CARGA")])}
    return o


def textos():
    """Las pantallas con texto dentro de la ventana: {nombre: Pantalla}, con el marcador de la partida que las ensena."""
    o = {}
    for nom, n, vidas in (("clave_segunda", 1, 5), ("clave_tercera", 2, 5), ("final", 3, 5), ("sanmuloc", 1, 5), ("player", 1, 4), ("game_over", 1, 0)):
        o["texto_" + nom] = P.con_texto(P.partida(n, vidas=vidas), nom)
    return o


def enemigos(f):
    """Los enemigos de la fase con sus dibujos en el orden de sus pasos: uno por cada juego de dibujos distinto."""
    vistos, out = set(), []
    for _c, s in f.solitarios:
        if _c >= F.INICIO + F.COLS:
            continue
        k = tuple(sorted({d for _, d in s.pasos}))
        if k not in vistos:
            vistos.add(k)
            out.append([d for _, d in s.pasos])
    solos = {q for k in vistos for q in k}
    for _c, p in f.patrullas:
        if p.dibujo not in solos:
            solos.add(p.dibujo)
            out.append([p.dibujo])
    # los que no cambian y ya salen en otro, fuera
    varios = {q for s in out if len(set(s)) > 1 for q in s}
    return [s for s in out if len(set(s)) > 1] + [s for s in out if len(set(s)) == 1 and s[0] not in varios]


def main(c):
    os.makedirs(c, exist_ok=True)

    def g(nom, im):
        im.save(os.path.join(c, nom + ".png"), optimize=True)
        print("%-32s %d x %d" % (nom, im.width, im.height))
    for nom, s in list(fijas().items()) + list(textos().items()):
        g(nom, s.imagen(2))
    for n, col in ((1, 0x2380), (2, 0x22F0), (3, 0x2268)):
        v = P.Ventana(n)
        v.llena(col - 28)
        v.dibujo(F.Dibujo(J, 0x9629), 0x50, 0x68)
        g("pantalla_fase%d" % n, P.partida(n, ventana=v).imagen(2))
    BL, AM = PALETA[15], PALETA[10]
    for nom, a, t in (("nave", 0x9629, BL), ("satelite", 0x96BC, BL), ("tiro_normal", 0x96CF, BL), ("tiro_doble", 0x96E2, BL), ("tiro_triple", 0x9705, BL),
                      ("guardian", 0x9728, color(1)), ("guardian_sin_usar", 0x97CB, color(1)), ("compuerta", 0x92AE, color(2)),
                      ("coche", 0x9088, color(3)), ("piloto", 0x924A, color(3))):
        g(nom, dibujo(F.Dibujo(J, a), t, 6 if nom[:4] in ("tiro", "sate") else 4))
    for k, nom in ((0, "normal"), (1, "doble"), (2, "triple")):
        g("icono_" + nom, liso(F.trozo(J, P.ICONO[k], 24, 6), AM, 4))
    g("rotulo_meganova", liso(F.trozo(J, 0x9876, 24, 18), PALETA[8], 4))
    g("logotipo_dinamic", liso(F.trozo(J, 0x9A2E, 24, 6), PALETA[4], 4))
    # las letras, de la 32 a la 90, con sus dos colores
    s = P.Pantalla()
    for k in range(59):
        s.letras(1 + 2 * (k // 15), 1 + 2 * (k % 15), chr(32 + k))
    g("letras", a_imagen(s.indices()[:72], 2))
    v = P.Pantalla()
    v.cuadro(0x71)
    g("cuadro", v.imagen(2))
    for n in (1, 2, 3):
        f, t = F.Fase(n), color(n)
        g("dibujos_fase%d" % n, rejilla([dibujo(f.dibujo(k), t) for k in range(27)], 9))
        g("fichas_fase%d" % n, rejilla([liso([bytes([b]) for b in f.fichas[k][:8]], t, 3) for k in range(256)], 32, 3, (72, 24, 60)))
        gif(os.path.join(c, "explosion_enemigo_fase%d.gif" % n), [dibujo(f.dibujo(k), t, 4) for k in (0, 1, 2, 3, 4)] + [Image.new("RGB", (96, 96), FONDO)] * 5)
        gif(os.path.join(c, "explosion_nave_fase%d.gif" % n), [dibujo(F.Dibujo(J, 0x9629), t, 4)] * 6
            + [dibujo(F.Dibujo(f.m, J.w(0x9FCB + 2 * k)), t, 4) for k in range(9)] + [Image.new("RGB", (96, 96), FONDO)] * 5)
        en = enemigos(f)
        largo = max(len(e) for e in en if len(set(e)) > 1)
        cuadros = [rejilla([dibujo(f.dibujo(e[min(k, len(e) - 1)]), t, 3) for e in en], 7) for k in range(largo)]
        gif(os.path.join(c, "enemigos_fase%d.gif" % n), cuadros + [cuadros[-1]] * 6)
    gif(os.path.join(c, "capsula.gif"), [dibujo(F.Dibujo(J, a), BL, 4) for a in (0x9470, 0x9503, 0x9596, 0x9503)])
    mapas.main(c)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
