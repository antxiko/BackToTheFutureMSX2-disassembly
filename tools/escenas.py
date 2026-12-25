#!/usr/bin/env python3
"""Los GIF: trozos de partida, jugados con las teclas. Cada imagen la dibuja tools/lienzo.py desde los discos; el juego ejecutado en
tools/maquina.py da el momento en que pinta cada letra y cada columna, y al final de cada texto se comprueba que las dos pantallas son iguales.
Lo unico que no es del juego es el rato que se deja cada texto para leerlo.

    escenas.py CARPETA [nombre ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lienzo as L  # noqa: E402
import maquina as M  # noqa: E402
import modelo  # noqa: E402
import vdp  # noqa: E402
from partida import PARTIDAS, Partida  # noqa: E402

HZ = 3579545.0
B = PARTIDAS["buena"]["pasos"]


# nombre: (pasos, desde que decision se graba, hasta cual, cuantas esperas). La decision 0 es el Yes / No del titulo; None, hasta donde lleguen los pasos
ESCENAS = {
    "titulo": (["no", "みる", "テレビ"], -1, 0),
    "primera_orden": (["no", "みる", "テレビ"], 0, 3),
    "equipaje": (B[:14], 7, 13),
    "experimento": (B[:14], 13, None, 12),
    "granero": (B[:20], 17, 20),
    "atropello": (B[:27], 24, None, 8),
    "convencer_a_doc": (B[:30], 28, 30),
    "cambio_de_disco": (B[:33], 30, 31),
    "el_folleto": (B[:35], 31, 35),
    "darth_vader": (B[:44], 39, 43),
    "persecucion": (B[:47], 45, None, 6),
    "baile": (B[:53], 50, None, 9),
    "rayo": (B[:56], 53, 56),
    "final_1": (B, len(B) - 1, None),
    "final_2": (PARTIDAS["final_2"]["pasos"], len(PARTIDAS["final_2"]["pasos"]) - 1, None),
    "final_3": (PARTIDAS["final_3"]["pasos"], len(PARTIDAS["final_3"]["pasos"]) - 1, None),
    "final_4": (PARTIDAS["final_4"]["pasos"], len(PARTIDAS["final_4"]["pasos"]) - 1, None),
    "final_5": (PARTIDAS["villa_torre"]["pasos"], len(PARTIDAS["villa_torre"]["pasos"]) - 1, None),
}


def lectura(t):
    return 40 + 2 * len(t)


class Grabada(Partida):
    """Una partida que apunta cuando llega a cada espera, cuando se pulsa cada tecla y lo que se pinta entre medias."""

    def __init__(self, pasos):
        super().__init__(pasos, m=M.Maquina(), ritmo=14, lectura=lectura)
        self.sucesos = []                                              # ("marca", t, que) | ("espera", t, cuantas decisiones van, vram) | ("tecla", t, donde queda la barra)
        self.al_esperar = lambda g, q: self.llega()
        toca = self.m.toca

        def apunta(*t):
            toca(*t)
            self.sucesos.append(("tecla", self.m.reloj, t[0]))
        self.m.toca = apunta

    def llega(self):
        self.sucesos += [("marca",) + x for x in self.m.marcas()]
        self.sucesos.append(("espera", self.m.reloj, self.i, bytes(self.m.vram[:256 * 212])))


def imagenes(nombre):
    """[(segundos, puntos)] del trozo, y cuantas pantallas se han comparado."""
    pasos, a, z, tope = (ESCENAS[nombre] + (None,))[:4]
    g = Grabada(pasos)
    g.juega()
    suc, k = g.sucesos, 0
    suc = suc[next(i for i, x in enumerate(suc) if x[2] == "columna"):]    # lo de antes es el arranque de la BIOS
    fotos, cotejos = [], 0
    dentro = lambda n: a < n and (z is None or n <= z)                 # noqa: E731
    va = [0, 0]                                                        # decisiones tomadas, y esperas grabadas

    def pon(t, l):
        if dentro(va[0]):
            fotos.append((t / HZ, l.p.copy()))

    def paso(que, l):
        nonlocal k
        while suc[k][0] == "tecla":
            k += 1
        assert suc[k][0] == "marca" and suc[k][2] == que, (nombre, k, suc[k][:3], que)
        pon(suc[k][1], l)
        k += 1

    def espera(l, menu=None):
        """La pantalla en una espera; si es un menu, las posiciones de la barra."""
        nonlocal k, cotejos
        while suc[k][0] == "tecla":
            k += 1
        assert suc[k][0] == "espera", (nombre, k, suc[k][:3])
        assert suc[k][3] == l.en_vram(), "%s: la pantalla de la espera %d no es la nuestra" % (nombre, k)
        cotejos += 1
        pon(suc[k][1], l)
        if dentro(va[0]):
            va[1] += 1
            if va[1] == tope:
                raise StopIteration
        k += 1
        if menu:
            quita, donde, n = menu
            while k < len(suc) and suc[k][0] == "tecla" and suc[k][2] in ("abajo", "arriba"):
                quita(donde)
                donde = (donde + (1 if suc[k][2] == "abajo" else -1)) % n
                quita(donde)
                pon(suc[k][1], l)
                k += 1
            quita(donde)

    lz = L.Lienzo()
    lz.paso = paso
    if a < 0:
        va[0] = 0
    lz.titulo()
    espera(lz)
    lz.continuar()
    lz.raya_sino(0, "AUTOEXEC.BAS")
    espera(lz, (lambda j: lz.raya_sino(j, "AUTOEXEC.BAS"), 0, 2))
    va[0] = 1
    j = modelo.Juego(lienzo=lz)

    def para(j):
        if j.pide is None:
            espera(lz)
        elif j.pide[0] == "sino":
            espera(lz, (lambda i: lz.raya_sino(i, j.p), j.v.get("S1", 0), 2))
        else:
            espera(lz, (lambda i: lz.raya(i, j.p), 0, len(j.pide[1])))
    j.al_parar = para
    try:
        for d in pasos[1:]:
            j.anda()
            x = {"si": True, "no": False}[d] if j.pide[0] == "sino" else j.pide[1].index(d)
            if j.pide[0] != "sino":
                lz.raya(0, j.p)                                        # decide() la vuelve a quitar
            j.decide(x)
            va[0] += 1
            if z is not None and va[0] > z:
                return fotos, cotejos
        j.anda()
    except StopIteration:
        pass
    return fotos, cotejos


def graba(nombre, ruta, cola=2.5, paso=0.1):
    """Junta lo que cae en la misma decima de segundo."""
    v, cotejos = imagenes(nombre)
    o = []
    for t, p in v:
        if o and t - o[-1][0] < paso:
            o[-1] = (o[-1][0], p)
        else:
            o.append((t, p))
    g = vdp.Gif(1000.0)
    for (t, p), (t2, _) in zip(o, o[1:] + [(o[-1][0] + cola, None)]):
        g.pon(L.imagen(p), t2 - t)
    g.guarda(ruta)
    print("%-24s %4d imagenes, %5.1f s, %5d KB; %d pantallas cotejadas" % (os.path.basename(ruta), len(g), sum(g.durs) / 1000, os.path.getsize(ruta) // 1024, cotejos), flush=True)


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        graba(n, os.path.join(c, n + ".gif"))


if __name__ == "__main__":
    main()
