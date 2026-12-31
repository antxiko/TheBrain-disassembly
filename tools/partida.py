#!/usr/bin/env python3
"""Contestar a las preguntas y jugar, solo con teclas. La secuencia la lee de la lista SQ del BASIC: es un piloto con buena memoria.

    p = Partida(4, ["ANA"])     cuatro casillas y un jugador. Se queda con la primera secuencia a punto de salir
    p.ronda()                   deja que la ensene y la repite
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

LEE = (24006, 24007, 24010, 24020, 24030, 24040)
PULSA = {1: "arriba", 3: "derecha", 5: "abajo", 7: "izquierda"}


class Partida:
    def __init__(self, casillas=4, nombres=("A",), numeros=False, m=None, mira=None):
        m = self.m = m or Maquina()
        self.mira = mira or (lambda: None)
        self.numeros = numeros
        if m.linea() in (0, 65535):
            m.enciende()
        m.espera(11250)
        m.pulsa("espacio")
        while not 10100 <= m.linea() < 10170:
            m.cuadros(1)
        m.pulsa()
        m.cuadros(60)
        self.teclea(str(casillas))
        self.teclea(str(len(nombres)))
        for n in nombres:
            self.teclea(n.lower())
        if casillas > 4:
            self.espera(lambda q: q.linea() == 10270)
            m.cuadros(20)
            m.toca("y" if numeros else "n", 6, 4)
        self.espera(lambda q: 22000 <= q.linea() < 22060)

    def teclea(self, t):
        m = self.m
        for c in t:
            m.toca(c, 4, 6)
        m.toca("intro", 4, 40)

    def espera(self, f, tope=20000):
        for _ in range(tope):
            if f(self.m):
                return
            self.m.cuadros(1)
            self.mira()
        raise AssertionError("esperando, en la linea %d" % self.m.linea())

    def da(self, c):
        """La casilla c."""
        m = self.m
        self.espera(lambda q: q.linea() in LEE)
        if self.numeros:
            t = (str(c + 1),)
        else:
            a = m.donde("KS")
            b, d = next((b, d) for d in PULSA for b in (0, 1) if m.s16(a + 2 * (b + 2 * d)) == c)
            t = (PULSA[d],) + (("espacio",) if b else ())
            if b:                                                       # el boton, un poco antes que la palanca
                m.pulsa("espacio")
                for _ in range(12):
                    m.cuadros(1)
                    self.mira()
        m.pulsa(*t)
        self.espera(lambda q: 24050 <= q.linea() < 24090)
        m.cuadros(3)
        m.pulsa()
        self.espera(lambda q: q.linea() not in range(24050, 24101))

    def ronda(self, fallo=None, anade=0):
        """Repite la secuencia; con `fallo`, se equivoca en ese paso. Con varios, el que acierta anade una casilla."""
        m = self.m
        self.espera(lambda q: q.linea() in LEE)
        n, sq, tope = m.valor("NN"), [], m.valor("N") + 1
        sq = [m.valor("SQ", i) for i in range(1, n + 1)]
        for i, c in enumerate(sq):
            if i == fallo:
                self.da((c + 1) % tope)
                return False
            self.da(c)
        if m.valor("PN") > 1 and m.valor("L") > 1:
            self.espera(lambda q: q.linea() in (20160, 20170) or q.linea() in LEE)
            self.da(anade)
        return True
