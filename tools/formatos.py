#!/usr/bin/env python3
"""Los dibujos (PICn): como estan guardados y como se pintan. Lo mismo que hace la rutina 0xDB00 de CPU.OBJ.

    0-6     FE 00 90 fin 00 90   la cabecera de BSAVE: el dibujo se hizo en 0x9000. El juego se la salta
    7-8     ancho                el byte alto delante
    9-10    alto                 igual; la rutina solo mira el bajo
    11...   los puntos, por COLUMNAS de arriba abajo y de izquierda a derecha, de dos en dos:
            bits 7-5 el color del primero, bits 4-2 el del segundo, bits 1-0 cuantas veces se repite la pareja (1 a 3);
            con 0, las veces van en el byte siguiente (y ahi 0 son 256)
Los colores van de 0 a 7: los ocho primeros de la paleta, que pone el BASIC.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco  # noqa: E402

PALETA = [(0, 0, 0), (0, 0, 7), (7, 0, 0), (7, 0, 7), (0, 7, 0), (0, 7, 7), (7, 7, 0), (7, 7, 7)]        # R, G, B: lineas 143 a 147 de AUTOEXEC


def nombres(d):
    return [n for n, _, _, _ in disco.abre(d).fichas if n.startswith("PIC")]


def dibujos():
    """[(disco, numero)] de los 62 ficheros PIC, en orden."""
    return sorted((d, int(n[3:])) for d in (1, 2) for n in nombres(d))


def pic(n, d=None, crudo=None):
    """(ancho, alto, puntos por filas, bytes usados)"""
    b = crudo or disco.lee("PIC%d" % n, d)
    assert b[:3] == b"\xfe\x00\x90" and b[5:7] == b"\x00\x90"
    an, al = b[7] << 8 | b[8], b[10]
    assert b[9] == 0
    v, p, tot = bytearray(), 11, an * al
    while len(v) < tot:
        c = b[p]
        p += 1
        k = c & 3
        if not k:
            k = b[p] or 256
            p += 1
        v += bytes((c >> 5, c >> 2 & 7)) * k
    sobra = len(v) - tot
    filas = bytearray(tot)
    for x in range(an):
        filas[x::an] = v[x * al:x * al + al]
    return an, al, bytes(filas), p, sobra


def imagen(n, d=None):
    from PIL import Image
    an, al, f, _, _ = pic(n, d)
    im = Image.frombytes("P", (an, al), f)
    im.putpalette([c * 255 // 7 for t in PALETA for c in t] + [0] * 744)
    return im
