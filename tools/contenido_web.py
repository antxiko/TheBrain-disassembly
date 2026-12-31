#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'The Brain'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/TheBrain-disassembly'
SHA1 = '208ce6cbff7402bfe52b1062e6b10ae09c0a3179'
TAM = 16384
CODIGO = 14994
DATOS = 1390
RUTINAS = 13
INSTRUCCIONES = 495
COMENTARIOS = 495


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>The Brain</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>The Brain</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'The Brain - desensamblado comentado',
        'claim': 'Un juego de memoria con m&uacute;sica: repite las casillas que se encienden, <b>de tres a ocho</b> y con '
                 '<b>hasta seis jugadores</b>. Es <b>todo BASIC</b>, sin c&oacute;digo m&aacute;quina, y al pasar de 10.000 '
                 'puntos <b>se puede ganar</b>.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'de <b>H. Nagahara</b>',
                  'm&uacute;sica de <b>M. Ohkuma</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>208ce6cb...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'The Brain - commented disassembly',
        'claim': 'A memory game with music: repeat the cells that light up, <b>three to eight</b> of them, with <b>up to six '
                 'players</b>. It is <b>all BASIC</b>, with no machine code, and past 10,000 points <b>you can win</b>.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'by <b>H. Nagahara</b>',
                  'music by <b>M. Ohkuma</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Dump <b>208ce6cb...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'controls, points, one player and several',
   'mandos, puntos, uno solo y varios'),
  ('THE-BOARDS.html',
   'LOS-TABLEROS.html',
   'The boards',
   'Los tableros',
   'the six, from 3 to 8 cells',
   'los seis, de 3 a 8 casillas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the eight notes and the ending, in MP3',
   'las ocho notas y el final, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'the instructions, translated',
   'las instrucciones, traducidas')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'how to win, and what was left inside',
   'c&oacute;mo se gana, y lo que se qued&oacute; dentro')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
