#!/usr/bin/env python3
"""Las imagenes fijas: todos los dibujos de los discos y una pantalla de cada escena, sacadas de los datos (tools/formatos.py y tools/lienzo.py).

    imagenes.py CARPETA
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import lienzo as L  # noqa: E402
import modelo  # noqa: E402
from partida import PARTIDAS  # noqa: E402

BUENO = "PIC34 tal como esta en el otro volcado, [f].dsk"


def ampliada(im, k=2):
    """Los puntos de SCREEN 7 son el doble de altos que de anchos."""
    return im.resize((im.width * k, im.height * k * 2), 0)


def dibujos():
    """{fichero: imagen}: uno por cada PIC distinto."""
    r = {}
    for d, n in F.dibujos():
        if d == 2 and n in (8, 10):                                    # los mismos dibujos que en el disco 1
            continue
        r["pic_%02d" % n] = ampliada(F.imagen(n, d))
    return r


def hoja(columnas=6):
    """Todos juntos, a tamanio natural."""
    from PIL import Image
    ns = [(d, n) for d, n in F.dibujos() if n and not (d == 2 and n in (8, 10))]
    an, al = 377 + 7, 222 + 6
    im = Image.new("RGB", (columnas * an - 7, -(-len(ns) // columnas) * al - 6))
    for i, (d, n) in enumerate(ns):
        q = F.imagen(n, d)
        im.paste(q.resize((q.width, q.height * 2), 0).convert("RGB"), (i % columnas * an, i // columnas * al))
    return im


def escenas():
    """{nombre: pantalla}: la primera espera de cada escena en la partida buena, y en las otras las que esa no pisa."""
    r = {}
    for n, x in PARTIDAS.items():
        z = L.Lienzo()
        z.titulo()
        r.setdefault("pantalla_titulo", L.imagen(z.p))
        z.continuar()
        z.raya_sino(0, "AUTOEXEC.BAS")
        r.setdefault("pantalla_continuar", L.imagen(z.p))
        j = modelo.Juego(lienzo=z)
        vistos = {}

        def para(j):
            c = "escena_%02d%s" % (j.v.get("SC", 0), "_menu" if j.pide and j.pide[0] == "menu" else "")
            r.setdefault(c, L.imagen(j.z.p))
            vistos["fin"] = j.z.p.copy()
        j.al_parar = para
        j.juega(x["pasos"][1:])
    return r


def negativo():
    """El final 5: la pantalla en negativo (LINE con XOR 7)."""
    z = L.Lienzo()
    z.titulo()
    z.continuar()
    j = modelo.Juego(lienzo=z)
    fuera = []

    def para(j):
        if any(d[0] == "negativo" for d in j.diario) and not fuera:
            fuera.append(L.imagen(j.z.p))
    j.al_parar = para
    j.juega(PARTIDAS["villa_torre"]["pasos"][1:])
    return fuera[0]


def reparado(camino):
    """El PIC34 de otro volcado, para ensenar lo que falta en el nuestro: un sector."""
    b = D.Disco(camino).lee("PIC34")
    an, al, f, _, _ = F.pic(34, crudo=b)
    from PIL import Image
    im = Image.frombytes("P", (an, al), f)
    im.putpalette([c * 255 // 7 for t in F.PALETA for c in t] + [0] * 744)
    return ampliada(im)


OTRO = "FERPECT/FERPECT MSX2/MSX MSX2 - Games [HACK & TRAINER]/Back To The Future - Pony Canyon (1986)(Pony Canyon)(JP)[f].dsk"


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    r = dibujos()
    r.update(escenas())
    r["final_5_negativo"] = negativo()
    r["todos_los_dibujos"] = hoja()
    r["todos_los_dibujos_peq"] = r["todos_los_dibujos"].resize([v // 2 for v in r["todos_los_dibujos"].size], 4)     # 4: BOX
    o = os.path.join(os.path.expanduser("~/Documents"), OTRO)
    if os.path.exists(o):
        r["pic_34_bueno"] = reparado(o)
    for n, im in r.items():
        im.save(os.path.join(c, n + ".png"), optimize=True)
    print("%d imagenes en %s" % (len(r), c))


if __name__ == "__main__":
    main()
