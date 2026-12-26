"""El juego ejecutado contra lo que dicen el listado y los dibujos. Necesita numpy, PIL, gcc la primera vez y la BIOS de un MSX1 (MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja as C  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import mapas  # noqa: E402
import pintor as P  # noqa: E402
import secretos as S  # noqa: E402
import sonidos  # noqa: E402
from maquina import HZ, Maquina  # noqa: E402
from partida import MENU, Juego  # noqa: E402
from z80run import Z80  # noqa: E402

CIFRAS = {1: (1791, 14253, 6, 125650), 2: (1672, 11456, 6, 6300), 3: (1853, 13369, 6, 5750)}                                                    # fase: (volcados, dibujos, vidas, puntos)


class Emulador(unittest.TestCase):
    def test_carga(self):
        """La BIOS arranca, RUN"CAS:" lee la cara A entera y todo queda donde dice formatos.py."""
        g = Maquina().carga()
        self.assertEqual(g.leidos, sum(len(b) for b in g.bloques))
        f = F.crudo("fase1")
        self.assertEqual(bytes(g.mem[0x4268:0x4268 + len(f)]), f)
        self.assertEqual(g.mem[0xD5CE], 0)

    def test_la_cara_b(self):
        for n in (2, 3):
            g = Juego(n, "menu")
            f = F.crudo("fase%d" % n)
            self.assertEqual(bytes(g.mem[0x4268:0x4268 + len(f)]), f)
            self.assertEqual(bytes(g.mem[0x7D02:0x7EC3]), F.crudo("fase1")[0x7D02 - 0x4268:])      # los iconos siguen ahi

    def test_los_dos_z80_van_igual(self):
        """Llamadas de una partida (pintar, quitar, choques, fondo) en el Z80 de C y en el de Python: la misma memoria."""
        for n in (1, 3):
            g = Juego(n)
            for _ in range(60):
                pc = g.hasta_pc(0x8912, 0x88D3, 0xC254, 0xB20F, 0xB60F, 0xA059, 0xA452)
                sp, ret = g.z.sp, g.w(g.z.sp)
                q = Z80()
                q.mem[:] = bytes(g.mem)
                q.mem[:0x4000] = bytes(g.rom[:0x4000])
                for r in "abcdehl":
                    setattr(q, r, getattr(g.z, r))
                q.f, q.ix, q.iy, q.sp = g.z.f, g.z.ix, g.z.iy, sp
                g.z.iff, prox = 0, g._v["prox_cuadro"].value
                g._v["prox_cuadro"].value = 1 << 60
                g.hasta_pc(ret)
                q.corre_hasta(pc, ret)
                self.assertEqual(bytes(q.mem[0x4268:sp - 64]), bytes(g.mem[0x4268:sp - 64]), hex(pc))
                g._v["prox_cuadro"].value, g.z.iff = max(prox, g.ciclos), 1


class Dibujos(unittest.TestCase):
    def test_pantallas_fijas(self):
        """Pantalla de carga, menus y el principio de las tres fases: 0 puntos distintos."""
        r = C.menus()
        self.assertEqual((len(r), set(r.values())), (6, {0}))

    def test_menus_con_texto(self):
        f = I.fijas()
        g = Juego(1, "menu")
        g.pulsa("1")
        g.hasta_pc(0xB88F)
        self.assertEqual(C.puntos_distintos(f["menu_elegir_teclas"], g), 0)
        g = Juego(1, "menu")
        g.pulsa("4")
        g.hasta_pc(0xBA3B)
        self.assertEqual(C.puntos_distintos(f["menu_pide_codigo"], g), 0)
        for fin, nom in ((0xB667, "menu_pulsa_play"), (0xBB3F, "menu_error")):
            g = Juego(1, "menu")
            g.cinta("a" if nom == "menu_error" else "b")       # con la cara que no es, da error
            g.pulsa("4")
            g.hasta_pc(0xBA3B)
            for c in "26719":
                g.teclea(c)
            g.con_cinta(fin)
            self.assertEqual(C.puntos_distintos(f[nom], g), 0, nom)

    def test_las_tres_fases_enteras(self):
        """Jugadas con las teclas de tests/ruta_N.json, sin tocar la memoria: cada cuadro, la pantalla entera, igual que lo dibujado desde la cinta."""
        for n, (cuadros, dibujos, vidas, puntos) in CIFRAS.items():
            c = E.grabada(n)
            self.assertEqual((c.mal, c.k.mal), (0, []))
            self.assertEqual((c.k.cuadros, c.k.dibujos) + c.fin, (cuadros, dibujos, vidas, puntos), n)

    def test_el_ritmo_de_las_animaciones(self):
        t = [(c.t[-1] - c.t[0], len(c.t)) for c in (E.grabada(n) for n in (1, 2, 3))]
        self.assertAlmostEqual(sum(a for a, _ in t) / sum(b for _, b in t), I.VUELTA, delta=0.005)

    def test_las_capsulas_del_mapa(self):
        """Las columnas y las alturas que ponen 0xAF05 y 0xAF9D, y la columna del guardian."""
        for n in (1, 2, 3):
            m = Juego(n, "menu").mem
            w = lambda a: m[a] | m[a + 1] << 8                 # noqa: E731
            v = mapas.CAPSULAS[n]
            self.assertEqual(v, {"vida": (w(0xA887), m[0xA8CB]), "triple": (w(0xA90D), m[0xA956]), "doble": (w(0xA9A8), m[0xA9F1]),
                                 "velocidad": (w(0xAA43), m[0xAA8C]), "satelites": (w(0xAB61), m[0xABC5])})
            if n < 3:
                self.assertEqual(mapas.GUARDIAN[n], (w(0xAD40), m[0xAD70]))
            else:
                self.assertLess(w(0xAD40), F.INICIO)


class Secretos(unittest.TestCase):
    def test_las_claves(self):
        for t, fase in (("26719", 2), ("92255", 2), ("-38817", 2), ("16640", 3), ("82176", 3), ("-48896", 3)):
            self.assertEqual(S.clave(t), (fase, {2: 15023, 3: 15035}[fase]), t)
        self.assertEqual(S.clave("12345"), (1, 0))

    def test_esc_y_pausa(self):
        self.assertEqual(S.esc(), (True, True))
        self.assertEqual(S.pausa(), [False, True])

    def test_el_guardian_que_se_escapa(self):
        """La fase sigue mas alla de su ultima columna, con el fondo sacado de las tablas que vienen detras, y al perder una vida se vuelve atras."""
        c, _i, _f = E.escapa()
        self.assertEqual((c.mal, c.k.mal), (0, []))
        self.assertGreater(c.lejos, F.INICIO + F.COLS)
        self.assertLess(c.vuelve, 0x2400)
        self.assertEqual((c.k.g.paso, c.k.g.arma, c.k.g.satelites), (5, 0, 0))      # la velocidad se queda; el arma y los satelites, no

    def test_cinco_vidas(self):
        c, _a, _b = E.muere()
        self.assertEqual((c.mal, c.k.g.vidas), (0, 0))

    def test_escribe_en_la_rom(self):
        """0xAAB1: ld (0x00AF),a. En la pagina 0 esta la ROM y no cambia nada."""
        g = Juego(1)
        antes = bytes(g.rom[0xAF:0xB0])
        g.z.a = 0x0F
        g.z.pc = 0xAAB1
        g.hasta_pc(0xAAB4)
        self.assertEqual(bytes(g.rom[0xAF:0xB0]), antes)


class Sonidos(unittest.TestCase):
    def test_la_cancion(self):
        self.assertEqual(len(sonidos.cancion()), 3007)

    def test_los_sonidos(self):
        self.assertEqual({f: len(sonidos.sonido(a)) for a, (f, _c, _q) in sonidos.SONIDOS.items()},
                         {"disparo": 61, "disparo_enemigo": 41, "tiro_contra_el_fondo": 17, "explosion": 69, "coger_capsula": 31})

    def test_en_la_partida_no_hay_musica(self):
        """La interrupcion llama a los efectos (0xBBFF), no a la cancion (0xBD5A)."""
        g = Juego(1)
        g.vuelta()
        self.assertEqual(g.w(0xD49B), 0xBBFF)


if __name__ == "__main__":
    unittest.main()
