#!/usr/bin/env python3
"""Los GIF jugados: el juego ejecutado (tools/maquina.py) con las teclas de tests/ruta_N.json o con las de cada escena.

Hay una imagen por volcado de la ventana, con los ciclos que ha durado en el MSX. Las imagenes no son capturas: las dibuja tools/pintor.py con los
datos de la cinta, y cada una se compara entera con la pantalla del juego; si algun punto no coincide, no se guarda el GIF.

Nada se cambia en la memoria, salvo en las escenas de TOCADAS, que lo dicen en su nombre (acaban en _tocada).

Uso: escenas.py carpeta [escena ...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import coteja as C  # noqa: E402
import pintor as P  # noqa: E402
from maquina import HZ  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from partida import MENU, Juego  # noqa: E402

LEE = 1.8                                                      # segundos que se deja leer un mensaje que espera una tecla


class Camara:
    def __init__(self, k):
        self.k, self.im, self.t, self.info, self.extra, self.mal = k, [], [], [], 0.0, 0
        k.al_volcar = self

    def __call__(self, k, s=None, lee=0.0):
        g = k.g
        p = (s or k.pantalla()).indices()
        self.mal += int((p != g.indices()).sum())
        self.im.append(p)
        self.t.append(g.ciclos / HZ + self.extra)
        self.info.append({"col": g.columna, "arma": g.arma, "sat": g.satelites, "guardian": g.guardian, "explota": g.explota, "chocada": g.chocada, "x": g.nave_x, "y": g.nave_y,
                          "paso": g.paso, "vidas": g.vidas, "pc": g.pc, "clases": tuple(g.mem[0xFDE8 + 5 * q] for q in range(8)),
                          "capsula": any(g.mem[a] == v for a, v in ((0xA88B, 1), (0xA911, 1), (0xA9AC, 1), (0xAA47, 1), (0xAB65, 2))), "cartel": g.mem[0xB290]})
        self.extra += lee

    def texto(self, nombre, lee=LEE):
        self(self.k, P.con_texto(self.k.pantalla(), nombre), lee)

    def guarda(self, ruta, a=0, b=None, escala=2, cola=1.0):
        """Del cuadro a al b. Las imagenes iguales seguidas se juntan. El GIF cuenta en centesimas: se redondea el tiempo acumulado."""
        assert not self.mal, "%s: %d puntos distintos de los del juego" % (ruta, self.mal)
        im, tt = self.im[max(0, a):b], self.t[max(0, a):b]
        t = [x - tt[0] for x in tt] + [tt[-1] - tt[0] + cola]
        ims, ini = [], []
        for k, p in enumerate(im):
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k] * 100))
        ini.append(round(t[-1] * 100))
        q = [a_imagen(p, escala) for p in ims]
        q[0].save(ruta, save_all=True, append_images=q[1:], duration=[10 * max(2, d - c) for c, d in zip(ini, ini[1:])], loop=0, disposal=1, optimize=False)
        print("%-34s %4d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(q), ini[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


_G = {}


def grabada(n):
    """La fase entera, con su ruta. Acaba en el mensaje del final."""
    if n in _G:
        return _G[n]
    k = C.empieza(n)
    c = Camara(k)
    for t in C.ruta(n):
        r = k.vuelta(t)
        if r == "espera":
            if n == 1 and k.g.columna < 0x2400:
                c.texto("sanmuloc")
                r = k.pasa_espera()
                continue
            c.texto({1: "clave_segunda", 2: "clave_tercera", 3: "final"}[n], 4.0)
            break
        assert r == "bucle"
    c.fin = (k.g.vidas, k.g.puntos)
    _G[n] = c
    return c


def tramo(c, cuando, antes=6, despues=10, tope=90, desde=0):
    """(a, b): el primer trozo en que se cumple cuando(info), sin pasar de tope, con un poco de lo de antes y de despues."""
    i = next(q for q in range(desde, len(c.info)) if cuando(c.info[q]))
    j = i
    while j < len(c.info) and j < i + tope and cuando(c.info[j]):
        j += 1
    return max(0, i - antes), min(len(c.info), j + despues)


def capsula(n, col):
    """Desde que sale la capsula de esa columna hasta un poco despues de cogerla."""
    return lambda: (grabada(n),) + tramo(grabada(n), lambda i: i["capsula"] and col <= i["col"] < col + 40, 4, 26)


def guardian(n):
    def f():
        c = grabada(n)
        i = next(q for q, x in enumerate(c.info) if x["guardian"])
        j = i
        while j < len(c.info) and c.info[j]["guardian"]:
            j += 1
        return c, i - 4, len(c.info) if n == 1 else j + 20
    return f


def sanmuloc():
    c = grabada(1)
    i = next(q for q, x in enumerate(c.info) if x["col"] >= 0x2334)
    return c, i - 14, i + 70


def final():
    c = grabada(3)
    return c, len(c.info) - 76, None


def compuerta():
    c = grabada(2)
    i = next(q for q, x in enumerate(c.info) if x["cartel"] == 10)
    return c, i, i + 86


def fin2():
    c = grabada(2)
    return c, len(c.info) - 40, None


def muere():
    """Sin tocar nada: la nave choca, sale PLAYER 1 y se pierden las cinco vidas."""
    k = C.empieza(3)
    c = Camara(k)
    n = 0
    while True:
        r = k.vuelta("")
        if r == "espera":
            n += 1
            if k.g.vidas == 0:
                c.texto("game_over", 2.0)
                return c, 0, None
            c.texto("player", 1.0)
            k.pasa_espera()


def escapa():
    """Sin tirar al guardian: se va, la fase sigue mas alla de su final y solo se vuelve a el perdiendo una vida."""
    k = C.empieza(1)
    c = Camara(k)
    for t in C.ruta(1):
        if k.vuelta(t) == "espera":
            c.texto("sanmuloc")
            k.pasa_espera()
        if k.g.guardian:
            break
    ini = len(c.t) - 4
    with open(os.path.join(C.F.RAIZ, "tests", "ruta_escapa.json"), encoding="utf-8") as f:
        for t in json.load(f)["teclas"].split():
            assert k.vuelta("" if t == "." else t) == "bucle"
    c.lejos = k.g.columna
    while k.vuelta("") != "espera":
        pass
    c.texto("player", 1.0)
    k.pasa_espera()
    for _ in range(12):
        k.vuelta("")
    c.vuelve = k.g.columna
    return c, ini, None


ESCENAS = {
    "fase1_entera": lambda: (grabada(1), 0, None), "fase2_entera": lambda: (grabada(2), 0, None), "fase3_entera": lambda: (grabada(3), 0, None),
    "capsula_velocidad": capsula(1, 0x2170), "capsula_disparo_doble": capsula(1, 0x21E6), "capsula_satelites": capsula(1, 0x2282),
    "capsula_disparo_triple": capsula(1, 0x2308), "capsula_vida": capsula(1, 0x23A0),
    "guardian_fase1": guardian(1), "guardian_fase2": guardian(2), "entrada_en_sanmuloc": sanmuloc, "compuerta_fase2": compuerta, "final_fase2": fin2,
    "final_del_juego": final, "cinco_vidas": muere, "guardian_se_escapa": escapa,
}


def main(c, *cuales):
    os.makedirs(c, exist_ok=True)
    for n in cuales or ESCENAS:
        cam, a, b = ESCENAS[n]()
        cam.guarda(os.path.join(c, n + ".gif"), a, b, 1 if n.endswith("entera") else 2, 2.0)
    for n, cam in _G.items():
        print("fase %d: %d cuadros, %.3f s por vuelta, vidas %d, puntos %d" % (n, len(cam.t), (cam.t[-1] - cam.t[0]) / len(cam.t), *cam.fin))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/gif", *sys.argv[2:])
