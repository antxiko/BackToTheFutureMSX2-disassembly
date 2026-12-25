"""El juego de verdad, ejecutado con sus teclas en el MSX2 emulado: hacen falta las tres ROM (tools/maquina.py). Tarda unos minutos.

Las 91 partidas de tools/recorridos.json, enteras, las compara `python tools/coteja.py`; aqui van las de los finales y una muestra."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja as C  # noqa: E402
import disco as D  # noqa: E402
import maquina as M  # noqa: E402
import modelo  # noqa: E402
import pruebas as Q  # noqa: E402
from partida import PARTIDAS, Partida  # noqa: E402


class Partidas(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.m = M.Maquina()
        cls.cero = cls.m.guarda()

    def coteja(self, pasos):
        self.m.repon(self.cero)
        n, mal, d, g, _, _ = C.coteja(pasos, self.m)
        self.assertEqual((mal, d), ([], True))
        return n

    def test_los_finales(self):
        """Cada pantalla, igual punto por punto que la dibujada desde los discos; y cada texto, dibujo y respuesta."""
        n = {k: self.coteja(x["pasos"][1:]) for k, x in PARTIDAS.items()}
        print("\n    pantallas comparadas:", n, sum(n.values()))
        self.assertGreater(min(n.values()), 90)

    def test_muestra_de_los_recorridos(self):
        n = sum(self.coteja(p) for p in C.RECORRIDOS[::9])
        print("\n    pantallas comparadas:", n)
        self.assertGreater(n, 700)

    def test_no_suena_nada(self):
        self.m.repon(self.cero)
        g = Partida(PARTIDAS["buena"]["pasos"], m=self.m)
        otras = []
        g.al_esperar = lambda g, q: otras.extend((r, v) for _, r, v in g.m.sonidos() if r < 14) if g.m.programa != "AUTOEXEC.BAS" else g.m.sonidos()
        self.assertEqual(g.juega(), "fin")
        self.assertEqual(otras, [])


class LoDemas(unittest.TestCase):
    def test_el_candado(self):
        self.assertEqual(Q.candado(), 0xDC4C)

    def test_grabar_y_seguir(self):
        for sc in Q.CON_SAVE[::4]:
            with self.subTest(escena=sc):
                d, vr, mot, _ = Q.graba(sc)
                v = [int(x) for x in Q.fichero_save(d[1])[5:-1].split()]
                self.assertEqual(v[:7] + v[8:], vr[:7] + vr[8:] + mot)
                n, k, mal, _, _ = Q.sigue(d, v[:14], v[14:])
                self.assertEqual((n, mal), (k, []))

    def test_el_telefono_vuelve_a_sonar(self):
        """Se deja pasar la llamada de noche, que quita la camara y el final bueno; se graba, se apaga, se sigue, y suena otra vez."""
        p = PARTIDAS["buena"]["pasos"][:5] + ["なにもしない", "SAVE"]
        g = Partida(p)
        g.juega()
        self.assertEqual((g.m.valor("SC"), g.m.valor("NA"), g.m.valor("VD")), (6, 2, 0))
        h = Partida(["si", "とる", "でんわ"], m=M.Maquina({n: g.m.imagen(n) for n in (1, 2)}))
        h.juega()
        self.assertEqual((h.m.valor("NA"), h.m.valor("VD")), (2, 1))

    def test_un_save_ajeno(self):
        p, _, n, s, _ = Q.save_ajeno()
        self.assertEqual(p, "NO1")
        self.assertGreater(n, 90)

    def test_sin_disco_no_dice_nada(self):
        """El MSX da el error 70 y el programa espera el 69: pita y solo pide la barra. Al volver el disco, sigue."""
        dice, pitidos, r, sc = Q.sin_disco()
        self.assertEqual((set(dice), pitidos, r, sc), ({"スペース・キーを おしてください"}, 3, "falta una orden", 3))

    def test_otro_disco(self):
        r, dice, sc = Q.otro_disco()
        self.assertTrue(dice[0].startswith("ディスケットが ちがいます"))
        self.assertEqual((r, sc), ("falta una orden", 20))

    def test_disco_protegido(self):
        r, t, igual = Q.protegido()
        self.assertTrue(igual and "ライトプロテクト" in t)


if __name__ == "__main__":
    unittest.main()
