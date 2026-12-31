#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Meganova'
EDITOR = 'Dinamic'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/Meganova-disassembly'
SHA1 = '8af2d72a33c0c35b20eb77a2ad6604c97fdaf05b'
TAM = 74855
CODIGO = 11882
DATOS = 62973
RUTINAS = 678
INSTRUCCIONES = 5599
COMENTARIOS = 2970


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Meganova</em> es un juego de Dinamic de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Meganova</em> is a 1988 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Meganova - desensamblado comentado',
        'claim': 'Tres fases que avanzan solas. Aqu&iacute; est&aacute;n <b>los tres mapas</b>, cada patrulla en su sitio y las '
                 'fases <b>jugadas de principio a fin</b>. Y sus secretos: sitios con nombre <b>escrito al rev&eacute;s</b>, '
                 'claves que valen sin ser la clave y un guardi&aacute;n que, si se escapa, <b>deja el juego sin salida</b>.',
        'ficha': ['Dinamic - <b>(c) 1988</b>',
                  'programa de <b>Antonio Ruiz</b>',
                  'gr&aacute;ficos de <b>Roberto Herrera</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>8af2d72a...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Meganova - commented disassembly',
        'claim': 'Three stages that move by themselves. Here are <b>the three maps</b>, each patrol in its place and the stages '
                 '<b>played from beginning to end</b>. And its secrets: places whose names are <b>written backwards</b>, codes '
                 'that work without being the code and a guardian that, if it gets away, <b>leaves the game with no way out</b>.',
        'ficha': ['Dinamic - <b>(c) 1988</b>',
                  'program by <b>Antonio Ruiz</b>',
                  'graphics by <b>Roberto Herrera</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>8af2d72a...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the capsules and the lives',
   'las teclas, las c&aacute;psulas y las vidas'),
  ('THE-STAGES.html',
   'LAS-FASES.html',
   'The stages',
   'Las fases',
   'the three maps, and each stage played in full',
   'los tres mapas, y cada fase jugada entera'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the ship, the enemies and the pieces of the background',
   'la nave, los enemigos y las piezas del fondo'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   "the menu's song and five effects, in MP3",
   'la canci&oacute;n del men&uacute; y cinco efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'names backwards, six codes and the guardian that gets away',
   'nombres al rev&eacute;s, seis claves y el guardi&aacute;n que se escapa')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tapes, the program and a stage made of lists',
   'las cintas, el programa y una fase hecha de listas')]]

VIEJAS = {}

LOGOTIPO = 'rotulo_meganova.png'
