#!/usr/bin/env python3
"""Los cuatro programas en BASIC: AUTOEXEC.BAS (el titulo), NO1, NO2 y NO3 (la aventura). Lo que hace cada trozo, en castellano y en
ingles, sale de tools/lineas.tsv (programa, primera linea, ultima, castellano, ingles; NO* vale para los tres), y los textos traducidos, de
tools/traducciones.tsv.

    programa.py genera       escribe src/*.bas (el texto) y src/*.asm (cada linea con sus bytes, lo que hace y lo que dice)
    programa.py comprueba    que el texto vuelve a dar los bytes del disco, que no hay linea ni variable sin explicar, que cada salto cae en
                             una linea que existe, y en que se va cada byte de los dos discos
"""
import os
import re
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import textos as T  # noqa: E402

FICHERO = {"AUTOEXEC.BAS": "autoexec", "NO1": "no1", "NO2": "no2", "NO3": "no3"}
QUE = {"AUTOEXEC.BAS": "el arranque: titulo y partida grabada", "NO1": "las escenas 1 a 15", "NO2": "las escenas 16 a 31", "NO3": "las escenas 32 a 56"}

NOTAS = []
with open(os.path.join(AQUI, "lineas.tsv"), encoding="utf-8") as _f:
    for _l in _f.read().split("\n"):
        if _l:
            _p, _a, _b, _es, _en = _l.split("\t")
            NOTAS += [(p, int(_a), int(_b), _es, _en) for p in (("NO1", "NO2", "NO3") if _p == "NO*" else (_p,))]

VARIABLES = {
    "SC": ("la escena", "the scene"),
    "AD": ("1 si se sabe la dirección de Doc en 1955", "1 if Doc's address in 1955 is known"),
    "DE": ("1 si se ha dejado sin hablar con Doc por teléfono", "1 if he has not talked to Doc on the phone"),
    "BF": ("los puntos malos: con dos ya no hay final bueno; con tres, Marty desaparece en el baile", "the bad points: with two there is no good ending; with three, Marty fades away at the dance"),
    "DA": ("1 si no ha querido llevar a Lorraine al baile", "1 if he refused to take Lorraine to the dance"),
    "EI": ("1 si ha ido al cine", "1 if he has been to the cinema"),
    "PA": ("1 si tiene el folleto de la torre", "1 if he has the clock tower leaflet"),
    "SS": ("1 si ya se ha pedido el disco 2", "1 if disk 2 has already been asked for"),
    "TU": ("1 si ha pedido algo en la cafetería", "1 if he has ordered something in the soda shop"),
    "VD": ("1 si tiene la cámara de vídeo", "1 if he has the video camera"),
    "PM": ("1 si ha mirado el póster del baile", "1 if he has looked at the dance poster"),
    "TT": ("1 si ha salvado a su padre del atropello", "1 if he saved his father from the car"),
    "HE": ("HEC: 1 si vuelve con el conversor de Doc", "HEC: 1 if he goes back with Doc's converter"),
    "TE": ("la carta: 1 en el bolsillo, 2 en el buzón", "the letter: 1 in the pocket, 2 in the postbox"),
    "MO": ("MOT(0) a MOT(11): 1 si lleva esa cosa del equipaje", "MOT(0) to MOT(11): 1 if he carries that thing"),
    "VR": ("las catorce que se guardan, juntas", "the fourteen that are saved, together"),
    "NA": ("1 mientras suena el teléfono de noche, 2 después", "1 while the phone rings at night, 2 afterwards"),
    "IU": ("1 si ya le ha dado la orden a su padre dormido", "1 if he has already given the order to his sleeping father"),
    "CL": ("1 mientras se hace el equipaje", "1 while packing"),
    "II": ("las cosas que faltan por coger, menos una", "the things still to be taken, minus one"),
    "PN": ("el número del dibujo", "the picture number"),
    "MS$": ("el texto que se va a escribir", "the text to be written"),
    "J$": ("las cosas que faltan, en letra", "the things still to be taken, as text"),
    "A$": ("las opciones del menú; y, sin paréntesis, la letra que se escribe", "the menu options; and, without brackets, the letter being written"),
    "FI$": ("el nombre del fichero del dibujo", "the picture's file name"),
    "I$": ("lo leído del disco", "what was read from the disk"),
    "W$": ("la tecla de seguir", "the key to go on"), "YO$": ("la tecla del menú", "the menu key"), "YN$": ("la tecla del Yes / No", "the Yes / No key"),
    "YO": ("su código", "its code"), "YN": ("su código", "its code"),
    "L": ("la opción elegida, desde 1", "the chosen option, from 1"), "L1": ("la opción donde está la barra", "the option the bar is on"),
    "M": ("cuántas opciones tiene el menú, menos una", "how many options the menu has, minus one"),
    "S1": ("la respuesta: 0 sí, 1 no", "the answer: 0 yes, 1 no"), "S": ("la respuesta donde estaba la barra", "the answer the bar was on"),
    "C": ("1 mientras se escribe un menú: sin margen", "1 while a menu is being written: no margin"),
    "KN": ("1 si se escribe en hiragana", "1 if writing in hiragana"),
    "B": ("la columna del texto, de 1 a 41; y una dirección (línea 1040)", "the text column, 1 to 41; and an address (line 1040)"),
    "A": ("una dirección y el sector del dibujo (línea 1040)", "an address and the picture's sector (line 1040)"),
    "D": ("0xDC10, donde se dejan las variables al cambiar de programa", "0xDC10, where the variables are left when changing programs"),
    "KK": ("por qué letra va el texto", "which letter the text is at"), "KJ": ("lo mismo, dentro de una abreviatura", "the same, inside an abbreviation"),
    "I": ("cuentas", "counter"),
    "A%": ("lo que devuelve la rutina de dibujar; no se mira", "what the drawing routine returns; never looked at"),
    "C%": ("resto: el hueco de la pantalla, para la rutina 350", "leftover: the screen area, for routine 350"),
}

def lineas(p):
    """[(direccion, numero, bytes)]"""
    return B.lineas(B.leido(p))[0]


def explica(p, n, i=0):
    """Lo que hace el trozo donde esta la linea n (i = 0 en castellano, 1 en ingles): la nota mas estrecha que la cubre."""
    c = [(b - a, a, b, t) for q, a, b, *t in NOTAS if q == p and a <= n <= b]
    return min(c)[3][i] if c else ""


def saltos(t):
    t = re.sub(r'"[^"]*"?', '""', t)
    if t.startswith("'"):
        return []
    r = []
    for x in re.findall(r"(?:GOTO|GOSUB|THEN|ELSE|RESTORE|RETURN)\s*(\d+(?:,\d+)*)", t):
        r += [int(n) for n in x.split(",")]
    return r


def variables(t):
    """Los nombres de variable de una linea, como los ve el BASIC: dos letras y el signo."""
    if t.startswith("'") or "DATA" in re.sub(r'"[^"]*"?', "", t):
        t = "" if t.startswith("'") else re.sub(r"DATA.*", "", re.sub(r'"[^"]*"?', " ", t))
    t = re.sub(r"&H[0-9A-F]+", " ", re.sub(r'"[^"]*"?', " ", t))
    t = re.sub(r"DEFUSR\d?|USR\d?|MAXFILES|DEFINT A-Z|\bAS\b", " ", t)
    for q, _ in sorted(B.PALABRAS, key=lambda x: -len(x[0])):
        if q.rstrip("$(").isalpha():
            t = re.sub(r"(?<![A-Z])" + re.escape(q), " ", t)
    return {n[:2] + s for n, s in re.findall(r"([A-Z][A-Z0-9]*)([$%]?)", t)}


def llano(s):
    s = s.replace("ñ", "ni").replace("«", '"').replace("»", '"')
    return "".join(c for c in unicodedata.normalize("NFD", s) if not unicodedata.combining(c))


def genera():
    tr = T.traducciones()
    for p, f in FICHERO.items():
        ls = lineas(p)
        with open(os.path.join(RAIZ, "src", f + ".bas"), "w", encoding="utf-8", newline="\n") as g:
            g.write("".join("%d %s\n" % (n, B.texto(b)) for _, n, b in ls))
        o = ["; Back to the Future (Pony, 1986; programa de Data West) para MSX2, en dos discos: %s, %d lineas" % (QUE[p], len(ls)),
             "; Es el fichero %s. El mismo programa, solo en texto: src/%s.bas. Generado por tools/programa.py" % (p, f), ";",
             "; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.", ";"]
        if p != "AUTOEXEC.BAS":
            o.append("; LAS VARIABLES (el BASIC solo mira las dos primeras letras)")
            vs = set().union(*(variables(B.texto(b)) for _, _, b in ls))
            o += [";   %-4s %s" % (v, llano(VARIABLES[v][0])) for v in sorted(vs)]
        o += ["", "\torg 0%04xh" % (B.INICIO - 1), "\tdefb 0ffh\t\t;8000   la marca de programa guardado; en la memoria no se queda", ""]
        dicho = None
        ts = {}
        for q, n, t in T.textos():
            if q == p:
                ts.setdefault(n, []).append(t)
        for a, n, b in ls:
            e = explica(p, n)
            if e != dicho:
                o += ["", "; %s" % llano(e)]
                dicho = e
            o.append("l%d:\tdefw l%d_fin,%d\t\t;%04x   %d" % (n, n, n, a, n))
            for i, z, t in B.ordenes(b):
                for j in range(i, z, 24):
                    o.append("\tdefb %s\t;%04x%s" % (",".join("0%02xh" % x for x in b[j:min(z, j + 24)]), a + 4 + j, "   " + t if j == i else ""))
            o += ["\tdefb 000h", "l%d_fin:" % n]
            if n not in (60,):
                o += [";     %s" % llano(tr[t][0]) for t in ts.get(n, []) if not t.isdigit() and tr[t][0] != t]
        fin = ls[-1][0] + 5 + len(ls[-1][2])
        o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % fin]
        cola = B.leido(p)[fin + 2 - B.INICIO:]
        if cola:
            o.append("\tdefb %s\t;%04x   lo que sobra en el fichero" % (",".join("0%02xh" % x for x in cola), fin + 2))
        o.append("")
        with open(os.path.join(RAIZ, "src", f + ".asm"), "w", encoding="utf-8", newline="\n") as g:
            g.write("\n".join(o))
        print("  src/%s.bas: %d lineas; src/%s.asm: %d renglones; cola de %d bytes" % (f, len(ls), f, len(o), len(cola)))


def comprueba():
    mal, vs = [], set()
    for p, f in FICHERO.items():
        ls = lineas(p)
        ns = {n for _, n, _ in ls}
        with open(os.path.join(RAIZ, "src", f + ".bas"), encoding="utf-8") as g:
            if not B.leido(p).startswith(B.programa(g.read())):
                mal.append("%s.bas no da los bytes del disco" % f)
        mal += ["%s %d sin explicar" % (p, n) for n in sorted(ns) for i in (0, 1) if not explica(p, n, i)]
        s = [(n, d) for _, n, b in ls for d in saltos(B.texto(b))]
        mal += ["%s %d salta a la %d, que no existe" % (p, n, d) for n, d in s if d not in ns]
        vs |= set().union(*(variables(B.texto(b)) for _, _, b in ls))
        print("  %-12s %3d lineas, todas explicadas; %d saltos, %d ordenes" % (p, len(ls), len(s), sum(len(B.ordenes(b)) for _, _, b in ls)))
    for q, a, b, _, _ in NOTAS:
        ns = {n for _, n, _ in lineas(q)}
        if not {a, b} & ns:
            mal.append("nota de lineas que no existen: %s %d-%d" % (q, a, b))
    mal += ["variable %s sin explicar" % v for v in sorted(vs - set(VARIABLES))] + ["variable %s que no se usa" % v for v in sorted(set(VARIABLES) - vs)]
    print("  variables: %d" % len(vs))
    for k in D.DISCOS:
        d = D.abre(k)
        s = {"arranque": 512, "las dos FAT": 2048, "directorio": 3584}
        colas = 0
        for n, largo, cad, _ in d.fichas:
            q = "dibujos" if n.startswith("PIC") else n
            s[q] = s.get(q, 0) + largo
            colas += len(cad) * D.TROZO - largo
        s["finales de cluster, detras de los ficheros"] = colas
        s["clusters libres, todos a 0xE5"] = sum(len(b) for _, b in d.libres())
        print("  disco %d" % k)
        for q, v in s.items():
            print("    %-46s %6d" % (q, v))
        print("    %-46s %6d de %d" % ("total", sum(s.values()), len(d.b)))
        if sum(s.values()) != len(d.b) or any(set(b) != {0xE5} for _, b in d.libres()):
            mal.append("no cuadra el disco %d" % k)
    for m in mal:
        print("  MAL: " + m)
    print("  OK: ni una linea ni un byte de los discos sin explicar" if not mal else "  %d fallos" % len(mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(comprueba() if sys.argv[1:] == ["comprueba"] else genera())
