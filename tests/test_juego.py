"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_puntos_de_cada_tablero(self):
        for n, v in zip(range(3, 9), (2, 3, 5, 6, 7, 8)):
            p = J.Partida(n, ["a"])
            self.assertTrue(p.ronda())
            p.espera(lambda q: 22000 <= q.linea() < 22060)
            self.assertEqual(p.m.valor("TN", 1), v)

    def test_con_numeros(self):
        p = J.Partida(8, ["a"], numeros=True)
        self.assertEqual([p.ronda() for _ in range(3)], [True] * 3)

    def test_pasar_de_diez_mil(self):
        p = J.Partida(8, ["a"])
        p.m.pw(p.m.donde("TN") + 2, 9999)
        p.da(p.m.valor("SQ", 1))
        p.espera(lambda q: q.linea() in range(1165, 1191))


if __name__ == "__main__":
    unittest.main()
