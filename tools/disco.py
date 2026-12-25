#!/usr/bin/env python3
"""Los dos discos: su sistema de ficheros (FAT12 del MSX-DOS 1) y lo que hay fuera de el.

Los .dsk miden 737280 bytes, como un disco de dos caras, pero el juego es de UNA (medio 0xF8, 720 sectores): en el volcado, a cada
pista de la cara 1 (nueve sectores) le siguen los nueve de la cara 2, que no lleva sistema de ficheros. Aqui se juntan los de la cara 1.

    disco.py saca      saca cada fichero a work/disco1 y work/disco2, y los sectores sin dueno a work/restos1 y work/restos2
    disco.py lista     el directorio de los dos, con sectores y fechas, y los restos
"""
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DISCOS = {1: "bttf_1.dsk", 2: "bttf_2.dsk"}
TROZO = 1024                                                           # bytes por cluster: dos sectores
FAT = 0x200                                                            # la primera copia, en el sector 1
RAIZ_DIR = 0xA00                                                       # 112 entradas de 32 bytes
DATOS = 0x1800                                                         # el cluster 2


def caras(b):
    """El volcado, separado en la cara 1 y la cara 2 (vacia si ya viene de una sola cara)."""
    if len(b) == 368640:
        return b, b""
    p = 9 * 512
    return (b"".join(b[i:i + p] for i in range(0, len(b), 2 * p)), b"".join(b[i + p:i + 2 * p] for i in range(0, len(b), 2 * p)))


class Disco:
    def __init__(self, camino):
        if isinstance(camino, bytes):
            todo = camino
        else:
            with open(camino, "rb") as f:
                todo = f.read()
        self.b, self.cara2 = caras(todo)
        bps, spc, res, nf, nd, ns, med, spf = struct.unpack_from("<HBHBHHBH", self.b, 11)
        assert (bps, spc, res, nf, nd, spf) == (512, 2, 1, 2, 112, 2)
        self.clusters = (len(self.b) - DATOS) // TROZO
        self.fichas = []
        for i in range(nd):
            e = self.b[RAIZ_DIR + 32 * i:RAIZ_DIR + 32 * i + 32]
            if e[0] == 0:
                break
            if e[0] == 0xE5 or e[0] == 0x40:                           # borrado, o el relleno del que graba
                continue
            nombre = e[:8].decode("ascii").strip() + ("." + e[8:11].decode("ascii").strip() if e[8:11].strip() else "")
            hora, dia, primero, largo = struct.unpack_from("<HHHI", e, 22)
            fecha = "%04d-%02d-%02d %02d:%02d" % (1980 + (dia >> 9), dia >> 5 & 15, dia & 31, hora >> 11, hora >> 5 & 63) if dia else ""
            cadena = [primero]
            while self.sigue(cadena[-1]) < 0xFF0:
                cadena.append(self.sigue(cadena[-1]))
            self.fichas.append((nombre, largo, cadena, fecha))

    def sigue(self, c):
        p = FAT + c * 3 // 2
        v = self.b[p] | self.b[p + 1] << 8
        return v >> 4 if c & 1 else v & 0xFFF

    def trozo(self, c):
        p = DATOS + (c - 2) * TROZO
        return self.b[p:p + TROZO]

    def lee(self, nombre):
        for n, largo, cadena, _ in self.fichas:
            if n == nombre:
                return b"".join(self.trozo(c) for c in cadena)[:largo]
        raise KeyError(nombre)

    def libres(self):
        """Los clusters que no son de ningun fichero, con lo que tienen."""
        usados = {c for _, _, cad, _ in self.fichas for c in cad}
        return [(c, self.trozo(c)) for c in range(2, self.clusters + 2) if c not in usados]

    def colas(self):
        """Lo que queda en el ultimo cluster de cada fichero, detras de su final."""
        return [(n, b"".join(self.trozo(c) for c in cad)[largo:]) for n, largo, cad, _ in self.fichas]


def abre(n):
    return Disco(os.path.join(RAIZ, DISCOS[n]))


def lee(nombre, disco=None):
    for n in ([disco] if disco else [1, 2]):
        try:
            return abre(n).lee(nombre)
        except KeyError:
            pass
    raise KeyError(nombre)


def vacio(b):
    return len(set(b)) == 1


def main():
    for n in DISCOS:
        d = abre(n)
        print("disco %d: %d ficheros" % (n, len(d.fichas)))
        for nombre, largo, cad, fecha in d.fichas:
            print("  %-13s %6d bytes  0x%05X  %s" % (nombre, largo, DATOS + (cad[0] - 2) * TROZO, fecha))
            assert cad == list(range(cad[0], cad[0] + len(cad))), nombre
        llenos = [c for c, b in d.libres() if not vacio(b)]
        print("  restos: %d clusters con algo de %d sin dueno" % (len(llenos), len(d.libres())))
        if sys.argv[1:] == ["saca"]:
            for carpeta in ("disco%d" % n, "restos%d" % n):
                os.makedirs(os.path.join(RAIZ, "work", carpeta), exist_ok=True)
            for nombre, _, _, _ in d.fichas:
                with open(os.path.join(RAIZ, "work", "disco%d" % n, nombre), "wb") as f:
                    f.write(d.lee(nombre))
            for c, b in d.libres():
                if not vacio(b):
                    with open(os.path.join(RAIZ, "work", "restos%d" % n, "%03d.bin" % c), "wb") as f:
                        f.write(b)


if __name__ == "__main__":
    main()
