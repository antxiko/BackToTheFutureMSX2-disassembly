#!/usr/bin/env python3
"""Juega una partida a la vez en el MSX2 emulado (con las teclas) y en tools/modelo.py con tools/lienzo.py, y compara las dos pantallas enteras,
punto por punto, cada vez que el juego espera una tecla. Tambien los diarios: textos, dibujos y respuestas.

    coteja.py [cuantas]       las de tools/recorridos.json
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import lienzo as L  # noqa: E402
import maquina as M  # noqa: E402
import modelo  # noqa: E402
from partida import Partida  # noqa: E402

with open(os.path.join(AQUI, "recorridos.json"), encoding="utf-8") as _f:
    RECORRIDOS = json.load(_f)


def nuestra(pasos):
    """[(pantalla en bytes de VRAM)] de cada espera, y el diario. pasos sin el "no" del principio."""
    z, fotos = L.Lienzo(), []
    z.titulo()
    fotos.append(z.en_vram())
    z.continuar()
    z.raya_sino(0, "AUTOEXEC.BAS")
    fotos.append(z.en_vram())
    z.raya_sino(0, "AUTOEXEC.BAS")
    g = modelo.Juego(lienzo=z)
    g.al_parar = lambda g: fotos.append(g.z.en_vram())
    g.juega(pasos)
    return fotos, g.diario


def filtra(d):
    return [x for x in d if x[0] in ("texto", "dibujo", "elige") and x[1] != "AUTOEXEC.BAS"]


def coteja(pasos, m=None, desde=None):
    """(esperas, las que no son iguales [(cual, puntos distintos)], diario igual, Partida)"""
    fotos, diario = nuestra(pasos)
    vram = []
    g = Partida(["no"] + list(pasos), m=m)
    g.al_esperar = lambda g, q: vram.append(bytes(g.m.vram[:256 * 212]))
    g.juega()
    mal = [(i, sum((p ^ q) != 0 for p, q in zip(a, b))) for i, (a, b) in enumerate(zip(fotos, vram)) if a != b]
    if len(fotos) != len(vram):
        mal.append(("esperas", len(fotos), len(vram)))
    return len(vram), mal, filtra(diario) == filtra(g.diario), g, fotos, vram


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    tot = 0
    m = M.Maquina()
    cero = m.guarda()
    for i, p in enumerate(RECORRIDOS[:int(sys.argv[1]) if sys.argv[1:] else None]):
        m.repon(cero)
        n, mal, d, _, _, _ = coteja(p, m)
        tot += n
        print("partida %d: %d esperas, %d pantallas distintas, diario %s" % (i, n, len(mal), "igual" if d else "DISTINTO"), mal[:4], flush=True)
    print("%d pantallas comparadas" % tot)


if __name__ == "__main__":
    main()
