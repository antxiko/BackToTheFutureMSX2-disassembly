#!/usr/bin/env python3
"""Lo que no es jugar: el candado, grabar y seguir en cada escena, y que pasa con un disco protegido, sin disco o con un SAVE de otro.

    pruebas.py       las hace todas y dice que sale
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import lienzo as L  # noqa: E402
import maquina as M  # noqa: E402
import modelo  # noqa: E402
from arbol import acabada  # noqa: E402
from coteja import RECORRIDOS  # noqa: E402
from partida import PARTIDAS, Partida  # noqa: E402

CON_SAVE = (1, 3, 5, 6, 8, 10, 11, 12, 13, 15, 17, 18, 19, 20, 21, 26, 27, 32, 33, 44, 47, 48, 51)


def discos(**cambia):
    r = {n: bytearray(D.abre(n).b) for n in (1, 2)}
    for k, (n, p, b) in cambia.items():
        r[n][p:p + len(b)] = b
    return {n: bytes(b) for n, b in r.items()}


def candado():
    """Con el sector 10 en blanco, como queda si se copian los ficheros uno a uno: donde se queda el programa."""
    m = M.Maquina(discos(x=(1, 10 * 512, bytes(512))))
    m.hasta(0xDC4C)
    m.corre(600)
    return m.z.pc


def leccion(sc):
    """(pasos hasta el menu grande de la escena sc, variables, equipaje) por el camino mas corto de los recorridos."""
    mejor = None
    for p in RECORRIDOS:
        g = modelo.Juego()
        g.anda()
        for i in range(len(p) + 1):
            if g.pide and g.pide[0] == "menu" and "SAVE" in g.pide[1] and g.v["SC"] == sc:
                if mejor is None or i < len(mejor[0]):
                    mejor = p[:i], [g.v.get(x, 0) for x in modelo.VARS], list(g.mot)
                break
            if i == len(p) or acabada(g):
                break
            g.decide({"si": True, "no": False}[p[i]] if g.pide[0] == "sino" else g.pide[1].index(p[i]))
            g.anda()
    return mejor


def fichero_save(imagen):
    return D.Disco(imagen).lee("SAVE")


def graba(sc, m=None):
    """Juega hasta la escena, graba con la orden SAVE del menu y devuelve (los dos discos, las variables que esperabamos, Partida)."""
    pasos, vr, mot = leccion(sc)
    g = Partida(["no"] + pasos + ["SAVE"], m=m)
    r = g.juega()
    assert r == "falta una orden", r
    return {n: g.m.imagen(n) for n in (1, 2)}, vr, mot, g


def sigue(d, vr, mot):
    """Enciende con esos discos, dice que si a seguir y compara la primera pantalla en que se para con la del modelo. (texto o menu, puntos distintos)"""
    m = M.Maquina(d)
    vram = []
    g = Partida(["si"], m=m)
    g.al_esperar = lambda g, q: vram.append((q, bytes(g.m.vram[:256 * 212])))
    g.juega()
    z, fotos = L.Lienzo(), []
    z.titulo()
    z.continuar()
    z.raya_sino(0, "AUTOEXEC.BAS")
    z.raya_sino(0, "AUTOEXEC.BAS")
    j = modelo.Juego.de_grabada(vr, mot, z)
    z.carga()
    j.al_parar = lambda g: fotos.append(g.z.en_vram())
    j.anda()
    quedan = [v for q, v in vram[2:]]
    return len(fotos), len(quedan), [i for i, (a, b) in enumerate(zip(fotos, quedan)) if a != b], g, (fotos, quedan)


def save_ajeno():
    """Un SAVE que no empieza por BTTFb: al grabar, ERROR 63 y la 45050, BEEP:RESUME, sin salida. (cuantas veces se pita en 10 s, las escrituras al PSG)"""
    c = next(f for f in D.abre(1).fichas if f[0] == "SAVE")[2][0]
    m = M.Maquina(discos(x=(1, D.DATOS + (c - 2) * D.TROZO, b"OTRO!")))
    g = Partida(["no", "SAVE"], m=m)
    try:
        g.juega()
    except RuntimeError:                                               # no vuelve a pedir una tecla
        pass
    m.sonidos()
    t0 = m.reloj
    n = 0
    m.corre(600)
    s = [(t, r, v) for t, r, v in m.sonidos() if r < 14]
    n = sum(1 for _, r, v in s if r == 7 and v & 1 == 0)
    return m.programa, m.linea, n, s, t0


def protegido():
    """Con la pestania puesta: lo que dice, y si al seguir se ha grabado algo."""
    m = M.Maquina()
    m.protegido.value = 1
    g = Partida(["no", "SAVE"], m=m)
    r = g.juega()
    t = [x[3] for x in g.diario if x[0] == "texto"]
    return r, t[-2], m.imagen(1) == D.abre(1).b


def otro_disco():
    """Cuando pide el disco 2, se pulsa la barra sin cambiarlo: lo que dice, y si despues de cambiarlo sigue."""
    p = PARTIDAS["buena"]["pasos"][:31]
    g = Partida(p)
    mete, veces = g.m.mete, []

    def despistado(n):
        veces.append(n)
        if len(veces) > 1:
            mete(n)
    g.m.mete = despistado
    vistos = []

    def mira(g, q):
        t = [x[3] for x in g.diario if x[0] == "texto" and "スペース" not in x[3]]
        if veces and t:
            vistos.append(t[-1])
            if t[-1].startswith("ディスケットが ちがいます"):
                mete(2)
    g.al_esperar = mira
    return g.juega(), vistos, g.m.valor("SC")


def sin_disco():
    """Se saca el disco antes de un dibujo y se vuelve a meter a la tercera: (lo que dice cada vez, los pitidos, si sigue)."""
    g = Partida(PARTIDAS["buena"]["pasos"][:2])
    dice, veces = [], [0, 0]

    def mira(g, q):
        t = [x[3] for x in g.diario if x[0] == "texto"]
        if veces[0] and veces[0] < 4:
            dice.append(t[-2] if t[-2] != t[-1] else t[-1])
            veces[1] += sum(1 for _, r, v in g.m.sonidos() if r == 8 and v)
        if t and len(t) > 1 and t[-2].startswith("ちこく") or veces[0]:
            veces[0] += 1
            g.m.fuera.value = int(veces[0] < 4)
            g.m.sonidos()
    g.al_esperar = mira
    r = g.juega()
    return dice, veces[1], r, g.m.valor("SC")


def deja():
    """El No del final: NEW. (la primera linea del programa que queda, el modo de pantalla)"""
    g = Partida(PARTIDAS["final_4_padre"]["pasos"])
    assert g.juega() == "fin"
    g.m.contesta(False)
    g.m.corre(300)
    return g.m.w(0x8001), g.m.lee(0xFCAF)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    print("candado: con el sector 10 en blanco se queda en 0x%04X" % candado())
    for sc in CON_SAVE:
        d, vr, mot, g = graba(sc)
        s = fichero_save(d[1])
        v = [int(x) for x in s[5:-1].split()]
        n, k, mal, h, _ = sigue(d, v[:14], v[14:])
        dib = [x[3] for x in h.diario if x[0] == "dibujo"]
        print("escena %2d: SAVE de %d bytes, %s; al seguir, %d esperas (%d del modelo), distintas %s; dibujos %s" % (
            sc, len(s), "bien" if v[:7] + v[8:] == vr[:7] + vr[8:] + mot else "MAL %s %s" % (v, vr + mot), k, n, mal, dib), flush=True)
    print("SAVE de otro:", save_ajeno()[:3])
    print("protegido:", protegido())
    print("otro disco:", otro_disco())
    print("sin disco:", sin_disco())
    print("no seguir:", deja())


if __name__ == "__main__":
    main()
