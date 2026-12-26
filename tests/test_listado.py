"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cintas  # noqa: E402
from modulos import MODULOS, SHA  # noqa: E402

FASES = {n: F.Fase(n) for n in (1, 2, 3)}
J = F.memoria(1)
FIN = F.INICIO + F.COLS


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_dos_cintas_se_montan(self):
        """Con los ficheros y los metadatos sale el sha256 de cada original. make verify lo hace con lo reensamblado."""
        import shutil
        import tempfile
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(F.crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), SHA[c])
        finally:
            shutil.rmtree(d)

    def test_el_cargador(self):
        t = lee("src", "cargador.bas")
        for x in ("DEFUSR1=40000!", "POKE 54734!,0", "CLEAR 100,34900!"):
            self.assertIn(x, t)
        self.assertEqual((40000, 54734), (0x9C40, 0xD5CE))
        p = F.crudo("pantalla")
        self.assertEqual(p[0xD5CD - 0xB3B0:0xD5CF - 0xB3B0], bytes([0xFE, 5]))      # cp 5
        codigos = p[0xD1D0 - 0xB3B0:0xD218 - 0xB3B0]
        self.assertEqual(codigos.index(5), 7 * 8 + 2)                               # fila 7, bit 2: ESC
        self.assertNotIn(0, codigos)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, (_c, _b, _i, _f, org) in MODULOS.items():
            n = len(F.crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_comentarios(self):
        for m, minimo in (("juego", 56), ("pantalla", 39)):
            ins = [x for x in lee("src", m + ".asm").splitlines() if re.match(r"^\t(?!defb|defw|org).*;[0-9a-f]{4}", x)]
            con = [x for x in ins if re.search(r";[0-9a-f]{4}\s+;", x)]
            self.assertGreaterEqual(100 * len(con) / len(ins), minimo, m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in MODULOS:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_nada_de_otros_juegos(self):
        for m in MODULOS:
            t = lee("src", m + ".asm").lower()
            for q in ("jinete", "helicoptero", "jeep", "37215", "18757", "dustin", "trueno", "victor ruiz"):
                self.assertNotIn(q, t, m)


class Datos(unittest.TestCase):
    def test_las_fichas_van_seguidas(self):
        """Las fichas de patrullas y solitarios de cada fase van una detras de otra, sin huecos, y caben en su sitio."""
        for f in FASES.values():
            a = 0x6C98
            for _c, p in f.patrullas:
                self.assertEqual(p.a, a)
                a = p.fin
            self.assertLessEqual(a, 0x7210)
            a = 0x7210
            for c, s in f.solitarios:
                if c < FIN:
                    self.assertEqual(s.a, a)
                    a = s.fin
            self.assertLessEqual(a, 0x7BD4)

    def test_cuantos_salen(self):
        self.assertEqual([len(f.patrullas) for f in FASES.values()], [21, 24, 24])
        self.assertEqual([sum(c < FIN for c, _ in f.solitarios) for f in FASES.values()], [38, 39, 35])
        # la lista de la primera sigue con siete columnas que no existen
        self.assertEqual([c for c, _ in FASES[1].solitarios if c >= FIN], [0x39A6, 0x39D3, 0x39FD, 0x3A5F, 0x3A80, 0x3A9C, 0x3B1E])
        self.assertEqual([[p.dibujo for _, p in FASES[3].patrullas][-1], FASES[3].patrullas[-1][1].naves], [0, 3])

    def test_las_columnas_van_en_orden(self):
        """Se comparan por igualdad, una detras de otra: desordenadas, cortarian la lista."""
        for f in FASES.values():
            for lista in (f.patrullas, f.solitarios):
                v = [c for c, _ in lista if c < FIN]
                self.assertEqual(v, sorted(set(v)))

    def test_ninguna_patrulla_pisa_a_la_siguiente(self):
        for f in FASES.values():
            for (c, p), (d, _q) in zip(f.patrullas, f.patrullas[1:]):
                vueltas = p.pasos + (p.naves - 1) * (p.retraso + 1) + 6
                self.assertLess(vueltas / 2, d - c)

    def test_las_claves(self):
        self.assertEqual((0x685F, 0x4100), (26719, 16640))
        self.assertIn(b"HOTNIREBAL ES-26719-\0", bytes(J))
        self.assertIn(b"LA CLAVE DE ACCESO ES-16640-\0", bytes(J))
        self.assertEqual("HOTNIREBAL"[::-1], "LABERINTOH")

    def test_textos(self):
        for t in lee("src", "textos.tsv").splitlines()[1:]:
            d, es, _en = t.split("\t")
            a = int(d, 16)
            self.assertEqual(bytes(J[a:a + len(es) + 1]).rstrip(b"\0").strip(b" "), es.strip().encode(), d)

    def test_los_iconos_solo_vienen_en_la_primera(self):
        self.assertEqual([0x4268 + len(F.crudo("fase%d" % n)) for n in (1, 2, 3)], [0x7EC3, 0x7D01, 0x7D01])

    def test_nadie_apunta_a_los_dibujos_sin_usar(self):
        """0x97CB y 0x9ABE-0x9C40: ninguna instruccion del juego lleva una direccion de ahi."""
        asm = lee("src", "juego.asm")
        for x in re.findall(r"^\t(?!def)[^;]*\b0([0-9a-f]{4})h", asm, re.M):
            a = int(x, 16)
            self.assertFalse(0x97CB <= a < 0x9876 or 0x9ABE <= a < 0x9C40, x)

    def test_la_cancion(self):
        """31 trozos; los tres canales duran lo mismo y acaban con un silencio de 6 cuadros del que solo suena uno."""
        a, total, n = 0xC92C, 0, 0
        while J.w(a) != 0xFFFF:
            largos = []
            for k in range(3):
                q, s = J.w(a + 2 * k), 0
                while J[q] != 0xFF:
                    s, u = s + J[q], J[q]
                    q += 3
                self.assertEqual(u, 6)
                largos.append(s)
            self.assertEqual(len(set(largos)), 1)
            self.assertEqual(J.w(a + 6), 0xCF4E)
            total, n, a = total + largos[0] - 5, n + 1, a + 8
        self.assertEqual((n, total), (31, 3007))


if __name__ == "__main__":
    unittest.main()
