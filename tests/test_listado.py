"""Lo que se puede comprobar leyendo los discos, sin emulador, numpy ni PIL. Hace falta haber hecho `make listado`."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import arregla as A  # noqa: E402
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import modelo as M  # noqa: E402
import programa as P  # noqa: E402
import textos as T  # noqa: E402


class Discos(unittest.TestCase):
    def test_son_de_una_cara_y_no_sobra_nada(self):
        for n in (1, 2):
            d = D.abre(n)
            self.assertEqual((len(d.b), len(d.cara2)), (368640, 368640))
            self.assertEqual({bytes(set(b)) for _, b in d.libres()}, {b"\xe5"})
            for _, _, cad, _ in d.fichas:
                self.assertEqual(cad, list(range(cad[0], cad[0] + len(cad))))

    def test_el_titulo_es_el_primer_fichero(self):
        """AUTOEXEC lo pide por su sector: el 12."""
        self.assertEqual((D.abre(1).fichas[0][0], D.DATOS // 512), ("PIC0", 12))

    def test_la_marca_del_candado(self):
        s = [D.abre(n).b[10 * 512:11 * 512] for n in (1, 2)]
        self.assertEqual((s[0][0], s[0][0x100], s[0][0x1FF]), (0xF5, 0xF6, 0xF7))
        self.assertEqual(set(s[1]), {0})

    def test_el_sector_malo(self):
        """En los volcados que circulan, el sector 93 del disco 2, en mitad del PIC34, es una copia del 84. El nuestro esta arreglado."""
        with open(os.path.join(RAIZ, D.DISCOS[2]), "rb") as f:
            bien = f.read()
        mal = A.estropea(bien)
        self.assertEqual((hashlib.sha256(bien).hexdigest(), hashlib.sha256(mal).hexdigest()), (A.BUENO, A.MALO))
        self.assertEqual(A.con(mal, A.SECTOR), bien)
        self.assertLess(F.pic(34, 2)[4], 6)
        self.assertGreater(F.pic(34, crudo=D.Disco(mal).lee("PIC34"))[4], 6)
        b = D.Disco(mal).b
        rep = {}
        for i in range(720):
            rep.setdefault(b[i * 512:i * 512 + 512], []).append(i)
        self.assertEqual([v for k, v in rep.items() if len(v) > 1 and len(set(k)) > 1], [[1, 3], [84, 93]])
        c = next(f for f in D.abre(2).fichas if f[0] == "PIC34")[2][0]
        self.assertEqual((D.DATOS + (c - 2) * D.TROZO) // 512 + 3, 93)

    def test_las_colas_son_copias(self):
        """Lo que hay detras del final de cada fichero, en su ultimo sector con datos, ya estaba en otro sitio; menos en SAVE."""
        nuevas = []
        img = [D.abre(1).b, D.abre(2).b]
        for n in (1, 2):
            d = D.abre(n)
            for f, largo, cad, _ in d.fichas:
                p = D.DATOS + (cad[0] - 2) * D.TROZO + largo
                o, q = p % 512, (p // 512 + 1) * 512
                if o and not any(x[s * 512 + o:s * 512 + 512] == d.b[p:q] for k, x in enumerate(img) for s in range(720) if (k + 1, s) != (n, p // 512)):
                    nuevas.append(f)
        self.assertEqual(nuevas, ["SAVE"])

    def test_la_partida_que_trae(self):
        s = D.lee("SAVE")
        self.assertEqual((s[:5], s[-1]), (b"BTTFb", 0x1A))
        v = dict(zip(M.VARS, map(int, s[5:-1].split())))
        self.assertEqual({k for k, x in v.items() if x} | {v["SC"]}, {"EI", "SC", "TU", "VD", "TT", 19})


class Dibujos(unittest.TestCase):
    def test_todos(self):
        self.assertEqual(len(F.dibujos()), 59)
        for d, n in F.dibujos():
            an, al, f, p, sobra = F.pic(n, d)
            self.assertEqual((an, al in (110, 111)) if n else (an, al), (377, True) if n else (495, 145))
            self.assertLess(max(f), 8)
            self.assertLess(sobra, 6)
            self.assertLessEqual(len(D.lee("PIC%d" % n, d)) - p, 256)

    def test_repetidos(self):
        """PIC8 y PIC10 estan en los dos discos con los mismos puntos."""
        for n in (8, 10):
            self.assertEqual(F.pic(n, 1)[:3], F.pic(n, 2)[:3])

    def test_se_piden_todos_y_estan_todos(self):
        pide = {0}
        for p in M.PROG:
            for t in M.PROG[p].txt:
                pide |= {int(x) for x in re.findall(r"PN=(\d+)", t)}
        self.assertEqual(pide, {n for _, n in F.dibujos()})
        self.assertEqual(sorted(set(range(62)) - pide), [20, 32, 43, 48, 58])


class Programas(unittest.TestCase):
    def test_ida_y_vuelta(self):
        for p in B.PROGRAMAS:
            for _, n, b in B.lineas(B.leido(p))[0]:
                self.assertEqual(B.tokeniza(B.texto(b)), b, (p, n))

    def test_cuantas_lineas(self):
        self.assertEqual([len(B.lineas(B.leido(p))[0]) for p in B.PROGRAMAS], [55, 360, 243, 300])

    def test_todo_explicado(self):
        self.assertEqual(P.comprueba(), 0)

    def test_autoexec_no_reparte(self):
        """La linea que daria valor a SC es un comentario, y nadie mas la toca."""
        t = dict((n, B.texto(b)) for _, n, b in B.lineas(B.leido("AUTOEXEC.BAS"))[0])
        self.assertTrue(t[200].startswith("'") and "SC=VR(7)" in t[200])
        self.assertFalse([n for n, x in t.items() if not x.startswith("'") and re.search(r"\bSC=", x)])

    def test_no_hay_musica(self):
        for p in B.PROGRAMAS:
            x = [t for _, _, b in B.lineas(B.leido(p))[0] for _, _, t in B.trozos(b)]
            self.assertFalse({"PLAY", "SOUND"} & set(x))
            self.assertEqual(x.count("BEEP"), 0 if p == "AUTOEXEC.BAS" else 1)


class Textos(unittest.TestCase):
    def test_traducidos(self):
        self.assertEqual(T.comprueba(), 0)
        for j, (es, en) in T.traducciones().items():
            self.assertTrue(es and en, j)
            self.assertFalse(re.search("[ぁ-んァ-ヶ]", es + en), j)

    def test_caben(self):
        """Ningun texto pasa de seis renglones de 40."""
        self.assertLessEqual(max(len(T.renglones(t, p)) for p, n, t in T.crudos()), 6)


class Aventura(unittest.TestCase):
    """Con tools/modelo.py, que tests/test_juego.py compara con el juego de verdad."""
    FINAL = {"buena": "すると くるまは", "atajo": "すると くるまは", "final_2": "ぼくはつい9じかん", "doc_muere": "ぼくはつい9じかん", "final_3": "めを さますと",
             "final_4": "ぼくのからだは", "final_4_padre": "ぼくのからだは", "villa_torre": "「ナンバー2だ", "villa_conversor": "「ナンバー2だ", "cabina": "「ナンバー2だ"}

    @classmethod
    def setUpClass(cls):
        with open(os.path.join(RAIZ, "tools", "partidas.json"), encoding="utf-8") as f:
            cls.p = json.load(f)

    def test_los_cinco_finales(self):
        self.assertEqual(set(self.p), set(self.FINAL))
        for n, x in self.p.items():
            t = [d[3] for d in M.Juego().juega(x["pasos"][1:]).diario if d[0] == "texto" and not d[3].startswith("スペース")]
            self.assertTrue(t[-2].startswith(self.FINAL[n]), (n, t[-2]))

    def test_el_atajo_se_salta_el_baile(self):
        esc = {d[2] for d in M.Juego().juega(self.p["atajo"]["pasos"][1:]).diario}
        self.assertFalse(esc & {38, 41, 42, 43, 44, 45, 46})

    def test_el_poster(self):
        """Sin mirar el poster, la orden de ir no hace ni dice nada."""
        p = self.p["buena"]["pasos"]
        g = M.Juego().juega(p[1:p.index("ポスター") - 1])
        a = len(g.diario)
        g.decide(g.pide[1].index("いく"))
        g.anda()
        self.assertEqual([d[0] for d in g.diario[a:]], ["elige"])

    def test_la_tolerancia_del_baile(self):
        """Con dos puntos malos se pasa la escena 44; con tres, no."""
        p = self.p["final_4"]["pasos"]
        q = p[:]
        q[q.index("にげる")] = "なぐりかかる"
        g = M.Juego().juega(q[1:])
        self.assertEqual((g.v["BF"], g.v["SC"], g.pide[0]), (2, 45, "sino"))


if __name__ == "__main__":
    unittest.main()
