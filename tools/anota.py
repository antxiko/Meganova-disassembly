#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano).

  - una linea "* dir:comentario ; dir:comentario" son varios comentarios de instruccion; cada direccion tiene que ser el principio de una.
  - lo que queda sin comentar y lee o escribe una variable lleva su nombre (src/variables.txt), y lo que va con IX o IY, el campo de la
    ficha que toca en esa zona del programa.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.
  - los nombres de la biblioteca (que viaja en la pantalla de carga) valen tambien en el juego, que la llama por su direccion.

Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario a mano al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import MODULOS  # noqa: E402
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
MANO = {"pantalla": ["pantalla", "biblioteca"], "juego": ["pintar", "bucle", "enemigos", "fondo", "sonido"],
        "fase1": ["fase1"], "fase2": ["fase2"], "fase3": ["fase3"]}
# (desde, hasta): lo que hay en la ficha de esa zona del programa
SOLO = {0: "0: acaba de salir", 1: "su explosion", 2: "cuantos pasos tiene", 3: "su Y de salida", 4: "su X de salida", 5: "lo que avanza en Y",
        6: "lo que avanza en X", 7: "su Y", 8: "su X", 9: "su paso", 10: "la Y de su tiro", 11: "la X de su tiro", 12: "hacia donde va su tiro"}
PATR = {1: "su dibujo", 2: "cuantas naves", 3: "cuantos pasos", 4: "los cuadros entre naves", 5: "hacia donde sale la siguiente",
        6: "cuanto, en Y", 7: "cuanto, en X", 8: "la Y de salida", 9: "la X de salida", 10: "lo que avanza en Y", 11: "lo que avanza en X"}
TIRO = {0: "su clase", 1: "su Y", 2: "su X", 3: "su dibujo", 4: "su dibujo"}
SATE = {0: "la Y del primero", 1: "la X del primero", 2: "la Y del segundo", 3: "la X del segundo", 4: "la Y del tercero", 5: "la X del tercero"}
CANAL = {0: "en marcha", 1: "los cuadros de la nota", 2: "sus notas", 3: "sus notas", 4: "su mascara de tono", 5: "su mascara de ruido",
         6: "su registro del tono", 7: "su registro del volumen"}
CANALM = {0: "por donde va la envolvente", 1: "los cuadros de la nota", 2: "sus notas", 3: "sus notas", 4: "su envolvente", 5: "su envolvente",
          6: "su registro del tono", 7: "su registro del volumen"}
FICHAS = [(0xA150, 0xA270, SATE), (0xA2AB, 0xA2C8, TIRO), (0xA323, 0xA452, TIRO), (0xA452, 0xA817, SOLO), (0xAC09, 0xACE9, SATE),
          (0xBBB5, 0xBC8F, CANAL), (0xBCB7, 0xBE37, CANALM), (0xBECB, 0xC21B, PATR),
          (0xA072, 0xA0DE, {0: "su linea", 1: "su columna", 2: "si es rapida", 3: "su bit"}),
          (0x895B, 0x89C4, {0: "la primera columna", 1: "la ultima columna", 2: "la primera linea", 3: "la ultima linea"}),
          (0xA0DE, 0xA118, {0: "su direccion", 1: "su direccion", 2: "lo que habia"})]


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = MODULOS[m][4]
        with open(os.path.join(W, m + ".trace.json")) as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]


def lee(n):
    with open(os.path.join(S, n + ".mano"), encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    out = []
    for ln in lineas:
        if ln.startswith("* "):
            for q in ln[2:].split(" ; "):
                a, t = q.split(":", 1)
                if int(a, 16) not in mod.k:
                    raise SystemExit("%s: %s no es el principio de una instruccion: %s" % (nombre, a, q))
                out.append("C 0x%04x %s" % (int(a, 16), t.strip()))
        else:
            if ln[:2] == "C " and int(ln.split()[1], 16) not in mod.k:
                raise SystemExit("%s: no es el principio de una instruccion: %s" % (nombre, ln))
            out.append(ln)
    return out


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip():
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def nombres(mod, hechos, va):
    out = []
    for a in mod.ins:
        if a in hechos:
            continue
        op, n = mod.b(a), mod.t.ilen(a)
        v = None
        if op in (0x3A, 0x2A, 0x32, 0x22, 0x21, 0x01, 0x11):
            v = mod.t.word(a + 1)
        elif op == 0xED and mod.b(a, 1) in (0x4B, 0x5B, 0x43, 0x53):
            v = mod.t.word(a + 2)
        elif op in (0xDD, 0xFD) and n == 4 and mod.b(a, 1) in (0x21, 0x2A, 0x22):
            v = mod.t.word(a + 2)
        elif op in (0xDD, 0xFD) and n >= 3 and mod.org == 0x88B8:
            for i, f, campos in FICHAS:
                if i <= a < f and mod.b(a, 2) in campos and not (mod.b(a, 1) == 0xCB):
                    out.append("C 0x%04x %s" % (a, campos[mod.b(a, 2)]))
            continue
        if v is None:
            continue
        guarda = op in (0x32, 0x22) or (op == 0xED and mod.b(a, 1) in (0x43, 0x53)) or (op in (0xDD, 0xFD) and mod.b(a, 1) == 0x22)
        if v in va and v >= 0x4000:
            out.append("C 0x%04x %s%s" % (a, "a " if guarda else "", va[v]))
        elif v in mod.dentro and guarda:
            out.append("C 0x%04x escribe dentro de la instruccion de 0x%04X" % (a, mod.dentro[v]))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n = set(con.values()), [], None, 0
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in set(mod.tr["entries"]) and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    for m, fs in MANO.items():
        mod = Modulo(m)
        L = [x for f in fs for x in reparte(lee(f), mod, f)]
        com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L if x[0] == "C"}
        if rep == m:
            for ln in open(os.path.join(S, m + ".asm"), encoding="utf-8"):
                k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                if k and int(k.group(2), 16) in com:
                    print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com[int(k.group(2), 16)]))
            return
        if m == "juego":                                       # las rutinas de la biblioteca que llama
            usa = {mod.t.word(a + 1) for a in mod.ins if mod.b(a) in (0xCD, 0xC3, 0xCC, 0x21)}
            L += [x for x in lee("biblioteca") if x[0] == "L" and int(x.split()[1], 16) in usa]
            L.append("L 0xd341 vpoke_sigue")
        L += nombres(mod, set(com), va if m in ("juego", "pantalla") else {})
        L += etiquetas(mod, L)
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
