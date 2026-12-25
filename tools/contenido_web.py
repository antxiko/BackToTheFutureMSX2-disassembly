#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Back to the Future (MSX2)'
EDITOR = 'Pony / Data West'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/BackToTheFutureMSX2-disassembly'
SHA1 = 'b5c0612860f6f0f3bcf3d515384c6f45c4d35e3a'
TAM = 334
CODIGO = 296
DATOS = 38
RUTINAS = 11
INSTRUCCIONES = 169
COMENTARIOS = 88


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Back to the Future (MSX2)</em> es un juego de Pony de 1986, programado por Data West, basado en la pel&iacute;cula '
       'de Universal, para MSX. Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de '
       'preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': "<em>Back to the Future (MSX2)</em> is a 1986 Pony, programmed by Data West and based on Universal's film, game for the "
       'MSX. All rights in the game remain with their holders. This is preservation, study and documentation work, and the image '
       'of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Back to the Future (MSX2) - desensamblado comentado',
        'claim': 'La pel&iacute;cula, en una aventura de texto en japon&eacute;s. Aqu&iacute; est&aacute; <b>entera y '
                 'traducida</b>, con la soluci&oacute;n y los cinco finales. Y sus secretos: <b>un atajo que se salta ocho '
                 'escenas</b> y acaba bien, <b>un final que no es de la pel&iacute;cula</b>, y un candado que cuelga las copias '
                 'sin decir nada.',
        'ficha': ['Pony - <b>(c) 1986</b>',
                  'programa de <b>Data West</b>',
                  '<b>dos disquetes</b>, en BASIC',
                  '<b>MSX2</b>',
                  'Volcado <b>b5c06128...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de los disquetes</b> o '
                 'de <b>ejecutarlos</b> en un emulador nuestro. Es otro juego que el <b>cartucho de 1985</b>, que tambi&eacute;n '
                 'est&aacute; en la serie.'},
 'en': {'titulo': 'Back to the Future (MSX2) - commented disassembly',
        'claim': 'The film, as a text adventure in Japanese. Here it is <b>whole and translated</b>, with the solution and the '
                 'five endings. And its secrets: <b>a shortcut that skips eight scenes</b> and ends well, <b>an ending that is '
                 'not in the film</b>, and a lock that hangs copies without a word.',
        'ficha': ['Pony - <b>(c) 1986</b>',
                  'program by <b>Data West</b>',
                  '<b>two disks</b>, in BASIC',
                  '<b>MSX2</b>',
                  'Dump <b>b5c06128...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the disks' own "
                 'data</b> or from <b>running them</b> on an emulator of ours. It is a different game from the <b>1985 '
                 'cartridge</b>, which is in the series too.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is, how you play and what decides the ending',
   'qu&eacute; es, c&oacute;mo se juega y qu&eacute; decide el final'),
  ('THE-SCENES.html',
   'LAS-ESCENAS.html',
   'The scenes',
   'Las escenas',
   'all of them, in order, with their picture',
   'todas, en orden, con su dibujo'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'what to choose, step by step, to reach the good ending',
   'qu&eacute; elegir, paso a paso, para llegar al final bueno'),
  ('THE-ENDINGS.html',
   'LOS-FINALES.html',
   'The endings',
   'Los finales',
   'the five, and how to reach each one',
   'los cinco, y c&oacute;mo se llega a cada uno'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'all 57, and how they are stored',
   'los 57, y c&oacute;mo est&aacute;n guardados'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'there is none, except one', 'no hay, salvo uno'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all 697, in Japanese and translated',
   'los 697, en japon&eacute;s y traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the shortcut, the lock, the missed call and the damaged dump',
   'el atajo, el candado, la llamada perdida y el volcado da&ntilde;ado')],
 [('THE-PROGRAM.html',
   'EL-PROGRAMA.html',
   'The program',
   'El programa',
   'the 958 lines of BASIC, explained piece by piece',
   'las 958 l&iacute;neas de BASIC, explicadas por trozos'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the disks, the figures and the memory',
   'rehacer los disquetes, las cifras y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_titulo.png'
