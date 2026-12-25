#!/usr/bin/env python3
"""El arbol entero: todas las situaciones a las que se puede llegar jugando, desde el principio, con tools/modelo.py.

Dos partidas estan en la misma situacion si van por la misma pregunta con las mismas variables (de las cosas del equipaje solo cuentan las siete
que el programa mira alguna vez; las otras cinco son intercambiables, y se cogen siempre por orden). Se recorren en anchura, asi que la primera vez que se llega a un final es por el camino mas corto.

    arbol.py            cuantas situaciones hay, los finales, el camino mas corto a cada uno y las lineas a las que no se llega
"""
import collections
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import modelo as M  # noqa: E402

QUITA = {"L", "M", "S1", "I", "C", "PN", "K", "J", "SS", "S", "CL"}
MIRA = (0, 1, 3, 5, 6, 10, 11)                                         # las cosas del equipaje que mira algun IF
FINES = ("あなたの ぼうけんは", "おめでとう!")


def acabada(g):
    """Si la pregunta es la de volver a empezar: el texto de antes, que dice que final es."""
    if g.pide and g.pide[0] == "sino":
        t = [d for d in g.diario if d[0] == "texto" and d[3] != M.T.muestra(M.BARRA)]
        if t[-1][3].startswith(FINES):
            return t[-1] if t[-1][3].startswith(FINES[1]) else t[-2]
    return None


def clave(g):
    v = tuple(sorted((a, b) for a, b in g.v.items() if a not in QUITA and b))
    return g.p, g.i, g.c, g.pide, tuple(g.pila[-3:]), v, tuple(g.mot[k] for k in MIRA) if g.p != "NO1" or not g.v.get("CL") else tuple(g.mot)


BUENO = FINES[1]


def recorre():
    """Las recorre todas. Devuelve un diccionario con las situaciones, las respuestas distintas, los finales y desde donde se puede ganar aun."""
    g = M.Juego()
    g.anda()
    lineas = {p: set(x) for p, x in g.pasa.items()}
    num, cola = {clave(g): 0}, collections.deque([(g, ())])
    finales, respuestas, padres, manda = {}, {}, collections.defaultdict(list), []
    while cola:
        g, pasos = cola.popleft()
        yo = num[clave(g)]
        q = M.PROG[g.p].num[g.pila[-1][0]]                             # la linea que ha preguntado
        for k in (True, False) if g.pide[0] == "sino" else range(len(g.pide[1])):
            n = ("si" if k else "no") if g.pide[0] == "sino" else g.pide[1][k]
            if n == "SAVE" or n == "" or g.v.get("CL") and k not in MIRA and any(not g.mot[j] for j in range(k) if j not in MIRA):
                continue
            h = g.copia()
            h.diario, h.pasa = [], lineas
            h.decide(k)
            h.anda()
            f = acabada(h)
            que = (g.p, q, g.v.get("SC", 0), n)
            respuestas.setdefault(que + (tuple(d[3] for d in h.diario if d[0] in ("texto", "dibujo", "negativo")),), pasos + (n,))      # con el camino mas corto
            if f:
                finales.setdefault((f[1], f[2], f[3]), []).append(pasos + (n,))
                fin = "bueno" if f[3].startswith(BUENO) else "malo"
                padres[fin].append(yo)
                manda.append((yo, fin, que))
                continue
            c = clave(h)
            if c not in num:
                num[c] = len(num)
                cola.append((h, pasos + (n,)))
            padres[num[c]].append(yo)
            manda.append((yo, num[c], que))
    gana, pila = {"bueno"}, ["bueno"]
    while pila:
        for x in padres[pila.pop()]:
            if x not in gana:
                gana.add(x)
                pila.append(x)
    pierde = collections.Counter(q for a, b, q in manda if a in gana and b not in gana)
    igual = collections.Counter(q for a, b, q in manda if a in gana and b in gana)
    return {"situaciones": len(num), "respuestas": respuestas, "finales": finales, "lineas": lineas, "ganables": len(gana) - 1,
            "pierde": {q: (n, igual[q]) for q, n in pierde.items()}, "pasos": len(manda)}


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    r = recorre()
    print("situaciones distintas: %d; pasos de una a otra: %d; respuestas distintas: %d; situaciones desde las que aun se gana: %d" % (
        r["situaciones"], r["pasos"], len(r["respuestas"]), r["ganables"]))
    for k, c in sorted(r["finales"].items()):
        print("\n%s escena %d: %s\n   desde %d situaciones; la partida mas corta, %d decisiones: %s" % (k[0], k[1], k[2][:70], len(c), len(c[0]), " > ".join(c[0])))
    print("\nDecisiones que quitan el final bueno (cuantas veces lo quitan, y cuantas no):")
    for q, n in sorted(r["pierde"].items()):
        print("   %s linea %d, escena %d: %s  %s" % (*q, n))
    for p, l in r["lineas"].items():
        print("\n%s, lineas de la aventura a las que no se llega: %s" % (p, [n for n, t in zip(M.PROG[p].num, M.PROG[p].txt) if n not in l and t and 10000 <= n < 45000]))
    with open(os.path.join(AQUI, "recorridos.json"), encoding="utf-8") as f:
        vistas = set()
        for x in json.load(f):
            g = M.Juego()
            for d in x:
                g.anda()
                q = (g.p, M.PROG[g.p].num[g.pila[-1][0]], g.v.get("SC", 0), d)
                g.diario = []
                g.decide({"si": True, "no": False}[d] if g.pide[0] == "sino" else g.pide[1].index(d))
                h = g.copia()
                h.anda()
                vistas.add(q + (tuple(d[3] for d in h.diario if d[0] in ("texto", "dibujo", "negativo")),))
                g.diario = []
    v = {(x[0], x[1], x[2], x[3], tuple(y for y in x[4])) for x in vistas}
    falta = set(r["respuestas"]) - v
    print("\nrespuestas que no estan en recorridos.json: %d de %d" % (len(falta), len(r["respuestas"])), sorted(x[:4] for x in falta)[:20])
    with open(os.path.join(os.path.dirname(AQUI), "work", "arbol.json"), "w", encoding="utf-8") as g:
        json.dump({"situaciones": r["situaciones"], "pasos": r["pasos"], "respuestas": len(r["respuestas"]), "ganables": r["ganables"], "faltan": len(falta),
                   "finales": [[list(k), c[0], len(c)] for k, c in r["finales"].items()], "pierde": [[list(k), v] for k, v in r["pierde"].items()]}, g, ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
