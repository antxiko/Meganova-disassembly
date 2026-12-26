; ==========================================================================
; MEGANOVA - MSX (Dinamic) - pa: la pantalla de carga, la biblioteca y las letras (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b3b0


; ----------------------------------------------------------------------
; DATOS dibujo: 6.144 bytes: los 256 x 192 puntos, linea a linea, 32 bytes
;   cada una
;   0xb3b0..0xcbb0  (6144 bytes)

; ----------------------------------------------------------------------
; ===== LA PANTALLA DE CARGA =====
; ----------------------------------------------------------------------
DATA_dibujo:
	defb 000h,000h,000h,000h,000h,0f3h,000h,000h,000h,000h,000h,000h,010h,000h,000h,008h,000h,000h,000h,00fh,0cfh,000h,000h,000h,000h,007h,0f8h,07fh,0ffh,0ffh,0f0h,000h	; b3b0  ................................
	defb 000h,000h,000h,000h,071h,00ch,098h,0c0h,000h,000h,000h,000h,000h,000h,000h,014h,000h,000h,000h,000h,0f3h,0f8h,000h,000h,000h,00fh,0f8h,0ffh,0ffh,0ffh,0f0h,000h	; b3d0  ....q...........................
	defb 000h,000h,000h,000h,08ah,043h,061h,0ach,000h,000h,000h,000h,000h,000h,000h,028h,000h,000h,000h,000h,01dh,08fh,0c0h,000h,000h,00fh,0f0h,0ffh,0ffh,0ffh,0e0h,000h	; b3f0  .....Ca........(................
	defb 000h,000h,000h,003h,0a4h,0e2h,00bh,00bh,000h,000h,000h,000h,000h,000h,000h,048h,000h,000h,000h,000h,006h,0f1h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b410  ...............H................
	defb 000h,000h,000h,006h,0deh,03ch,08ch,01fh,000h,000h,000h,000h,000h,000h,000h,090h,0b0h,0cbh,000h,000h,003h,07ch,0f8h,000h,000h,000h,03fh,00fh,0ffh,0ffh,0feh,000h	; b430  .....<...............|....?.....
	defb 000h,000h,000h,00ch,008h,00ah,09ch,0bfh,000h,000h,000h,000h,000h,000h,001h,030h,000h,000h,000h,000h,001h,0aeh,0fch,000h,000h,000h,07fh,01fh,0ffh,0ffh,0feh,000h	; b450  ...............0................
	defb 000h,000h,000h,011h,004h,0e5h,01eh,0feh,000h,000h,000h,000h,000h,000h,002h,050h,000h,000h,000h,000h,001h,03fh,0fch,000h,000h,000h,07eh,01fh,0ffh,0ffh,0fch,000h	; b470  ...............P.....?....~.....
	defb 000h,000h,000h,02ah,09fh,0f2h,0bfh,0feh,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,080h,000h,0d7h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b490  ...*........... ................
	defb 000h,000h,000h,023h,0ebh,0f9h,03fh,0feh,000h,000h,000h,000h,000h,004h,004h,0e0h,000h,000h,000h,000h,000h,06fh,0ffh,000h,000h,000h,00fh,0ffh,0ffh,0ffh,0ffh,000h	; b4b0  ...#..?..............o..........
	defb 000h,000h,000h,021h,05fh,0f4h,0bfh,0feh,000h,000h,000h,000h,000h,000h,009h,060h,000h,000h,000h,000h,000h,06ah,0ffh,080h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,000h	; b4d0  ...!_..........`.....j..........
	defb 000h,000h,000h,004h,0eeh,0f9h,03dh,07ch,000h,000h,000h,000h,000h,000h,013h,0c0h,000h,000h,000h,000h,000h,035h,07fh,0c0h,000h,000h,01fh,0ffh,0ffh,0ffh,0feh,000h	; b4f0  ......=|.............5..........
	defb 000h,000h,000h,026h,0ffh,0feh,0beh,02ch,000h,000h,000h,000h,000h,000h,001h,0c0h,000h,000h,000h,000h,000h,01bh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; b510  ...&...,........................
	defb 000h,000h,000h,003h,0bfh,0feh,06fh,08ch,000h,000h,000h,000h,000h,000h,026h,080h,000h,000h,000h,000h,000h,012h,0ffh,0e0h,001h,0e1h,0ffh,0ffh,0ffh,0ffh,0fch,000h	; b530  ......o.......&.................
	defb 000h,000h,000h,013h,0fbh,0fch,0cfh,04ch,000h,000h,000h,000h,000h,000h,043h,080h,000h,000h,000h,000h,000h,00dh,0bfh,0f0h,003h,0e3h,0ffh,0ffh,0ffh,0ffh,0fch,000h	; b550  .......L......C.................
	defb 000h,000h,000h,012h,07fh,0f9h,0efh,0d8h,000h,000h,000h,000h,000h,000h,08fh,000h,000h,000h,000h,000h,000h,006h,0ffh,0f8h,003h,0c3h,0ffh,0ffh,0ffh,0ffh,0f8h,000h	; b570  ................................
	defb 000h,000h,000h,000h,0dfh,0fch,0ebh,0b0h,000h,000h,000h,000h,000h,000h,01bh,000h,000h,000h,000h,000h,000h,004h,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................................
	defb 000h,000h,000h,009h,0ffh,0fch,0f7h,040h,000h,000h,000h,000h,000h,001h,00eh,000h,000h,000h,000h,000h,000h,003h,05fh,0fch,000h,000h,01eh,01fh,0ffh,0ffh,0e0h,000h	; b5b0  .......@.............._.........
	defb 000h,000h,000h,004h,09fh,0f8h,0ffh,088h,000h,000h,000h,000h,000h,002h,056h,000h,000h,000h,000h,000h,000h,001h,0b7h,0feh,000h,000h,03eh,03fh,0ffh,0ffh,0e0h,000h	; b5d0  ..............V...........>?....
	defb 000h,000h,000h,000h,07bh,0f2h,0ffh,038h,000h,000h,000h,000h,000h,004h,03ch,011h,000h,000h,000h,000h,000h,001h,03fh,0ffh,000h,000h,03ch,03fh,0ffh,0ffh,0c0h,000h	; b5f0  ....{..8......<.......?...<?....
	defb 000h,000h,000h,004h,0bfh,0fbh,0feh,078h,000h,000h,000h,000h,000h,000h,0dch,000h,000h,000h,000h,000h,000h,000h,0d7h,0ffh,080h,000h,000h,000h,000h,000h,000h,000h	; b610  .......x........................
	defb 000h,000h,000h,000h,0f3h,0f3h,0fdh,07ch,000h,000h,000h,000h,000h,008h,07ch,000h,000h,000h,000h,000h,000h,000h,06dh,0ffh,0c0h,070h,0ffh,0ffh,0ffh,0feh,000h,000h	; b630  .......|......|.......m..p......
	defb 000h,000h,000h,009h,0efh,0e3h,0edh,0bch,000h,038h,000h,000h,000h,013h,078h,000h,000h,000h,000h,000h,000h,000h,04fh,0ffh,0c0h,0f1h,0ffh,0ffh,0ffh,0feh,000h,000h	; b650  .........8....x.......O.........
	defb 000h,000h,000h,000h,07fh,0f7h,0f3h,0bch,000h,044h,000h,000h,000h,021h,0d8h,000h,000h,020h,000h,000h,000h,000h,035h,0ffh,0e0h,0e1h,0ffh,0ffh,0ffh,0fch,000h,000h	; b670  .........D...!... ....5.........
	defb 000h,000h,000h,009h,067h,0e7h,0ffh,0f8h,000h,0d2h,000h,000h,000h,004h,070h,000h,000h,000h,000h,000h,000h,000h,01bh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h	; b690  ....g.........p.................
	defb 000h,000h,000h,013h,0f7h,0efh,0ffh,0f8h,000h,073h,000h,000h,000h,045h,0f0h,000h,000h,000h,000h,000h,000h,000h,012h,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h	; b6b0  .........s...E..................
	defb 000h,000h,000h,011h,0bfh,0c7h,0ffh,0f8h,000h,019h,000h,000h,000h,002h,0e0h,000h,00ch,000h,00ch,000h,000h,000h,00dh,07fh,0f8h,000h,000h,000h,000h,000h,000h,000h	; b6d0  ................................
	defb 000h,000h,000h,000h,0fdh,0d3h,0ffh,0f8h,002h,0d3h,080h,000h,001h,01bh,0e0h,000h,000h,000h,000h,000h,000h,000h,006h,0dfh,0fch,000h,000h,000h,000h,000h,000h,000h	; b6f0  ................................
	defb 000h,000h,000h,027h,0fah,0fbh,0ffh,0f0h,002h,076h,080h,000h,000h,04bh,0c0h,000h,000h,000h,000h,000h,000h,000h,004h,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h	; b710  ...'.....v...K..................
	defb 000h,000h,000h,022h,0dfh,0e3h,0ffh,0f0h,000h,01fh,0c0h,000h,002h,027h,0c0h,000h,000h,000h,000h,000h,000h,000h,003h,05fh,0feh,000h,000h,000h,000h,000h,000h,000h	; b730  ...".........'........._........
	defb 000h,000h,000h,00bh,0ffh,0dbh,0ffh,0f0h,001h,045h,0c0h,000h,004h,03ah,080h,000h,000h,000h,000h,000h,000h,000h,001h,0bfh,0ffh,000h,000h,000h,000h,000h,000h,000h	; b750  .........E...:..................
	defb 000h,000h,000h,05dh,0ffh,0f1h,0ffh,0f0h,001h,037h,060h,000h,000h,097h,080h,000h,000h,000h,000h,000h,000h,000h,001h,02bh,0ffh,080h,000h,000h,000h,000h,000h,000h	; b770  ...].....7`............+........
	defb 000h,000h,000h,007h,07eh,0e4h,0bfh,0f0h,000h,02bh,0f0h,000h,008h,05fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d7h,0ffh,0c0h,000h,000h,000h,000h,000h,000h	; b790  ....~....+..._..................
	defb 000h,000h,000h,02fh,07eh,0eeh,07fh,0f0h,000h,095h,0d0h,000h,011h,0afh,000h,000h,000h,000h,000h,020h,000h,000h,000h,06dh,0ffh,0c0h,000h,000h,000h,000h,000h,000h	; b7b0  .../~.............. ...m........
	defb 000h,000h,001h,013h,0ffh,0ceh,0ffh,0e0h,000h,013h,078h,000h,004h,07bh,000h,000h,000h,00ch,000h,000h,000h,000h,000h,04bh,0ffh,0e0h,000h,000h,000h,000h,000h,000h	; b7d0  ..........x..{.........K........
	defb 000h,000h,002h,045h,0ffh,0dfh,0ffh,0e0h,000h,0adh,0f8h,000h,021h,0beh,000h,000h,000h,000h,000h,000h,000h,000h,000h,035h,0ffh,0f0h,000h,000h,000h,000h,000h,000h	; b7f0  ...E........!..........5........
	defb 000h,000h,002h,02fh,0cfh,0dfh,0ffh,0ech,000h,004h,0b4h,000h,045h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ah,0ffh,0f8h,000h,000h,000h,000h,000h,000h	; b810  .../........E~..................
	defb 000h,000h,004h,0afh,0bfh,0dfh,0ffh,0efh,000h,049h,07eh,000h,009h,0ach,000h,000h,000h,000h,000h,00ch,001h,000h,000h,013h,0ffh,0f8h,000h,000h,000h,000h,000h,000h	; b830  .........I~.....................
	defb 000h,000h,020h,062h,07fh,09fh,0ffh,0c5h,000h,046h,0a0h,0e0h,086h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,07fh,0fch,000h,000h,000h,000h,000h,000h	; b850  .. b.....F......................
	defb 000h,003h,074h,019h,0ffh,0bfh,0ffh,0d1h,0c0h,002h,08eh,0beh,053h,0b8h,000h,000h,000h,000h,010h,000h,000h,000h,000h,006h,0bfh,0feh,000h,000h,000h,000h,000h,000h	; b870  ..t.........S...................
	defb 000h,00ah,0b4h,06dh,0ffh,0bfh,0ffh,0d3h,0c0h,028h,075h,05bh,08ch,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b890  ...m.....(u[....................
	defb 000h,03eh,078h,0bdh,0bfh,07fh,0ffh,096h,0c0h,025h,0d0h,006h,073h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,0bfh,0ffh,000h,000h,000h,000h,000h,000h	; b8b0  .>x......%..s...................
	defb 000h,029h,0f2h,02dh,0ffh,07fh,0ffh,0a3h,0c0h,016h,087h,0f0h,0d8h,0b0h,000h,000h,000h,000h,000h,000h,020h,000h,000h,011h,0ffh,0ffh,080h,000h,000h,000h,000h,000h	; b8d0  .).-................ ...........
	defb 000h,053h,0a2h,05ch,0feh,07fh,0ffh,065h,0c0h,058h,03bh,05fh,02eh,070h,000h,000h,000h,000h,000h,040h,000h,000h,000h,03bh,07fh,0ffh,0c0h,000h,000h,000h,000h,000h	; b8f0  .S.\...e.X;_.p.....@...;........
	defb 000h,0b7h,0d4h,02ah,0fch,0ffh,0feh,0c3h,080h,0a2h,0d0h,006h,0dbh,0a0h,000h,000h,000h,000h,003h,0a0h,000h,000h,0c0h,065h,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h	; b910  ...*...................e........
	defb 002h,025h,084h,03ah,07bh,0ffh,0fch,08fh,081h,04bh,001h,041h,0a7h,0c0h,000h,000h,000h,000h,034h,0c0h,000h,000h,000h,0ceh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h	; b930  .%.:{....K.A......4.............
	defb 004h,06fh,068h,0d7h,03bh,0ffh,0f1h,037h,000h,0bch,0a0h,0c2h,029h,070h,000h,000h,000h,00dh,083h,000h,080h,000h,000h,0abh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h	; b950  .oh.;..7....)p..................
	defb 008h,0ceh,088h,077h,0ffh,0fbh,066h,05eh,003h,050h,0a1h,045h,09ah,0d8h,000h,000h,001h,0b0h,01ch,000h,000h,000h,001h,05fh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h	; b970  ...w..f^.P.E..........._........
	defb 001h,05dh,009h,0bdh,0ffh,0fbh,08ch,07ch,006h,0a0h,050h,0c2h,087h,03ch,000h,000h,01ch,001h,0e0h,000h,000h,000h,003h,0aeh,0fch,0ffh,0fch,000h,000h,000h,000h,000h	; b990  .].....|..P..<..................
	defb 010h,098h,042h,0afh,0ffh,0ceh,031h,020h,005h,050h,050h,045h,001h,056h,000h,001h,060h,097h,000h,004h,000h,000h,006h,0bbh,0f3h,04fh,0fch,000h,000h,000h,000h,000h	; b9b0  ..B...1 .PPE.V..`........O......
	defb 023h,0bah,090h,0f7h,0ffh,038h,065h,0c8h,009h,0a8h,038h,0cbh,006h,0efh,000h,01ch,005h,078h,000h,000h,000h,000h,005h,05fh,0ceh,0b7h,0feh,000h,00ch,000h,000h,000h	; b9d0  #....8e...8......x....._........
	defb 001h,0f4h,0d0h,06fh,07ch,050h,08fh,01eh,003h,028h,028h,04dh,005h,035h,081h,0c0h,053h,0c0h,000h,000h,000h,000h,00eh,0bbh,0bdh,0d9h,0ffh,000h,000h,000h,000h,000h	; b9f0  ...o|P...((M.5..S...............
	defb 066h,0b4h,049h,0bfh,0f8h,0c1h,034h,03fh,00ah,014h,01ch,002h,00ah,01bh,09ch,002h,03fh,000h,000h,000h,000h,000h,018h,0efh,07ah,0aeh,0ffh,080h,000h,000h,000h,000h	; ba10  f.I...4?........?.......z.......
	defb 001h,0e9h,090h,06fh,0f2h,062h,050h,05fh,016h,00eh,003h,0dch,016h,00dh,041h,016h,0cch,000h,000h,000h,000h,020h,035h,07eh,0f7h,077h,07fh,080h,000h,000h,000h,000h	; ba30  ...o.bP_......A...... 5~.w......
	defb 04dh,069h,090h,0dbh,0f3h,08dh,061h,0ffh,005h,00bh,01ah,0d7h,048h,036h,0e9h,0d3h,070h,000h,000h,000h,000h,000h,038h,0b6h,0e9h,0cbh,0bfh,0c0h,000h,000h,000h,000h	; ba50  Mi....a.....H6..p.....8.........
	defb 087h,0ebh,082h,07fh,0d1h,01bh,0c7h,077h,052h,084h,077h,0cfh,074h,02bh,020h,04dh,0c0h,000h,000h,000h,001h,000h,000h,01eh,0e6h,03bh,0bfh,0e0h,000h,000h,000h,000h	; ba70  .......wR.w.t+ M.........;......
	defb 093h,050h,0a3h,0aeh,088h,035h,00dh,0dfh,001h,082h,0b5h,0eah,058h,059h,076h,0bfh,000h,000h,000h,000h,000h,000h,000h,006h,0f9h,0f7h,0bfh,0e0h,000h,000h,000h,000h	; ba90  .P...5......XYv.................
	defb 00fh,0d3h,021h,0f7h,0d0h,07ch,037h,00bh,021h,044h,0e3h,0ceh,0f8h,0b1h,091h,06ch,000h,000h,000h,000h,000h,01fh,03dh,081h,03eh,0efh,07fh,0f0h,000h,000h,000h,000h	; bab0  ..!..|7.!D.....l......=.>.......
	defb 099h,097h,004h,0dfh,0c0h,0b8h,0b8h,027h,028h,09dh,079h,054h,06ch,026h,0abh,0f8h,000h,000h,000h,000h,000h,0fah,0c7h,0a0h,04eh,0deh,0ffh,0f8h,000h,000h,000h,000h	; bad0  .......'(.yTl&..........N.......
	defb 047h,094h,023h,0bfh,003h,0e3h,0e3h,053h,014h,06dh,0ech,021h,08ch,0cah,0dah,0a0h,000h,000h,000h,000h,003h,0ffh,0a2h,0d6h,011h,0d9h,0ffh,0f8h,000h,000h,000h,000h	; baf0  G.#....S.m.!....................
	defb 089h,093h,001h,07fh,0cdh,08dh,08eh,0a2h,008h,0b4h,090h,004h,01dh,0f4h,049h,0c0h,000h,000h,000h,000h,007h,0edh,051h,0ebh,087h,0e7h,0ffh,0fch,000h,000h,000h,000h	; bb10  ..............I.......Q.........
	defb 0a6h,052h,024h,05bh,036h,036h,02bh,0d4h,041h,05eh,044h,048h,069h,0b4h,065h,000h,000h,000h,000h,000h,01ch,07bh,0e1h,043h,0e1h,0ffh,0ffh,0feh,000h,000h,000h,000h	; bb30  .R$[66+.A^DHi.e......{.C........
	defb 002h,0d9h,012h,08ch,0f9h,0f0h,05fh,0f8h,0a2h,073h,003h,02dh,0b3h,029h,02ch,000h,000h,000h,000h,000h,030h,01dh,050h,0eah,0f8h,07fh,0ffh,0feh,000h,000h,000h,000h	; bb50  ......_..s.-.),.....0.P.........
	defb 0a1h,0c8h,090h,031h,0aeh,0c2h,0bfh,0e8h,013h,02ch,039h,0bbh,042h,04dh,0aah,000h,000h,000h,000h,000h,020h,00bh,089h,053h,07eh,01fh,0ffh,0ffh,000h,000h,000h,000h	; bb70  ...1.....,9.BM...... ..S~.......
	defb 049h,02dh,088h,0a2h,0fbh,095h,0f7h,0f0h,004h,091h,01fh,050h,02bh,03ah,0b6h,000h,000h,000h,000h,000h,060h,005h,053h,089h,0afh,087h,0ffh,0ffh,080h,000h,000h,000h	; bb90  I-.........P+:......`.S.........
	defb 054h,0c6h,063h,01eh,046h,023h,07fh,0e8h,00eh,040h,0f0h,005h,052h,013h,015h,000h,000h,000h,000h,000h,043h,0e6h,027h,050h,055h,0e1h,0ffh,0ffh,080h,000h,000h,000h	; bbb0  T.c.F#...@..R.......C.'PU.......
	defb 028h,030h,098h,0e7h,019h,055h,0ffh,094h,029h,085h,08ah,0abh,0e9h,095h,05bh,000h,000h,000h,000h,000h,01fh,0fbh,04ah,02fh,00ah,0f8h,07fh,0ffh,0c0h,00ch,000h,000h	; bbd0  (0...U..).....[.......J/........
	defb 013h,01bh,037h,034h,062h,03ah,0beh,03ch,012h,00ah,055h,07fh,0fch,0c6h,049h,000h,000h,000h,000h,000h,07fh,0fch,005h,043h,0c5h,05eh,01fh,0ffh,0e0h,000h,000h,000h	; bbf0  ..74b:.<..U...I........C.^......
	defb 00ch,084h,073h,0a1h,0d5h,07dh,078h,0d8h,04ch,024h,0abh,0ffh,0fah,065h,08bh,000h,000h,000h,000h,001h,0ffh,0e0h,078h,018h,0f0h,0afh,087h,0ffh,0e0h,000h,000h,000h	; bc10  ..s..}x.L$...e........x.........
	defb 002h,040h,038h,007h,02bh,0afh,0e2h,076h,010h,011h,05ch,00fh,0ffh,031h,0aah,0e0h,000h,000h,000h,007h,0ffh,007h,0bfh,04eh,03ch,055h,0e7h,0ffh,0f0h,000h,000h,000h	; bc30  .@8.+..v..\..1.........N<U......
	defb 010h,094h,000h,058h,05dh,0ffh,08dh,0cbh,000h,08ah,0f1h,081h,0feh,098h,0d6h,00bh,000h,000h,000h,01fh,0fch,01eh,0ceh,0a3h,08fh,00ah,0f1h,0ffh,0f8h,000h,000h,000h	; bc50  ...X]...........................
	defb 028h,032h,044h,0e2h,08fh,07eh,027h,017h,084h,025h,0e6h,060h,03fh,04eh,0a2h,080h,05ah,000h,000h,03fh,0f8h,06bh,0f7h,040h,0e3h,0c5h,050h,07fh,0f8h,000h,000h,000h	; bc70  (2D..~'..%.`?N..Z..?.k.@..P.....
	defb 005h,009h,06ah,08dh,05bh,0f0h,0dch,02fh,080h,00bh,0a8h,018h,03fh,0e4h,02ah,04ah,000h,0d8h,000h,07fh,0f1h,00dh,07bh,0e8h,034h,0e0h,0a4h,07fh,03ch,000h,000h,000h	; bc90  ..j.[../....?.*J......{.4...<...
	defb 02eh,0a2h,0d4h,02bh,0ffh,087h,078h,0d7h,0a0h,045h,0f1h,0c6h,05dh,0d3h,04dh,091h,0b0h,003h,000h,0ffh,0f2h,082h,0fbh,0b5h,01ah,01eh,00bh,03fh,086h,000h,000h,000h	; bcb0  ...+..x..E..].M............?....
	defb 014h,070h,003h,05dh,07fh,033h,0e2h,0bfh,002h,02bh,0edh,0f3h,0b8h,079h,095h,05ah,0cdh,03ch,001h,0ffh,0e7h,051h,06dh,0e8h,00ch,07fh,0c6h,09fh,080h,000h,000h,00ch	; bcd0  .p.].3...+...y.Z.<...Qm.........
	defb 006h,0a2h,0aah,02fh,0f8h,09fh,085h,05ch,000h,057h,0feh,067h,058h,036h,02dh,0b7h,0dfh,0c0h,003h,0ffh,0e5h,088h,0fdh,05dh,045h,0ffh,0f9h,0cfh,0c0h,000h,000h,000h	; bcf0  .../...\.W.gX6-........]E.......
	defb 009h,057h,047h,07bh,0e2h,0eeh,028h,0f9h,000h,08fh,0ffh,08fh,0b4h,01dh,04ah,0ffh,0f0h,000h,003h,0ffh,0efh,0d4h,05dh,0aah,023h,0f3h,0feh,06fh,0e0h,000h,000h,000h	; bd10  .WG{..(.......J.......].#..o....
	defb 00ch,01ah,0ebh,0dfh,08eh,0b8h,055h,0b2h,090h,057h,0d5h,0ffh,07fh,00fh,053h,0f0h,000h,000h,007h,0ffh,0cfh,0fch,0adh,001h,047h,0c0h,07fh,087h,0e0h,000h,000h,000h	; bd30  ......U..W....S.........G.......
	defb 005h,040h,0beh,0ffh,027h,0f2h,0afh,0f7h,082h,02eh,0fah,0ffh,0b4h,046h,0ach,000h,000h,000h,00ch,007h,0dfh,0b2h,05eh,07ch,067h,09eh,00fh,0f1h,0e0h,008h,000h,000h	; bd50  .@..'........F........^|g.......
	defb 006h,0b5h,0efh,0fch,07dh,0c5h,01bh,0e9h,080h,04fh,0fdh,0feh,0f8h,023h,0a4h,000h,000h,000h,003h,0f8h,0dfh,0e4h,02eh,0dfh,00fh,0bfh,083h,0feh,000h,000h,020h,000h	; bd70  ....}....O...#................ .
	defb 003h,0dbh,07bh,071h,02fh,088h,0bfh,0d4h,088h,0afh,0ffh,0ffh,079h,093h,02ch,000h,000h,000h,01ch,003h,01fh,0eeh,07eh,067h,061h,01fh,0f0h,07fh,0c0h,000h,000h,000h	; bd90  ..{q/.......y.,.......~ga.......
	defb 001h,07fh,0dfh,0c6h,0f6h,035h,057h,0aah,0c0h,01dh,0ffh,0fdh,0b5h,0d9h,098h,000h,000h,000h,070h,04ch,0d9h,0f5h,02bh,01ch,0fch,003h,0fch,00fh,0f8h,000h,000h,000h	; bdb0  .....5W...........pL..+.........
	defb 000h,05dh,0f8h,01bh,0dch,0a7h,0beh,099h,0cah,02fh,0ffh,0feh,0f6h,06bh,070h,000h,000h,001h,0cch,0edh,06ch,0feh,07fh,042h,0ffh,0c0h,0feh,081h,0ffh,000h,000h,000h	; bdd0  .]......./...kp.....l..B........
	defb 000h,00fh,0e3h,04fh,039h,05ch,05fh,063h,0c0h,057h,0ffh,0fbh,0ffh,0afh,020h,000h,000h,003h,009h,0d2h,0b6h,0f4h,037h,078h,01fh,0f8h,01eh,0f0h,03fh,0e0h,000h,000h	; bdf0  ...O9\_c.W.... .......7x....?...
	defb 001h,040h,00ch,0f8h,0bah,0b1h,03eh,04fh,080h,09fh,0ffh,0ffh,0afh,0deh,080h,000h,000h,006h,008h,080h,05ah,0fah,05fh,06dh,023h,0ffh,005h,0feh,007h,0fch,000h,000h	; be10  .@....>O............Z._m#.......
	defb 005h,02ah,0b3h,073h,0e4h,062h,0ach,0feh,040h,055h,0ffh,0edh,077h,0eeh,040h,000h,000h,00ch,01ah,00dh,09bh,0ech,03dh,078h,03ch,07fh,0e0h,0ffh,0c0h,0ffh,080h,000h	; be30  .*.s.b..@U..w.@.......=x<.......
	defb 00ah,0d5h,0cdh,08dh,0cah,0cbh,0f9h,05ch,0e2h,02fh,0ffh,0fah,0afh,0eeh,0a0h,000h,000h,018h,016h,03bh,00dh,0fah,05fh,05dh,03eh,00fh,0fch,01fh,0e8h,01fh,0f0h,000h	; be50  .......\./.........;.._]>.......
	defb 014h,06fh,027h,037h,017h,0cfh,052h,0f9h,0e0h,05fh,0ffh,0f8h,05bh,0feh,008h,000h,000h,030h,014h,0efh,06dh,0f0h,077h,06ah,03dh,0c0h,0ffh,083h,0efh,003h,0feh,000h	; be70  .o'7..R.._..[....0..m.wj=.......
	defb 022h,0bch,05eh,05eh,02dh,0bfh,0e7h,0f3h,0c0h,0abh,0ffh,0fch,0a7h,0feh,084h,000h,000h,020h,011h,0bch,0d6h,0fah,0b8h,00ch,01eh,06bh,01fh,0f0h,05fh,0e0h,0ffh,080h	; be90  ".^^-............ .......k.._...
	defb 015h,0f3h,038h,0f8h,047h,0afh,0cah,0c7h,080h,017h,0ffh,0ffh,043h,0fdh,022h,000h,000h,060h,023h,06ah,0a6h,0e8h,0f3h,0e2h,09fh,0a7h,0e3h,0feh,00fh,0fch,01fh,0c0h	; beb0  ..8.G.......C."..`#j............
	defb 02fh,0e5h,0b1h,072h,0f7h,07fh,017h,09bh,080h,04ah,0ffh,0ebh,033h,0fdh,0a8h,080h,000h,040h,025h,057h,053h,05ch,0d6h,0f8h,04fh,0abh,0fch,07fh,0c1h,0ffh,007h,0e0h	; bed0  /..r.....J..3....@%WS\..O.......
	defb 03dh,0dbh,065h,0c5h,0bfh,0feh,02fh,02fh,040h,017h,0ffh,0c0h,0efh,0fch,0fch,040h,000h,0c0h,064h,02dh,063h,071h,073h,03bh,000h,04fh,06fh,08fh,0f8h,03fh,0e0h,0e0h	; bef0  =.e...//@......@..d-cqs;.Oo..?..
	defb 017h,02dh,08fh,08ah,0dfh,0f8h,047h,05eh,0c0h,0abh,0ffh,09eh,017h,0fdh,0ebh,010h,000h,080h,043h,059h,051h,0a8h,0d8h,0e7h,0e0h,015h,0fbh,0f1h,0ffh,007h,0fch,031h	; bf10  .-....G^..........CYQ..........1
	defb 00eh,076h,037h,057h,0beh,0e2h,0aeh,0bdh,060h,01dh,0ffh,0ffh,0cfh,0fah,03eh,084h,001h,080h,0d6h,0abh,067h,0b1h,07eh,017h,0feh,003h,0afh,0feh,03fh,0f0h,0feh,093h	; bf30  .v7W....`.....>.....g.~.....?...
	defb 001h,0f8h,0ceh,0bah,0f7h,085h,07ch,0eah,0e1h,02bh,0ffh,0f5h,0e7h,0fah,08fh,053h,001h,001h,087h,056h,04fh,02ah,0dbh,0c1h,0ffh,0c0h,05dh,0efh,0c7h,0fch,01eh,0e7h	; bf50  ......|..+.....S...VO*....].....
	defb 002h,0a3h,01ch,07fh,0feh,02ah,0fbh,0f3h,060h,055h,0ffh,0feh,077h,0f4h,081h,0ech,003h,000h,0a4h,066h,01ch,0c5h,0ach,00ch,03fh,0f8h,00ah,0beh,0d8h,0ffh,0c5h,0e7h	; bf70  .....*..`U..w......f....?.......
	defb 015h,0cch,078h,0aeh,0f8h,047h,075h,065h,0e0h,08fh,0ffh,0ebh,0f7h,0f5h,080h,032h,000h,0ffh,003h,094h,079h,08ah,001h,0ebh,0c3h,0ffh,001h,077h,09fh,01fh,0f0h,0ceh	; bf90  ..x..Gue.......2....y......w....
	defb 028h,099h,0a5h,07bh,0e1h,06ah,0dfh,0cbh,040h,055h,0dfh,0fdh,07fh,0e4h,080h,010h,003h,0ffh,0c3h,0e1h,0e5h,038h,0f1h,046h,074h,03fh,0e0h,02ah,0b7h,0e3h,0ffh,01eh	; bfb0  (..{.j..@U...........8.Ft?.*....
	defb 045h,0b2h,0d2h,0ffh,082h,0b7h,0fbh,097h,0c0h,02ah,0ffh,0fbh,0bfh,0e9h,080h,000h,00fh,0ffh,0e2h,043h,0ceh,0e3h,0e9h,0adh,0f5h,047h,0fch,005h,01ch,07ch,07fh,0c2h	; bfd0  E........*.........C.....G...|..
	defb 02fh,027h,02fh,07fh,015h,0ffh,0ffh,01ah,080h,045h,0dfh,0fdh,05fh,0c9h,000h,000h,01fh,0fdh,0e1h,08fh,014h,04fh,0d1h,04bh,03ah,0a8h,0ffh,080h,06bh,08fh,08fh,0ech	; bff0  /'/......E.._........O.K:...k...
	defb 05ah,04ah,077h,0dch,03ah,0ddh,0feh,029h,000h,00ah,0beh,0ffh,0bfh,0d3h,000h,000h,03fh,0fbh,0f0h,03eh,068h,0d7h,019h,0aah,01bh,054h,01fh,0f0h,014h,0f1h,0f1h,0eeh	; c010  ZJw.:..)........?..>h....T......
	defb 08eh,05ch,0adh,0f0h,057h,07fh,0dch,0d5h,080h,003h,037h,0feh,0dfh,095h,000h,000h,07fh,0f7h,0b0h,0f8h,0c1h,08ah,011h,04ah,01dh,0eah,003h,0feh,003h,01dh,0bch,01eh	; c030  .\..W.....7............J........
	defb 05ch,089h,01fh,0c2h,08eh,0efh,0f9h,0b2h,080h,008h,0eah,0bfh,0bfh,093h,000h,000h,07fh,0eeh,0fbh,0e3h,0f2h,0b8h,098h,00dh,03dh,0fdh,034h,07fh,0c0h,0a2h,0f6h,024h	; c050  \.......................=.4....$
	defb 0a9h,03ah,0afh,094h,057h,07fh,0e5h,045h,020h,042h,037h,07eh,0ffh,0aeh,000h,000h,0ffh,0ddh,0ffh,08eh,0a5h,02dh,011h,0e5h,0feh,0ffh,01ah,00fh,0f8h,015h,0deh,05eh	; c070  .:..W..E B7~.........-.........^
	defb 072h,051h,05fh,02eh,0efh,0ffh,08ah,08bh,070h,008h,082h,0afh,0ffh,050h,000h,001h,0ffh,0fbh,0f3h,03dh,053h,0b9h,098h,0e6h,0ceh,0ffh,08ch,001h,0ffh,082h,0bah,06eh	; c090  rQ_.....p....P.....=S..........n
	defb 0c4h,0e3h,0bfh,045h,0bfh,0bch,055h,016h,020h,011h,054h,01bh,0feh,048h,000h,003h,0ffh,07fh,0e8h,076h,0cdh,06dh,016h,072h,087h,07fh,081h,000h,03fh,0f0h,054h,0e7h	; c0b0  ...E..U. .T..H.....v.m.r....?.T.
	defb 018h,045h,0d6h,028h,0fdh,0f8h,0aeh,0aeh,06ch,044h,02ah,087h,0fdh,0b0h,000h,007h,0ffh,0efh,0feh,03fh,097h,039h,08fh,072h,087h,07fh,0c3h,0a8h,007h,0feh,009h,0c7h	; c0d0  .E.(....lD*........?.9.r........
	defb 062h,08bh,0bdh,05dh,06fh,0c1h,056h,05ch,0ach,001h,055h,0e9h,072h,040h,000h,007h,0ffh,0ffh,0bfh,01dh,09eh,06dh,01fh,083h,04fh,0afh,0c5h,0deh,050h,07fh,0c1h,0c3h	; c0f0  b..]o.V\..U.r@.......m..O...P...
	defb 085h,09fh,0fah,0bah,0ffh,00ah,0fdh,0adh,05ah,012h,02fh,0feh,0e4h,0c0h,000h,00fh,0fdh,0dfh,07fh,09ah,02bh,039h,08fh,059h,07fh,0bfh,066h,0a4h,06ah,08fh,0f8h,001h	; c110  ........Z./.........+9.Y..f.j...
	defb 02dh,02dh,0f5h,0dfh,05ch,015h,05dh,05ch,019h,009h,077h,0ffh,043h,080h,000h,01fh,0ffh,0ffh,0efh,091h,015h,06dh,066h,0e1h,0bfh,0d7h,0e7h,078h,035h,051h,0feh,0c0h	; c130  --..\.]\..w.C........mf....x5Q..
	defb 026h,047h,0aah,0afh,0f0h,0abh,0bah,0e9h,053h,022h,0bfh,0ffh,080h,000h,000h,010h,03fh,0fch,0dbh,01ah,0bbh,032h,0f5h,0d4h,0b9h,0ddh,0d2h,093h,05ah,0a8h,03eh,0e0h	; c150  &G......S"......?....2......Z.>.
	defb 052h,0afh,0c4h,07dh,0c1h,047h,0f0h,05ah,0f9h,089h,0dfh,0ffh,000h,000h,000h,00fh,0cfh,079h,037h,014h,055h,04ah,078h,028h,0d0h,0efh,071h,0e6h,0adh,0d4h,00ch,0e0h	; c170  R..}.G.Z.........y7.UJx(..q.....
	defb 028h,07bh,0cah,0bfh,08ah,0eah,0e6h,0b8h,05bh,080h,0bfh,0ffh,000h,000h,000h,03fh,0b3h,0f3h,08ch,038h,08bh,03dh,037h,050h,050h,0ebh,0d8h,043h,056h,0fah,011h,0c0h	; c190  ({......[......?...8.=7PP..CV...
	defb 084h,0eeh,091h,05ah,034h,07dh,0cdh,07ah,0f5h,0c5h,07dh,0feh,000h,000h,000h,0ffh,0f5h,0f7h,060h,0e5h,0dfh,0aah,080h,0aah,069h,0f6h,0e9h,08ch,00bh,07fh,01eh,000h	; c1b0  ...Z4}.z..}.......`.....i.......
	defb 02dh,05fh,00bh,0beh,0aeh,0b7h,08ah,0e9h,063h,06ah,0afh,0feh,000h,000h,001h,0ffh,07eh,0e7h,0abh,012h,0f6h,097h,02ah,044h,02fh,0f5h,0bch,036h,0f5h,0bfh,08fh,000h	; c1d0  -_......cj......~.....*D/..6....
	defb 098h,03eh,057h,0f8h,077h,0dfh,097h,07ah,0b5h,0f1h,07fh,0feh,000h,000h,003h,0ffh,0efh,04dh,050h,00ch,05fh,0cah,055h,029h,037h,03ah,0f4h,01bh,07ah,0dfh,0c7h,000h	; c1f0  .>W.w..z.........MP._.U)7:..z...
	defb 059h,06eh,0bah,0e0h,0adh,0ffh,00bh,0f0h,052h,0f2h,0bbh,0fch,000h,000h,003h,0feh,0ffh,0a8h,000h,076h,0fbh,0e4h,088h,093h,016h,019h,05eh,02dh,0bdh,06fh,0e7h,080h	; c210  Yn......R..........v......^-.o..
	defb 0b2h,0bch,017h,085h,077h,0beh,0b5h,0f2h,0b7h,0b9h,0f5h,0fch,000h,000h,007h,0feh,0dfh,0c1h,0ffh,01ch,007h,0b1h,055h,046h,01ah,01ch,0aah,050h,000h,0b7h,0f3h,080h	; c230  ....w.................UF...P....
	defb 065h,078h,0bfh,01ah,0feh,0f9h,02bh,0f5h,0e2h,0fch,0abh,0fch,000h,000h,007h,0ffh,0dfh,0c6h,02bh,0c9h,0f0h,07ch,000h,01bh,00bh,03dh,055h,06ah,0aah,05bh,0f9h,080h	; c250  ex....+...........+..|...=Uj.[..
	defb 0cah,0d5h,074h,055h,05fh,0f6h,05eh,0e3h,075h,0efh,037h,0fch,000h,000h,00fh,0fdh,0ffh,08dh,005h,062h,07fh,007h,0ffh,0feh,08dh,0fch,02ah,035h,054h,0adh,0fch,080h	; c270  ..tU_.^.u.7........b......*5T...
	defb 095h,0ebh,0b0h,0aeh,0f7h,0cah,08bh,0e5h,0dah,0bfh,08ah,0fah,000h,000h,00fh,0ffh,0ffh,09fh,0a0h,0b4h,0e0h,0f0h,0eeh,0d5h,006h,038h,081h,018h,000h,056h,0feh,000h	; c290  .........................8...V..
	defb 02eh,0c5h,061h,07dh,07fh,024h,05fh,0cbh,0b1h,05fh,0d7h,0fbh,000h,000h,00fh,0ffh,0bfh,03fh,0d4h,079h,0bch,00eh,03fh,0a8h,0a3h,0f7h,012h,0cfh,0fch,02bh,07fh,000h	; c2b0  ..a}.$_.._.......?.y..?......+..
	defb 045h,00bh,0e6h,0afh,0bch,04ch,0abh,0dfh,05ah,0fdh,0cbh,0fbh,080h,000h,01fh,0fbh,0bfh,03fh,0eah,02fh,0eah,083h,095h,0d4h,000h,000h,0fch,060h,000h,015h,0bfh,080h	; c2d0  E....L..Z........?./.......`....
	defb 0aeh,051h,04ch,05fh,0f0h,0b9h,017h,04bh,02dh,05fh,0e2h,0f9h,0c0h,000h,01fh,0ffh,0feh,07fh,0fdh,05eh,0fdh,051h,0deh,0a0h,0ffh,0ffh,000h,009h,09ah,00ah,0dfh,0c0h	; c2f0  .QL_...K-_.........^.Q..........
	defb 01ch,02bh,08ah,0bah,0c2h,07ah,0bbh,096h,094h,0f7h,0f1h,0fah,0c0h,000h,01fh,0ffh,0feh,07fh,0feh,08bh,0f7h,0a8h,0dah,003h,07bh,0bdh,0ffh,0e0h,000h,005h,06fh,0e0h	; c310  .+...z..................{.....o.
	defb 0a9h,077h,035h,05fh,025h,0b1h,057h,0abh,08dh,05fh,0fbh,079h,060h,000h,03fh,0f7h,07ch,0ffh,0ffh,045h,0dfh,074h,0dch,0efh,0d5h,057h,05dh,0bfh,087h,002h,0b7h,0f0h	; c330  .w5_%.W.._.y`.?.|..E.t...W].....
	defb 072h,0aeh,023h,0beh,04eh,0ebh,0bfh,085h,0d4h,02bh,078h,0b2h,0b0h,000h,03fh,0ffh,07ch,0ffh,0ffh,0eah,0ffh,0d9h,091h,01ah,0aah,0aah,0aah,0edh,0ebh,0c1h,05bh,0f8h	; c350  r.#.N....+x...?.|.............[.
	defb 0a4h,07ch,057h,074h,095h,0d5h,07fh,02bh,08ch,075h,0feh,074h,050h,000h,03fh,0f7h,07ch,0ffh,0ffh,051h,0fbh,0b1h,0b2h,0bdh,040h,001h,055h,057h,075h,0e0h,0adh,0fch	; c370  .|Wt...+.u.tP.?.|..Q....@.UWu...
	defb 08ah,0d0h,0afh,0f9h,00fh,08eh,0bfh,077h,036h,0abh,0feh,0fah,098h,000h,03fh,0f7h,0f9h,0ffh,0dbh,0a1h,07fh,0d3h,060h,02ah,000h,000h,000h,02ah,0a9h,0efh,000h,0feh	; c390  .......w6.....?.......`*...*....
	defb 017h,0c5h,075h,066h,036h,057h,0f7h,02ah,06eh,057h,07fh,079h,058h,000h,07fh,0ffh,079h,0ffh,07eh,0d4h,0ffh,066h,003h,094h,0d7h,0ffh,000h,000h,055h,0edh,0feh,00fh	; c3b0  ..uf6W.*nW.yX...y.~..f......U...
	defb 0a3h,00ah,0afh,08ch,05ch,0abh,0bfh,056h,05eh,03eh,0ffh,0bch,0b0h,000h,07eh,00fh,0f3h,0ffh,07fh,0a8h,0ddh,08ch,01fh,04ah,0ddh,0bfh,0ffh,080h,003h,0cah,0efh,0f0h	; c3d0  ....\..V^>....~........J........
	defb 014h,011h,0ffh,018h,0bah,077h,0ffh,00ch,0afh,05bh,05fh,0bdh,070h,000h,078h,0f1h,0f3h,0ffh,0ffh,0c1h,07fh,038h,0dah,0a0h,0dbh,0eeh,0dfh,0dfh,000h,015h,055h,0dfh	; c3f0  .....w...[_.p.x......8........U.
	defb 0b0h,0aah,0deh,069h,0f5h,0efh,0fdh,05ch,05bh,0aeh,0bbh,0ceh,0e0h,000h,071h,09ch,067h,0feh,0ffh,068h,0aeh,0f1h,075h,026h,0ddh,077h,0f6h,0dfh,0fch,000h,0aah,0aah	; c410  ...i...\[.....q.g..h..u&.w......
	defb 0e1h,075h,0f4h,0b6h,0aah,0b6h,0ffh,02ch,0efh,085h,05fh,067h,058h,000h,029h,06dh,0a7h,0ffh,0ffh,0d4h,07fh,0c7h,0afh,026h,0cbh,0abh,0bbh,0efh,0ffh,0f0h,001h,055h	; c430  .u.....,.._gX.)m.......&.......U
	defb 08ah,0dbh,0f9h,065h,0d5h,0fdh,0efh,05eh,056h,0aeh,0efh,0e1h,0bch,000h,01bh,0f6h,0c7h,0feh,0ffh,078h,0fbh,01bh,0f6h,040h,0d5h,05fh,076h,0efh,0ffh,0ffh,000h,002h	; c450  ...e...^V..........x...@._v.....
	defb 014h,075h,0e6h,0cbh,08bh,003h,07eh,037h,00fh,095h,055h,080h,07eh,000h,01bh,0ffh,067h,0feh,0ffh,0d2h,07eh,03fh,0a8h,0c1h,080h,0aah,0bbh,0abh,0ffh,0ffh,0fch,000h	; c470  .u....~7..U.~...g...~?..........
	defb 0aeh,0e3h,05bh,097h,01ah,001h,0feh,07fh,095h,088h,0a2h,002h,007h,000h,01bh,0ffh,067h,0ffh,07eh,0e8h,0fch,0bdh,074h,081h,0a8h,005h,055h,06fh,07dh,0ffh,0ffh,0dch	; c490  ..[.............g.~...t...Uo}...
	defb 015h,097h,0afh,08ah,02ch,020h,0beh,0aeh,0cbh,0e5h,0d5h,005h,003h,000h,01bh,03eh,067h,0ffh,0cbh,0d1h,074h,0eah,0a9h,001h,075h,090h,022h,0abh,0efh,0efh,0ffh,0d6h	; c4b0  ...., .........>g...t...u.".....
	defb 0abh,03bh,095h,09ch,058h,080h,0feh,01fh,0c5h,062h,080h,0aah,0c7h,000h,01ah,019h,073h,0ffh,0ffh,082h,0f9h,0ffh,012h,020h,00fh,0ech,080h,04fh,0bbh,07dh,0ffh,0eeh	; c4d0  .;..X....b......s...... ...O.}..
	defb 05ch,05eh,0bfh,02ch,0b8h,022h,0fch,0abh,0eeh,0b0h,054h,05fh,01eh,000h,008h,003h,073h,0ffh,0ffh,051h,078h,0abh,0a4h,050h,000h,07fh,06ah,055h,0dfh,0ffh,0ddh,0ebh	; c4f0  \^.,."....T_....s..Qx..P..jU....
	defb 0f0h,0afh,016h,058h,051h,0a8h,07dh,057h,065h,042h,0a2h,0fch,056h,000h,00dh,049h,079h,0ffh,0f7h,0e2h,099h,075h,048h,0edh,0f0h,003h,0fdh,082h,08eh,0ebh,07fh,0b7h	; c510  ...XQ.}WeB..V..Iy....uH.........
	defb 048h,07fh,02ch,0b9h,0b3h,050h,05ch,0abh,0e3h,014h,077h,081h,07ch,000h,005h,096h,079h,0ffh,0fdh,049h,0c4h,0a8h,092h,05bh,076h,080h,01fh,025h,05ch,05fh,0fbh,0f3h	; c530  H.,..P\...w.|...y..I...[v..%\_..
	defb 094h,0beh,059h,019h,071h,0e8h,07dh,077h,0e0h,0aah,0beh,03ah,0d8h,000h,006h,0eah,03ch,0ffh,0f8h,0a6h,0c6h,045h,026h,0b0h,0abh,0b4h,000h,030h,02ah,0ebh,0aeh,0f5h	; c550  ..Y.q.}w...:....<....E&....0*...
	defb 029h,074h,0b2h,0b0h,023h,056h,0fch,0deh,0c5h,077h,050h,0a5h,0e1h,000h,003h,03dh,0bch,0ffh,0ddh,045h,0a3h,02ah,041h,0e4h,005h,05dh,0c0h,01eh,001h,057h,07dh,053h	; c570  )t..#V...wP....=...E.*A..]...W}S
	defb 0b8h,0f9h,051h,0f3h,061h,0f8h,0f8h,074h,01ah,0afh,0c2h,08ah,0c7h,0c0h,000h,0c3h,09eh,07fh,0fah,00bh,0e3h,051h,08fh,03eh,0a0h,02ah,0edh,007h,0d0h,00ah,0aeh,0f5h	; c590  ..Q.a..t.............Q.>.*......
	defb 053h,072h,0e2h,0d2h,0e2h,073h,07ah,0e1h,051h,0d5h,095h,017h,095h,0e0h,000h,067h,0ceh,07fh,0d5h,055h,0d3h,046h,050h,001h,0f2h,081h,058h,080h,0feh,0a0h,015h,06bh	; c5b0  Sr...sz.Q......g...U.FP...X....k
	defb 025h,0e4h,04dh,065h,066h,0f8h,0f9h,08ah,0abh,0eeh,02ch,02dh,03bh,0e0h,000h,07bh,0e7h,03eh,088h,02fh,0a2h,01ch,020h,000h,00fh,0a8h,009h,040h,007h,0fah,080h,0a7h	; c5d0  %.Mef.....,-;..{.>./.. ....@....
	defb 0abh,0aah,0cah,0e3h,0a5h,0deh,0fah,031h,07dh,070h,0d8h,05eh,057h,070h,000h,03dh,0f3h,08dh,052h,045h,0c6h,0f0h,0ceh,0c0h,050h,07dh,030h,0e4h,000h,01fh,0d1h,00ah	; c5f0  .......1}p.^Wp.=..RE....P}0.....
	defb 057h,0c7h,097h,0c5h,060h,0feh,0d8h,0abh,0afh,0e2h,0a0h,0f8h,08bh,0fbh,000h,01eh,0fch,0ceh,0c9h,06fh,045h,0c3h,077h,0f8h,0a9h,083h,0c8h,060h,040h,000h,07eh,056h	; c610  W...`..............oE.w....`@.~V
	defb 09bh,0cbh,083h,0cbh,0c5h,0ffh,073h,05dh,0fdh,00ch,045h,051h,05fh,0f9h,0c0h,007h,03eh,063h,002h,0bah,00ch,003h,0ffh,0beh,055h,028h,03ah,0d5h,000h,000h,003h,0cch	; c630  ......s]..EQ_...>c......U(:.....
	defb 06fh,09fh,016h,091h,04fh,0fch,0e6h,0bbh,0feh,02ah,08ah,0eah,0bah,0fch,0c0h,003h,0cfh,010h,005h,057h,018h,01fh,0ffh,0f4h,0adh,0aah,0eah,070h,048h,080h,000h,030h	; c650  o...O....*.........W.......pH..0
	defb 0bfh,00bh,02fh,00bh,0c5h,07fh,0d5h,0ddh,0b0h,0d6h,017h,095h,0ffh,0ddh,070h,000h,0f3h,0c3h,028h,0e8h,071h,0e3h,0f7h,0fdh,055h,0adh,05ah,0b4h,022h,068h,003h,000h	; c670  ../...........p...(.q...U.Z."h..
	defb 097h,096h,057h,01fh,0cbh,0ffh,0aah,0afh,0c1h,08ch,0adh,022h,0bfh,0fah,0b0h,000h,03eh,070h,0ddh,05fh,081h,0cdh,0ffh,0f8h,0a9h,006h,030h,070h,080h,095h,000h,080h	; c690  ..W........"....>p._......0p....
	defb 03fh,02eh,02eh,02ah,096h,0feh,077h,05bh,005h,059h,018h,057h,056h,0e7h,050h,000h,007h,0deh,02bh,0a0h,00fh,098h,08fh,0f2h,051h,089h,0c8h,0b2h,028h,008h,094h,080h	; c6b0  ?..*..w[.Y.WV.P...+.....Q...(...
	defb 05eh,05ch,074h,057h,08fh,0d8h,0afh,0eeh,02ah,0bah,0b2h,0bfh,0efh,0cfh,03ch,000h,000h,073h,080h,000h,01fh,091h,071h,0e5h,021h,05ch,01ch,06dh,051h,042h,02bh,080h	; c6d0  ^\tW....*.....<..s....q.!\.mQB+.
	defb 0fah,02ch,0bch,02bh,095h,0e5h,055h,0dch,057h,0d1h,065h,06fh,0bfh,01fh,05ch,000h,000h,000h,000h,00fh,07bh,0e7h,06eh,00ah,080h,0d8h,0cch,0ebh,0aah,088h,080h,080h	; c6f0  .,.+..U.W.eo..\.....{.n.........
	defb 07dh,059h,068h,057h,09bh,088h,0eah,0f8h,0bah,0e2h,00bh,0fdh,0fch,02eh,03ch,000h,000h,000h,001h,0bfh,0feh,003h,08ah,0d5h,000h,0a0h,0c1h,06dh,0f5h,0d5h,012h,080h	; c710  }YhW..........<............m....
	defb 0fah,032h,038h,0bbh,02eh,015h,077h,0d5h,0b8h,088h,057h,0dfh,001h,05eh,05ch,000h,000h,000h,003h,0bfh,0fch,0f8h,0f1h,04ah,000h,050h,0c2h,0d7h,06eh,0aeh,0a9h,000h	; c730  .28...w...W..^\........J.P..n...
	defb 0d1h,065h,071h,01fh,018h,0abh,0bfh,08eh,0ebh,02ah,0cah,0f8h,08ah,0b8h,0bch,000h,000h,000h,003h,07fh,09dh,0beh,01eh,015h,000h,034h,015h,0adh,0ffh,0f7h,075h,000h	; c750  .eq......*...............4....u.
	defb 0e6h,0ebh,0d0h,0bdh,025h,05fh,07dh,015h,076h,055h,091h,0c2h,055h,0f1h,074h,000h,000h,000h,003h,07fh,044h,0ceh,0c2h,0abh,000h,01eh,0aah,07fh,0dbh,0aeh,0bah,000h	; c770  ....%_}.vU..U.t.....D...........
	defb 08bh,041h,063h,06fh,00ah,02bh,0e8h,0abh,0b8h,00fh,0abh,00dh,0abh,0c3h,0b9h,000h,000h,000h,006h,0ffh,042h,039h,0f8h,057h,000h,003h,0fdh,0fbh,0ffh,0fdh,074h,000h	; c790  .Aco.+..............B9.W......t.
	defb 031h,0dah,0e2h,0bfh,055h,075h,0f0h,01fh,071h,05eh,05eh,037h,07fh,085h,079h,0c0h,000h,000h,006h,0feh,0a5h,085h,0ffh,00eh,038h,000h,000h,01fh,0fbh,077h,0d8h,000h	; c7b0  1...Uu..q^^7..y.........8....w..
	defb 04bh,097h,061h,0feh,0a2h,0ffh,0c2h,0b5h,0b2h,0abh,039h,05fh,0feh,018h,0eah,0b0h,000h,000h,00dh,0feh,08ah,0f0h,07fh,0e2h,0f0h,000h,000h,000h,03fh,0ffh,060h,000h	; c7d0  K.a.......9_................?.`.
	defb 0b6h,0aah,0c6h,0b6h,055h,05fh,027h,05eh,0e5h,076h,073h,0fbh,0f0h,055h,071h,07ch,000h,000h,00dh,0fdh,04ch,03fh,007h,0f4h,0e0h,000h,000h,000h,000h,03fh,080h,000h	; c7f0  ....U_'^.vs..Uq|....L?.......?..
	defb 01fh,01dh,0e5h,05ch,088h,0feh,08ah,0abh,0c8h,0fch,0adh,0deh,002h,0aah,0e2h,02ch,000h,000h,01bh,0fdh,01ah,0c7h,0d0h,0efh,040h,000h,000h,000h,000h,000h,000h,000h	; c810  ...\...........,........@.......
	defb 0bah,06ah,0c8h,0b9h,05dh,05eh,015h,0f5h,095h,071h,0d7h,0f8h,065h,05dh,0e4h,07fh,000h,000h,01bh,0feh,0cdh,0b8h,00ah,01fh,000h,000h,000h,000h,000h,000h,000h,000h	; c830  .j..]^...q..e]..................
	defb 07dh,055h,085h,0d2h,0b7h,0a8h,0afh,07fh,02eh,0eah,0beh,0c3h,088h,0feh,0c2h,02fh,000h,000h,037h,0f8h,012h,02bh,044h,042h,000h,000h,000h,000h,000h,000h,000h,000h	; c850  }U............./..7..+DB........
	defb 0ech,03bh,0dah,0e5h,0dfh,0f9h,017h,0feh,01dh,057h,0dfh,00eh,055h,0bdh,0c6h,056h,0c0h,000h,037h,0f3h,0e3h,0c5h,020h,0ech,000h,000h,000h,000h,000h,000h,000h,000h	; c870  .;.......W..U..V..7... .........
	defb 079h,057h,095h,088h,0bdh,0f3h,0aah,0d8h,0aeh,0cah,0fah,028h,0afh,0cfh,08bh,03fh,0c0h,000h,06fh,0f6h,0f8h,078h,055h,087h,000h,000h,000h,000h,000h,000h,000h,000h	; c890  yW.........(...?..o..xU.........
	defb 0e2h,0fbh,0aah,055h,0dfh,0e5h,075h,071h,017h,097h,0dch,0a5h,047h,037h,007h,017h,0e0h,000h,06fh,0f3h,03bh,00ah,0ach,007h,000h,000h,000h,000h,000h,000h,000h,000h	; c8b0  ...U..uq....G7....o.;...........
	defb 0d5h,077h,018h,08fh,0fbh,0c0h,0beh,0e2h,0adh,0afh,0f1h,08ah,0eeh,0feh,04bh,08ah,0f0h,000h,0dfh,0f8h,0e7h,0e1h,05ch,003h,000h,000h,000h,000h,000h,000h,000h,000h	; c8d0  .w............K.......\.........
	defb 0aah,03dh,021h,055h,0ffh,0c5h,0ffh,0c7h,07fh,05dh,0c5h,011h,057h,0b4h,086h,0d7h,0f0h,001h,0bfh,0feh,017h,0fch,038h,0e1h,000h,000h,000h,000h,000h,000h,000h,000h	; c8f0  .=!U.....]..W.........8.........
	defb 087h,07eh,04ah,0b8h,0dfh,08ah,0afh,08ah,0aeh,08ah,094h,0abh,0eah,0f9h,04fh,0cbh,0d8h,003h,07fh,0ffh,0c0h,0ffh,08bh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; c910  .~J...........O.................
	defb 02bh,0dch,031h,0ddh,0f7h,007h,07dh,091h,078h,055h,0a9h,05fh,0fdh,0f0h,095h,0a5h,078h,00ch,0ffh,0ffh,0ffh,01fh,0d3h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; c930  +.1...}.xU._....x...............
	defb 057h,0f8h,0aah,0beh,0ffh,00bh,0ffh,02bh,0d2h,0abh,052h,0fdh,097h,0c5h,0ceh,0ebh,0bch,03bh,07fh,0f9h,0feh,043h,0bdh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c950  W......+..R......;...C..........
	defb 0aeh,0e1h,045h,0f7h,07eh,011h,0feh,040h,065h,07eh,025h,05fh,07fh,00ah,0c5h,0d1h,07ch,07eh,0bfh,0f6h,07ch,0a0h,07ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c970  ..E.~..@e~%_....|~..|.|.........
	defb 017h,0cah,0abh,0deh,0feh,02bh,078h,080h,00bh,0eeh,0cbh,0fch,0eeh,015h,0eah,0fah,081h,09dh,0bfh,0ebh,079h,041h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c990  .....+x.............yA..........
	defb 0aeh,015h,0d5h,07fh,0f6h,01dh,0e1h,03eh,0c0h,000h,000h,000h,000h,000h,000h,000h,073h,0e7h,05fh,0deh,0f2h,083h,0b0h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; c9b0  .......>........s._.............
	defb 05ch,0aah,0e3h,0fbh,0fch,02fh,0cah,05fh,060h,000h,000h,000h,000h,000h,000h,003h,0fbh,0fbh,09fh,0bdh,0e1h,006h,01ch,000h,000h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c9d0  \..../._`.......................
	defb 0b1h,01ch,075h,05fh,0fch,057h,094h,057h,03ch,0feh,07fh,0ffh,0ffh,0ffh,0ffh,0feh,0bbh,0dah,0dfh,06bh,0c8h,000h,01ch,000h,000h,040h,000h,000h,000h,000h,000h,003h	; c9f0  ..u_.W.W<..........k.....@......
	defb 053h,0aah,0feh,0bfh,0f8h,0bfh,082h,04ah,05ch,0aah,07fh,0ebh,0fah,0eah,0eeh,0b4h,0f5h,0f3h,09fh,037h,094h,000h,00ch,000h,000h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh	; ca10  S......J\..........7............
	defb 0a5h,07fh,05fh,0ffh,0f0h,07bh,016h,031h,02ah,055h,035h,055h,055h,055h,055h,04ah,0d7h,0abh,05fh,0cfh,028h,000h,004h,000h,000h,058h,038h,060h,0c0h,083h,006h,01bh	; ca30  .._..{.1*U5UUUUJ.._.(....X8`....
	defb 068h,0b6h,0ffh,0dbh,0f1h,0afh,02dh,00eh,0c0h,000h,000h,000h,000h,000h,000h,035h,0f9h,055h,080h,000h,006h,000h,000h,000h,000h,098h,010h,020h,040h,081h,004h,00bh	; ca50  h.....-........5.U......... @...
	defb 0c5h,05dh,0fbh,0ffh,0e1h,05ah,017h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0a7h,05fh,0ffh,0d7h,000h,000h,000h,000h,05fh,09fh,03eh,07fh,0f9h,0efh,0cbh	; ca70  .]...Z............_......_.>....
	defb 08fh,0bfh,07fh,0ffh,08ah,0eeh,02eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,051h,01ah,0b7h,075h,06bh,000h,000h,000h,000h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh	; ca90  ................Q..uk...........
	defb 097h,0d7h,0dfh,07eh,017h,056h,058h,050h,01bh,0d6h,0aah,0b0h,0afh,065h,0d9h,07eh,000h,0edh,02ah,0aah,0abh,000h,000h,000h,000h,058h,073h,020h,041h,087h,08ch,0cbh	; cab0  ...~.VXP.....e.~..*......Xs A...
	defb 02bh,0bdh,0ffh,0fch,00ah,0fch,00ch,0afh,0ffh,00ch,0d7h,0fdh,01bh,0e3h,07ch,0bbh,000h,034h,000h,000h,007h,000h,000h,000h,000h,098h,033h,026h,04fh,083h,08ch,0cbh	; cad0  +.............|..4........3&O...
	defb 047h,0e8h,0f7h,0fch,057h,074h,05dh,07eh,0fch,059h,04bh,06ch,0beh,0f5h,0f4h,06eh,093h,0c3h,076h,0b7h,02eh,080h,000h,000h,000h,059h,010h,026h,040h,091h,08ch,00bh	; caf0  G...Wt]~.YKl...n..v......Y.&@...
	defb 0aah,0fdh,0ffh,0f8h,0bfh,0dch,0b0h,0abh,0dah,0b2h,0ddh,0feh,055h,0f2h,0bch,0bfh,0aah,0d1h,0bbh,06eh,059h,0c0h,000h,000h,000h,099h,098h,060h,0c0h,099h,08eh,01bh	; cb10  ............U......nY......`....
	defb 015h,0ffh,0fdh,0f1h,015h,0f8h,059h,057h,0f5h,059h,04bh,0dfh,03bh,0a9h,07dh,01bh,099h,071h,0c0h,000h,000h,0e0h,000h,000h,000h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh	; cb30  ......YW.YK.;.}..q......._......
	defb 0afh,0bdh,0bfh,0e2h,0a2h,0b8h,0b2h,02fh,0cah,0f4h,0e5h,0fbh,055h,0f8h,0ach,0bfh,0aah,0ech,0f9h,0f9h,0e7h,074h,000h,000h,000h,08ah,0aah,0aah,0aah,0aah,0aah,0abh	; cb50  ......./....U........t..........
	defb 07bh,0ffh,0ffh,0e5h,0f7h,0f9h,071h,07dh,097h,059h,068h,0bfh,022h,0b4h,079h,0d7h,059h,07ah,073h,0f2h,0d3h,08ch,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h	; cb70  {.....q}.Yh.".y.Yzs.......UUUUUU
	defb 0bfh,0dfh,0ffh,0c2h,0bdh,0f2h,0b2h,0dfh,02ah,0e2h,0f5h,057h,095h,054h,0aah,0aah,0b2h,02eh,019h,0f9h,027h,078h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah	; cb90  ........*..W.T......'x...*......

; ----------------------------------------------------------------------
; DATOS colores: 768 bytes: un color por caracter, ya en los del MSX
;   0xcbb0..0xceb0  (768 bytes)
DATA_colores:
	defb 0f1h,0f1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; cbb0  ....................qqqq........
	defb 0f1h,0f1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; cbd0  ....................qqqq........
	defb 0f1h,0f1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,071h	; cbf0  .....................qqqq......q
	defb 0f1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,081h,081h,081h,081h,0f1h	; cc10  .....................qqqqqq.....
	defb 0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,0f1h,0f1h,0f1h	; cc30  ......................qqqqqqq...
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,0f1h,0f1h,0f1h	; cc50  ......................qqqqqqq...
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,0f1h,071h,071h,0f1h	; cc70  ......................qqqqqq.qq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0f1h	; cc90  ....................qqqqqqqqqqq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0f1h,071h,0f1h	; ccb0  ....................qqqqqqqqq.q.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0f1h,071h,071h	; ccd0  ...................qqqqqqqqqq.qq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0a1h,0a1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0f1h	; ccf0  ....................qqqqqqqqqqq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,0f1h,0a1h,0a1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0a1h	; cd10  ................q...qqqqqqqqqqq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0a1h	; cd30  ..................qqqqqqqqqqqqq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0a1h	; cd50  .................qqqqqqqqqqqqqq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0a1h,0a1h	; cd70  ................qqqqqqqqqqqqqq..
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; cd90  ................qqqqqqqqqqqqqqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,071h,071h,071h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; cdb0  ...............qqq.qqqqqqqqqqqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; cdd0  ...............qqqqqqqqqqqqqqqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; cdf0  ...............qqqqqqqqqqqqqqqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; ce10  ...............qqqqqqqqqqqqqqqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f1h,071h,071h,071h,071h,071h,0a1h,0a1h,0f1h,071h,071h,071h,071h,071h,0f1h	; ce30  ..................qqqqq...qqqqq.
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,071h,071h,071h,071h,0a1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; ce50  .................qqqqq..........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,081h,071h,081h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0a1h,0a1h,071h,071h,071h,071h,071h,071h,071h,071h	; ce70  ........q.qqqqqqqqqqqq..qqqqqqqq
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,071h,071h,071h,071h,0f1h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; ce90  .................qqqqq.qqqqqqqqq

; ----------------------------------------------------------------------
; DATOS resto_ceb0: Restos de la memoria al grabar: un trozo de un dibujo con
;   mascara
;   0xceb0..0xcf08  (88 bytes)
DATA_resto_ceb0:
	defb 000h,000h,0ffh,0ffh,0ffh,000h	; ceb0
	defb 000h,000h,0ffh,0ffh,0ffh,000h	; ceb6
	defb 000h,000h,0ffh,0ffh,0ffh,000h	; cebc
	defb 000h,000h,0ffh,0ffh,0ffh,000h	; cec2
	defb 000h,000h,0ffh,0ffh,0ffh,000h	; cec8
	defb 000h,000h,0ffh,0ffh,0ffh,006h	; cece
	defb 018h,006h,000h,000h,000h,0ffh	; ced4
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; ceda
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; cee0
	defb 0e3h,0ffh,000h,000h,000h,0ffh	; cee6
	defb 0c0h,0ffh,000h,01ch,000h,0ffh	; ceec
	defb 080h,07fh,000h,03fh,000h,0ffh	; cef2
	defb 000h,03fh,000h,03fh,080h,0ffh	; cef8
	defb 000h,01fh,000h,03fh,080h,0ffh	; cefe
	defb 000h,01fh,000h,01fh	; cf04

; ======================================================================
; CODIGO 0xcf08..0xcf12  (10 bytes)
; ======================================================================


inicio:
	call arranca		;cf08   ; BLOAD"cas:",R entra por aqui: RAM, interrupcion y pantalla en blanco
	jp pinta_carga		;cf0b   ; y a pintar

; ----------------------------------------------------------------------
; Una rutina de ventanas: leer un trozo de pantalla o volcarlo desde un bufer. Los numeros los escribe dentro de sus instrucciones
; ----------------------------------------------------------------------
v_lee_pantalla:
	jr $+8		;cf0e   ; leer: nadie lo pide
v_vuelca_pantalla:
	jr $+14		;cf10   ; volcar: el programa entra directamente en 0xCF1E

; ----------------------------------------------------------------------
; DATOS punteros: Por donde van los patrones y los colores
;   0xcf12..0xcf16  (4 bytes)
DATA_punteros:
	defb 0b0h,0cbh,0b0h,0ceh	; cf12

; ======================================================================
; CODIGO 0xcf16..0xd044  (302 bytes)
; ======================================================================


lee_pantalla:
	ld hl,lee_patrones		;cf16   ; leer: las rutinas que usan IN
	ld de,lee_color		;cf19   ; y la de los colores
	jr pantalla_prepara		;cf1c   ; lo demas es igual
vuelca_pantalla:
	ld hl,escribe_patrones		;cf1e   ; las rutinas que usan OUT
	ld de,escribe_color		;cf21   ; y la de los colores
pantalla_prepara:
	ld (0cf4ch),hl		;cf24   ; quedan escritas en el call de 0xCF4B
	ld (0cfe1h),de		;cf27   ; y en el de 0xCFE0
	ld hl,(09c40h)		;cf2b   ; los patrones
	ld (0cf12h),hl		;cf2e
	ld hl,(0b440h)		;cf31   ; y los colores
	ld (0cf14h),hl		;cf34
	call esquina		;cf37   ; HL, la direccion en la pantalla
	ld a,e			;cf3a
	ld (0cf72h),a		;cf3b   ; los caracteres de cada fila
	ld (0cfaah),a		;cf3e   ; escribe dentro de la instruccion de 0xCFA9
	ld (0cfdfh),a		;cf41   ; escribe dentro de la instruccion de 0xCFDE
	ld a,(0d0a0h)		;cf44   ; las filas
pantalla_fila:
	push af			;cf47
	push hl			;cf48
	ld a,l			;cf49
	di			;cf4a   ; que no entre la interrupcion a medias
	call escribe_patrones		;cf4b   ; los patrones: 0xCF62 o 0xCF98
	call escribe_colores		;cf4e   ; los colores
	ld hl,(0cf12h)		;cf51   ; los patrones:
	ld bc,00100h		;cf54   ; ocho lineas de 32 bytes mas alla
	add hl,bc			;cf57
	ld (0cf12h),hl		;cf58
	pop hl			;cf5b
	inc h			;cf5c   ; la fila siguiente
	pop af			;cf5d
	dec a			;cf5e
	jr nz,pantalla_fila		;cf5f   ; todas
	ret			;cf61
lee_patrones:
	out (099h),a		;cf62   ; direccion de lectura; no se usa
	ld a,h			;cf64
	out (099h),a		;cf65   ; 0x2000 mas arriba, los colores
	ei			;cf67
	or 020h		;cf68
	ld h,a			;cf6a
	ld (escribe_colores+1),hl		;cf6b   ; HL, el bufer
	ld hl,(0cf12h)		;cf6e
	ld b,020h		;cf71
lee_caracter:
	push hl			;cf73   ; sus ocho lineas, una de cada linea del bufer
	in a,(098h)		;cf74
	ld (hl),a			;cf76
	add hl,de			;cf77
	in a,(098h)		;cf78
	ld (hl),a			;cf7a
	add hl,de			;cf7b
	in a,(098h)		;cf7c
	ld (hl),a			;cf7e
	add hl,de			;cf7f
	in a,(098h)		;cf80
	ld (hl),a			;cf82
	add hl,de			;cf83
	in a,(098h)		;cf84
	ld (hl),a			;cf86
	add hl,de			;cf87
	in a,(098h)		;cf88
	ld (hl),a			;cf8a
	add hl,de			;cf8b
	in a,(098h)		;cf8c
	ld (hl),a			;cf8e
	add hl,de			;cf8f
	in a,(098h)		;cf90
	ld (hl),a			;cf92
	pop hl			;cf93
	inc hl			;cf94
	djnz lee_caracter		;cf95
	ret			;cf97
escribe_patrones:
	out (099h),a		;cf98   ; direccion
	ld a,h			;cf9a
	or 040h		;cf9b   ; bit 6: escribir
	out (099h),a		;cf9d
	ei			;cf9f
	or 020h		;cfa0   ; 0x2000 mas arriba, los colores
	ld h,a			;cfa2
	ld (escribe_colores+1),hl		;cfa3   ; para 0xCFD0
	ld hl,(0cf12h)		;cfa6
	ld b,020h		;cfa9   ; los caracteres
escribe_caracter:
	push hl			;cfab
	ld a,(hl)			;cfac   ; sus ocho lineas, sin bucle
	out (098h),a		;cfad
	add hl,de			;cfaf
	ld a,(hl)			;cfb0
	out (098h),a		;cfb1
	add hl,de			;cfb3
	ld a,(hl)			;cfb4
	out (098h),a		;cfb5
	add hl,de			;cfb7
	ld a,(hl)			;cfb8
	out (098h),a		;cfb9
	add hl,de			;cfbb
	ld a,(hl)			;cfbc
	out (098h),a		;cfbd
	add hl,de			;cfbf
	ld a,(hl)			;cfc0
	out (098h),a		;cfc1
	add hl,de			;cfc3
	ld a,(hl)			;cfc4
	out (098h),a		;cfc5
	add hl,de			;cfc7
	ld a,(hl)			;cfc8
	out (098h),a		;cfc9
	pop hl			;cfcb
	inc hl			;cfcc   ; el caracter siguiente
	djnz escribe_caracter		;cfcd   ; todos los de la fila
	ret			;cfcf
escribe_colores:
	ld hl,07700h		;cfd0   ; la direccion; la escribe 0xCFA3
	ld a,l			;cfd3
	di			;cfd4
	out (099h),a		;cfd5
	ld a,h			;cfd7
	out (099h),a		;cfd8
	ei			;cfda
	ld hl,(0cf14h)		;cfdb   ; HL, el color
	ld c,020h		;cfde   ; los caracteres
	call escribe_color		;cfe0   ; 0xCFFA lee y 0xD006 escribe
	ld (0cf14h),hl		;cfe3   ; por donde va
	ret			;cfe6
esquina:
	ld a,(0d098h)		;cfe7   ; la fila es el byte alto
	ld h,a			;cfea
	ld a,(0d099h)		;cfeb   ; la columna
	rlca			;cfee   ; la columna, por ocho
	rlca			;cfef
	rlca			;cff0
	ld l,a			;cff1
	ld de,(0d0a2h)		;cff2   ; los caracteres de una fila
	rlca			;cff6
	rlca			;cff7
	rlca			;cff8
	ret			;cff9
lee_color:
	ld b,008h		;cffa   ; ocho lecturas del mismo caracter
lee_color_byte:
	in a,(098h)		;cffc
	djnz lee_color_byte		;cffe
	ld (hl),a			;d000   ; y se queda con la ultima
	inc hl			;d001
	dec c			;d002
	jr nz,lee_color		;d003
	ret			;d005
escribe_color:
	ld a,(hl)			;d006
	inc hl			;d007
	ld b,008h		;d008   ; el mismo color en las ocho lineas
escribe_color_byte:
	out (098h),a		;d00a
	djnz escribe_color_byte		;d00c
	dec c			;d00e
	jr nz,escribe_color		;d00f
	ret			;d011
pinta_carga:
	ld a,000h		;d012   ; fila 0
pinta_carga_pone:
	ld ix,0d098h		;d014   ; la fila, la linea o el canal
	ld (ix+000h),a		;d018   ; 0xD098: la fila
	ld (ix+001h),a		;d01b   ; 0xD099: y la columna
	ld a,018h		;d01e   ; 24 filas
	ld (ix+008h),a		;d020   ; 0xD0A0
	ld a,000h		;d023
	ld (ix+009h),a		;d025   ; 0xD0A1
	ld a,020h		;d028   ; de 32 caracteres
	ld (ix+00ah),a		;d02a   ; 0xD0A2
	ld a,000h		;d02d
	ld (ix+00bh),a		;d02f   ; 0xD0A3
	ld hl,0b3b0h		;d032   ; el dibujo
	ld (09c40h),hl		;d035   ; sin efecto: hoy el puntero de la rutina es otro
	ld hl,0cbb0h		;d038   ; los colores
	ld (0b440h),hl		;d03b
	call vuelca_pantalla		;d03e   ; lo pinta
	call vuelve_al_basic		;d041   ; y vuelve al BASIC, que carga el fichero siguiente

; ----------------------------------------------------------------------
; DATOS resto_d044: Restos: otra llamada como la anterior y ocho parejas de
;   bytes
;   0xd044..0xd066  (34 bytes)
DATA_resto_d044:
	defb 0cdh,06fh,0d4h,080h,000h,003h,00ch,086h,030h,080h,000h,001h,004h,006h,010h,0c0h	; d044  .o......0.......
	defb 000h,001h,006h,003h,030h,0c0h,000h,001h,003h,00bh,0e0h,0e0h,000h,003h,001h,091h	; d054  ....0...........
	defb 0c0h,0f0h	; d064

; ----------------------------------------------------------------------
; DATOS resto_d066: Un trozo de un programa de MSX-DOS: escribir letras y
;   textos con 0x0005
;   0xd066..0xd098  (50 bytes)
DATA_resto_d066:
	defb 000h,028h,002h,00eh,000h,0f6h,030h,091h,018h,00bh,03eh,00dh,0cdh,07bh,0d0h,03eh	; d066  .(....0...>..{.>
	defb 00ah,018h,002h,03eh,020h,0f5h,0c5h,0d5h,0e5h,05fh,00eh,002h,0cdh,005h,000h,0e1h	; d076  ...> ...._......
	defb 0d1h,0c1h,0f1h,0c9h,01ah,013h,0b7h,0c8h,0d5h,05fh,00eh,006h,0cdh,005h,000h,0d1h	; d086  ........._......
	defb 018h,0f2h	; d096

; ----------------------------------------------------------------------
; DATOS resto_d098: Mas MSX-DOS: la tabla de ordenes (REN, TYPE, DEL, DATE,
;   TIME, RENAME, ERASE, PAUSE, REM, VERIFY, MODE, BASIC, FORMAT) y un aviso
;   en ingles. Los primeros bytes los tapan los parametros de la biblioteca
;   0xd098..0xd163  (203 bytes)
DATA_resto_d098:
	defb 000h,000h,052h,020h,020h,020h,020h,020h,018h,000h,020h,000h,050h,059h,020h,020h	; d098  ..R     .. .PY  
	defb 020h,020h,0f0h,0c7h,054h,059h,050h,045h,020h,020h,020h,020h,025h,0c7h,052h,045h	; d0a8    ..TYPE    %.RE
	defb 04eh,020h,020h,020h,020h,020h,077h,0c7h,044h,045h,04ch,020h,020h,020h,020h,020h	; d0b8  N     w.DEL     
	defb 08ah,0c7h,044h,041h,054h,045h,020h,020h,020h,020h,096h,0cbh,054h,049h,04dh,045h	; d0c8  ..DATE    ..TIME
	defb 020h,020h,020h,020h,085h,0cch,052h,045h,04eh,041h,04dh,045h,020h,020h,077h,0c7h	; d0d8      ..RENAME  w.
	defb 045h,052h,041h,053h,045h,020h,020h,020h,08ah,0c7h,050h,041h,055h,053h,045h,020h	; d0e8  ERASE   ..PAUSE 
	defb 020h,020h,071h,0c7h,052h,045h,04dh,020h,020h,020h,020h,020h,001h,0c4h,056h,045h	; d0f8    q.REM     ..VE
	defb 052h,049h,046h,059h,020h,020h,0c5h,0c7h,04dh,04fh,044h,045h,020h,020h,020h,020h	; d108  RIFY  ..MODE    
	defb 008h,0cdh,042h,041h,053h,049h,043h,020h,020h,020h,050h,0cdh,046h,04fh,052h,04dh	; d118  ..BASIC   P.FORM
	defb 041h,054h,020h,020h,056h,0cdh,00dh,00ah,049h,06eh,073h,065h,072h,074h,020h,064h	; d128  AT  V...Insert d
	defb 069h,073h,06bh,020h,077h,069h,074h,068h,020h,062h,061h,074h,063h,068h,020h,066h	; d138  isk with batch f
	defb 069h,06ch,065h,00dh,00ah,061h,06eh,064h,020h,073h,074h,072h,069h,06bh,065h,020h	; d148  ile..and strike 
	defb 061h,06eh,079h,020h,06bh,065h,079h,020h,0c3h,058h,0d3h	; d158  any key .X.

; ======================================================================
; CODIGO 0xd163..0xd1b1  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA BIBLIOTECA DEL COMPILADOR =====
; Pantalla, teclado, numeros y azar para un BASIC compilado. Es la misma biblioteca, casi byte a byte, que llevan Army Moves, Phantis
; y Basket Master Executive Version. Aqui viaja solo en la pantalla de carga, y se queda en la memoria: el juego, que esta en
; ensamblador, usa de ella el arranque, la interrupcion, el teclado, las letras, los numeros, el INPUT, las pausas y las piezas.
; ----------------------------------------------------------------------
v_azar_entre:
	jp azar_entre		;d163   ; azar entre dos numeros
v_input:
	jp input_texto		;d166   ; INPUT de un texto
v_espera_tecla:
	jp espera_tecla_lib		;d169   ; espera a que se suelte todo y se pulse una tecla
v_multiplica:
	jp multiplica		;d16c   ; HL = HL x BC
v_multiplica_byte:
	jp multiplica_byte		;d16f   ; A = A x C
v_divide:
	jp divide		;d172   ; HL = HL / BC
v_divide_byte:
	jp divide_byte		;d175   ; A = A / C
v_vuelve_al_basic:
	jp vuelve_al_basic		;d178   ; devuelve la ROM y vuelve al BASIC
v_inkey:
	jp inkey		;d17b   ; mira una tecla por su numero
v_azar:
	jp azar		;d17e   ; RND
v_borde:
	jp borde		;d181   ; color del borde
v_llena:
	jp llena		;d184   ; llena BC bytes desde HL
v_cls:
	jp cls		;d187   ; borra la pantalla
v_tinta:
	jp tinta		;d18a   ; color de las letras
v_input_numero:
	jp input_numero		;d18d   ; INPUT de un numero
v_papel:
	jp papel		;d190   ; color del fondo
v_doke:
	jp doke		;d193   ; escribe una palabra
v_pausa:
	jp pausa		;d196   ; PAUSE; con 0, espera una tecla
v_print:
	jp imprime_texto		;d199   ; PRINT del texto que va detras de la llamada, hasta un 0
v_print_numero:
	jp imprime_numero		;d19c   ; PRINT de un entero
v_print_byte:
	jp imprime_byte		;d19f   ; PRINT de un byte
v_lee_teclado:
	jp lee_teclado		;d1a2   ; lee el teclado entero
v_mira_tecla:
	jp mira_tecla		;d1a5   ; busca el bit de una tecla
v_llena_pieza:
	jp llena_pieza		;d1a8   ; llena el sitio de una pieza con un valor
v_pinta_pieza:
	jp pinta_pieza_lib		;d1ab   ; pinta una pieza
v_direccion:
	jp direccion		;d1ae   ; direccion en el bufer de una linea y una columna

; ----------------------------------------------------------------------
; DATOS modoNumero: Los ceros de delante de los numeros: 0, no salen; 1,
;   salen; 2, espacios
;   0xd1b1..0xd1b2  (1 bytes)
DATA_modoNumero:
	defb 000h	; d1b1

; ----------------------------------------------------------------------
; DATOS modoHexa: Con algo distinto de 0, en hexadecimal
;   0xd1b2..0xd1b3  (1 bytes)
DATA_modoHexa:
	defb 000h	; d1b2

; ----------------------------------------------------------------------
; DATOS anchoTab: Columnas del tabulador
;   0xd1b3..0xd1b4  (1 bytes)
DATA_anchoTab:
	defb 008h	; d1b3

; ----------------------------------------------------------------------
; DATOS aPantalla: 0: las letras y las piezas van a la pantalla; 1: al bufer
;   0xd1b4..0xd1b5  (1 bytes)
DATA_aPantalla:
	defb 000h	; d1b4

; ----------------------------------------------------------------------
; DATOS anchoBufer: Columnas del bufer o de la pantalla
;   0xd1b5..0xd1b6  (1 bytes)
DATA_anchoBufer:
	defb 020h	; d1b5

; ----------------------------------------------------------------------
; DATOS pBufPatrones: Bufer de patrones
;   0xd1b6..0xd1b8  (2 bytes)
DATA_pBufPatrones:
	defb 028h,0a0h	; d1b6

; ----------------------------------------------------------------------
; DATOS pBufColores: Bufer de colores
;   0xd1b8..0xd1ba  (2 bytes)
DATA_pBufColores:
	defb 0e0h,0abh	; d1b8

; ----------------------------------------------------------------------
; DATOS pColorAqui: El color de la ultima direccion calculada
;   0xd1ba..0xd1bc  (2 bytes)
DATA_pColorAqui:
	defb 000h,000h	; d1ba

; ----------------------------------------------------------------------
; DATOS colorLetras: Color con el que se pinta una pieza, uno por linea. El
;   juego pone dos: cuatro lineas de uno y cuatro de otro
;   0xd1bc..0xd1c4  (8 bytes)
DATA_colorLetras:
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1bc  ........

; ----------------------------------------------------------------------
; DATOS registrosVDP: Los ocho registros del VDP: SCREEN 2
;   0xd1c4..0xd1cc  (8 bytes)
DATA_registrosVDP:
	defb 002h,0e0h,006h,0ffh,003h,036h,007h,001h	; d1c4  .....6..

; ----------------------------------------------------------------------
; DATOS pLetras: Donde empieza la letra
;   0xd1cc..0xd1ce  (2 bytes)
DATA_pLetras:
	defb 0bfh,01bh	; d1cc

; ----------------------------------------------------------------------
; DATOS pCodigos: La tabla de teclas a letras
;   0xd1ce..0xd1d0  (2 bytes)
DATA_pCodigos:
	defb 0d0h,0d1h	; d1ce

; ----------------------------------------------------------------------
; DATOS codigosTeclas: Que letra da cada tecla, por fila y bit
;   0xd1d0..0xd218  (72 bytes)
DATA_codigosTeclas:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; d1d0  01234567
	defb 038h,039h,02dh,03dh,05ch,028h,029h,03ah	; d1d8  89-=\():
	defb 02ch,03bh,02ch,026h,02fh,040h,041h,042h	; d1e0  ,;,&/@AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; d1e8  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; d1f0  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; d1f8  STUVWXYZ
	defb 001h,002h,003h,004h,006h,031h,032h,033h	; d200  .....123
	defb 034h,035h,005h,009h,00ah,010h,00bh,00dh	; d208  45......
	defb 020h,014h,015h,016h,010h,002h,001h,009h	; d210   .......

; ----------------------------------------------------------------------
; DATOS bitsPalanca: Que bit se apaga por cada direccion de la palanca
;   0xd218..0xd221  (9 bytes)
DATA_bitsPalanca:
	defb 0ffh,0dfh,05fh,07fh,03fh,0bfh,0afh,0efh,0cfh	; d218  .._.?....

; ----------------------------------------------------------------------
; DATOS ranuras: Ranura de la ROM, ranura de la RAM, contadores de la busqueda
;   y la pila de antes
;   0xd221..0xd229  (8 bytes)
DATA_ranuras:
	defb 000h,08bh,003h,002h,040h,08bh,0aeh,089h	; d221  ....@...

; ----------------------------------------------------------------------
; DATOS firmaRAM: Los siete bytes DiNaMiC, con los que se prueba si hay RAM en
;   la pagina 1; detras, el mensaje Insuficiente Ram+:
;   0xd229..0xd241  (24 bytes)
DATA_firmaRAM:
	defb 044h,069h,04eh,061h,04dh,069h,043h,049h,06eh,073h,075h,066h,069h,063h,069h,065h	; d229  DiNaMiCInsuficie
	defb 06eh,074h,065h,020h,052h,061h,06dh,02bh	; d239  nte Ram+

; ======================================================================
; CODIGO 0xd241..0xd9b6  (1909 bytes)
; ======================================================================


llena_pieza:
	ld a,(0d1b4h)		;d241   ; a la pantalla o al bufer?
	or a			;d244
	jr nz,llena_pieza_bufer		;d245   ; al bufer
	ld hl,0003eh		;d247   ; 0x3E: el valor de detras, en vez del dibujo
	jr pinta_pieza_vram		;d24a
pinta_pieza_lib:
	ld a,(0d1b4h)		;d24c   ; a la pantalla o al bufer?
	or a			;d24f
	jr nz,pinta_pieza_bufer		;d250   ; al bufer
	ld hl,0007eh		;d252   ; 0x7E: ld a,(hl), byte a byte

; ----------------------------------------------------------------------
; A la pantalla: por caracteres, y luego los colores con el mismo bucle cambiando su primera instruccion
; ----------------------------------------------------------------------
pinta_pieza_vram:
	ld (pinta_pieza_byte),hl		;d255   ; la instruccion de 0xD2A7
	ld a,(0d099h)		;d258   ; columna x 8
	rlca			;d25b
	rlca			;d25c
	rlca			;d25d   ; x 8
	ld l,a			;d25e
	ld a,(0d098h)		;d25f   ; linea / 8 es el byte alto
	srl a		;d262
	srl a		;d264
	srl a		;d266   ; linea / 8
	or 040h		;d268   ; bit 6: escribir
	ld h,a			;d26a
	ld de,(0d0a2h)		;d26b   ; ancho x 8, para el paso
	ld a,e			;d26f
	rlca			;d270
	rlca			;d271
	rlca			;d272   ; x 8
	ld (0d2b7h),a		;d273   ; escribe dentro de la instruccion de 0xD2B6
	push hl			;d276
	call pinta_pieza_filas		;d277   ; los patrones
	ld a,(0d1bch)		;d27a   ; y ahora los colores: ld a,color
	ld h,a			;d27d
	ld l,03eh		;d27e
	ld (pinta_pieza_byte),hl		;d280   ; escribe dentro de la instruccion de 0xD2A7
	pop hl			;d283   ; la misma direccion
	ld a,h			;d284
	or 020h		;d285   ; 0x2000 mas arriba
	ld h,a			;d287
pinta_pieza_filas:
	ld a,(0d0a0h)		;d288   ; lineas / 8
	srl a		;d28b
	srl a		;d28d
	srl a		;d28f
	ld b,a			;d291
pinta_pieza_fila:
	push bc			;d292
	push hl			;d293
	ld a,l			;d294   ; direccion de la VRAM
	di			;d295   ; que no entre la interrupcion a medias
	out (099h),a		;d296
	ld a,h			;d298
	out (099h),a		;d299   ; direccion
	ei			;d29b
	ld hl,(0d09ah)		;d29c   ; el dibujo o el sonido
	ld a,(0d0a2h)		;d29f   ; el ancho
	ld b,a			;d2a2
pinta_pieza_caracter:
	push bc			;d2a3
	push hl			;d2a4
	ld b,008h		;d2a5   ; ocho lineas
pinta_pieza_byte:
	ld a,(hl)			;d2a7   ; la cambian 0xD255 y 0xD280
	nop			;d2a8
	out (098h),a		;d2a9   ; a la VRAM
	add hl,de			;d2ab   ; a la linea de abajo del caracter: DE es el ancho
	djnz pinta_pieza_byte		;d2ac   ; ocho lineas
	pop hl			;d2ae
	inc hl			;d2af   ; el caracter siguiente
	pop bc			;d2b0
	djnz pinta_pieza_caracter		;d2b1   ; todos los caracteres
	ld hl,(0d09ah)		;d2b3   ; el dibujo o el sonido
	ld bc,00000h		;d2b6   ; 7 x ancho; lo escribe 0xD273
	add hl,bc			;d2b9   ; a la fila siguiente de la pieza
	ld (0d09ah),hl		;d2ba   ; a el dibujo o el sonido
	pop hl			;d2bd
	inc h			;d2be   ; una fila mas
	pop bc			;d2bf
	djnz pinta_pieza_fila		;d2c0   ; todas las filas
	ret			;d2c2
llena_pieza_bufer:
	ld hl,borra_linea		;d2c3   ; llenando con ceros: 0xD308
	jr pinta_pieza_bufer_2		;d2c6
pinta_pieza_bufer:
	ld hl,copia_linea		;d2c8   ; copiando: 0xD300
pinta_pieza_bufer_2:
	ld (0d2f5h),hl		;d2cb   ; la rutina de copiar una linea
	ld a,(0d0a2h)		;d2ce   ; ancho
	ld (0d2f3h),a		;d2d1   ; escribe dentro de la instruccion de 0xD2F2
	ld b,a			;d2d4
	ld a,(0d1b5h)		;d2d5   ; 30 menos el ancho: el paso
	sub b			;d2d8
	ld (0d2f8h),a		;d2d9   ; escribe dentro de la instruccion de 0xD2F7
	ld (0d32dh),a		;d2dc   ; escribe dentro de la instruccion de 0xD32C
	ld a,(0d099h)		;d2df   ; columna
	ld e,a			;d2e2
	ld a,(0d098h)		;d2e3   ; la fila, la linea o el canal
	call direccion		;d2e6   ; HL = direccion en el bufer
	ld de,(0d09ah)		;d2e9   ; el dibujo o el sonido
	ld a,(0d0a0h)		;d2ed   ; el alto
	ld b,a			;d2f0
pinta_pieza_linea:
	push bc			;d2f1
	ld b,004h		;d2f2   ; el ancho lo escribe 0xD2D1
	call copia_linea		;d2f4   ; copia una linea (0xD300) o la borra (0xD308)
	ld bc,0001eh		;d2f7   ; el paso lo escribe 0xD2D9
	add hl,bc			;d2fa
	pop bc			;d2fb
	djnz pinta_pieza_linea		;d2fc   ; todas las lineas
	jr pinta_pieza_colores		;d2fe   ; al acabar, los colores (0xD30E)
copia_linea:
	ld a,(de)			;d300
	nop			;d301   ; un nop: el sitio justo para un and, or o xor (hl)
	ld (hl),a			;d302   ; al bufer
	inc de			;d303
	inc hl			;d304
	djnz copia_linea		;d305
	ret			;d307
borra_linea:
	ld (hl),000h		;d308
	inc hl			;d30a
	djnz borra_linea		;d30b
	ret			;d30d
pinta_pieza_colores:
	ld hl,(0d1bah)		;d30e   ; el sitio del bufer de colores
	ld a,(0d0a0h)		;d311   ; filas, una de mas
	srl a		;d314
	srl a		;d316
	srl a		;d318   ; lineas / 8
	inc a			;d31a
	ld b,a			;d31b
	ld a,(0d1bch)		;d31c   ; el color de las letras
	ld (pinta_pieza_color+1),a		;d31f   ; escribe dentro de la instruccion de 0xD327
pinta_pieza_colores_fila:
	push bc			;d322
	ld a,(0d0a2h)		;d323   ; el ancho
	ld b,a			;d326
pinta_pieza_color:
	ld (hl),000h		;d327   ; el color lo escribe 0xD31C
	inc hl			;d329
	djnz pinta_pieza_color		;d32a   ; una fila
	ld bc,00000h		;d32c   ; a la fila siguiente; lo escribe 0xD2DC
	add hl,bc			;d32f
	pop bc			;d330
	djnz pinta_pieza_colores_fila		;d331   ; todas
	ret			;d333

; ----------------------------------------------------------------------
; VPOKE: direccion en 0xD09A y valor en 0xD098
; ----------------------------------------------------------------------
vpoke:
	ld hl,(0d09ah)		;d334   ; el dibujo o el sonido
	ld a,l			;d337
	di			;d338
	out (099h),a		;d339
	ld a,h			;d33b
	or 040h		;d33c   ; bit 6: escribir
	out (099h),a		;d33e
	ei			;d340
	ld a,(0d098h)		;d341   ; el valor
	out (098h),a		;d344   ; a la VRAM
	ret			;d346
vpeek:
	ld hl,(0d09ah)		;d347   ; VPEEK
	ld a,l			;d34a
	di			;d34b
	out (099h),a		;d34c
	ld a,h			;d34e
	out (099h),a		;d34f
	ei			;d351
	in a,(098h)		;d352   ; lee
	ld (0d098h),a		;d354   ; a la fila, la linea o el canal
	ret			;d357

; ----------------------------------------------------------------------
; ===== EL ARRANQUE DE LA BIBLIOTECA =====
; Busca RAM para la pagina 1 (0x4000-0x7FFF), donde el MSX tiene el BASIC, y pone su propia interrupcion en modo 2
; ----------------------------------------------------------------------
arranca:
	di			;d358   ; nada de interrupciones mientras tanto
	in a,(099h)		;d359   ; borra el aviso del VDP
	pop hl			;d35b   ; la direccion de vuelta, antes de cambiar de pila
	ld (0d227h),sp		;d35c   ; la pila del BASIC, para volver
	ld sp,0f55ch		;d360   ; la pila nueva
	push hl			;d363   ; la direccion de vuelta, en la pila nueva
	ld b,001h		;d364   ; que ranura hay en la pagina 1
	call ranura_de_pagina		;d366   ; A = su numero de ranura
	ld (0d221h),a		;d369   ; la del BASIC
	ld a,040h		;d36c   ; busca RAM en la pagina 0x40
	ld (0d225h),a		;d36e
	call busca_ram		;d371
	jr c,sin_ram		;d374   ; no hay
	ld a,(0d226h)		;d376   ; la ranura encontrada
	ld (0d222h),a		;d379
	ld hl,04111h		;d37c   ; variables de 0x4111-0x4115 a cero
	ld bc,00005h		;d37f
	call llena		;d382
	call pone_registros		;d385   ; los registros del VDP
	ld a,0c3h		;d388   ; un jp en 0xFEE4, el gancho de escribir en pantalla de la BIOS: el rst 0x18 acaba en 0xD8DF
	ld (0fee4h),a		;d38a   ; 0xC3: jp
	ld hl,gancho_de_letra		;d38d
	ld (0fee5h),hl		;d390
	ld hl,04000h		;d393   ; la tabla del modo 2: 257 bytes iguales a 0x41 en 0x4000-0x4100
	ld bc,00041h		;d396
arranca_tabla:
	ld (hl),c			;d399
	inc hl			;d39a
	djnz arranca_tabla		;d39b
	ld (hl),c			;d39d
	ld a,0c3h		;d39e   ; y en 0x4141, un jp a la interrupcion
	ld (04141h),a		;d3a0
	ld hl,interrupcion		;d3a3
	ld (04142h),hl		;d3a6
	ld a,040h		;d3a9   ; la tabla esta en la pagina 0x40
	ld i,a		;d3ab   ; I = 0x40
	im 2		;d3ad   ; modo 2
	ei			;d3af
	jp cls		;d3b0   ; borra la pantalla y vuelve
sin_ram:
	ld a,00dh		;d3b3   ; un salto de linea
	call 000a2h		;d3b5   ; BIOS CHPUT - Displays one character
	ld hl,0d230h		;d3b8   ; Insuficiente Ram+:
sin_ram_letra:
	ld a,(hl)			;d3bb
	cp 02bh		;d3bc   ; hasta el +
	jr z,sin_ram_fin		;d3be
	call 000a2h		;d3c0   ; BIOS CHPUT - Displays one character
	inc hl			;d3c3
	jr sin_ram_letra		;d3c4
sin_ram_fin:
	ld a,0ffh		;d3c6   ; espera y reinicia el MSX
	call pausa		;d3c8
	rst 0			;d3cb   ; rst 0: arranque en frio
ranura_de_pagina:
	call 00138h		;d3cc   ; BIOS RSLREG - Reads the primary slot register | RSLREG: las cuatro ranuras primarias
	inc b			;d3cf
	push bc			;d3d0
ranura_de_pagina_corre:
	dec b			;d3d1   ; dos bits por pagina
	jr z,ranura_de_pagina_2		;d3d2
	rrca			;d3d4
	rrca			;d3d5   ; la pagina siguiente
	jr ranura_de_pagina_corre		;d3d6
ranura_de_pagina_2:
	and 003h		;d3d8
	ld e,a			;d3da
	ld d,000h		;d3db
	ld hl,0fcc1h		;d3dd   ; EXPTBL: esta ampliada?
	add hl,de			;d3e0
	ld e,a			;d3e1
	ld a,(hl)			;d3e2
	and 080h		;d3e3   ; bit 7: ampliada
	or e			;d3e5   ; ranura, con su bit 7
	ld e,a			;d3e6
	inc hl			;d3e7   ; y la ranura secundaria, en la copia de cuatro bytes mas alla
	inc hl			;d3e8
	inc hl			;d3e9
	inc hl			;d3ea
	ld a,(hl)			;d3eb
	pop bc			;d3ec
ranura_secundaria:
	dec b			;d3ed
	jr z,ranura_secundaria_2		;d3ee
	rrca			;d3f0
	rrca			;d3f1
	jr ranura_secundaria		;d3f2
ranura_secundaria_2:
	rlca			;d3f4
	rlca			;d3f5
	and 00ch		;d3f6   ; bits 2 y 3: la secundaria
	or e			;d3f8
	ret			;d3f9
busca_ram:
	xor a			;d3fa   ; desde la ranura 0
busca_ram_ranura:
	ld (0d223h),a		;d3fb
	ld e,a			;d3fe
	ld d,000h		;d3ff
	ld hl,0fcc1h		;d401
	add hl,de			;d404   ; su sitio en EXPTBL
	bit 7,(hl)		;d405   ; si esta ampliada, mira sus cuatro
	jr nz,busca_ram_ampliada		;d407   ; si
	ld a,(0d225h)		;d409
	ld h,a			;d40c
	ld a,(0d223h)		;d40d
	ld (0d226h),a		;d410
	call 00024h		;d413   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: la pone en la pagina
	call es_ram		;d416   ; es RAM?
	jr nz,busca_ram_siguiente		;d419   ; no
	xor a			;d41b   ; carry a cero: encontrada
	ret			;d41c
busca_ram_siguiente:
	ld a,(0d223h)		;d41d
	inc a			;d420
	cp 004h		;d421
	jr c,busca_ram_ranura		;d423   ; las cuatro
	scf			;d425   ; carry: no hay
	ret			;d426
busca_ram_ampliada:
	xor a			;d427
busca_ram_secundaria:
	ld (0d224h),a		;d428
	rlca			;d42b
	rlca			;d42c
	and 00ch		;d42d   ; la secundaria, en los bits 2 y 3
	set 7,a		;d42f   ; bit 7: ranura ampliada
	ld e,a			;d431
	ld a,(0d223h)		;d432
	or e			;d435   ; mas la primaria
	ld e,a			;d436
	ld a,(0d225h)		;d437
	ld h,a			;d43a
	ld a,e			;d43b
	ld (0d226h),a		;d43c
	call 00024h		;d43f   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	call es_ram		;d442   ; es RAM?
	jr nz,busca_ram_sig_secundaria		;d445
	xor a			;d447
	ret			;d448
busca_ram_sig_secundaria:
	ld a,(0d224h)		;d449
	inc a			;d44c
	cp 004h		;d44d
	jr c,busca_ram_secundaria		;d44f   ; las cuatro
	jr busca_ram_siguiente		;d451

; ----------------------------------------------------------------------
; Escribe DiNaMiC al principio de la pagina y mira si se queda escrito
; ----------------------------------------------------------------------
es_ram:
	ld a,(0d225h)		;d453
	ld d,a			;d456   ; DE = 0x4000
	ld e,000h		;d457
	ld hl,0d229h		;d459   ; los siete bytes de 0xD229
	push de			;d45c
	push hl			;d45d
	ld bc,00007h		;d45e
	ldir		;d461   ; escribe la firma
	pop hl			;d463
	pop de			;d464
	ld b,007h		;d465
es_ram_compara:
	ld a,(de)			;d467
	cp (hl)			;d468
	ret nz			;d469   ; no se ha quedado: no es RAM
	inc de			;d46a
	inc hl			;d46b
	djnz es_ram_compara		;d46c   ; los siete
	ret			;d46e

; ----------------------------------------------------------------------
; Quita el gancho, vuelve al modo 1, repone la ROM del BASIC y la pantalla de texto. Tambien sale con ESC, si no lo cambia el cargador
; ----------------------------------------------------------------------
vuelve_al_basic:
	di			;d46f
	ld a,0c9h		;d470   ; un ret en el gancho
	ld (0fee4h),a		;d472
	im 1		;d475   ; modo 1, el de la BIOS
	ld h,040h		;d477   ; pagina 0x40
	ld a,(0d221h)		;d479   ; la ranura del BASIC
	call 00024h		;d47c   ; BIOS ENASLT - Switches to specified slot and page definitively
	nop			;d47f   ; tres nop: aqui la biblioteca volvia a la pantalla de texto (INITXT). En esta copia lo han quitado para que el dibujo se quede
	nop			;d480
	nop			;d481
	ei			;d482   ; y las interrupciones de la BIOS
	ld sp,(0d227h)		;d483   ; la pila de antes
	ret			;d487
v_409b:
	jp 0409bh		;d488   ; jp 0x409B, un sitio de la RAM sin codigo. No llega nadie aqui

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION ===== Una vez por cuadro: musica o efecto, reloj y teclado
; ----------------------------------------------------------------------
interrupcion:
	di			;d48b   ; no a medias
	push af			;d48c
	in a,(099h)		;d48d   ; el VDP avisa con el bit 7
	and a			;d48f
	jp p,interrupcion_fin		;d490   ; no era el
	push bc			;d493
	push hl			;d494
	push de			;d495
	push ix		;d496
	push iy		;d498   ; todos los registros que se usan
	call nada_de_musica		;d49a   ; la musica o el efecto: la direccion la escribe la rutina de tocar. En la cinta, un ret
	call reloj		;d49d   ; el reloj
	call mira_teclado		;d4a0   ; el teclado
	pop iy		;d4a3
	pop ix		;d4a5
	pop de			;d4a7
	pop hl			;d4a8
	pop bc			;d4a9
interrupcion_fin:
	pop af			;d4aa
	ei			;d4ab   ; otra vez
nada_de_musica:
	ret			;d4ac
reloj:
	ld hl,(04111h)		;d4ad   ; cuadros desde el arranque
	inc hl			;d4b0
	ld (04111h),hl		;d4b1
	ld a,h			;d4b4
	or l			;d4b5
	jr nz,reloj_azar		;d4b6   ; no ha dado la vuelta
	ld hl,04113h		;d4b8   ; el tercer byte
	inc (hl)			;d4bb
reloj_azar:
	ld hl,(04114h)		;d4bc   ; y la semilla del azar cambia tambien en cada cuadro
	inc hl			;d4bf
	ld (04114h),hl		;d4c0
	ret			;d4c3
mira_teclado:
	call lee_filas		;d4c4
	jp que_tecla		;d4c7
cls:
	call apaga_pantalla		;d4ca   ; la pantalla, apagada
	ld hl,00000h		;d4cd   ; el cursor, arriba a la izquierda
	ld (04102h),hl		;d4d0   ; a fila del cursor
	ld bc,01800h		;d4d3   ; patrones a cero
	xor a			;d4d6
	call llena_vram		;d4d7
	ld hl,02000h		;d4da   ; colores al de 0xD1BC
	ld bc,01800h		;d4dd
	ld a,(0d1bch)		;d4e0   ; el color de las letras
	call llena_vram		;d4e3   ; 0x1800 bytes
	ld hl,01800h		;d4e6   ; nombres 0-255 tres veces
	ld bc,00300h		;d4e9
	xor a			;d4ec
	call cuenta_en_vram		;d4ed   ; 768 nombres
enciende_pantalla:
	ld hl,0d1c5h		;d4f0
	set 6,(hl)		;d4f3   ; bit 6: pantalla encendida
registro_1:
	ld b,(hl)			;d4f5
	ld c,001h		;d4f6
escribe_registro:
	ld a,b			;d4f8   ; el valor en B y el registro en C
	out (099h),a		;d4f9
	ld a,c			;d4fb
	or 080h		;d4fc   ; bit 7: es un registro
	out (099h),a		;d4fe
	ret			;d500
apaga_pantalla:
	ld hl,0d1c5h		;d501
	res 6,(hl)		;d504   ; bit 6 a cero: apagada
	jr registro_1		;d506
pone_registros:
	ld hl,0d1cbh		;d508   ; del 7 al 0
	ld c,007h		;d50b
pone_registro:
	ld b,(hl)			;d50d
	call escribe_registro		;d50e
	dec hl			;d511
	dec c			;d512
	jp p,pone_registro		;d513   ; los ocho
	ret			;d516
llena_vram:
	ld e,a			;d517
	ld a,l			;d518   ; direccion de escritura
	out (099h),a		;d519
	ld a,h			;d51b
	or 040h		;d51c
	out (099h),a		;d51e   ; direccion
llena_vram_byte:
	ld a,e			;d520
	out (098h),a		;d521   ; un byte
	dec bc			;d523
	ld a,b			;d524
	or c			;d525
	jr nz,llena_vram_byte		;d526   ; todos
	ret			;d528
cuenta_en_vram:
	ld e,a			;d529
	ld a,l			;d52a   ; direccion de escritura
	out (099h),a		;d52b
	ld a,h			;d52d
	or 040h		;d52e
	out (099h),a		;d530
cuenta_en_vram_byte:
	ld a,e			;d532
	out (098h),a		;d533   ; el nombre
	inc e			;d535   ; 0, 1, 2... 255 y vuelta a empezar
	dec bc			;d536
	ld a,b			;d537
	or c			;d538
	jr nz,cuenta_en_vram_byte		;d539   ; todos
	ret			;d53b

; ----------------------------------------------------------------------
; Llena con el byte de 0xD53D, que en la cinta es un 0
; ----------------------------------------------------------------------
llena:
	ld (hl),000h		;d53c   ; el byte
	push hl			;d53e   ; y se copia hacia delante
	pop de			;d53f
	inc de			;d540
	dec bc			;d541
	ldir		;d542   ; el byte se va copiando a si mismo
	ret			;d544
borde:
	ld (0d1cbh),a		;d545   ; a el registro 7 del VDP
	ld b,a			;d548
	ld c,007h		;d549   ; registro 7 del VDP
	jr escribe_registro		;d54b
papel:
	ld b,a			;d54d   ; cambia los cuatro bits de abajo del color
	ld a,(0d1bch)		;d54e   ; el color de las letras
	and 0f0h		;d551   ; se queda con la tinta
	jr junta_color		;d553
tinta:
	rlca			;d555   ; y los de arriba
	rlca			;d556
	rlca			;d557
	rlca			;d558   ; a los cuatro bits de arriba
	ld b,a			;d559
	ld a,(0d1bch)		;d55a   ; el color de las letras
	and 00fh		;d55d
junta_color:
	or b			;d55f   ; y los dos juntos
	ld (0d1bch),a		;d560   ; a el color de las letras
	ret			;d563
lee_teclado:
	di			;d564
	call lee_filas		;d565
	ei			;d568
	ret			;d569
lee_filas:
	ld hl,04104h		;d56a   ; a 0x4104: nueve filas de teclas y dos de palanca
	xor a			;d56d
lee_fila:
	push af			;d56e
	call 00141h		;d56f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	di			;d572
	ld (hl),a			;d573   ; su fila
	inc hl			;d574
	pop af			;d575
	inc a			;d576
	cp 009h		;d577
	jr c,lee_fila		;d579   ; nueve filas
	ld a,001h		;d57b   ; los dos mandos: su palanca y su boton
	ld (04121h),a		;d57d
	call lee_mando		;d580
	ld a,003h		;d583   ; mando 2
	ld (04121h),a		;d585
	dec a			;d588   ; y su puerto
lee_mando:
	push hl			;d589
	call 000d5h		;d58a   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	di			;d58d
	ld hl,0d218h		;d58e   ; el bit que toca
	ld e,a			;d591
	ld d,000h		;d592
	add hl,de			;d594
	ld a,(hl)			;d595   ; el dibujo de bits de esa direccion
	pop hl			;d596
	ld (hl),a			;d597
	push hl			;d598
	ld a,(04121h)		;d599
	call 000d8h		;d59c   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	di			;d59f
	pop hl			;d5a0
	cp 0ffh		;d5a1   ; no pulsado
	jr nz,lee_mando_fin		;d5a3
	res 0,(hl)		;d5a5   ; con el boton, el bit 0
lee_mando_fin:
	inc hl			;d5a7
	ret			;d5a8

; ----------------------------------------------------------------------
; Busca la primera tecla pulsada; deja su numero en 0x410F y su letra en 0x4110
; ----------------------------------------------------------------------
que_tecla:
	ld hl,04104h		;d5a9
	ld b,00ah		;d5ac
que_tecla_fila:
	ld a,(hl)			;d5ae
	cp 0ffh		;d5af
	jr z,que_tecla_siguiente		;d5b1   ; nada en esta fila
	ld c,000h		;d5b3
que_tecla_bit:
	rrca			;d5b5
	jr nc,que_tecla_numero		;d5b6   ; aqui esta
	inc c			;d5b8
	jr que_tecla_bit		;d5b9
que_tecla_numero:
	ld a,00ah		;d5bb
	sub b			;d5bd   ; fila = 10 - las que quedan
	rlca			;d5be   ; fila x 8 + bit
	rlca			;d5bf
	rlca			;d5c0
	add a,c			;d5c1
	ld (0410fh),a		;d5c2   ; a la ultima tecla
	ld e,a			;d5c5
	ld d,000h		;d5c6
	ld hl,(0d1ceh)		;d5c8   ; su letra
	add hl,de			;d5cb
	ld a,(hl)			;d5cc
	cp 005h		;d5cd   ; con el codigo 5, el de ESC, se vuelve al BASIC. El cargador lo cambia por un 0 (POKE 54734), que no es el de ninguna tecla
	jp z,vuelve_al_basic		;d5cf   ; adios
que_tecla_guarda:
	ld (04110h),a		;d5d2   ; a su letra
	ret			;d5d5
que_tecla_siguiente:
	inc hl			;d5d6
	djnz que_tecla_fila		;d5d7   ; las diez filas
	ld (0410fh),a		;d5d9   ; 0xFF: ninguna
	jr que_tecla_guarda		;d5dc
mira_tecla:
	ld l,a			;d5de
	srl l		;d5df   ; numero / 8, la fila
	srl l		;d5e1
	srl l		;d5e3   ; / 8
	ld bc,04104h		;d5e5
	ld h,000h		;d5e8
	add hl,bc			;d5ea
	and 007h		;d5eb   ; numero mod 8, el bit
	rlca			;d5ed
	rlca			;d5ee
	rlca			;d5ef
	or 046h		;d5f0   ; 0x46 + 8 x bit: el segundo byte de bit n,(hl)
	ld (0d5f6h),a		;d5f2   ; el bit, escrito dentro del propio bit n,(hl)
	bit 0,(hl)		;d5f5   ; bit n: 0 si esta pulsada
	ret			;d5f7
inkey:
	call mira_tecla		;d5f8
	ld h,000h		;d5fb
	jr z,inkey_si		;d5fd   ; pulsada
	ld a,0ffh		;d5ff   ; 0xFF si no esta pulsada
	ld l,a			;d601
	ret			;d602
inkey_si:
	xor a			;d603   ; 0 si lo esta
	ld l,a			;d604
	ret			;d605

; ----------------------------------------------------------------------
; RND: la semilla por 41 (sumas y desplazamientos), sin el bit 15
; ----------------------------------------------------------------------
azar:
	push de			;d606
	ld hl,(04114h)		;d607
	ld d,h			;d60a
	ld e,l			;d60b
	add hl,hl			;d60c
	add hl,hl			;d60d   ; x 4
	add hl,de			;d60e   ; x 5
	add hl,hl			;d60f
	add hl,hl			;d610
	add hl,hl			;d611   ; x 40
	add hl,de			;d612   ; x 41
	res 7,h		;d613   ; sin signo
	ld (04114h),hl		;d615
	ld a,l			;d618   ; el byte bajo, para quien quiera un byte
	pop de			;d619
	ret			;d61a
azar_entre:
	ld de,(0d098h)		;d61b   ; los dos limites
	ld hl,(0d09ah)		;d61f   ; el dibujo o el sonido
	push de			;d622
	xor a			;d623
	sbc hl,de		;d624   ; lo que va de uno a otro
	push hl			;d626
	pop bc			;d627
	ld hl,07fffh		;d628
	call divide		;d62b   ; paso
	push hl			;d62e
	call azar		;d62f   ; el azar, a escala
	pop bc			;d632
	call divide		;d633   ; azar / paso
	pop de			;d636
	add hl,de			;d637   ; mas el primero
	ld (0d098h),hl		;d638   ; a la fila, la linea o el canal
	ret			;d63b
doke:
	ex de,hl			;d63c
	ld (hl),e			;d63d   ; la palabra
	inc hl			;d63e
	ld (hl),d			;d63f
	inc hl			;d640
	ex de,hl			;d641
	ret			;d642

; ----------------------------------------------------------------------
; ===== INPUT ===== Que letras se admiten: aqui 0-9 y A-F
; ----------------------------------------------------------------------
letra_hexa:
	cp 030h		;d643
	jr c,input_tecla		;d645   ; menor que el 0
	cp 03ah		;d647
	jr c,cifra		;d649   ; 0 a 9
	cp 041h		;d64b
	jr c,input_tecla		;d64d   ; entre el 9 y la A
	cp 047h		;d64f
	jr nc,input_tecla		;d651   ; mayor que la F
	rst 18h			;d653   ; la pinta
	sub 037h		;d654   ; A = 10
	jr input_guarda		;d656
letra_decimal:
	cp 026h		;d658   ; un & cambia a hexadecimal
	jr nz,letra_decimal_2		;d65a   ; no lo es
	rst 18h			;d65c
	jr input_hexa		;d65d
letra_decimal_2:
	cp 030h		;d65f
	jr c,input_tecla		;d661   ; no es cifra: otra tecla
	cp 03ah		;d663
	jr nc,input_tecla		;d665   ; tampoco
cifra:
	rst 18h			;d667   ; la pinta y la pasa a numero
	sub 030h		;d668   ; 0 a 9
	jr input_guarda		;d66a
input_numero:
	ld bc,0000ah		;d66c   ; base 10, cinco cifras
	ld a,005h		;d66f
	ld de,letra_decimal		;d671
	jr input		;d674
input_hexa:
	ld bc,00010h		;d676   ; base 16, cuatro cifras
	ld a,004h		;d679
	ld de,letra_hexa		;d67b
	jr input		;d67e
input_texto:
	ld bc,00000h		;d680   ; base 0: letras sin convertir
	ld a,(0d098h)		;d683   ; la fila, la linea o el canal
	ld de,input_pinta		;d686
input:
	ld (0411ch),de		;d689
	ld (0411eh),a		;d68d
	ld (0411fh),bc		;d690
	ld de,04146h		;d694
	ld b,000h		;d697
input_cursor:
	ld a,05fh		;d699   ; el cursor: lo pinta y vuelve atras
	rst 18h			;d69b
	ld a,008h		;d69c
	rst 18h			;d69e   ; y atras: el cursor se queda encima
	ld a,0ffh		;d69f
	ld (de),a			;d6a1   ; fin de lo tecleado
input_tecla:
	call espera_tecla_lib		;d6a2
	cp 02dh		;d6a5   ; el menos no cuenta como cifra, y vale en cualquier sitio
	jr nz,input_tecla_2		;d6a7
	dec b			;d6a9   ; no gasta sitio
	jr input_pinta		;d6aa
input_tecla_2:
	cp 00dh		;d6ac   ; RETURN acaba
	jr z,input_fin		;d6ae
	cp 07fh		;d6b0
	jr nc,input_fin		;d6b2   ; DEL y los simbolos tambien acaban
	cp 010h		;d6b4   ; borrar
	jr z,input_borra		;d6b6
	ld hl,(0411ch)		;d6b8   ; a la rutina que mira si la letra vale: 0xD643, 0xD658 o 0xD6BC
	jp (hl)			;d6bb
input_pinta:
	rst 18h			;d6bc   ; la pinta
input_guarda:
	ld (de),a			;d6bd   ; y la guarda
	inc de			;d6be
	ld a,0ffh		;d6bf
	ld (de),a			;d6c1
	inc b			;d6c2   ; una mas
	ld a,b			;d6c3
	ld hl,0411eh		;d6c4
	cp (hl)			;d6c7   ; con todas las cifras acaba solo, sin RETURN
	jr c,input_cursor		;d6c8   ; caben mas
input_fin:
	ld (04123h),a		;d6ca   ; con que tecla ha acabado
	ld a,020h		;d6cd   ; borra el cursor
	rst 18h			;d6cf
	ld a,(0411fh)		;d6d0   ; base 0: solo interesa el largo
	or a			;d6d3
	jr nz,input_convierte		;d6d4
	ld a,b			;d6d6   ; cuantas
	ld (0d098h),a		;d6d7   ; a la fila, la linea o el canal
	ret			;d6da
input_convierte:
	ld de,04146h		;d6db
	ld hl,00000h		;d6de
	xor a			;d6e1
	ld (04122h),a		;d6e2
input_convierte_una:
	ld a,(de)			;d6e5   ; cada cifra
	cp 02dh		;d6e6   ; hay un menos: el resultado cambiara de signo
	jr nz,input_convierte_cifra		;d6e8
	ld a,001h		;d6ea
	ld (04122h),a		;d6ec
	jr input_convierte_sig		;d6ef
input_convierte_cifra:
	cp 0ffh		;d6f1
	jr z,input_signo		;d6f3   ; fin de lo tecleado
	push af			;d6f5
	ld bc,(0411fh)		;d6f6   ; lo que hay por la base, mas la cifra, sin mirar si se pasa de 16 bits
	call multiplica		;d6fa   ; por la base
	pop af			;d6fd
	ld c,a			;d6fe
	ld b,000h		;d6ff
	add hl,bc			;d701   ; mas la cifra
input_convierte_sig:
	inc de			;d702
	jr input_convierte_una		;d703
input_signo:
	ld a,(04122h)		;d705
	or a			;d708
	ret z			;d709   ; no lo habia
cambia_signo:
	ld a,h			;d70a   ; complemento a dos
	cpl			;d70b
	ld h,a			;d70c
	ld a,l			;d70d
	cpl			;d70e
	ld l,a			;d70f
	inc hl			;d710   ; y uno mas
	ret			;d711
input_borra:
	ld a,b			;d712
	or a			;d713
	jr z,input_cursor		;d714   ; nada que borrar
	dec de			;d716
	dec b			;d717   ; una cifra menos
	ld a,020h		;d718
	rst 18h			;d71a   ; borra el cursor
	ld a,008h		;d71b
	rst 18h			;d71d   ; y dos atras
	ld a,010h		;d71e
input_borra_2:
	rst 18h			;d720
	jp input_cursor		;d721
multiplica:
	push de			;d724
	ld de,00000h		;d725
	ex de,hl			;d728
	ld a,010h		;d729   ; dieciseis bits
multiplica_bit:
	srl b		;d72b
	rr c		;d72d   ; el bit que toca del segundo
	jr nc,multiplica_dobla		;d72f
	add hl,de			;d731   ; suma
multiplica_dobla:
	sla e		;d732   ; el primero, por dos
	rl d		;d734
	dec a			;d736
	jr nz,multiplica_bit		;d737   ; los dieciseis
	pop de			;d739
	ret			;d73a
divide:
	push de			;d73b
	ld de,00000h		;d73c
	ex de,hl			;d73f
	ld a,010h		;d740
divide_bit:
	rl e		;d742   ; baja el bit siguiente
	rl d		;d744
	adc hl,hl		;d746
	sbc hl,bc		;d748   ; cabe?
	jr nc,divide_guarda		;d74a
	add hl,bc			;d74c   ; no: se repone
divide_guarda:
	ccf			;d74d
	dec a			;d74e
	jr nz,divide_bit		;d74f   ; los dieciseis
	rl e		;d751
	rl d		;d753
	ld (0411ah),hl		;d755   ; el resto, a 0x411A
	ex de,hl			;d758   ; HL, el cociente
	pop de			;d759
	ret			;d75a
multiplica_byte:
	ld l,a			;d75b
	ld b,008h		;d75c
	xor a			;d75e
multiplica_byte_bit:
	srl c		;d75f
	jr nc,multiplica_byte_dobla		;d761
	add a,l			;d763   ; suma
multiplica_byte_dobla:
	sla l		;d764
	djnz multiplica_byte_bit		;d766   ; ocho bits
	ret			;d768
divide_byte:
	ld l,a			;d769
	xor a			;d76a
	ld b,008h		;d76b
divide_byte_bit:
	rl l		;d76d
	adc a,a			;d76f
	sbc a,c			;d770   ; cabe?
	jr nc,divide_byte_guarda		;d771
	add a,c			;d773   ; no: se repone
divide_byte_guarda:
	ccf			;d774
	djnz divide_byte_bit		;d775   ; ocho bits
	rl l		;d777
	ld (0411ah),a		;d779   ; a el resto de la division
	ld a,l			;d77c
	ret			;d77d

; ----------------------------------------------------------------------
; Con la columna en E y la linea en A: HL = bufer de patrones + linea x ancho + columna; 0xD1BA = lo mismo en el de colores, con linea / 8
; ----------------------------------------------------------------------
direccion:
	ld d,000h		;d77e
	push de			;d780
	ld e,a			;d781
	push de			;d782
	ld hl,00000h		;d783
	ld ix,00000h		;d786
	ld a,(0d1b5h)		;d78a   ; ancho del bufer
	ld b,006h		;d78d
direccion_bit:
	rrca			;d78f
	jr nc,direccion_dobla		;d790   ; ese bit del ancho no esta
	add hl,de			;d792   ; suma
direccion_dobla:
	sla e		;d793
	rl d		;d795   ; columna, por dos
	djnz direccion_bit		;d797   ; seis bits: el ancho es menor de 64
	pop de			;d799
	srl e		;d79a   ; linea / 8
	srl e		;d79c
	srl e		;d79e
	ld a,(0d1b5h)		;d7a0
	ld b,006h		;d7a3
direccion_color_bit:
	rrca			;d7a5
	jr nc,direccion_color_dobla		;d7a6
	add ix,de		;d7a8   ; suma
direccion_color_dobla:
	sla e		;d7aa
	rl d		;d7ac
	djnz direccion_color_bit		;d7ae   ; seis bits
	pop bc			;d7b0
	ld de,(0d1b8h)		;d7b1   ; mas el principio del bufer de colores
	add ix,de		;d7b5
	add ix,bc		;d7b7   ; y la columna
	ld (0d1bah),ix		;d7b9
	ld de,(0d1b6h)		;d7bd   ; y el de patrones
	add hl,de			;d7c1
	add hl,bc			;d7c2   ; y la columna
	ret			;d7c3
pausa:
	or a			;d7c4   ; PAUSE 0 espera una tecla
	jr nz,pausa_veces		;d7c5
espera_tecla_lib:
	push hl			;d7c7
	push bc			;d7c8
	push de			;d7c9
espera_soltar:
	call espera_y_lee		;d7ca
	ld a,(04110h)		;d7cd   ; su letra
	cp 0ffh		;d7d0
	jr nz,espera_soltar		;d7d2   ; primero, que se suelte la que hubiera
espera_pulsar:
	call espera_y_lee		;d7d4
	ld a,(04110h)		;d7d7   ; su letra
	cp 0ffh		;d7da
	jr z,espera_pulsar		;d7dc   ; y luego, que se pulse otra
	pop de			;d7de
	pop bc			;d7df
	pop hl			;d7e0
	ret			;d7e1
pausa_veces:
	ld b,a			;d7e2
pausa_vuelta:
	ld hl,00362h		;d7e3   ; 866 vueltas
pausa_bucle:
	dec hl			;d7e6
	ld a,h			;d7e7
	or l			;d7e8
	jr nz,pausa_bucle		;d7e9   ; unos 27 milisegundos
	djnz pausa_vuelta		;d7eb   ; tantas veces como diga A
	ret			;d7ed
espera_y_lee:
	ld a,005h		;d7ee   ; una pausa corta, contra los rebotes
	call pausa_veces		;d7f0
	call lee_teclado		;d7f3
	jp que_tecla		;d7f6
imprime_byte:
	ld l,a			;d7f9
	ld h,000h		;d7fa

; ----------------------------------------------------------------------
; Los numeros son enteros con signo: del 32768 en adelante salen como negativos
; ----------------------------------------------------------------------
imprime_numero:
	xor a			;d7fc
	ld (04122h),a		;d7fd
	bit 7,h		;d800   ; negativo?
	jr z,imprime_modo		;d802   ; si no, a las cifras
	ld a,02dh		;d804   ; un menos
	ld (04122h),a		;d806
	call cambia_signo		;d809   ; y el numero, en positivo
imprime_modo:
	ld a,(0d1b1h)		;d80c   ; como se tratan los ceros de delante
	cp 001h		;d80f
	jr c,imprime_modo_0		;d811   ; modo 0
	jr z,imprime_modo_1		;d813   ; modo 1
	ld bc,cero_es_espacio		;d815
	xor a			;d818
	jr imprime_base		;d819
imprime_modo_0:
	call imprime_menos		;d81b
	ld bc,cero_se_salta		;d81e
	ld a,0c9h		;d821   ; un ret: el signo ya ha salido
	jr imprime_base		;d823
imprime_modo_1:
	ld bc,cero_se_imprime		;d825
	xor a			;d828
imprime_base:
	ld (0411ch),bc		;d829
	ld (0411eh),a		;d82d
	ld a,(0d1b2h)		;d830   ; en hexadecimal?
	or a			;d833
	jr z,imprime_decimal		;d834   ; no
	ld a,h			;d836
	call nibble_alto		;d837   ; cuatro cifras hexadecimales
	call imprime_cifra		;d83a
	ld a,h			;d83d
	call nibble_bajo		;d83e
	call imprime_cifra		;d841
	ld a,l			;d844
	call nibble_alto		;d845
	call imprime_cifra		;d848
	ld a,l			;d84b
	call nibble_bajo		;d84c
	jr imprime_unidades		;d84f
imprime_decimal:
	ld de,0d8f0h		;d851   ; restando 10000, 1000, 100 y 10
	call cifra_decimal		;d854
	ld de,0fc18h		;d857
	call cifra_decimal		;d85a
	ld de,0ff9ch		;d85d
	call cifra_decimal		;d860
	ld de,0fff6h		;d863
	call cifra_decimal		;d866
	ld a,l			;d869   ; las unidades
	add a,030h		;d86a
imprime_unidades:
	rst 18h			;d86c   ; la ultima cifra sale siempre
	ld a,(0411eh)		;d86d
	or a			;d870
	ret nz			;d871   ; el signo ya ha salido
imprime_menos:
	ld a,(04122h)		;d872
	or a			;d875
	ret z			;d876   ; no hay signo
	rst 18h			;d877
	ret			;d878
cifra_decimal:
	ld c,02fh		;d879   ; una antes del 0
cifra_decimal_resta:
	inc c			;d87b
	add hl,de			;d87c   ; resta
	jr c,cifra_decimal_resta		;d87d   ; cabe otra vez
	ex de,hl			;d87f
	ld a,d			;d880
	call cambia_signo		;d881
	cpl			;d884
	add hl,de			;d885   ; repone lo restado de mas
	ld d,a			;d886
	ld a,c			;d887   ; la cifra
imprime_cifra:
	push hl			;d888
	ld hl,(0411ch)		;d889
	jp (hl)			;d88c   ; a 0xD88D, 0xD89A o 0xD89D, segun lo que haya que hacer con los ceros
cero_se_salta:
	pop hl			;d88d
	cp 030h		;d88e
	ret z			;d890   ; un cero de delante: nada
primera_cifra:
	ld bc,cero_se_imprime		;d891   ; desde ahora se imprimen todas
	ld (0411ch),bc		;d894
	rst 18h			;d898
	ret			;d899
cero_se_imprime:
	pop hl			;d89a
	rst 18h			;d89b
	ret			;d89c
cero_es_espacio:
	pop hl			;d89d
	cp 030h		;d89e
	jr nz,primera_cifra		;d8a0   ; cifra distinta de cero
	ld a,020h		;d8a2
	rst 18h			;d8a4
	ret			;d8a5
nibble_alto:
	and 0f0h		;d8a6
	rra			;d8a8
	rra			;d8a9
	rra			;d8aa
	rra			;d8ab
nibble_a_letra:
	add a,030h		;d8ac
	cp 03ah		;d8ae
	ret c			;d8b0   ; 0 a 9
	add a,007h		;d8b1   ; A a F
	ret			;d8b3
nibble_bajo:
	and 00fh		;d8b4
	jr nibble_a_letra		;d8b6
imprime_texto:
	pop hl			;d8b8   ; el texto va detras del call
	ld a,(hl)			;d8b9
	inc hl			;d8ba
	push hl			;d8bb   ; la direccion de vuelta, detras del texto
	or a			;d8bc   ; el 0 lo acaba y se sigue por ahi
	ret z			;d8bd   ; se acabo el texto
	rst 18h			;d8be   ; letra a letra
	jr imprime_texto		;d8bf
color_de_letra_vram:
	ld a,l			;d8c1
	di			;d8c2
	out (099h),a		;d8c3
	ld a,h			;d8c5
	add a,020h		;d8c6   ; 0x2000 mas arriba, los colores
	out (099h),a		;d8c8   ; direccion
	ei			;d8ca
	ld de,0d1bch		;d8cb   ; el color de las letras
	ld b,008h		;d8ce
color_de_letra_linea:
	ld a,(de)			;d8d0
	out (098h),a		;d8d1   ; ocho veces
	nop			;d8d3
	djnz color_de_letra_linea		;d8d4
	ret			;d8d6
color_de_letra_bufer:
	ld hl,(0d1bah)		;d8d7
	ld a,(0d1bch)		;d8da   ; el color de las letras
	ld (hl),a			;d8dd
	ret			;d8de

; ----------------------------------------------------------------------
; ===== PINTAR UNA LETRA ===== Aqui llega el rst 0x18 por el gancho de la BIOS (0xFEE4)
; ----------------------------------------------------------------------
gancho_de_letra:
	push bc			;d8df
	push de			;d8e0
	push hl			;d8e1
	call pinta_letra		;d8e2   ; la pinta
	pop hl			;d8e5
	pop de			;d8e6
	pop bc			;d8e7
	pop af			;d8e8   ; tira las dos direcciones de la BIOS y no vuelve a ella
	pop af			;d8e9
	ret			;d8ea
pinta_letra:
	cp 020h		;d8eb   ; los codigos de control
	jr nc,pinta_letra_normal		;d8ed   ; no es de control
	cp 00dh		;d8ef
	jp z,linea_nueva		;d8f1   ; 13: linea nueva
	cp 008h		;d8f4
	jp z,atras		;d8f6   ; 8: atras
	cp 009h		;d8f9
	jp z,tabulador		;d8fb   ; 9: tabulador
	cp 010h		;d8fe
	jp z,borra_letra		;d900   ; 16: borra
pinta_letra_normal:
	ld l,a			;d903
	ld h,000h		;d904
	add hl,hl			;d906   ; ocho bytes por letra
	add hl,hl			;d907
	add hl,hl			;d908
	ld de,(0d1cch)		;d909   ; donde empieza la letra
	add hl,de			;d90d   ; HL, su dibujo
	ld a,(0d1b4h)		;d90e   ; a la pantalla o al bufer?
	or a			;d911
	jr nz,pinta_letra_bufer		;d912   ; al bufer
	ex de,hl			;d914
	ld a,(04103h)		;d915   ; columna x 8
	rlca			;d918
	rlca			;d919
	rlca			;d91a
	ld l,a			;d91b
	di			;d91c
	out (099h),a		;d91d
	ld a,(04102h)		;d91f   ; la fila es el byte alto
	or 040h		;d922   ; bit 6: escribir
	ld h,a			;d924
	out (099h),a		;d925
	ei			;d927
	ld b,008h		;d928
pinta_letra_vram:
	ld a,(de)			;d92a
	out (098h),a		;d92b   ; ocho lineas
	inc de			;d92d
	djnz pinta_letra_vram		;d92e
	call color_de_letra_vram		;d930   ; y su color
	jr avanza_cursor		;d933
pinta_letra_bufer:
	push hl			;d935
	ld a,(04103h)		;d936   ; columna del cursor
	ld e,a			;d939
	ld a,(04102h)		;d93a   ; fila del cursor
	rlca			;d93d
	rlca			;d93e
	rlca			;d93f
	call direccion		;d940   ; HL, su sitio en el bufer
	ld a,(0d1b5h)		;d943
	ld e,a			;d946
	ld d,000h		;d947
	pop ix		;d949
	ld b,008h		;d94b
pinta_letra_linea:
	ld a,(ix+000h)		;d94d   ; una linea
	nop			;d950
	ld (hl),a			;d951
	inc ix		;d952
	add hl,de			;d954   ; a la linea de abajo
	djnz pinta_letra_linea		;d955
	call color_de_letra_bufer		;d957   ; y su color
avanza_cursor:
	ld a,(04103h)		;d95a   ; columna del cursor
	inc a			;d95d
	ld hl,0d1b5h		;d95e   ; pasa de la ultima columna?
	cp (hl)			;d961
	jr c,pone_columna		;d962   ; no
linea_nueva:
	xor a			;d964
	ld (04103h),a		;d965   ; a columna del cursor
	ld a,(04102h)		;d968   ; fila del cursor
	inc a			;d96b
	cp 018h		;d96c
	jr c,pone_fila		;d96e   ; no ha llegado abajo
	xor a			;d970   ; vuelve arriba del todo
pone_fila:
	ld (04102h),a		;d971   ; a fila del cursor
	ret			;d974
pone_columna:
	ld (04103h),a		;d975   ; a columna del cursor
	ret			;d978
atras:
	ld a,(04103h)		;d979   ; columna del cursor
	or a			;d97c
	jr nz,atras_una		;d97d   ; dentro de la linea
	ld a,(0d1b5h)		;d97f
	dec a			;d982
	ld (04103h),a		;d983   ; a columna del cursor
	ld a,(04102h)		;d986   ; fila del cursor
	or a			;d989
	jr nz,sube_una		;d98a   ; hay linea encima
	ld a,017h		;d98c   ; la ultima
	jr pone_fila		;d98e
atras_una:
	dec a			;d990
	jr pone_columna		;d991
sube_una:
	dec a			;d993
	jr pone_fila		;d994
tabulador:
	ld a,(04103h)		;d996   ; columna del cursor
	or a			;d999
	ret z			;d99a
	ld b,a			;d99b
	ld a,(0d1b3h)		;d99c
	ld c,a			;d99f
tabulador_salta:
	cp b			;d9a0
	jr nc,pone_columna		;d9a1   ; el siguiente multiplo
	add a,c			;d9a3
	ld hl,0d1b5h		;d9a4
	cp (hl)			;d9a7
	jr c,tabulador_salta		;d9a8
	jr linea_nueva		;d9aa
borra_letra:
	call atras		;d9ac   ; atras
	ld a,020h		;d9af
	call pinta_letra		;d9b1   ; un espacio encima
	jr atras		;d9b4   ; y atras otra vez

; ----------------------------------------------------------------------
; DATOS resto_d9b6: Mensajes de error de MSX-DOS y restos: donde irian las
;   letras de codigo 0 a 31, que no se usan
;   0xd9b6..0xdac0  (266 bytes)
DATA_resto_d9b6:
	defb 0ffh,061h,064h,020h,046h,041h,054h,02ch,020h,064h,072h,069h,076h,065h,020h,041h	; d9b6  .ad FAT, drive A
	defb 00dh,00ah,024h,072h,065h,061h,064h,077h,072h,069h,074h,00dh,00ah,057h,072h,069h	; d9c6  ..$readwrit..Wri
	defb 074h,065h,020h,070h,072h,06fh,074h,065h,063h,074h,024h,00dh,00ah,04eh,06fh,074h	; d9d6  te protect$..Not
	defb 020h,072h,065h,061h,064h,079h,024h,00dh,00ah,055h,06eh,073h,075h,070h,070h,06fh	; d9e6   ready$..Unsuppo
	defb 072h,074h,065h,064h,020h,06dh,065h,064h,069h,061h,020h,074h,079h,070h,065h,024h	; d9f6  rted media type$
	defb 00dh,00ah,044h,069h,073h,06bh,024h,020h,065h,072h,072h,06fh,072h,020h,072h,065h	; da06  ..Disk$ error re
	defb 061h,064h,069h,06eh,067h,020h,064h,072h,069h,076h,065h,020h,041h,00dh,00ah,024h	; da16  ading drive A..$
	defb 041h,062h,06fh,072h,074h,02ch,020h,052h,065h,074h,072h,079h,02ch,020h,049h,067h	; da26  Abort, Retry, Ig
	defb 06eh,06fh,072h,065h,03fh,020h,024h,000h,02fh,0d6h,000h,041h,055h,054h,04fh,045h	; da36  nore? $./..AUTOE
	defb 058h,045h,043h,042h,041h,054h,000h,000h,001h,000h,00bh,000h,000h,000h,0deh,010h	; da46  XECBAT..........
	defb 06ah,06eh,040h,001h,003h,000h,003h,000h,000h,000h,000h,00ah,000h,000h,000h,000h	; da56  jn@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daa6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dab6  ..........

; ----------------------------------------------------------------------
; DATOS letras: Las letras del juego, ocho bytes cada una, del espacio (32) a
;   la Z (90)
;   0xdac0..0xdc98  (472 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dac0  ........
	defb 000h,018h,018h,018h,018h,000h,018h,000h	; dac8  ........
	defb 000h,024h,024h,000h,000h,000h,000h,000h	; dad0  .$$.....
	defb 000h,024h,07eh,024h,024h,07eh,024h,000h	; dad8  .$~$$~$.
	defb 000h,008h,03eh,038h,03eh,00eh,03eh,008h	; dae0  ..>8>.>.
	defb 000h,066h,06ch,018h,030h,066h,046h,000h	; dae8  .fl.0fF.
	defb 000h,018h,034h,018h,03ch,066h,03fh,000h	; daf0  ..4.<f?.
	defb 000h,008h,010h,000h,000h,000h,000h,000h	; daf8  ........
	defb 000h,00ch,018h,018h,018h,018h,00ch,000h	; db00  ........
	defb 000h,030h,018h,018h,018h,018h,030h,000h	; db08  .0....0.
	defb 000h,000h,014h,008h,03eh,008h,014h,000h	; db10  ....>...
	defb 000h,000h,008h,008h,03eh,008h,008h,000h	; db18  ....>...
	defb 000h,000h,000h,000h,000h,008h,008h,010h	; db20  ........
	defb 000h,000h,000h,000h,03eh,000h,000h,000h	; db28  ....>...
	defb 000h,000h,000h,000h,000h,018h,018h,000h	; db30  ........
	defb 000h,000h,006h,00ch,018h,030h,060h,000h	; db38  .....0`.
	defb 000h,03ch,066h,06eh,076h,066h,03ch,000h	; db40  .<fnvf<.
	defb 000h,018h,038h,018h,018h,018h,03ch,000h	; db48  ..8...<.
	defb 000h,03ch,046h,006h,03ch,060h,07eh,000h	; db50  .<F.<`~.
	defb 000h,03ch,066h,00ch,006h,066h,03ch,000h	; db58  .<f..f<.
	defb 000h,00ch,01ch,03ch,06ch,07eh,00ch,000h	; db60  ...<l~..
	defb 000h,07eh,060h,07ch,006h,066h,03ch,000h	; db68  .~`|.f<.
	defb 000h,03ch,060h,07ch,066h,066h,03ch,000h	; db70  .<`|ff<.
	defb 000h,07eh,006h,00ch,018h,030h,030h,000h	; db78  .~...00.
	defb 000h,03ch,066h,03ch,066h,066h,03ch,000h	; db80  .<f<ff<.
	defb 000h,03ch,066h,066h,03eh,006h,03ch,000h	; db88  .<ff>.<.
	defb 000h,000h,000h,010h,000h,000h,010h,000h	; db90  ........
	defb 000h,000h,010h,000h,000h,010h,010h,020h	; db98  ....... 
	defb 000h,000h,004h,008h,010h,008h,004h,000h	; dba0  ........
	defb 000h,000h,000h,03eh,000h,03eh,000h,000h	; dba8  ...>.>..
	defb 000h,000h,010h,008h,004h,008h,010h,000h	; dbb0  ........
	defb 000h,03ch,042h,004h,008h,000h,008h,000h	; dbb8  .<B.....
	defb 000h,03eh,063h,05dh,051h,05dh,063h,03eh	; dbc0  .>c]Q]c>
	defb 07ch,0e6h,0e6h,0feh,0e6h,0e6h,0e6h,000h	; dbc8  |.......
	defb 0fch,0e6h,0e6h,0fch,0e6h,0e6h,0fch,000h	; dbd0  ........
	defb 07ch,0e6h,0e0h,0e0h,0e0h,0e6h,07ch,000h	; dbd8  |.....|.
	defb 0fch,0e6h,0e6h,0e6h,0e6h,0e6h,0fch,000h	; dbe0  ........
	defb 0feh,0e0h,0e0h,0f8h,0e0h,0e0h,0feh,000h	; dbe8  ........
	defb 0feh,0e0h,0e0h,0f8h,0e0h,0e0h,0e0h,000h	; dbf0  ........
	defb 07ch,0e6h,0e0h,0e0h,0eeh,0e6h,07ch,000h	; dbf8  |.....|.
	defb 0e6h,0e6h,0e6h,0e6h,0feh,0e6h,0e6h,000h	; dc00  ........
	defb 0feh,038h,038h,038h,038h,038h,0feh,000h	; dc08  .88888..
	defb 0feh,01ch,01ch,01ch,01ch,0dch,078h,000h	; dc10  ......x.
	defb 0e6h,0e6h,0ech,0f8h,0fch,0eeh,0e6h,000h	; dc18  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh,000h	; dc20  ........
	defb 0c6h,0eeh,0feh,0feh,0d6h,0c6h,0c6h,000h	; dc28  ........
	defb 0e6h,0e6h,0f6h,0feh,0feh,0e6h,0e6h,000h	; dc30  ........
	defb 07ch,0e6h,0e6h,0e6h,0e6h,0e6h,07ch,000h	; dc38  |.....|.
	defb 0fch,0e6h,0e6h,0e6h,0fch,0e0h,0e0h,000h	; dc40  ........
	defb 07ch,0e6h,0e6h,0e6h,0e6h,0ech,076h,000h	; dc48  |.....v.
	defb 0fch,0e6h,0e6h,0e6h,0fch,0e6h,0e6h,000h	; dc50  ........
	defb 07ch,0e6h,0e0h,07ch,006h,0e6h,07ch,000h	; dc58  |..|..|.
	defb 0feh,038h,038h,038h,038h,038h,038h,000h	; dc60  .888888.
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,07ch,000h	; dc68  ......|.
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,07ch,038h,000h	; dc70  .....|8.
	defb 0c6h,0c6h,0d6h,0d6h,0feh,0eeh,0c6h,000h	; dc78  ........
	defb 0e6h,0e6h,07ch,038h,07ch,0e6h,0e6h,000h	; dc80  ..|8|...
	defb 0e6h,0e6h,0e6h,07ch,038h,038h,038h,000h	; dc88  ...|888.
	defb 0feh,00eh,01ch,038h,070h,0e0h,0feh,000h	; dc90  ...8p...

; ----------------------------------------------------------------------
; DATOS ceros_dc98: Ceros
;   0xdc98..0xdd19  (129 bytes)
DATA_ceros_dc98:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc98  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dca8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcb8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcc8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcd8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dce8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcf8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd08  ................
	defb 0c3h	; dd18

; ----------------------------------------------------------------------
; DATOS resto_dd19: Otro trozo del sistema del disco y, al final, el nombre
;   pantallagra: el fichero que habia en el disco al preparar la cinta
;   0xdd19..0xdea9  (400 bytes)
DATA_resto_dd19:
	defb 039h,0ddh,0c3h,08dh,0ddh,0c3h,016h,0deh,000h,001h,036h,084h,008h,0cfh,08bh,001h	; dd19  9.........6.....
	defb 010h,040h,000h,038h,04eh,031h,04eh,048h,04eh,04eh,04eh,080h,025h,080h,025h,000h	; dd29  .@.8N1NHNNN.%.%.
	defb 0edh,073h,023h,0ddh,0afh,032h,022h,0ddh,0cdh,08dh,0ddh,0cdh,084h,0ddh,0b1h,028h	; dd39  .s#..2"........(
	defb 021h,0c5h,0cdh,084h,0ddh,0c5h,0e1h,0c1h,03ah,022h,0ddh,0b7h,020h,008h,03eh,001h	; dd49  !.......:".. .>.
	defb 032h,022h,0ddh,022h,025h,0ddh,0cdh,016h,0deh,077h,023h,00bh,078h,0b1h,020h,0f6h	; dd59  2"."%....w#.x. .
	defb 018h,0d9h,0ddh,021h,012h,000h,0cdh,01ah,0deh,03ah,022h,0ddh,047h,03ah,021h,0ddh	; dd69  ...!.....:".G:!.
	defb 0a0h,028h,056h,0edh,07bh,023h,0ddh,02ah,025h,0ddh,0e9h,0cdh,016h,0deh,04fh,0cdh	; dd79  .(V.{#.*%.....O.
	defb 016h,0deh,047h,0c9h,021h,029h,0ddh,07ch,007h,007h,0e6h,003h,047h,0cdh,0e8h,0ddh	; dd89  ..G.!).|....G...
	defb 032h,027h,0ddh,047h,021h,028h,0ddh,016h,008h,01eh,000h,0e5h,0cdh,0cah,0ffh,0d1h	; dd99  2'.G!(..........
	defb 0afh,0edh,052h,020h,004h,03eh,001h,018h,018h,0cdh,0b9h,0ddh,0cdh,0d5h,0ddh,0c9h	; dda9  ..R .>..........
	defb 021h,02ch,0ddh,03ah,027h,0ddh,047h,0ddh,021h,003h,000h,0cdh,01ah,0deh,0d0h,03eh	; ddb9  !,.:'.G.!......>
	defb 002h,032h,023h,0dbh,0edh,07bh,023h,0ddh,0c9h,0afh,018h,0f5h,021h,075h,0f9h,00eh	; ddc9  .2#..{#.....!u..
	defb 0a0h,01eh,004h,0ddh,021h,006h,000h,0cdh,01ah,0deh,0d0h,03eh,003h,018h,0e2h,0cdh	; ddd9  ....!......>....
	defb 038h,001h,004h,0c5h,005h,028h,004h,00fh,00fh,018h,0f9h,0e6h,003h,05fh,016h,000h	; dde9  8....(......._..
	defb 021h,0c1h,0fch,019h,05fh,07eh,0e6h,080h,0b3h,05fh,023h,023h,023h,023h,07eh,0c1h	; ddf9  !..._~..._####~.
	defb 005h,028h,004h,00fh,00fh,018h,0f9h,007h,007h,0e6h,00ch,0b3h,0c9h,0ddh,021h,00ch	; de09  .(............!.
	defb 000h,0f5h,0d5h,03ah,028h,0ddh,0f5h,0fdh,0e1h,0edh,05bh,029h,0ddh,0ddh,019h,0d1h	; de19  ...:(.....[)....
	defb 0f1h,0cdh,01ch,000h,0fbh,0c9h,000h,000h,0e3h,0f5h,078h,0e6h,03fh,0b1h,0cdh,046h	; de29  ..........x.?..F
	defb 000h,0f1h,0e1h,0c9h,0e3h,0f5h,0d5h,07eh,0f5h,0fdh,0e1h,023h,05eh,023h,056h,023h	; de39  .......~...#^#V#
	defb 0d5h,0ddh,0e1h,0d1h,0f1h,0e3h,0d9h,008h,0fdh,0e5h,0f1h,0ddh,0e5h,0e1h,0cdh,0bch	; de49  ................
	defb 0deh,0fah,066h,0deh,0dbh,0a8h,0f5h,0a1h,0b0h,0d9h,0c3h,08ch,0f3h,0cdh,00bh,0dfh	; de59  ..f.............
	defb 0cah,026h,0dfh,0cdh,0e1h,0deh,0f5h,0fdh,0e1h,0e5h,0c5h,04fh,006h,000h,07dh,0a4h	; de69  .&.........O..}.
	defb 07ah,0feh,009h,0d2h,0c9h,06eh,0f7h,08fh,0a7h,06ah,0e5h,0c3h,0f4h,06eh,07ah,0feh	; de79  z....n...j...nz.
	defb 009h,0d2h,095h,06eh,0f7h,08fh,0e7h,069h,0c9h,000h,070h,061h,06eh,074h,061h,06ch	; de89  ...n...i..pantal
	defb 06ch,061h,067h,072h,061h,000h,000h,001h,000h,007h,000h,000h,000h,0fah,010h,055h	; de99  lagra..........U
