"""Los listados de las dos cintas: nombre -> (cara, bloque, desde, hasta, org).

La cara A trae el cargador en BASIC y tres BIN: pa (la pantalla de carga, con la biblioteca y las letras que luego usa el juego), ju (el
juego) y A (la primera fase). La cara B, otros dos: b y c, las fases segunda y tercera. Las fases dicen en su cabecera que van a 0x88B8,
pero el juego no hace caso: las lee el mismo y las deja en 0x4268, en la RAM de la pagina 1, y ahi va su listado.
desde y hasta son posiciones dentro del fichero, sin contar la cabecera de seis bytes.
"""
MODULOS = {
    "pantalla": ("a", 7,  0, None, 0xB3B0),
    "juego":    ("a", 9,  0, None, 0x88B8),
    "fase1":    ("a", 11, 0, None, 0x4268),
    "fase2":    ("b", 5,  0, None, 0x4268),
    "fase3":    ("b", 7,  0, None, 0x4268),
}
# Los BIN de cada cara: nombre en la cinta, carga, fin, arranque y los listados que lo forman.
FICHEROS = {
    "a": [("pa    ", 0xB3B0, 0xDEA8, 0xCF08, ["pantalla"]), ("ju    ", 0x88B8, 0xD098, 0x9C40, ["juego"]),
          ("A     ", 0x88B8, 0xC512, 0x88B8, ["fase1"])],
    "b": [("b     ", 0x88B8, 0xC350, 0x88B8, ["fase2"]), ("c     ", 0x88B8, 0xC350, 0x88B8, ["fase3"])],
}
BASIC = {"a": b"mega  "}                                       # la cara B no tiene cargador
SHA = {"a": "b7f8789bbb28136533834927f893e449e5a2a4cc4acc404bc181c9651ba63d4b",
       "b": "9b3365f723433c233e5db2dfd52a56590c9341695b183142b6b548d97b4ce75f"}
