#!/usr/bin/env python3
"""Partidas enteras, jugadas solo con las teclas (arriba, abajo, RETURN y la barra) desde que se enciende el MSX2.

Las decisiones estan en tools/partidas.json: cada una es la orden que se elige, como sale en la pantalla, o "si" / "no". Lo demas (pasar los
textos con la barra, cambiar de disco cuando lo pide) lo hace solo.

    partida.py              las juega todas y dice como acaban
    partida.py NOMBRE       una, contandola
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import textos as T  # noqa: E402
import maquina as M  # noqa: E402

with open(os.path.join(AQUI, "partidas.json"), encoding="utf-8") as _f:
    PARTIDAS = json.load(_f)
FIN = (T.muestra("アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス"), T.muestra("オメテ゛トウ! ホ゛ウケンハ コレテ゛ オワリテ゛ス"))


class Partida:
    """Lleva la cuenta de los textos, los menus y los dibujos de una partida."""

    def __init__(self, pasos, m=None, cuenta=None, ritmo=0, lectura=None):
        self.m = m or M.Maquina()
        self.pasos, self.i = list(pasos), 0
        self.diario = []                                               # ("texto" | "menu" | "dibujo" | "elige" | "disco", programa, escena, que)
        self.ofrece, self.cuenta = [], cuenta
        self.ritmo, self.lectura = ritmo, lectura                      # cuadros entre teclas, y los que se deja un texto en la pantalla
        self.al_esperar = None

    def apunta(self, *x):
        self.diario.append(x)
        if self.cuenta:
            self.cuenta(*x)

    def avanza(self):
        """Hasta que haga falta una tecla, apuntando cada texto que pasa por la linea 2000 y cada dibujo que pide la 1000."""
        m = self.m
        while True:
            q = m.hasta(0x009F, lineas=(1000, 1010, 2000, 420, 100, 105))
            p = m.programa
            if q == 0x009F:
                if m.w(0xF3F8) == m.w(0xF3FA):
                    return M.QUE.get((p, m.linea), "?")
                continue
            if m._linea.value < 0:
                continue
            if p == "AUTOEXEC.BAS":
                if q == 420:
                    self.apunta("texto", p, 0, T.B.junta(m.valor("MS$")).strip())
                continue
            primera = PRIMERAS[p].get(q)
            if (m.z.h << 8 | m.z.l) != primera:
                continue
            e = m.valor("SC")
            if q == 2000:
                t = T.muestra(m.valor("MS$"), p).strip()
                if m.valor("C"):
                    self.ofrece.append(t)
                else:
                    self.apunta("texto", p, e, t)
            elif q in (100, 105):
                self.ofrece = []
            elif q == (1000 if p == "NO1" else 1010):                  # en NO2 y NO3 la 1000 es un comentario
                self.apunta("dibujo", p, e, m.valor("PN"))

    def juega(self):
        """Hasta el final de la partida, o hasta que se acaben los pasos. Devuelve por que se ha parado."""
        m = self.m
        while True:
            que = self.avanza()
            if self.al_esperar:
                self.al_esperar(self, que)
            ult = [x for x in self.diario if x[0] == "texto"]
            if que == M.SINO:
                if ult and ult[-1][3].startswith(FIN) and self.i >= len(self.pasos):
                    return "fin"
                if self.i >= len(self.pasos):
                    return "falta un si o no"
                d = self.pasos[self.i]
                assert d in ("si", "no"), (d, ult[-1])
                self.i += 1
                self.apunta("elige", m.programa, m.valor("SC"), d)
                m.contesta(d == "si", self.ritmo)
            elif que == M.MENU:
                if self.i >= len(self.pasos):
                    return "falta una orden"
                d = self.pasos[self.i]
                op = self.ofrece[-(m.valor("M") + 1):]
                if "" in op or len(op) != m.valor("M") + 1:            # el equipaje: 12 cosas, y las cogidas en blanco
                    op = (op + [""] * 12)[:m.valor("M") + 1]
                self.apunta("menu", m.programa, m.valor("SC"), " / ".join(op))
                assert d in op or d == "でんわ", "paso %d: %s no esta en %s (%s, escena %d)" % (self.i, d, op, m.programa, m.valor("SC"))
                self.i += 1
                self.apunta("elige", m.programa, m.valor("SC"), d)
                m.elige(op.index(d) if d in op else 0, self.ritmo)
                self.ofrece = []
            elif que in (M.BARRA, M.TECLA):
                pide = next((x[3] for x in reversed(ult) if "スペース" not in x[3] and "なにか" not in x[3]), "")
                n = 1 if "No1" in pide else 2 if "No2" in pide else 0
                if n and n != m.puesto:
                    m.mete(n)
                    self.apunta("disco", m.programa, 0, n)
                if self.lectura:
                    m.corre(self.lectura(pide))
                m.sigue()
            else:
                raise RuntimeError("espera algo raro: %s linea %d" % (m.programa, m.linea))


def _primeras():
    r = {}
    for p in T.B.PROGRAMAS:
        r[p] = {}
        for a, n, _ in T.B.lineas(T.B.leido(p))[0]:
            r[p][n] = a + 4
    return r


PRIMERAS = _primeras()


def cuenta(q, p, e, x):
    print("  %-7s %s %2d  %s" % (q, p, e, x if q != "dibujo" else "PIC%d" % x))


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    for n in sys.argv[1:] or PARTIDAS:
        g = Partida(PARTIDAS[n]["pasos"], cuenta=cuenta if sys.argv[1:] else None)
        r = g.juega()
        d = [x[3] for x in g.diario if x[0] == "dibujo"]
        print("%s: %s; %d decisiones, %d dibujos, %.0f minutos de MSX sin leer; el ultimo texto: %s" % (
            n, r, g.i, len(d), g.m.cuadro / 3600, [x[3] for x in g.diario if x[0] == "texto"][-1]))


if __name__ == "__main__":
    main()
