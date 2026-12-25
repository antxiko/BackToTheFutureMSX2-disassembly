#!/usr/bin/env python3
"""Saca CPU.OBJ de su disco, y vuelve a montar los dos discos con lo reensamblado.

    monta.py extrae          work/partes/cpu.bin (sin su cabecera) y los cuatro programas
    monta.py monta CARPETA   mete en los discos los .bin de esa carpeta y comprueba que salen byte a byte
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

PARTES = [("cpu", 1, "CPU.OBJ", 7), ("autoexec", 1, "AUTOEXEC.BAS", 0), ("no1", 1, "NO1", 0), ("no2", 1, "NO2", 0), ("no3", 2, "NO3", 0)]


def extrae():
    c = os.path.join(RAIZ, "work", "partes")
    os.makedirs(c, exist_ok=True)
    for n, d, f, q in PARTES:
        with open(os.path.join(c, n + ".bin"), "wb") as g:
            g.write(D.lee(f, d)[q:])


def monta(c):
    mal = 0
    for k, nombre in D.DISCOS.items():
        with open(os.path.join(RAIZ, nombre), "rb") as g:
            todo = g.read()
        d = D.Disco(os.path.join(RAIZ, nombre))
        cara = bytearray(d.b)
        for n, q, f, salta in PARTES:
            if q != k:
                continue
            _, largo, cad, _ = next(x for x in d.fichas if x[0] == f)
            with open(os.path.join(c, n + ".bin"), "rb") as g:
                b = g.read()
            assert len(b) == largo - salta, (n, len(b), largo)
            p = D.DATOS + (cad[0] - 2) * D.TROZO + salta               # los ficheros van seguidos: lo comprueba disco.py
            cara[p:p + len(b)] = bytes(len(b))
            cara[p:p + len(b)] = b
        w = 9 * 512
        o = b"".join(bytes(cara[i:i + w]) + d.cara2[i:i + w] for i in range(0, len(cara), w))
        print("  %s: %d bytes, %s" % (nombre, len(o), "igual que el original" if o == todo else "DISTINTO"))
        mal += o != todo
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(monta(sys.argv[2]) if sys.argv[1] == "monta" else extrae())
