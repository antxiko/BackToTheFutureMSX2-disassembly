#!/usr/bin/env python3
"""Un punado de partidas que pasan por todo: cada opcion de cada menu y cada si o no, con cada texto distinto que pueden dar.

Se buscan en tools/modelo.py: desde donde se este, por el camino mas corto a algo que aun no se haya visto. Las escribe en tools/recorridos.json,
y tests/test_juego.py las juega en el ordenador emulado y compara el diario entero con el del modelo.
"""
import collections
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import arbol as A  # noqa: E402
import modelo as M  # noqa: E402


def pasos_de(g):
    """[(clave de lo que se ve, nombre, juego despues)] de cada respuesta posible."""
    r = []
    q = M.PROG[g.p].num[g.pila[-1][0]]
    for k in (True, False) if g.pide[0] == "sino" else range(len(g.pide[1])):
        n = ("si" if k else "no") if g.pide[0] == "sino" else g.pide[1][k]
        if n == "SAVE" or n == "" or g.v.get("CL") and k not in A.MIRA and any(not g.mot[j] for j in range(k) if j not in A.MIRA):
            continue
        h = g.copia()
        h.diario = []
        h.decide(k)
        h.anda()
        r.append(((g.p, q, g.v.get("SC", 0), n, tuple(d[3] for d in h.diario if d[0] in ("texto", "dibujo", "negativo"))), n, h))
    return r


def busca(g, vistas, tope):
    """El camino mas corto desde g a una respuesta que no este en vistas."""
    cola, ya = collections.deque([(g, [])]), {A.clave(g)}
    while cola:
        g, c = cola.popleft()
        for v, n, h in pasos_de(g):
            if v not in vistas:
                return c + [(v, n)], h
            if A.acabada(h):
                continue
            k = A.clave(h)
            if k not in ya and len(ya) < tope:
                ya.add(k)
                cola.append((h, c + [(v, n)]))
    return None, None


def recorridos(tope=4000):
    """Cada partida empieza por el camino mas corto a la respuesta sin ver que mas lejos queda, y sigue por las que tenga cerca."""
    quedan, vistas, partidas = A.recorre()["respuestas"], set(), []
    while True:
        faltan = [v for v in quedan if v not in vistas]
        if not faltan:
            return partidas, vistas
        pasos = list(quedan[max(faltan, key=lambda v: (len(quedan[v]), v[:4]))])
        g = M.Juego()
        g.anda()
        for d in pasos:
            v, _, g = next(x for x in pasos_de(g) if x[1] == d)
            vistas.add(v)
        while not A.acabada(g):
            c, h = busca(g, vistas, tope)
            if not c:
                break
            vistas |= {v for v, _ in c}
            pasos += [n for _, n in c]
            g = h
        partidas.append(pasos)
        print("  partida %d: %d decisiones, %d vistas de %d" % (len(partidas), len(pasos), len(vistas), len(quedan)), flush=True)


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    p, v = recorridos()
    with open(os.path.join(AQUI, "recorridos.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(p, f, ensure_ascii=False, indent=0)
    print("%d partidas, %d decisiones, %d respuestas distintas" % (len(p), sum(map(len, p)), len(v)))
