"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "brain.rom"), "rb") as _f:
    ROM = _f.read()
LS, FIN = B.lineas(B.leido())
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "208ce6cbff7402bfe52b1062e6b10ae09c0a3179")
        self.assertEqual((ROM[:4], ROM[8] | ROM[9] << 8), (b"AB\0\0", 0x8012))

    def test_495_lineas(self):
        self.assertEqual((len(LS), LS[0][0], FIN), (495, 0x8013, 0xBAA3))

    def test_el_texto_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "brain.bas"))
        self.assertEqual((len(t), t), (14994, B.leido()[:len(t)]))

    def test_todas_las_lineas_explicadas(self):
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_ni_un_byte_sin_explicar(self):
        a = 0x8000
        for x, y in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", lee("src", "brain.notes"), re.M):
            self.assertEqual(int(x, 16), a)
            a = int(y, 16)
        self.assertEqual(a, 0xC000)

    def test_sin_codigo_maquina(self):
        self.assertFalse([n for n, t in TEXTO.items() if re.search(r"USR|BLOAD|POKE &|CALL", t)])

    def test_la_firma(self):
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x3FF0:0x3FF9]), (0xBFF0, b"ASCII-MSX"))

    def test_sd_no_la_pone_nadie(self):
        self.assertEqual([n for n, t in TEXTO.items() if re.search(r"\bSD\b", t) or "SD=" in t], [10260])

    def test_los_tableros(self):
        """Cada tablero da todas sus casillas, y una sola vez cada una."""
        for n in range(3, 9):
            v = [int(x) for x in TEXTO[(50 + n) * 1000 + 10][5:].split(",")]
            self.assertEqual((len(v), sorted(x for x in v if x >= 0)), (18, list(range(n))))


if __name__ == "__main__":
    unittest.main()
