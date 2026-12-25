#!/usr/bin/env python3
"""Todos los textos del juego, como salen en la pantalla.

En los discos estan en katakana de media anchura. La rutina 2000 de NO1, NO2 y NO3 los pinta letra a letra: fuera de un par de rayas
bajas (_..._) pasa el katakana a hiragana; dentro lo deja; y seis letras hiragana son abreviaturas (め anio, も mes, や dia, ゆ hora,
よ minuto, ら segundo). Aqui se hace lo mismo y se junta el dakuten con su letra, que en la pantalla ocupa una casilla aparte.

    textos.py                 los imprime todos: programa, linea, texto
    textos.py comprueba       que cada uno tiene su traduccion en tools/traducciones.tsv y que ninguna sobra
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402

ABREVIA = {"め": "ねん", "も": "か゛つ", "や": "にち", "ゆ": "し゛", "ら": "ひ゛ょう"}
A_HIRAGANA = {}
for _b in range(0xA6, 0xC0):                                           # ヲ a ソ: 32 menos
    A_HIRAGANA[B.A_LETRA[_b]] = B.A_LETRA.get(_b - 0x20, " ")                # la raya de alargar (0xB0) da en el 0x90, que no es nada
for _b in range(0xC0, 0xDE):                                           # タ a ン: 32 mas
    A_HIRAGANA[B.A_LETRA[_b]] = B.A_LETRA[_b + 0x20]


def letras(t, programa="NO1"):
    """Las letras que pinta la rutina 2000, una por casilla."""
    fuera, o = True, ""
    for c in t:
        if c == "_":
            fuera = not fuera
        elif fuera and c in A_HIRAGANA:
            o += A_HIRAGANA[c]
        elif c == "よ":
            o += "ふん" if programa == "NO1" else "ふ゜ん"
        else:
            o += ABREVIA.get(c, c)
    return o


def renglones(t, programa="NO1"):
    """Como quedan en la pantalla: 40 letras por renglon."""
    o = letras(t, programa)
    return [o[i:i + 40] for i in range(0, len(o), 40)]


def muestra(t, programa="NO1"):
    return B.junta(letras(t, programa))


def crudos():
    """[(programa, linea, texto tal como esta en el disco)], en orden: lo que va entre comillas y los DATA de los menus."""
    r = []
    for p in B.PROGRAMAS:
        for _, n, b in B.lineas(B.leido(p))[0]:
            t = B.texto(b)
            if t.startswith("'"):
                continue
            for i, _, o in B.ordenes(b):
                if o.startswith("DATA"):
                    r += [(p, n, x.strip()) for x in o[4:].rstrip(":").split(",") if not re.fullmatch(r"\s*\d+\s*", x)]
                    continue
                for q in re.findall(r'(PRINT #1,|MS\$=(?:SPACE\$\(\d+\)\+)?|\+|A\$\(0\)=)"([^"]*)"?', o):
                    if q[1].strip():
                        r.append((p, n, q[1]))
    return r


def textos():
    """[(programa, linea, como se ve)]. AUTOEXEC no tiene la rutina: escribe tal cual."""
    return [(p, n, B.junta(t).strip() if p == "AUTOEXEC.BAS" else muestra(t, p).strip()) for p, n, t in crudos()]


def traducciones():
    """{texto como se ve: (castellano, ingles)}"""
    r = {}
    with open(os.path.join(AQUI, "traducciones.tsv"), encoding="utf-8") as f:
        for x in f.read().split("\n"):
            if x:
                j, es, en = x.split("\t")
                assert j not in r, j
                r[j] = (es, en)
    return r


def comprueba():
    ts, tr = textos(), traducciones()
    faltan = [x for x in ts if x[2] not in tr]
    sobran = set(tr) - {x[2] for x in ts}
    for x in faltan:
        print("  SIN TRADUCIR: %s %d %s" % x)
    for x in sobran:
        print("  SOBRA: %s" % x)
    print("  %d textos en los cuatro programas, %d distintos, %d traducidos" % (len(ts), len({x[2] for x in ts}), len(tr)))
    return 1 if faltan or sobran else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:] == ["comprueba"]:
        sys.exit(comprueba())
    for x in textos():
        print("%s\t%d\t%s" % x)
