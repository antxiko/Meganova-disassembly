#!/usr/bin/env python3
"""Jugar a Meganova con las teclas, una vuelta del juego cada vez. Lo usan ruta.py, escenas.py, coteja.py y los tests.

Las direcciones son las del listado. Las teclas son las que trae la cinta (0xA118-0xA31A): Q arriba, A abajo, P derecha, O izquierda,
espacio disparar, RETURN pausa y CTRL abortar. La fase 2 y la 3 se piden en el menu con su clave, con la cara B en la pletina.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from maquina import CUADRO, HZ, TECLA, Maquina  # noqa: E402,F401

TECLA.update({"ctrl": 49, "shift": 48})
DE = {"U": "q", "D": "a", "R": "p", "L": "o", "F": "espacio"}  # arriba, abajo, derecha, izquierda, fuego
MENU, BUCLE, ESPERA, VUELCA = 0xB854, 0x9CC8, 0xD7C7, 0x9CE8
CLAVE = {2: "26719", 3: "16640"}
VARIABLES = {"nave_y": 0x8854, "nave_x": 0x8855, "patrullas": 0x8856, "chocada": 0x885E, "arma": 0x8886, "parado": 0x9C71, "triple": 0x9C77,
             "explota": 0x9FE0, "solitarios": 0xA882, "satelites": 0xAB65, "guardian": 0xAD44, "tiros_guardian": 0xAD45, "fase": 0xB6E7,
             "vidas": 0xB9E5, "paso": 0xA142}
_FOTO = {}


class Juego(Maquina):
    def __init__(self, fase=1, donde="partida"):
        super().__init__()
        if "cinta" not in _FOTO:
            self.carga()
            self.hasta_pc(MENU)
            _FOTO["cinta"] = self.guarda()
        self.vuelve(_FOTO["cinta"])
        self.pulsa()
        if donde == "menu" and fase == 1:
            return
        if fase > 1:
            if (fase, "menu") not in _FOTO:
                self.da_clave(CLAVE[fase])
                _FOTO[fase, "menu"] = self.guarda()
            self.vuelve(_FOTO[fase, "menu"])
        if donde == "partida":
            self.a_jugar()

    def __getattr__(self, n):
        if n in VARIABLES:
            return self.mem[VARIABLES[n]]
        raise AttributeError(n)

    columna = property(lambda s: s.w(0x885F))
    puntos = property(lambda s: s.w(0xB03D) * 10)

    def teclea(self, c):
        """Una cifra en el INPUT de la biblioteca: espera a que se suelte todo (0xD7CA) y a que se pulse otra (0xD7D4)."""
        self.pulsa()
        self.hasta_pc(0xD7D4)
        self.pulsa(63 if c == "return" else c)
        self.hasta_pc(0xD7DE)
        self.pulsa()

    def da_clave(self, texto, cara="b"):
        """La opcion 4, la clave y la cinta de la cara B. Si la clave no vale vuelve al menu sin leer nada."""
        self.cinta(cara)
        self.hasta_pc(MENU)
        self.pulsa("4")
        self.hasta_pc(0xBA3B)
        self.pulsa()
        for c in texto:
            self.teclea(c)
        if len(texto.strip("-")) < 5:                          # con cinco cifras acaba solo
            self.teclea("return")
        self.con_cinta(MENU)
        self.pulsa()

    def a_jugar(self):
        self.pulsa("3")
        self.hasta_pc(BUCLE)
        self.pulsa()

    def vuelta(self, t=""):
        """Una vuelta con esas teclas ("RF" es derecha y fuego). Devuelve "bucle", "espera" (pide una tecla) o "menu"."""
        self.pulsa(*[DE[c] for c in t if c in DE])
        return self.donde(self.hasta_pc(BUCLE, ESPERA, MENU))

    @staticmethod
    def donde(p):
        return {BUCLE: "bucle", ESPERA: "espera", MENU: "menu"}[p]

    def pasa_espera(self):
        """Suelta todo y pulsa una tecla cualquiera."""
        self.pulsa()
        self.hasta_pc(0xD7D4)
        self.pulsa("z")
        self.hasta_pc(0xD7DE)
        self.pulsa()
        return self.donde(self.hasta_pc(BUCLE, ESPERA, MENU))
