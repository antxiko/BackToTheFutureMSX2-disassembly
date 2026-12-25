#!/usr/bin/env python3
"""La pantalla del juego, dibujada desde los discos: 512 x 212 puntos de 16 colores, con los dibujos de los PIC y las letras de la BIOS.

Hace lo que mandan las ordenes de dibujar del BASIC (LINE, PRESET y PRINT #1) y la rutina 0xDB00, segun va jugando tools/modelo.py. No es una
captura: tests/test_juego.py la compara punto por punto con la VRAM del MSX2 emulado cada vez que el juego espera una tecla.
"""
import functools
import os
import re
import sys

import numpy as np

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402
import textos as T  # noqa: E402

ANCHO, ALTO = 512, 212
# los ocho primeros los pone el juego; los otros ocho son los del MSX2 al encender (R, G, B)
PALETA = F.PALETA + [(7, 1, 1), (7, 3, 3), (6, 6, 1), (6, 6, 4), (1, 4, 1), (6, 2, 5), (5, 5, 5), (7, 7, 7)]


@functools.lru_cache(None)
def fuente():
    """Las 256 letras de 8 x 8 de la BIOS (su direccion esta en 0x0004), como matriz de 0 y 1."""
    with open(M.roms()[0], "rb") as f:
        b = f.read(0x8000)
    a = b[4] | b[5] << 8
    return np.unpackbits(np.frombuffer(b[a:a + 2048], np.uint8)).reshape(256, 8, 8)


@functools.lru_cache(None)
def dibujo(n, d=None):
    an, al, f, _, _ = F.pic(n, d)
    return np.frombuffer(f, np.uint8).reshape(al, an)


class Lienzo:
    def __init__(self):
        self.p = np.zeros((ALTO, ANCHO), np.uint8)
        self.x = self.y = 0
        self.paso = None                                               # a quien se avisa al pintar cada letra y cada columna

    def copia(self):
        o = Lienzo()
        o.p, o.x, o.y = self.p.copy(), self.x, self.y
        return o

    def caja(self, x, y, x2, y2, c, xor=False):
        z = self.p[y:min(y2, ALTO - 1) + 1, x:min(x2, ANCHO - 1) + 1]
        z[:] = z ^ c if xor else c
        self.x, self.y = x2, y2                                        # el BASIC deja ahi el cursor de los dibujos

    def pon(self, n, x, y, d=None):
        """La rutina 0xDB00."""
        im = dibujo(n, d)
        if not self.paso:
            self.p[y:y + im.shape[0], x:x + im.shape[1]] = im
            return
        for k in range(im.shape[1]):
            self.p[y:y + im.shape[0], x + k] = im[:, k]
            self.paso("columna", self)

    def escribe(self, b):
        """Los bytes b desde donde va el cursor; solo se pintan los puntos encendidos."""
        i = 0
        while i < len(b):
            c = b[i]
            i += 1
            if c == 13:
                self.x, self.y = 0, self.y + 8
                continue
            if c == 1:
                c = b[i] - 0x40
                i += 1
            z = self.p[self.y:self.y + 8, self.x:self.x + 8]
            f = fuente()[c][:z.shape[0], :z.shape[1]]
            z[f == 1] = 15
            self.x += 8
            if self.x >= ANCHO:
                self.x, self.y = 0, self.y + 8
            if self.paso:
                self.paso("letra", self)

    # ------------------------------------------------------------ las rutinas del BASIC
    def borra_textos(self):                                            # 300
        self.caja(0, 160, 511, 211, 0)
        self.x, self.y = 0, 160

    def borra_menu(self, p):                                           # 3000
        self.caja(386 if p == "NO3" else 385, 15, 511, 118, 0)
        self.x, self.y = 0, 160

    def escena(self, n, p):                                            # 1000
        self.caja(7, 35 if p == "NO2" else 36, 386, 146, 0)
        self.pon(n, 10, 36, 2 if p == "NO3" else None)
        self.borra_textos()

    def texto(self, t, p, menu=False):                                 # 2000
        if not menu:
            self.escribe(b"    ")
        o = T.letras(t, p)
        for i in range(0, len(o), 40):
            if i:
                self.escribe(b" \r    ")
            self.escribe(B.bytes_de(o[i:i + 40]) if " " not in o[i:i + 40] else b"".join(B.bytes_de(c) for c in o[i:i + 40]))
        self.escribe(b"\r")

    def barra(self, p):                                                # 4000
        self.escribe(b" " * 20)
        self.texto(BARRA, p)

    def raya(self, k, p):                                              # 125 y 140: la barra azul del menu, que se quita igual que se pone
        self.caja(394 if p == "NO1" else 393, 15 + 8 * k, 511, 22 + 8 * k, 1, True)

    def menu(self, op, p):                                # 105
        for i, t in enumerate(op):
            self.x, self.y = 400, (2 + i) * 8
            self.texto(t, p, True)

    def sino(self, p):                                                 # 500
        self.borra_menu(p)
        self.pregunta()

    def pregunta(self):
        for x, y, t in ((400, 16, b"Yes or No?"), (422, 32, b"Yes"), (422, 48, b"No")):
            self.x, self.y = x, y
            self.escribe(t + b"\r")

    def raya_sino(self, k, p):
        self.caja(420 if p in ("NO2", "AUTOEXEC.BAS") else 421, 32 + k * 16, 464, 38 + k * 16, 1, True)

    def orden(self, s, num):
        """Una orden de dibujar suelta: LINE con BF, PRESET o PRINT #1."""
        m = re.match(r"LINE\s*\((\d+),(\d+)\)-\((\d+),(\d+)\),(\d+),BF(,XOR)?$", s)
        if m:
            a = [int(x) for x in m.groups()[:5]]
            self.caja(*a, bool(m.group(6)))
            return
        m = re.match(r"PRESET\s*\((.*)\)$", s)
        if m:
            x, y = m.group(1).split(",", 1)
            self.x, self.y = num(x), num(y)
            return
        m = re.match(r'PRINT #1,"([^"]*)"$', s)
        if m:
            self.escribe(B.bytes_de(m.group(1)) + b"\r")

    # ------------------------------------------------------------ AUTOEXEC
    def titulo(self):
        self.pon(0, 8, 1)
        self.x, self.y = 0, 160
        self.escribe(b" " * 20 + B.bytes_de("なにか キーを おしてくた゛さい") + b"\r")

    def continuar(self):
        self.escribe(b" " * 20 + B.bytes_de("まえの つつ゛きを しますか?") + b"\r")
        self.caja(402, 15, 639, 148, 0)
        self.caja(290, 15, 512, 160, 0)
        self.pregunta()

    def carga(self):
        """Lo que hace al seguir una partida grabada: borrar la pregunta (linea 210)."""
        self.caja(290, 15, 512, 160, 0)

    # ------------------------------------------------------------ para mirarla
    def imagen(self, amplia=1):
        """Con los puntos como en el monitor: en SCREEN 7 son el doble de altos que de anchos."""
        from PIL import Image
        return imagen(self.p, amplia)

    def en_vram(self):
        """Los bytes que tendria la VRAM."""
        return (self.p[:, ::2] << 4 | self.p[:, 1::2]).tobytes()


def imagen(p, amplia=1):
    from PIL import Image
    im = Image.fromarray(np.ascontiguousarray(p), "P")
    im.putpalette([c * 255 // 7 for t in PALETA for c in t] + [0] * 720)
    return im.resize((im.width * amplia, im.height * 2 * amplia), Image.NEAREST)


BARRA = "_スヘ゜ース・キー_ヲ オシテクタ゛サイ"
