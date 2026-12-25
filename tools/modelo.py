#!/usr/bin/env python3
"""Los cuatro programas en BASIC, interpretados: solo lo que decide la aventura (saltos, variables, menus), sin pintar nada.

Sirve para recorrer TODAS las partidas posibles, que en el ordenador emulado serian dias. Lo que dice se comprueba con el juego de verdad:
tests/test_juego.py juega las partidas de tools/partidas.json en los dos sitios y compara texto a texto (diario).

Las rutinas que pintan o preguntan se atienden aqui: 1000 dibujo, 2000 texto, 4000 la barra, 100, 105, 110 y 120 menu, 500 si o no, 5000 grabar.
Una partida es un Juego: `anda()` corre hasta la siguiente decision y `decide(k)` la toma.
"""
import copy
import functools
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import textos as T  # noqa: E402

VARS = ["AD", "DE", "BF", "DA", "EI", "PA", "SC", "SS", "TU", "VD", "PM", "TT", "HEC", "TE"]                    # las que pasan de un programa a otro
BARRA = "_スヘ゜ース・キー_ヲ オシテクタ゛サイ"
PINTA = ("PRINT", "PRESET", "LINE", "COLOR", "OPEN", "CLOSE", "CLEAR", "MAXFILES", "DEF", "DIM", "POKE", "BEEP", "SCREEN", "LOCATE", "D=")          # D = &HDC10, donde se guardan las variables al cambiar de programa


class Programa:
    def __init__(self, p):
        ls = [(n, B.texto(b)) for _, n, b in B.lineas(B.leido(p))[0]]
        self.num = [n for n, _ in ls]
        self.txt = [t if not t.startswith("'") else "" for _, t in ls]
        self.idx = {n: i for i, n in enumerate(self.num)}
        self.datos = []                                                # (linea, valor)
        for n, t in ls:
            m = re.search(r'(?:^|:)\s*DATA(.*)$', t)
            if m and not t.startswith("'"):
                self.datos += [(n, x.strip()) for x in m.group(1).split(",")]


PROG = {p: Programa(p) for p in ("NO1", "NO2", "NO3")}


def trocea(t, i):
    """La orden que empieza en i: (texto, donde sigue). Se para en dos puntos, o en un ELSE."""
    j, cita = i, False
    while j < len(t):
        if t[j] == '"':
            cita = not cita
        elif not cita and (t[j] == ":" or t.startswith("ELSE", j)):
            break
        j += 1
    return t[i:j], j


def sino(t, i):
    """Donde esta el ELSE que corresponde a un IF cuyo THEN empieza en i, o -1."""
    j, cita, hondo = i, False, 0
    while j < len(t):
        if t[j] == '"':
            cita = not cita
        elif not cita:
            if t.startswith("IF ", j):
                hondo += 1
            elif t.startswith("ELSE", j):
                if not hondo:
                    return j + 4
                hondo -= 1
        j += 1
    return -1


@functools.lru_cache(None)
def compila(e):
    """Una expresion entera del BASIC, a Python. Las variables que nadie ha puesto valen 0."""
    e = e.strip()
    if '"' in e or "$" in e:
        raise ValueError(e)
    e = e.replace("ABS(", "abs(").replace("<>", "!=").replace("AND", " and ").replace("OR", " or ")
    e = re.sub(r"(?<![<>!])=", "==", e)
    e = re.sub(r"\b([A-Z][A-Z0-9]*)\b(?!\()", r"v.get('\1',0)", e)
    return compile(re.sub(r"MOT\(([^)]*\)?[^)]*)\)", r"mot[\1]", e), e, "eval")


@functools.lru_cache(None)
def ve(t, p):
    return T.muestra(t, p).strip()


ORDENES = (("on", r"ON (?!ERROR)(.+?)\s*(GOTO|GOSUB)\s*([\d, ]+)$"), ("gosub", r"GOSUB\s*(\d+)$"), ("goto", r"GOTO\s*(\d+)$"), ("return", r"RETURN\s*(\d*)$"),
           ("restore", r"RESTORE\s*(\d+)$"), ("run", r'RUN "([^"]*)"?$'), ("new", r"NEW$"), ("reada", r"READ A\$\(I\)$"), ("readm", r"READ M$"),
           ("for", r"FOR (\w+)=(\S+) TO (\d+|M)(?: STEP-(\d))?$"), ("next", r"NEXT$"), ("cadena", r"(MS\$|J\$|YOM\$|YN\$|W\$|FI\$)=(.*)$"),
           ("a", r"A\$\((.+?)\)=(.*)$"), ("mot", r"MOT\((.+?)\)=(.*)$"),
           ("pinta", r"(?:%s|ON ERROR|ON STOP|STOP ON|DATA)" % "|".join(re.escape(x) for x in PINTA)), ("pon", r"([A-Z][A-Z0-9]*)=(.*)$"))


@functools.lru_cache(None)
def parte(p, i, c):
    """La orden que hay en ese sitio: (que es, sus trozos, donde sigue)."""
    t = PROG[p].txt[i]
    while c < len(t) and t[c] in ": ":
        c += 1
    if c >= len(t) or t.startswith("ELSE", c):
        return "fin", None, 0
    if t.startswith("IF ", c):
        m = re.compile(r"IF (.*?)\s*(THEN|GOTO)").match(t, c)
        n = {}
        for k, x in ((1, m.end()), (0, sino(t, m.end()))):
            q = re.compile(r"\s*(\d+)").match(t, x) if x >= 0 else None
            n[k] = ("salta", int(q.group(1))) if q else ("sigue", x) if x >= 0 else ("nada", 0)
        return "if", (m.group(1), n), 0
    s, sig = trocea(t, c)
    s = s.strip()
    for q, r in ORDENES:
        m = re.match(r, s)
        if m:
            return q, (s,) if q == "pinta" else m.groups() or (s,), sig
    raise RuntimeError("no se que es: %s %d %s" % (p, PROG[p].num[i], s))


class Juego:
    def __init__(self, sc=1, lienzo=None):
        self.z, self.al_parar = lienzo, None                           # donde se dibuja, si hace falta, y a quien se avisa en cada espera
        self.diario, self.memoria, self.pasa = [], ([0] * 14, [0] * 12), {p: set() for p in PROG}
        self.memoria[0][6] = sc
        self.carga("NO1")

    @classmethod
    def de_grabada(cls, vr, mot, lienzo=None):
        """Como sigue AUTOEXEC una partida grabada: siempre por NO1, que si hace falta pasa a NO2, y este a NO3."""
        g = cls(lienzo=lienzo)
        g.memoria = (list(vr), list(mot))
        g.carga("NO1")
        return g

    def carga(self, p):
        self.p, self.v, self.mot, self.pila, self.dato = p, {}, [0] * 12, [], 0
        self.cadena, self.a, self.bucles = {}, [""] * 12, []
        self.i, self.c, self.pide, self.fin = 0, 0, None, None

    def copia(self):
        g = copy.copy(self)
        g.v, g.mot, g.pila, g.cadena, g.a, g.bucles = dict(self.v), list(self.mot), list(self.pila), dict(self.cadena), list(self.a), list(self.bucles)
        g.z = self.z.copia() if self.z else None
        g.memoria, g.diario = (list(self.memoria[0]), list(self.memoria[1])), list(self.diario)
        return g

    # ------------------------------------------------------------ expresiones
    def num(self, e):
        return int(eval(compila(e), {"abs": abs, "v": self.v, "mot": self.mot}))

    def texto_de(self, e):
        o = ""
        for x in re.findall(r'"[^"]*"?|[A-Z]+\$(?:\([^)]*\))?', e):
            if x[0] == '"':
                o += x.strip('"')
            elif x == "J$":
                o += self.cadena.get("J$", "")
            elif x.startswith("A$("):
                o += self.a[self.num(x[3:-1])]
            elif x.startswith("STR$"):
                o += " %d" % self.v.get(x[5:-1], 0)
            else:
                raise ValueError(e)
        return o

    # ------------------------------------------------------------ andar
    def salta(self, n):
        q = PROG[self.p]
        self.i, self.c = q.idx[int(n)], 0

    def vuelve(self):
        self.i, self.c = self.pila.pop()

    def menu(self, op):
        self.pide = ("menu", tuple(ve(x, self.p) for x in op))

    def espacio(self):
        """El texto de la barra, la espera y el borrado."""
        self.z.barra(self.p)
        if self.al_parar:
            self.al_parar(self)
        self.z.borra_textos()

    def llama(self, n, vuelta=None):
        """GOSUB n (vuelta = donde sigue), o GOTO n (vuelta = None). Devuelve True si hay que parar a preguntar."""
        n = int(n)
        q = PROG[self.p]
        if n == 46000:                                                 # pide el disco 2: no decide nada
            if self.v.get("SC", 0) > 19 and not self.v.get("SS", 0):
                self.v["SS"] = 1
                x = "_テ゛ィスケット_ヲ No2ニ イレカエテクタ゛サイ。"
                self.diario += [("texto", self.p, self.v["SC"], T.muestra(t, self.p)) for t in (x, BARRA)]
                if self.z:
                    self.z.borra_textos()
                    self.z.texto(x, self.p)
                    self.espacio()
            if vuelta:
                self.i, self.c = vuelta
            else:
                self.vuelve()
            return False
        if n in (2000, 4000, 1000, 300, 3000, 500, 100, 105, 110, 120, 5000, 7200, 7000):
            if n == 7200:
                self.memoria = ([abs(self.v.get(x, 0)) for x in VARS], [abs(x) for x in self.mot])
            elif n == 7000:
                self.v.update(zip(VARS, self.memoria[0]))
                self.mot = list(self.memoria[1])
                if self.p != "NO2":
                    self.v["SS"] = 0
            elif n == 300:
                if self.z:
                    self.z.borra_textos()
            elif n == 3000:
                if self.z:
                    self.z.borra_menu(self.p)
            elif n == 2000:
                if self.z:
                    self.z.texto(self.cadena["MS$"], self.p, bool(self.v.get("C", 0)))
                if not self.v.get("C", 0):
                    self.diario.append(("texto", self.p, self.v.get("SC", 0), ve(self.cadena["MS$"], self.p)))
            elif n == 4000:
                self.diario.append(("texto", self.p, self.v.get("SC", 0), T.muestra(BARRA)))
                if self.z:
                    self.espacio()
            elif n == 1000:
                if self.z:
                    self.z.escena(self.v["PN"], self.p)
                self.diario.append(("dibujo", self.p, self.v.get("SC", 0), self.v["PN"]))
            if vuelta:
                self.pila.append(vuelta)
            if n in (100, 105):
                if n == 100:
                    self.v["M"] = int(self.lee())
                op = [self.lee() for _ in range(self.v["M"] + 1)]
                self.v["C"] = 0
                self.menu(op)
                if self.z:
                    if n == 100:
                        self.z.borra_menu(self.p)
                    self.z.menu(op, self.p)
                    self.z.raya(0, self.p)
                return True
            if n == 110:
                self.menu([self.a[0]])
                if self.z:
                    self.z.raya(0, self.p)
                return True
            if n == 120:
                self.menu([self.a[k] for k in range(12)])
                if self.z:
                    self.z.raya(0, self.p)
                return True
            if n == 500:
                self.pide = ("sino", None)
                if self.z:
                    self.z.sino(self.p)
                    self.z.raya_sino(self.v.get("S1", 0), self.p)
                return True
            if n == 5000:
                self.diario.append(("graba", self.p, self.v.get("SC", 0), 0))
            self.vuelve()
            return False
        if vuelta:
            self.pila.append(vuelta)
        self.i, self.c = q.idx[n], 0
        return False

    def lee(self):
        self.dato += 1
        return PROG[self.p].datos[self.dato - 1][1]

    def anda(self, tope=100000):
        """Hasta la siguiente decision (self.pide) o el final (self.fin)."""
        self.pide = None
        for _ in range(tope):
            if self.orden():
                if self.al_parar and self.pide:
                    self.al_parar(self)
                return self.pide
        raise RuntimeError("no acaba: %s linea %d" % (self.p, PROG[self.p].num[self.i]))

    def orden(self):
        q = PROG[self.p]
        self.pasa[self.p].add(q.num[self.i])
        que, x, sig = parte(self.p, self.i, self.c)
        if que == "fin":
            self.i, self.c = self.i + 1, 0
            return False
        if que == "if":
            k, n = x[1][1 if self.num(x[0]) else 0]
            if k == "salta":
                self.salta(n)
            elif k == "sigue":
                self.c = n
            else:
                self.i, self.c = self.i + 1, 0
            return False
        aqui = (self.i, sig)
        self.c = sig
        if que == "on":
            k, l = self.num(x[0]), x[2].split(",")
            if 1 <= k <= len(l):
                return self.llama(l[k - 1], aqui if x[1] == "GOSUB" else None)
        elif que == "gosub":
            return self.llama(x[0], aqui)
        elif que == "goto":
            return self.llama(x[0])
        elif que == "return":
            self.vuelve()
            if x[0]:
                self.salta(x[0])
        elif que == "restore":
            self.dato = next(k for k, (n, _) in enumerate(q.datos) if n >= int(x[0]))
        elif que == "run":
            p = x[0].upper()
            if p == "AUTOEXEC.BAS":
                self.fin = "otra"
                return True
            self.carga(p)
        elif que == "new":
            self.fin = "deja"
            return True
        elif que == "reada":
            self.a[self.v["I"]] = self.lee()
        elif que == "readm":
            self.v["M"] = int(self.lee())
        elif que == "for":
            self.v[x[0]] = self.num(x[1])
            self.bucles = [b for b in self.bucles if b[0] != x[0]] + [(x[0], self.num(x[2]), -int(x[3] or -1), aqui)]
        elif que == "next":
            v, h, paso, donde = self.bucles[-1]
            self.v[v] += paso
            if (self.v[v] <= h) if paso > 0 else (self.v[v] >= h):
                self.i, self.c = donde
            else:
                self.bucles.pop()
        elif que == "cadena":
            if x[0] in ("MS$", "J$"):
                self.cadena[x[0]] = self.texto_de(x[1])
        elif que == "a":
            self.a[self.num(x[0])] = self.texto_de(x[1])
        elif que == "mot":
            self.mot[self.num(x[0])] = self.num(x[1])
        elif que == "pon":
            self.v[x[0]] = self.num(x[1])
        elif x[0].startswith("DATA"):
            self.i, self.c = self.i + 1, 0
        elif x[0].startswith(("PRESET", "PRINT #1")):
            if self.z:
                self.z.orden(x[0], self.num)
        elif x[0].startswith("LINE(0,0)"):
            self.diario.append(("negativo", self.p, self.v.get("SC", 0), 0))
            if self.z:
                self.z.orden(x[0], self.num)
        elif x[0].startswith("LINE(8,36)"):
            self.diario.append(("borra", self.p, self.v.get("SC", 0), 0))
            if self.z:
                self.z.orden(x[0], self.num)
        return False

    def decide(self, k):
        """k: el puesto en el menu (desde 0), o True / False."""
        if self.pide[0] == "sino":
            self.v["S1"] = 0 if k else 1
            self.diario.append(("elige", self.p, self.v.get("SC", 0), "si" if k else "no"))
            if self.z:
                self.z.borra_menu(self.p)
                self.z.borra_textos()
        else:
            self.v["L"] = k + 1
            self.diario.append(("elige", self.p, self.v.get("SC", 0), self.pide[1][k]))
            if self.z:
                self.z.raya(0, self.p)
                if not self.v.get("CL"):
                    self.z.borra_menu(self.p)
                self.z.borra_textos()
        self.vuelve()

    def juega(self, pasos):
        for d in list(pasos):
            if self.anda() is None:
                raise RuntimeError("la partida ha acabado antes de %s" % d)
            self.decide({"si": True, "no": False}[d] if self.pide[0] == "sino" else self.pide[1].index(d))
        self.anda()
        return self


if __name__ == "__main__":
    import json
    sys.stdout.reconfigure(encoding="utf-8")
    with open(os.path.join(AQUI, "partidas.json"), encoding="utf-8") as f:
        for n, x in json.load(f).items():
            g = Juego().juega(x["pasos"][1:])
            print(n, g.p, g.pide, g.fin, [d[3] for d in g.diario if d[0] == "texto"][-1])
