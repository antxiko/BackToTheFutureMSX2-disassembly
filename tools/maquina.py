#!/usr/bin/env python3
"""El juego, ejecutado entero en tools/maquina.c: se enciende el MSX2, la BIOS arranca del disco y el BASIC hace lo demas.

Hacen falta tres ROM de un MSX2 japones (BIOS con BASIC, SUB-ROM y disco), que no se distribuyen: las rutas, en MSX2_ROMS
(separadas por ;) o las de abajo.

    m = Maquina(); m.espera()              hasta que el programa se quede esperando una tecla; dice que espera
    m.elige("ミル"); m.sigue(); m.contesta(si=True)    las tres cosas que se pueden hacer: una orden, la barra, si o no
    m.foto().save("x.png")                 lo que se ve, 512 x 212
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
with open(FUENTE, "rb") as _f:                                         # una por version: puede haber otra en marcha
    DLL = os.path.join(RAIZ, "work", "maquina_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
ROMS = ["hb-f900_basic-bios2.rom", "hb-f900_msx2sub.rom", "hb-f900_disk.rom"]
TECLAS = {"espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7), "stop": (7, 4), "ctrl": (6, 1), "shift": (6, 0),
          "return": (7, 7), "esc": (7, 2)}
PROGRAMAS = ["AUTOEXEC.BAS", "NO1", "NO2", "NO3"]
CUADRO = 228 * 262                                                     # ciclos del Z80
MENU, SINO, BARRA, TECLA = "menu", "si o no", "la barra", "una tecla"
QUE = {("AUTOEXEC.BAS", 300): SINO, ("AUTOEXEC.BAS", 440): TECLA}
for _p in PROGRAMAS[1:]:
    QUE.update({(_p, 130): MENU, (_p, 570): SINO, (_p, 4020): BARRA})


def roms():
    v = os.environ.get("MSX2_ROMS")
    if v:
        return v.split(";")
    for c in (os.path.expanduser("~/Documents"), os.path.join(RAIZ, "..", "..", "..")):
        d = os.path.join(c, "openMSX", "share", "systemroms")
        if os.path.exists(os.path.join(d, ROMS[0])):
            return [os.path.join(d, r) for r in ROMS]
    raise RuntimeError("hacen falta las tres ROM de un MSX2 japones (variable MSX2_ROMS)")


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Maquina:
    def __init__(self, discos=None, ciega=True):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)                                      # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)                                # noqa: E731
        self.ram, self.vram, self.vr = v("ram", ct.c_uint8 * 0x20000), v("vram", ct.c_uint8 * 0x20000), v("vr", ct.c_uint8 * 64)
        self.teclas, self.pal, self.z = v("teclas", ct.c_uint8 * 16), v("pal", ct.c_uint16 * 16), v("z", Z)
        self.px, self.mapa = v("cuadro_px", ct.c_uint16 * (212 * 512)), v("mapa", ct.c_uint8 * 4)
        self._paradas, self._np, self._parado, self._mal = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int), v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self.fuera, self.protegido, self.cambiado, self._ciega = (v(n, ct.c_int) for n in ("fuera", "protegido", "cambiado", "ciega"))
        self.ordenes, self.para_linea, self._linea = v("ordenes", (ct.c_uint32 * 65536) * 4), v("para_linea", ct.c_uint8 * 65536), v("linea_parada", ct.c_int)
        self._letras, self._nle = v("letras", ct.c_uint8 * 65536), v("n_letras", ct.c_int)
        self._marca, self._nm = v("marca", ct.c_int64 * (1 << 20)), v("n_marca", ct.c_int)
        self.grabados, self._cuadro, self._reloj = v("n_escritos", ct.c_int), v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._disco = v("disco", ct.c_uint8 * 368640)
        for n, r in zip(("bios", "subrom", "discorom"), roms()):
            with open(r, "rb") as f:
                b = f.read()
            t = 0x8000 if n == "bios" else 0x4000
            ct.memmove(v(n, ct.c_uint8 * t), b[:t], min(t, len(b)))
        self.discos = dict(discos) if discos else {n: D.abre(n).b for n in (1, 2)}
        self.puesto = 1
        ct.memmove(self._disco, bytes(self.discos[1]), 368640)
        d.prepara()
        self._ciega.value = int(ciega)
        self.cada = None                                               # lo que se hace al acabar cada cuadro

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)

    # ------------------------------------------------------------ la memoria y el BASIC
    def lee(self, a, n=1):
        r = bytes(self.ram[(self.mapa[(a + i) >> 14 & 3] & 7) << 14 | (a + i & 0x3FFF)] for i in range(n))
        return r[0] if n == 1 else r

    def w(self, a):
        return self.lee(a) | self.lee(a + 1) << 8

    def pon(self, a, *v):
        for i, b in enumerate(v):
            self.ram[(self.mapa[(a + i) >> 14] & 7) << 14 | (a + i & 0x3FFF)] = b

    programa = property(lambda s: PROGRAMAS[{0x1C: 0, 0x13: 1}.get(s.lee(0x8001), 2 if s.lee(0x800F) == 0x32 else 3)])
    linea = property(lambda s: s.w(0xF41C))

    def _hueco(self, nombre, matriz=False):
        """Donde esta el valor de una variable (o el principio de una matriz), y su tipo."""
        a, fin = self.w(0xF6C2 + 2 * matriz), self.w(0xF6C4 + 2 * matriz)
        while a < fin:
            t, c = self.lee(a), self.lee(a + 1, 2)
            n = c.rstrip(b"\0").decode("latin-1") + ("$" if t == 3 else "")
            if n == nombre:
                return a + 3, t
            a += 3 + t if not matriz else 5 + self.w(a + 3)
        return None, None

    def valor(self, nombre):
        a, t = self._hueco(nombre)
        if a is None:
            return "" if nombre.endswith("$") else 0
        return self._saca(a, t)

    def _saca(self, a, t):
        if t == 3:
            n, p = self.lee(a), self.w(a + 1)
            return B.letras(self.lee(p, n)) if n > 1 else B.letras(bytes([self.lee(p)])) if n else ""
        return int.from_bytes(self.lee(a, 2), "little", signed=True)

    def fija(self, nombre, v):
        """Cambia una variable entera del programa (para llegar antes a una escena: se dice siempre que se hace)."""
        a, _ = self._hueco(nombre)
        assert a, nombre
        self.pon(a, *(v & 0xFFFF).to_bytes(2, "little"))

    def matriz(self, nombre):
        a, t = self._hueco(nombre, True)
        return [self._saca(a + 5 + t * i, t) for i in range(self.w(a + 3))] if a else []

    # ------------------------------------------------------------ andar
    def _anda(self, n):
        k = self.d.corre(n)
        if self._mal.value >= 0:
            raise RuntimeError("desconocido %X en %04X" % (self._mal.value, self.z.pc))
        return k

    def corre(self, n):
        self._np.value = 0
        while n > 0:
            c = self.cuadro
            self._anda(1 if self.cada else n)
            n -= self.cuadro - c
            if self.cada and self.cuadro != c:
                self.cada(self)

    def hasta(self, *pcs, lineas=(), tope=60000):
        """Corre hasta ejecutar una de esas direcciones, o hasta que vaya a empezar una orden de una de esas lineas; devuelve cual."""
        for n in lineas:
            self.para_linea[n] = 1
        for i, p in enumerate(pcs):
            self._paradas[i] = p
        fin = self.cuadro + tope
        try:
            while self.cuadro < fin:
                self._np.value = len(pcs)
                c = self.cuadro
                self._anda(1 if self.cada else 600)
                if self.cada and self.cuadro != c:
                    self.cada(self)
                if self._parado.value > 0:
                    return self._parado.value
                if self._linea.value >= 0:
                    return self._linea.value
        finally:
            self._np.value = 0
            for n in lineas:
                self.para_linea[n] = 0
        raise RuntimeError("no llega a %s %s; pc %04X, %s linea %d" % (["%04X" % p for p in pcs], lineas, self.z.pc, self.programa, self.linea))

    def letras(self):
        """Los bytes que se han escrito en la pantalla desde la ultima vez."""
        r = bytes(self._letras[:self._nle.value])
        self._nle.value = 0
        return r

    def marcas(self):
        """[(ciclo, "columna" | "letra")] de lo pintado desde la ultima vez."""
        r = [(self._marca[i] >> 1, "columna" if self._marca[i] & 1 else "letra") for i in range(self._nm.value)]
        self._nm.value = 0
        return r

    def espera(self, tope=60000):
        """Hasta que el BASIC pida una tecla (CHGET, 0x009F) con la cola vacia. Devuelve que espera."""
        while True:
            self.hasta(0x009F, tope=tope)
            if self.w(0xF3F8) == self.w(0xF3FA):                       # PUTPNT = GETPNT: no hay teclas guardadas
                return QUE.get((self.programa, self.linea), "?")

    def tecla(self, *t):
        for i in range(16):
            self.teclas[i] = 255
        for k in t:
            f, b = TECLAS[k]
            self.teclas[f] &= ~(1 << b) & 255

    def toca(self, *t):
        """Aprieta y suelta: la tecla dura lo justo para que la BIOS la lea (mira el teclado una de cada tres interrupciones)."""
        self.tecla(*t)
        p = self.w(0xF3F8)
        for _ in range(12):
            self.corre(1)
            if self.w(0xF3F8) != p:
                break
        else:
            raise RuntimeError("la tecla %s no entra" % (t,))
        self.tecla()

    # ------------------------------------------------------------ jugar
    def elige(self, k, ritmo=0):
        """Baja (o sube) hasta la orden k (desde 0) y la acepta con RETURN, con las teclas."""
        assert (self.programa, self.linea) in QUE and QUE[self.programa, self.linea] == MENU, (self.programa, self.linea)
        n = self.valor("M") + 1
        assert 0 <= k < n, (k, n)
        t = "abajo" if k <= n - k else "arriba"
        for _ in range(min(k, n - k)):
            if ritmo:
                self.corre(ritmo)
            self.toca(t)
            self.espera()
        assert self.valor("L1") == k, (self.valor("L1"), k)
        if ritmo:
            self.corre(ritmo)
        self.toca("return")

    def contesta(self, si, ritmo=0):
        """La pregunta Yes or No: S1 = 0 es que si."""
        if (self.valor("S1") == 0) != bool(si):
            if ritmo:
                self.corre(ritmo)
            self.toca("arriba" if si else "abajo")
            self.espera()
        assert (self.valor("S1") == 0) == bool(si)
        if ritmo:
            self.corre(ritmo)
        self.toca("return")

    def sigue(self):
        self.toca("espacio")

    def mete(self, n):
        """Saca el disco que haya y mete el n. Lo que el juego haya grabado se queda en el suyo."""
        self.discos[self.puesto] = bytes(self._disco)
        ct.memmove(self._disco, bytes(self.discos[n]), 368640)
        self.puesto, self.cambiado.value = n, 1

    def imagen(self, n):
        return bytes(self._disco) if n == self.puesto else self.discos[n]

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def mira(self):
        """Un cuadro pintado entero."""
        c, self._ciega.value = self._ciega.value, 0
        self.d.corre(2)
        self._ciega.value = c

    def puntos(self, x, y, an, al):
        """Los colores de un trozo de la VRAM, en SCREEN 7 (512 x 212, 4 bits)."""
        o = bytearray()
        for j in range(y, y + al):
            f = bytes(self.vram[j * 256:j * 256 + 256])
            o += bytes(f[i >> 1] >> (0 if i & 1 else 4) & 15 for i in range(x, x + an))
        return bytes(o)

    def foto(self):
        import numpy as np
        from PIL import Image
        a = np.ctypeslib.as_array(self.px).reshape(212, 512)
        r = np.stack([a >> 3 & 7, a >> 6 & 7, a & 7], -1) * 255 // 7
        return Image.fromarray(r.astype(np.uint8))

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        r = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(self._ns.value)]
        self._ns.value = 0
        return r

    def guarda(self):
        b = ct.create_string_buffer(self.d.estado(None, 0))
        self.d.estado(b, 0)
        return b, dict(self.discos), self.puesto

    def repon(self, g):
        self.d.estado(g[0], 1)
        self.discos, self.puesto = dict(g[1]), g[2]
