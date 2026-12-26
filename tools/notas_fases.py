#!/usr/bin/env python3
"""Las notas de las tres fases (src/faseN.mano), hechas con lo que lee tools/formatos.py: cada tabla, cada dibujo y cada ficha."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

FIN = {1: 0x7EC3, 2: 0x7D01, 3: 0x7D01}


def notas(n):
    f, o = F.Fase(n), []

    def d(a, b, nom, texto, forma=None):
        o.append("D 0x%04x 0x%04x %s %s" % (a, b, nom, texto))
        if forma:
            o.append("F 0x%04x %s" % (a, forma))
    o.append("B 0x4268 ===== LA FASE %d ===== No tiene ni una instruccion: son las tablas que lee el juego, siempre en los mismos sitios. En" % n)
    o.append("B 0x4268 la cabecera de la cinta pone 0x88B8, pero el juego la deja en 0x4268 (0x9C4D y 0xBA99)")
    d(0x4268, 0x4B68, "fichas", "256 fichas de 8 x 8: ocho lineas y un color que no se mira (0xB26D lo salta)", "9")
    d(0x4B68, 0x5868, "columnas", "256 columnas de 13 fichas, de arriba abajo", "13")
    d(0x5868, 0x5C30, "recorrido", "La fase: 968 columnas, de izquierda a derecha", "32")
    k = f.m[0x5C30]
    d(0x5C30, 0x5C94, "matan", "Cuantas fichas matan (%d) y cuales; detras, sitio de sobra" % k, "1,16")
    k = f.m[0x5C94]
    d(0x5C94, 0x5CF8, "paran", "Cuantas fichas paran a la nave al subir o bajar (%d) y cuales; detras, sitio de sobra" % k, "1,16")
    o.append("B 0x5CF8 ----- los dibujos: [6][24 lineas][6 bytes] y, por linea, tres de dibujo y tres de mascara -----")
    pat, sol = {}, {}
    for c, p in f.patrullas:
        pat.setdefault(p.dibujo, []).append(c)
    for c, s in f.solitarios:
        if c < F.INICIO + F.COLS:
            for _x, q in s.pasos:
                sol.setdefault(q, set()).add(c)
    for q in range(27):
        a = 0x5CF8 + 147 * q
        if q < 5:
            t = "La explosion de un enemigo, paso %d" % (q + 1)
        elif q < 10:
            t = "La explosion de la nave"
        elif q in pat or q in sol:
            t = "Enemigo: " + " y ".join(x for x in ("lo llevan %d patrullas" % len(pat[q]) if q in pat else "",
                                                    "sale en %d solitarios" % len(sol[q]) if q in sol else "") if x)
        else:
            t = "Ninguna ficha de esta fase lo lleva"
        d(a, a + 147, "dibujo%02d" % q, t, "3,6")
    d(0x6C79, 0x6C98, "resto_6c79", "Lo que sobra hasta las fichas")
    o.append("B 0x6C98 ----- las fichas de las patrullas (0xBECB): doce bytes y los pasos -----")
    for i, (c, p) in enumerate(f.patrullas):
        d(p.a, p.fin, "patrulla%02d" % (i + 1), "Sale en la columna 0x%04X: %d naves con el dibujo %d, %d pasos" % (c, p.naves, p.dibujo, p.pasos), "12,16")
    a = f.patrullas[-1][1].fin
    d(a, 0x7210, "resto_%04x" % a, "Sitio de sobra, con restos")
    o.append("B 0x7210 ----- las fichas de los solitarios (0xA452): trece bytes y los pasos, de dos en dos -----")
    buenos = [(c, s) for c, s in f.solitarios if c < F.INICIO + F.COLS]
    for i, (c, s) in enumerate(buenos):
        n_t = sum(1 for x, _ in s.pasos if x & 0x80)
        d(s.a, s.fin, "solitario%02d" % (i + 1), "Sale en la columna 0x%04X: %d pasos%s" % (c, s.n, ", dispara" if n_t else ", no dispara"), "13,16")
    a = buenos[-1][1].fin
    d(a, 0x7BD4, "resto_%04x" % a, "Sitio de sobra, con restos")
    o.append("B 0x7BD4 ----- cuando sale cada uno -----")
    d(0x7BD4, 0x7C06, "colPatrullas", "En que columna sale cada patrulla: %d, y ceros" % len(f.patrullas), "w8")
    d(0x7C06, 0x7C38, "pPatrullas", "Su ficha, con 0x35E8 de menos", "w8")
    malos = [c for c, _ in f.solitarios if c >= F.INICIO + F.COLS]
    t = " y %d columnas mas alla del final, que no llegan nunca" % len(malos) if malos else ""
    d(0x7C38, 0x7C9C, "colSolitarios", "En que columna sale cada solitario: %d%s, y ceros" % (len(buenos), t), "w8")
    d(0x7C9C, 0x7D00, "pSolitarios", "Su ficha, con 0x35E8 de menos", "w8")
    if n == 1:
        d(0x7D00, 0x7D02, "resto_7d00", "Dos bytes")
        for a, t in ((0x7D02, "normal"), (0x7D94, "doble"), (0x7E26, "triple")):
            d(a, a + 144, "icono_" + t, "El icono del disparo %s, 48 x 24. Se queda en la memoria para las otras dos fases, que no llegan hasta aqui" % t, "6")
            if a + 144 < 0x7EC3:
                b = min(a + 146, 0x7EC3) if a != 0x7E26 else 0x7EC3
                d(a + 144, b, "resto_%04x" % (a + 144), "Lo que sobra")
    else:
        d(0x7D00, FIN[n], "resto_7d00", "El ultimo byte del fichero")
    return o


def main():
    for n in (1, 2, 3):
        with open(os.path.join(F.RAIZ, "src", "fase%d.mano" % n), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/notas_fases.py con lo que lee tools/formatos.py. No se edita.\n" + "\n".join(notas(n)) + "\n")


if __name__ == "__main__":
    main()
