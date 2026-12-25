#!/usr/bin/env python3
"""Arregla el disco 2 de los volcados que circulan: su sector 93, en mitad del PIC34, es una copia del 84 (mal leido al volcarlo).

El sector bueno sale de otro volcado, un disco de 360 KB con los dos juntos ("[f].dsk"), que en el resto del PIC34 es igual.

    arregla.py [bttf_2.dsk]     lo arregla en el sitio; si ya esta bien, no toca nada
"""
import base64
import hashlib
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MALO = "7d5e10a4c5554e349d671e9449b05f7748e8d77429df86979b184c5a91a30177"
BUENO = "3909ab00eea8d78c390dc7848e060e73731026d01ee73167035177175399a0bf"
SITIO = (93 // 9 * 18 + 93 % 9) * 512                                  # el volcado lleva las dos caras, pista a pista
COPIADO = (84 // 9 * 18 + 84 % 9) * 512
SECTOR = base64.b64decode(
    "XfwEAh3eHf0B3cEd/l/dAe/p7+EADUMABEEBQQFB5eFh5UEAB0EDQQAF/AjiAeFBwenh6vnoBcnpyunJ6vwF4QHqAenhAekB/en5yepBAXwHTQ"
    "AKCAcDCgIeDT0tAgkABgkACPwJPR5f3V3d/d1cBVlcBFle/AXdXekd/QEdQR1tHf1ZXVoB7AfhYQAEQgJACQJBAkHi7v3hA0IBYQJBAkEABPwH"
    "7f0BQeH5/en6/vnoCcnp4fwG6kH54Qn5QfnhXcnoBAF9/X/9fWEABQkBCQEICQMJAQldDU4JAAYJAAYJAAT8CD0BHl3+Xt39XARZ3V1JXVleHf"
    "wFAV0BCd0B/QEd+Qld3VwEAewH4QAFQA0DQQEJ7f3t6QAHQQFBAAn8CGHj+f356fvoB8np+enJ/AXhCeEBCUEJ4QH9wQnqyUHBQQH9fv18BAAE"
    "CRkIDAIJAh1dbQAOCQAG/Ak9Hl3+3f3dXd1fWV5aXUlZ/30BCd0BXckJ3QEdQQle3VpJGQH+7AZhA0HJwUEBQAoDQcnhAAbBAkEBQQAEQgAE/A"
    "jt4WHh//nJ6vnoB8npyfn+4QL94Rn94fwEAd3h/ev5wQH/fv1+AAQIDgAECQASCAQC/Al9Hl3d/d1cBN5ZX1lJWV3d6QAIHf0BHekd/V3dXd5d"
    "3QH97f7u/e1hA0HJQA0CQgA=")


def con(b, sector):
    return b[:SITIO] + sector + b[SITIO + 512:]


def estropea(b):
    """El disco 2 tal como circula, para ensenar la diferencia."""
    return con(b, b[COPIADO:COPIADO + 512])


def main():
    c = sys.argv[1] if len(sys.argv) > 1 else os.path.join(RAIZ, "bttf_2.dsk")
    with open(c, "rb") as f:
        b = f.read()
    h = hashlib.sha256(b).hexdigest()
    if h == BUENO:
        print("ya esta bien: %s" % c)
        return 0
    if h != MALO:
        print("no es el volcado que se espera (sha256 %s): no se toca" % h)
        return 1
    b = con(b, SECTOR)
    assert hashlib.sha256(b).hexdigest() == BUENO
    with open(c, "wb") as f:
        f.write(b)
    print("arreglado: %s" % c)
    return 0


if __name__ == "__main__":
    sys.exit(main())
