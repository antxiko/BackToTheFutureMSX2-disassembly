#!/usr/bin/env python3
"""El unico sonido que pide el juego: el BEEP de los errores (linea 45050). No tiene musica ni efectos; al pulsar una tecla suena el clic de la BIOS.

Es lo que el juego ejecutado escribe en el PSG al querer grabar encima de un SAVE que no es suyo. A sonido lo pasa tools/psg_sintesis.py.

    sonidos.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402
import psg_sintesis  # noqa: E402
import pruebas  # noqa: E402


def pitido(segundos=3):
    """[[(registro, valor)] por cuadro]"""
    s = pruebas.save_ajeno()[3]
    t0 = s[0][0]
    c = [[] for _ in range(60 * segundos)]
    for t, r, v in s:
        k = (t - t0) // M.CUADRO
        if k < len(c):
            c[k].append((r, v))
    return c


if __name__ == "__main__":
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    x = pitido()
    print("pitidos:", sum(1 for y in x for r, v in y if r == 8 and v))
    psg_sintesis.a_mp3(psg_sintesis.sintetiza(x + [[(8, 0)]] + [[]] * 6), os.path.join(c, "pitido_error.mp3"))
