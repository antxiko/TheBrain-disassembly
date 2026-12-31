#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Salen del cartucho en marcha, manejado solo con las teclas; las manos, de las lineas DATA.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import basic as B  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
from maquina import Maquina, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a = m.reloj
    corre()
    o = onda(m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def manos():
    d = [B.texto(b)[5:].split(",") for _, n, b in B.lineas(B.leido())[0] if 60010 <= n <= 60040]
    w = Image.new("RGB", (4 * 18 + 2, 20), (245, 240, 225))
    for k, v in enumerate(d):
        for i, x in enumerate(v):
            for b in range(8):
                if int(x, 16) >> (7 - b) & 1:
                    w.putpixel((2 + 18 * k + b + (8 if i > 15 else 0), 2 + i % 16), (30, 30, 30))
    w.resize((w.width * 6, w.height * 6), Image.NEAREST).save(os.path.join(CAR, "manos.png"))


def presentacion():
    m = Maquina()
    m.enciende()
    m.espera(11250)
    png(m, "portada")
    for n, l in enumerate((12100, 12160, 12210), 1):
        m.espera(l)
        png(m, "instrucciones_%d" % n)
    c = Cinta(m)
    m.espera(*range(13170, 13180))
    for _ in range(1500):
        m.cuadros(1)
        c()
    gif(c.t, "muestra")


def tableros():
    for n in range(3, 9):
        p = J.Partida(n, ["ana"], numeros=n == 6)
        p.espera(lambda q: q.linea() in J.LEE)
        png(p.m, "numeros" if n == 6 else "casillas_%d" % n)
        if n == 6:
            p = J.Partida(n, ["ana"])
            p.espera(lambda q: q.linea() in J.LEE)
            png(p.m, "casillas_6")


def partidas():
    p = J.Partida(4, ["ana"])
    c = p.mira = Cinta(p.m)
    for _ in range(4):
        p.ronda()
    p.ronda(fallo=2)
    for _ in range(260):
        p.m.cuadros(1)
        c()
    gif(c.t, "uno_solo")
    p = J.Partida(8, ["ana", "ben", "eva"])
    c = p.mira = Cinta(p.m)
    for i, a in enumerate((5, 2, 7)):
        p.ronda(anade=a)
    gif(c.t, "tres")
    p.mira = lambda: None
    p.ronda(fallo=1)
    p.ronda(anade=4)
    p.ronda(fallo=2)
    p.espera(lambda q: q.linea() in J.LEE)
    png(p.m, "ultimo")
    p.ronda()
    p.ronda(fallo=0)
    p.espera(lambda q: q.linea() in range(1165, 1191))
    p.m.cuadros(5)
    png(p.m, "clasificacion")
    p = J.Partida(4, ["ana"])                                           # a un paso de los 10.000: los puntos, escritos en la memoria
    m = p.m
    m.pw(m.donde("TN") + 2, 9999)
    p.da(m.valor("SQ", 1))
    p.espera(lambda q: q.linea() in range(23100, 23107))
    png(m, "good")
    MED["good"] = m.valor("TN", 1)
    p.espera(lambda q: q.linea() in range(1165, 1191))
    m.cuadros(5)
    png(m, "magnifico")


def sonidos():
    p = J.Partida(8, ["ana"])
    m = p.m
    p.espera(lambda q: q.linea() in J.LEE)
    e = m.guarda()
    for n in range(8):
        m.recupera(e)
        m.pw(m.donde("SQ") + 2, n)
        graba(m, "nota_%d" % (n + 1), lambda: (p.da(n), m.cuadros(12)) if n else (p.da(n),))
    m.recupera(e)
    c = m.valor("SQ", 1)

    def bien():
        p.da(c)
        p.espera(lambda q: q.linea() in (20050, 20080) or 22000 <= q.linea() < 22020)
    graba(m, "acierto", bien)
    m.recupera(e)
    p.da((c + 1) % 8)
    graba(m, "final", lambda: p.espera(lambda q: q.linea() in range(30000, 30020)))


def ritmo():
    """Lo que dura cada nota al ensenar la secuencia, segun los pasos: la cuenta de las lineas 22070 a 22100."""
    t, l, r = 50, 8, []
    for n in range(1, 101):
        r.append(round(60 / t * 4 / l, 3))
        w = t + 5
        if w > 255:
            w, l = t // 2, l * 2
            if l > 64:
                l, w = 64, 255
        t = w
    MED["ritmo"] = {n: r[n - 1] for n in (1, 5, 10, 20, 40, 60, 80, 100)}
    print(MED["ritmo"])


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["manos", "presentacion", "tableros", "partidas", "sonidos", "ritmo"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
