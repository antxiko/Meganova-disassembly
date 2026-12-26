; ==========================================================================
; MEGANOVA - MSX (Dinamic) - ju: el juego (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x088b8


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
pinta_pieza_lib:	equ 0x0d24c
vpoke:	equ 0x0d334
vpoke_sigue:	equ 0x0d341
arranca:	equ 0x0d358
nada_de_musica:	equ 0x0d4ac
cls:	equ 0x0d4ca
enciende_pantalla:	equ 0x0d4f0
apaga_pantalla:	equ 0x0d501
llena:	equ 0x0d53c
mira_tecla:	equ 0x0d5de
input_numero:	equ 0x0d66c
divide_byte:	equ 0x0d769
pausa:	equ 0x0d7c4
espera_tecla_lib:	equ 0x0d7c7
imprime_byte:	equ 0x0d7f9
imprime_numero:	equ 0x0d7fc
imprime_texto:	equ 0x0d8b8

; ======================================================================
; CODIGO 0x88b8..0x88c4  (12 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR EN LA VENTANA ===== Cuatro entradas. La ventana es un bufer de 104 lineas de 29 bytes en 0xDEA8: 28 se ven y
; la ultima es la columna que va entrando. Los dibujos se ponen encima guardando lo que tapan, y se quitan despues de volcarla.
; ----------------------------------------------------------------------
v_empieza_tapado:
	jp empieza_tapado		;88b8   ; vaciar la lista de lo tapado
v_pinta_dibujo:
	jp pinta_dibujo		;88bb   ; pintar un dibujo: HL, el dibujo; C, la linea + 0x4C; B, la columna en medios caracteres + 0x44
v_quita_dibujos:
	jp quita_dibujos		;88be   ; quitar todos los dibujos
v_vuelca_ventana:
	jp vuelca_ventana		;88c1   ; llevar la ventana a la pantalla

; ----------------------------------------------------------------------
; DATOS limites: La ventana: primera linea, ultima (103), primera columna y
;   ultima (27)
;   0x88c4..0x88c8  (4 bytes)
DATA_limites:
	defb 000h,067h,000h,01bh	; 88c4

; ----------------------------------------------------------------------
; DATOS pTapado: El final de la lista de tapado
;   0x88c8..0x88ca  (2 bytes)
DATA_pTapado:
	defb 000h,000h	; 88c8

; ======================================================================
; CODIGO 0x88ca..0x8a79  (431 bytes)
; ======================================================================


empieza_tapado:
	ld hl,0eac4h		;88ca   ; la lista crece hacia arriba desde aqui
	ld (hl),0ffh		;88cd   ; 0xFF: no hay nada tapado
	ld (088c8h),hl		;88cf   ; a el final de la lista de tapado
	ret			;88d2

; ----------------------------------------------------------------------
; Quita los dibujos del ultimo al primero, para que los que se pisan queden bien. Cada apunte, de atras adelante: lineas, bytes de
; cada una, columna y primera linea; y antes, los bytes tapados.
; ----------------------------------------------------------------------
quita_dibujos:
	ld hl,(088c8h)		;88d3   ; el final de la lista de tapado
quita_dibujo:
	ld a,(hl)			;88d6   ; la ultima linea de este dibujo
	ld e,a			;88d7
	inc a			;88d8   ; 0xFF: no quedan
	jr z,empieza_tapado		;88d9   ; y la lista, vacia
	dec hl			;88db
	ld a,(hl)			;88dc   ; su columna
	ld (08903h),a		;88dd   ; escribe dentro de 0x8902
	dec hl			;88e0
	ld c,(hl)			;88e1   ; lineas
	defb 0fdh,069h	;ld iyl,c		;88e2   ; IYL cuenta las lineas
	dec hl			;88e4
	ld a,(hl)			;88e5   ; bytes de cada una
	ld (08906h),a		;88e6   ; escribe dentro de 0x8905
	dec hl			;88e9
	push hl			;88ea
	ex de,hl			;88eb   ; HL, la linea
	ld de,08c96h		;88ec   ; la tabla de direcciones de cada linea
	ld h,000h		;88ef
	ld b,h			;88f1
	add hl,hl			;88f2   ; dos bytes por linea
	add hl,de			;88f3
	push hl			;88f4
	pop ix		;88f5   ; IX, la direccion de la ultima
	pop de			;88f7   ; DE, el final de lo guardado
quita_linea:
	ld l,(ix+000h)		;88f8   ; direccion de la linea
	ld h,(ix+001h)		;88fb
	dec ix		;88fe   ; y la de encima, para la proxima vuelta
	dec ix		;8900
	ld c,000h		;8902   ; la columna; la escribe 0x88DD
	add hl,bc			;8904
	ld c,000h		;8905   ; los bytes; los escribe 0x88E6
	ex de,hl			;8907
	lddr		;8908   ; se copia hacia atras
	ex de,hl			;890a
	defb 0fdh,02dh	;dec iyl		;890b   ; una linea menos
	jr nz,quita_linea		;890d
	ex de,hl			;890f
	jr quita_dibujo		;8910   ; el apunte anterior

; ----------------------------------------------------------------------
; Pinta un dibujo con su mascara. Se guardan [6][lineas][bytes], y en cada linea la mitad es dibujo y la otra mitad mascara. La
; columna va de medio en medio caracter: con columna impar, cada linea se corre cuatro puntos antes de ponerla.
; ----------------------------------------------------------------------
pinta_dibujo:
	inc hl			;8912   ; el primer byte del dibujo es siempre un 6 y no se mira
	ld (0d09ah),hl		;8913   ; a el dibujo o el sonido
	ld a,b			;8916   ; la X cuenta desde 0x44
	sub 044h		;8917
	ld b,a			;8919
	ld a,c			;891a   ; y la Y desde 0x4C
	sub 04ch		;891b
	ld c,a			;891d
	ld (0d098h),bc		;891e   ; Y en 0xD098 y X en 0xD099
	ld hl,(0d09ah)		;8922   ; el dibujo o el sonido
	ld c,(hl)			;8925   ; C, las lineas
	inc hl			;8926
	ld b,(hl)			;8927   ; B, los bytes de cada linea, con la mascara
	inc hl			;8928
	ld (089f0h),hl		;8929   ; donde empiezan los datos; lo escribe dentro de 0x89EF
	ld a,b			;892c
	ld (08a53h),a		;892d   ; los bytes que copia 0x8A52
	ld (089f7h),a		;8930   ; lo que salta 0x89F6 por cada linea que cae fuera
	srl a		;8933   ; la mitad: solo el dibujo
	ld (08a5dh),a		;8935   ; para 0x8A5C
	ld (08a66h),a		;8938   ; para 0x8A65
	ld de,(0d098h)		;893b   ; D, la X; E, la Y
	bit 0,d		;893f   ; cae a medio caracter?
	ld hl,linea_entera		;8941   ; no: la linea se copia tal cual
	jr z,pinta_recorta		;8944
	inc a			;8946   ; si: hace falta un byte mas
	ld hl,linea_corrida		;8947   ; y correrla cuatro puntos
pinta_recorta:
	ld (08a11h),hl		;894a   ; que rutina prepara cada linea, en el call de 0x8A10
	ld (08a2eh),a		;894d   ; a que distancia queda la mascara
	ld b,a			;8950
	add a,a			;8951   ; los dos, dibujo y mascara
	ld (08a72h),a		;8952   ; para el rrd de 0x8A73
	sra d		;8955   ; la X, en caracteres
	ex de,hl			;8957   ; L, la columna; H, la linea
	ld de,00000h		;8958   ; D, las lineas que faltan por arriba; E, los bytes por la izquierda
	ld ix,088c4h		;895b   ; los limites de la ventana
	ld a,l			;895f
	cp (ix+000h)		;8960   ; empieza a la izquierda de la ventana?
	jr nc,pinta_recorta_derecha		;8963   ; no
	dec a			;8965
	add a,c			;8966   ; hasta donde llega
	jr pinta_recorta_izquierda		;8967
pinta_recorta_derecha:
	cp (ix+001h)		;8969   ; empieza a la derecha de la ventana?
	jr z,pinta_recorta_final		;896c   ; cabe el principio
	jr c,pinta_recorta_final		;896e
	dec a			;8970
	add a,c			;8971
	ret nc			;8972   ; fuera del todo
pinta_recorta_izquierda:
	sub (ix+000h)		;8973   ; los bytes que se ven
	ret c			;8976   ; ninguno
	inc a			;8977
	ld e,a			;8978
	ld a,c			;8979
	sub e			;897a   ; los que se saltan
	ld c,e			;897b
	ld e,a			;897c
	ld a,(088c4h)		;897d   ; y se pinta desde el borde
	ld l,a			;8980
pinta_recorta_final:
	add a,c			;8981
	dec a			;8982
	jr nc,pinta_recorta_mira		;8983   ; se sale por la derecha?
	sub (ix+001h)		;8985   ; si
	jr pinta_recorta_ancho		;8988
pinta_recorta_mira:
	sub (ix+001h)		;898a   ; la ultima columna
	jr z,pinta_recorta_alto		;898d
	jr c,pinta_recorta_alto		;898f
pinta_recorta_ancho:
	sub c			;8991   ; los que si caben
	neg		;8992
	ld c,a			;8994
pinta_recorta_alto:
	ld a,h			;8995   ; y ahora, lo mismo de arriba abajo
	cp (ix+002h)		;8996   ; la primera linea
	jr nc,pinta_recorta_abajo		;8999   ; empieza dentro
	dec a			;899b
	add a,b			;899c
	jr pinta_recorta_arriba		;899d
pinta_recorta_abajo:
	cp (ix+003h)		;899f   ; la ultima linea
	jr z,pinta_recorta_lineas		;89a2
	jr c,pinta_recorta_lineas		;89a4
	dec a			;89a6
	add a,b			;89a7
	ret nc			;89a8   ; fuera del todo
pinta_recorta_arriba:
	sub (ix+002h)		;89a9   ; la primera linea
	ret c			;89ac   ; no llega a entrar
	inc a			;89ad
	ld d,a			;89ae   ; las lineas que se saltan
	ld a,b			;89af
	sub d			;89b0
	ld b,d			;89b1
	ld d,a			;89b2
	ld a,(ix+002h)		;89b3   ; y se pinta desde la primera
	ld h,a			;89b6
pinta_recorta_lineas:
	add a,b			;89b7
	dec a			;89b8
	sub (ix+003h)		;89b9   ; la ultima linea
	jr z,pinta_prepara		;89bc   ; cabe entero
	jr c,pinta_prepara		;89be
	sub b			;89c0
	neg		;89c1   ; las lineas que si caben
	ld b,a			;89c3

; ----------------------------------------------------------------------
; Con todo recortado, reparte los numeros por las instrucciones que van a pintar
; ----------------------------------------------------------------------
pinta_prepara:
	ld a,h			;89c4
	ld (08a1eh),a		;89c5   ; la columna, para 0x8A1D
	add a,b			;89c8
	dec a			;89c9
	ld (08a46h),a		;89ca   ; la ultima, para el apunte
	ld a,b			;89cd
	ld (08a26h),a		;89ce   ; los bytes de cada linea
	ld (08a3fh),a		;89d1   ; y para el apunte
	ld a,c			;89d4
	ld (08a0eh),a		;89d5   ; las lineas
	ld (08a3eh),a		;89d8   ; y para el apunte
	add a,l			;89db
	dec a			;89dc
	ld (08a45h),a		;89dd   ; la ultima linea, para el apunte
	ld a,l			;89e0
	ld (pinta_lineas+2),a		;89e1   ; la primera linea, en 0x89FC
	ld c,e			;89e4
	ld hl,08a79h		;89e5   ; la linea que se va a poner
	ld e,d			;89e8
	ld d,000h		;89e9
	add hl,de			;89eb   ; la mascara, saltando lo que no se ve
	ld (08a23h),hl		;89ec   ; escribe dentro de la instruccion de 0x8A21
	ld hl,00000h		;89ef   ; los datos del dibujo; lo escribe 0x8929
	ld a,c			;89f2
	and a			;89f3
	jr z,pinta_lineas		;89f4   ; no se salta ninguna linea
	ld e,000h		;89f6
pinta_salta_linea:
	add hl,de			;89f8   ; una linea del dibujo que no se ve
	dec a			;89f9
	jr nz,pinta_salta_linea		;89fa
pinta_lineas:
	ld ix,00000h		;89fc   ; la linea; la escribe 0x89E1
	ld bc,08c96h		;8a00   ; la tabla de direcciones
	add ix,ix		;8a03   ; dos bytes por linea
	add ix,bc		;8a05
	exx			;8a07   ; en los otros registros:
	ld hl,(088c8h)		;8a08   ; HL, donde se guarda lo tapado
	inc hl			;8a0b
	exx			;8a0c
	ld b,000h		;8a0d   ; las lineas; lo escribe 0x89D5
pinta_linea:
	push bc			;8a0f
	call linea_entera		;8a10   ; prepara la linea en 0x8A79: 0x8A4F o, corrida, 0x8A59
	ld l,(ix+000h)		;8a13   ; la direccion de la linea
	inc ix		;8a16
	ld h,(ix+000h)		;8a18
	inc ix		;8a1b   ; la siguiente
	ld bc,00000h		;8a1d   ; la columna; la escribe 0x89C5
	add hl,bc			;8a20
	ld iy,08a79h		;8a21   ; la linea preparada; lo escribe 0x89EC
	ld b,000h		;8a25   ; los bytes; lo escribe 0x89CE
pinta_byte:
	ld a,(hl)			;8a27   ; lo que hay
	exx			;8a28
	ld (hl),a			;8a29   ; se guarda
	inc hl			;8a2a
	exx			;8a2b
	and (iy+000h)		;8a2c   ; la mascara: donde tiene un 1 se ve el fondo
	or (iy+000h)		;8a2f   ; y encima el dibujo
	ld (hl),a			;8a32   ; a la ventana
	inc iy		;8a33
	inc hl			;8a35
	djnz pinta_byte		;8a36
	ex de,hl			;8a38   ; HL, la linea siguiente del dibujo
	pop bc			;8a39
	djnz pinta_linea		;8a3a   ; todas las lineas
	exx			;8a3c
	ld de,00000h		;8a3d   ; bytes y lineas; los escriben 0x89D1 y 0x89D8
	ld (hl),d			;8a40
	inc hl			;8a41
	ld (hl),e			;8a42
	inc hl			;8a43
	ld de,00000h		;8a44   ; la columna y la ultima linea; los escriben 0x89DD y 0x89CA
	ld (hl),d			;8a47
	inc hl			;8a48
	ld (hl),e			;8a49
	ld (088c8h),hl		;8a4a   ; el nuevo final de la lista
	exx			;8a4d   ; los registros de quien llama
pinta_fin:
	ret			;8a4e
linea_entera:
	ld de,08a79h		;8a4f   ; una linea del dibujo, tal cual
	ld bc,00000h		;8a52   ; los bytes; lo escribe 0x892D
	ldir		;8a55
	ex de,hl			;8a57   ; HL, la linea siguiente
	ret			;8a58
linea_corrida:
	ld de,08a79h		;8a59   ; una linea del dibujo, cuatro puntos a la derecha
	ld bc,00000h		;8a5c   ; la mitad que es dibujo; lo escribe 0x8935
	ldir		;8a5f
	ld a,00fh		;8a61   ; entre las dos mitades, medio byte de mascara puesta
	ld (de),a			;8a63
	inc de			;8a64
	ld c,000h		;8a65   ; la mitad que es mascara; lo escribe 0x8938
	ldir		;8a67
	ld a,0ffh		;8a69   ; y al final, otro
	ld (de),a			;8a6b
	ex de,hl			;8a6c
	ld hl,08a79h		;8a6d   ; la linea que se va a poner
	xor a			;8a70   ; entra un 0 por la izquierda
	ld b,000h		;8a71   ; los bytes; lo escribe 0x8952
linea_corrida_byte:
	rrd		;8a73   ; medio byte de cada uno pasa al siguiente
	inc hl			;8a75
	djnz linea_corrida_byte		;8a76
	ret			;8a78

; ----------------------------------------------------------------------
; DATOS linea: La linea que se va a poner, ya corrida: dibujo y mascara
;   0x8a79..0x8b4f  (214 bytes)
DATA_linea:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a79  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a89  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a99  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8aa9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ab9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ac9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ad9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ae9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8af9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b09  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b19  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b29  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b39  ................
	defb 000h,000h,000h,000h,000h,000h	; 8b49

; ======================================================================
; CODIGO 0x8b4f..0x8b53  (4 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las dos entradas de una rutina de ventanas que tambien lleva la pantalla de carga: leer la pantalla y volcar el bufer. El juego
; solo vuelca, y llama a 0x8B5F sin pasar por aqui.
; ----------------------------------------------------------------------
v_lee_ventana:
	jr $+8		;8b4f   ; leer la pantalla: nadie lo pide
v_vuelca_ventana_lib:
	jr $+14		;8b51   ; volcar el bufer: nadie entra por aqui

; ----------------------------------------------------------------------
; DATOS pPatrones: Por donde va en los patrones
;   0x8b53..0x8b55  (2 bytes)
DATA_pPatrones:
	defb 000h,000h	; 8b53

; ----------------------------------------------------------------------
; DATOS pColores: Por donde va en los colores
;   0x8b55..0x8b57  (2 bytes)
DATA_pColores:
	defb 000h,000h	; 8b55

; ======================================================================
; CODIGO 0x8b57..0x8c87  (304 bytes)
; ======================================================================


lee_ventana:
	ld hl,lee_patrones		;8b57   ; leer: las rutinas que usan IN
	ld de,lee_color		;8b5a   ; y la de los colores
	jr vuelca_ventana_lib_1		;8b5d   ; lo demas es igual
vuelca_ventana_lib:
	ld hl,escribe_patrones		;8b5f   ; las rutinas que usan OUT
	ld de,escribe_color		;8b62   ; y la de los colores
vuelca_ventana_lib_1:
	ld (08b91h),hl		;8b65   ; quedan escritas en los call de 0x8B90
	ld (08c24h),de		;8b68   ; y de 0x8C23
	ld hl,(0d1b6h)		;8b6c   ; el bufer de patrones
	ld (08b53h),hl		;8b6f   ; a por donde va en los patrones
	ld hl,(0d1b8h)		;8b72   ; el bufer de colores
	ld (08b55h),hl		;8b75   ; a por donde va en los colores
	call esquina		;8b78   ; HL, la direccion de la pantalla
	ld (08b9ah),a		;8b7b   ; ocho lineas de bufer por fila
	ld a,e			;8b7e   ; DE, los bytes de una linea
	inc e			;8b7f
	ld (08bb7h),a		;8b80   ; los caracteres de una fila
	ld (08befh),a		;8b83   ; escribe dentro de la instruccion de 0x8BEE
	ld (08c22h),a		;8b86   ; escribe dentro de la instruccion de 0x8C21
	ld a,(0d0a0h)		;8b89   ; las filas
ventana_fila:
	push af			;8b8c
	push hl			;8b8d
	ld a,l			;8b8e
	di			;8b8f   ; que no entre la interrupcion a medias
	call lee_patrones		;8b90   ; los patrones: 0x8BA7 o 0x8BDD
	call ventana_colores		;8b93   ; los colores, si no estuviera el ret
	ld hl,(08b53h)		;8b96   ; por donde va en los patrones
	ld bc,00000h		;8b99   ; las ocho lineas de una fila; lo escribe 0x8B7B
	add hl,bc			;8b9c
	ld (08b53h),hl		;8b9d   ; a por donde va en los patrones
	pop hl			;8ba0
	inc h			;8ba1   ; la fila siguiente: 256 bytes mas alla
	pop af			;8ba2
	dec a			;8ba3
	jr nz,ventana_fila		;8ba4   ; todas
	ret			;8ba6
lee_patrones:
	out (099h),a		;8ba7   ; direccion de lectura; no se usa
	ld a,h			;8ba9
	out (099h),a		;8baa
	ei			;8bac
	or 020h		;8bad   ; 0x2000 mas arriba, los colores
	ld h,a			;8baf
	ld (ventana_colores_quitada),hl		;8bb0   ; para 0x8C16
	ld hl,(08b53h)		;8bb3   ; por donde va en los patrones
	ld b,01eh		;8bb6   ; los caracteres; lo escribe 0x8B80
lee_caracter:
	push hl			;8bb8
	in a,(098h)		;8bb9   ; sus ocho lineas, una de cada linea del bufer
	ld (hl),a			;8bbb
	add hl,de			;8bbc
	in a,(098h)		;8bbd
	ld (hl),a			;8bbf
	add hl,de			;8bc0
	in a,(098h)		;8bc1
	ld (hl),a			;8bc3
	add hl,de			;8bc4
	in a,(098h)		;8bc5
	ld (hl),a			;8bc7
	add hl,de			;8bc8
	in a,(098h)		;8bc9
	ld (hl),a			;8bcb
	add hl,de			;8bcc
	in a,(098h)		;8bcd
	ld (hl),a			;8bcf
	add hl,de			;8bd0
	in a,(098h)		;8bd1
	ld (hl),a			;8bd3
	add hl,de			;8bd4
	in a,(098h)		;8bd5
	ld (hl),a			;8bd7
	pop hl			;8bd8
	inc hl			;8bd9   ; el caracter siguiente
	djnz lee_caracter		;8bda
	ret			;8bdc
escribe_patrones:
	out (099h),a		;8bdd   ; direccion
	ld a,h			;8bdf
	or 040h		;8be0   ; bit 6: escribir
	out (099h),a		;8be2
	ei			;8be4
	or 020h		;8be5   ; 0x2000 mas arriba, los colores
	ld h,a			;8be7
	ld (ventana_colores_quitada),hl		;8be8   ; para 0x8C16
	ld hl,(08b53h)		;8beb   ; por donde va en los patrones
	ld b,01eh		;8bee   ; los caracteres; lo escribe 0x8B83
escribe_caracter:
	push hl			;8bf0
	ld a,(hl)			;8bf1   ; sus ocho lineas, sin bucle: es lo que mas se repite
	out (098h),a		;8bf2
	add hl,de			;8bf4
	ld a,(hl)			;8bf5
	out (098h),a		;8bf6
	add hl,de			;8bf8
	ld a,(hl)			;8bf9
	out (098h),a		;8bfa
	add hl,de			;8bfc
	ld a,(hl)			;8bfd
	out (098h),a		;8bfe
	add hl,de			;8c00
	ld a,(hl)			;8c01
	out (098h),a		;8c02
	add hl,de			;8c04
	ld a,(hl)			;8c05
	out (098h),a		;8c06
	add hl,de			;8c08
	ld a,(hl)			;8c09
	out (098h),a		;8c0a
	add hl,de			;8c0c
	ld a,(hl)			;8c0d
	out (098h),a		;8c0e
	pop hl			;8c10
	inc hl			;8c11   ; el caracter siguiente
	djnz escribe_caracter		;8c12   ; todos los de la fila
	ret			;8c14
ventana_colores:
	ret			;8c15   ; un ret puesto encima: la ventana no cambia de color, y se ahorra ese trabajo
ventana_colores_quitada:
	ld a,l			;8c16   ; lo que habia: la direccion de los colores
	di			;8c17
	out (099h),a		;8c18
	ld a,h			;8c1a
	out (099h),a		;8c1b
	ei			;8c1d
	ld hl,(08b55h)		;8c1e   ; por donde va en los colores
	ld c,01eh		;8c21   ; los caracteres
	call lee_color		;8c23   ; 0x8C3F lee y 0x8C4B escribe
	ld (08b55h),hl		;8c26   ; a por donde va en los colores
	ret			;8c29
esquina:
	ld a,(0d098h)		;8c2a   ; la fila es el byte alto
	ld h,a			;8c2d
	ld a,(0d099h)		;8c2e   ; la columna
	rlca			;8c31   ; la columna, por ocho
	rlca			;8c32
	rlca			;8c33
	ld l,a			;8c34
	ld de,(0d0a2h)		;8c35   ; el ancho
	ld a,e			;8c39   ; los caracteres de una fila
	inc a			;8c3a
	rlca			;8c3b   ; por ocho
	rlca			;8c3c
	rlca			;8c3d
	ret			;8c3e
lee_color:
	ld b,008h		;8c3f   ; ocho lecturas del mismo caracter
lee_color_byte:
	in a,(098h)		;8c41
	djnz lee_color_byte		;8c43
	ld (hl),a			;8c45   ; y se queda con la ultima
	inc hl			;8c46
	dec c			;8c47
	jr nz,lee_color		;8c48
	ret			;8c4a
escribe_color:
	ld a,(hl)			;8c4b
	inc hl			;8c4c
	ld b,008h		;8c4d   ; el mismo color en las ocho lineas
escribe_color_byte:
	out (098h),a		;8c4f
	djnz escribe_color_byte		;8c51
	dec c			;8c53
	jr nz,escribe_color		;8c54
	ret			;8c56

; ----------------------------------------------------------------------
; La ventana del juego: fila 2, columna 2, 13 filas de 28 caracteres
; ----------------------------------------------------------------------
vuelca_ventana:
	ld a,002h		;8c57   ; fila y columna 2
	ld ix,0d098h		;8c59   ; la fila, la linea o el canal
	ld (ix+000h),a		;8c5d
	ld (ix+001h),a		;8c60
	ld a,00dh		;8c63   ; 13 filas
	ld (ix+008h),a		;8c65   ; 0xD0A0
	ld a,000h		;8c68
	ld (ix+009h),a		;8c6a   ; 0xD0A1
	ld a,01ch		;8c6d   ; 28 caracteres
	ld (ix+00ah),a		;8c6f   ; 0xD0A2
	ld a,000h		;8c72
	ld (ix+00bh),a		;8c74   ; 0xD0A3
	ld hl,0dea8h		;8c77   ; la ventana, 104 lineas de 29 bytes
	ld (0d1b6h),hl		;8c7a   ; a el bufer de patrones
	ld hl,05a3ch		;8c7d   ; los colores irian aqui, dentro de los datos de la fase; no se usan
	ld (0d1b8h),hl		;8c80   ; a el bufer de colores
	call vuelca_ventana_lib		;8c83
	ret			;8c86

; ----------------------------------------------------------------------
; DATOS ceros_8c87: Ceros
;   0x8c87..0x8c96  (15 bytes)
DATA_ceros_8c87:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c87  ...............

; ----------------------------------------------------------------------
; DATOS lineasVentana: La direccion de cada linea de la ventana: 0xDEA8 y 29
;   mas cada vez, 104 lineas
;   0x8c96..0x8d66  (208 bytes)
DATA_lineasVentana:
	defw 0dea8h,0dec5h,0dee2h,0deffh,0df1ch,0df39h,0df56h,0df73h	; 8c96
	defw 0df90h,0dfadh,0dfcah,0dfe7h,0e004h,0e021h,0e03eh,0e05bh	; 8ca6
	defw 0e078h,0e095h,0e0b2h,0e0cfh,0e0ech,0e109h,0e126h,0e143h	; 8cb6
	defw 0e160h,0e17dh,0e19ah,0e1b7h,0e1d4h,0e1f1h,0e20eh,0e22bh	; 8cc6
	defw 0e248h,0e265h,0e282h,0e29fh,0e2bch,0e2d9h,0e2f6h,0e313h	; 8cd6
	defw 0e330h,0e34dh,0e36ah,0e387h,0e3a4h,0e3c1h,0e3deh,0e3fbh	; 8ce6
	defw 0e418h,0e435h,0e452h,0e46fh,0e48ch,0e4a9h,0e4c6h,0e4e3h	; 8cf6
	defw 0e500h,0e51dh,0e53ah,0e557h,0e574h,0e591h,0e5aeh,0e5cbh	; 8d06
	defw 0e5e8h,0e605h,0e622h,0e63fh,0e65ch,0e679h,0e696h,0e6b3h	; 8d16
	defw 0e6d0h,0e6edh,0e70ah,0e727h,0e744h,0e761h,0e77eh,0e79bh	; 8d26
	defw 0e7b8h,0e7d5h,0e7f2h,0e80fh,0e82ch,0e849h,0e866h,0e883h	; 8d36
	defw 0e8a0h,0e8bdh,0e8dah,0e8f7h,0e914h,0e931h,0e94eh,0e96bh	; 8d46
	defw 0e988h,0e9a5h,0e9c2h,0e9dfh,0e9fch,0ea19h,0ea36h,0ea53h	; 8d56

; ----------------------------------------------------------------------
; DATOS ceros_8d66: Ceros
;   0x8d66..0x9088  (802 bytes)
DATA_ceros_8d66:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8da6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8db6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8dc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8dd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8de6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8df6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ea6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ec6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ed6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ee6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ef6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fa6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fe6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ff6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9006  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9016  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9026  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9036  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9046  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9056  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9066  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9076  ................
	defb 000h,000h	; 9086

; ----------------------------------------------------------------------
; DATOS coche: El coche del final, 72 x 24
;   0x9088..0x923b  (435 bytes)

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS DEL JUEGO ===== Los que valen para todas las fases: [6][lineas][bytes] y, por linea, dibujo y mascara
; ----------------------------------------------------------------------
DATA_coche:
	defb 006h,018h,012h	; 9088
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 908b  ..................
	defb 000h,000h,000h,000h,000h,000h,001h,080h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,07fh,0ffh	; 909d  ..................
	defb 000h,000h,000h,000h,004h,000h,003h,0e0h,000h,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0fch,01fh,0ffh	; 90af  ..................
	defb 000h,000h,000h,000h,01ah,000h,063h,0f0h,000h,0ffh,0ffh,0ffh,0ffh,0e1h,0ffh,09ch,00fh,0ffh	; 90c1  ......c...........
	defb 000h,000h,000h,000h,0f6h,000h,0f6h,0ach,000h,0ffh,0ffh,0ffh,0ffh,001h,0ffh,000h,003h,0ffh	; 90d3  ..................
	defb 000h,000h,000h,007h,0cch,000h,085h,04fh,000h,0ffh,0ffh,0ffh,0f8h,003h,0ffh,000h,000h,0ffh	; 90e5  .......O..........
	defb 000h,000h,000h,01fh,030h,000h,078h,01bh,0c0h,0ffh,0ffh,0ffh,0e0h,00fh,0ffh,000h,000h,03fh	; 90f7  ....0.x..........?
	defb 000h,000h,01fh,0b0h,0c0h,001h,067h,0e1h,07ch,0ffh,0ffh,0e0h,000h,03fh,0feh,000h,000h,003h	; 9109  ......g.|....?....
	defb 000h,007h,0f0h,00fh,000h,03fh,05eh,0deh,003h,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h	; 911b  .....?^...........
	defb 000h,07ch,00fh,0f0h,0f7h,0c3h,0b8h,037h,0b8h,0ffh,080h,000h,000h,000h,000h,000h,000h,000h	; 912d  .|.....7..........
	defb 003h,0c1h,0f3h,0fch,0f7h,0fbh,067h,0cdh,0ebh,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; 913f  ......g...........
	defb 00fh,037h,00ch,0fch,007h,0feh,0d8h,073h,050h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; 9151  .7.....sP.........
	defb 03ch,0ech,002h,07bh,0ffh,0fdh,0a0h,019h,0abh,0c0h,001h,0f0h,000h,000h,000h,00fh,0c0h,000h	; 9163  <..{..............
	defb 003h,0d8h,0d1h,03bh,0fch,03dh,046h,08ch,0d3h,000h,003h,00ch,000h,000h,000h,018h,060h,000h	; 9175  ...;.=F.........`.
	defb 0f3h,0d3h,0ach,0b7h,000h,07ah,09dh,060h,000h,008h,004h,002h,000h,000h,000h,020h,010h,000h	; 9187  .....z.`....... ..
	defb 0e9h,0a7h,0fah,097h,0ffh,0aah,0bfh,0d7h,0feh,000h,048h,000h,000h,000h,000h,040h,028h,000h	; 9199  ..........H....@(.
	defb 01ch,007h,00eh,050h,000h,001h,038h,073h,0d4h,0e0h,018h,000h,000h,000h,000h,040h,00ch,000h	; 91ab  ...P..8s.......@..
	defb 073h,0eeh,0b5h,04fh,0ffh,0e9h,076h,0aah,0a0h,080h,010h,000h,000h,000h,000h,080h,004h,000h	; 91bd  s..O..v...........
	defb 00fh,04eh,062h,03fh,080h,076h,073h,010h,00dh,0e0h,010h,000h,000h,000h,000h,080h,004h,000h	; 91cf  .Nb?.vs...........
	defb 00ah,0aeh,0d5h,06ah,0fch,02bh,075h,0a9h,0adh,080h,010h,000h,080h,000h,000h,080h,006h,000h	; 91e1  ...j.+u...........
	defb 035h,047h,00eh,055h,057h,0d5h,038h,073h,0c0h,0c0h,018h,001h,080h,000h,000h,0c0h,00ch,000h	; 91f3  5G.UW.8s..........
	defb 000h,007h,0fah,000h,000h,000h,03fh,0d0h,000h,0ffh,0f8h,005h,080h,000h,000h,0c0h,00fh,0ffh	; 9205  ......?...........
	defb 000h,003h,0ech,000h,000h,000h,01fh,060h,000h,0ffh,0fch,003h,0ffh,0ffh,0ffh,0e0h,01fh,0ffh	; 9217  .......`..........
	defb 000h,000h,0f0h,000h,000h,000h,007h,080h,000h,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,0f8h,07fh,0ffh	; 9229  ..................

; ----------------------------------------------------------------------
; DATOS ceros_923b: Ceros
;   0x923b..0x924a  (15 bytes)
DATA_ceros_923b:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 923b  ...............

; ----------------------------------------------------------------------
; DATOS piloto: Quien baja por la barandilla y se sube al coche en el final,
;   16 x 24
;   0x924a..0x92ad  (99 bytes)
DATA_piloto:
	defb 006h,018h,004h	; 924a
	defb 000h,072h,0ffh,08dh	; 924d
	defb 000h,00ch,0ffh,0f3h	; 9251
	defb 000h,070h,0ffh,08fh	; 9255
	defb 000h,070h,0ffh,08fh	; 9259
	defb 000h,060h,0ffh,09fh	; 925d
	defb 000h,00ch,0ffh,0f3h	; 9261
	defb 000h,03eh,0ffh,0c1h	; 9265
	defb 000h,03eh,0ffh,0c1h	; 9269
	defb 000h,0d4h,0ffh,02bh	; 926d
	defb 000h,0d3h,0ffh,02ch	; 9271
	defb 000h,00fh,0ffh,0f0h	; 9275
	defb 000h,03ch,0ffh,0c3h	; 9279
	defb 000h,031h,0ffh,0ceh	; 927d
	defb 000h,033h,0ffh,0cch	; 9281
	defb 000h,00dh,0ffh,0f2h	; 9285
	defb 000h,03eh,0ffh,0c1h	; 9289
	defb 000h,05eh,0ffh,0a1h	; 928d
	defb 000h,0ech,0ffh,013h	; 9291
	defb 001h,0f8h,0feh,007h	; 9295
	defb 003h,0e0h,0fch,01fh	; 9299
	defb 005h,080h,0fah,07fh	; 929d
	defb 03eh,000h,0c1h,0ffh	; 92a1
	defb 03ch,000h,0c3h,0ffh	; 92a5
	defb 008h,000h,0f7h,0ffh	; 92a9

; ----------------------------------------------------------------------
; DATOS resto_92ad: Un byte suelto
;   0x92ad..0x92ae  (1 bytes)
DATA_resto_92ad:
	defb 085h	; 92ad

; ----------------------------------------------------------------------
; DATOS cartel: El cartel con una flecha que cruza la segunda fase, 24 x 24
;   0x92ae..0x9341  (147 bytes)
DATA_cartel:
	defb 006h,018h,006h	; 92ae
	defb 0aah,0aah,0aah,000h,000h,000h	; 92b1
	defb 055h,055h,055h,000h,000h,000h	; 92b7
	defb 03fh,0ffh,0feh,000h,000h,000h	; 92bd
	defb 03fh,0ffh,0fdh,000h,000h,000h	; 92c3
	defb 035h,055h,05eh,000h,000h,000h	; 92c9
	defb 032h,0aah,0adh,000h,000h,000h	; 92cf
	defb 033h,0ffh,0deh,000h,000h,000h	; 92d5
	defb 033h,0ffh,0edh,000h,000h,000h	; 92db
	defb 033h,0ffh,0ffh,000h,000h,000h	; 92e1
	defb 033h,0cfh,0ffh,000h,000h,000h	; 92e7
	defb 033h,0c3h,0ffh,000h,000h,000h	; 92ed
	defb 033h,000h,0ffh,000h,000h,000h	; 92f3
	defb 033h,000h,0ffh,000h,000h,000h	; 92f9
	defb 033h,0c3h,0ffh,000h,000h,000h	; 92ff
	defb 033h,0cfh,0ffh,000h,000h,000h	; 9305
	defb 033h,0ffh,0ffh,000h,000h,000h	; 930b
	defb 033h,0ffh,0eeh,000h,000h,000h	; 9311
	defb 033h,0ffh,0ddh,000h,000h,000h	; 9317
	defb 030h,000h,02eh,000h,000h,000h	; 931d
	defb 030h,000h,01dh,000h,000h,000h	; 9323
	defb 03fh,0ffh,0feh,000h,000h,000h	; 9329
	defb 03fh,0ffh,0fdh,000h,000h,000h	; 932f
	defb 000h,000h,002h,000h,000h,000h	; 9335
	defb 000h,000h,001h,000h,000h,000h	; 933b

; ----------------------------------------------------------------------
; DATOS ceros_9341: Ceros
;   0x9341..0x9346  (5 bytes)
DATA_ceros_9341:
	defb 000h,000h,000h,053h,094h	; 9341

; ----------------------------------------------------------------------
; DATOS recorridoCoche: El recorrido del coche en el final: 61 parejas X, Y
;   0x9346..0x93c0  (122 bytes)
DATA_recorridoCoche:
	defb 053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h	; 9346  S.S.S.S.S.S.S.S.
	defb 053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h	; 9356  S.S.S.S.S.S.S.S.
	defb 053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,053h,094h	; 9366  S.S.S.S.S.S.S.S.
	defb 053h,094h,053h,094h,053h,094h,053h,094h,053h,094h,052h,094h,051h,094h,050h,094h	; 9376  S.S.S.S.S.R.Q.P.
	defb 04fh,094h,04eh,094h,04dh,094h,04ch,094h,04bh,094h,04ah,094h,049h,094h,048h,094h	; 9386  O.N.M.L.K.J.I.H.
	defb 047h,094h,046h,094h,045h,094h,044h,094h,043h,094h,042h,094h,041h,094h,040h,094h	; 9396  G.F.E.D.C.B.A.@.
	defb 03fh,094h,03eh,094h,03dh,094h,03ch,094h,03bh,094h,03ah,094h,039h,094h,038h,094h	; 93a6  ?.>.=.<.;.:.9.8.
	defb 037h,094h,036h,094h,035h,094h,034h,094h,033h,094h	; 93b6  7.6.5.4.3.

; ----------------------------------------------------------------------
; DATOS recorridoPiloto: El recorrido de quien se sube al coche: 61 parejas X,
;   Y
;   0x93c0..0x943a  (122 bytes)
DATA_recorridoPiloto:
	defb 072h,06bh,071h,06ch,070h,06eh,06fh,070h,06eh,072h,06dh,074h,06ch,076h,06bh,078h	; 93c0  rkqlpnopnrmtlvkx
	defb 06ah,07ah,069h,07ch,068h,07eh,067h,080h,066h,080h,065h,07fh,064h,07eh,063h,07ch	; 93d0  jzi|h~g.f.e.d~c|
	defb 062h,07ah,061h,079h,060h,079h,05fh,07ah,05eh,07bh,05dh,07ch,05ch,07eh,05bh,081h	; 93e0  bzay`y_z^{]|\~[.
	defb 05bh,084h,05bh,088h,05bh,08ch,05bh,090h,05bh,094h,05ah,094h,059h,094h,058h,094h	; 93f0  [.[.[.[.[.Z.Y.X.
	defb 057h,094h,056h,094h,055h,094h,054h,094h,053h,094h,052h,094h,051h,094h,050h,094h	; 9400  W.V.U.T.S.R.Q.P.
	defb 04fh,094h,04eh,094h,04dh,094h,04ch,094h,04bh,094h,04ah,094h,049h,094h,048h,094h	; 9410  O.N.M.L.K.J.I.H.
	defb 047h,094h,046h,094h,045h,094h,044h,094h,043h,094h,042h,094h,041h,094h,040h,094h	; 9420  G.F.E.D.C.B.A.@.
	defb 03fh,094h,03eh,094h,03dh,094h,03ch,094h,03bh,094h	; 9430  ?.>.=.<.;.

; ----------------------------------------------------------------------
; DATOS ceros_943a: Ceros
;   0x943a..0x9470  (54 bytes)
DATA_ceros_943a:
	defb 03ah,094h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 943a  :.:.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 944a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 945a  ................
	defb 000h,000h,000h,000h,000h,000h	; 946a

; ----------------------------------------------------------------------
; DATOS capsula0: La capsula de los premios, primer dibujo: de canto
;   0x9470..0x9503  (147 bytes)
DATA_capsula0:
	defb 006h,018h,006h	; 9470
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9473
	defb 000h,000h,000h,0ffh,0c7h,0ffh	; 9479
	defb 000h,028h,000h,0ffh,083h,0ffh	; 947f
	defb 000h,04ch,000h,0ffh,001h,0ffh	; 9485
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 948b
	defb 000h,05ch,000h,0ffh,001h,0ffh	; 9491
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 9497
	defb 000h,05ch,000h,0ffh,001h,0ffh	; 949d
	defb 000h,03ch,000h,0ffh,001h,0ffh	; 94a3
	defb 000h,044h,000h,0ffh,001h,0ffh	; 94a9
	defb 000h,038h,000h,0ffh,001h,0ffh	; 94af
	defb 000h,07ch,000h,0ffh,001h,0ffh	; 94b5
	defb 000h,07ch,000h,0ffh,001h,0ffh	; 94bb
	defb 000h,038h,000h,0ffh,001h,0ffh	; 94c1
	defb 000h,044h,000h,0ffh,001h,0ffh	; 94c7
	defb 000h,03ch,000h,0ffh,001h,0ffh	; 94cd
	defb 000h,05ch,000h,0ffh,001h,0ffh	; 94d3
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 94d9
	defb 000h,05ch,000h,0ffh,001h,0ffh	; 94df
	defb 000h,01ch,000h,0ffh,001h,0ffh	; 94e5
	defb 000h,04ch,000h,0ffh,001h,0ffh	; 94eb
	defb 000h,028h,000h,0ffh,083h,0ffh	; 94f1
	defb 000h,000h,000h,0ffh,0c7h,0ffh	; 94f7
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 94fd

; ----------------------------------------------------------------------
; DATOS capsula1: La capsula, segundo dibujo: girando
;   0x9503..0x9596  (147 bytes)
DATA_capsula1:
	defb 006h,018h,006h	; 9503
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9506
	defb 000h,000h,000h,0ffh,083h,0ffh	; 950c
	defb 000h,038h,000h,0feh,000h,0ffh	; 9512
	defb 000h,0deh,000h,0fch,000h,07fh	; 9518
	defb 001h,07fh,000h,0f8h,000h,03fh	; 951e
	defb 002h,0f3h,080h,0f0h,000h,01fh	; 9524
	defb 004h,0fdh,0c0h,0f0h,000h,01fh	; 952a
	defb 005h,0c4h,0c0h,0e0h,000h,00fh	; 9530
	defb 00dh,082h,0e0h,0e0h,000h,00fh	; 9536
	defb 009h,0bbh,020h,0e0h,000h,00fh	; 953c
	defb 006h,07ch,0c0h,0e0h,000h,00fh	; 9542
	defb 00fh,07dh,0e0h,0e0h,000h,00fh	; 9548
	defb 00fh,07dh,0e0h,0e0h,000h,00fh	; 954e
	defb 006h,07ch,0c0h,0e0h,000h,00fh	; 9554
	defb 009h,0bbh,020h,0e0h,000h,00fh	; 955a
	defb 00dh,083h,0e0h,0e0h,000h,00fh	; 9560
	defb 005h,0c7h,0c0h,0e0h,000h,00fh	; 9566
	defb 004h,0ffh,0c0h,0f0h,000h,01fh	; 956c
	defb 002h,07dh,080h,0f0h,000h,01fh	; 9572
	defb 001h,013h,000h,0f8h,000h,03fh	; 9578
	defb 000h,0c6h,000h,0fch,000h,07fh	; 957e
	defb 000h,038h,000h,0ffh,001h,0ffh	; 9584
	defb 000h,000h,000h,0ffh,0c7h,0ffh	; 958a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9590

; ----------------------------------------------------------------------
; DATOS capsula2: La capsula, tercer dibujo: de frente
;   0x9596..0x9629  (147 bytes)
DATA_capsula2:
	defb 006h,018h,006h	; 9596
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9599
	defb 000h,000h,000h,0ffh,001h,0ffh	; 959f
	defb 000h,0feh,000h,0fch,000h,07fh	; 95a5
	defb 003h,03fh,080h,0f8h,000h,03fh	; 95ab
	defb 004h,063h,0c0h,0f0h,000h,01fh	; 95b1
	defb 009h,0f8h,0e0h,0e0h,000h,00fh	; 95b7
	defb 013h,0c6h,070h,0c0h,000h,007h	; 95bd
	defb 017h,001h,030h,0c0h,038h,007h	; 95c3
	defb 036h,000h,0b8h,080h,082h,003h	; 95c9
	defb 026h,038h,0c8h,080h,000h,003h	; 95cf
	defb 018h,07ch,030h,081h,001h,003h	; 95d5
	defb 03ch,07ch,078h,081h,001h,003h	; 95db
	defb 03ch,07ch,078h,081h,001h,003h	; 95e1
	defb 018h,07ch,030h,081h,001h,003h	; 95e7
	defb 026h,038h,0c8h,080h,000h,003h	; 95ed
	defb 036h,000h,0b8h,080h,082h,003h	; 95f3
	defb 017h,001h,030h,0c0h,078h,007h	; 95f9
	defb 013h,0c7h,070h,0c0h,000h,007h	; 95ff
	defb 009h,0ffh,0e0h,0e0h,000h,00fh	; 9605
	defb 004h,07fh,0c0h,0f0h,000h,01fh	; 960b
	defb 003h,003h,080h,0f8h,000h,03fh	; 9611
	defb 000h,0feh,000h,0fch,000h,07fh	; 9617
	defb 000h,000h,000h,0ffh,001h,0ffh	; 961d
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9623

; ----------------------------------------------------------------------
; DATOS nave: La nave, 24 x 24
;   0x9629..0x96bc  (147 bytes)
DATA_nave:
	defb 006h,018h,006h	; 9629
	defb 000h,000h,000h,0ffh,080h,000h	; 962c
	defb 000h,002h,0beh,0fch,000h,000h	; 9632
	defb 000h,057h,0e0h,0e0h,000h,000h	; 9638
	defb 002h,0beh,000h,0c0h,000h,000h	; 963e
	defb 015h,0f0h,000h,080h,000h,01fh	; 9644
	defb 02fh,0c0h,000h,000h,001h,0ffh	; 964a
	defb 055h,080h,000h,000h,003h,0ffh	; 9650
	defb 02fh,0c0h,000h,000h,001h,0ffh	; 9656
	defb 056h,0ech,000h,000h,000h,00fh	; 965c
	defb 028h,012h,000h,000h,000h,003h	; 9662
	defb 003h,0ach,0f0h,000h,000h,001h	; 9668
	defb 036h,052h,00ch,000h,000h,000h	; 966e
	defb 06ch,0e6h,002h,000h,000h,000h	; 9674
	defb 06ch,055h,001h,000h,000h,000h	; 967a
	defb 006h,012h,0c1h,000h,000h,000h	; 9680
	defb 028h,0d9h,0feh,000h,000h,000h	; 9686
	defb 017h,0cch,058h,080h,000h,000h	; 968c
	defb 000h,083h,000h,080h,000h,001h	; 9692
	defb 03fh,000h,000h,000h,000h,007h	; 9698
	defb 06ah,0beh,000h,000h,000h,07fh	; 969e
	defb 000h,000h,000h,000h,000h,07fh	; 96a4
	defb 055h,0beh,000h,000h,000h,07fh	; 96aa
	defb 03fh,000h,000h,000h,000h,0ffh	; 96b0
	defb 000h,000h,000h,080h,001h,0ffh	; 96b6

; ----------------------------------------------------------------------
; DATOS satelite: El satelite, 8 x 8. Con el mismo dibujo van los tiros de los
;   enemigos
;   0x96bc..0x96cf  (19 bytes)
DATA_satelite:
	defb 006h,008h,002h	; 96bc
	defb 000h,0c3h	; 96bf
	defb 014h,081h	; 96c1
	defb 02eh,000h	; 96c3
	defb 047h,000h	; 96c5
	defb 04ah,000h	; 96c7
	defb 045h,000h	; 96c9
	defb 022h,000h	; 96cb
	defb 01ch,081h	; 96cd

; ----------------------------------------------------------------------
; DATOS tiro: El tiro normal, 8 x 8
;   0x96cf..0x96e2  (19 bytes)
DATA_tiro:
	defb 006h,008h,002h	; 96cf
	defb 000h,0ffh	; 96d2
	defb 000h,0ffh	; 96d4
	defb 000h,083h	; 96d6
	defb 038h,001h	; 96d8
	defb 05ch,001h	; 96da
	defb 05ch,001h	; 96dc
	defb 064h,001h	; 96de
	defb 038h,003h	; 96e0

; ----------------------------------------------------------------------
; DATOS tiroDoble: El tiro doble, 16 x 8
;   0x96e2..0x9705  (35 bytes)
DATA_tiroDoble:
	defb 006h,008h,004h	; 96e2
	defb 004h,0f8h,0fbh,001h	; 96e5
	defb 0bbh,03eh,040h,000h	; 96e9
	defb 001h,08fh,0c0h,000h	; 96ed
	defb 078h,035h,080h,000h	; 96f1
	defb 00dh,09fh,0c0h,000h	; 96f5
	defb 040h,0edh,080h,000h	; 96f9
	defb 01bh,07eh,0c0h,000h	; 96fd
	defb 001h,0d8h,0f0h,001h	; 9701

; ----------------------------------------------------------------------
; DATOS tiroTriple: El tiro triple, 16 x 8
;   0x9705..0x9728  (35 bytes)
DATA_tiroTriple:
	defb 006h,008h,004h	; 9705
	defb 000h,000h,08fh,0ffh	; 9708
	defb 070h,000h,001h,0ffh	; 970c
	defb 0feh,000h,000h,001h	; 9710
	defb 001h,0f6h,000h,008h	; 9714
	defb 0feh,0fbh,000h,000h	; 9718
	defb 001h,0f6h,000h,000h	; 971c
	defb 0feh,000h,000h,001h	; 9720
	defb 070h,000h,081h,0ffh	; 9724

; ----------------------------------------------------------------------
; DATOS guardian: El guardian de las dos primeras fases, 16 x 40
;   0x9728..0x97cb  (163 bytes)
DATA_guardian:
	defb 006h,028h,004h	; 9728
	defb 000h,0d0h,0ffh,02fh	; 972b
	defb 000h,0d0h,0ffh,02fh	; 972f
	defb 000h,000h,0ffh,0ffh	; 9733
	defb 000h,0b0h,0ffh,04fh	; 9737
	defb 001h,000h,0feh,0ffh	; 973b
	defb 001h,0b0h,0feh,04fh	; 973f
	defb 001h,0d0h,0feh,02fh	; 9743
	defb 003h,0e0h,0fch,01fh	; 9747
	defb 003h,0e0h,0fch,01fh	; 974b
	defb 007h,0d0h,0f8h,02fh	; 974f
	defb 007h,0b0h,0f8h,04fh	; 9753
	defb 00fh,070h,0f0h,08fh	; 9757
	defb 01eh,000h,0e1h,0ffh	; 975b
	defb 01ch,0a0h,0e3h,05fh	; 975f
	defb 03eh,0a8h,0c1h,057h	; 9763
	defb 00fh,02ch,0f0h,0d3h	; 9767
	defb 003h,0a4h,0fch,05bh	; 976b
	defb 019h,0cch,0e6h,033h	; 976f
	defb 07ch,0e8h,083h,017h	; 9773
	defb 0dch,0e8h,023h,017h	; 9777
	defb 064h,0e8h,09bh,017h	; 977b
	defb 019h,0cch,0e6h,033h	; 977f
	defb 003h,0a4h,0fch,05bh	; 9783
	defb 00fh,02ch,0f0h,0d3h	; 9787
	defb 03eh,0a8h,0c1h,057h	; 978b
	defb 01ch,0a0h,0e3h,05fh	; 978f
	defb 01eh,000h,0e1h,0ffh	; 9793
	defb 00fh,060h,0f0h,09fh	; 9797
	defb 007h,0b0h,0f8h,04fh	; 979b
	defb 007h,0d0h,0f8h,02fh	; 979f
	defb 003h,0e0h,0fch,01fh	; 97a3
	defb 003h,0e0h,0fch,01fh	; 97a7
	defb 001h,0d0h,0feh,02fh	; 97ab
	defb 001h,0b0h,0feh,04fh	; 97af
	defb 001h,000h,0feh,0ffh	; 97b3
	defb 000h,0b0h,0ffh,04fh	; 97b7
	defb 000h,000h,0ffh,0ffh	; 97bb
	defb 000h,0d0h,0ffh,02fh	; 97bf
	defb 000h,0d0h,0ffh,02fh	; 97c3
	defb 000h,000h,0ffh,0ffh	; 97c7

; ----------------------------------------------------------------------
; DATOS guardianVuelto: Un dibujo como el anterior mirando al otro lado, 16 x
;   40. Ninguna instruccion lleva su direccion
;   0x97cb..0x986e  (163 bytes)
DATA_guardianVuelto:
	defb 006h,028h,004h	; 97cb
	defb 000h,000h,0ffh,0ffh	; 97ce
	defb 078h,000h,087h,0ffh	; 97d2
	defb 078h,000h,087h,0ffh	; 97d6
	defb 044h,000h,0bbh,0ffh	; 97da
	defb 03ch,000h,0c3h,0ffh	; 97de
	defb 000h,000h,0ffh,0ffh	; 97e2
	defb 01eh,000h,0e1h,0ffh	; 97e6
	defb 00fh,000h,0f0h,0ffh	; 97ea
	defb 00fh,000h,0f0h,0ffh	; 97ee
	defb 007h,080h,0f8h,07fh	; 97f2
	defb 007h,080h,0f8h,07fh	; 97f6
	defb 004h,0c0h,0fbh,03fh	; 97fa
	defb 001h,060h,0feh,09fh	; 97fe
	defb 003h,040h,0fch,0bfh	; 9802
	defb 065h,080h,09ah,07fh	; 9806
	defb 02eh,0c0h,0d1h,03fh	; 980a
	defb 067h,060h,098h,09fh	; 980e
	defb 022h,040h,0ddh,0bfh	; 9812
	defb 069h,080h,096h,07fh	; 9816
	defb 02ah,0c0h,0d5h,03fh	; 981a
	defb 062h,040h,09dh,0bfh	; 981e
	defb 029h,080h,0d6h,07fh	; 9822
	defb 062h,040h,09dh,0bfh	; 9826
	defb 007h,060h,0f8h,09fh	; 982a
	defb 06eh,0c0h,091h,03fh	; 982e
	defb 005h,080h,0fah,07fh	; 9832
	defb 003h,040h,0fch,0bfh	; 9836
	defb 001h,060h,0feh,09fh	; 983a
	defb 004h,0c0h,0fbh,03fh	; 983e
	defb 007h,080h,0f8h,07fh	; 9842
	defb 007h,080h,0f8h,07fh	; 9846
	defb 00fh,000h,0f0h,0ffh	; 984a
	defb 00fh,000h,0f0h,0ffh	; 984e
	defb 01eh,000h,0e1h,0ffh	; 9852
	defb 000h,000h,0ffh,0ffh	; 9856
	defb 03ch,000h,0c3h,0ffh	; 985a
	defb 044h,000h,0bbh,0ffh	; 985e
	defb 078h,000h,087h,0ffh	; 9862
	defb 078h,000h,087h,0ffh	; 9866
	defb 000h,000h,0ffh,0ffh	; 986a

; ----------------------------------------------------------------------
; DATOS ceros_986e: Ceros
;   0x986e..0x9876  (8 bytes)
DATA_ceros_986e:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 986e  ........

; ----------------------------------------------------------------------
; DATOS rotulo: El rotulo MEGANOVA del menu, 144 x 24, sin mascara
;   0x9876..0x9a26  (432 bytes)
DATA_rotulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9876  ..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9888  ..................
	defb 0fch,000h,0fch,0ffh,0f0h,007h,0feh,007h,0fch,0fch,07eh,007h,0ffh,03fh,080h,003h,0e7h,0fch	; 989a  ..........~..?....
	defb 0feh,001h,0fch,0c0h,038h,00fh,0feh,00fh,0fch,0fch,07eh,00fh,0ffh,03fh,080h,006h,06fh,0fch	; 98ac  ....8.....~..?..o.
	defb 0c3h,003h,00ch,0eah,09ch,018h,006h,018h,00ch,0c6h,042h,01ch,003h,031h,080h,00dh,068h,00ch	; 98be  ..........B..1..h.
	defb 0e9h,086h,0ach,0d5h,04eh,035h,056h,035h,04ch,0e2h,06ah,03ah,0abh,039h,080h,01ah,065h,04ch	; 98d0  ....N5V5L.j:.9..eL
	defb 0d4h,0cdh,04ch,0ebh,0feh,06ah,07eh,06ah,0ach,0d3h,052h,075h,053h,035h,080h,034h,0cah,0ach	; 98e2  ..L..j~j..RuS5.4..
	defb 0eah,07ah,0ach,0d3h,0feh,0d4h,0fch,0d5h,04ch,0e9h,06ah,0eah,0abh,039h,080h,069h,095h,04ch	; 98f4  .z......L.j..9.i.L
	defb 0d5h,035h,04ch,0ebh,000h,0e9h,080h,0e7h,0ach,0d5h,0d2h,0d5h,053h,035h,080h,0d3h,067h,0ach	; 9906  .5L.........S5..g.
	defb 0eah,08ah,0ach,0d3h,000h,0d3h,000h,0d4h,0cch,0e8h,0eah,0ebh,0ebh,039h,081h,0a6h,0d4h,0cch	; 9918  .............9....
	defb 0d5h,055h,04ch,0ebh,000h,0e6h,000h,0e4h,0ach,0d4h,0d2h,0d2h,053h,035h,083h,04ch,0e4h,0ach	; 992a  .UL.........S5.L..
	defb 0eah,0aah,02ch,0d3h,01eh,0d6h,03eh,0d4h,0cch,0eah,06ah,0eah,06bh,039h,086h,098h,0d4h,0cch	; 993c  ..,...>...j.k9....
	defb 0d5h,054h,0cch,0ebh,02ah,0e6h,052h,0e4h,0ach,0d5h,052h,0d2h,053h,035h,08dh,030h,0e4h,0ach	; 994e  .T..*.R...R.S5.0..
	defb 0e6h,0a9h,0ach,0d3h,054h,0d6h,0a4h,0d7h,0cch,0e2h,02ah,0eah,06bh,039h,09ah,060h,0d7h,0cch	; 9960  ....T.....*.k9.`..
	defb 0d7h,053h,0cch,0ebh,078h,0e6h,0f8h,0e0h,06ch,0d5h,052h,0d2h,053h,035h,0b4h,0c0h,0e0h,02ch	; 9972  .S..x...l.R.S5...,
	defb 0e7h,0a7h,0ach,0d3h,000h,0d6h,000h,0d5h,04ch,0e6h,0aah,0eah,06bh,039h,0e9h,080h,0d5h,04ch	; 9984  ........L...k9...L
	defb 0d7h,0cdh,0cch,0ebh,000h,0e6h,0fch,0eah,0ach,0d7h,052h,0d2h,053h,035h,0d3h,000h,0eah,0ach	; 9996  ..........R.S5....
	defb 0e6h,0f9h,0ach,0d3h,000h,0d7h,08ch,0d5h,04ch,0e7h,0aah,0ebh,0ebh,038h,0a6h,000h,0d5h,04ch	; 99a8  ........L....8...L
	defb 0d6h,071h,0cch,0ebh,0fch,0e7h,02ch,0e7h,0ach,0d5h,052h,0d0h,013h,035h,04ch,000h,0e7h,0ach	; 99ba  .q....,...R..5L...
	defb 0e6h,021h,0ach,0d3h,0fch,0d0h,04ch,0d7h,0cch,0e5h,0aah,0eah,0a6h,01ah,098h,000h,0d7h,0cch	; 99cc  .!....L...........
	defb 0d6h,001h,0cch,0e8h,00ch,0e9h,0ach,0e4h,0ach,0d4h,0d2h,0d5h,04ch,00dh,030h,000h,0e4h,0ach	; 99de  ............L.0...
	defb 0e6h,001h,0ach,0d5h,04ch,0d3h,0cch,0d4h,0cch,0e4h,0aah,0eah,098h,006h,060h,000h,0d4h,0cch	; 99f0  ....L.........`...
	defb 0d6h,001h,0cch,0eah,098h,0e7h,0ach,0e4h,0ach,0d4h,052h,0d5h,030h,003h,0c0h,000h,0e4h,0ach	; 9a02  ..........R.0.....
	defb 0feh,001h,0fch,0ffh,0f0h,0fdh,0fch,0fch,0fch,0fch,07eh,0ffh,0e0h,001h,080h,000h,0fch,0fch	; 9a14  ..........~.......

; ----------------------------------------------------------------------
; DATOS resto_9a26: Ocho bytes sin uso conocido
;   0x9a26..0x9a2e  (8 bytes)
DATA_resto_9a26:
	defb 000h,000h,0ffh,008h,0bfh,01ch,080h,000h	; 9a26  ........

; ----------------------------------------------------------------------
; DATOS dinamic: El logotipo de Dinamic, 48 x 24, sin mascara: dos veces en el
;   menu
;   0x9a2e..0x9abe  (144 bytes)
DATA_dinamic:
	defb 007h,0f8h,07fh,0ffh,0ffh,0f0h	; 9a2e
	defb 00fh,0f8h,0ffh,0ffh,0ffh,0f0h	; 9a34
	defb 00fh,0f0h,0ffh,0ffh,0ffh,0e0h	; 9a3a
	defb 000h,000h,000h,000h,000h,000h	; 9a40
	defb 000h,03fh,00fh,0ffh,0ffh,0feh	; 9a46
	defb 000h,07fh,01fh,0ffh,0ffh,0feh	; 9a4c
	defb 000h,07eh,01fh,0ffh,0ffh,0fch	; 9a52
	defb 000h,000h,000h,000h,000h,000h	; 9a58
	defb 000h,00fh,0ffh,0ffh,0ffh,0ffh	; 9a5e
	defb 000h,01fh,0ffh,0ffh,0ffh,0ffh	; 9a64
	defb 000h,01fh,0ffh,0ffh,0ffh,0feh	; 9a6a
	defb 000h,000h,000h,000h,000h,000h	; 9a70
	defb 0e1h,0ffh,0ffh,0ffh,0ffh,0fch	; 9a76
	defb 0e3h,0ffh,0ffh,0ffh,0ffh,0fch	; 9a7c
	defb 0c3h,0ffh,0ffh,0ffh,0ffh,0f8h	; 9a82
	defb 000h,000h,000h,000h,000h,000h	; 9a88
	defb 000h,01eh,01fh,0ffh,0ffh,0e0h	; 9a8e
	defb 000h,03eh,03fh,0ffh,0ffh,0e0h	; 9a94
	defb 000h,03ch,03fh,0ffh,0ffh,0c0h	; 9a9a
	defb 000h,000h,000h,000h,000h,000h	; 9aa0
	defb 070h,0ffh,0ffh,0ffh,0feh,000h	; 9aa6
	defb 0f1h,0ffh,0ffh,0ffh,0feh,000h	; 9aac
	defb 0e1h,0ffh,0ffh,0ffh,0fch,000h	; 9ab2
	defb 000h,000h,000h,000h,000h,000h	; 9ab8

; ----------------------------------------------------------------------
; DATOS restos_9abe: Dibujos sueltos: puntos de explosiones, bolas de 8 x 8 y
;   pruebas de tiros. Ninguna instruccion lleva una direccion de este tramo
;   0x9abe..0x9c40  (386 bytes)
DATA_restos_9abe:
	defb 000h,000h,008h,000h,00bh,001h,080h,000h,000h,000h,001h,000h,000h,000h,004h,000h	; 9abe  ................
	defb 000h,000h,000h,000h,00eh,004h,000h,000h,000h,000h,004h,000h,000h,000h,038h,000h	; 9ace  ..............8.
	defb 000h,000h,000h,000h,038h,010h,008h,000h,000h,000h,038h,010h,01ch,008h,000h,000h	; 9ade  ....8.....8.....
	defb 038h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,00eh,004h	; 9aee  8...............
	defb 000h,000h,040h,000h,004h,000h,000h,000h,0e0h,040h,000h,000h,000h,000h,040h,000h	; 9afe  ..@......@....@.
	defb 000h,000h,03ch,000h,008h,000h,000h,000h,03ch,018h,01ch,008h,000h,000h,03ch,000h	; 9b0e  ..<.....<.....<.
	defb 03eh,01ch,000h,000h,000h,000h,01ch,008h,000h,000h,000h,000h,008h,000h,000h,000h	; 9b1e  >...............
	defb 000h,000h,000h,000h,018h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b2e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h	; 9b3e  ................
	defb 000h,000h,000h,000h,0f0h,0c0h,000h,000h,000h,000h,0fch,070h,000h,000h,000h,000h	; 9b4e  ...........p....
	defb 0feh,0bch,000h,000h,000h,000h,0ffh,05fh,0c0h,000h,000h,000h,07fh,02fh,0f8h,0c0h	; 9b5e  ......._...../..
	defb 000h,000h,03fh,013h,0ffh,0f3h,0c0h,080h,03fh,00ch,0ffh,004h,0f8h,070h,03fh,013h	; 9b6e  ..?.....?....p?.
	defb 0ffh,0f6h,0feh,00ch,03fh,01bh,0ffh,0e7h,0ffh,002h,03fh,019h,0ffh,0dbh,0ffh,081h	; 9b7e  ....?.....?.....
	defb 03fh,016h,0ffh,03dh,0ffh,0feh,01fh,005h,0ffh,046h,0feh,0f8h,01fh,00ah,0ffh,0b0h	; 9b8e  ?..=.....F......
	defb 0f8h,000h,03fh,015h,0e0h,0c0h,000h,000h,07fh,02bh,0c0h,000h,000h,000h,0ffh,05ch	; 9b9e  ..?......+.....\
	defb 000h,000h,000h,000h,0fch,0f0h,000h,000h,000h,000h,0f0h,000h,000h,000h,000h,000h	; 9bae  ................
	defb 000h,000h,000h,000h,000h,000h,008h,001h,03ch,000h,07eh,014h,0ffh,02eh,0ffh,047h	; 9bbe  ........<.~....G
	defb 0ffh,04ah,0ffh,045h,0ffh,022h,07eh,01ch,008h,001h,000h,000h,000h,000h,07ch,000h	; 9bce  .J.E."~.......|.
	defb 0feh,038h,0feh,05ch,0feh,05ch,0feh,064h,07ch,038h,008h,002h,01fh,004h,0feh,0f8h	; 9bde  .8.\.\.d|8......
	defb 0bbh,0bbh,0ffh,03eh,001h,001h,0cfh,08fh,07bh,078h,0ffh,035h,00fh,00dh,09fh,09fh	; 9bee  ...>....{x.5....
	defb 042h,040h,0ffh,0edh,01fh,01bh,07fh,07eh,00fh,001h,0feh,0d8h,008h,002h,000h,000h	; 9bfe  B@.....~........
	defb 000h,000h,07eh,070h,000h,000h,0ffh,0feh,0feh,000h,0ffh,001h,0ffh,0f6h,0ffh,0feh	; 9c0e  ..~p............
	defb 0ffh,0fbh,0ffh,001h,0ffh,0f6h,0ffh,0feh,0feh,000h,0feh,070h,000h,000h,000h,000h	; 9c1e  ...........p....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c2e  ................
	defb 000h,000h	; 9c3e

; ======================================================================
; CODIGO 0x9c40..0x9c65  (37 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE ===== El BASIC entra aqui con USR. Carga la primera fase, que en la cinta va detras.
; ----------------------------------------------------------------------
arranque:
	ld a,001h		;9c40   ; borde negro
	ld (0d1cbh),a		;9c42   ; a el registro 7 del VDP
	call arranca		;9c45   ; RAM en la pagina 1 e interrupcion propia
	ld a,041h		;9c48   ; la A: el nombre del fichero que se busca
	ld (0b697h),a		;9c4a   ; escribe dentro de la instruccion de 0xB696
	ld de,04268h		;9c4d   ; a la RAM de la pagina 1
	ld hl,07ec2h		;9c50   ; hasta aqui
	call carga		;9c53   ; lo lee de la cinta
	ld a,d			;9c56   ; DE vuelve a 0 si todo ha ido bien
	cp 000h		;9c57
	jp nz,00000h		;9c59   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | con un error de cinta, reinicia el MSX
	ld a,e			;9c5c
	cp 000h		;9c5d
	jp nz,00000h		;9c5f   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	jp prepara		;9c62   ; y sigue

; ----------------------------------------------------------------------
; DATOS resto_9c65: Dos bytes sin uso conocido
;   0x9c65..0x9c67  (2 bytes)
DATA_resto_9c65:
	defb 0c8h,08ch	; 9c65

; ----------------------------------------------------------------------
; DATOS volverColumna: La columna desde la que se sigue al perder una vida
;   0x9c67..0x9c69  (2 bytes)
DATA_volverColumna:
	defb 000h,000h	; 9c67

; ----------------------------------------------------------------------
; DATOS volverListas: Por donde van las cuatro listas de enemigos en ese sitio
;   0x9c69..0x9c71  (8 bytes)
DATA_volverListas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c69  ........

; ----------------------------------------------------------------------
; DATOS fondoParado: 1 con el fondo parado
;   0x9c71..0x9c72  (1 bytes)
DATA_fondoParado:
	defb 000h	; 9c71

; ----------------------------------------------------------------------
; DATOS sinLector_9c72: La ponen a 0 y no la mira nadie
;   0x9c72..0x9c73  (1 bytes)
DATA_sinLector_9c72:
	defb 000h	; 9c72

; ----------------------------------------------------------------------
; DATOS sinTiros: Con un valor distinto de 0 no se podria disparar; nadie lo
;   escribe
;   0x9c73..0x9c76  (3 bytes)
DATA_sinTiros:
	defb 000h,000h,000h	; 9c73

; ----------------------------------------------------------------------
; DATOS empiezaPartida: 1 para empezar partida en la vuelta siguiente
;   0x9c76..0x9c77  (1 bytes)
DATA_empiezaPartida:
	defb 001h	; 9c76

; ----------------------------------------------------------------------
; DATOS hayTriple: 1 con un tiro triple en el aire
;   0x9c77..0x9c78  (1 bytes)
DATA_hayTriple:
	defb 000h	; 9c77

; ----------------------------------------------------------------------
; DATOS cuentaDoble: De dos en dos: un tiro doble y otro normal
;   0x9c78..0x9c79  (1 bytes)
DATA_cuentaDoble:
	defb 002h	; 9c78

; ----------------------------------------------------------------------
; DATOS botonPulsado: 1 mientras no se suelta el boton
;   0x9c79..0x9c7a  (1 bytes)
DATA_botonPulsado:
	defb 000h	; 9c79

; ----------------------------------------------------------------------
; DATOS pNave: El dibujo de la nave: el suyo o el de la explosion
;   0x9c7a..0x9c7c  (2 bytes)
DATA_pNave:
	defb 029h,096h	; 9c7a

; ----------------------------------------------------------------------
; DATOS resto_9c7c: Cuatro bytes que no lee nadie; los dos ultimos son 20000
;   0x9c7c..0x9c80  (4 bytes)
DATA_resto_9c7c:
	defb 000h,001h,020h,04eh	; 9c7c

; ----------------------------------------------------------------------
; DATOS cuentaTiros: Un contador que solo baja 0xA36D, y siete ceros
;   0x9c80..0x9c88  (8 bytes)
DATA_cuentaTiros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c80  ........

; ----------------------------------------------------------------------
; DATOS fichasPorMirar: Las que faltan en un choque con el fondo
;   0x9c88..0x9c89  (1 bytes)
DATA_fichasPorMirar:
	defb 000h	; 9c88

; ----------------------------------------------------------------------
; DATOS resto_9c89: Cinco bytes sin uso conocido
;   0x9c89..0x9c8e  (5 bytes)
DATA_resto_9c89:
	defb 000h,0c9h,000h,000h,000h	; 9c89

; ======================================================================
; CODIGO 0x9c8e..0x9d42  (180 bytes)
; ======================================================================


prepara:
	ld a,068h		;9c8e   ; sin efecto: A cambia enseguida
	ld hl,0d9c0h		;9c90   ; las letras que ha dejado la pantalla de carga
	ld (0d1cch),hl		;9c93   ; a donde empieza la letra
	ld a,071h		;9c96   ; celeste sobre negro
	ld (0c358h),a		;9c98   ; el color de la ventana es el de la ficha 0 del cuadro
	ld a,051h		;9c9b   ; las letras, de dos colores: azul claro arriba
	ld (0d1bch),a		;9c9d   ; cuatro lineas
	ld (0d1bdh),a		;9ca0   ; a su segunda linea
	ld (0d1beh),a		;9ca3   ; a su tercera linea
	ld (0d1bfh),a		;9ca6   ; a su cuarta linea
	ld a,031h		;9ca9   ; y verde abajo
	ld (0d1c0h),a		;9cab   ; las otras cuatro
	ld (0d1c1h),a		;9cae   ; a su sexta linea
	ld (0d1c2h),a		;9cb1   ; a su septima linea
	ld (0d1c3h),a		;9cb4   ; a su octava linea
	ld a,013h		;9cb7   ; el nop de 0xD8D3 pasa a ser inc de: un color por linea
	ld (0d8d3h),a		;9cb9
	call v_empieza_tapado		;9cbc   ; nada tapado

; ----------------------------------------------------------------------
; Aqui se vuelve al acabar una partida
; ----------------------------------------------------------------------
al_menu:
	call menu		;9cbf   ; el menu, hasta que se elige empezar
	call v_para_musica		;9cc2   ; calla la musica
	call v_prepara_efectos		;9cc5   ; y prepara los efectos

; ----------------------------------------------------------------------
; ===== EL BUCLE ===== Una vuelta por cada medio caracter que avanza el fondo
; ----------------------------------------------------------------------
bucle:
	call mira_si_empieza		;9cc8   ; si hay que empezar, pone la pantalla y las variables
	call nave_del_jugador		;9ccb   ; la nave: su dibujo o su explosion
	call cruza_cartel		;9cce   ; solo en la segunda fase: el cartel
	call premio_satelites		;9cd1   ; los satelites
	call pinta_vidas		;9cd4   ; las vidas
	call mueve_tiros		;9cd7   ; los tiros
	call mueve_estrellas		;9cda   ; las estrellas
	halt			;9cdd   ; espera al cuadro
	ld b,004h		;9cde   ; y una pausa fija
bucle_pausa:
	ld a,0f0h		;9ce0
bucle_pausa_dentro:
	dec a			;9ce2   ; 240 veces, y cuatro veces todo
	jp nz,bucle_pausa_dentro		;9ce3
	djnz bucle_pausa		;9ce6
	call v_vuelca_ventana		;9ce8   ; la ventana, a la pantalla
	call quita_estrellas		;9ceb   ; quita las estrellas
	call v_quita_dibujos		;9cee   ; y los dibujos
	call acaba_fase3		;9cf1   ; solo en la tercera fase: el final
	call entra_en_sanmuloc		;9cf4   ; solo en la primera: la entrada en Sanmuloc
	ld a,(0b6e5h)		;9cf7   ; siempre es 0
	cp 00ah		;9cfa
	jp z,bucle_fondo		;9cfc
	call mando		;9cff   ; el teclado
bucle_fondo:
	ld a,(09c71h)		;9d02   ; el fondo esta parado
	cp 001h		;9d05
	jp z,bucle_enemigos		;9d07   ; parado con el guardian vencido
	call fondo		;9d0a   ; corre el fondo
bucle_enemigos:
	ld a,(0b6e4h)		;9d0d   ; 10: no se mueven los enemigos
	cp 00ah		;9d10
	jp z,bucle_resto		;9d12   ; parados mientras explota la nave
	call solitarios		;9d15   ; los que van sueltos
	call patrulla		;9d18   ; las patrullas
bucle_resto:
	ld a,(08864h)		;9d1b   ; hay puntos que sumar
	cp 001h		;9d1e
	call z,suma_puntos		;9d20   ; cinco puntos mas y al marcador
	call premio_velocidad		;9d23   ; los premios: la velocidad
	call guardian		;9d26   ; el guardian
	call acaba_fase2		;9d29   ; solo en la segunda fase: su final
	call premio_vida		;9d2c   ; la vida
	call premio_triple		;9d2f   ; el disparo triple
	call premio_doble		;9d32   ; el disparo doble
	jp bucle		;9d35   ; y otra vez
mira_si_empieza:
	ld a,(09c76h)		;9d38   ; hay que empezar partida
	cp 001h		;9d3b
	jp z,empieza		;9d3d   ; partida nueva
	ret			;9d40
ret_9d41:
	ret			;9d41   ; a este ret y a lo que sigue no llega nadie

; ----------------------------------------------------------------------
; DATOS resto_9d42: Restos de otra version: borraba 377 bytes desde 0xB414,
;   que hoy son codigo
;   0x9d42..0x9d4d  (11 bytes)
DATA_resto_9d42:
	defb 021h,014h,0b4h,001h,079h,001h,0cdh,03ch,0d5h,0afh,0c9h	; 9d42  !...y..<...

; ======================================================================
; CODIGO 0x9d4d..0x9dc0  (115 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Limpia la ventana y hace pasar 57 medios caracteres de fondo de golpe: al acabar esta llena
; ----------------------------------------------------------------------
llena_ventana:
	ld hl,0dea8h		;9d4d   ; la ventana, 104 lineas de 29 bytes
	ld bc,00bc8h		;9d50   ; 104 x 29 bytes
	call llena		;9d53
	ld b,039h		;9d56   ; 57 pasos
	ld hl,(09c67h)		;9d58   ; desde la columna de volver
	ld (0885fh),hl		;9d5b   ; a la columna que entra por la derecha
	ld a,001h		;9d5e   ; y con la primera columna por entrar
	ld (08863h),a		;9d60   ; a medias fichas hasta la columna siguiente
llena_ventana_paso:
	push bc			;9d63
	call fondo		;9d64
	pop bc			;9d67
	djnz llena_ventana_paso		;9d68
	ret			;9d6a

; ----------------------------------------------------------------------
; ===== EMPEZAR PARTIDA =====
; ----------------------------------------------------------------------
empieza:
	call cls		;9d6b
	ld hl,020e8h		;9d6e   ; la primera columna del recorrido
	ld (09c67h),hl		;9d71   ; a la columna desde la que se vuelve
	call llena_ventana		;9d74
	ld a,000h		;9d77   ; todo a cero
	ld (09c72h),a		;9d79   ; a una variable que no lee nadie
	ld (09c71h),a		;9d7c   ; a el fondo esta parado
	ld (09c77h),a		;9d7f   ; a hay un tiro triple en el aire
	ld (0ab65h),a		;9d82   ; sin satelites
	ld (08886h),a		;9d85   ; con el disparo normal
	ld (09c76h),a		;9d88   ; a hay que empezar partida
	ld (0a9ach),a		;9d8b   ; a el disparo doble esta a la vista
	ld (0a911h),a		;9d8e   ; a el disparo triple esta a la vista
	ld (0a88bh),a		;9d91   ; a la vida esta a la vista
	ld (0aa47h),a		;9d94   ; a la velocidad esta a la vista
	ld (0ad44h),a		;9d97   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ld (0b6e5h),a		;9d9a   ; a siempre es 0
	ld a,(0b6e7h)		;9d9d   ; la fase, desde 0
	cp 001h		;9da0
	jp nz,empieza_pantalla		;9da2   ; si no es la segunda fase, el 0 o el 2 se queda
	ld a,001h		;9da5
empieza_pantalla:
	ld (0b6dfh),a		;9da7   ; solo la segunda fase empieza sin estrellas
	call apaga_pantalla		;9daa   ; apaga la pantalla mientras pinta
	call pinta_cuadro		;9dad   ; el cuadro del juego
	call enciende_pantalla		;9db0
	ld a,013h		;9db3   ; fila 19
	ld (04102h),a		;9db5   ; a fila del cursor
	ld a,002h		;9db8   ; columna 2
	ld (04103h),a		;9dba   ; a columna del cursor
	call imprime_texto		;9dbd

; ----------------------------------------------------------------------
; DATOS t_puntos: PUNTOS
;   0x9dc0..0x9dc7  (7 bytes)
DATA_t_puntos:
	defb 050h,055h,04eh,054h,04fh,053h,000h	; 9dc0

; ======================================================================
; CODIGO 0x9dc7..0x9dd4  (13 bytes)
; ======================================================================


	ld a,015h		;9dc7   ; fila 21
	ld (04102h),a		;9dc9   ; a fila del cursor
	ld a,002h		;9dcc   ; columna 2
	ld (04103h),a		;9dce   ; a columna del cursor
	call imprime_texto		;9dd1

; ----------------------------------------------------------------------
; DATOS t_ceros: Seis ceros: el ultimo no cambia nunca, y por eso los puntos
;   van de diez en diez
;   0x9dd4..0x9ddb  (7 bytes)
DATA_t_ceros:
	defb 030h,030h,030h,030h,030h,030h,000h	; 9dd4

; ======================================================================
; CODIGO 0x9ddb..0x9de8  (13 bytes)
; ======================================================================


	ld a,011h		;9ddb   ; fila 17
	ld (04102h),a		;9ddd   ; a fila del cursor
	ld a,00ch		;9de0   ; columna 12
	ld (04103h),a		;9de2   ; a columna del cursor
	call imprime_texto		;9de5

; ----------------------------------------------------------------------
; DATOS t_municion: MUNICION, encima del icono del arma
;   0x9de8..0x9df1  (9 bytes)
DATA_t_municion:
	defb 04dh,055h,04eh,049h,043h,049h,04fh,04eh,000h	; 9de8  MUNICION.

; ======================================================================
; CODIGO 0x9df1..0x9dfe  (13 bytes)
; ======================================================================


	ld a,013h		;9df1   ; fila 19
	ld (04102h),a		;9df3   ; a fila del cursor
	ld a,019h		;9df6   ; columna 25
	ld (04103h),a		;9df8   ; a columna del cursor
	call imprime_texto		;9dfb

; ----------------------------------------------------------------------
; DATOS t_vida: VIDA
;   0x9dfe..0x9e03  (5 bytes)
DATA_t_vida:
	defb 056h,049h,044h,041h,000h	; 9dfe

; ======================================================================
; CODIGO 0x9e03..0x9e10  (13 bytes)
; ======================================================================


	ld a,015h		;9e03   ; fila 21
	ld (04102h),a		;9e05   ; a fila del cursor
	ld a,01ah		;9e08   ; columna 26
	ld (04103h),a		;9e0a   ; a columna del cursor
	call imprime_texto		;9e0d

; ----------------------------------------------------------------------
; DATOS t_ceros2: 00
;   0x9e10..0x9e13  (3 bytes)
DATA_t_ceros2:
	defb 030h,030h,000h	; 9e10

; ======================================================================
; CODIGO 0x9e13..0x9f55  (322 bytes)
; ======================================================================


	ld a,00ah		;9e13   ; ninguna patrulla todavia
	ld (08856h),a		;9e15   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	ld hl,045ech		;9e18   ; los principios de las cuatro listas, con 0x35E8 de menos
	ld (08858h),hl		;9e1b   ; a la lista de columnas de las patrullas
	ld (09c69h),hl		;9e1e   ; a las patrullas, para volver: columnas
	ld hl,0461eh		;9e21
	ld (0885ah),hl		;9e24   ; a la lista de fichas de las patrullas
	ld (09c6bh),hl		;9e27   ; a las patrullas, para volver: fichas
	ld hl,04650h		;9e2a
	ld (0a885h),hl		;9e2d   ; a la lista de columnas de los solitarios
	ld (09c6dh),hl		;9e30   ; a los solitarios, para volver: columnas
	ld hl,046b4h		;9e33
	ld (0a883h),hl		;9e36   ; a la lista de fichas de los solitarios
	ld (09c6fh),hl		;9e39   ; a los solitarios, para volver: fichas
	ld h,058h		;9e3c   ; la X
	ld l,068h		;9e3e   ; y la Y; el numero lo cambia cada fase (0xAF0B y 0xAFA8)
	ld (0b6ddh),hl		;9e40   ; a donde aparece la nave: Y y X
	ld (08854h),hl		;9e43   ; a la nave: Y y X
	ld a,00ah		;9e46
	ld (08856h),a		;9e48   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	call quita_solitarios		;9e4b   ; ningun solitario
	ld hl,0fde8h		;9e4e   ; los tiros: ocho de cinco bytes
	ld bc,00028h		;9e51   ; los ocho tiros
	call llena		;9e54
	ld hl,00000h		;9e57
	ld (0b03dh),hl		;9e5a   ; a los puntos
	call icono_normal		;9e5d
	ret			;9e60
icono_normal:
	ld hl,00d98h		;9e61   ; linea 152, columna 13
	ld de,07d02h		;9e64   ; el icono del disparo normal
	ld bc,00618h		;9e67   ; 24 lineas de 6 caracteres
	ld a,0a1h		;9e6a   ; amarillo
	call pinta_trozo		;9e6c   ; lo pinta
	ret			;9e6f

; ----------------------------------------------------------------------
; ===== LA NAVE ===== La pinta, y si ha chocado lleva la cuenta de la explosion
; ----------------------------------------------------------------------
nave_del_jugador:
	ld a,(0885eh)		;9e70   ; la nave ha chocado
	cp 001h		;9e73
	jp z,nave_choca		;9e75   ; acaba de chocar
	ld a,(09fe0h)		;9e78   ; la nave esta explotando
	cp 00ah		;9e7b
	jp z,nave_explosion		;9e7d   ; ya estaba explotando
	ld de,(08854h)		;9e80   ; D, la X; E, la Y
	ld a,e			;9e84
	add a,006h		;9e85   ; seis lineas mas abajo de su borde
	ld e,a			;9e87
	ld a,002h		;9e88   ; dos fichas de alto
	ld b,006h		;9e8a   ; y en su morro: seis medios caracteres a la derecha
	call choca_de_lado		;9e8c   ; hay una ficha que mata?
	cp 001h		;9e8f
	jp z,nave_choca		;9e91
nave_pinta:
	ld bc,(08854h)		;9e94   ; la nave: Y y X
	ld hl,(09c7ah)		;9e98   ; el dibujo de la nave
	ld a,(0b6e6h)		;9e9b   ; siempre es 0
	cp 00ah		;9e9e
	ret z			;9ea0   ; siempre es 0
	call v_pinta_dibujo		;9ea1   ; la pinta
	ret			;9ea4
nave_choca:
	ld hl,0cfeeh		;9ea5   ; el sonido de la explosion
	ld (0d09ah),hl		;9ea8   ; a el dibujo o el sonido
	ld a,001h		;9eab
	ld (0bb87h),a		;9ead   ; cuadros de espera entre notas
	ld (0d098h),a		;9eb0   ; canal B
	call v_efecto		;9eb3   ; suena
	ld a,00ah		;9eb6
	ld (09fe0h),a		;9eb8   ; a la nave esta explotando
	ld (0b6e3h),a		;9ebb   ; ni teclado
	ld (0b6e4h),a		;9ebe   ; ni enemigos
	xor a			;9ec1
	ld (0885eh),a		;9ec2   ; a la nave ha chocado
	ld hl,09fcbh		;9ec5   ; los dibujos de la explosion de la nave
	ld (09fddh),hl		;9ec8   ; a por donde va la explosion
	ld a,009h		;9ecb   ; nueve pasos
	ld (09fdfh),a		;9ecd   ; a lo que falta de explosion
nave_explosion:
	ld hl,(09fddh)		;9ed0   ; por donde va la explosion
	ld c,(hl)			;9ed3   ; el dibujo que toca
	inc hl			;9ed4
	ld b,(hl)			;9ed5
	inc hl			;9ed6
	ld (09c7ah),bc		;9ed7   ; a el dibujo de la nave
	ld (09fddh),hl		;9edb   ; y el siguiente
	ld a,(09fdfh)		;9ede   ; lo que falta de explosion
	dec a			;9ee1
	ld (09fdfh),a		;9ee2   ; a lo que falta de explosion
	jp nz,nave_pinta		;9ee5   ; no ha acabado
	call v_quita_dibujos		;9ee8   ; quita los dibujos
	ld d,058h		;9eeb
	ld e,064h		;9eed
	ld (08854h),de		;9eef   ; la nave, a un sitio cualquiera: luego se cambia
	ld hl,02d50h		;9ef3   ; 0x2D50, fuera del recorrido: luego tambien se cambia
	ld (0885fh),hl		;9ef6   ; a la columna que entra por la derecha
	ld hl,09629h		;9ef9   ; la nave
	ld (09c7ah),hl		;9efc   ; a el dibujo de la nave
	ld a,000h		;9eff   ; todo a cero: se pierden el arma y los satelites
	ld (09c71h),a		;9f01   ; a el fondo esta parado
	ld (0885eh),a		;9f04   ; a la nave ha chocado
	ld (0b03ch),a		;9f07   ; a una variable que no lee nadie
	ld (0ab65h),a		;9f0a   ; a los satelites: 0 no hay, 2 a la vista, 1 puestos
	ld (08886h),a		;9f0d   ; a el arma: 0 normal, 1 doble, 2 triple
	ld (0a9ach),a		;9f10   ; a el disparo doble esta a la vista
	ld (0a911h),a		;9f13   ; a el disparo triple esta a la vista
	ld (0a88bh),a		;9f16   ; a la vida esta a la vista
	ld (0aa47h),a		;9f19   ; a la velocidad esta a la vista
	ld (0ad44h),a		;9f1c   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ld (0b290h),a		;9f1f   ; a el cartel esta cruzando
	ld (08886h),a		;9f22   ; a el arma: 0 normal, 1 doble, 2 triple
	ld (09fe0h),a		;9f25   ; a la nave esta explotando
	ld (0b6e3h),a		;9f28   ; a 10: no se mira el teclado
	ld (0b6e4h),a		;9f2b   ; a 10: no se mueven los enemigos
	ld (0b6e5h),a		;9f2e   ; a siempre es 0
	ld (09c77h),a		;9f31   ; a hay un tiro triple en el aire
	ld hl,0dea8h		;9f34   ; la ventana, 104 lineas de 29 bytes
	ld bc,00bc8h		;9f37
	call llena		;9f3a
nave_otra_vez:
	call v_vuelca_ventana		;9f3d   ; la ventana, vacia
	call quita_vida		;9f40   ; una vida menos; con 0, GAME OVER y no vuelve
	ld a,0c9h		;9f43   ; un ret en la rutina que da color a las letras
	ld (0d8c1h),a		;9f45   ; asi salen del color de la ventana
	ld a,006h		;9f48   ; fila 6
	ld (04102h),a		;9f4a   ; a fila del cursor
	ld a,00ch		;9f4d   ; columna 12
	ld (04103h),a		;9f4f   ; a columna del cursor
	call imprime_texto		;9f52

; ----------------------------------------------------------------------
; DATOS t_player: PLAYER 1. No hay segundo jugador
;   0x9f55..0x9f5e  (9 bytes)
DATA_t_player:
	defb 050h,04ch,041h,059h,045h,052h,020h,031h,000h	; 9f55  PLAYER 1.

; ======================================================================
; CODIGO 0x9f5e..0x9f6b  (13 bytes)
; ======================================================================


	ld a,008h		;9f5e   ; fila 8
	ld (04102h),a		;9f60   ; a fila del cursor
	ld a,00dh		;9f63   ; columna 13
	ld (04103h),a		;9f65   ; a columna del cursor
	call imprime_texto		;9f68

; ----------------------------------------------------------------------
; DATOS t_ready: READY
;   0x9f6b..0x9f71  (6 bytes)
DATA_t_ready:
	defb 052h,045h,041h,044h,059h,000h	; 9f6b

; ======================================================================
; CODIGO 0x9f71..0x9fcb  (90 bytes)
; ======================================================================


	ld a,07dh		;9f71   ; y se deja como estaba (ld a,l)
	ld (0d8c1h),a		;9f73
	call quita_solitarios		;9f76
	call llena_ventana		;9f79   ; el fondo desde la columna de volver
	ld a,00ah		;9f7c
	ld (08856h),a		;9f7e   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	call espera_tecla_lib		;9f81   ; espera una tecla
	ld hl,(09c69h)		;9f84   ; y todo como estaba en ese sitio
	ld (08858h),hl		;9f87   ; a la lista de columnas de las patrullas
	ld hl,(09c6bh)		;9f8a   ; las patrullas, para volver: fichas
	ld (0885ah),hl		;9f8d   ; a la lista de fichas de las patrullas
	ld hl,(09c6dh)		;9f90   ; los solitarios, para volver: columnas
	ld (0a885h),hl		;9f93   ; a la lista de columnas de los solitarios
	ld hl,(09c6fh)		;9f96   ; los solitarios, para volver: fichas
	ld (0a883h),hl		;9f99   ; a la lista de fichas de los solitarios
	ld hl,(0b6ddh)		;9f9c   ; donde aparece la nave: Y y X
	ld (08854h),hl		;9f9f   ; a la nave: Y y X
	call cuadra_nave		;9fa2   ; cuadra la Y y la X
	ld hl,0fde8h		;9fa5   ; los tiros: ocho de cinco bytes
	ld bc,00028h		;9fa8
	call llena		;9fab
	call icono_normal		;9fae   ; el icono, el normal
	ret			;9fb1

; ----------------------------------------------------------------------
; Vacia la lista de solitarios y deja sus fichas a punto para otra vez
; ----------------------------------------------------------------------
quita_solitarios:
	ld hl,0a86eh		;9fb2   ; los solitarios en marcha
	ld a,(0a882h)		;9fb5   ; cuantos solitarios hay en marcha
	cp 000h		;9fb8
	ret z			;9fba
	ld b,a			;9fbb
	ld a,000h		;9fbc
quita_solitario:
	ld e,(hl)			;9fbe   ; la ficha del enemigo
	inc hl			;9fbf
	ld d,(hl)			;9fc0
	inc hl			;9fc1
	ld (de),a			;9fc2   ; que empiece de nuevo la proxima vez
	djnz quita_solitario		;9fc3
	ld a,000h		;9fc5
	ld (0a882h),a		;9fc7   ; a cuantos solitarios hay en marcha
	ret			;9fca

; ----------------------------------------------------------------------
; DATOS explosionNave: Los dibujos 5, 6, 7, 8, 9, 7, 9, 7 y 9 de la fase: la
;   explosion de la nave
;   0x9fcb..0x9fdd  (18 bytes)
DATA_explosionNave:
	defw 05fd7h,0606ah,060fdh,06190h,06223h,06190h,06223h,06190h,06223h	; 9fcb

; ----------------------------------------------------------------------
; DATOS pExplosion: Por donde va
;   0x9fdd..0x9fdf  (2 bytes)
DATA_pExplosion:
	defb 000h,000h	; 9fdd

; ----------------------------------------------------------------------
; DATOS cuentaExplosion: Los pasos que faltan
;   0x9fdf..0x9fe0  (1 bytes)
DATA_cuentaExplosion:
	defb 000h	; 9fdf

; ----------------------------------------------------------------------
; DATOS explotando: 10 mientras explota
;   0x9fe0..0x9fe1  (1 bytes)
DATA_explotando:
	defb 000h	; 9fe0

; ======================================================================
; CODIGO 0x9fe1..0x9ff5  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un byte de la ventana: B, la columna y C, la linea
; ----------------------------------------------------------------------
sitio_en_ventana:
	ld hl,0dea8h		;9fe1   ; la ventana, 104 lineas de 29 bytes
	inc b			;9fe4
sitio_columna:
	inc hl			;9fe5
	djnz sitio_columna		;9fe6
	dec hl			;9fe8
	ld a,c			;9fe9
	cp 000h		;9fea
	ret z			;9fec
	ld de,0001dh		;9fed   ; 29 bytes por linea
	ld b,a			;9ff0
sitio_linea:
	add hl,de			;9ff1
	djnz sitio_linea		;9ff2
	ret			;9ff4

; ----------------------------------------------------------------------
; DATOS estrellas: Doce estrellas: linea, columna, si es rapida y el bit que
;   se ve
;   0x9ff5..0xa025  (48 bytes)

; ----------------------------------------------------------------------
; ===== LAS ESTRELLAS ===== Puntos que se mueven solos. No los hay en la primera mitad de la segunda fase
; ----------------------------------------------------------------------
DATA_estrellas:
	defb 028h,01ah,000h,001h	; 9ff5
	defb 037h,00fh,000h,001h	; 9ff9
	defb 058h,00ah,000h,001h	; 9ffd
	defb 014h,006h,000h,001h	; a001
	defb 002h,016h,000h,001h	; a005
	defb 017h,015h,000h,001h	; a009
	defb 025h,020h,001h,001h	; a00d
	defb 002h,019h,001h,001h	; a011
	defb 05ah,013h,001h,001h	; a015
	defb 03ch,014h,001h,001h	; a019
	defb 04bh,008h,001h,001h	; a01d
	defb 00eh,00fh,001h,001h	; a021

; ----------------------------------------------------------------------
; DATOS estrellasPintadas: Donde se han pintado y que habia: tres bytes por
;   estrella
;   0xa025..0xa057  (50 bytes)
DATA_estrellasPintadas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a025  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a035  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a045  ................
	defb 000h,000h	; a055

; ----------------------------------------------------------------------
; DATOS cuentaEstrellas: Las que faltan y las pintadas
;   0xa057..0xa059  (2 bytes)
DATA_cuentaEstrellas:
	defb 000h,000h	; a057

; ======================================================================
; CODIGO 0xa059..0xa149  (240 bytes)
; ======================================================================


mueve_estrellas:
	ld a,00ch		;a059   ; doce
	ld (0a057h),a		;a05b   ; a las estrellas que faltan
	ld a,(09c71h)		;a05e   ; el fondo esta parado
	cp 001h		;a061
	ret z			;a063   ; con el fondo parado, no
	ld a,(0b6dfh)		;a064   ; 1: sin estrellas
	cp 001h		;a067
	ret z			;a069
	ld ix,09ff5h		;a06a   ; las estrellas
	ld iy,0a025h		;a06e   ; lo pintado de las estrellas
estrella:
	ld c,(ix+000h)		;a072   ; su linea
	ld b,(ix+001h)		;a075   ; linea y columna
	call sitio_en_ventana		;a078   ; HL, su byte en la ventana
	ld a,(ix+002h)		;a07b   ; si es rapida
	cp 001h		;a07e
	jp z,estrella_rapida		;a080
	ld a,(hl)			;a083   ; solo si ahi no hay nada
	cp 000h		;a084
	jp nz,estrella_lenta		;a086
	call apunta_estrella		;a089   ; se apunta para quitarla
	ld a,(ix+003h)		;a08c   ; su bit
	ld (hl),a			;a08f
estrella_lenta:
	ld a,(ix+003h)		;a090   ; su bit
	rlca			;a093   ; un punto a la izquierda
	cp 001h		;a094
	ld (ix+003h),a		;a096   ; su bit
	jp z,estrella_columna		;a099   ; sale del byte
	jp estrella_siguiente		;a09c   ; sigue en el
estrella_rapida:
	ld a,(hl)			;a09f
	cp 000h		;a0a0
	jp nz,estrella_rapida_mueve		;a0a2   ; solo si ahi no hay nada
	call apunta_estrella		;a0a5
	ld a,(ix+003h)		;a0a8   ; su bit
	ld (hl),a			;a0ab
estrella_rapida_mueve:
	ld a,(ix+003h)		;a0ac   ; su bit
	rlca			;a0af   ; tres puntos a la izquierda
	rlca			;a0b0
	rlca			;a0b1
	ld (ix+003h),a		;a0b2   ; su bit
	and 007h		;a0b5
	jp z,estrella_siguiente		;a0b7   ; sigue en el byte
estrella_columna:
	ld a,(ix+001h)		;a0ba   ; su columna
	dec a			;a0bd   ; un caracter a la izquierda
	cp 0ffh		;a0be
	ld (ix+001h),a		;a0c0   ; su columna
	jp nz,estrella_siguiente		;a0c3   ; sigue en la ventana
	ld a,01bh		;a0c6   ; vuelve por la derecha
	ld (ix+001h),a		;a0c8   ; su columna
estrella_siguiente:
	ld a,(0a057h)		;a0cb   ; las estrellas que faltan
	dec a			;a0ce
	ret z			;a0cf   ; acaba la cuenta
	ld (0a057h),a		;a0d0   ; a las estrellas que faltan
	inc ix		;a0d3   ; cuatro bytes por estrella
	inc ix		;a0d5
	inc ix		;a0d7
	inc ix		;a0d9
	jp estrella		;a0db
apunta_estrella:
	ld (iy+000h),l		;a0de   ; donde esta
	ld (iy+001h),h		;a0e1   ; su direccion
	ld (iy+002h),a		;a0e4   ; que habia
	ld a,(0a058h)		;a0e7   ; cuantas hay pintadas
	inc a			;a0ea
	ld (0a058h),a		;a0eb   ; una mas
	inc iy		;a0ee
	inc iy		;a0f0
	inc iy		;a0f2
	ret			;a0f4
quita_estrellas:
	ld ix,0a025h		;a0f5   ; lo pintado de las estrellas
	ld a,(0a058h)		;a0f9   ; cuantas hay pintadas
	cp 000h		;a0fc
	ret z			;a0fe   ; ninguna
	ld b,a			;a0ff
quita_estrella:
	ld l,(ix+000h)		;a100   ; su direccion
	ld h,(ix+001h)		;a103   ; su direccion
	ld a,(ix+002h)		;a106   ; lo que habia
	ld (hl),a			;a109
	inc ix		;a10a
	inc ix		;a10c
	inc ix		;a10e
	djnz quita_estrella		;a110
	ld a,000h		;a112
	ld (0a058h),a		;a114   ; a cuantas hay pintadas
	ret			;a117

; ----------------------------------------------------------------------
; ===== EL MANDO ===== Los numeros de tecla estan dentro de las instrucciones, y el menu los cambia. Tambien lo que avanza la nave:
; 3 lineas y 2 medios caracteres o, con la capsula de velocidad, 5 y 3. Los satelites se mueven con ella.
; ----------------------------------------------------------------------
mando:
	ld a,026h		;a118   ; arriba: Q de fabrica
	ld b,a			;a11a
	ld a,(0b6e3h)		;a11b   ; 10: no se mira el teclado
	cp 00ah		;a11e
	ret z			;a120   ; explotando o yendose
	ld a,b			;a121
	call mira_tecla		;a122   ; pulsada?
	jp nz,mando_abajo		;a125
	ld de,(08854h)		;a128   ; D, la X; E, la Y
	inc d			;a12c   ; un caracter a la derecha de su borde
	inc d			;a12d
	ld b,000h		;a12e   ; en su borde de arriba
	ld a,005h		;a130   ; cinco medios caracteres
	call choca_de_alto		;a132   ; que hay?
	cp 001h		;a135
	jr z,$+65		;a137   ; una ficha que para: no sube
	cp 002h		;a139
	jp z,mando_choca		;a13b   ; una que mata: choca
	ld a,(08854h)		;a13e   ; la nave: Y y X
	sub 003h		;a141   ; lo que sube; el numero lo cambian 0xAACC y 0xB7FF
	cp 04ah		;a143   ; el tope de arriba
	jr nc,$+11		;a145   ; cabe
	jr $+49		;a147   ; se saldria: no sube

; ----------------------------------------------------------------------
; DATOS resto_a149: Restos: una salida que dejaba la nave en la linea 0x4A. No
;   llega nadie
;   0xa149..0xa150  (7 bytes)
DATA_resto_a149:
	defb 03eh,04ah,032h,054h,088h,018h,028h	; a149

; ======================================================================
; CODIGO 0xa150..0xa23e  (238 bytes)
; ======================================================================


mando_sube:
	ld (08854h),a		;a150   ; a la nave: Y y X
	ld ix,0ab73h		;a153   ; los tres satelites: Y y X
	ld a,(0a142h)		;a157   ; y los satelites con ella
	ld b,a			;a15a
	ld a,(ix+000h)		;a15b   ; la Y del primero
	sub b			;a15e
	ld (ix+000h),a		;a15f   ; la Y del primero
	ld a,(0a142h)		;a162
	ld b,a			;a165
	ld a,(ix+002h)		;a166   ; la del segundo
	sub b			;a169
	ld (ix+002h),a		;a16a   ; la Y del segundo
	ld a,(0a142h)		;a16d
	ld b,a			;a170
	ld a,(ix+004h)		;a171   ; la del tercero
	sub b			;a174
	ld (ix+004h),a		;a175   ; la Y del tercero
mando_abajo:
	ld b,016h		;a178   ; abajo: A de fabrica
	ld a,b			;a17a
	call mira_tecla		;a17b   ; pulsada?
	jp nz,mando_derecha		;a17e
	ld de,(08854h)		;a181   ; D, la X; E, la Y
	inc d			;a185
	inc d			;a186
	ld b,018h		;a187   ; 24 lineas mas abajo: justo debajo
	ld a,005h		;a189
	call choca_de_alto		;a18b
	cp 001h		;a18e
	jr z,mando_derecha		;a190   ; una ficha que para
	cp 002h		;a192
	jp z,mando_choca		;a194   ; una que mata
	ld a,(08854h)		;a197   ; la nave: Y y X
	add a,003h		;a19a   ; lo que baja; lo cambian 0xAACF y 0xB802
	cp 0a0h		;a19c   ; el tope de abajo
	jr nc,mando_derecha		;a19e
	ld (08854h),a		;a1a0   ; a la nave: Y y X
	ld ix,0ab73h		;a1a3   ; los tres satelites: Y y X
	ld b,(ix+000h)		;a1a7   ; los satelites
	ld a,(0a19bh)		;a1aa
	add a,b			;a1ad
	ld (ix+000h),a		;a1ae   ; la Y del primero
	ld b,(ix+002h)		;a1b1   ; la del segundo
	ld a,(0a19bh)		;a1b4
	add a,b			;a1b7
	ld (ix+002h),a		;a1b8   ; la Y del segundo
	ld b,(ix+004h)		;a1bb   ; la del tercero
	ld a,(0a19bh)		;a1be
	add a,b			;a1c1
	ld (ix+004h),a		;a1c2   ; la Y del tercero
mando_derecha:
	ld b,025h		;a1c5   ; derecha: P de fabrica
	ld a,b			;a1c7
	call mira_tecla		;a1c8   ; pulsada?
	jp nz,mando_izquierda		;a1cb
	ld de,(08854h)		;a1ce   ; D, la X; E, la Y
	dec d			;a1d2   ; un caracter antes
	dec d			;a1d3
	ld a,e			;a1d4
	add a,006h		;a1d5   ; seis lineas mas abajo
	ld e,a			;a1d7
	ld a,002h		;a1d8   ; dos fichas de alto
	ld b,006h		;a1da   ; su morro
	call choca_de_lado		;a1dc
	cp 001h		;a1df
	jp z,mando_choca		;a1e1   ; choca
	ld a,(08855h)		;a1e4   ; la X de la nave
	add a,002h		;a1e7   ; lo que avanza; lo cambian 0xAAD4 y 0xB807
	cp 06eh		;a1e9   ; el tope de la derecha
	jr nc,mando_izquierda		;a1eb
	ld (08855h),a		;a1ed   ; a la X de la nave
	ld ix,0ab73h		;a1f0   ; los tres satelites: Y y X
	ld b,(ix+001h)		;a1f4   ; los satelites
	ld a,(0a1e8h)		;a1f7
	add a,b			;a1fa
	ld (ix+001h),a		;a1fb   ; la X del primero
	ld b,(ix+003h)		;a1fe   ; la X del segundo
	ld a,(0a1e8h)		;a201
	add a,b			;a204
	ld (ix+003h),a		;a205   ; la X del segundo
	ld b,(ix+005h)		;a208   ; la del tercero
	ld a,(0a1e8h)		;a20b
	add a,b			;a20e
	ld (ix+005h),a		;a20f   ; la X del tercero
mando_izquierda:
	ld b,024h		;a212   ; izquierda: O de fabrica
	ld a,b			;a214
	call mira_tecla		;a215   ; pulsada?
	jp nz,mando_dispara		;a218
	ld de,(08854h)		;a21b   ; D, la X; E, la Y
	inc d			;a21f   ; un caracter despues
	inc d			;a220
	ld a,e			;a221
	add a,006h		;a222   ; seis lineas mas abajo
	ld e,a			;a224
	ld b,0ffh		;a225   ; 0xFF: mira un caracter a la izquierda
	ld a,002h		;a227   ; dos fichas de alto
	call choca_de_lado		;a229
	cp 001h		;a22c
	jp z,mando_choca		;a22e   ; choca
	ld a,(08855h)		;a231   ; la X de la nave
	sub 002h		;a234   ; lo que retrocede; lo cambian 0xAAD7 y 0xB80A
	cp 044h		;a236   ; el tope de la izquierda
	jr nc,$+13		;a238   ; cabe
	jr z,$+11		;a23a   ; el tope justo tambien vale
	jr $+49		;a23c   ; se saldria: no se mueve

; ----------------------------------------------------------------------
; DATOS resto_a23e: Restos, como los de 0xA149
;   0xa23e..0xa245  (7 bytes)
DATA_resto_a23e:
	defb 03eh,044h,032h,055h,088h,018h,028h	; a23e

; ======================================================================
; CODIGO 0xa245..0xa322  (221 bytes)
; ======================================================================


mando_retrocede:
	ld (08855h),a		;a245   ; a la X de la nave
	ld ix,0ab73h		;a248   ; los tres satelites: Y y X
	ld a,(0a235h)		;a24c   ; los satelites
	ld b,a			;a24f
	ld a,(ix+001h)		;a250   ; la X del primero
	sub b			;a253
	ld (ix+001h),a		;a254   ; la X del primero
	ld a,(0a235h)		;a257
	ld b,a			;a25a
	ld a,(ix+003h)		;a25b   ; la del segundo
	sub b			;a25e
	ld (ix+003h),a		;a25f   ; la X del segundo
	ld a,(0a235h)		;a262
	ld b,a			;a265
	ld a,(ix+005h)		;a266   ; la del tercero
	sub b			;a269
	ld (ix+005h),a		;a26a   ; la X del tercero
mando_dispara:
	ld b,040h		;a26d   ; disparo: espacio de fabrica
	ld a,b			;a26f
	call mira_tecla		;a270   ; pulsado?
	jp nz,mando_pausa		;a273
	ld a,(09c73h)		;a276   ; siempre es 0
	cp 000h		;a279
	jp nz,mando_pausa		;a27b   ; siempre 0
	ld a,(09c79h)		;a27e   ; el boton sigue pulsado
	cp 001h		;a281
	ret z			;a283   ; hasta que no se suelte no vuelve a tirar, y mientras tampoco se miran la pausa ni abortar
	ld hl,0cf6ch		;a284   ; el sonido del disparo
	ld (0d09ah),hl		;a287   ; a el dibujo o el sonido
	ld a,001h		;a28a   ; cuadros de espera entre notas
	ld (0bb87h),a		;a28c   ; a los cuadros de espera entre notas
	ld (0d098h),a		;a28f   ; canal B
	call v_efecto		;a292   ; suena
	ld a,001h		;a295
	ld (09c79h),a		;a297   ; a el boton sigue pulsado
	ld hl,0fde8h		;a29a   ; los tiros: ocho de cinco bytes
	ld b,00ah		;a29d   ; diez sitios, aunque solo se mueven ocho
busca_tiro:
	ld a,(hl)			;a29f
	cp 000h		;a2a0
	jr z,nuevo_tiro		;a2a2   ; este esta libre
	ld de,00005h		;a2a4
	add hl,de			;a2a7
	djnz busca_tiro		;a2a8
	ret			;a2aa   ; no hay sitio; tampoco se miran
nuevo_tiro:
	push hl			;a2ab
	pop ix		;a2ac
	ld hl,(08854h)		;a2ae   ; la nave: Y y X
	ld a,l			;a2b1
	add a,00ah		;a2b2   ; sale a la altura de la mitad de la nave
	ld l,a			;a2b4
	ld (ix+001h),l		;a2b5   ; su Y
	ld (ix+002h),h		;a2b8   ; su X
	call que_tiro		;a2bb   ; de que clase
	ld (ix+000h),a		;a2be   ; la clase
	ld (ix+003h),l		;a2c1   ; su dibujo
	ld (ix+004h),h		;a2c4   ; su dibujo
	ret			;a2c7
que_tiro:
	ld a,(08886h)		;a2c8   ; el arma: 0 normal, 1 doble, 2 triple
	cp 001h		;a2cb
	jr z,tiro_doble		;a2cd   ; doble
	cp 002h		;a2cf
	jr z,tiro_triple		;a2d1   ; triple
tiro_normal:
	ld a,001h		;a2d3   ; clase 1
	ld hl,096cfh		;a2d5   ; el tiro
	ret			;a2d8
tiro_doble:
	ld a,(09c78h)		;a2d9   ; uno de cada dos disparos es doble
	dec a			;a2dc
	ld (09c78h),a		;a2dd   ; a uno de cada dos disparos es doble
	jr nz,tiro_normal		;a2e0   ; este, normal
	ld a,002h		;a2e2   ; cada dos
	ld (09c78h),a		;a2e4   ; a uno de cada dos disparos es doble
	ld a,004h		;a2e7   ; clase 4: va el doble de rapido
	ld hl,096e2h		;a2e9   ; el tiro doble
	ret			;a2ec
tiro_triple:
	ld a,(09c77h)		;a2ed   ; hay un tiro triple en el aire
	cp 001h		;a2f0
	jr z,tiro_normal		;a2f2   ; solo puede haber uno en el aire: los demas, normales
	ld a,001h		;a2f4
	ld (09c77h),a		;a2f6   ; a hay un tiro triple en el aire
	ld a,006h		;a2f9   ; clase 6: son tres
	ld hl,09705h		;a2fb   ; el tiro triple
	ret			;a2fe
mando_choca:
	ld a,001h		;a2ff
	ld (0885eh),a		;a301   ; a la nave ha chocado
	ret			;a304
mando_pausa:
	ld a,000h		;a305   ; suelto: ya se puede volver a tirar
	ld (09c79h),a		;a307   ; a el boton sigue pulsado
	ld a,03fh		;a30a   ; pausa: RETURN de fabrica
	call mira_tecla		;a30c   ; pulsada?
	jr nz,mando_aborta		;a30f
pausa_juego:
	ld a,030h		;a311   ; se sale con el boton de disparo elegido en el menu; de fabrica aqui pone 0x30, SHIFT
	call mira_tecla		;a313   ; pulsado?
	jr nz,pausa_juego		;a316
mando_aborta:
	ld a,031h		;a318   ; abortar: CTRL de fabrica
	call mira_tecla		;a31a   ; pulsada?
	ret nz			;a31d
	pop hl			;a31e   ; tira la vuelta al bucle
	jp al_menu		;a31f   ; y al menu

; ----------------------------------------------------------------------
; DATOS ret_a322: Un ret al que no llega nadie
;   0xa322..0xa323  (1 bytes)
DATA_ret_a322:
	defb 0c9h	; a322

; ======================================================================
; CODIGO 0xa323..0xa69a  (887 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS TIROS ===== Ocho sitios de cinco bytes en 0xFDE8: clase, Y, X y dibujo. Clase 0, libre
; ----------------------------------------------------------------------
mueve_tiros:
	ld hl,0fde8h		;a323   ; los tiros: ocho de cinco bytes
	ld b,008h		;a326
mueve_tiro:
	ld a,(hl)			;a328
	cp 001h		;a329   ; normal
	call z,tiro_uno		;a32b
	cp 004h		;a32e   ; doble
	call z,tiro_cuatro		;a330
	cp 006h		;a333   ; triple
	call z,tiro_seis		;a335
	ld de,00005h		;a338   ; el siguiente
	add hl,de			;a33b
	djnz mueve_tiro		;a33c
	ret			;a33e
tiro_uno:
	push hl			;a33f
	pop ix		;a340
	push hl			;a342
	push bc			;a343
	ld a,001h		;a344   ; un valor que no usa la rutina siguiente
	call tiro_y_fondo		;a346   ; choca con el fondo?
	ld a,(ix+002h)		;a349   ; su X
	add a,004h		;a34c   ; cuatro medios caracteres por vuelta
	cp 082h		;a34e   ; se sale por la derecha
	jp nc,tiro_acaba		;a350
	ld (ix+002h),a		;a353   ; su X
	ld b,a			;a356
tiro_pinta:
	ld c,(ix+001h)		;a357   ; su Y
	ld l,(ix+003h)		;a35a   ; su dibujo
	ld h,(ix+004h)		;a35d   ; su dibujo
	call v_pinta_dibujo		;a360   ; lo pinta
	pop bc			;a363
	pop hl			;a364
	ld a,0c8h		;a365   ; un valor cualquiera, para que las comparaciones que siguen no entren
	ret			;a367
tiro_acaba:
	ld a,000h		;a368   ; sitio libre
	ld (ix+000h),a		;a36a   ; su clase
	ld a,(09c80h)		;a36d   ; nadie mira esta cuenta
	dec a			;a370
	ld (09c80h),a		;a371   ; a un contador que no mira nadie
	pop bc			;a374
	pop hl			;a375
	ld a,000h		;a376
	ret			;a378
tiro_cuatro:
	push hl			;a379
	pop ix		;a37a
	push hl			;a37c
	push bc			;a37d
	ld a,(ix+002h)		;a37e   ; su X
	add a,008h		;a381   ; ocho medios caracteres; este no choca con el fondo
	cp 082h		;a383
	jp nc,tiro_acaba		;a385   ; se acaba
	ld b,a			;a388
	ld (ix+002h),a		;a389   ; su X
	jp tiro_pinta		;a38c
tiro_seis:
	push hl			;a38f
	pop ix		;a390
	push hl			;a392
	push bc			;a393
	ld a,(ix+002h)		;a394   ; su X
	add a,004h		;a397   ; cuatro medios caracteres; tampoco choca
	cp 082h		;a399
	jp nc,tiro_seis_acaba		;a39b   ; se acaban los tres
	ld b,a			;a39e
	ld (ix+002h),a		;a39f   ; su X
	ld a,(0885dh)		;a3a2   ; cuales de los tres tiros han dado ya
	bit 1,a		;a3a5   ; ha dado ya el del centro?
	jr nz,tiro_seis_abajo		;a3a7
	call pinta_centro		;a3a9   ; lo pinta
tiro_seis_abajo:
	ld a,(0885ch)		;a3ac   ; cuanto se han separado los tres tiros
	add a,008h		;a3af   ; se separan ocho lineas mas
	ld (0885ch),a		;a3b1   ; a cuanto se han separado los tres tiros
	cp 023h		;a3b4   ; hasta 34
	call nc,tope_separacion		;a3b6
	ld c,a			;a3b9
	ld a,(ix+001h)		;a3ba   ; su Y
	add a,c			;a3bd   ; el de abajo
	ld c,a			;a3be
	ld a,(0885dh)		;a3bf   ; cuales de los tres tiros han dado ya
	bit 0,a		;a3c2   ; ha dado ya?
	jr nz,tiro_seis_arriba		;a3c4
	call pinta_lado		;a3c6   ; lo pinta
tiro_seis_arriba:
	ld a,(0885ch)		;a3c9   ; cuanto se han separado los tres tiros
	ld c,a			;a3cc
	ld a,(ix+001h)		;a3cd   ; su Y
	sub c			;a3d0   ; el de arriba
	ld c,a			;a3d1
	ld a,(0885dh)		;a3d2   ; cuales de los tres tiros han dado ya
	bit 2,a		;a3d5   ; ha dado ya?
	jr nz,tiro_seis_todos		;a3d7
	call pinta_lado		;a3d9   ; lo pinta
tiro_seis_fin:
	pop bc			;a3dc
	pop hl			;a3dd
	ret			;a3de
tiro_seis_todos:
	bit 1,a		;a3df   ; han dado los tres: se acaba
	jp z,tiro_seis_fin		;a3e1
	bit 0,a		;a3e4
	jp z,tiro_seis_fin		;a3e6
	jr tiro_seis_acaba		;a3e9
pinta_centro:
	ld c,(ix+001h)		;a3eb   ; su Y
	ld l,(ix+003h)		;a3ee   ; su dibujo
	ld h,(ix+004h)		;a3f1   ; su dibujo
	push ix		;a3f4
	call v_pinta_dibujo		;a3f6
	pop ix		;a3f9
	ret			;a3fb
tope_separacion:
	ld a,022h		;a3fc
	ld (0885ch),a		;a3fe   ; a cuanto se han separado los tres tiros
	ret			;a401
tiro_seis_acaba:
	ld a,000h		;a402   ; sitio libre
	ld (ix+000h),a		;a404   ; su clase
	ld (0885dh),a		;a407   ; a cuales de los tres tiros han dado ya
	ld (0885ch),a		;a40a   ; a cuanto se han separado los tres tiros
	ld (09c77h),a		;a40d   ; ya se puede tirar otro triple
	pop bc			;a410
	pop hl			;a411
	ld a,000h		;a412
	ret			;a414
pinta_lado:
	ld b,(ix+002h)		;a415   ; su X
	ld l,(ix+003h)		;a418   ; su dibujo
	ld h,(ix+004h)		;a41b   ; su dibujo
	push ix		;a41e
	call v_pinta_dibujo		;a420
	pop ix		;a423
	ret			;a425
tiro_y_fondo:
	ld e,(ix+001h)		;a426   ; su Y
	ld d,(ix+002h)		;a429   ; su X
	ld b,002h		;a42c   ; un caracter por delante
	ld a,002h		;a42e   ; dos fichas de alto
	call choca_de_lado		;a430   ; hay una que mata?
	cp 001h		;a433
	jr z,tiro_choca		;a435
	ret			;a437   ; no
tiro_choca:
	ld hl,0cfdah		;a438   ; el sonido del tiro contra el fondo
	ld (0d09ah),hl		;a43b   ; a el dibujo o el sonido
	ld a,001h		;a43e   ; cuadros de espera entre notas
	ld (0bb87h),a		;a440   ; a los cuadros de espera entre notas
	ld (0d098h),a		;a443   ; canal B
	push ix		;a446
	call v_efecto		;a448   ; suena
	pop ix		;a44b
	pop iy		;a44d   ; tira la vuelta: el tiro se acaba
	jp tiro_acaba		;a44f

; ----------------------------------------------------------------------
; ===== LOS SOLITARIOS ===== HL, la ficha. Los 13 primeros bytes son sus variables y su cabecera; detras, sus pasos, de dos bytes:
; la direccion (1 arriba, 3 derecha, 5 abajo, 7 izquierda, como la palanca; 0 quieto), con el bit 7 si dispara y el 6 si dispara hacia
; la izquierda, y el dibujo. Devuelve 10 cuando ha terminado.
; ----------------------------------------------------------------------
solitario:
	push hl			;a452
	pop ix		;a453
	ld bc,0000dh		;a455   ; los pasos empiezan 13 bytes mas alla
	add hl,bc			;a458
	push hl			;a459
	pop iy		;a45a
	ld a,(ix+000h)		;a45c   ; 0: acaba de salir
	cp 000h		;a45f
	jr nz,solitario_paso		;a461
	ld a,(ix+003h)		;a463   ; su Y de salida
	res 0,a		;a466   ; siempre par, como la X
	ld (ix+007h),a		;a468   ; su Y
	ld a,(ix+004h)		;a46b   ; su X de salida
	res 0,a		;a46e
	ld (ix+008h),a		;a470   ; su X
	ld a,000h		;a473
	ld (ix+009h),a		;a475   ; primer paso
	ld (ix+001h),a		;a478   ; sin explotar
	ld (ix+00ch),a		;a47b   ; sin tiro
	ld a,0ffh		;a47e
	ld (ix+000h),a		;a480   ; ya esta en marcha
solitario_paso:
	ld a,(ix+001h)		;a483   ; su explosion
	cp 000h		;a486
	jp nz,solitario_explota		;a488   ; explotando
	ld b,(ix+009h)		;a48b   ; el paso que toca
	ld a,b			;a48e
	cp 000h		;a48f
	jp z,solitario_mueve		;a491   ; el primero
solitario_busca_paso:
	inc iy		;a494   ; dos bytes por paso
	inc iy		;a496
	djnz solitario_busca_paso		;a498
solitario_mueve:
	ld a,(iy+000h)		;a49a   ; la direccion
	res 7,a		;a49d   ; sin los bits del disparo
	res 6,a		;a49f
	ld b,(ix+008h)		;a4a1   ; su X
	ld c,(ix+007h)		;a4a4   ; su Y
	call mueve_en		;a4a7   ; lo mueve
	ld (ix+007h),c		;a4aa   ; su Y y su X
	ld (ix+008h),b		;a4ad   ; su X
	ld b,(iy+001h)		;a4b0   ; el dibujo
	ld hl,05cf8h		;a4b3   ; los dibujos de la fase
	nop			;a4b6
	ld a,b			;a4b7
	cp 000h		;a4b8
	jp z,solitario_pinta		;a4ba
	ld de,00093h		;a4bd   ; 147 bytes cada uno
solitario_dibujo:
	add hl,de			;a4c0
	djnz solitario_dibujo		;a4c1
solitario_pinta:
	ld b,(ix+008h)		;a4c3   ; su X
	push ix		;a4c6
	push iy		;a4c8
	call v_pinta_dibujo		;a4ca   ; lo pinta
	pop iy		;a4cd
	pop ix		;a4cf
	ld b,(ix+008h)		;a4d1   ; su X
	ld c,(ix+007h)		;a4d4   ; su Y
	ld de,(08854h)		;a4d7   ; la nave: Y y X
	ld a,004h		;a4db   ; la nave, cuatro medios caracteres de lado
	ld (0c2bdh),a		;a4dd   ; a el lado del segundo cuerpo
	ld a,005h		;a4e0   ; el enemigo, cinco
	call se_tocan		;a4e2   ; se tocan?
	jr nz,solitario_sigue		;a4e5
	ld a,001h		;a4e7   ; la nave explota
	ld (0885eh),a		;a4e9   ; a la nave ha chocado
	ld a,000h		;a4ec   ; y el enemigo desaparece
	ld (ix+000h),a		;a4ee   ; 0: acaba de salir
	ld a,00ah		;a4f1   ; ha terminado
	ret			;a4f3
solitario_sigue:
	call tiros_y_solitario		;a4f4   ; le ha dado un tiro?
	ld a,(ix+009h)		;a4f7   ; su paso
	inc a			;a4fa
	ld b,(ix+002h)		;a4fb   ; cuantos pasos tiene
	ld (ix+009h),a		;a4fe   ; su paso
	cp b			;a501
	jr nz,solitario_dispara		;a502   ; quedan pasos
	ld a,(ix+00ch)		;a504   ; hacia donde va su tiro
	cp 000h		;a507
	jp z,solitario_acaba		;a509   ; sin tiro en el aire: ha terminado
	ld a,00ah		;a50c   ; 10: solo queda el tiro
	ld (ix+001h),a		;a50e   ; su explosion
	jp tiro_enemigo		;a511
solitario_dispara:
	ld a,(ix+00ch)		;a514   ; hacia donde va su tiro
	cp 000h		;a517
	jp nz,tiro_enemigo		;a519   ; ya hay uno
	bit 7,(iy+000h)		;a51c   ; bit 7: en este paso tira
	ret z			;a520
	bit 6,(iy+000h)		;a521   ; bit 6: hacia que lado
	jr nz,solitario_dispara_izq		;a525
	ld a,002h		;a527   ; 2: a la derecha
	ld (ix+00ch),a		;a529   ; hacia donde va su tiro
	jr solitario_tiro_nuevo		;a52c
solitario_dispara_izq:
	ld a,001h		;a52e   ; 1: a la izquierda
	ld (ix+00ch),a		;a530   ; hacia donde va su tiro
solitario_tiro_nuevo:
	ld a,(ix+007h)		;a533   ; su Y
	add a,00ch		;a536   ; sale de su mitad
	ld (ix+00ah),a		;a538   ; la Y de su tiro
	ld a,(ix+008h)		;a53b   ; su X
	add a,003h		;a53e
	ld (ix+00bh),a		;a540   ; la X de su tiro
	ld hl,0cfadh		;a543   ; el sonido del tiro enemigo
	ld (0d09ah),hl		;a546   ; a el dibujo o el sonido
	ld a,001h		;a549   ; cuadros de espera entre notas
	ld (0bb87h),a		;a54b   ; a los cuadros de espera entre notas
	ld a,000h		;a54e   ; canal A
	ld (0d098h),a		;a550   ; a la fila, la linea o el canal
	push ix		;a553
	push iy		;a555
	call v_efecto		;a557   ; suena
	pop iy		;a55a
	pop ix		;a55c
tiro_enemigo:
	ld a,(ix+00ch)		;a55e   ; hacia donde va su tiro
	cp 001h		;a561
	jr nz,tiro_enemigo_derecha		;a563   ; a la derecha
	ld a,(ix+00bh)		;a565   ; la X de su tiro
	sub 004h		;a568   ; cuatro medios caracteres
	ld (ix+00bh),a		;a56a   ; la X de su tiro
	cp 03eh		;a56d
	jr nc,tiro_enemigo_pinta		;a56f   ; sigue en la ventana
tiro_enemigo_acaba:
	ld a,000h		;a571
	ld (ix+00ch),a		;a573   ; hacia donde va su tiro
	ld a,(ix+001h)		;a576   ; su explosion
	cp 00ah		;a579
	jp z,solitario_acaba		;a57b   ; y el que tiro ya no estaba
	ret			;a57e
tiro_enemigo_derecha:
	ld a,(ix+00bh)		;a57f   ; la X de su tiro
	add a,004h		;a582
	ld (ix+00bh),a		;a584   ; la X de su tiro
	cp 080h		;a587
	jr nc,tiro_enemigo_acaba		;a589   ; se sale
tiro_enemigo_pinta:
	ld b,(ix+00bh)		;a58b   ; la X de su tiro
	ld c,(ix+00ah)		;a58e   ; la Y de su tiro
	ld hl,096bch		;a591   ; el satelite, que tambien es el tiro enemigo
	push ix		;a594
	call v_pinta_dibujo		;a596   ; lo pinta
	pop ix		;a599
	ld d,(ix+00bh)		;a59b   ; la X de su tiro
	ld e,(ix+00ah)		;a59e   ; la Y de su tiro
	ld bc,(08854h)		;a5a1   ; la nave: Y y X
	inc c			;a5a5   ; la nave, cinco lineas mas abajo
	inc c			;a5a6
	inc c			;a5a7
	inc c			;a5a8
	inc c			;a5a9
	ld a,002h		;a5aa   ; dos medios caracteres de lado
	ld (0c2bdh),a		;a5ac   ; a el lado del segundo cuerpo
	ld a,004h		;a5af   ; y la nave, cuatro
	call se_tocan		;a5b1   ; se tocan?
	ret nz			;a5b4
	ld a,(0ab65h)		;a5b5   ; los satelites: 0 no hay, 2 a la vista, 1 puestos
	cp 001h		;a5b8   ; los satelites paran los tiros
	jr z,tiro_enemigo_gasta		;a5ba
	ld a,001h		;a5bc   ; sin ellos, la nave explota
	ld (0885eh),a		;a5be   ; a la nave ha chocado
tiro_enemigo_gasta:
	ld a,000h		;a5c1
	ld (ix+00ch),a		;a5c3   ; hacia donde va su tiro
	ret			;a5c6

; ----------------------------------------------------------------------
; Mueve un enemigo en una de las ocho direcciones de la palanca. C, la Y; B, la X; ficha +5 y +6, lo que avanza
; ----------------------------------------------------------------------
mueve_en:
	cp 000h		;a5c7
	ret z			;a5c9   ; quieto
	cp 001h		;a5ca
	jr z,mueve_arriba		;a5cc   ; 1, 2 y 8: hacia arriba
	cp 008h		;a5ce
	jr z,mueve_arriba		;a5d0
	cp 002h		;a5d2
	jr z,mueve_arriba		;a5d4
	cp 005h		;a5d6
	jr z,mueve_abajo		;a5d8   ; 4, 5 y 6: hacia abajo
	cp 004h		;a5da
	jr z,mueve_abajo		;a5dc
	cp 006h		;a5de
	jr z,mueve_abajo		;a5e0
	cp 003h		;a5e2
	jr z,mueve_derecha		;a5e4   ; 3: derecha
	jr mueve_izquierda		;a5e6   ; 7: izquierda
mueve_arriba:
	cp 008h		;a5e8
	call z,mueve_izquierda		;a5ea   ; 8: arriba y a la izquierda
	cp 002h		;a5ed
	call z,mueve_derecha		;a5ef   ; 2: arriba y a la derecha
	ld a,c			;a5f2
	ld c,(ix+005h)		;a5f3   ; lo que avanza en Y
	sub c			;a5f6
	ld c,a			;a5f7
	ret			;a5f8
mueve_abajo:
	cp 006h		;a5f9
	call z,mueve_izquierda		;a5fb   ; 6: abajo y a la izquierda
	cp 004h		;a5fe
	call z,mueve_derecha		;a600   ; 4: abajo y a la derecha
	ld a,(ix+005h)		;a603   ; lo que avanza en Y
	add a,c			;a606
	ld c,a			;a607
	ret			;a608
mueve_izquierda:
	ld a,b			;a609
	ld b,(ix+006h)		;a60a   ; lo que avanza en X
	sub b			;a60d
	ld b,a			;a60e
	ld a,064h		;a60f   ; para que no case con ninguna otra direccion
	ret			;a611
mueve_derecha:
	ld a,(ix+006h)		;a612   ; lo que avanza en X
	add a,b			;a615
	ld b,a			;a616
	ld a,064h		;a617   ; lo mismo
	ret			;a619
solitario_explota:
	ld a,(ix+001h)		;a61a   ; su explosion
	cp 00ah		;a61d
	jp z,tiro_enemigo		;a61f   ; solo queda su tiro
	cp 001h		;a622
	jr nz,solitario_explota_1		;a624
	inc a			;a626
	ld hl,05cf8h		;a627   ; el dibujo 0
	jp solitario_explota_paso		;a62a
solitario_explota_1:
	cp 002h		;a62d
	jr nz,solitario_explota_2		;a62f
	ld hl,05d8bh		;a631   ; el dibujo 1
	jp solitario_explota_paso		;a634
solitario_explota_2:
	cp 003h		;a637
	jr nz,solitario_explota_3		;a639
	ld hl,05e1eh		;a63b   ; el dibujo 2
	jp solitario_explota_paso		;a63e
solitario_explota_3:
	cp 004h		;a641
	jr nz,solitario_explota_fin		;a643
	ld hl,05eb1h		;a645   ; el dibujo 3
	ld a,(ix+00ch)		;a648   ; hacia donde va su tiro
	cp 000h		;a64b
	jp nz,solitario_deja_tiro		;a64d
	jr solitario_explota_paso		;a650
solitario_explota_fin:
	ld a,(ix+00ch)		;a652   ; hacia donde va su tiro
	cp 000h		;a655
	ld a,00ah		;a657
	ld (ix+001h),a		;a659   ; su explosion
	jp nz,tiro_enemigo		;a65c   ; aun hay un tiro suyo en el aire
	ld a,000h		;a65f
	ld (ix+000h),a		;a661   ; 0: acaba de salir
	ld a,00ah		;a664   ; ha terminado
	ret			;a666
solitario_deja_tiro:
	ld a,00ah		;a667
	ld (ix+001h),a		;a669   ; su explosion
	jr solitario_explota_pinta		;a66c
solitario_explota_paso:
	ld a,(ix+001h)		;a66e   ; su explosion
	inc a			;a671
	ld (ix+001h),a		;a672   ; su explosion
solitario_explota_pinta:
	ld b,(ix+008h)		;a675   ; su X
	ld c,(ix+007h)		;a678   ; su Y
	push ix		;a67b
	push iy		;a67d
	call v_pinta_dibujo		;a67f   ; lo pinta
	pop iy		;a682
	pop ix		;a684
	ld a,(ix+00ch)		;a686   ; hacia donde va su tiro
	cp 000h		;a689
	jp nz,tiro_enemigo		;a68b
	ld a,(ix+001h)		;a68e   ; su explosion
	ret			;a691
solitario_acaba:
	ld a,000h		;a692   ; la ficha queda lista para otra vez
	ld (ix+000h),a		;a694   ; 0: acaba de salir
	ld a,00ah		;a697   ; 10: que lo quiten de la lista
	ret			;a699

; ----------------------------------------------------------------------
; DATOS tirosPorMirar: Los que faltan
;   0xa69a..0xa69b  (1 bytes)
DATA_tirosPorMirar:
	defb 000h	; a69a

; ----------------------------------------------------------------------
; DATOS pTiroMirado: El que se mira
;   0xa69b..0xa69d  (2 bytes)
DATA_pTiroMirado:
	defb 000h,000h	; a69b

; ======================================================================
; CODIGO 0xa69d..0xa86e  (465 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los tiros contra un solitario. Solo mira los seis primeros de los ocho
; ----------------------------------------------------------------------
tiros_y_solitario:
	push bc			;a69d
	push hl			;a69e
	ld b,(ix+008h)		;a69f   ; su X
	ld c,(ix+007h)		;a6a2   ; su Y
	ld a,006h		;a6a5   ; seis
	ld (0a69ah),a		;a6a7   ; a los tiros que faltan por mirar
	ld hl,0fde8h		;a6aa   ; los tiros: ocho de cinco bytes
tiros_y_solitario_uno:
	ld a,(hl)			;a6ad
	ld (0a69bh),hl		;a6ae   ; a el tiro que se mira
	cp 000h		;a6b1
	jp z,tiros_y_solitario_salta		;a6b3   ; libre
	cp 006h		;a6b6
	jp z,triple_y_solitario		;a6b8   ; triple
	cp 007h		;a6bb
	jp z,triple_y_solitario		;a6bd   ; de la clase 7 no hay ninguno
	cp 005h		;a6c0
	jp z,doble_y_solitario		;a6c2   ; de la clase 5, tampoco
	cp 004h		;a6c5
	jp z,doble_y_solitario		;a6c7   ; doble
	inc hl			;a6ca
	ld e,(hl)			;a6cb   ; su Y
	inc hl			;a6cc
	ld d,(hl)			;a6cd   ; su X
	inc hl			;a6ce
	inc hl			;a6cf
	inc hl			;a6d0
	ld a,002h		;a6d1   ; dos medios caracteres de lado
	ld (0c2bdh),a		;a6d3   ; a el lado del segundo cuerpo
	ld a,006h		;a6d6   ; y el enemigo, seis
	push bc			;a6d8
	push hl			;a6d9
	call se_tocan		;a6da   ; se tocan?
	pop hl			;a6dd
	pop bc			;a6de
	jp z,solitario_dado		;a6df   ; si
	jp tiros_y_solitario_sig		;a6e2   ; no
tiros_y_solitario_salta:
	inc hl			;a6e5
	inc hl			;a6e6
	inc hl			;a6e7
	inc hl			;a6e8
	inc hl			;a6e9
tiros_y_solitario_sig:
	ld a,(0a69ah)		;a6ea   ; los tiros que faltan por mirar
	dec a			;a6ed
	ld (0a69ah),a		;a6ee   ; a los tiros que faltan por mirar
	jp nz,tiros_y_solitario_uno		;a6f1
	pop hl			;a6f4
	pop bc			;a6f5
	ret			;a6f6
solitario_dado:
	ld a,000h		;a6f7   ; el tiro se gasta
	ld hl,(0a69bh)		;a6f9   ; el tiro que se mira
	ld (hl),a			;a6fc
solitario_tocado:
	ld hl,0cfeeh		;a6fd   ; el sonido de la explosion
	ld (0d09ah),hl		;a700   ; a el dibujo o el sonido
	ld a,001h		;a703   ; cuadros de espera entre notas
	ld (0bb87h),a		;a705   ; a los cuadros de espera entre notas
	ld (0d098h),a		;a708   ; canal B
	push ix		;a70b
	push iy		;a70d
	call v_efecto		;a70f   ; suena
	pop iy		;a712
	pop ix		;a714
	ld a,001h		;a716
	ld (08864h),a		;a718   ; a hay puntos que sumar
	ld a,001h		;a71b   ; empieza a explotar
	ld (ix+001h),a		;a71d   ; su explosion
	pop hl			;a720
	pop bc			;a721
	ret			;a722
triple_y_solitario:
	inc hl			;a723
	ld e,(hl)			;a724
	inc hl			;a725
	ld d,(hl)			;a726
	inc hl			;a727
	inc hl			;a728
	inc hl			;a729
	ld a,002h		;a72a   ; dos medios caracteres de lado
	ld (0c2bdh),a		;a72c   ; a el lado del segundo cuerpo
	ld a,006h		;a72f   ; y el enemigo, seis
	push bc			;a731
	push de			;a732
	push hl			;a733
	call se_tocan		;a734   ; le da el del centro?
	pop hl			;a737
	pop de			;a738
	pop bc			;a739
	jp z,centro_da		;a73a   ; si
	ld a,(0885ch)		;a73d   ; cuanto se han separado los tres tiros
	add a,e			;a740   ; el de abajo
	ld e,a			;a741
	ld a,002h		;a742   ; dos
	ld (0c2bdh),a		;a744   ; a el lado del segundo cuerpo
	ld a,006h		;a747   ; seis
	push bc			;a749
	push hl			;a74a
	push de			;a74b
	call se_tocan		;a74c   ; le da?
	pop de			;a74f
	pop hl			;a750
	pop bc			;a751
	jp z,abajo_da		;a752   ; si
	push hl			;a755   ; el de arriba
	ld a,(0885ch)		;a756   ; cuanto se han separado los tres tiros
	ld l,a			;a759
	ld a,e			;a75a
	sub l			;a75b
	sub l			;a75c
	ld e,a			;a75d
	pop hl			;a75e
	ld a,002h		;a75f   ; dos
	ld (0c2bdh),a		;a761   ; a el lado del segundo cuerpo
	ld a,006h		;a764   ; seis
	push bc			;a766
	push hl			;a767
	call se_tocan		;a768   ; le da?
	pop hl			;a76b
	pop bc			;a76c
	jp z,arriba_da		;a76d   ; si
	jp tiros_y_solitario_sig		;a770   ; ninguno
centro_da:
	ld a,(0885dh)		;a773   ; cuales de los tres tiros han dado ya
	bit 1,a		;a776   ; la primera vez
	jr z,centro_da_si		;a778
	jp tiros_y_solitario_sig		;a77a   ; ese tiro ya se gasto
centro_da_si:
	set 1,a		;a77d
	ld (0885dh),a		;a77f   ; a cuales de los tres tiros han dado ya
	jp solitario_tocado		;a782
abajo_da:
	ld a,(0885dh)		;a785   ; cuales de los tres tiros han dado ya
	bit 0,a		;a788   ; la primera vez
	jr z,abajo_da_si		;a78a
	jp tiros_y_solitario_sig		;a78c   ; ese tiro ya se gasto
abajo_da_si:
	set 0,a		;a78f
	ld (0885dh),a		;a791   ; a cuales de los tres tiros han dado ya
	jp solitario_tocado		;a794
arriba_da:
	ld a,(0885dh)		;a797   ; cuales de los tres tiros han dado ya
	bit 2,a		;a79a   ; la primera vez
	jr z,arriba_da_si		;a79c
	jp tiros_y_solitario_sig		;a79e   ; ese tiro ya se gasto
arriba_da_si:
	set 2,a		;a7a1
	ld (0885dh),a		;a7a3   ; a cuales de los tres tiros han dado ya
	jp solitario_tocado		;a7a6
doble_y_solitario:
	inc hl			;a7a9
	ld e,(hl)			;a7aa
	inc hl			;a7ab
	ld d,(hl)			;a7ac
	inc hl			;a7ad
	inc hl			;a7ae
	inc hl			;a7af
	ld a,003h		;a7b0   ; tres medios caracteres de lado
	ld (0c2bdh),a		;a7b2   ; a el lado del segundo cuerpo
	ld a,006h		;a7b5   ; y el enemigo, seis
	push hl			;a7b7
	push bc			;a7b8
	call se_tocan		;a7b9   ; se tocan?
	pop bc			;a7bc
	pop hl			;a7bd
	jp z,solitario_tocado		;a7be   ; si, y el tiro doble no se gasta
	jp tiros_y_solitario_sig		;a7c1   ; no
solitarios:
	call sale_solitario		;a7c4   ; toca sacar otro?
	ld a,(0a882h)		;a7c7   ; cuantos solitarios hay en marcha
	cp 000h		;a7ca
	ret z			;a7cc   ; ninguno
	ld b,a			;a7cd
	ld ix,0a86eh		;a7ce   ; los solitarios en marcha
solitarios_uno:
	ld l,(ix+000h)		;a7d2   ; su ficha
	ld h,(ix+001h)		;a7d5   ; su explosion
	push ix		;a7d8
	push bc			;a7da
	call solitario		;a7db   ; lo mueve y lo pinta
	pop bc			;a7de
	pop ix		;a7df
	cp 00ah		;a7e1
	jp z,solitarios_quita		;a7e3   ; ha terminado
	inc ix		;a7e6
	inc ix		;a7e8
solitarios_sig:
	djnz solitarios_uno		;a7ea
	ret			;a7ec
solitarios_quita:
	xor a			;a7ed
	ld (ix+000h),a		;a7ee   ; 0: acaba de salir
	ld a,(0a882h)		;a7f1   ; cuantos solitarios hay en marcha
	dec a			;a7f4   ; uno menos
	ld (0a882h),a		;a7f5   ; a cuantos solitarios hay en marcha
	ret z			;a7f8   ; era el unico
	ld a,b			;a7f9
	dec a			;a7fa   ; cuantos hay detras en la lista
	ret z			;a7fb   ; era el ultimo
	push ix		;a7fc
solitarios_junta:
	ld c,(ix+002h)		;a7fe   ; los de detras, un sitio adelante
	ld (ix+000h),c		;a801   ; 0: acaba de salir
	ld c,(ix+003h)		;a804   ; su Y de salida
	ld (ix+001h),c		;a807   ; su explosion
	inc ix		;a80a
	inc ix		;a80c
	dec a			;a80e
	jp nz,solitarios_junta		;a80f
	pop ix		;a812
	jp solitarios_sig		;a814

; ----------------------------------------------------------------------
; Saca un solitario si la columna que entra es la suya. Tiene que ser esa justa: la lista va en orden y no se salta ninguno
; ----------------------------------------------------------------------
sale_solitario:
	ld hl,(0885fh)		;a817   ; la columna que entra por la derecha
	ld ix,(0a885h)		;a81a   ; la lista de columnas de los solitarios
	push ix		;a81e
	ld bc,035e8h		;a820   ; las listas van con 0x35E8 de menos
	add ix,bc		;a823
	pop bc			;a825
	ld e,(ix+000h)		;a826   ; la columna de su salida
	ld d,(ix+001h)		;a829
	ld a,h			;a82c
	cp d			;a82d
	ret nz			;a82e   ; no es
	ld a,l			;a82f
	cp e			;a830
	ret nz			;a831   ; no es
	inc bc			;a832   ; el siguiente de la lista
	inc bc			;a833
	push bc			;a834
	pop ix		;a835
	ld (0a885h),ix		;a837   ; a la lista de columnas de los solitarios
	push ix		;a83b
	pop hl			;a83d
	dec hl			;a83e
	dec hl			;a83f
	ld hl,(0a883h)		;a840   ; la lista de fichas de los solitarios
	push hl			;a843
	ld bc,035e8h		;a844
	add hl,bc			;a847
	ld e,(hl)			;a848   ; el puntero de su ficha
	inc hl			;a849
	ld d,(hl)			;a84a
	ex de,hl			;a84b
	add hl,bc			;a84c   ; tambien con 0x35E8 de menos
	ex de,hl			;a84d
	pop hl			;a84e
	inc hl			;a84f
	inc hl			;a850
	ld (0a883h),hl		;a851   ; a la lista de fichas de los solitarios
	ld a,(0a882h)		;a854   ; cuantos solitarios hay en marcha
	ld hl,0a86eh		;a857   ; los solitarios en marcha
	cp 000h		;a85a
	jr z,sale_solitario_apunta		;a85c   ; la lista de los que hay, vacia
	ld b,a			;a85e
sale_solitario_hueco:
	inc hl			;a85f
	inc hl			;a860
	djnz sale_solitario_hueco		;a861
sale_solitario_apunta:
	ld (hl),e			;a863   ; su ficha, al final de la lista
	inc hl			;a864
	ld (hl),d			;a865
	ld a,(0a882h)		;a866   ; cuantos solitarios hay en marcha
	inc a			;a869   ; uno mas
	ld (0a882h),a		;a86a   ; a cuantos solitarios hay en marcha
	ret			;a86d

; ----------------------------------------------------------------------
; DATOS enMarcha: Los solitarios en marcha: sitio para diez punteros
;   0xa86e..0xa882  (20 bytes)
DATA_enMarcha:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a86e  ................
	defb 000h,000h,000h,000h	; a87e

; ----------------------------------------------------------------------
; DATOS cuantosEnMarcha: Cuantos hay
;   0xa882..0xa883  (1 bytes)
DATA_cuantosEnMarcha:
	defb 000h	; a882

; ----------------------------------------------------------------------
; DATOS pSolitarios: Por donde van las dos listas de solitarios
;   0xa883..0xa887  (4 bytes)
DATA_pSolitarios:
	defb 0b4h,046h,0e6h,046h	; a883

; ----------------------------------------------------------------------
; DATOS vida: La vida: la columna en la que sale, su Y, su X y si esta a la
;   vista
;   0xa887..0xa88c  (5 bytes)

; ----------------------------------------------------------------------
; ===== LAS CAPSULAS ===== Cinco premios, cada uno en su columna de cada fase. Los cinco hacen lo mismo: salen por la derecha, van
; hacia la izquierda y se van en el borde izquierdo de la ventana. Al salir una, el sitio desde el que se sigue al perder una vida pasa a
; ser ese, aunque no se coja. Los numeros los cambian 0xAF05 y 0xAF9D en cada fase.
; ----------------------------------------------------------------------
DATA_vida:
	defb 0a0h,023h,000h,000h,000h	; a887

; ======================================================================
; CODIGO 0xa88c..0xa90d  (129 bytes)
; ======================================================================


premio_vida:
	ld a,(0a88bh)		;a88c   ; la vida esta a la vista
	cp 001h		;a88f
	jp z,premio_vida_mueve		;a891   ; ya ha salido
	ld hl,(0885fh)		;a894   ; la columna que entra por la derecha
	ld de,(0a887h)		;a897   ; la columna de la vida
	ld a,h			;a89b
	cp d			;a89c
	ret nz			;a89d   ; no es su columna
	ld a,l			;a89e
	cp e			;a89f
	ret nz			;a8a0   ; no es su columna
	ld hl,(0a887h)		;a8a1   ; la columna de la vida
	ld (09c67h),hl		;a8a4   ; a la columna desde la que se vuelve
	ld bc,00032h		;a8a7   ; de una lista a la otra hay 50 bytes
	ld hl,0460eh		;a8aa   ; las patrullas que toquen despues
	ld (09c69h),hl		;a8ad   ; a las patrullas, para volver: columnas
	add hl,bc			;a8b0
	ld (09c6bh),hl		;a8b1   ; a las patrullas, para volver: fichas
	ld hl,04690h		;a8b4   ; y los solitarios
	ld (09c6dh),hl		;a8b7   ; a los solitarios, para volver: columnas
	add hl,bc			;a8ba   ; los solitarios, 100 bytes mas alla
	add hl,bc			;a8bb
	ld (09c6fh),hl		;a8bc   ; a los solitarios, para volver: fichas
	ld hl,05a8ch		;a8bf   ; donde aparecera la nave
	ld (0b6ddh),hl		;a8c2   ; a donde aparece la nave: Y y X
	ld a,001h		;a8c5
	ld (0a88bh),a		;a8c7   ; a la vida esta a la vista
	ld a,078h		;a8ca   ; sale a esta altura
	ld (0a889h),a		;a8cc   ; a la vida: Y y X
	ld a,07ch		;a8cf   ; por la derecha
	ld (0a88ah),a		;a8d1   ; a la X de la vida
premio_vida_mueve:
	ld a,(0a88ah)		;a8d4   ; la X de la vida
	dec a			;a8d7   ; dos medios caracteres a la izquierda
	dec a			;a8d8
	ld (0a88ah),a		;a8d9   ; a la X de la vida
	cp 040h		;a8dc   ; sigue en la ventana?
	jp nc,premio_vida_pinta		;a8de
	ld a,000h		;a8e1   ; se va
	ld (0a88bh),a		;a8e3   ; a la vida esta a la vista
	ret			;a8e6
premio_vida_pinta:
	ld bc,(0a889h)		;a8e7   ; la vida: Y y X
	call capsula		;a8eb   ; la capsula
	ld de,(0a889h)		;a8ee   ; la vida: Y y X
	ld bc,(08854h)		;a8f2   ; la nave: Y y X
	ld a,004h		;a8f6   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;a8f8   ; a el lado del segundo cuerpo
	ld a,005h		;a8fb   ; la nave, cinco
	call se_tocan		;a8fd   ; se tocan?
	ret nz			;a900
	call suena_premio		;a901   ; suena
	call pon_vida		;a904   ; una vida mas
	ld a,000h		;a907
	ld (0a88bh),a		;a909   ; a la vida esta a la vista
	ret			;a90c

; ----------------------------------------------------------------------
; DATOS triple: El disparo triple: la columna en la que sale, su Y, su X y si
;   esta a la vista
;   0xa90d..0xa912  (5 bytes)
DATA_triple:
	defb 008h,023h,000h,000h,000h	; a90d

; ======================================================================
; CODIGO 0xa912..0xa9a8  (150 bytes)
; ======================================================================


premio_triple:
	ld a,(0a911h)		;a912   ; el disparo triple esta a la vista
	cp 001h		;a915
	jp z,premio_triple_mueve		;a917   ; ya ha salido
	ld hl,(0885fh)		;a91a   ; la columna que entra por la derecha
	ld de,(0a90dh)		;a91d   ; la columna del disparo triple
	ld a,h			;a921
	cp d			;a922
	ret nz			;a923   ; no es su columna
	ld a,l			;a924
	cp e			;a925
	ret nz			;a926   ; no es su columna
	ld hl,(0a90dh)		;a927   ; la columna del disparo triple
	ld bc,00022h		;a92a
	sbc hl,bc		;a92d   ; 34 columnas antes
	ld (09c67h),hl		;a92f   ; a la columna desde la que se vuelve
	ld bc,00032h		;a932
	ld hl,04606h		;a935   ; las patrullas que toquen despues
	ld (09c69h),hl		;a938   ; a las patrullas, para volver: columnas
	add hl,bc			;a93b
	ld (09c6bh),hl		;a93c   ; a las patrullas, para volver: fichas
	ld hl,04682h		;a93f   ; y los solitarios
	ld (09c6dh),hl		;a942   ; a los solitarios, para volver: columnas
	add hl,bc			;a945   ; los solitarios, 100 bytes mas alla
	add hl,bc			;a946
	ld (09c6fh),hl		;a947   ; a los solitarios, para volver: fichas
	ld hl,05068h		;a94a   ; donde aparecera la nave
	ld (0b6ddh),hl		;a94d   ; a donde aparece la nave: Y y X
	ld a,001h		;a950
	ld (0a911h),a		;a952   ; a el disparo triple esta a la vista
	ld a,050h		;a955   ; sale a esta altura
	ld (0a90fh),a		;a957   ; a el disparo triple: Y y X
	ld a,07ch		;a95a   ; por la derecha
	ld (0a910h),a		;a95c   ; a su X
premio_triple_mueve:
	ld a,(0a910h)		;a95f   ; su X
	dec a			;a962   ; dos medios caracteres a la izquierda
	dec a			;a963
	ld (0a910h),a		;a964   ; a su X
	cp 040h		;a967   ; sigue en la ventana?
	jp nc,premio_triple_pinta		;a969
	ld a,000h		;a96c   ; se va
	ld (0a911h),a		;a96e   ; a el disparo triple esta a la vista
	ret			;a971
premio_triple_pinta:
	ld bc,(0a90fh)		;a972   ; el disparo triple: Y y X
	call capsula		;a976   ; la capsula
	ld de,(0a90fh)		;a979   ; el disparo triple: Y y X
	ld bc,(08854h)		;a97d   ; la nave: Y y X
	ld a,004h		;a981   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;a983   ; a el lado del segundo cuerpo
	ld a,005h		;a986   ; la nave, cinco
	call se_tocan		;a988   ; se tocan?
	ret nz			;a98b
	call suena_premio		;a98c   ; suena
	ld hl,00d98h		;a98f   ; linea 152, columna 13
	ld de,07e26h		;a992   ; el icono del disparo triple
	ld bc,00618h		;a995   ; 24 lineas de 6 caracteres
	ld a,0a1h		;a998   ; amarillo
	call pinta_trozo		;a99a   ; cambia el icono
	ld a,002h		;a99d   ; el arma, la triple
	ld (08886h),a		;a99f   ; a el arma: 0 normal, 1 doble, 2 triple
	ld a,000h		;a9a2
	ld (0a911h),a		;a9a4   ; a el disparo triple esta a la vista
	ret			;a9a7

; ----------------------------------------------------------------------
; DATOS doble: El disparo doble: la columna en la que sale, su Y, su X y si
;   esta a la vista
;   0xa9a8..0xa9ad  (5 bytes)
DATA_doble:
	defb 0e6h,021h,000h,000h,000h	; a9a8

; ======================================================================
; CODIGO 0xa9ad..0xaa43  (150 bytes)
; ======================================================================


premio_doble:
	ld a,(0a9ach)		;a9ad   ; el disparo doble esta a la vista
	cp 001h		;a9b0
	jp z,premio_doble_mueve		;a9b2   ; ya ha salido
	ld hl,(0885fh)		;a9b5   ; la columna que entra por la derecha
	ld de,(0a9a8h)		;a9b8   ; la columna del disparo doble
	ld a,h			;a9bc
	cp d			;a9bd
	ret nz			;a9be   ; no es su columna
	ld a,l			;a9bf
	cp e			;a9c0
	ret nz			;a9c1   ; no es su columna
	ld hl,(0a9a8h)		;a9c2   ; la columna del disparo doble
	ld bc,00028h		;a9c5
	sbc hl,bc		;a9c8   ; 40 columnas antes
	ld (09c67h),hl		;a9ca   ; a la columna desde la que se vuelve
	ld bc,00032h		;a9cd
	ld hl,045f8h		;a9d0   ; las patrullas que toquen despues
	ld (09c69h),hl		;a9d3   ; a las patrullas, para volver: columnas
	add hl,bc			;a9d6
	ld (09c6bh),hl		;a9d7   ; a las patrullas, para volver: fichas
	ld hl,0466eh		;a9da   ; y los solitarios
	ld (09c6dh),hl		;a9dd   ; a los solitarios, para volver: columnas
	add hl,bc			;a9e0   ; los solitarios, 100 bytes mas alla
	add hl,bc			;a9e1
	ld (09c6fh),hl		;a9e2   ; a los solitarios, para volver: fichas
	ld hl,05c68h		;a9e5   ; donde aparecera la nave
	ld (0b6ddh),hl		;a9e8   ; a donde aparece la nave: Y y X
	ld a,001h		;a9eb
	ld (0a9ach),a		;a9ed   ; a el disparo doble esta a la vista
	ld a,078h		;a9f0   ; sale a esta altura
	ld (0a9aah),a		;a9f2   ; a el disparo doble: Y y X
	ld a,07ch		;a9f5   ; por la derecha
	ld (0a9abh),a		;a9f7   ; a su X
premio_doble_mueve:
	ld a,(0a9abh)		;a9fa   ; su X
	dec a			;a9fd   ; dos medios caracteres a la izquierda
	dec a			;a9fe
	ld (0a9abh),a		;a9ff   ; a su X
	cp 040h		;aa02   ; sigue en la ventana?
	jp nc,premio_doble_pinta		;aa04
	ld a,000h		;aa07   ; se va
	ld (0a9ach),a		;aa09   ; a el disparo doble esta a la vista
	ret			;aa0c
premio_doble_pinta:
	ld bc,(0a9aah)		;aa0d   ; el disparo doble: Y y X
	call capsula		;aa11   ; la capsula
	ld de,(0a9aah)		;aa14   ; el disparo doble: Y y X
	ld bc,(08854h)		;aa18   ; la nave: Y y X
	ld a,004h		;aa1c   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;aa1e   ; a el lado del segundo cuerpo
	ld a,005h		;aa21   ; la nave, cinco
	call se_tocan		;aa23   ; se tocan?
	ret nz			;aa26
	call suena_premio		;aa27   ; suena
	ld hl,00d98h		;aa2a   ; linea 152, columna 13
	ld de,07d94h		;aa2d   ; el icono del disparo doble
	ld bc,00618h		;aa30   ; 24 lineas de 6 caracteres
	ld a,0a1h		;aa33   ; amarillo
	call pinta_trozo		;aa35   ; cambia el icono
	ld a,001h		;aa38   ; el arma, la doble
	ld (08886h),a		;aa3a   ; a el arma: 0 normal, 1 doble, 2 triple
	ld a,000h		;aa3d
	ld (0a9ach),a		;aa3f   ; a el disparo doble esta a la vista
	ret			;aa42

; ----------------------------------------------------------------------
; DATOS velocidad: La velocidad: la columna en la que sale, su Y, su X y si
;   esta a la vista
;   0xaa43..0xaa48  (5 bytes)
DATA_velocidad:
	defb 070h,021h,000h,000h,000h	; aa43

; ======================================================================
; CODIGO 0xaa48..0xab15  (205 bytes)
; ======================================================================


premio_velocidad:
	ld a,(0aa47h)		;aa48   ; la velocidad esta a la vista
	cp 001h		;aa4b
	jp z,premio_velocidad_mueve		;aa4d   ; ya ha salido
	ld hl,(0885fh)		;aa50   ; la columna que entra por la derecha
	ld de,(0aa43h)		;aa53   ; la columna de la velocidad
	ld a,h			;aa57
	cp d			;aa58
	ret nz			;aa59   ; no es su columna
	ld a,l			;aa5a
	cp e			;aa5b
	ret nz			;aa5c   ; no es su columna
	ld hl,(0aa43h)		;aa5d   ; la columna de la velocidad
	ld bc,00022h		;aa60
	sbc hl,bc		;aa63   ; 34 columnas antes
	ld (09c67h),hl		;aa65   ; a la columna desde la que se vuelve
	ld bc,00032h		;aa68
	ld hl,045f2h		;aa6b   ; las patrullas que toquen despues
	ld (09c69h),hl		;aa6e   ; a las patrullas, para volver: columnas
	add hl,bc			;aa71
	ld (09c6bh),hl		;aa72   ; a las patrullas, para volver: fichas
	ld hl,04664h		;aa75   ; y los solitarios
	ld (09c6dh),hl		;aa78   ; a los solitarios, para volver: columnas
	add hl,bc			;aa7b   ; los solitarios, 100 bytes mas alla
	add hl,bc			;aa7c
	ld (09c6fh),hl		;aa7d   ; a los solitarios, para volver: fichas
	ld hl,05668h		;aa80   ; donde aparecera la nave
	ld (0b6ddh),hl		;aa83   ; a donde aparece la nave: Y y X
	ld a,001h		;aa86
	ld (0aa47h),a		;aa88   ; a la velocidad esta a la vista
	ld a,04ch		;aa8b   ; sale a esta altura
	ld (0aa45h),a		;aa8d   ; a la velocidad: Y y X
	ld a,07ch		;aa90   ; por la derecha
	ld (0aa46h),a		;aa92   ; a su X
premio_velocidad_mueve:
	ld a,(0aa46h)		;aa95   ; su X
	dec a			;aa98   ; hacia la izquierda; en la segunda fase la primera instruccion cambia
	dec a			;aa99
	ld (0aa46h),a		;aa9a   ; a su X
	cp 040h		;aa9d   ; sigue en la ventana?
	jp nc,premio_velocidad_pinta		;aa9f
	ld a,000h		;aaa2   ; se va
	ld (0aa47h),a		;aaa4   ; a la velocidad esta a la vista
	ret			;aaa7
premio_velocidad_pinta:
	ld bc,(0aa45h)		;aaa8   ; la velocidad: Y y X
	call capsula		;aaac   ; la capsula
	ld a,00fh		;aaaf
	ld (000afh),a		;aab1   ; escribe en la ROM: no hace nada
	ld de,(0aa45h)		;aab4   ; la velocidad: Y y X
	ld bc,(08854h)		;aab8   ; la nave: Y y X
	ld a,004h		;aabc   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;aabe   ; a el lado del segundo cuerpo
	ld a,005h		;aac1   ; la nave, cinco
	call se_tocan		;aac3   ; se tocan?
	ret nz			;aac6
	call suena_premio		;aac7   ; suena
	ld a,005h		;aaca   ; cinco lineas en vez de tres, dentro de las instrucciones del mando
	ld (0a142h),a		;aacc   ; escribe dentro de la instruccion de 0xA141
	ld (0a19bh),a		;aacf   ; y al bajar
	ld a,003h		;aad2   ; tres medios caracteres en vez de dos
	ld (0a1e8h),a		;aad4   ; escribe dentro de la instruccion de 0xA1E7
	ld (0a235h),a		;aad7   ; y al retroceder
	ld a,000h		;aada
	ld (0aa47h),a		;aadc   ; a la velocidad esta a la vista
	call cuadra_nave		;aadf   ; cuadra la Y y la X
premio_velocidad_fin:
	ret			;aae2

; ----------------------------------------------------------------------
; Lleva la nave a una X que da resto 2 al dividirla por 3 y a una Y que da resto 4 al dividirla por 5: con los pasos de la velocidad, 3 y
; 5, uno de los topes se compara por igualdad y hay que caer en el
; ----------------------------------------------------------------------
cuadra_nave:
	ld a,(08855h)		;aae3   ; la X de la nave
	ld c,003h		;aae6   ; entre 3
	call divide_byte		;aae8
	ld a,(0411ah)		;aaeb   ; el resto de la division
	cp 002h		;aaee
	jp z,cuadra_nave_y		;aaf0   ; ya esta
	ld a,(08855h)		;aaf3   ; la X de la nave
	inc a			;aaf6   ; o una mas y otra vez
	ld (08855h),a		;aaf7   ; a la X de la nave
	jp cuadra_nave		;aafa
cuadra_nave_y:
	ld a,(08854h)		;aafd   ; la nave: Y y X
	ld c,005h		;ab00   ; entre 5
	call divide_byte		;ab02
	ld a,(0411ah)		;ab05   ; el resto de la division
	cp 004h		;ab08
	ret z			;ab0a   ; ya esta
	ld a,(08854h)		;ab0b   ; la nave: Y y X
	inc a			;ab0e   ; o una mas y otra vez
	ld (08854h),a		;ab0f   ; a la nave: Y y X
	jp cuadra_nave_y		;ab12

; ----------------------------------------------------------------------
; DATOS giro: Que dibujo de la capsula toca
;   0xab15..0xab16  (1 bytes)
DATA_giro:
	defb 000h	; ab15

; ======================================================================
; CODIGO 0xab16..0xab61  (75 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La capsula gira: un dibujo en cada vuelta, 1, 2, 3, 2
; ----------------------------------------------------------------------
capsula:
	ld a,(0ab15h)		;ab16   ; el dibujo de la capsula: 0 a 3
	cp 000h		;ab19
	jp nz,capsula_1		;ab1b
	inc a			;ab1e
	ld (0ab15h),a		;ab1f   ; a el dibujo de la capsula: 0 a 3
	ld hl,09470h		;ab22   ; la capsula, primer dibujo
	jp capsula_pinta		;ab25
capsula_1:
	cp 001h		;ab28
	jp nz,capsula_2		;ab2a
	inc a			;ab2d
	ld (0ab15h),a		;ab2e   ; a el dibujo de la capsula: 0 a 3
	ld hl,09503h		;ab31   ; la capsula, segundo dibujo
	jp capsula_pinta		;ab34
capsula_2:
	cp 002h		;ab37
	jp nz,capsula_3		;ab39
	inc a			;ab3c
	ld (0ab15h),a		;ab3d   ; a el dibujo de la capsula: 0 a 3
	ld hl,09596h		;ab40   ; la capsula, tercer dibujo
	jp capsula_pinta		;ab43
capsula_3:
	ld a,000h		;ab46   ; y vuelta a empezar
	ld (0ab15h),a		;ab48   ; a el dibujo de la capsula: 0 a 3
	ld hl,09503h		;ab4b   ; la capsula, segundo dibujo
capsula_pinta:
	call v_pinta_dibujo		;ab4e   ; BC, donde
	ret			;ab51
suena_premio:
	ld hl,0d034h		;ab52   ; el sonido de coger una capsula
	ld (0d09ah),hl		;ab55   ; a el dibujo o el sonido
	ld a,002h		;ab58   ; canal C
	ld (0d098h),a		;ab5a   ; a la fila, la linea o el canal
	call v_efecto		;ab5d   ; suena
	ret			;ab60

; ----------------------------------------------------------------------
; DATOS satelites: La columna en la que salen, su Y, su X y en que estado
;   estan
;   0xab61..0xab66  (5 bytes)
DATA_satelites:
	defb 082h,022h,000h,000h,000h	; ab61

; ----------------------------------------------------------------------
; DATOS vuelta: La vuelta de los satelites, en direcciones de la palanca: 1,
;   1, 2, 3, 3, 4, 5, 5, 6, 7, 7 y 8, con un 0 delante
;   0xab66..0xab73  (13 bytes)
DATA_vuelta:
	defb 001h,001h,002h,003h,003h,004h,005h,005h,006h,007h,007h,008h,000h	; ab66  .............

; ----------------------------------------------------------------------
; DATOS posSatelites: La Y y la X de los tres
;   0xab73..0xab79  (6 bytes)
DATA_posSatelites:
	defb 000h,000h,000h,000h,000h,000h	; ab73

; ----------------------------------------------------------------------
; DATOS pasoSatelites: Por donde va cada uno en la vuelta
;   0xab79..0xab7c  (3 bytes)
DATA_pasoSatelites:
	defb 000h,000h,000h	; ab79

; ======================================================================
; CODIGO 0xab7c..0xad40  (452 bytes)
; ======================================================================


premio_satelites:
	ld a,(0ab65h)		;ab7c   ; los satelites: 0 no hay, 2 a la vista, 1 puestos
	cp 001h		;ab7f
	jp z,mueve_satelites		;ab81   ; ya los lleva
	cp 002h		;ab84
	jp z,premio_satelites_mueve		;ab86   ; la capsula esta a la vista
	ld hl,(0885fh)		;ab89   ; la columna que entra por la derecha
	ld de,(0ab61h)		;ab8c   ; la columna de los satelites
	ld a,h			;ab90
	cp d			;ab91
	ret nz			;ab92   ; no es su columna
	ld a,l			;ab93
	cp e			;ab94
	ret nz			;ab95   ; no es su columna
	ld hl,(0ab61h)		;ab96   ; la columna de los satelites
	ld bc,00028h		;ab99
	sbc hl,bc		;ab9c   ; 40 columnas antes
	ld (09c67h),hl		;ab9e   ; a la columna desde la que se vuelve
	ld bc,00032h		;aba1
	ld hl,045feh		;aba4   ; las patrullas que toquen despues
	ld (09c69h),hl		;aba7   ; a las patrullas, para volver: columnas
	add hl,bc			;abaa
	ld (09c6bh),hl		;abab   ; a las patrullas, para volver: fichas
	ld hl,0467ch		;abae   ; y los solitarios
	ld (09c6dh),hl		;abb1   ; a los solitarios, para volver: columnas
	add hl,bc			;abb4   ; los solitarios, 100 bytes mas alla
	add hl,bc			;abb5
	ld (09c6fh),hl		;abb6   ; a los solitarios, para volver: fichas
	ld hl,05668h		;abb9   ; donde aparecera la nave
	ld (0b6ddh),hl		;abbc   ; a donde aparece la nave: Y y X
	ld a,002h		;abbf
	ld (0ab65h),a		;abc1   ; a los satelites: 0 no hay, 2 a la vista, 1 puestos
	ld a,05ah		;abc4   ; sale a esta altura
	ld (0ab63h),a		;abc6   ; a los satelites: Y y X
	ld a,07ch		;abc9   ; por la derecha
	ld (0ab64h),a		;abcb   ; a su X
premio_satelites_mueve:
	ld a,(0ab64h)		;abce   ; su X
	dec a			;abd1   ; dos medios caracteres a la izquierda
	dec a			;abd2
	ld (0ab64h),a		;abd3   ; a su X
	cp 040h		;abd6   ; sigue en la ventana?
	jp nc,premio_satelites_pinta		;abd8
	ld a,000h		;abdb   ; se va
	ld (0ab65h),a		;abdd   ; a los satelites: 0 no hay, 2 a la vista, 1 puestos
	ret			;abe0
premio_satelites_pinta:
	ld bc,(0ab63h)		;abe1   ; los satelites: Y y X
	call capsula		;abe5   ; la capsula
	ld de,(0ab63h)		;abe8   ; los satelites: Y y X
	ld bc,(08854h)		;abec   ; la nave: Y y X
	ld a,004h		;abf0   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;abf2   ; a el lado del segundo cuerpo
	ld a,005h		;abf5   ; la nave, cinco
	call se_tocan		;abf7   ; se tocan?
	ret nz			;abfa
	call suena_premio		;abfb   ; suena
	ld a,001h		;abfe
	ld (0ab65h),a		;ac00   ; a los satelites: 0 no hay, 2 a la vista, 1 puestos
	call pone_satelites		;ac03   ; los pone alrededor de la nave
	jp mueve_satelites		;ac06   ; y los pinta
pone_satelites:
	ld ix,0ab73h		;ac09   ; los tres satelites: Y y X
	ld iy,0ab79h		;ac0d   ; por donde va cada satelite en la vuelta
	ld a,(08854h)		;ac11   ; la nave: Y y X
	add a,00ch		;ac14   ; el primero, 12 lineas mas abajo
	ld (ix+000h),a		;ac16   ; la Y del primero
	ld a,(08855h)		;ac19   ; la X de la nave
	sub 002h		;ac1c   ; y un caracter por delante
	ld (ix+001h),a		;ac1e   ; la X del primero
	ld b,(ix+001h)		;ac21   ; la X del primero
	ld c,(ix+000h)		;ac24   ; la Y del primero
	ld a,001h		;ac27   ; los otros, dando la vuelta: arriba
	call mueve_satelite		;ac29
	ld a,001h		;ac2c   ; otra vez
	call mueve_satelite		;ac2e
	ld a,002h		;ac31   ; arriba y derecha
	call mueve_satelite		;ac33
	ld a,003h		;ac36   ; derecha
	call mueve_satelite		;ac38
	ld (ix+002h),c		;ac3b   ; el segundo
	ld (ix+003h),b		;ac3e   ; la X del segundo
	ld a,003h		;ac41   ; derecha
	call mueve_satelite		;ac43
	ld a,004h		;ac46   ; abajo y derecha
	call mueve_satelite		;ac48
	ld a,005h		;ac4b   ; abajo
	call mueve_satelite		;ac4d
	ld a,005h		;ac50   ; otra vez
	call mueve_satelite		;ac52
	ld (ix+004h),c		;ac55   ; el tercero
	ld (ix+005h),b		;ac58   ; la X del tercero
	ld a,000h		;ac5b   ; cada uno, cuatro pasos por delante del anterior
	ld (iy+000h),a		;ac5d   ; la Y del primero
	ld a,004h		;ac60
	ld (iy+001h),a		;ac62   ; la X del primero
	ld a,008h		;ac65
	ld (iy+002h),a		;ac67   ; la Y del segundo
	ret			;ac6a
mueve_satelites:
	ld ix,0ab73h		;ac6b   ; los tres satelites: Y y X
	ld iy,0ab79h		;ac6f   ; por donde va cada satelite en la vuelta
	ld a,(iy+000h)		;ac73   ; la Y del primero
	call direccion_satelite		;ac76   ; B, la direccion que toca
	ld (iy+000h),a		;ac79   ; la Y del primero
	ld a,b			;ac7c
	ld c,(ix+000h)		;ac7d   ; la Y del primero
	ld b,(ix+001h)		;ac80   ; la X del primero
	call mueve_satelite		;ac83   ; se mueve
	ld (ix+000h),c		;ac86   ; la Y del primero
	ld (ix+001h),b		;ac89   ; la X del primero
	call pinta_satelite		;ac8c   ; y se pinta
	ld a,(iy+001h)		;ac8f   ; la X del primero
	call direccion_satelite		;ac92   ; el segundo
	ld (iy+001h),a		;ac95   ; la X del primero
	ld a,b			;ac98
	ld c,(ix+002h)		;ac99   ; la Y del segundo
	ld b,(ix+003h)		;ac9c   ; la X del segundo
	call mueve_satelite		;ac9f   ; se mueve
	ld (ix+002h),c		;aca2   ; la Y del segundo
	ld (ix+003h),b		;aca5   ; la X del segundo
	call pinta_satelite		;aca8   ; y se pinta
	ld a,(iy+002h)		;acab   ; la Y del segundo
	call direccion_satelite		;acae   ; el tercero
	ld (iy+002h),a		;acb1   ; la Y del segundo
	ld a,b			;acb4
	ld c,(ix+004h)		;acb5   ; la Y del tercero
	ld b,(ix+005h)		;acb8   ; la X del tercero
	call mueve_satelite		;acbb   ; se mueve
	ld (ix+004h),c		;acbe   ; la Y del tercero
	ld (ix+005h),b		;acc1   ; la X del tercero
	call pinta_satelite		;acc4   ; y se pinta
	ret			;acc7
direccion_satelite:
	inc a			;acc8
	cp 00dh		;acc9   ; la vuelta tiene doce pasos
	jp nz,direccion_satelite_lee		;accb
	ld a,001h		;acce   ; y se empieza otra vez en el primero
direccion_satelite_lee:
	ld b,a			;acd0
	ld hl,0ab66h		;acd1   ; la vuelta de los satelites
	dec hl			;acd4
direccion_satelite_busca:
	inc hl			;acd5
	djnz direccion_satelite_busca		;acd6
	ld b,(hl)			;acd8
	ret			;acd9
pinta_satelite:
	ld hl,096bch		;acda   ; el satelite, que tambien es el tiro enemigo
	push ix		;acdd
	push iy		;acdf
	call v_pinta_dibujo		;ace1   ; lo pinta
	pop iy		;ace4
	pop ix		;ace6
	ret			;ace8

; ----------------------------------------------------------------------
; Como 0xA5C7, con el paso fijo: 6 lineas y 2 medios caracteres
; ----------------------------------------------------------------------
mueve_satelite:
	cp 000h		;ace9
	ret z			;aceb
	cp 001h		;acec
	jp z,satelite_arriba		;acee   ; hacia arriba
	cp 008h		;acf1
	jp z,satelite_arriba		;acf3
	cp 002h		;acf6
	jp z,satelite_arriba		;acf8
	cp 005h		;acfb
	jp z,satelite_abajo		;acfd   ; hacia abajo
	cp 004h		;ad00
	jp z,satelite_abajo		;ad02
	cp 006h		;ad05
	jp z,satelite_abajo		;ad07
	cp 003h		;ad0a
	jp z,satelite_derecha		;ad0c   ; derecha
	jp satelite_izquierda		;ad0f   ; izquierda
satelite_arriba:
	cp 008h		;ad12
	call z,satelite_izquierda		;ad14   ; 8: y a la izquierda
	cp 002h		;ad17
	call z,satelite_derecha		;ad19   ; 2: y a la derecha
	ld a,c			;ad1c
	ld c,006h		;ad1d   ; seis lineas
	sub c			;ad1f
	ld c,a			;ad20
	ret			;ad21
satelite_abajo:
	cp 006h		;ad22
	call z,satelite_izquierda		;ad24   ; 6: y a la izquierda
	cp 004h		;ad27
	call z,satelite_derecha		;ad29   ; 4: y a la derecha
	ld a,006h		;ad2c   ; seis lineas
	add a,c			;ad2e
	ld c,a			;ad2f
	ret			;ad30
satelite_izquierda:
	ld a,b			;ad31
	ld b,002h		;ad32
	sub b			;ad34
	ld b,a			;ad35
	ld a,064h		;ad36   ; para que no case con ninguna otra direccion
	ret			;ad38
satelite_derecha:
	ld a,002h		;ad39
	add a,b			;ad3b
	ld b,a			;ad3c
	ld a,064h		;ad3d   ; lo mismo
	ret			;ad3f

; ----------------------------------------------------------------------
; DATOS guardianVar: La columna en la que sale, su Y, su X, en que estado esta
;   y los tiros que lleva
;   0xad40..0xad46  (6 bytes)

; ----------------------------------------------------------------------
; ===== EL GUARDIAN ===== Al final de la primera fase y en medio de la segunda. Hay que darle 18 tiros normales mientras viene. Si
; llega al borde izquierdo de la ventana se va y ya no vuelve.
; ----------------------------------------------------------------------
DATA_guardianVar:
	defb 05ch,024h,000h,000h,000h,000h	; ad40

; ======================================================================
; CODIGO 0xad46..0xae86  (320 bytes)
; ======================================================================


guardian:
	ld a,(0ad44h)		;ad46   ; el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	cp 001h		;ad49
	jp z,guardian_viene		;ad4b   ; viene
	cp 00ah		;ad4e
	jp z,guardian_se_va		;ad50   ; vencido: se va
	cp 00fh		;ad53
	jp z,nave_se_marcha		;ad55   ; ya se ha ido: la nave se marcha
	ld hl,(0885fh)		;ad58   ; la columna que entra por la derecha
	ld de,(0ad40h)		;ad5b   ; la columna del guardian
	ld a,h			;ad5f
	cp d			;ad60
	ret nz			;ad61   ; no es su columna
	ld a,l			;ad62
	cp e			;ad63
	ret nz			;ad64   ; no es su columna
	ld a,000h		;ad65
	ld (0ad45h),a		;ad67   ; a los tiros que lleva
	ld a,001h		;ad6a
	ld (0ad44h),a		;ad6c   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ld a,06bh		;ad6f   ; sale a esta altura
	ld (0ad42h),a		;ad71   ; a el guardian: Y y X
	ld a,07ch		;ad74   ; por la derecha
	ld (0ad43h),a		;ad76   ; a la X del guardian
guardian_viene:
	ld a,(0ad43h)		;ad79   ; la X del guardian
	dec a			;ad7c   ; medio caracter por vuelta
	ld (0ad43h),a		;ad7d   ; a la X del guardian
	cp 040h		;ad80   ; sigue en la ventana?
	jp nc,guardian_mira		;ad82
	ld a,000h		;ad85   ; se escapa
	ld (0ad44h),a		;ad87   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ret			;ad8a
guardian_mira:
	ld de,(0ad42h)		;ad8b   ; el guardian: Y y X
	ld bc,(08854h)		;ad8f   ; la nave: Y y X
	ld a,004h		;ad93   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;ad95   ; a el lado del segundo cuerpo
	ld a,005h		;ad98   ; la nave, cinco
	call se_tocan		;ad9a   ; se tocan?
	jp z,guardian_mata		;ad9d
	call tiros_y_guardian		;ada0   ; le han dado?
	ld bc,(0ad42h)		;ada3   ; el guardian: Y y X
	ld hl,09728h		;ada7   ; el guardian
	call v_pinta_dibujo		;adaa   ; lo pinta
	ret			;adad
guardian_mata:
	ld a,001h		;adae
	ld (0885eh),a		;adb0   ; a la nave ha chocado
	ld a,000h		;adb3
	ld (0ad44h),a		;adb5   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ret			;adb8

; ----------------------------------------------------------------------
; Los tiros contra el guardian: solo cuentan los normales
; ----------------------------------------------------------------------
tiros_y_guardian:
	ld a,006h		;adb9   ; los seis primeros
	ld (0a69ah),a		;adbb   ; a los tiros que faltan por mirar
	ld bc,(0ad42h)		;adbe   ; el guardian: Y y X
	ld hl,0fde8h		;adc2   ; los tiros: ocho de cinco bytes
tiros_y_guardian_uno:
	ld a,(hl)			;adc5
	ld (0a69bh),hl		;adc6   ; a el tiro que se mira
	cp 000h		;adc9
	jp z,tiros_y_guardian_salta		;adcb   ; libre
	cp 006h		;adce
	jp z,tiros_y_guardian_salta		;add0   ; los triples no le hacen nada
	cp 007h		;add3
	jp z,tiros_y_guardian_salta		;add5   ; ni esta clase, que no se usa
	cp 005h		;add8
	jp z,tiros_y_guardian_salta		;adda   ; ni esta
	cp 004h		;addd
	jp z,tiros_y_guardian_salta		;addf   ; ni los dobles
	inc hl			;ade2
	ld e,(hl)			;ade3   ; su Y
	inc hl			;ade4
	ld d,(hl)			;ade5   ; su X
	inc hl			;ade6
	inc hl			;ade7
	inc hl			;ade8
	ld a,004h		;ade9   ; cuatro medios caracteres de lado
	ld (0c2bdh),a		;adeb   ; a el lado del segundo cuerpo
	ld a,006h		;adee   ; y el guardian, seis
	push bc			;adf0
	push hl			;adf1
	call se_tocan		;adf2   ; se tocan?
	pop hl			;adf5
	pop bc			;adf6
	jp z,guardian_dado		;adf7   ; si
	jp tiros_y_guardian_sig		;adfa
tiros_y_guardian_salta:
	inc hl			;adfd
	inc hl			;adfe
	inc hl			;adff
	inc hl			;ae00
	inc hl			;ae01
tiros_y_guardian_sig:
	ld a,(0a69ah)		;ae02   ; los tiros que faltan por mirar
	dec a			;ae05
	ld (0a69ah),a		;ae06   ; a los tiros que faltan por mirar
	jp nz,tiros_y_guardian_uno		;ae09
	ret			;ae0c
guardian_dado:
	ld hl,(0a69bh)		;ae0d   ; el tiro que se mira
	xor a			;ae10   ; el tiro se gasta
	ld (hl),a			;ae11
	ld a,(0ad45h)		;ae12   ; los tiros que lleva
	inc a			;ae15
	ld (0ad45h),a		;ae16   ; a los tiros que lleva
	cp 012h		;ae19   ; 18
	ret nz			;ae1b   ; aun aguanta
	ld a,001h		;ae1c
	ld (09c71h),a		;ae1e   ; el fondo se para
	ld a,00ah		;ae21   ; 10
	ld (0b03ch),a		;ae23   ; a una variable que no lee nadie
	ld (0b6e3h),a		;ae26   ; sin teclado
	ld (0ad44h),a		;ae29   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
guardian_se_va:
	ld bc,(0ad42h)		;ae2c   ; el guardian: Y y X
	ld a,b			;ae30
	inc a			;ae31   ; y el guardian retrocede
	inc a			;ae32
	cp 082h		;ae33
	jp z,guardian_fuera		;ae35   ; hasta salirse
	cp 083h		;ae38
	jp z,guardian_fuera		;ae3a
	ld (0ad43h),a		;ae3d   ; a la X del guardian
	ld b,a			;ae40
	ld hl,09728h		;ae41   ; el guardian
	call v_pinta_dibujo		;ae44   ; lo pinta
	ret			;ae47
guardian_fuera:
	ld a,(0b6e7h)		;ae48   ; la fase, desde 0
	cp 001h		;ae4b
	jp z,sigue_fase2		;ae4d   ; en la segunda fase, se sigue
	ld a,00fh		;ae50   ; en la primera, la nave se marcha
	ld (0ad44h),a		;ae52   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
nave_se_marcha:
	ld a,(08855h)		;ae55   ; la X de la nave
	inc a			;ae58   ; medio caracter por vuelta
	cp 082h		;ae59
	jp z,acaba_fase1		;ae5b   ; ya esta fuera
	ld (08855h),a		;ae5e   ; a la X de la nave
	ret			;ae61

; ----------------------------------------------------------------------
; ===== EL FINAL DE LA PRIMERA FASE ===== La clave de la segunda, en dos lineas. LABERINTOH se escribe al reves
; ----------------------------------------------------------------------
acaba_fase1:
	ld hl,0dea8h		;ae62   ; la ventana, 104 lineas de 29 bytes
	ld bc,00bc8h		;ae65   ; 104 x 29 bytes
	call llena		;ae68   ; la ventana, vacia
	call v_vuelca_ventana		;ae6b
	ld a,000h		;ae6e
	ld (0b03ch),a		;ae70   ; a una variable que no lee nadie
	ld (0b6e3h),a		;ae73   ; a 10: no se mira el teclado
	ld (09c71h),a		;ae76   ; a el fondo esta parado
	ld a,006h		;ae79   ; fila 6
	ld (04102h),a		;ae7b   ; a fila del cursor
	ld a,006h		;ae7e   ; columna 6
	ld (04103h),a		;ae80   ; a columna del cursor
	call imprime_texto		;ae83

; ----------------------------------------------------------------------
; DATOS t_clave1: LA CLAVE DE ACCESO A
;   0xae86..0xae9b  (21 bytes)
DATA_t_clave1:
	defb 04ch,041h,020h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h	; ae86  LA CLAVE DE ACCE
	defb 053h,04fh,020h,041h,000h	; ae96

; ======================================================================
; CODIGO 0xae9b..0xaea8  (13 bytes)
; ======================================================================


acaba_fase1_2:
	ld a,008h		;ae9b   ; fila 8
	ld (04102h),a		;ae9d   ; a fila del cursor
	ld a,006h		;aea0   ; columna 6
	ld (04103h),a		;aea2   ; a columna del cursor
	call imprime_texto		;aea5

; ----------------------------------------------------------------------
; DATOS t_clave2: HOTNIREBAL ES-26719-
;   0xaea8..0xaebd  (21 bytes)
DATA_t_clave2:
	defb 048h,04fh,054h,04eh,049h,052h,045h,042h,041h,04ch,020h,045h,053h,02dh,032h,036h	; aea8  HOTNIREBAL ES-26
	defb 037h,031h,039h,02dh,000h	; aeb8

; ======================================================================
; CODIGO 0xaebd..0xb03c  (383 bytes)
; ======================================================================


acaba_fase1_espera:
	ld a,000h		;aebd
	ld (0ad44h),a		;aebf   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ld a,0ffh		;aec2   ; 255 pausas
	call pausa		;aec4
	ld a,028h		;aec7   ; el jr de 0xD7DC, como estaba
	ld (0d7dch),a		;aec9
	call espera_tecla_lib		;aecc   ; espera una tecla
	call espera_tecla_lib		;aecf   ; y otra
	jp al_menu		;aed2   ; al menu

; ----------------------------------------------------------------------
; Vencido el guardian de la segunda fase. Lo que se cambia aqui es el sitio de volver: la columna 0x2204
; ----------------------------------------------------------------------
sigue_fase2:
	ld hl,045fah		;aed5   ; las patrullas que toquen despues
	ld (09c69h),hl		;aed8   ; a las patrullas, para volver: columnas
	ld hl,0462ch		;aedb
	ld (09c6bh),hl		;aede   ; a las patrullas, para volver: fichas
	ld hl,04666h		;aee1   ; y los solitarios
	ld (09c6dh),hl		;aee4   ; a los solitarios, para volver: columnas
	ld hl,046cah		;aee7
	ld (09c6fh),hl		;aeea   ; a los solitarios, para volver: fichas
	ld hl,02204h		;aeed
	ld (09c67h),hl		;aef0   ; a la columna desde la que se vuelve
	ld a,000h		;aef3   ; la vuelta de siempre
	ld (0ad44h),a		;aef5   ; a el guardian: 0 no hay, 1 viene, 10 se va, 15 la nave se marcha
	ld (0b03ch),a		;aef8   ; a una variable que no lee nadie
	ld (0b6e3h),a		;aefb   ; a 10: no se mira el teclado
	ld (09c71h),a		;aefe   ; a el fondo esta parado
	ld (0b6dfh),a		;af01   ; y desde aqui, con estrellas
	ret			;af04

; ----------------------------------------------------------------------
; ===== LOS NUMEROS DE CADA FASE ===== Las columnas de los premios y las listas desde las que se sigue, escritos dentro de sus rutinas.
; Los de la primera ya estan puestos en la cinta; por eso no se puede volver a ella sin cargarlo todo.
; ----------------------------------------------------------------------
numeros_fase2:
	xor a			;af05
	ld (0aa98h),a		;af06   ; un nop donde habia un dec a: la capsula de velocidad va a la mitad de paso
	ld a,078h		;af09   ; la nave empieza a esta altura
	ld (09e3fh),a		;af0b   ; escribe dentro de la instruccion de 0x9E3E
	ld hl,045f2h		;af0e   ; la vida: patrullas
	ld (0a8abh),hl		;af11   ; escribe dentro de la instruccion de 0xA8AA
	ld hl,0465ch		;af14   ; y solitarios
	ld (0a8b5h),hl		;af17   ; escribe dentro de la instruccion de 0xA8B4
	ld hl,02144h		;af1a   ; y su columna
	ld (0a887h),hl		;af1d   ; a la columna de la vida
	ld hl,04614h		;af20   ; el disparo triple: patrullas
	ld (0a936h),hl		;af23   ; escribe dentro de la instruccion de 0xA935
	ld hl,04692h		;af26   ; y solitarios
	ld (0a940h),hl		;af29   ; escribe dentro de la instruccion de 0xA93F
	ld hl,023abh		;af2c   ; y su columna
	ld (0a90dh),hl		;af2f   ; a la columna del disparo triple
	ld a,050h		;af32   ; donde aparecera la nave
	ld (0a94bh),a		;af34   ; escribe dentro de la instruccion de 0xA94A
	ld a,060h		;af37   ; y a que altura
	ld (0a94ch),a		;af39   ; escribe dentro de la instruccion de 0xA94A
	ld (0a956h),a		;af3c   ; y la capsula
	ld hl,04600h		;af3f   ; el disparo doble: patrullas
	ld (0a9d1h),hl		;af42   ; escribe dentro de la instruccion de 0xA9D0
	ld hl,04678h		;af45   ; y solitarios
	ld (0a9dbh),hl		;af48   ; escribe dentro de la instruccion de 0xA9DA
	ld hl,02272h		;af4b   ; y su columna
	ld (0a9a8h),hl		;af4e   ; a la columna del disparo doble
	ld hl,045f6h		;af51   ; la velocidad: patrullas
	ld (0aa6ch),hl		;af54   ; escribe dentro de la instruccion de 0xAA6B
	ld hl,04660h		;af57   ; y solitarios
	ld (0aa76h),hl		;af5a   ; escribe dentro de la instruccion de 0xAA75
	ld hl,021b6h		;af5d   ; y su columna
	ld (0aa43h),hl		;af60   ; a la columna de la velocidad
	ld a,05ch		;af63   ; donde aparecera la nave: Y
	ld (0aa81h),a		;af65   ; escribe dentro de la instruccion de 0xAA80
	ld a,05bh		;af68   ; X
	ld (0aa82h),a		;af6a   ; escribe dentro de la instruccion de 0xAA80
	ld a,08ch		;af6d   ; la altura de la capsula de velocidad
	ld (0aa8ch),a		;af6f   ; escribe dentro de la instruccion de 0xAA8B
	ld (0a8c0h),a		;af72   ; donde aparecera la nave tras la vida
	ld hl,0460ch		;af75   ; los satelites: patrullas
	ld (0aba5h),hl		;af78   ; escribe dentro de la instruccion de 0xABA4
	ld hl,04684h		;af7b   ; y solitarios
	ld (0abafh),hl		;af7e   ; escribe dentro de la instruccion de 0xABAE
	ld hl,02337h		;af81   ; y su columna
	ld (0ab61h),hl		;af84   ; a la columna de los satelites
	ld a,06eh		;af87   ; la altura de la capsula de la vida
	ld (0a8cbh),a		;af89   ; escribe dentro de la instruccion de 0xA8CA
	ld a,001h		;af8c   ; segunda fase
	ld (0b6e7h),a		;af8e   ; a la fase, desde 0
	ld hl,021ffh		;af91   ; la columna del guardian
	ld (0ad40h),hl		;af94   ; a la columna del guardian
	ld a,0a1h		;af97   ; la ventana, amarilla
	ld (0c358h),a		;af99   ; a el color de la ficha 0, que es el de la ventana
	ret			;af9c
numeros_fase3:
	xor a			;af9d
	ld (0ad41h),a		;af9e   ; el guardian, en una columna que no existe
	ld a,03dh		;afa1   ; el dec a, otra vez en su sitio
	ld (0aa98h),a		;afa3   ; escribe dentro de la instruccion de 0xAA98
	ld a,061h		;afa6   ; la nave empieza a esta altura
	ld (09e3fh),a		;afa8   ; escribe dentro de la instruccion de 0x9E3E
	ld hl,04616h		;afab   ; la vida: patrullas
	ld (0a8abh),hl		;afae   ; escribe dentro de la instruccion de 0xA8AA
	ld hl,0468eh		;afb1   ; y solitarios
	ld (0a8b5h),hl		;afb4   ; escribe dentro de la instruccion de 0xA8B4
	ld hl,02404h		;afb7   ; y su columna
	ld (0a887h),hl		;afba   ; a la columna de la vida
	ld hl,0460ch		;afbd   ; el disparo triple: patrullas
	ld (0a936h),hl		;afc0   ; escribe dentro de la instruccion de 0xA935
	ld hl,04678h		;afc3   ; y solitarios
	ld (0a940h),hl		;afc6   ; escribe dentro de la instruccion de 0xA93F
	ld hl,02334h		;afc9   ; y su columna
	ld (0a90dh),hl		;afcc   ; a la columna del disparo triple
	ld a,04ah		;afcf   ; donde aparecera la nave
	ld (0a94bh),a		;afd1   ; escribe dentro de la instruccion de 0xA94A
	ld a,059h		;afd4   ; y a que altura
	ld (0a94ch),a		;afd6   ; escribe dentro de la instruccion de 0xA94A
	ld (0a956h),a		;afd9   ; y la capsula
	ld hl,045fch		;afdc   ; el disparo doble: patrullas
	ld (0a9d1h),hl		;afdf   ; escribe dentro de la instruccion de 0xA9D0
	ld hl,04664h		;afe2   ; y solitarios
	ld (0a9dbh),hl		;afe5   ; escribe dentro de la instruccion de 0xA9DA
	ld hl,02200h		;afe8   ; y su columna
	ld (0a9a8h),hl		;afeb   ; a la columna del disparo doble
	ld a,050h		;afee   ; donde aparecera la nave: Y
	ld (0a9e6h),a		;aff0   ; escribe dentro de la instruccion de 0xA9E5
	ld a,059h		;aff3   ; X
	ld (0a9e7h),a		;aff5   ; escribe dentro de la instruccion de 0xA9E5
	ld hl,045f6h		;aff8   ; la velocidad: patrullas
	ld (0aa6ch),hl		;affb   ; escribe dentro de la instruccion de 0xAA6B
	ld hl,0465eh		;affe   ; y solitarios
	ld (0aa76h),hl		;b001   ; escribe dentro de la instruccion de 0xAA75
	ld hl,02190h		;b004   ; y su columna
	ld (0aa43h),hl		;b007   ; a la columna de la velocidad
	ld a,050h		;b00a   ; donde aparecera la nave: Y
	ld (0aa81h),a		;b00c   ; escribe dentro de la instruccion de 0xAA80
	ld a,059h		;b00f   ; X
	ld (0aa82h),a		;b011   ; escribe dentro de la instruccion de 0xAA80
	ld (0aa8ch),a		;b014   ; la altura de la capsula
	ld hl,04606h		;b017   ; los satelites: patrullas
	ld (0aba5h),hl		;b01a   ; escribe dentro de la instruccion de 0xABA4
	ld hl,04670h		;b01d   ; y solitarios
	ld (0abafh),hl		;b020   ; escribe dentro de la instruccion de 0xABAE
	ld hl,022a8h		;b023   ; y su columna
	ld (0ab61h),hl		;b026   ; a la columna de los satelites
	ld a,05ah		;b029   ; la altura del disparo doble
	ld (0a9f1h),a		;b02b   ; escribe dentro de la instruccion de 0xA9F0
	ld (0a8c0h),a		;b02e   ; donde aparecera la nave tras la vida
	ld a,002h		;b031   ; tercera fase
	ld (0b6e7h),a		;b033   ; a la fase, desde 0
	ld a,0f1h		;b036   ; la ventana, blanca
	ld (0c358h),a		;b038   ; a el color de la ficha 0, que es el de la ventana
	ret			;b03b

; ----------------------------------------------------------------------
; DATOS sinLector_b03c: La escriben cinco rutinas y no la mira nadie
;   0xb03c..0xb03d  (1 bytes)
DATA_sinLector_b03c:
	defb 000h	; b03c

; ----------------------------------------------------------------------
; DATOS puntos: Los puntos, entre diez
;   0xb03d..0xb03f  (2 bytes)
DATA_puntos:
	defb 000h,000h	; b03d

; ======================================================================
; CODIGO 0xb03f..0xb136  (247 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS PUNTOS ===== Cincuenta por enemigo; en el marcador, el 0 del final es fijo
; ----------------------------------------------------------------------
suma_puntos:
	ld hl,(0b03dh)		;b03f   ; los puntos
	ld b,005h		;b042   ; cinco
suma_puntos_uno:
	inc hl			;b044
	djnz suma_puntos_uno		;b045
	ld (0b03dh),hl		;b047   ; a los puntos
	ld a,000h		;b04a
	ld (08864h),a		;b04c   ; a hay puntos que sumar
pinta_puntos:
	ld a,015h		;b04f   ; fila 21
	ld (04102h),a		;b051   ; a fila del cursor
	ld a,002h		;b054   ; columna 2
	ld (04103h),a		;b056   ; a columna del cursor
	ld a,001h		;b059   ; con los ceros de delante
	ld (0d1b1h),a		;b05b   ; a los ceros de delante
	ld hl,(0b03dh)		;b05e   ; los puntos
	call imprime_numero		;b061
	ret			;b064

; ----------------------------------------------------------------------
; ===== LA ENTRADA EN SANMULOC ===== En la columna 0x2334 de la primera fase la nave va sola hasta salirse: 120.000 puntos y pantalla nueva
; ----------------------------------------------------------------------
entra_en_sanmuloc:
	ld a,(0b6e7h)		;b065   ; la fase, desde 0
	cp 000h		;b068
	ret nz			;b06a   ; solo en la primera fase
	ld hl,(0885fh)		;b06b   ; la columna que entra por la derecha
	ld a,h			;b06e
	cp 023h		;b06f
	ret nz			;b071   ; no es esta columna
	ld a,l			;b072
	cp 034h		;b073
	ret nz			;b075   ; ni esta
	ld a,001h		;b076   ; el fondo, quieto
	ld (09c71h),a		;b078   ; a el fondo esta parado
	ld a,00ah		;b07b
	ld (0b03ch),a		;b07d   ; a una variable que no lee nadie
	ld hl,(0b03dh)		;b080   ; los puntos
	ld bc,02ee0h		;b083   ; 12.000, que con el 0 del marcador son 120.000
	add hl,bc			;b086
	ld (0b03dh),hl		;b087   ; a los puntos
	call pinta_puntos		;b08a
sanmuloc_centra:
	ld hl,(09c7ah)		;b08d   ; el dibujo de la nave
	ld bc,(08854h)		;b090   ; la nave: Y y X
	call v_pinta_dibujo		;b094   ; la nave
	call v_vuelca_ventana		;b097   ; a la pantalla
	call v_quita_dibujos		;b09a   ; y quitada
	ld a,(08854h)		;b09d   ; la nave: Y y X
	cp 078h		;b0a0   ; hasta la linea 0x78
	jp c,sanmuloc_baja		;b0a2
	sub 004h		;b0a5   ; subiendo
	ld (08854h),a		;b0a7   ; a la nave: Y y X
	cp 078h		;b0aa
	jp nc,sanmuloc_centra		;b0ac
	ld a,078h		;b0af   ; justo
	ld (08854h),a		;b0b1   ; a la nave: Y y X
	jp sanmuloc_avanza		;b0b4
sanmuloc_baja:
	add a,004h		;b0b7   ; o bajando
	ld (08854h),a		;b0b9   ; a la nave: Y y X
	cp 078h		;b0bc
	jp c,sanmuloc_centra		;b0be
	ld a,078h		;b0c1
	ld (08854h),a		;b0c3   ; a la nave: Y y X
sanmuloc_avanza:
	ld hl,(09c7ah)		;b0c6   ; el dibujo de la nave
	ld bc,(08854h)		;b0c9   ; la nave: Y y X
	call v_pinta_dibujo		;b0cd   ; la nave
	call v_vuelca_ventana		;b0d0   ; a la pantalla
	call v_quita_dibujos		;b0d3   ; y quitada
	ld a,004h		;b0d6   ; una pausa
	call pausa		;b0d8
	ld a,(08855h)		;b0db   ; la X de la nave
	cp 069h		;b0de   ; hasta la columna 0x69
	jp nc,sanmuloc_cae		;b0e0
	add a,004h		;b0e3   ; cuatro medios caracteres
	ld (08855h),a		;b0e5   ; a la X de la nave
	jp sanmuloc_avanza		;b0e8
sanmuloc_cae:
	ld hl,(09c7ah)		;b0eb   ; el dibujo de la nave
	ld bc,(08854h)		;b0ee   ; la nave: Y y X
	call v_pinta_dibujo		;b0f2   ; la nave
	call v_vuelca_ventana		;b0f5   ; a la pantalla
	call v_quita_dibujos		;b0f8   ; y quitada
	ld a,(08854h)		;b0fb   ; la nave: Y y X
	cp 0c8h		;b0fe   ; y baja hasta salirse
	jp nc,sanmuloc_texto		;b100
	add a,004h		;b103   ; cuatro lineas
	ld (08854h),a		;b105   ; a la nave: Y y X
	jp sanmuloc_cae		;b108
sanmuloc_texto:
	ld hl,0dea8h		;b10b   ; la ventana, 104 lineas de 29 bytes
	ld bc,00bc8h		;b10e   ; 104 x 29 bytes
	call llena		;b111   ; la ventana, vacia
	ld a,006h		;b114
	ld (0b6e1h),a		;b116   ; a una variable que no lee nadie
	call v_vuelca_ventana		;b119
	ld a,000h		;b11c
	ld (09c71h),a		;b11e   ; a el fondo esta parado
	ld (09c72h),a		;b121   ; a una variable que no lee nadie
	ld a,0c9h		;b124   ; un ret: letras sin color propio
	ld (0d8c1h),a		;b126
	ld a,008h		;b129   ; fila 8
	ld (04102h),a		;b12b   ; a fila del cursor
	ld a,005h		;b12e   ; columna 5
	ld (04103h),a		;b130   ; a columna del cursor
	call imprime_texto		;b133

; ----------------------------------------------------------------------
; DATOS t_sanmuloc: HAS ENTRADO EN SANMULOC
;   0xb136..0xb14e  (24 bytes)
DATA_t_sanmuloc:
	defb 048h,041h,053h,020h,045h,04eh,054h,052h,041h,044h,04fh,020h,045h,04eh,020h,053h	; b136  HAS ENTRADO EN S
	defb 041h,04eh,04dh,055h,04ch,04fh,043h,000h	; b146  ANMULOC.

; ======================================================================
; CODIGO 0xb14e..0xb208  (186 bytes)
; ======================================================================


sanmuloc_sigue:
	ld a,07dh		;b14e   ; como estaba
	ld (0d8c1h),a		;b150
	ld h,050h		;b153   ; la nave, a la izquierda
	ld l,066h		;b155
	ld (08854h),hl		;b157   ; a la nave: Y y X
	ld (0b6ddh),hl		;b15a   ; a donde aparece la nave: Y y X
	ld b,039h		;b15d   ; 57 pasos de fondo
	ld h,023h		;b15f   ; desde la columna 0x2335
	ld l,035h		;b161
	ld (0885fh),hl		;b163   ; a la columna que entra por la derecha
	ld (09c67h),hl		;b166   ; a la columna desde la que se vuelve
	ld a,001h		;b169
	ld (08863h),a		;b16b   ; a medias fichas hasta la columna siguiente
sanmuloc_fondo:
	push bc			;b16e
	call fondo		;b16f   ; llena el bufer
	pop bc			;b172
	djnz sanmuloc_fondo		;b173
	ld a,(0ab65h)		;b175   ; los satelites: 0 no hay, 2 a la vista, 1 puestos
	cp 001h		;b178
	jp nz,sanmuloc_listas		;b17a
	call pone_satelites		;b17d   ; los satelites, con la nave
sanmuloc_listas:
	ld hl,04608h		;b180   ; desde aqui se sigue si se pierde una vida
	ld (09c69h),hl		;b183   ; a las patrullas, para volver: columnas
	ld hl,0463ah		;b186
	ld (09c6bh),hl		;b189   ; a las patrullas, para volver: fichas
	ld hl,04686h		;b18c
	ld (09c6dh),hl		;b18f   ; a los solitarios, para volver: columnas
	ld hl,046eah		;b192
	ld (09c6fh),hl		;b195   ; a los solitarios, para volver: fichas
	ld a,000h		;b198
	ld (0b03ch),a		;b19a   ; a una variable que no lee nadie
	ld a,00ah		;b19d
	ld (08856h),a		;b19f   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	call quita_solitarios		;b1a2   ; ningun solitario
	call espera_tecla_lib		;b1a5   ; espera una tecla
	ret			;b1a8

; ----------------------------------------------------------------------
; ===== EL FONDO ===== Corre la ventana entera cuatro puntos a la izquierda: rld pasa medio byte de cada uno al de al lado. 104 lineas de
; 29 bytes, sin bucle por linea
; ----------------------------------------------------------------------
corre_ventana:
	ld hl,0ea6fh		;b1a9   ; desde el final hacia atras
	ld b,068h		;b1ac   ; 104 lineas
corre_linea:
	rld		;b1ae   ; las 29 veces, una detras de otra
	dec hl			;b1b0
	rld		;b1b1
	dec hl			;b1b3
	rld		;b1b4
	dec hl			;b1b6
	rld		;b1b7
	dec hl			;b1b9
	rld		;b1ba
	dec hl			;b1bc
	rld		;b1bd
	dec hl			;b1bf
	rld		;b1c0
	dec hl			;b1c2
	rld		;b1c3
	dec hl			;b1c5
	rld		;b1c6
	dec hl			;b1c8
	rld		;b1c9
	dec hl			;b1cb
	rld		;b1cc
	dec hl			;b1ce
	rld		;b1cf
	dec hl			;b1d1
	rld		;b1d2
	dec hl			;b1d4
	rld		;b1d5
	dec hl			;b1d7
	rld		;b1d8
	dec hl			;b1da
	rld		;b1db
	dec hl			;b1dd
	rld		;b1de
	dec hl			;b1e0
	rld		;b1e1
	dec hl			;b1e3
	rld		;b1e4
	dec hl			;b1e6
	rld		;b1e7
	dec hl			;b1e9
	rld		;b1ea
	dec hl			;b1ec
	rld		;b1ed
	dec hl			;b1ef
	rld		;b1f0
	dec hl			;b1f2
	rld		;b1f3
	dec hl			;b1f5
	rld		;b1f6
	dec hl			;b1f8
	rld		;b1f9
	dec hl			;b1fb
	rld		;b1fc
	dec hl			;b1fe
	rld		;b1ff
	dec hl			;b201
	rld		;b202
	dec hl			;b204
	djnz corre_linea		;b205
	ret			;b207

; ----------------------------------------------------------------------
; DATOS pColumna29: Por donde va en la columna 29 de la ventana
;   0xb208..0xb20a  (2 bytes)
DATA_pColumna29:
	defb 000h,000h	; b208

; ----------------------------------------------------------------------
; DATOS ceros_b20a: Ceros
;   0xb20a..0xb20d  (3 bytes)
DATA_ceros_b20a:
	defb 000h,000h,001h	; b20a

; ----------------------------------------------------------------------
; DATOS pFicha: Por donde va en la columna de fichas
;   0xb20d..0xb20f  (2 bytes)
DATA_pFicha:
	defb 068h,04bh	; b20d

; ======================================================================
; CODIGO 0xb20f..0xb28e  (127 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Una de cada dos veces solo corre; la otra, antes, pone en la columna 29 las 13 fichas de la columna siguiente
; ----------------------------------------------------------------------
fondo:
	ld a,(08863h)		;b20f   ; medias fichas hasta la columna siguiente
	dec a			;b212
	ld (08863h),a		;b213   ; a medias fichas hasta la columna siguiente
	jp z,columna_nueva		;b216   ; toca columna nueva
	jp corre_ventana		;b219
columna_nueva:
	ld hl,(0885fh)		;b21c   ; la columna que entra por la derecha
	ld de,03780h		;b21f   ; el recorrido, con 0x3780 de menos
	push hl			;b222
	add hl,de			;b223
	ld b,(hl)			;b224   ; que columna es
	pop hl			;b225
	inc hl			;b226   ; y para la proxima
	ld (0885fh),hl		;b227   ; a la columna que entra por la derecha
	ld a,b			;b22a
	cp 000h		;b22b
	jp nz,columna_nueva_busca		;b22d   ; la 0, sin cuentas
	ld hl,04b68h		;b230   ; las columnas de la fase
	jp columna_nueva_pinta		;b233
columna_nueva_busca:
	ld de,0000dh		;b236   ; 13 fichas cada una
	ld hl,04b68h		;b239   ; las columnas de la fase
columna_nueva_suma:
	add hl,de			;b23c
	djnz columna_nueva_suma		;b23d
columna_nueva_pinta:
	ld (0b20dh),hl		;b23f   ; a por donde va en la columna de fichas
	ld c,00dh		;b242   ; 13 fichas
	ld hl,0dec4h		;b244   ; la columna 29 de la ventana, la que no se ve
	ld (0b208h),hl		;b247   ; a por donde va en la columna 29 de la ventana
columna_ficha:
	ld hl,(0b20dh)		;b24a   ; por donde va en la columna de fichas
	ld a,(hl)			;b24d   ; que ficha
	inc hl			;b24e
	ld (0b20dh),hl		;b24f   ; a por donde va en la columna de fichas
	push bc			;b252
	call busca_ficha		;b253   ; DE, su dibujo
	pop bc			;b256
	ld b,008h		;b257   ; ocho lineas
columna_ficha_linea:
	ld a,(de)			;b259
	ld hl,(0b208h)		;b25a   ; por donde va en la columna 29 de la ventana
	ld (hl),a			;b25d
	inc de			;b25e
	ld hl,(0b208h)		;b25f   ; por donde va en la columna 29 de la ventana
	push bc			;b262
	ld bc,0001dh		;b263   ; a la linea de abajo
	add hl,bc			;b266
	pop bc			;b267
	ld (0b208h),hl		;b268   ; a por donde va en la columna 29 de la ventana
	djnz columna_ficha_linea		;b26b
	inc de			;b26d   ; el noveno byte es su color y se salta
	dec c			;b26e
	jp nz,columna_ficha		;b26f
	ld a,002h		;b272   ; dos medios caracteres hasta la proxima
	ld (08863h),a		;b274   ; a medias fichas hasta la columna siguiente
	jp corre_ventana		;b277

; ----------------------------------------------------------------------
; El dibujo de la ficha A, en DE: se busca sumando nueve A veces
; ----------------------------------------------------------------------
busca_ficha:
	ld hl,04268h		;b27a   ; las fichas de la fase
	ld de,04268h		;b27d   ; las fichas de la fase
	cp 000h		;b280
	ret z			;b282
	ld de,00009h		;b283
busca_ficha_suma:
	add hl,de			;b286
	dec a			;b287
	jp nz,busca_ficha_suma		;b288
	push hl			;b28b
	pop de			;b28c
	ret			;b28d

; ----------------------------------------------------------------------
; DATOS posCartel: El cartel: Y y X
;   0xb28e..0xb290  (2 bytes)
DATA_posCartel:
	defb 000h,000h	; b28e

; ----------------------------------------------------------------------
; DATOS estadoCartel: 10 mientras cruza. La tercera fase deja 0x64
;   0xb290..0xb291  (1 bytes)
DATA_estadoCartel:
	defb 064h	; b290

; ======================================================================
; CODIGO 0xb291..0xb323  (146 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El cartel de la flecha: cruza la segunda fase al acabar el vacio. No se toca con nada; al salirse, el sitio desde el que se sigue pasa
; a ser este
; ----------------------------------------------------------------------
cruza_cartel:
	ld a,(0b6e7h)		;b291   ; la fase, desde 0
	cp 001h		;b294
	ret nz			;b296   ; solo en la segunda fase
	ld a,(0b290h)		;b297   ; el cartel esta cruzando
	cp 00ah		;b29a
	jp z,cartel_mueve		;b29c   ; ya esta cruzando
	ld hl,(0885fh)		;b29f   ; la columna que entra por la derecha
	ld de,022b1h		;b2a2
	ld a,h			;b2a5
	cp d			;b2a6
	ret nz			;b2a7   ; no es su columna
	ld a,l			;b2a8
	cp e			;b2a9
	ret nz			;b2aa   ; ni esta
	ld a,00ah		;b2ab
	ld (0b290h),a		;b2ad   ; a el cartel esta cruzando
	ld a,074h		;b2b0   ; su altura
	ld (0b28eh),a		;b2b2   ; a el cartel: Y y X
	ld a,08eh		;b2b5   ; entra por la derecha
	ld (0b28fh),a		;b2b7   ; a la X del cartel
cartel_mueve:
	ld a,(0b28fh)		;b2ba   ; la X del cartel
	dec a			;b2bd   ; medio caracter: va con el fondo
	ld (0b28fh),a		;b2be   ; a la X del cartel
	cp 03ch		;b2c1
	jp nz,cartel_pinta		;b2c3   ; no ha salido
	ld a,000h		;b2c6
	ld (0b290h),a		;b2c8   ; a el cartel esta cruzando
	ld hl,04606h		;b2cb   ; las patrullas que toquen despues
	ld (09c69h),hl		;b2ce   ; a las patrullas, para volver: columnas
	ld hl,04638h		;b2d1
	ld (09c6bh),hl		;b2d4   ; a las patrullas, para volver: fichas
	ld hl,0467ch		;b2d7   ; y los solitarios
	ld (09c6dh),hl		;b2da   ; a los solitarios, para volver: columnas
	ld hl,046e0h		;b2dd
	ld (09c6fh),hl		;b2e0   ; a los solitarios, para volver: fichas
	ld hl,022bah		;b2e3
	ld (09c67h),hl		;b2e6   ; a la columna desde la que se vuelve
	ret			;b2e9
cartel_pinta:
	ld bc,(0b28eh)		;b2ea   ; el cartel: Y y X
	ld hl,092aeh		;b2ee   ; el cartel de la flecha
	call v_pinta_dibujo		;b2f1   ; lo pinta
	ret			;b2f4

; ----------------------------------------------------------------------
; ===== EL FINAL DE LA SEGUNDA FASE ===== En la columna 0x2440. No hay guardian: basta con llegar
; ----------------------------------------------------------------------
acaba_fase2:
	ld a,(0b6e7h)		;b2f5   ; la fase, desde 0
	cp 001h		;b2f8
	ret nz			;b2fa   ; solo en la segunda fase
	ld hl,(0885fh)		;b2fb   ; la columna que entra por la derecha
	ld de,02440h		;b2fe
	ld a,h			;b301
	cp d			;b302
	ret nz			;b303   ; no es esta columna
	ld a,e			;b304
	cp l			;b305
	ret nz			;b306   ; ni esta
	ld hl,0dea8h		;b307   ; la ventana, 104 lineas de 29 bytes
	ld bc,00bc8h		;b30a   ; 104 x 29 bytes
	call llena		;b30d   ; la ventana, vacia
	call v_vuelca_ventana		;b310
	call v_quita_dibujos		;b313
	ld a,006h		;b316   ; fila 6
	ld (04102h),a		;b318   ; a fila del cursor
	ld a,002h		;b31b   ; columna 2
	ld (04103h),a		;b31d   ; a columna del cursor
	call imprime_texto		;b320

; ----------------------------------------------------------------------
; DATOS t_ultima: HAS LLEGADO A LA ULTIMA FASE
;   0xb323..0xb340  (29 bytes)
DATA_t_ultima:
	defb 048h,041h,053h,020h,04ch,04ch,045h,047h,041h,044h,04fh,020h,041h,020h,04ch,041h	; b323  HAS LLEGADO A LA
	defb 020h,055h,04ch,054h,049h,04dh,041h,020h,046h,041h,053h,045h,000h	; b333   ULTIMA FASE.

; ======================================================================
; CODIGO 0xb340..0xb34d  (13 bytes)
; ======================================================================


acaba_fase2_2:
	ld a,008h		;b340   ; fila 8
	ld (04102h),a		;b342   ; a fila del cursor
	ld a,002h		;b345   ; columna 2
	ld (04103h),a		;b347   ; a columna del cursor
	call imprime_texto		;b34a

; ----------------------------------------------------------------------
; DATOS t_clave3: LA CLAVE DE ACCESO ES-16640-
;   0xb34d..0xb36a  (29 bytes)
DATA_t_clave3:
	defb 04ch,041h,020h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h	; b34d  LA CLAVE DE ACCE
	defb 053h,04fh,020h,045h,053h,02dh,031h,036h,036h,034h,030h,02dh,000h	; b35d  SO ES-16640-.

; ======================================================================
; CODIGO 0xb36a..0xb378  (14 bytes)
; ======================================================================


acaba_fase2_espera:
	ld a,0fah		;b36a   ; 250 pausas
	call pausa		;b36c
	call espera_tecla_lib		;b36f   ; espera una tecla
	call espera_tecla_lib		;b372   ; y otra
	jp al_menu		;b375   ; al menu

; ----------------------------------------------------------------------
; DATOS finalPunteros: Por donde van los dos recorridos del final y los pasos
;   que faltan
;   0xb378..0xb37d  (5 bytes)
DATA_finalPunteros:
	defb 000h,000h,000h,000h,000h	; b378

; ======================================================================
; CODIGO 0xb37d..0xb40a  (141 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL FINAL DEL JUEGO ===== En la columna 0x2484 de la tercera fase
; ----------------------------------------------------------------------
acaba_fase3:
	ld a,(0b6e7h)		;b37d   ; la fase, desde 0
	cp 002h		;b380
	ret nz			;b382   ; solo en la tercera fase
	ld hl,(0885fh)		;b383   ; la columna que entra por la derecha
	ld de,02484h		;b386
	ld a,h			;b389
	cp d			;b38a
	ret nz			;b38b   ; no es esta columna
	ld a,l			;b38c
	cp e			;b38d
	ret nz			;b38e   ; ni esta
	ld hl,093c0h		;b38f   ; el recorrido de quien se sube al coche
	ld (0b378h),hl		;b392   ; a el recorrido de quien se sube al coche
	ld hl,09346h		;b395   ; el recorrido del coche
	ld (0b37ah),hl		;b398   ; a el recorrido del coche
	ld a,03dh		;b39b   ; 61 pasos
	ld (0b37ch),a		;b39d   ; a los pasos que faltan
final_paso:
	call final_dibujos		;b3a0   ; los dos dibujos
	call v_vuelca_ventana		;b3a3   ; a la pantalla
	call v_quita_dibujos		;b3a6   ; y quitados
	ld a,(0b37ch)		;b3a9   ; los pasos que faltan
	dec a			;b3ac
	ld (0b37ch),a		;b3ad   ; a los pasos que faltan
	jp z,final_textos		;b3b0   ; fin
	jp final_paso		;b3b3
final_dibujos:
	ld ix,(0b378h)		;b3b6   ; el recorrido de quien se sube al coche
	ld b,(ix+000h)		;b3ba   ; su X
	ld c,(ix+001h)		;b3bd   ; su Y
	ld hl,0924ah		;b3c0   ; quien se sube al coche
	inc ix		;b3c3   ; la pareja siguiente
	inc ix		;b3c5
	ld (0b378h),ix		;b3c7   ; a el recorrido de quien se sube al coche
	call v_pinta_dibujo		;b3cb   ; lo pinta
	ld ix,(0b37ah)		;b3ce   ; el recorrido del coche
	ld b,(ix+000h)		;b3d2   ; su X
	ld c,(ix+001h)		;b3d5   ; su Y
	inc ix		;b3d8   ; la pareja siguiente
	inc ix		;b3da
	ld (0b37ah),ix		;b3dc   ; a el recorrido del coche
	ld hl,09088h		;b3e0   ; el coche
	call v_pinta_dibujo		;b3e3   ; lo pinta
	ld a,004h		;b3e6   ; una pausa
	call pausa		;b3e8
	ret			;b3eb
final_textos:
	ld a,014h		;b3ec   ; 20 pausas
	call pausa		;b3ee
	ld hl,0dea8h		;b3f1   ; la ventana, 104 lineas de 29 bytes
	ld bc,00bc8h		;b3f4   ; 104 x 29 bytes
	call llena		;b3f7   ; la ventana, vacia
	call v_vuelca_ventana		;b3fa
	ld a,005h		;b3fd   ; fila 5
	ld (04102h),a		;b3ff   ; a fila del cursor
	ld a,003h		;b402   ; columna 3
	ld (04103h),a		;b404   ; a columna del cursor
	call imprime_texto		;b407

; ----------------------------------------------------------------------
; DATOS t_final1: HAS DEMOSTRADO QUE ERES EL
;   0xb40a..0xb425  (27 bytes)
DATA_t_final1:
	defb 048h,041h,053h,020h,044h,045h,04dh,04fh,053h,054h,052h,041h,044h,04fh,020h,051h	; b40a  HAS DEMOSTRADO Q
	defb 055h,045h,020h,045h,052h,045h,053h,020h,045h,04ch,000h	; b41a  UE ERES EL.

; ======================================================================
; CODIGO 0xb425..0xb432  (13 bytes)
; ======================================================================


final_textos_2:
	ld a,007h		;b425   ; fila 7
	ld (04102h),a		;b427   ; a fila del cursor
	ld a,003h		;b42a   ; columna 3
	ld (04103h),a		;b42c   ; a columna del cursor
	call imprime_texto		;b42f

; ----------------------------------------------------------------------
; DATOS t_final2: MEJOR PERO ESTO NO A HECHO
;   0xb432..0xb44d  (27 bytes)
DATA_t_final2:
	defb 04dh,045h,04ah,04fh,052h,020h,050h,045h,052h,04fh,020h,045h,053h,054h,04fh,020h	; b432  MEJOR PERO ESTO 
	defb 04eh,04fh,020h,041h,020h,048h,045h,043h,048h,04fh,000h	; b442  NO A HECHO.

; ======================================================================
; CODIGO 0xb44d..0xb45a  (13 bytes)
; ======================================================================


final_textos_3:
	ld a,009h		;b44d   ; fila 9
	ld (04102h),a		;b44f   ; a fila del cursor
	ld a,003h		;b452   ; columna 3
	ld (04103h),a		;b454   ; a columna del cursor
	call imprime_texto		;b457

; ----------------------------------------------------------------------
; DATOS t_final3: MAS QUE EMPEZAR TE ESPERO
;   0xb45a..0xb474  (26 bytes)
DATA_t_final3:
	defb 04dh,041h,053h,020h,051h,055h,045h,020h,045h,04dh,050h,045h,05ah,041h,052h,020h	; b45a  MAS QUE EMPEZAR 
	defb 054h,045h,020h,045h,053h,050h,045h,052h,04fh,000h	; b46a  TE ESPERO.

; ======================================================================
; CODIGO 0xb474..0xb482  (14 bytes)
; ======================================================================


final_espera:
	ld a,0fah		;b474   ; 250 pausas
	call pausa		;b476
	call espera_tecla_lib		;b479   ; espera una tecla
	call espera_tecla_lib		;b47c   ; y otra
	jp al_menu		;b47f   ; al menu

; ----------------------------------------------------------------------
; DATOS pCuadro: Punteros y cuentas para pintar el cuadro
;   0xb482..0xb48e  (12 bytes)
DATA_pCuadro:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,083h	; b482  ..........@.

; ======================================================================
; CODIGO 0xb48e..0xb65b  (461 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CUADRO ===== La pantalla del juego, 32 columnas de 24 fichas de nueve bytes. La ventana son fichas 0, y su color es el de esa ficha
; ----------------------------------------------------------------------
pinta_cuadro:
	ld hl,02000h		;b48e   ; los colores
	ld (0b486h),hl		;b491   ; a los colores de esta columna
	ld (0b488h),hl		;b494   ; a donde van los colores
	ld hl,00000h		;b497   ; los patrones
	ld (0b482h),hl		;b49a   ; a los patrones de esta columna
	ld (0b484h),hl		;b49d   ; a donde van los patrones
	ld hl,0c544h		;b4a0   ; el cuadro, ficha a ficha
	ld (0b48ch),hl		;b4a3   ; a por donde va el cuadro
	ld a,020h		;b4a6   ; 32 columnas
	ld (0b48ah),a		;b4a8   ; a columnas que faltan
cuadro_columna:
	ld a,018h		;b4ab   ; de 24 filas
	ld (0b48bh),a		;b4ad   ; a filas que faltan
cuadro_ficha:
	ld hl,(0b48ch)		;b4b0   ; por donde va el cuadro
	ld a,(hl)			;b4b3   ; que ficha
	inc hl			;b4b4
	ld (0b48ch),hl		;b4b5   ; a por donde va el cuadro
	call ficha_de_cuadro		;b4b8   ; DE, su dibujo
	call pinta_ficha		;b4bb   ; la pinta
	ld hl,(0b488h)		;b4be   ; donde van los colores
	ld de,00100h		;b4c1   ; una fila mas abajo
	add hl,de			;b4c4
	ld (0b488h),hl		;b4c5   ; a donde van los colores
	ld hl,(0b484h)		;b4c8   ; donde van los patrones
	add hl,de			;b4cb
	ld (0b484h),hl		;b4cc   ; a donde van los patrones
	ld a,(0b48bh)		;b4cf   ; filas que faltan
	dec a			;b4d2
	jp z,cuadro_columna_sig		;b4d3   ; acaba la columna
	ld (0b48bh),a		;b4d6   ; a filas que faltan
	jp cuadro_ficha		;b4d9
cuadro_columna_sig:
	ld hl,(0b486h)		;b4dc   ; los colores de esta columna
	ld de,00008h		;b4df   ; ocho bytes: la columna siguiente
	add hl,de			;b4e2
	ld (0b488h),hl		;b4e3   ; a donde van los colores
	ld (0b486h),hl		;b4e6   ; a los colores de esta columna
	ld hl,(0b482h)		;b4e9   ; los patrones de esta columna
	add hl,de			;b4ec
	ld (0b484h),hl		;b4ed   ; a donde van los patrones
	ld (0b482h),hl		;b4f0   ; a los patrones de esta columna
	ld a,(0b48ah)		;b4f3   ; columnas que faltan
	dec a			;b4f6
	ret z			;b4f7   ; acaba
	ld (0b48ah),a		;b4f8   ; a columnas que faltan
	jp cuadro_columna		;b4fb
ficha_de_cuadro:
	ld hl,0c350h		;b4fe   ; las fichas del cuadro
	ld de,0c350h		;b501   ; las fichas del cuadro
	cp 000h		;b504
	ret z			;b506
	ld de,00009h		;b507   ; nueve bytes por ficha
ficha_de_cuadro_suma:
	add hl,de			;b50a
	dec a			;b50b
	jp nz,ficha_de_cuadro_suma		;b50c
	ld d,h			;b50f
	ld e,l			;b510
	ret			;b511
pinta_ficha:
	ld b,007h		;b512   ; siete lineas, y antes una
	ld hl,(0b484h)		;b514   ; donde van los patrones
	ld (0d09ah),hl		;b517   ; a el dibujo o el sonido
	ld a,(de)			;b51a
	ld (0d098h),a		;b51b   ; a la fila, la linea o el canal
	call vpoke		;b51e   ; VPOKE
	inc de			;b521
pinta_ficha_linea:
	ld a,(de)			;b522   ; con la direccion ya puesta
	ld (0d098h),a		;b523   ; a la fila, la linea o el canal
	inc de			;b526
	call vpoke_sigue		;b527
	djnz pinta_ficha_linea		;b52a   ; las otras siete
	ld b,007h		;b52c
	ld hl,(0b488h)		;b52e   ; donde van los colores
	ld (0d09ah),hl		;b531   ; a el dibujo o el sonido
	ld a,(de)			;b534   ; el color
	call cambia_color		;b535   ; cambiado
	ld (0d098h),a		;b538   ; a la fila, la linea o el canal
	call vpoke		;b53b
pinta_ficha_color:
	ld a,(de)			;b53e
	call cambia_color		;b53f
	ld (0d098h),a		;b542   ; a la fila, la linea o el canal
	call vpoke_sigue		;b545   ; el mismo en las ocho lineas
	djnz pinta_ficha_color		;b548
	ret			;b54a

; ----------------------------------------------------------------------
; Pasa el color de la ficha, un numero de 0 a 7, a uno del MSX. Lo que no sea 1, 4, 6 o 7 se queda como esta
; ----------------------------------------------------------------------
cambia_color:
	cp 004h		;b54b
	jp z,color_4		;b54d
	cp 006h		;b550
	jp z,color_6		;b552
	cp 007h		;b555
	jp z,color_7		;b557
	cp 001h		;b55a
	jp z,color_1		;b55c
	ret			;b55f
color_4:
	ld a,021h		;b560   ; verde sobre negro
	ret			;b562
color_6:
	ld a,0a1h		;b563   ; amarillo sobre negro
	ret			;b565
color_7:
	ld a,0f1h		;b566   ; blanco sobre negro
	ret			;b568
color_1:
	ld a,0a1h		;b569   ; tambien amarillo
	ret			;b56b

; ----------------------------------------------------------------------
; ===== CHOQUES CON EL FONDO ===== Que ficha hay en la X de D y la Y de E. Fuera de la ventana, la 0
; ----------------------------------------------------------------------
ficha_en:
	ld a,07ch		;b56c
	cp d			;b56e
	jp c,ficha_en_ninguna		;b56f   ; a la derecha de la ventana
	ld a,042h		;b572
	cp d			;b574
	jp nc,ficha_en_ninguna		;b575   ; a la izquierda
	ld a,0b4h		;b578
	cp e			;b57a
	jp c,ficha_en_ninguna		;b57b   ; por debajo
	ld a,04ah		;b57e
	cp e			;b580
	jp nc,ficha_en_ninguna		;b581   ; por encima
	ld a,d			;b584
	ld b,044h		;b585
	sub b			;b587
	ld c,002h		;b588   ; de medios caracteres a columnas
	call divide_byte		;b58a
	ld d,a			;b58d   ; D, la columna
	ld a,e			;b58e
	ld b,04ch		;b58f
	sub b			;b591
	ld c,008h		;b592   ; de lineas a filas
	call divide_byte		;b594
	ld e,a			;b597   ; E, la fila
	ld a,d			;b598
	ld b,d			;b599
	ld a,01dh		;b59a   ; 29 menos la columna: lo que falta hasta la que entra
	sub b			;b59c
	ld c,a			;b59d
	ld b,000h		;b59e
	ld hl,(0885fh)		;b5a0   ; la columna que entra por la derecha
	push de			;b5a3
	ld de,03780h		;b5a4   ; el recorrido
	add hl,de			;b5a7
	pop de			;b5a8
	sbc hl,bc		;b5a9
	ld b,(hl)			;b5ab   ; que columna de fichas
	ld a,b			;b5ac
	cp 000h		;b5ad
	jp z,ficha_en_ninguna		;b5af   ; la 0 esta vacia
	push de			;b5b2
	ld de,0000dh		;b5b3   ; 13 fichas cada una
	ld hl,04b68h		;b5b6   ; las columnas de la fase
ficha_en_suma:
	add hl,de			;b5b9
	djnz ficha_en_suma		;b5ba
	pop de			;b5bc
	ld c,e			;b5bd
	ld b,000h		;b5be
	add hl,bc			;b5c0
	ld a,(hl)			;b5c1   ; la ficha
	ret			;b5c2
ficha_en_ninguna:
	ld a,000h		;b5c3
	ret			;b5c5
mata:
	call ficha_en		;b5c6   ; la ficha
	cp 000h		;b5c9
	jp z,mata_no		;b5cb   ; la 0 no hace nada
	ld c,a			;b5ce
	ld a,(05c30h)		;b5cf   ; cuantas fichas matan
	ld b,a			;b5d2
	ld hl,05c31h		;b5d3   ; las fichas que matan
mata_mira:
	ld a,(hl)			;b5d6
	cp c			;b5d7
	jp z,mata_si		;b5d8   ; es de las que matan
	inc hl			;b5db
	djnz mata_mira		;b5dc
mata_no:
	ld a,000h		;b5de
	ret			;b5e0
mata_si:
	ld a,001h		;b5e1
	ret			;b5e3
para_o_mata:
	call ficha_en		;b5e4   ; la ficha
	ld c,a			;b5e7
	ld a,(05c94h)		;b5e8   ; cuantas fichas paran
	ld b,a			;b5eb
	ld hl,05c95h		;b5ec   ; las fichas que paran
para_mira:
	ld a,(hl)			;b5ef
	cp c			;b5f0
	jp z,para_si		;b5f1   ; es de las que paran
	inc hl			;b5f4
	djnz para_mira		;b5f5
	ld a,(05c30h)		;b5f7   ; cuantas fichas matan
	ld b,a			;b5fa
	ld hl,05c31h		;b5fb   ; las fichas que matan
para_o_mata_mira:
	ld a,(hl)			;b5fe
	cp c			;b5ff
	jp z,para_mata		;b600   ; es de las que matan
	inc hl			;b603
	djnz para_o_mata_mira		;b604
	ld a,000h		;b606
	ret			;b608
para_si:
	ld a,001h		;b609   ; 1: para
	ret			;b60b
para_mata:
	ld a,002h		;b60c   ; 2: mata
	ret			;b60e

; ----------------------------------------------------------------------
; Mira A fichas hacia abajo, en una X que esta B medios caracteres a la derecha de D (o dos a la izquierda, con 0xFF). A = 1 si alguna mata
; ----------------------------------------------------------------------
choca_de_lado:
	ld (09c88h),a		;b60f   ; a cuantas fichas quedan por mirar
	ld a,b			;b612
	cp 0ffh		;b613   ; a la izquierda
	jp z,choca_de_lado_izq		;b615
	ld a,d			;b618
	add a,b			;b619
	ld d,a			;b61a
	jp choca_de_lado_mira		;b61b
choca_de_lado_izq:
	dec d			;b61e
	dec d			;b61f
choca_de_lado_mira:
	push de			;b620
	call mata		;b621   ; mata?
	pop de			;b624
	cp 000h		;b625
	ret nz			;b627   ; si
	ld a,(09c88h)		;b628   ; cuantas fichas quedan por mirar
	dec a			;b62b
	jp z,choca_nada		;b62c
	ld (09c88h),a		;b62f   ; a cuantas fichas quedan por mirar
	ld a,e			;b632
	add a,008h		;b633   ; una ficha mas abajo
	ld e,a			;b635
	jp choca_de_lado_mira		;b636
choca_nada:
	ld a,000h		;b639
	ret			;b63b

; ----------------------------------------------------------------------
; Mira A medios caracteres hacia la derecha, a la altura E + B. A = 1 si alguna para, 2 si alguna mata
; ----------------------------------------------------------------------
choca_de_alto:
	ld (09c88h),a		;b63c   ; a cuantas fichas quedan por mirar
	ld a,e			;b63f
	add a,b			;b640
	ld e,a			;b641
choca_de_alto_mira:
	push de			;b642
	call para_o_mata		;b643   ; para o mata?
	pop de			;b646
	cp 000h		;b647
	ret nz			;b649   ; si
	ld a,(09c88h)		;b64a   ; cuantas fichas quedan por mirar
	dec a			;b64d
	jp z,choca_nada		;b64e
	ld (09c88h),a		;b651   ; a cuantas fichas quedan por mirar
	ld a,d			;b654
	add a,001h		;b655   ; medio caracter mas alla
	ld d,a			;b657
	jp choca_de_alto_mira		;b658

; ----------------------------------------------------------------------
; DATOS pilaCinta: La pila, para salir de un error de cinta
;   0xb65b..0xb65d  (2 bytes)
DATA_pilaCinta:
	defb 000h,000h	; b65b

; ======================================================================
; CODIGO 0xb65d..0xb6dd  (128 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA CINTA =====
; ----------------------------------------------------------------------
carga_en_88b8:
	ld de,088b8h		;b65d   ; cargaria la primera fase en 0x88B8, donde dice su cabecera; ahora ahi esta el juego y nadie llama aqui
	ld hl,0c512h		;b660
	call carga		;b663   ; de la cinta
	ret			;b666

; ----------------------------------------------------------------------
; Lee un BIN de la cinta y lo deja en DE, sin mirar la direccion que trae. Del nombre solo mira la primera letra (0xB697). Devuelve DE = 0 si va bien
; ----------------------------------------------------------------------
carga:
	ld (0b65bh),sp		;b667
	call busca_cabecera		;b66b   ; busca la cabecera
	call salta_direcciones		;b66e   ; y salta las direcciones; HL, cuantos bytes
carga_byte:
	call tapin		;b671   ; un byte
	ld (de),a			;b674   ; a su sitio
	inc de			;b675
	dec hl			;b676
	ld a,h			;b677
	or l			;b678
	jr nz,carga_byte		;b679
	call 000e7h		;b67b   ; BIOS TAPIOF - Stops reading from the tape | TAPIOF: para la cinta
	ld de,00000h		;b67e   ; sin error
	ret			;b681
busca_cabecera:
	ld c,0d0h		;b682   ; 0xD0: las cabeceras de un BIN empiezan con diez
busca_cabecera_tono:
	call tapion		;b684   ; TAPION: espera un tono
	ld b,00ah		;b687   ; diez
busca_cabecera_byte:
	call tapin		;b689   ; un byte
	cp c			;b68c
	jr nz,busca_cabecera_tono		;b68d   ; no es una cabecera de BIN: a por el siguiente tono
	djnz busca_cabecera_byte		;b68f
	ld b,005h		;b691   ; seis letras
	call tapin		;b693   ; la primera
	cp 041h		;b696   ; A, b o c; la escriben 0x9C4A, 0xBAA7 y 0xBAFB
	jp nz,error_de_cinta		;b698   ; es otro fichero: error
salta_nombre:
	call tapin		;b69b   ; las otras cinco
	djnz salta_nombre		;b69e
	call 000e7h		;b6a0   ; BIOS TAPIOF - Stops reading from the tape | TAPIOF
	ret			;b6a3
salta_direcciones:
	call tapion		;b6a4   ; TAPION: el tono de los datos
	push hl			;b6a7   ; HL, hasta donde hay que llenar
	ld b,003h		;b6a8   ; principio, final y arranque
lee_direccion:
	call tapin		;b6aa   ; el byte bajo
	ld l,a			;b6ad
	call tapin		;b6ae   ; y el alto
	ld h,a			;b6b1
	push hl			;b6b2
	djnz lee_direccion		;b6b3
	pop bc			;b6b5   ; se tiran las tres
	pop af			;b6b6
	pop af			;b6b7
	pop hl			;b6b8
	or a			;b6b9
	sbc hl,de		;b6ba   ; menos donde empieza
	inc hl			;b6bc   ; HL, los bytes
	ret			;b6bd
tapion:
	push bc			;b6be
	push de			;b6bf
	push hl			;b6c0
	call 000e1h		;b6c1   ; BIOS TAPION - Reads the header block after turning the cassette motor on | TAPION
	jr tapin_error		;b6c4
tapin:
	push bc			;b6c6
	push de			;b6c7
	push hl			;b6c8
	call 000e4h		;b6c9   ; BIOS TAPIN - Reads data from the tape | TAPIN
tapin_error:
	jr c,error_de_cinta		;b6cc   ; carry: fallo de lectura
	pop hl			;b6ce
	pop de			;b6cf
	pop bc			;b6d0
	ret			;b6d1
error_de_cinta:
	call 000e7h		;b6d2   ; BIOS TAPIOF - Stops reading from the tape | TAPIOF
	ld sp,(0b65bh)		;b6d5   ; la pila de cuando empezo
	ld de,09c40h		;b6d9   ; DE distinto de 0: ha fallado
	ret			;b6dc

; ----------------------------------------------------------------------
; DATOS posInicial: Donde aparece la nave: Y y X
;   0xb6dd..0xb6df  (2 bytes)
DATA_posInicial:
	defb 000h,000h	; b6dd

; ----------------------------------------------------------------------
; DATOS variables_b6df: Variables: sin estrellas, teclado y enemigos parados,
;   la fase y la flecha del menu
;   0xb6df..0xb6ea  (11 bytes)
DATA_variables_b6df:
	defb 000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,028h	; b6df  ..........(

; ======================================================================
; CODIGO 0xb6ea..0xb740  (86 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
borra_pantalla:
	push af			;b6ea
	call cls		;b6eb   ; la de la biblioteca
	pop af			;b6ee
	ret			;b6ef
pinta_flecha:
	ld h,009h		;b6f0   ; columna 9
	ld a,(0b6e9h)		;b6f2   ; a la altura de la opcion elegida
	ld l,a			;b6f5
	ld de,01dafh		;b6f6   ; un dibujo de dentro de la ROM del MSX
	ld bc,00108h		;b6f9   ; 8 lineas de un caracter
	ld a,071h		;b6fc   ; celeste
	call pinta_trozo		;b6fe   ; lo pinta
	ret			;b701

; ----------------------------------------------------------------------
; Pinta un dibujo sin mascara en la pantalla: L, la linea; H, la columna; DE, el dibujo; C, las lineas; B, los caracteres; A, el color
; ----------------------------------------------------------------------
pinta_trozo:
	ld ix,0d098h		;b702   ; la fila, la linea o el canal
	push af			;b706
	ld a,(0d1bch)		;b707   ; el color que habia
	ld (ix+000h),l		;b70a   ; 0xD098: la linea
	ld (ix+001h),h		;b70d   ; la columna
	ld (ix+002h),e		;b710   ; 0xD09A: el dibujo
	ld (ix+003h),d		;b713
	ld h,a			;b716
	xor a			;b717
	ld (ix+008h),c		;b718   ; 0xD0A0: las lineas
	ld (ix+009h),a		;b71b
	ld (ix+00ah),b		;b71e   ; 0xD0A2: los caracteres
	ld (ix+00bh),a		;b721
	pop af			;b724
	ld (0d1bch),a		;b725   ; el color
	push hl			;b728
	call pinta_pieza_lib		;b729   ; lo pinta la biblioteca
	pop hl			;b72c
	ld a,h			;b72d   ; y el color de antes
	ld (0d1bch),a		;b72e   ; a el color de las letras
	ret			;b731
opciones:
	ld a,005h		;b732   ; cinco vidas
	ld (0b9e5h),a		;b734   ; a las vidas
	ld hl,00605h		;b737   ; fila 5, columna 6
	ld (04102h),hl		;b73a   ; a fila del cursor
	call imprime_texto		;b73d   ; el texto

; ----------------------------------------------------------------------
; DATOS t_teclado: 1-TECLADO
;   0xb740..0xb74e  (14 bytes)
DATA_t_teclado:
	defb 020h,020h,020h,020h,031h,02dh,054h,045h,043h,04ch,041h,044h,04fh,000h	; b740      1-TECLADO.

; ======================================================================
; CODIGO 0xb74e..0xb75c  (14 bytes)
; ======================================================================


opciones_2:
	ld a,001h		;b74e   ; la partida empezara de cero
	ld (09c76h),a		;b750   ; a hay que empezar partida
	ld hl,00607h		;b753   ; fila 7, columna 6
	ld (04102h),hl		;b756   ; a fila del cursor
	call imprime_texto		;b759

; ----------------------------------------------------------------------
; DATOS t_joystick: 2-JOYSTICK
;   0xb75c..0xb76b  (15 bytes)
DATA_t_joystick:
	defb 020h,020h,020h,020h,032h,02dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; b75c      2-JOYSTICK.

; ======================================================================
; CODIGO 0xb76b..0xb774  (9 bytes)
; ======================================================================


opciones_3:
	ld hl,00a09h		;b76b   ; fila 9, columna 10
	ld (04102h),hl		;b76e   ; a fila del cursor
	call imprime_texto		;b771

; ----------------------------------------------------------------------
; DATOS t_empezar: 3-EMPEZAR
;   0xb774..0xb77e  (10 bytes)
DATA_t_empezar:
	defb 033h,02dh,045h,04dh,050h,045h,05ah,041h,052h,000h	; b774  3-EMPEZAR.

; ======================================================================
; CODIGO 0xb77e..0xb787  (9 bytes)
; ======================================================================


opciones_4:
	ld hl,00a0bh		;b77e   ; fila 11, columna 10
	ld (04102h),hl		;b781   ; a fila del cursor
	call imprime_texto		;b784

; ----------------------------------------------------------------------
; DATOS t_pasar: 4-PASAR FASE
;   0xb787..0xb794  (13 bytes)
DATA_t_pasar:
	defb 034h,02dh,050h,041h,053h,041h,052h,020h,046h,041h,053h,045h,000h	; b787  4-PASAR FASE.

; ======================================================================
; CODIGO 0xb794..0xb79d  (9 bytes)
; ======================================================================


opciones_autor:
	ld hl,00311h		;b794   ; fila 17, columna 3
	ld (04102h),hl		;b797   ; a fila del cursor
	call imprime_texto		;b79a

; ----------------------------------------------------------------------
; DATOS t_programa: PROGRAMA POR ANTONIO RUIZ
;   0xb79d..0xb7b7  (26 bytes)
DATA_t_programa:
	defb 050h,052h,04fh,047h,052h,041h,04dh,041h,020h,050h,04fh,052h,020h,041h,04eh,054h	; b79d  PROGRAMA POR ANT
	defb 04fh,04eh,049h,04fh,020h,052h,055h,049h,05ah,000h	; b7ad  ONIO RUIZ.

; ======================================================================
; CODIGO 0xb7b7..0xb7c0  (9 bytes)
; ======================================================================


opciones_graficos:
	ld hl,00213h		;b7b7   ; fila 19, columna 2
	ld (04102h),hl		;b7ba   ; a fila del cursor
	call imprime_texto		;b7bd

; ----------------------------------------------------------------------
; DATOS t_graficos: GRAFICOS POR ROBERTO HERRERA
;   0xb7c0..0xb7dd  (29 bytes)
DATA_t_graficos:
	defb 047h,052h,041h,046h,049h,043h,04fh,053h,020h,050h,04fh,052h,020h,052h,04fh,042h	; b7c0  GRAFICOS POR ROB
	defb 045h,052h,054h,04fh,020h,048h,045h,052h,052h,045h,052h,041h,000h	; b7d0  ERTO HERRERA.

; ======================================================================
; CODIGO 0xb7dd..0xb7e6  (9 bytes)
; ======================================================================


opciones_copyright:
	ld hl,00517h		;b7dd   ; fila 23, columna 5
	ld (04102h),hl		;b7e0   ; a fila del cursor
	call imprime_texto		;b7e3

; ----------------------------------------------------------------------
; DATOS t_copyright: COPYRIGHT DINAMIC.1988
;   0xb7e6..0xb7fd  (23 bytes)
DATA_t_copyright:
	defb 043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,044h,049h,04eh,041h,04dh,049h	; b7e6  COPYRIGHT DINAMI
	defb 043h,02eh,031h,039h,038h,038h,000h	; b7f6

; ======================================================================
; CODIGO 0xb7fd..0xb883  (134 bytes)
; ======================================================================


opciones_velocidad:
	ld a,003h		;b7fd   ; la nave, a su paso normal: 3 lineas
	ld (0a142h),a		;b7ff   ; escribe dentro de la instruccion de 0xA141
	ld (0a19bh),a		;b802   ; escribe dentro de la instruccion de 0xA19A
	ld a,002h		;b805   ; y 2 medios caracteres. Es el unico sitio donde se quita la velocidad
	ld (0a1e8h),a		;b807   ; escribe dentro de la instruccion de 0xA1E7
	ld (0a235h),a		;b80a   ; escribe dentro de la instruccion de 0xA234
	ret			;b80d
menu:
	call borra_pantalla		;b80e   ; borra
	call opciones		;b811   ; las opciones y las vidas
	call pinta_flecha		;b814   ; la flecha
	ld hl,0c92ch		;b817   ; la cancion
	ld (0d098h),hl		;b81a   ; a la fila, la linea o el canal
	call v_musica		;b81d   ; suena
	ld hl,00000h		;b820   ; linea 0, columna 0
	ld de,09a2eh		;b823   ; el logotipo de Dinamic
	ld bc,00618h		;b826   ; 24 lineas de 6 caracteres
	ld a,041h		;b829   ; azul
	call pinta_trozo		;b82b   ; el logotipo, arriba a la izquierda
	ld hl,01a00h		;b82e   ; columna 26
	ld de,09a2eh		;b831   ; el logotipo de Dinamic
	ld bc,00618h		;b834   ; 24 lineas de 6 caracteres
	ld a,041h		;b837   ; azul
	call pinta_trozo		;b839   ; y arriba a la derecha
	ld hl,00701h		;b83c   ; linea 1, columna 7
	ld de,09876h		;b83f   ; el rotulo MEGANOVA
	ld bc,01218h		;b842   ; 24 lineas de 18 caracteres
	ld a,081h		;b845   ; rojo
	call pinta_trozo		;b847   ; el rotulo
	ld a,028h		;b84a   ; el jr de 0xD7DC, como estaba
	ld (0d7dch),a		;b84c
menu_espera:
	ld a,032h		;b84f   ; una pausa
	call pausa		;b851
menu_mira:
	ld a,001h		;b854   ; la tecla 1
	call mira_tecla		;b856
	jp z,elige_teclas		;b859   ; elegir teclas
	ld a,001h		;b85c   ; partida nueva cuando se empiece
	ld (09c76h),a		;b85e   ; a hay que empezar partida
	ld a,002h		;b861   ; la tecla 2
	call mira_tecla		;b863
	jp z,elige_joystick		;b866   ; joystick
	ld a,003h		;b869   ; la tecla 3
	call mira_tecla		;b86b
	ret z			;b86e   ; a jugar
	ld a,004h		;b86f   ; la tecla 4
	call mira_tecla		;b871
	jp z,pide_clave		;b874   ; la clave
	jp menu_mira		;b877

; ----------------------------------------------------------------------
; Pide las siete teclas, una a una, y las escribe dentro de las instrucciones de 0xA118. No mira si se repiten
; ----------------------------------------------------------------------
elige_teclas:
	ld hl,00b0eh		;b87a   ; fila 14, columna 11
	ld (04102h),hl		;b87d   ; a fila del cursor
	call imprime_texto		;b880

; ----------------------------------------------------------------------
; DATOS t_arriba: ARRIBA
;   0xb883..0xb88a  (7 bytes)
DATA_t_arriba:
	defb 041h,052h,052h,049h,042h,041h,000h	; b883

; ======================================================================
; CODIGO 0xb88a..0xb8aa  (32 bytes)
; ======================================================================


elige_arriba:
	ld a,032h		;b88a   ; para que se suelte la tecla de antes
	call pausa		;b88c
elige_arriba_espera:
	nop			;b88f   ; dos nop, y se vuelve a mirar
	nop			;b890
	ld a,(0410fh)		;b891   ; la ultima tecla
	cp 0ffh		;b894
	jp z,elige_arriba_espera		;b896   ; ninguna
	ld (0a119h),a		;b899   ; arriba
	ld a,032h		;b89c   ; una pausa
	call pausa		;b89e
	ld hl,00b0eh		;b8a1   ; fila 14, columna 11
	ld (04102h),hl		;b8a4   ; a fila del cursor
	call imprime_texto		;b8a7

; ----------------------------------------------------------------------
; DATOS t_abajo: ABAJO
;   0xb8aa..0xb8b1  (7 bytes)
DATA_t_abajo:
	defb 041h,042h,041h,04ah,04fh,020h,000h	; b8aa

; ======================================================================
; CODIGO 0xb8b1..0xb8cb  (26 bytes)
; ======================================================================


elige_abajo_espera:
	nop			;b8b1
	ld a,(0410fh)		;b8b2   ; la ultima tecla
	cp 0ffh		;b8b5
	jp z,elige_abajo_espera		;b8b7   ; ninguna
	ld (0a179h),a		;b8ba   ; abajo
	ld a,032h		;b8bd   ; una pausa
	call pausa		;b8bf
	ld hl,00b0eh		;b8c2   ; fila 14, columna 11
	ld (04102h),hl		;b8c5   ; a fila del cursor
	call imprime_texto		;b8c8

; ----------------------------------------------------------------------
; DATOS t_derecha: DERECHA
;   0xb8cb..0xb8d3  (8 bytes)
DATA_t_derecha:
	defb 044h,045h,052h,045h,043h,048h,041h,000h	; b8cb  DERECHA.

; ======================================================================
; CODIGO 0xb8d3..0xb8ed  (26 bytes)
; ======================================================================


elige_derecha_espera:
	nop			;b8d3
	ld a,(0410fh)		;b8d4   ; la ultima tecla
	cp 0ffh		;b8d7
	jp z,elige_derecha_espera		;b8d9   ; ninguna
	ld (0a1c6h),a		;b8dc   ; derecha
	ld a,032h		;b8df   ; una pausa
	call pausa		;b8e1
	ld hl,00b0eh		;b8e4   ; fila 14, columna 11
	ld (04102h),hl		;b8e7   ; a fila del cursor
	call imprime_texto		;b8ea

; ----------------------------------------------------------------------
; DATOS t_izquierda: IZQUIERDA
;   0xb8ed..0xb8f7  (10 bytes)
DATA_t_izquierda:
	defb 049h,05ah,051h,055h,049h,045h,052h,044h,041h,000h	; b8ed  IZQUIERDA.

; ======================================================================
; CODIGO 0xb8f7..0xb911  (26 bytes)
; ======================================================================


elige_izquierda_espera:
	nop			;b8f7
	ld a,(0410fh)		;b8f8   ; la ultima tecla
	cp 0ffh		;b8fb
	jp z,elige_izquierda_espera		;b8fd   ; ninguna
	ld (0a213h),a		;b900   ; izquierda
	ld a,032h		;b903   ; una pausa
	call pausa		;b905
	ld hl,00b0eh		;b908   ; fila 14, columna 11
	ld (04102h),hl		;b90b   ; a fila del cursor
	call imprime_texto		;b90e

; ----------------------------------------------------------------------
; DATOS t_disparo: DISPARO
;   0xb911..0xb91b  (10 bytes)
DATA_t_disparo:
	defb 044h,049h,053h,050h,041h,052h,04fh,020h,020h,000h	; b911  DISPARO  .

; ======================================================================
; CODIGO 0xb91b..0xb938  (29 bytes)
; ======================================================================


elige_disparo_espera:
	nop			;b91b
	ld a,(0410fh)		;b91c   ; la ultima tecla
	cp 0ffh		;b91f
	jp z,elige_disparo_espera		;b921   ; ninguna
	ld (0a26eh),a		;b924   ; disparo
	ld (0a312h),a		;b927   ; y para salir de la pausa
	ld a,032h		;b92a   ; una pausa
	call pausa		;b92c
	ld hl,00b0eh		;b92f   ; fila 14, columna 11
	ld (04102h),hl		;b932   ; a fila del cursor
	call imprime_texto		;b935

; ----------------------------------------------------------------------
; DATOS t_pausa: PAUSA
;   0xb938..0xb942  (10 bytes)
DATA_t_pausa:
	defb 050h,041h,055h,053h,041h,020h,020h,020h,020h,000h	; b938  PAUSA    .

; ======================================================================
; CODIGO 0xb942..0xb95c  (26 bytes)
; ======================================================================


elige_pausa_espera:
	nop			;b942
	ld a,(0410fh)		;b943   ; la ultima tecla
	cp 0ffh		;b946
	jp z,elige_pausa_espera		;b948   ; ninguna
	ld (0a30bh),a		;b94b   ; pausa
	ld a,032h		;b94e   ; una pausa
	call pausa		;b950
	ld hl,00b0eh		;b953   ; fila 14, columna 11
	ld (04102h),hl		;b956   ; a fila del cursor
	call imprime_texto		;b959

; ----------------------------------------------------------------------
; DATOS t_abortar: ABORTAR
;   0xb95c..0xb964  (8 bytes)
DATA_t_abortar:
	defb 041h,042h,04fh,052h,054h,041h,052h,000h	; b95c  ABORTAR.

; ======================================================================
; CODIGO 0xb964..0xb97e  (26 bytes)
; ======================================================================


elige_abortar_espera:
	nop			;b964
	ld a,(0410fh)		;b965   ; la ultima tecla
	cp 0ffh		;b968
	jp z,elige_abortar_espera		;b96a   ; ninguna
	ld (0a319h),a		;b96d   ; abortar
	ld a,032h		;b970   ; una pausa
	call pausa		;b972
	ld hl,00b0eh		;b975   ; fila 14, columna 11
	ld (04102h),hl		;b978   ; a fila del cursor
	call imprime_texto		;b97b

; ----------------------------------------------------------------------
; DATOS t_blancos: Diez espacios, para borrar el rotulo
;   0xb97e..0xb989  (11 bytes)
DATA_t_blancos:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; b97e            .

; ======================================================================
; CODIGO 0xb989..0xb9e5  (92 bytes)
; ======================================================================


elige_fin:
	call opciones		;b989   ; las opciones, enteras
	ld a,028h		;b98c   ; la flecha, en la primera
	ld (0b6e9h),a		;b98e   ; a la altura de la flecha del menu
	call pinta_flecha		;b991   ; la pinta
	ld a,000h		;b994
	ld (0b6e8h),a		;b996   ; a ya esta puesto el joystick
	ld a,000h		;b999
	ld (0b6e2h),a		;b99b   ; a una variable que no lee nadie
	jp menu_espera		;b99e

; ----------------------------------------------------------------------
; Las teclas 0x48-0x4F son la palanca del primer mando: la biblioteca la lee como si fuera otra fila del teclado
; ----------------------------------------------------------------------
elige_joystick:
	ld a,04dh		;b9a1   ; palanca arriba
	ld (0a119h),a		;b9a3   ; escribe dentro de la instruccion de 0xA118
	ld a,04eh		;b9a6   ; abajo
	ld (0a179h),a		;b9a8   ; escribe dentro de la instruccion de 0xA178
	ld a,04fh		;b9ab   ; derecha
	ld (0a1c6h),a		;b9ad   ; escribe dentro de la instruccion de 0xA1C5
	ld a,04ch		;b9b0   ; izquierda
	ld (0a213h),a		;b9b2   ; escribe dentro de la instruccion de 0xA212
	ld a,048h		;b9b5   ; el boton
	ld (0a26eh),a		;b9b7   ; escribe dentro de la instruccion de 0xA26D
	ld (0a312h),a		;b9ba   ; y para salir de la pausa
	ld a,030h		;b9bd   ; SHIFT: pausa
	ld (0a30bh),a		;b9bf   ; escribe dentro de la instruccion de 0xA30A
	ld a,031h		;b9c2   ; CTRL: abortar
	ld (0a319h),a		;b9c4   ; escribe dentro de la instruccion de 0xA318
	ld a,(0b6e8h)		;b9c7   ; ya esta puesto el joystick
	cp 00ah		;b9ca
	jp z,menu_espera		;b9cc   ; ya estaba
	ld a,(0b6e8h)		;b9cf   ; ya esta puesto el joystick
	call opciones		;b9d2   ; las opciones, para borrar la flecha
	ld a,038h		;b9d5   ; la flecha, en la segunda
	ld (0b6e9h),a		;b9d7   ; a la altura de la flecha del menu
	call pinta_flecha		;b9da   ; la pinta
	ld a,00ah		;b9dd
	ld (0b6e8h),a		;b9df   ; a ya esta puesto el joystick
	jp menu_espera		;b9e2

; ----------------------------------------------------------------------
; DATOS vidas: Las vidas
;   0xb9e5..0xb9e6  (1 bytes)
DATA_vidas:
	defb 005h	; b9e5

; ======================================================================
; CODIGO 0xb9e6..0xba1f  (57 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS VIDAS ===== Una menos; con 0, el final de la partida
; ----------------------------------------------------------------------
quita_vida:
	ld a,(0b9e5h)		;b9e6   ; las vidas
	dec a			;b9e9
	ld (0b9e5h),a		;b9ea   ; a las vidas
	cp 000h		;b9ed
	jp nz,pinta_vidas		;b9ef   ; quedan
	call pinta_vidas		;b9f2   ; el 0, al marcador
	jp se_acabo		;b9f5
pon_vida:
	ld a,(0b9e5h)		;b9f8   ; las vidas
	inc a			;b9fb
	ld (0b9e5h),a		;b9fc   ; a las vidas
pinta_vidas:
	ld hl,01b15h		;b9ff   ; fila 21, columna 27
	ld (04102h),hl		;ba02   ; a fila del cursor
	ld a,000h		;ba05   ; sin ceros de delante
	ld (0d1b1h),a		;ba07   ; a los ceros de delante
	ld a,(0b9e5h)		;ba0a   ; las vidas
	call imprime_byte		;ba0d
	ret			;ba10

; ----------------------------------------------------------------------
; ===== LA CLAVE ===== Se teclea un numero de hasta cinco cifras y se compara como dos bytes: vale tambien el que tenga los dos bytes iguales
; sumandole 65536, o en negativo
; ----------------------------------------------------------------------
pide_clave:
	ld hl,0000dh		;ba11   ; fila 13, columna 0
	ld (04102h),hl		;ba14   ; a fila del cursor
	ld a,00dh		;ba17   ; sin efecto: la cambia el INPUT al acabar
	ld (04123h),a		;ba19   ; a con que tecla acaba el INPUT
	call imprime_texto		;ba1c

; ----------------------------------------------------------------------
; DATOS t_codigo: INTRODUCE CODIGO DE ACCESO
;   0xba1f..0xba3b  (28 bytes)
DATA_t_codigo:
	defb 049h,04eh,054h,052h,04fh,044h,055h,043h,045h,020h,043h,04fh,044h,049h,047h,04fh	; ba1f  INTRODUCE CODIGO
	defb 020h,044h,045h,020h,041h,043h,043h,045h,053h,04fh,020h,000h	; ba2f   DE ACCESO .

; ======================================================================
; CODIGO 0xba3b..0xba48  (13 bytes)
; ======================================================================


lee_clave:
	call input_numero		;ba3b   ; INPUT de un numero, de la biblioteca
	push hl			;ba3e
	ld hl,0000dh		;ba3f   ; fila 13, columna 0
	ld (04102h),hl		;ba42   ; a fila del cursor
	call imprime_texto		;ba45   ; borra el texto

; ----------------------------------------------------------------------
; DATOS t_blancos2: 34 espacios
;   0xba48..0xba6b  (35 bytes)
DATA_t_blancos2:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; ba48                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; ba58                  
	defb 020h,020h,000h	; ba68

; ======================================================================
; CODIGO 0xba6b..0xba8e  (35 bytes)
; ======================================================================


mira_clave:
	pop hl			;ba6b
	ld a,000h		;ba6c   ; un sitio de la zona del INPUT, a 0
	ld (04116h),a		;ba6e   ; a un sitio de la zona del INPUT
	ld de,0685fh		;ba71   ; 26719: la segunda fase
	ld a,h			;ba74
	cp d			;ba75
	jp nz,mira_clave3		;ba76
	ld a,e			;ba79
	cp l			;ba7a
	jp nz,mira_clave3		;ba7b
	jp carga_fase2		;ba7e   ; buena
pulsa_play:
	xor a			;ba81
	call v_para_musica		;ba82   ; calla la musica
	ld hl,0050dh		;ba85   ; fila 13, columna 5
	ld (04102h),hl		;ba88   ; a fila del cursor
	call imprime_texto		;ba8b

; ----------------------------------------------------------------------
; DATOS t_play: PULSA PLAY
;   0xba8e..0xba99  (11 bytes)
DATA_t_play:
	defb 050h,055h,04ch,053h,041h,020h,050h,04ch,041h,059h,000h	; ba8e  PULSA PLAY.

; ======================================================================
; CODIGO 0xba99..0xbadc  (67 bytes)
; ======================================================================


lee_fase:
	ld de,04268h		;ba99   ; donde estaba la fase anterior
	ld hl,07d00h		;ba9c
	call carga		;ba9f   ; de la cinta
	push de			;baa2
	pop de			;baa3
	ret			;baa4
carga_fase2:
	ld a,062h		;baa5   ; la b, el nombre del fichero
	ld (0b697h),a		;baa7   ; escribe dentro de la instruccion de 0xB696
	call pulsa_play		;baaa   ; pide la cinta y lo lee
	ld a,d			;baad
	cp 000h		;baae
	jp nz,carga_fase2_mal		;bab0   ; ha fallado
	ld a,e			;bab3
	cp 000h		;bab4
	jp nz,carga_fase2_mal		;bab6   ; ha fallado
	jp fase2_lista		;bab9
carga_fase2_mal:
	call dice_error		;babc   ; lo dice, y otra vez
	jp carga_fase2		;babf
fase2_lista:
	call numeros_fase2		;bac2   ; los numeros de esta fase
	call borra_error		;bac5   ; borra el texto
	call v_sigue_musica		;bac8   ; sigue la musica
	jp menu_espera		;bacb   ; y al menu: hay que elegir empezar
se_acabo:
	pop hl			;bace   ; tira la vuelta
	ld a,007h		;bacf   ; fila 7
	ld (04102h),a		;bad1   ; a fila del cursor
	ld a,00bh		;bad4   ; columna 11
	ld (04103h),a		;bad6   ; a columna del cursor
	call imprime_texto		;bad9

; ----------------------------------------------------------------------
; DATOS t_gameover: GAME OVER
;   0xbadc..0xbae6  (10 bytes)
DATA_t_gameover:
	defb 047h,041h,04dh,045h,020h,04fh,056h,045h,052h,000h	; badc  GAME OVER.

; ======================================================================
; CODIGO 0xbae6..0xbb30  (74 bytes)
; ======================================================================


se_acabo_espera:
	call espera_tecla_lib		;bae6   ; espera una tecla
	jp al_menu		;bae9
mira_clave3:
	ld de,04100h		;baec   ; 16640: la tercera fase
	ld a,e			;baef
	cp l			;baf0
	jp nz,menu_espera		;baf1   ; no es ninguna de las dos: al menu
	ld a,d			;baf4
	cp h			;baf5
	jp nz,menu_espera		;baf6
carga_fase3:
	ld a,063h		;baf9   ; la c, el nombre del fichero
	ld (0b697h),a		;bafb   ; escribe dentro de la instruccion de 0xB696
	call pulsa_play		;bafe   ; pide la cinta y lo lee
	ld a,d			;bb01
	cp 000h		;bb02
	jp nz,carga_fase3_mal		;bb04   ; ha fallado
	ld a,e			;bb07
	cp 000h		;bb08
	jp nz,carga_fase3_mal		;bb0a   ; ha fallado
	jp fase3_lista		;bb0d
carga_fase3_mal:
	call dice_error		;bb10   ; lo dice, y otra vez
	jp carga_fase3		;bb13
fase3_lista:
	call numeros_fase3		;bb16   ; los numeros de esta fase
	call borra_error		;bb19   ; borra el texto
	ld a,064h		;bb1c   ; el cartel de la flecha, fuera
	ld (0b290h),a		;bb1e   ; a el cartel esta cruzando
	call v_sigue_musica		;bb21   ; sigue la musica
	jp menu_espera		;bb24
dice_error:
	ld hl,0050dh		;bb27   ; fila 13, columna 5
	ld (04102h),hl		;bb2a   ; a fila del cursor
	call imprime_texto		;bb2d

; ----------------------------------------------------------------------
; DATOS t_error: ERROR DE CARGA
;   0xbb30..0xbb3f  (15 bytes)
DATA_t_error:
	defb 045h,052h,052h,04fh,052h,020h,044h,045h,020h,043h,041h,052h,047h,041h,000h	; bb30  ERROR DE CARGA.

; ======================================================================
; CODIGO 0xbb3f..0xbb51  (18 bytes)
; ======================================================================


dice_error_espera:
	ld a,0ffh		;bb3f   ; 255 pausas
	call pausa		;bb41
	call borra_error		;bb44   ; y lo borra
	ret			;bb47
borra_error:
	ld hl,0050dh		;bb48   ; fila 13, columna 5
	ld (04102h),hl		;bb4b   ; a fila del cursor
	call imprime_texto		;bb4e

; ----------------------------------------------------------------------
; DATOS t_blancos3: 16 espacios
;   0xbb51..0xbb62  (17 bytes)
DATA_t_blancos3:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; bb51                  
	defb 000h	; bb61

; ======================================================================
; CODIGO 0xbb62..0xbb63  (1 bytes)
; ======================================================================


borra_error_fin:
	ret			;bb62

; ----------------------------------------------------------------------
; DATOS resto_bb63: Notas de un efecto que no se usa
;   0xbb63..0xbb80  (29 bytes)
DATA_resto_bb63:
	defb 005h,015h,004h,015h,004h,015h,004h,015h,003h,016h,003h,017h,003h,017h,003h,017h	; bb63  ................
	defb 003h,017h,002h,017h,002h,017h,002h,017h,002h,017h,002h,017h,082h	; bb73  .............

; ======================================================================
; CODIGO 0xbb80..0xbb86  (6 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS EFECTOS ===== Tres canales, un efecto en cada uno. Cada nota son dos bytes: volumen (bits 4-7), solo tono (bit 2) y tono; 0xFF acaba
; ----------------------------------------------------------------------
v_efecto:
	jr $+53		;bb80   ; 0xD098, el canal; 0xD09A, el efecto
v_calla_efectos:
	jr $+46		;bb82   ; quitar la rutina de la interrupcion: no lo pide nadie
v_prepara_efectos:
	jr $+5		;bb84   ; callar los tres canales y ponerla

; ----------------------------------------------------------------------
; DATOS varEfectos: Si espera, los cuadros de cada nota y el registro 7 del
;   PSG
;   0xbb86..0xbb89  (3 bytes)
DATA_varEfectos:
	defb 000h,001h,0b8h	; bb86

; ======================================================================
; CODIGO 0xbb89..0xbc8f  (262 bytes)
; ======================================================================


prepara_efectos:
	di			;bb89
	xor a			;bb8a
	ld (0bc8fh),a		;bb8b   ; los tres canales, libres
	ld (0bc97h),a		;bb8e   ; a el canal B
	ld (0bc9fh),a		;bb91   ; a el canal C
	ld a,0b8h		;bb94   ; tonos si, ruidos no
	ld (0bb88h),a		;bb96   ; a el registro 7 del PSG
	ld hl,toca_efectos		;bb99   ; la rutina de la interrupcion
pon_efectos:
	di			;bb9c
	ld (0d49bh),hl		;bb9d   ; en el call de la interrupcion
	ld a,007h		;bba0   ; registro 7
	ld c,0b8h		;bba2
	call escribe_psg		;bba4   ; al PSG
	ld a,006h		;bba7   ; registro 6, el ruido
	ld c,01fh		;bba9
	call escribe_psg		;bbab   ; al PSG
	jr abre_psg		;bbae
calla_efectos:
	ld hl,0d4ach		;bbb0   ; un ret: nada
	jr pon_efectos		;bbb3
pide_efecto:
	ld a,(0d098h)		;bbb5   ; la fila, la linea o el canal
	cp 001h		;bbb8
	jr z,pide_canal_b		;bbba   ; canal B
	jr c,pide_canal_a		;bbbc   ; canal A
	ld iy,0bc9fh		;bbbe   ; canal C
	jr pide_mira		;bbc2
pide_canal_a:
	ld iy,0bc8fh		;bbc4   ; el canal A de los efectos
	jr pide_mira		;bbc8
pide_canal_b:
	ld iy,0bc97h		;bbca   ; el canal B
pide_mira:
	ld a,(0bb86h)		;bbce   ; si un efecto espera a que acabe el otro
	or a			;bbd1
	jr z,pide_pone		;bbd2   ; no hay que esperar: pisa al que suene
	call suena_algo		;bbd4   ; suena algo?
	ret nz			;bbd7   ; si
pide_pone:
	ld hl,(0d09ah)		;bbd8   ; el dibujo o el sonido
	di			;bbdb
	ld (iy+000h),001h		;bbdc   ; en marcha
	ld (iy+001h),000h		;bbe0   ; ya
	ld (iy+002h),l		;bbe4   ; sus notas
	ld (iy+003h),h		;bbe7   ; sus notas
	ei			;bbea
	ret			;bbeb
abre_psg:
	call 00090h		;bbec   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
	ei			;bbef
	ret			;bbf0
calla_canal:
	ld c,000h		;bbf1   ; nadie llega aqui
	jp escribe_psg		;bbf3
suena_algo:
	ld l,(iy+002h)		;bbf6   ; sus notas
	ld h,(iy+003h)		;bbf9   ; sus notas
	ld a,h			;bbfc
	or l			;bbfd
	ret			;bbfe

; ----------------------------------------------------------------------
; Entra en cada cuadro por la interrupcion
; ----------------------------------------------------------------------
toca_efectos:
	ld iy,0bc8fh		;bbff   ; el canal A de los efectos
	ld b,003h		;bc03
toca_canal:
	push bc			;bc05
	ld a,(iy+000h)		;bc06   ; en marcha
	or a			;bc09
	jr z,toca_canal_sig		;bc0a   ; libre
	ld a,(iy+001h)		;bc0c   ; los cuadros de la nota
	or a			;bc0f
	jr z,toca_nota		;bc10   ; nota nueva
	dec (iy+001h)		;bc12   ; la de antes, un cuadro mas
	jr toca_canal_sig		;bc15
toca_nota:
	ld a,(0bb87h)		;bc17   ; los cuadros de espera entre notas
	ld (iy+001h),a		;bc1a   ; los cuadros de la nota
	ld l,(iy+002h)		;bc1d   ; sus notas
	ld h,(iy+003h)		;bc20   ; sus notas
	ld a,(hl)			;bc23   ; volumen, ruido y tono
	cp 0ffh		;bc24
	jr nz,toca_nota_mezcla		;bc26   ; no ha acabado
	ld (iy+000h),000h		;bc28   ; canal libre
	ld a,(0bb88h)		;bc2c   ; el registro 7 del PSG
	or (iy+005h)		;bc2f   ; tono si, ruido no
	ld c,a			;bc32
	ld (0bb88h),a		;bc33   ; a el registro 7 del PSG
	ld a,007h		;bc36   ; registro 7
	call escribe_psg		;bc38   ; al PSG
	ld c,000h		;bc3b   ; volumen 0
	jr toca_volumen		;bc3d
toca_nota_mezcla:
	ld d,a			;bc3f
	ld a,(0bb88h)		;bc40   ; el registro 7 del PSG
	bit 2,d		;bc43   ; bit 2: con ruido o con tono
	jr z,toca_nota_tono		;bc45
	and (iy+004h)		;bc47   ; con ruido
	jr toca_nota_pone		;bc4a
toca_nota_tono:
	or (iy+005h)		;bc4c   ; su mascara de ruido
toca_nota_pone:
	ld c,a			;bc4f
	ld (0bb88h),a		;bc50   ; a el registro 7 del PSG
	ld a,007h		;bc53   ; registro 7
	call escribe_psg		;bc55   ; al PSG
	inc hl			;bc58
	ld c,(hl)			;bc59   ; el byte bajo del tono
	inc hl			;bc5a
	ld (iy+002h),l		;bc5b   ; sus notas
	ld (iy+003h),h		;bc5e   ; sus notas
	ld a,(iy+006h)		;bc61   ; su registro
	push af			;bc64
	call escribe_psg		;bc65   ; al PSG
	ld a,d			;bc68
	and 003h		;bc69   ; los dos bits altos
	ld c,a			;bc6b
	pop af			;bc6c
	inc a			;bc6d
	call escribe_psg		;bc6e   ; al PSG
	ld c,d			;bc71
	srl c		;bc72   ; y el volumen
	srl c		;bc74
	srl c		;bc76
	srl c		;bc78
toca_volumen:
	call pone_volumen		;bc7a
toca_canal_sig:
	ld de,00008h		;bc7d   ; ocho bytes por canal
	add iy,de		;bc80
	pop bc			;bc82
	djnz toca_canal		;bc83
	ret			;bc85
pone_volumen:
	ld a,(iy+007h)		;bc86   ; el registro del volumen del canal
escribe_psg:
	ld e,c			;bc89
	call 00093h		;bc8a   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	di			;bc8d
	ret			;bc8e

; ----------------------------------------------------------------------
; DATOS canales: Los tres canales: en marcha, cuadros, puntero de notas, las
;   dos mascaras del registro 7, registro del tono y del volumen
;   0xbc8f..0xbca7  (24 bytes)
DATA_canales:
	defb 000h,001h,0d5h,0cfh,098h,0a0h,000h,008h	; bc8f  ........
	defb 000h,001h,032h,0d0h,0a8h,090h,002h,009h	; bc97  ..2.....
	defb 000h,000h,000h,000h,0b0h,088h,004h,00ah	; bc9f  ........

; ----------------------------------------------------------------------
; DATOS resto_bca7: Cinco bytes sin uso conocido
;   0xbca7..0xbcac  (5 bytes)
DATA_resto_bca7:
	defb 0c9h,017h,000h,000h,014h	; bca7

; ======================================================================
; CODIGO 0xbcac..0xbcb4  (8 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA ===== Solo en el menu. Tres canales; cada nota, cuadros y tono, con una envolvente de 30 volumenes
; ----------------------------------------------------------------------
v_para_musica:
	jr $+113		;bcac   ; callar
v_musica:
	jr $+9		;bcae   ; empezar la cancion de 0xD098
v_sigue_musica:
	jr $+89		;bcb0   ; seguir por donde iba
v_efecto_con_musica:
	jr $+112		;bcb2   ; un efecto en el canal B sin parar la musica: no lo pide nadie

; ----------------------------------------------------------------------
; DATOS varMusica: No repetir, ritmo de los efectos y si se pisan
;   0xbcb4..0xbcb7  (3 bytes)
DATA_varMusica:
	defb 000h,005h,000h	; bcb4

; ======================================================================
; CODIGO 0xbcb7..0xbe37  (384 bytes)
; ======================================================================


musica:
	ld hl,(0d098h)		;bcb7   ; la lista de la cancion
	di			;bcba
	ld (0be39h),hl		;bcbb   ; para volver al final
musica_lista:
	ld (0be37h),hl		;bcbe   ; a por donde va la lista de la cancion
musica_trozo:
	ld hl,(0be37h)		;bcc1   ; por donde va la lista de la cancion
	ld iy,0be3bh		;bcc4   ; los tres canales
	ld b,003h		;bcc8   ; tres
musica_canal:
	ld (iy+000h),000h		;bcca   ; volumen al principio
	ld (iy+001h),000h		;bcce   ; nota nueva ya
	ld e,(hl)			;bcd2   ; las notas de este canal
	inc hl			;bcd3
	ld d,(hl)			;bcd4
	inc hl			;bcd5
	ld a,e			;bcd6
	and d			;bcd7
	cp 0ffh		;bcd8   ; 0xFFFF: se acabo la lista
	jr nz,musica_canal_pone		;bcda
	ld a,(0bcb4h)		;bcdc   ; la cancion no se repite
	or a			;bcdf   ; hay que parar?
	ld a,000h		;bce0
	ld (0bcb4h),a		;bce2   ; a la cancion no se repite
	jr nz,para_musica		;bce5   ; si
	ld hl,(0be39h)		;bce7   ; no: otra vez desde el principio
	jr musica_lista		;bcea
musica_canal_pone:
	ld (iy+002h),e		;bcec   ; sus notas
	ld (iy+003h),d		;bcef   ; sus notas
	ld de,00008h		;bcf2   ; ocho bytes por canal
	add iy,de		;bcf5
	djnz musica_canal		;bcf7
	ld e,(hl)			;bcf9   ; y la envolvente
	inc hl			;bcfa
	ld d,(hl)			;bcfb
	inc hl			;bcfc
	ld (0be37h),hl		;bcfd   ; a por donde va la lista de la cancion
	ld hl,0be57h		;bd00   ; la envolvente
	ex de,hl			;bd03
	ld bc,0001eh		;bd04   ; 30 volumenes
	ldir		;bd07   ; se copian
sigue_musica:
	ld hl,toca_musica		;bd09
pon_musica:
	di			;bd0c
	ld a,007h		;bd0d   ; registro 7
	ld c,0b8h		;bd0f   ; tonos si, ruidos no
	call escribe_psg_m		;bd11   ; al PSG
	xor a			;bd14
	ld (0be53h),a		;bd15   ; a hay un efecto con musica
	ld (0d49bh),hl		;bd18   ; en el call de la interrupcion
	jr musica_ei		;bd1b
para_musica:
	ld hl,toca_efecto_solo		;bd1d   ; solo los efectos que van con la musica
	jr pon_musica		;bd20
efecto_con_musica:
	ld hl,(0be45h)		;bd22   ; las notas del canal B
	ld a,h			;bd25
	or l			;bd26
	ret nz			;bd27   ; el canal B de la cancion esta en uso
	ld a,(0be53h)		;bd28   ; hay un efecto con musica
	or a			;bd2b
	jr z,efecto_con_musica_pone		;bd2c   ; no hay otro
	ld a,(0bcb6h)		;bd2e   ; no pisar un efecto con otro
	or a			;bd31
	ret nz			;bd32   ; hay otro, y no se pisa
efecto_con_musica_pone:
	ld hl,(0d09ah)		;bd33   ; el dibujo o el sonido
	di			;bd36
	ld (0be55h),hl		;bd37   ; a por donde va
	ld hl,00001h		;bd3a   ; en marcha y sin espera
	ld (0be53h),hl		;bd3d   ; a hay un efecto con musica
	ld a,009h		;bd40   ; registro 9
	ld c,010h		;bd42
	call escribe_psg_m		;bd44   ; al PSG
	ld a,006h		;bd47   ; registro 6
	ld c,01fh		;bd49
	call escribe_psg_m		;bd4b   ; al PSG
	ei			;bd4e
	ret			;bd4f
musica_ei:
	call 00090h		;bd50   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
musica_ei_2:
	ei			;bd53   ; mientras se cambia de trozo dentro de la interrupcion, este ei pasa a ser un nop (0xBD8C)
	ret			;bd54
calla_b:
	ld c,000h		;bd55   ; nadie llega aqui
	jp escribe_psg_m		;bd57

; ----------------------------------------------------------------------
; Entra en cada cuadro por la interrupcion, en el menu
; ----------------------------------------------------------------------
toca_musica:
	ld iy,0be3bh		;bd5a   ; los tres canales de la cancion
	ld b,003h		;bd5e
toca_musica_canal:
	push bc			;bd60
	ld l,(iy+002h)		;bd61   ; sus notas
	ld h,(iy+003h)		;bd64   ; sus notas
	ld a,h			;bd67
	or l			;bd68
	jr z,toca_musica_sig		;bd69   ; este canal no toca
	ld a,(iy+001h)		;bd6b   ; los cuadros de la nota
	or a			;bd6e
	jr z,toca_musica_nota		;bd6f   ; nota nueva
	dec (iy+001h)		;bd71   ; la de antes, un cuadro mas
	jr toca_musica_envolvente		;bd74
toca_musica_nota:
	ld a,(hl)			;bd76   ; los cuadros que dura
	dec a			;bd77
	ld (iy+001h),a		;bd78   ; los cuadros de la nota
	ld (iy+000h),0ffh		;bd7b   ; la envolvente, desde el principio
	inc hl			;bd7f
	ld d,(iy+006h)		;bd80   ; su registro
	call escribe_tono		;bd83   ; el tono
	ld a,(hl)			;bd86
	cp 0ffh		;bd87
	jr nz,toca_musica_apunta		;bd89   ; sigue la nota
	xor a			;bd8b   ; 0xFF: el trozo siguiente de los tres canales
	ld (musica_ei_2),a		;bd8c   ; escribe dentro de la instruccion de 0xBD53
	call musica_trozo		;bd8f
	ld a,0fbh		;bd92   ; y el ei, como estaba
	ld (musica_ei_2),a		;bd94   ; escribe dentro de la instruccion de 0xBD53
	pop bc			;bd97
	jr toca_efecto_solo		;bd98
toca_musica_apunta:
	ld (iy+002h),l		;bd9a   ; sus notas
	ld (iy+003h),h		;bd9d   ; sus notas
toca_musica_envolvente:
	ld a,(iy+000h)		;bda0   ; por donde va la envolvente
	cp 009h		;bda3   ; la envolvente se queda en el decimo volumen
	jr z,toca_musica_volumen		;bda5
	inc (iy+000h)		;bda7   ; por donde va la envolvente
toca_musica_volumen:
	call volumen_de_nota		;bdaa   ; el volumen que toca
toca_musica_sig:
	ld de,00008h		;bdad   ; ocho bytes por canal
	add iy,de		;bdb0
	pop bc			;bdb2
	djnz toca_musica_canal		;bdb3
toca_efecto_solo:
	ld a,(0be53h)		;bdb5   ; hay un efecto con musica
	or a			;bdb8
	ret z			;bdb9   ; no hay ninguno
	ld a,(0be54h)		;bdba   ; los cuadros de su nota
	or a			;bdbd
	jr z,efecto_solo_nota		;bdbe   ; nota nueva
	dec a			;bdc0
	ld (0be54h),a		;bdc1   ; a los cuadros de su nota
	ret			;bdc4   ; la de antes, un cuadro mas
efecto_solo_nota:
	ld a,(0bcb5h)		;bdc5   ; el ritmo del efecto con musica
	ld (0be54h),a		;bdc8   ; a los cuadros de su nota
	ld hl,(0be55h)		;bdcb   ; por donde va
	ld a,(hl)			;bdce
	cp 0ffh		;bdcf
	jr nz,efecto_solo_mezcla		;bdd1   ; no ha acabado
	xor a			;bdd3
	ld (0be53h),a		;bdd4   ; a hay un efecto con musica
	ld c,000h		;bdd7   ; volumen 0
	jr volumen_b		;bdd9
efecto_solo_mezcla:
	ld d,a			;bddb
	bit 2,d		;bddc   ; bit 2: con ruido o con tono
	jr z,efecto_solo_tono		;bdde
	ld c,0a8h		;bde0   ; con ruido
	jr efecto_solo_pone		;bde2
efecto_solo_tono:
	ld c,0b8h		;bde4
efecto_solo_pone:
	ld a,007h		;bde6   ; registro 7
	call escribe_psg_m		;bde8   ; al PSG
	inc hl			;bdeb
	ld c,(hl)			;bdec   ; el tono
	inc hl			;bded
	ld (0be55h),hl		;bdee   ; a por donde va
	ld a,002h		;bdf1   ; registro 2
	push af			;bdf3
	call escribe_psg_m		;bdf4   ; al PSG
	ld a,d			;bdf7
	and 003h		;bdf8   ; los dos bits altos
	ld c,a			;bdfa
	pop af			;bdfb
	inc a			;bdfc
	call escribe_psg_m		;bdfd   ; al PSG
	ld c,d			;be00
	srl c		;be01   ; y el volumen
	srl c		;be03
	srl c		;be05
	srl c		;be07
volumen_b:
	ld a,009h		;be09   ; registro 9
	jr escribe_psg_m		;be0b
escribe_tono:
	ld a,d			;be0d
	ld c,(hl)			;be0e   ; el byte bajo
	inc hl			;be0f
	call escribe_psg_m		;be10   ; al PSG
	ld a,d			;be13
	inc a			;be14
	ld c,(hl)			;be15   ; y el alto
	inc hl			;be16
	jr escribe_psg_m		;be17
volumen_de_nota:
	ld c,000h		;be19
	dec hl			;be1b
	ld a,(hl)			;be1c
	dec hl			;be1d
	or (hl)			;be1e
	jr z,volumen_pone		;be1f   ; tono 0: es un silencio
	ld e,(iy+000h)		;be21   ; por donde va la envolvente
	ld d,000h		;be24
	ld l,(iy+004h)		;be26   ; la envolvente
	ld h,(iy+005h)		;be29   ; su envolvente
	add hl,de			;be2c
	ld c,(hl)			;be2d
volumen_pone:
	ld a,(iy+007h)		;be2e   ; el registro del volumen del canal
escribe_psg_m:
	ld e,c			;be31
	call 00093h		;be32   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	di			;be35
	ret			;be36

; ----------------------------------------------------------------------
; DATOS pListaMusica: Por donde va la lista de la cancion y donde empieza
;   0xbe37..0xbe3b  (4 bytes)
DATA_pListaMusica:
	defb 000h,000h,000h,000h	; be37

; ----------------------------------------------------------------------
; DATOS canalesMusica: Los tres canales: volumen, cuadros, notas, envolvente,
;   registro del tono y del volumen
;   0xbe3b..0xbe53  (24 bytes)
DATA_canalesMusica:
	defb 000h,000h,000h,000h,057h,0beh,000h,008h	; be3b  ....W...
	defb 000h,000h,000h,000h,061h,0beh,002h,009h	; be43  ....a...
	defb 000h,000h,000h,000h,06bh,0beh,004h,00ah	; be4b  ....k...

; ----------------------------------------------------------------------
; DATOS efectoMusica: El efecto que va con la musica: en marcha, cuadros y
;   notas
;   0xbe53..0xbe57  (4 bytes)
DATA_efectoMusica:
	defb 000h,000h,000h,000h	; be53

; ----------------------------------------------------------------------
; DATOS envolvente: La envolvente que suena: 30 volumenes
;   0xbe57..0xbe75  (30 bytes)
DATA_envolvente:
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; be57  ..........
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; be61  ..........
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; be6b  ..........

; ----------------------------------------------------------------------
; DATOS resto_be75: Notas sueltas, como las de 0xBB63. No las apunta nadie
;   0xbe75..0xbe99  (36 bytes)
DATA_resto_be75:
	defb 0c9h,003h,017h,003h,017h,003h,017h,003h,017h,003h,017h,083h,017h,003h,017h,003h	; be75  ................
	defb 017h,003h,017h,003h,017h,003h,017h,003h,017h,003h,017h,000h,000h,014h,063h,079h	; be85  ..............cy
	defb 004h,003h,00fh,007h	; be95

; ----------------------------------------------------------------------
; DATOS resto_be99: Once bytes sin uso conocido
;   0xbe99..0xbea4  (11 bytes)

; ----------------------------------------------------------------------
; ===== LAS PATRULLAS ===== Varias naves que hacen el mismo recorrido, una detras de otra. Solo hay una patrulla a la vez. Su ficha:
; [sin uso][dibujo][naves][pasos][cuadros entre naves menos uno][hacia donde sale la siguiente][y cuanto: Y, X][Y][X][avance en Y][en X] y
; detras los pasos, en direcciones de la palanca
; ----------------------------------------------------------------------
DATA_resto_be99:
	defb 00fh,000h,000h,000h,007h,015h,0c7h,050h,046h,0b4h,046h	; be99  .......PF.F

; ----------------------------------------------------------------------
; DATOS posNaves: La Y y la X de cada nave: sitio para diez
;   0xbea4..0xbeb8  (20 bytes)
DATA_posNaves:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bea4  ................
	defb 000h,000h,000h,000h	; beb4

; ----------------------------------------------------------------------
; DATOS estadoNaves: En que esta cada nave: 1 espera, 0 vuela, 2 a 6 explota,
;   10 ya no esta
;   0xbeb8..0xbec2  (10 bytes)
DATA_estadoNaves:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beb8  ..........

; ----------------------------------------------------------------------
; DATOS varPatrulla: El recorrido, los cuadros que lleva, las naves que
;   quedan, la que se mira, el paso y la ficha
;   0xbec2..0xbecb  (9 bytes)
DATA_varPatrulla:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; bec2  .........

; ======================================================================
; CODIGO 0xbecb..0xc2ba  (1007 bytes)
; ======================================================================


patrulla:
	ld a,(08856h)		;becb   ; las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	cp 005h		;bece
	jp z,mueve_patrulla		;bed0   ; en marcha
	cp 00ah		;bed3
	jp z,sale_patrulla		;bed5   ; ninguna: toca sacar otra?
	ld (0bec9h),ix		;bed8   ; acaba de salir
	ld bc,0000ch		;bedc   ; los pasos empiezan 12 bytes mas alla
	push ix		;bedf
	pop hl			;bee1
	add hl,bc			;bee2
	ld (0bec2h),hl		;bee3   ; a el recorrido de la patrulla
	ld a,000h		;bee6   ; cuadro 0
	ld (0bec4h),a		;bee8   ; a los cuadros de la patrulla
	call coloca_naves		;beeb   ; pone cada nave en su sitio
	ld a,(ix+002h)		;beee   ; cuantas naves
	ld (0bec5h),a		;bef1   ; a las naves que quedan
	ld a,005h		;bef4   ; 5: en marcha
	ld (08856h),a		;bef6   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	ld b,(ix+002h)		;bef9   ; tantas como naves
	ld hl,0beb8h		;befc   ; en que esta cada nave
	ld a,001h		;beff   ; 1: esperan
patrulla_espera:
	ld (hl),a			;bf01
	inc hl			;bf02
	djnz patrulla_espera		;bf03
	jp mueve_patrulla		;bf05
coloca_naves:
	ld a,(ix+002h)		;bf08   ; cuantas naves
	ld (0bec6h),a		;bf0b   ; a la nave que se mira
	ld hl,0bea4h		;bf0e   ; las naves de la patrulla: Y y X
	ld b,(ix+009h)		;bf11   ; su X
	ld c,(ix+008h)		;bf14   ; y su Y
	ld d,(ix+00ah)		;bf17   ; se guarda lo que avanza
	ld e,(ix+00bh)		;bf1a   ; lo que avanza en X
	ld (0bec7h),de		;bf1d   ; a el paso de la patrulla
	ld d,(ix+006h)		;bf21   ; y se pone lo que separa una nave de otra
	ld e,(ix+007h)		;bf24   ; cuanto, en X
	ld (ix+00ah),d		;bf27   ; lo que avanza en Y
	ld (ix+00bh),e		;bf2a   ; lo que avanza en X
coloca_nave:
	ld (hl),c			;bf2d
	inc hl			;bf2e
	ld (hl),b			;bf2f
	inc hl			;bf30
	ld a,(0bec6h)		;bf31   ; la nave que se mira
	dec a			;bf34
	jp z,coloca_naves_fin		;bf35   ; todas
	ld (0bec6h),a		;bf38   ; a la nave que se mira
	ld a,(ix+005h)		;bf3b   ; hacia donde
	call mueve_nave_en		;bf3e   ; el sitio de la siguiente
	jp coloca_nave		;bf41
coloca_naves_fin:
	ld de,(0bec7h)		;bf44   ; el paso de la patrulla
	ld (ix+00ah),d		;bf48   ; lo que avanza en Y
	ld (ix+00bh),e		;bf4b   ; lo que avanza en X
	ret			;bf4e
mueve_patrulla:
	ld hl,0bea4h		;bf4f   ; las naves de la patrulla: Y y X
	ld bc,0beb8h		;bf52   ; en que esta cada nave
	ld ix,(0bec9h)		;bf55   ; la ficha de la patrulla
	ld iy,(0bec2h)		;bf59   ; el recorrido de la patrulla
	ld a,(ix+002h)		;bf5d   ; cuantas naves
	ld (0bec6h),a		;bf60   ; a la nave que se mira
mueve_nave:
	ld a,(bc)			;bf63
	cp 001h		;bf64
	jp z,nave_vuela		;bf66   ; esperando
	cp 000h		;bf69
	jp z,nave_vuela		;bf6b   ; volando
	cp 00ah		;bf6e
	jp z,nave_siguiente		;bf70   ; ya no esta
	jp nave_explota		;bf73   ; explotando
nave_vuela:
	call le_toca		;bf76   ; le toca moverse?
	jp z,nave_siguiente		;bf79   ; no
	call espera_de_nave		;bf7c   ; cuanto tarda en salir
	ld e,a			;bf7f
	ld a,(0bec4h)		;bf80   ; los cuadros de la patrulla
	sub e			;bf83   ; su paso: los cuadros menos esa espera
	ld (0bf89h),a		;bf84   ; lo escribe dentro de la instruccion siguiente
	ld a,(iy+000h)		;bf87   ; la direccion
	call nave_paso		;bf8a   ; se mueve, se pinta y se miran los choques
nave_siguiente:
	ld a,(0bec6h)		;bf8d   ; la nave que se mira
	dec a			;bf90
	jp z,patrulla_cuadro		;bf91   ; era la ultima
	ld (0bec6h),a		;bf94   ; a la nave que se mira
	inc bc			;bf97
	inc hl			;bf98   ; su Y y su X
	inc hl			;bf99
	jp mueve_nave		;bf9a
patrulla_cuadro:
	ld a,(0bec4h)		;bf9d   ; los cuadros de la patrulla
	inc a			;bfa0   ; un cuadro mas
	ld (0bec4h),a		;bfa1   ; a los cuadros de la patrulla
	ret			;bfa4
nave_explota:
	cp 00ah		;bfa5
	jp z,nave_siguiente		;bfa7
	cp 002h		;bfaa   ; 2: el dibujo 0
	jp z,nave_explota_0		;bfac
	cp 003h		;bfaf   ; 3: el 1
	jp z,nave_explota_1		;bfb1
	cp 004h		;bfb4   ; 4: el 2
	jp z,nave_explota_2		;bfb6
	cp 005h		;bfb9   ; 5: el 3
	jp z,nave_explota_3		;bfbb
	cp 006h		;bfbe   ; 6: el 4 y se acaba
	jp z,nave_explota_4		;bfc0
nave_explota_0:
	inc a			;bfc3
	ld (bc),a			;bfc4
	ld a,000h		;bfc5
	jp nave_explota_pinta		;bfc7
nave_explota_1:
	inc a			;bfca
	ld (bc),a			;bfcb
	ld a,001h		;bfcc
	jp nave_explota_pinta		;bfce
nave_explota_2:
	inc a			;bfd1
	ld (bc),a			;bfd2
	ld a,002h		;bfd3
	jp nave_explota_pinta		;bfd5
nave_explota_3:
	inc a			;bfd8
	ld (bc),a			;bfd9
	ld a,003h		;bfda
	jp nave_explota_pinta		;bfdc
nave_explota_4:
	ld a,00ah		;bfdf   ; ya no esta
	ld (bc),a			;bfe1
	ld a,(0bec5h)		;bfe2   ; las naves que quedan
	dec a			;bfe5
	jp z,sale_patrulla		;bfe6   ; era la ultima: se acaba la patrulla
	ld (0bec5h),a		;bfe9   ; a las naves que quedan
	ld a,004h		;bfec   ; el dibujo 4
nave_explota_pinta:
	push bc			;bfee
	push hl			;bfef
	ld c,(hl)			;bff0   ; su Y
	inc hl			;bff1
	ld b,(hl)			;bff2   ; su X
	call busca_dibujo		;bff3   ; HL, el dibujo
	push iy		;bff6
	push ix		;bff8
	call v_pinta_dibujo		;bffa   ; lo pinta
	pop ix		;bffd
	pop iy		;bfff
	pop hl			;c001
	pop bc			;c002
	jp nave_siguiente		;c003

; ----------------------------------------------------------------------
; Mira si la nave tiene paso que dar: Z si aun espera o ya ha acabado
; ----------------------------------------------------------------------
le_toca:
	call espera_de_nave		;c006   ; cuanto tarda en salir
	ld e,a			;c009
	ld a,(0bec4h)		;c00a   ; los cuadros de la patrulla
	sub e			;c00d   ; los cuadros menos esa espera
	ld e,(ix+003h)		;c00e   ; cuantos pasos
	cp e			;c011
	jp nc,no_le_toca		;c012   ; aun espera, o ya no le quedan pasos
	ld a,000h		;c015   ; volando
	ld (bc),a			;c017
	ld a,003h		;c018
	cp 064h		;c01a   ; no es 0x64: vuelve con NZ
	ret			;c01c
no_le_toca:
	ld a,(bc)			;c01d
	cp 000h		;c01e
	jp nz,no_le_toca_fin		;c020   ; esperando, o explotando
	ld a,00ah		;c023   ; ha acabado el recorrido
	ld (bc),a			;c025
	ld a,(0bec5h)		;c026   ; las naves que quedan
	dec a			;c029
	jp z,patrulla_acaba		;c02a   ; era la ultima
	ld (0bec5h),a		;c02d   ; a las naves que quedan
no_le_toca_fin:
	ld a,001h		;c030
	cp 001h		;c032   ; vuelve con Z
	ret			;c034
espera_de_nave:
	ld a,(0bec6h)		;c035   ; la nave que se mira
	ld e,a			;c038
	ld a,(ix+002h)		;c039   ; cuantas naves
	sub e			;c03c   ; que nave es, desde 0
	ld e,(ix+004h)		;c03d   ; los cuadros entre naves
	ld d,a			;c040
espera_de_nave_suma:
	add a,d			;c041   ; nave x (separacion + 1)
	dec e			;c042
	jp nz,espera_de_nave_suma		;c043
	ret			;c046
nave_paso:
	push bc			;c047
	push hl			;c048
	ld c,(hl)			;c049   ; su Y
	inc hl			;c04a
	ld b,(hl)			;c04b   ; su X
	call mueve_nave_en		;c04c   ; se mueve
	dec hl			;c04f
	ld (hl),c			;c050
	inc hl			;c051
	ld (hl),b			;c052
	call dibujo_de_patrulla		;c053   ; HL, su dibujo
	push ix		;c056
	push iy		;c058
	call v_pinta_dibujo		;c05a   ; la pinta
	pop iy		;c05d
	pop ix		;c05f
	pop hl			;c061
	pop bc			;c062
	push bc			;c063
	push hl			;c064
	ld c,(hl)			;c065
	inc hl			;c066
	ld b,(hl)			;c067
	ld de,(08854h)		;c068   ; la nave: Y y X
	ld a,004h		;c06c   ; la nave del jugador, cuatro medios caracteres de lado
	ld (0c2bdh),a		;c06e   ; a el lado del segundo cuerpo
	ld a,005h		;c071   ; y esta, cinco
	call se_tocan		;c073   ; se tocan?
	jp z,patrulla_mata		;c076
	pop hl			;c079
	pop bc			;c07a
	call tiros_y_patrulla		;c07b   ; le han dado?
	ret			;c07e
dibujo_de_patrulla:
	ld a,(ix+001h)		;c07f   ; el de su ficha
busca_dibujo:
	ld hl,05cf8h		;c082   ; los dibujos de la fase
	cp 000h		;c085   ; el primero
	ret z			;c087
	push bc			;c088
	ld bc,00093h		;c089   ; 147 bytes cada uno
busca_dibujo_suma:
	add hl,bc			;c08c
	dec a			;c08d
	jp nz,busca_dibujo_suma		;c08e
	pop bc			;c091
	ret			;c092

; ----------------------------------------------------------------------
; Como 0xA5C7, con lo que avanza en los bytes 10 y 11 de la ficha
; ----------------------------------------------------------------------
mueve_nave_en:
	cp 000h		;c093
	ret z			;c095   ; quieta
	cp 001h		;c096
	jp z,nave_arriba		;c098   ; hacia arriba
	cp 008h		;c09b
	jp z,nave_arriba		;c09d
	cp 002h		;c0a0
	jp z,nave_arriba		;c0a2
	cp 005h		;c0a5
	jp z,nave_abajo		;c0a7   ; hacia abajo
	cp 004h		;c0aa
	jp z,nave_abajo		;c0ac
	cp 006h		;c0af
	jp z,nave_abajo		;c0b1
	cp 003h		;c0b4
	jp z,nave_derecha		;c0b6   ; derecha
	jp nave_izquierda		;c0b9   ; izquierda
nave_arriba:
	cp 008h		;c0bc
	call z,nave_izquierda		;c0be   ; 8: y a la izquierda
	cp 002h		;c0c1
	call z,nave_derecha		;c0c3   ; 2: y a la derecha
	ld a,c			;c0c6
	ld c,(ix+00ah)		;c0c7   ; lo que avanza en Y
	sub c			;c0ca
	ld c,a			;c0cb
	ret			;c0cc
nave_abajo:
	cp 006h		;c0cd
	call z,nave_izquierda		;c0cf   ; 6: y a la izquierda
	cp 004h		;c0d2
	call z,nave_derecha		;c0d4   ; 4: y a la derecha
	ld a,(ix+00ah)		;c0d7   ; lo que avanza en Y
	add a,c			;c0da
	ld c,a			;c0db
	ret			;c0dc
nave_izquierda:
	ld a,b			;c0dd
	ld b,(ix+00bh)		;c0de   ; lo que avanza en X
	sub b			;c0e1
	ld b,a			;c0e2
	ld a,064h		;c0e3   ; para que no case con ninguna otra direccion
	ret			;c0e5
nave_derecha:
	ld a,(ix+00bh)		;c0e6   ; lo que avanza en X
	add a,b			;c0e9
	ld b,a			;c0ea
	ld a,064h		;c0eb   ; lo mismo
	ret			;c0ed

; ----------------------------------------------------------------------
; Los tiros contra una nave de la patrulla. Igual que 0xA69D
; ----------------------------------------------------------------------
tiros_y_patrulla:
	push bc			;c0ee
	push hl			;c0ef
	ld (0c2cdh),bc		;c0f0   ; a en que esta la nave de la patrulla
	ld c,(hl)			;c0f4   ; su Y
	inc hl			;c0f5
	ld b,(hl)			;c0f6   ; su X
	ld a,006h		;c0f7   ; los seis primeros tiros
	ld (0c2c6h),a		;c0f9   ; a los tiros que faltan
	ld hl,0fde8h		;c0fc   ; los tiros: ocho de cinco bytes
tiros_y_patrulla_uno:
	ld a,(hl)			;c0ff
	ld (0c2cbh),hl		;c100   ; a el tiro que se mira
	cp 000h		;c103
	jp z,tiros_y_patrulla_salta		;c105   ; libre
	cp 006h		;c108
	jp z,triple_y_patrulla		;c10a   ; triple
	cp 007h		;c10d
	jp z,triple_y_patrulla		;c10f   ; de la clase 7 no hay ninguno
	cp 005h		;c112
	jp z,doble_y_patrulla		;c114   ; de la clase 5, tampoco
	cp 004h		;c117
	jp z,doble_y_patrulla		;c119   ; doble
	inc hl			;c11c
	ld e,(hl)			;c11d   ; su Y
	inc hl			;c11e
	ld d,(hl)			;c11f   ; su X
	inc hl			;c120
	inc hl			;c121
	inc hl			;c122
	ld a,002h		;c123   ; dos medios caracteres de lado
	ld (0c2bdh),a		;c125   ; a el lado del segundo cuerpo
	ld a,006h		;c128   ; y la nave, seis
	push bc			;c12a
	push hl			;c12b
	call se_tocan		;c12c   ; se tocan?
	pop hl			;c12f
	pop bc			;c130
	jp z,patrulla_dada		;c131   ; si
	jp tiros_y_patrulla_sig		;c134   ; no
tiros_y_patrulla_salta:
	inc hl			;c137
	inc hl			;c138
	inc hl			;c139
	inc hl			;c13a
	inc hl			;c13b
tiros_y_patrulla_sig:
	ld a,(0c2c6h)		;c13c   ; los tiros que faltan
	dec a			;c13f
	ld (0c2c6h),a		;c140   ; a los tiros que faltan
	jp nz,tiros_y_patrulla_uno		;c143
	pop hl			;c146
	pop bc			;c147
	ret			;c148
patrulla_dada:
	ld a,000h		;c149   ; el tiro se gasta
	ld hl,(0c2cbh)		;c14b   ; el tiro que se mira
	ld (hl),a			;c14e
patrulla_tocada:
	ld a,002h		;c14f   ; empieza a explotar
	ld de,(0c2cdh)		;c151   ; en que esta la nave de la patrulla
	ld (de),a			;c155
	ld hl,0cfeeh		;c156   ; el sonido de la explosion
	ld (0d09ah),hl		;c159   ; a el dibujo o el sonido
	ld a,001h		;c15c   ; canal B
	ld (0d098h),a		;c15e   ; a la fila, la linea o el canal
	ld (0bb87h),a		;c161   ; cuadros de espera entre notas
	push ix		;c164
	push iy		;c166
	call v_efecto		;c168   ; suena
	pop iy		;c16b
	pop ix		;c16d
	ld a,001h		;c16f
	ld (08864h),a		;c171   ; a hay puntos que sumar
	pop hl			;c174
	pop bc			;c175
	ret			;c176
triple_y_patrulla:
	inc hl			;c177
	ld e,(hl)			;c178
	inc hl			;c179
	ld d,(hl)			;c17a
	inc hl			;c17b
	inc hl			;c17c
	inc hl			;c17d
	ld a,002h		;c17e   ; dos medios caracteres de lado
	ld (0c2bdh),a		;c180   ; a el lado del segundo cuerpo
	ld a,006h		;c183   ; y la nave, seis
	push bc			;c185
	push de			;c186
	push hl			;c187
	call se_tocan		;c188   ; le da el del centro?
	pop hl			;c18b
	pop de			;c18c
	pop bc			;c18d
	jp z,centro_da_p		;c18e   ; si
	ld a,(0885ch)		;c191   ; cuanto se han separado los tres tiros
	add a,e			;c194   ; el de abajo
	ld e,a			;c195
	ld a,002h		;c196   ; dos
	ld (0c2bdh),a		;c198   ; a el lado del segundo cuerpo
	ld a,006h		;c19b   ; seis
	push bc			;c19d
	push hl			;c19e
	push de			;c19f
	call se_tocan		;c1a0   ; le da?
	pop de			;c1a3
	pop hl			;c1a4
	pop bc			;c1a5
	jp z,abajo_da_p		;c1a6   ; si
	push hl			;c1a9   ; el de arriba
	ld a,(0885ch)		;c1aa   ; cuanto se han separado los tres tiros
	ld l,a			;c1ad
	ld a,e			;c1ae
	sub l			;c1af
	sub l			;c1b0
	ld e,a			;c1b1
	pop hl			;c1b2
	ld a,002h		;c1b3   ; dos
	ld (0c2bdh),a		;c1b5   ; a el lado del segundo cuerpo
	ld a,006h		;c1b8   ; seis
	push bc			;c1ba
	push hl			;c1bb
	call se_tocan		;c1bc   ; le da?
	pop hl			;c1bf
	pop bc			;c1c0
	jp z,arriba_da_p		;c1c1   ; si
	jp tiros_y_patrulla_sig		;c1c4   ; ninguno
centro_da_p:
	ld a,(0885dh)		;c1c7   ; cuales de los tres tiros han dado ya
	bit 1,a		;c1ca   ; la primera vez
	jp z,centro_da_p_si		;c1cc
	pop hl			;c1cf   ; ese tiro ya se gasto
	pop bc			;c1d0
	ret			;c1d1
centro_da_p_si:
	set 1,a		;c1d2
	ld (0885dh),a		;c1d4   ; a cuales de los tres tiros han dado ya
	jp patrulla_tocada		;c1d7
abajo_da_p:
	ld a,(0885dh)		;c1da   ; cuales de los tres tiros han dado ya
	bit 0,a		;c1dd   ; la primera vez
	jp z,abajo_da_p_si		;c1df
	pop hl			;c1e2   ; ese tiro ya se gasto
	pop bc			;c1e3
	ret			;c1e4
abajo_da_p_si:
	set 0,a		;c1e5
	ld (0885dh),a		;c1e7   ; a cuales de los tres tiros han dado ya
	jp patrulla_tocada		;c1ea
arriba_da_p:
	ld a,(0885dh)		;c1ed   ; cuales de los tres tiros han dado ya
	bit 2,a		;c1f0   ; la primera vez
	jp z,arriba_da_p_si		;c1f2
	pop hl			;c1f5   ; ese tiro ya se gasto
	pop bc			;c1f6
	ret			;c1f7
arriba_da_p_si:
	set 2,a		;c1f8
	ld (0885dh),a		;c1fa   ; a cuales de los tres tiros han dado ya
	jp patrulla_tocada		;c1fd
doble_y_patrulla:
	inc hl			;c200
	ld e,(hl)			;c201
	inc hl			;c202
	ld d,(hl)			;c203
	inc hl			;c204
	inc hl			;c205
	inc hl			;c206
	ld a,003h		;c207   ; tres medios caracteres de lado
	ld (0c2bdh),a		;c209   ; a el lado del segundo cuerpo
	ld a,006h		;c20c   ; y la nave, seis
	push hl			;c20e
	push bc			;c20f
	call se_tocan		;c210   ; se tocan?
	pop bc			;c213
	pop hl			;c214
	jp z,patrulla_tocada		;c215   ; si, y el tiro doble no se gasta
	jp tiros_y_patrulla_sig		;c218   ; no

; ----------------------------------------------------------------------
; ===== DOS CUERPOS ===== Se tocan? En BC, la esquina del primero; en DE, la del segundo; A y 0xC2BD, sus lados en medios caracteres. El alto
; sale del lado: 5 x lado - 6 lineas. Mira si alguna esquina del segundo cae dentro del primero. Z si se tocan
; ----------------------------------------------------------------------
esquina_dentro:
	ld a,b			;c21b
	cp d			;c21c
	jp nc,esquina_borde_x		;c21d   ; la X, a la izquierda del primero
	ld a,(0c2beh)		;c220   ; el lado del primero
	add a,b			;c223
	cp d			;c224   ; el borde derecho
	jp nc,esquina_dentro_y		;c225   ; cae dentro
	ld a,001h		;c228
	cp 064h		;c22a   ; NZ: fuera
	ret			;c22c
esquina_borde_x:
	jp z,esquina_dentro_y		;c22d   ; justo en el borde vale
	ld a,001h		;c230
	cp 064h		;c232
	ret			;c234
esquina_dentro_y:
	ld a,c			;c235
	cp e			;c236
	jp nc,esquina_borde_y		;c237   ; la Y, por encima
	ld a,(0c2c1h)		;c23a   ; el alto del primero
	add a,c			;c23d
	cp e			;c23e   ; el borde de abajo
	jp nc,esquina_si		;c23f   ; cae dentro
	ld a,001h		;c242
	cp 064h		;c244   ; NZ: fuera
	ret			;c246
esquina_borde_y:
	jp z,esquina_si		;c247   ; justo en el borde vale
	ld a,000h		;c24a
	cp 064h		;c24c
	ret			;c24e
esquina_si:
	ld a,064h		;c24f
	cp 064h		;c251   ; Z: dentro
	ret			;c253
se_tocan:
	ld (0c2beh),a		;c254   ; a el lado del primero
	ld h,a			;c257
	ld l,004h		;c258   ; por cinco
se_tocan_alto1:
	add a,h			;c25a
	dec l			;c25b
	jp nz,se_tocan_alto1		;c25c
	sub 006h		;c25f   ; menos seis
	ld (0c2c1h),a		;c261   ; a el alto del primero
	ld a,(0c2bdh)		;c264   ; el lado del segundo cuerpo
	ld (0c2bfh),a		;c267   ; a el lado del segundo
	ld h,a			;c26a
	ld l,004h		;c26b   ; por cinco
se_tocan_alto2:
	add a,h			;c26d
	dec l			;c26e
	jp nz,se_tocan_alto2		;c26f
	sub 006h		;c272   ; menos seis
	ld (0c2c0h),a		;c274   ; a el alto del segundo
	call esquina_dentro		;c277   ; arriba a la izquierda
	jp z,se_tocan_si		;c27a
	push de			;c27d
	ld a,(0c2bfh)		;c27e   ; el lado del segundo
	add a,d			;c281   ; la esquina de la derecha
	ld d,a			;c282
	call esquina_dentro		;c283   ; arriba a la derecha
	pop de			;c286
	jp z,se_tocan_si		;c287
	ld a,(0c2c0h)		;c28a   ; el alto del segundo
	add a,e			;c28d   ; la de abajo
	ld e,a			;c28e
	call esquina_dentro		;c28f   ; abajo a la izquierda
	jp z,se_tocan_si		;c292
	ld a,(0c2bfh)		;c295   ; el lado del segundo
	add a,d			;c298   ; la ultima
	ld d,a			;c299
	call esquina_dentro		;c29a   ; abajo a la derecha
	jp z,se_tocan_si		;c29d
	ld a,002h		;c2a0
	cp 064h		;c2a2   ; NZ: no se tocan
	ret			;c2a4
se_tocan_si:
	ld a,064h		;c2a5
	cp 064h		;c2a7   ; Z: se tocan
	ret			;c2a9
patrulla_mata:
	ld a,001h		;c2aa
	ld (0885eh),a		;c2ac   ; a la nave ha chocado
	pop hl			;c2af   ; tira lo que habia guardado
	pop bc			;c2b0
	ld a,002h		;c2b1   ; y la nave de la patrulla explota tambien
	ld (bc),a			;c2b3
	ld a,000h		;c2b4   ; la patrulla queda para empezar otra vez
	ld (08856h),a		;c2b6   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	ret			;c2b9

; ----------------------------------------------------------------------
; DATOS varChoques: Lados, altos, contadores y punteros de los choques;
;   algunos no los usa nadie
;   0xc2ba..0xc2cf  (21 bytes)
DATA_varChoques:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,0b4h,046h,000h	; c2ba  ..............F.
	defb 00ah,000h,000h,000h,000h	; c2ca

; ======================================================================
; CODIGO 0xc2cf..0xc31d  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Saca una patrulla si la columna que entra es la suya, como 0xA817
; ----------------------------------------------------------------------
patrulla_acaba:
	pop de			;c2cf   ; tira la vuelta
sale_patrulla:
	ld hl,(0885fh)		;c2d0   ; la columna que entra por la derecha
	ld ix,(08858h)		;c2d3   ; la lista de columnas de las patrullas
	push ix		;c2d7
	ld bc,035e8h		;c2d9   ; las listas van con 0x35E8 de menos
	add ix,bc		;c2dc
	pop bc			;c2de
	ld e,(ix+000h)		;c2df   ; la columna de su salida
	ld d,(ix+001h)		;c2e2
	ld a,h			;c2e5
	cp d			;c2e6
	jp nz,sale_patrulla_no		;c2e7   ; no es
	ld a,l			;c2ea
	cp e			;c2eb
	jp nz,sale_patrulla_no		;c2ec   ; no es
	inc bc			;c2ef   ; la siguiente de la lista
	inc bc			;c2f0
	push bc			;c2f1
	pop ix		;c2f2
	ld (08858h),ix		;c2f4   ; a la lista de columnas de las patrullas
	ld bc,035e8h		;c2f8
	ld hl,(0885ah)		;c2fb   ; la lista de fichas de las patrullas
	push hl			;c2fe
	add hl,bc			;c2ff
	ld e,(hl)			;c300   ; el puntero de su ficha
	inc hl			;c301
	ld d,(hl)			;c302
	ex de,hl			;c303
	add hl,bc			;c304   ; tambien con 0x35E8 de menos
	ex de,hl			;c305
	pop hl			;c306
	inc hl			;c307
	inc hl			;c308
	ld (0885ah),hl		;c309   ; a la lista de fichas de las patrullas
	ld a,000h		;c30c   ; que empiece
	ld (08856h),a		;c30e   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	push de			;c311
	pop ix		;c312   ; IX, su ficha
	jp patrulla		;c314
sale_patrulla_no:
	ld a,00ah		;c317   ; 10: ninguna
	ld (08856h),a		;c319   ; a las patrullas: 0 empieza, 5 en marcha, 10 ninguna
	ret			;c31c

; ----------------------------------------------------------------------
; DATOS resto_c31d: Restos: un trozo de la lista de fichas de solitarios de la
;   primera fase, entre ceros. No los lee nadie
;   0xc31d..0xc350  (51 bytes)
DATA_resto_c31d:
	defb 000h,000h,000h,0c9h,042h,08dh,042h,0e2h,042h,013h,043h,044h,043h,07bh,043h,0b0h	; c31d  ....B.B.B.CDC{C.
	defb 043h,021h,044h,05eh,044h,099h,044h,006h,045h,03dh,045h,0a7h,042h,006h,043h,047h	; c32d  C!D^D.D.E=E.B.CG
	defb 043h,09ch,043h,0d1h,043h,048h,044h,007h,007h,000h,000h,000h,000h,000h,000h,000h	; c33d  C.C.CHD.........
	defb 000h,000h,000h	; c34d

; ----------------------------------------------------------------------
; DATOS fichasCuadro: Las 23 fichas del cuadro: ocho lineas y su color
;   0xc350..0xc41f  (207 bytes)

; ----------------------------------------------------------------------
; ===== LA PANTALLA DEL JUEGO =====
; ----------------------------------------------------------------------
DATA_fichasCuadro:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h	; c350  .........
	defb 000h,000h,000h,00ch,01eh,03ch,019h,002h,006h	; c359  .....<...
	defb 005h,012h,039h,030h,034h,021h,034h,000h,006h	; c362  ..904!4..
	defb 062h,065h,062h,065h,000h,012h,011h,000h,004h	; c36b  bebe.....
	defb 000h,034h,021h,034h,030h,039h,012h,005h,004h	; c374  .4!409...
	defb 002h,019h,03ch,01eh,00ch,000h,000h,000h,004h	; c37d  ..<......
	defb 000h,000h,01eh,070h,0ceh,01eh,09ch,0cah,006h	; c386  ...p.....
	defb 0e4h,0f2h,058h,0f0h,064h,00ah,094h,000h,004h	; c38f  ..X.d....
	defb 0b6h,056h,0f6h,056h,000h,0e8h,048h,000h,006h	; c398  .V.V..H..
	defb 000h,094h,00ah,064h,0f0h,058h,0f0h,0e2h,001h	; c3a1  ...d.X...
	defb 0c4h,08ah,01ch,0ceh,070h,01eh,000h,000h,004h	; c3aa  ....p....
	defb 000h,0f0h,0f0h,006h,0f0h,0f4h,0a6h,074h,006h	; c3b3  .......t.
	defb 0a2h,054h,0a0h,000h,006h,0f0h,0f0h,000h,004h	; c3bc  .T.......
	defb 0f0h,056h,0f2h,0f6h,0a4h,050h,006h,0f0h,006h	; c3c5  .V...P...
	defb 000h,0aeh,000h,0aeh,000h,0aeh,000h,0aeh,007h	; c3ce  .........
	defb 000h,000h,078h,00eh,073h,078h,039h,053h,006h	; c3d7  ..x.sx9S.
	defb 027h,04fh,01ah,00fh,026h,050h,029h,000h,004h	; c3e0  'O..&P)..
	defb 000h,029h,050h,026h,00fh,01ah,00fh,047h,004h	; c3e9  .)P&...G.
	defb 023h,051h,038h,073h,00eh,078h,000h,000h,004h	; c3f2  #Q8s.x...
	defb 000h,000h,000h,030h,078h,03ch,098h,040h,006h	; c3fb  ...0x<.@.
	defb 0a0h,048h,09ch,00ch,02ch,084h,02ch,000h,004h	; c404  .H..,.,..
	defb 000h,02ch,084h,02ch,00ch,09ch,048h,0a0h,004h	; c40d  .,.,..H..
	defb 040h,098h,03ch,078h,030h,000h,000h,000h,006h	; c416  @.<x0....

; ----------------------------------------------------------------------
; DATOS fichasVacias: Sitio para mas fichas, a cero
;   0xc41f..0xc544  (293 bytes)
DATA_fichasVacias:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c41f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c42f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c43f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c44f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c45f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c46f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c47f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c48f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c49f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c50f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c51f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c52f  ................
	defb 000h,000h,000h,000h,000h	; c53f

; ----------------------------------------------------------------------
; DATOS cuadro: El cuadro: 32 columnas de 24 fichas, de arriba abajo
;   0xc544..0xc844  (768 bytes)
DATA_cuadro:
	defb 001h,002h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,004h,005h,000h,001h,002h,003h,004h,005h,000h	; c544  ........................
	defb 006h,007h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,009h,00ah,000h,006h,007h,008h,009h,00ah,000h	; c55c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c574  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c58c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c5a4  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,00eh,00dh,000h,000h,000h,00dh,000h	; c5bc  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,00eh,00dh,000h,000h,000h,00dh,000h	; c5d4  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c5ec  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,010h,003h,003h,003h,003h,011h,012h,000h	; c604  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,014h,008h,008h,008h,008h,015h,016h,000h	; c61c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,003h,003h,003h,003h,004h,005h	; c634  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,007h,008h,008h,008h,008h,008h,009h,00ah	; c64c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c664  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c67c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c694  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c6ac  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c6c4  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c6dc  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c6f4  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,000h,000h,000h,000h,00bh,00ch	; c70c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,010h,003h,003h,003h,003h,003h,011h,012h	; c724  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,014h,008h,008h,008h,008h,008h,015h,016h	; c73c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,003h,003h,003h,004h,005h,000h	; c754  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,007h,008h,008h,008h,008h,009h,00ah,000h	; c76c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c784  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,00eh,00dh,000h,000h,000h,00dh,000h	; c79c  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,00eh,00dh,000h,000h,000h,00dh,000h	; c7b4  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c7cc  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c7e4  ........................
	defb 00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,00ch,000h,00dh,000h,000h,000h,00dh,000h	; c7fc  ........................
	defb 00fh,010h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,011h,012h,000h,00fh,010h,003h,011h,012h,000h	; c814  ........................
	defb 013h,014h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,015h,016h,000h,013h,014h,008h,015h,016h,000h	; c82c  ........................

; ----------------------------------------------------------------------
; DATOS ceros_c844: Ceros
;   0xc844..0xc865  (33 bytes)
DATA_ceros_c844:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c844  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c854  ................
	defb 000h	; c864

; ----------------------------------------------------------------------
; DATOS resto_c865: Un trozo de un programa de MSX-DOS (llama a 0x0005 con C =
;   0x0F, abrir un fichero): lo que habia en la memoria al grabar
;   0xc865..0xc92c  (199 bytes)
DATA_resto_c865:
	defb 0e2h,0d3h,00eh,011h,0cdh,0e1h,0ceh,011h,0f6h,0d1h,0c2h,002h,0c4h,03ah,053h,0d4h	; c865  .............:S.
	defb 0e6h,001h,028h,006h,0cdh,0f4h,0cfh,0cdh,070h,0d0h,0cdh,0b9h,0c9h,021h,03eh,0d4h	; c875  ..(.....p....!>.
	defb 0edh,0a0h,0ddh,021h,00bh,0d4h,0cdh,093h,0c9h,0afh,012h,032h,04fh,0d4h,032h,050h	; c885  ...!.......2O.2P
	defb 0d4h,0cdh,0feh,0c9h,020h,03bh,03ah,053h,0d4h,0e6h,002h,011h,039h,0d2h,0cah,047h	; c895  .... ;:S....9..G
	defb 0c9h,03eh,001h,032h,04fh,0d4h,0fdh,02ah,03ch,0d4h,0fdh,036h,027h,001h,03ah,051h	; c8a5  .>.2O..*<..6'.:Q
	defb 0d4h,0b7h,020h,01ah,011h,00ah,0d4h,00eh,00fh,0cdh,005h,000h,02ah,03ch,0d4h,011h	; c8b5  .. .........*<..
	defb 021h,000h,019h,0ebh,021h,01ah,0d4h,001h,004h,000h,0edh,0b0h,018h,006h,032h,050h	; c8c5  !...!.........2P
	defb 0d4h,0cdh,00eh,0cah,03ah,053h,0d4h,0e6h,001h,028h,045h,021h,00bh,0d4h,011h,054h	; c8d5  ....:S...(E!...T
	defb 0d4h,001h,00bh,000h,0edh,0b0h,02ah,04ch,0d4h,0cdh,05bh,0c9h,028h,013h,0e5h,021h	; c8e5  ......*L..[.(..!
	defb 00bh,0d4h,05dh,054h,0ddh,021h,054h,0d4h,0cdh,093h,0c9h,0cdh,0ebh,0c9h,0e1h,018h	; c8f5  ..]T.!T.........
	defb 0e8h,0cdh,077h,0cbh,03ah,0e2h,0d3h,032h,051h,0d4h,0cdh,0d7h,0ceh,0cah,072h,0c8h	; c905  ..w.:..2Q.....r.
	defb 018h,024h,00eh,011h,0cdh,0e1h,0ceh,011h,0f6h,0d1h,0c2h,002h,0c4h,0cdh,0ebh,0c9h	; c915  .$..............
	defb 0cdh,0d7h,0ceh,028h,0f8h,02ah,04ch	; c925

; ----------------------------------------------------------------------
; DATOS cancion: 31 trozos y el final. La envolvente es siempre 0xCF4E
;   0xc92c..0xca2c  (256 bytes)

; ----------------------------------------------------------------------
; ===== LA CANCION ===== Una lista de trozos; cada uno, las notas de los tres canales y la envolvente. 0xFFFF la acaba y vuelve a empezar
; ----------------------------------------------------------------------
DATA_cancion:
	defw 0ca35h,0cbd6h,0ce76h,0cf4eh	; c92c  -> 0xca35 0xcbd6 0xce76 DATA_envolventeCancion
	defw 0ca35h,0cbdfh,0ce76h,0cf4eh	; c934  -> 0xca35 0xcbdf 0xce76 DATA_envolventeCancion
	defw 0ca35h,0cbdfh,0ce7fh,0cf4eh	; c93c  -> 0xca35 0xcbdf 0xce7f DATA_envolventeCancion
	defw 0ca35h,0cbdfh,0ce9dh,0cf4eh	; c944  -> 0xca35 0xcbdf 0xce9d DATA_envolventeCancion
	defw 0ca6bh,0cc45h,0cebbh,0cf4eh	; c94c  -> 0xca6b 0xcc45 0xcebb DATA_envolventeCancion
	defw 0caa1h,0ccabh,0ced9h,0cf4eh	; c954  -> 0xcaa1 0xccab 0xced9 DATA_envolventeCancion
	defw 0ca35h,0cd11h,0ce7fh,0cf4eh	; c95c  -> 0xca35 0xcd11 0xce7f DATA_envolventeCancion
	defw 0ca35h,0cd2ch,0ce9dh,0cf4eh	; c964  -> 0xca35 0xcd2c 0xce9d DATA_envolventeCancion
	defw 0ca6bh,0cd47h,0cebbh,0cf4eh	; c96c  -> 0xca6b 0xcd47 0xcebb DATA_envolventeCancion
	defw 0caa1h,0cd6eh,0ced9h,0cf4eh	; c974  -> 0xcaa1 0xcd6e 0xced9 DATA_envolventeCancion
	defw 0ca35h,0cd11h,0ce7fh,0cf4eh	; c97c  -> 0xca35 0xcd11 0xce7f DATA_envolventeCancion
	defw 0ca35h,0cd2ch,0ce9dh,0cf4eh	; c984  -> 0xca35 0xcd2c 0xce9d DATA_envolventeCancion
	defw 0ca6bh,0cd47h,0cebbh,0cf4eh	; c98c  -> 0xca6b 0xcd47 0xcebb DATA_envolventeCancion
	defw 0caa1h,0cd6eh,0ced9h,0cf4eh	; c994  -> 0xcaa1 0xcd6e 0xced9 DATA_envolventeCancion
	defw 0ca35h,0cd11h,0ce7fh,0cf4eh	; c99c  -> 0xca35 0xcd11 0xce7f DATA_envolventeCancion
	defw 0cad7h,0cdf2h,0cef7h,0cf4eh	; c9a4  -> 0xcad7 0xcdf2 0xcef7 DATA_envolventeCancion
	defw 0cb0dh,0cd8ch,0cf15h,0cf4eh	; c9ac  -> 0xcb0d 0xcd8c 0xcf15 DATA_envolventeCancion
	defw 0ca35h,0cd8ch,0ce7fh,0cf4eh	; c9b4  -> 0xca35 0xcd8c 0xce7f DATA_envolventeCancion
	defw 0ca35h,0ce0dh,0ce7fh,0cf4eh	; c9bc  -> 0xca35 0xce0d 0xce7f DATA_envolventeCancion
	defw 0cb43h,0cd11h,0ce7fh,0cf4eh	; c9c4  -> 0xcb43 0xcd11 0xce7f DATA_envolventeCancion
	defw 0cb73h,0cd2ch,0ce9dh,0cf4eh	; c9cc  -> 0xcb73 0xcd2c 0xce9d DATA_envolventeCancion
	defw 0cba3h,0cd47h,0cebbh,0cf4eh	; c9d4  -> 0xcba3 0xcd47 0xcebb DATA_envolventeCancion
	defw 0caa1h,0cd6eh,0ced9h,0cf4eh	; c9dc  -> 0xcaa1 0xcd6e 0xced9 DATA_envolventeCancion
	defw 0cb43h,0cd11h,0ce7fh,0cf4eh	; c9e4  -> 0xcb43 0xcd11 0xce7f DATA_envolventeCancion
	defw 0cb73h,0cd2ch,0ce9dh,0cf4eh	; c9ec  -> 0xcb73 0xcd2c 0xce9d DATA_envolventeCancion
	defw 0cba3h,0cd47h,0cebbh,0cf4eh	; c9f4  -> 0xcba3 0xcd47 0xcebb DATA_envolventeCancion
	defw 0caa1h,0cd6eh,0ced9h,0cf4eh	; c9fc  -> 0xcaa1 0xcd6e 0xced9 DATA_envolventeCancion
	defw 0ca35h,0cd11h,0ce7fh,0cf4eh	; ca04  -> 0xca35 0xcd11 0xce7f DATA_envolventeCancion
	defw 0cad7h,0cdf2h,0cef7h,0cf4eh	; ca0c  -> 0xcad7 0xcdf2 0xcef7 DATA_envolventeCancion
	defw 0cb0dh,0cd8ch,0cf15h,0cf4eh	; ca14  -> 0xcb0d 0xcd8c 0xcf15 DATA_envolventeCancion
	defw 0ca35h,0ce0dh,0ce7fh,0cf4eh	; ca1c  -> 0xca35 0xce0d 0xce7f DATA_envolventeCancion
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; ca24

; ----------------------------------------------------------------------
; DATOS notas: Las notas: cuadros, tono (byte alto y bajo); un tono 0 es un
;   silencio, y 0xFF acaba el trozo
;   0xca2c..0xcf4e  (1314 bytes)
DATA_notas:
	defb 060h,000h,000h,006h,000h,000h,0ffh,000h,000h,006h,024h,000h,006h,047h,000h,006h,047h,000h,006h,024h,000h,006h,047h,000h	; ca2c  `.........$..G..G..$..G.
	defb 006h,047h,000h,006h,024h,000h,006h,047h,000h,006h,047h,000h,006h,024h,000h,006h,047h,000h,006h,047h,000h,006h,024h,000h	; ca44  .G..$..G..G..$..G..G..$.
	defb 006h,047h,000h,006h,047h,000h,006h,047h,000h,006h,000h,000h,0ffh,000h,000h,006h,03ch,000h,006h,077h,000h,006h,077h,000h	; ca5c  .G..G..G........<..w..w.
	defb 006h,03ch,000h,006h,077h,000h,006h,077h,000h,006h,03ch,000h,006h,077h,000h,006h,077h,000h,006h,03ch,000h,006h,077h,000h	; ca74  .<..w..w..<..w..w..<..w.
	defb 006h,077h,000h,006h,03ch,000h,006h,077h,000h,006h,077h,000h,006h,077h,000h,006h,000h,000h,0ffh,000h,000h,006h,050h,000h	; ca8c  .w..<..w..w..w........P.
	defb 006h,09fh,000h,006h,09fh,000h,006h,050h,000h,006h,09fh,000h,006h,09fh,000h,006h,050h,000h,006h,09fh,000h,006h,09fh,000h	; caa4  .......P........P.......
	defb 006h,050h,000h,006h,09fh,000h,006h,09fh,000h,006h,050h,000h,006h,09fh,000h,006h,09fh,000h,006h,09fh,000h,006h,000h,000h	; cabc  .P........P.............
	defb 0ffh,000h,000h,006h,035h,000h,006h,06ah,000h,006h,06ah,000h,006h,035h,000h,006h,06ah,000h,006h,06ah,000h,006h,035h,000h	; cad4  ....5..j..j..5..j..j..5.
	defb 006h,06ah,000h,006h,06ah,000h,006h,035h,000h,006h,06ah,000h,006h,06ah,000h,006h,035h,000h,006h,06ah,000h,006h,06ah,000h	; caec  .j..j..5..j..j..5..j..j.
	defb 006h,06ah,000h,006h,000h,000h,0ffh,000h,000h,006h,02dh,000h,006h,059h,000h,006h,059h,000h,006h,02dh,000h,006h,059h,000h	; cb04  .j........-..Y..Y..-..Y.
	defb 006h,059h,000h,006h,02dh,000h,006h,059h,000h,006h,028h,000h,006h,050h,000h,006h,050h,000h,006h,028h,000h,006h,050h,000h	; cb1c  .Y..-..Y..(..P..P..(..P.
	defb 006h,050h,000h,006h,028h,000h,006h,050h,000h,006h,000h,000h,0ffh,000h,000h,006h,024h,000h,006h,047h,000h,006h,047h,000h	; cb34  .P..(..P........$..G..G.
	defb 006h,024h,000h,006h,047h,000h,006h,047h,000h,006h,047h,000h,006h,047h,000h,006h,047h,000h,006h,05fh,000h,006h,047h,000h	; cb4c  .$..G..G..G..G..G.._..G.
	defb 006h,03fh,000h,00ch,000h,000h,00ch,077h,000h,006h,000h,000h,0ffh,000h,000h,006h,02dh,000h,006h,059h,000h,006h,059h,000h	; cb64  .?.....w........-..Y..Y.
	defb 006h,02dh,000h,006h,059h,000h,006h,059h,000h,006h,059h,000h,006h,059h,000h,006h,047h,000h,006h,059h,000h,006h,047h,000h	; cb7c  .-..Y..Y..Y..Y..G..Y..G.
	defb 006h,03fh,000h,00ch,000h,000h,00ch,03ch,000h,006h,000h,000h,0ffh,000h,000h,006h,03ch,000h,006h,077h,000h,006h,077h,000h	; cb94  .?.....<........<..w..w.
	defb 006h,03ch,000h,006h,077h,000h,006h,077h,000h,006h,077h,000h,006h,077h,000h,006h,03ch,000h,006h,050h,000h,006h,03ch,000h	; cbac  .<..w..w..w..w..<..P..<.
	defb 006h,035h,000h,00ch,000h,000h,00ch,02fh,000h,006h,000h,000h,0ffh,000h,000h,0ffh,0ffh,0ffh,060h,000h,000h,006h,000h,000h	; cbc4  .5...../..........`.....
	defb 0ffh,000h,000h,003h,01ch,001h,003h,00ch,001h,003h,0fdh,000h,003h,0efh,000h,003h,0e1h,000h,003h,0d5h,000h,003h,0c9h,000h	; cbdc  ........................
	defb 003h,0beh,000h,003h,0b3h,000h,003h,0a9h,000h,003h,09fh,000h,003h,096h,000h,003h,08eh,000h,003h,086h,000h,003h,07fh,000h	; cbf4  ........................
	defb 003h,077h,000h,003h,07fh,000h,003h,086h,000h,003h,08eh,000h,003h,096h,000h,003h,09fh,000h,003h,0a9h,000h,003h,0b3h,000h	; cc0c  .w......................
	defb 003h,0beh,000h,003h,0c9h,000h,003h,0d5h,000h,003h,0e1h,000h,003h,0efh,000h,003h,0fdh,000h,003h,00ch,001h,003h,01ch,001h	; cc24  ........................
	defb 003h,02dh,001h,006h,000h,000h,0ffh,000h,000h,003h,0efh,000h,003h,0e1h,000h,003h,0d5h,000h,003h,0c9h,000h,003h,0beh,000h	; cc3c  .-......................
	defb 003h,0b3h,000h,003h,0a9h,000h,003h,09fh,000h,003h,096h,000h,003h,08eh,000h,003h,086h,000h,003h,07fh,000h,003h,077h,000h	; cc54  ......................w.
	defb 003h,071h,000h,003h,06ah,000h,003h,064h,000h,003h,06ah,000h,003h,071h,000h,003h,077h,000h,003h,07fh,000h,003h,086h,000h	; cc6c  .q..j..d..j..q..w.......
	defb 003h,08eh,000h,003h,096h,000h,003h,09fh,000h,003h,0a9h,000h,003h,0b3h,000h,003h,0beh,000h,003h,0c9h,000h,003h,0d5h,000h	; cc84  ........................
	defb 003h,0e1h,000h,003h,0efh,000h,003h,0fdh,000h,006h,000h,000h,0ffh,000h,000h,003h,03fh,001h,003h,02dh,001h,003h,01ch,001h	; cc9c  ................?..-....
	defb 003h,00ch,001h,003h,0fdh,000h,003h,0efh,000h,003h,0e1h,000h,003h,0d5h,000h,003h,0c9h,000h,003h,0beh,000h,003h,0b3h,000h	; ccb4  ........................
	defb 003h,0a9h,000h,003h,09fh,000h,003h,096h,000h,003h,08eh,000h,003h,086h,000h,003h,08eh,000h,003h,096h,000h,003h,09fh,000h	; cccc  ........................
	defb 003h,0a9h,000h,003h,0b3h,000h,003h,0beh,000h,003h,0c9h,000h,003h,0d5h,000h,003h,0e1h,000h,003h,0efh,000h,003h,0fdh,000h	; cce4  ........................
	defb 003h,00ch,001h,003h,01ch,001h,003h,02dh,001h,003h,03fh,001h,003h,052h,001h,006h,000h,000h,0ffh,000h,000h,006h,08eh,000h	; ccfc  .......-..?..R..........
	defb 006h,0beh,000h,006h,08eh,000h,006h,07fh,000h,00ch,000h,000h,00ch,077h,000h,030h,08eh,000h,006h,000h,000h,0ffh,000h,000h	; cd14  .............w.0........
	defb 006h,08eh,000h,006h,0b3h,000h,006h,08eh,000h,006h,07fh,000h,00ch,000h,000h,00ch,077h,000h,030h,08eh,000h,006h,000h,000h	; cd2c  ................w.0.....
	defb 0ffh,000h,000h,006h,077h,000h,006h,09fh,000h,006h,077h,000h,006h,06ah,000h,00ch,000h,000h,00ch,05fh,000h,00ch,06ah,000h	; cd44  ....w.....w..j....._..j.
	defb 00ch,077h,000h,00ch,059h,000h,006h,05fh,000h,006h,06ah,000h,006h,000h,000h,0ffh,000h,000h,018h,06ah,000h,00ch,000h,000h	; cd5c  .w..Y.._..j........j....
	defb 00ch,077h,000h,00ch,07fh,000h,00ch,08eh,000h,00ch,07fh,000h,006h,077h,000h,006h,08eh,000h,006h,000h,000h,0ffh,000h,000h	; cd74  .w...........w..........
	defb 003h,01ch,001h,003h,00ch,001h,003h,0fdh,000h,003h,0efh,000h,003h,0e1h,000h,003h,0d5h,000h,003h,0c9h,000h,003h,0beh,000h	; cd8c  ........................
	defb 003h,0b3h,000h,003h,0a9h,000h,003h,09fh,000h,003h,096h,000h,003h,08eh,000h,003h,086h,000h,003h,07fh,000h,003h,077h,000h	; cda4  ......................w.
	defb 003h,01ch,001h,003h,00ch,001h,003h,0fdh,000h,003h,0efh,000h,003h,0e1h,000h,003h,0d5h,000h,003h,0c9h,000h,003h,0beh,000h	; cdbc  ........................
	defb 003h,0b3h,000h,003h,0a9h,000h,003h,09fh,000h,003h,096h,000h,003h,08eh,000h,003h,086h,000h,003h,07fh,000h,003h,077h,000h	; cdd4  ......................w.
	defb 006h,000h,000h,0ffh,000h,000h,006h,06ah,000h,006h,08eh,000h,006h,06ah,000h,006h,05fh,000h,00ch,000h,000h,00ch,059h,000h	; cdec  .......j.....j.._.....Y.
	defb 030h,06ah,000h,006h,000h,000h,0ffh,000h,000h,003h,047h,000h,003h,04bh,000h,003h,050h,000h,003h,054h,000h,003h,059h,000h	; ce04  0j........G..K..P..T..Y.
	defb 003h,05fh,000h,003h,064h,000h,003h,06ah,000h,003h,071h,000h,003h,077h,000h,003h,07fh,000h,003h,086h,000h,003h,08eh,000h	; ce1c  ._..d..j..q..w..........
	defb 003h,096h,000h,003h,09fh,000h,003h,0a9h,000h,003h,0b3h,000h,003h,0beh,000h,003h,0c9h,000h,003h,0d5h,000h,003h,0e1h,000h	; ce34  ........................
	defb 003h,0efh,000h,003h,0fdh,000h,003h,00ch,001h,003h,01ch,001h,003h,02dh,001h,003h,03fh,001h,003h,052h,001h,003h,066h,001h	; ce4c  .............-..?..R..f.
	defb 003h,07bh,001h,003h,092h,001h,003h,0aah,001h,006h,000h,000h,0ffh,000h,000h,0ffh,0ffh,0ffh,060h,000h,000h,006h,000h,000h	; ce64  .{................`.....
	defb 0ffh,000h,000h,00ch,01ch,001h,00ch,038h,002h,00ch,01ch,001h,00ch,038h,002h,00ch,01ch,001h,00ch,038h,002h,00ch,01ch,001h	; ce7c  .......8.....8.....8....
	defb 00ch,038h,002h,006h,000h,000h,0ffh,000h,000h,00ch,066h,001h,00ch,0cch,002h,00ch,066h,001h,00ch,0cch,002h,00ch,066h,001h	; ce94  .8........f.....f.....f.
	defb 00ch,0cch,002h,00ch,066h,001h,00ch,0cch,002h,006h,000h,000h,0ffh,000h,000h,00ch,0efh,000h,00ch,0deh,001h,00ch,0efh,000h	; ceac  ....f...................
	defb 00ch,0deh,001h,00ch,0efh,000h,00ch,0deh,001h,00ch,0efh,000h,00ch,0deh,001h,006h,000h,000h,0ffh,000h,000h,00ch,03fh,001h	; cec4  ......................?.
	defb 00ch,07eh,002h,00ch,03fh,001h,00ch,07eh,002h,00ch,03fh,001h,00ch,07eh,002h,00ch,03fh,001h,00ch,07eh,002h,006h,000h,000h	; cedc  .~..?..~..?..~..?..~....
	defb 0ffh,000h,000h,00ch,0d5h,000h,00ch,0aah,001h,00ch,0d5h,000h,00ch,0aah,001h,00ch,0d5h,000h,00ch,0aah,001h,00ch,0d5h,000h	; cef4  ........................
	defb 00ch,0aah,001h,006h,000h,000h,0ffh,000h,000h,006h,066h,001h,006h,066h,001h,006h,066h,001h,006h,066h,001h,006h,066h,001h	; cf0c  ..........f..f..f..f..f.
	defb 006h,066h,001h,006h,066h,001h,006h,066h,001h,006h,03fh,001h,006h,03fh,001h,006h,03fh,001h,006h,03fh,001h,006h,03fh,001h	; cf24  .f..f..f..?..?..?..?..?.
	defb 006h,03fh,001h,006h,03fh,001h,006h,03fh,001h,006h,000h,000h,0ffh,000h,000h,0ffh,0ffh,0ffh	; cf3c  .?..?..?..........

; ----------------------------------------------------------------------
; DATOS envolventeCancion: Los 30 volumenes de cada nota; solo se llega al
;   decimo
;   0xcf4e..0xcf6c  (30 bytes)
DATA_envolventeCancion:
	defb 00eh,00eh,00eh,00ch,00ch,00ch,00eh,00eh,00eh,00ch	; cf4e  ..........
	defb 00fh,00fh,00dh,00dh,00fh,00fh,00dh,00dh,00fh,00fh	; cf58  ..........
	defb 00fh,00fh,00fh,00dh,00dh,00ch,00ah,009h,007h,005h	; cf62  ..........

; ----------------------------------------------------------------------
; DATOS s_disparo: El disparo de la nave; detras, cuatro ceros
;   0xcf6c..0xcfad  (65 bytes)

; ----------------------------------------------------------------------
; ===== LOS SONIDOS ===== Dos bytes por nota: volumen, ruido y tono
; ----------------------------------------------------------------------
DATA_s_disparo:
	defb 0f4h,064h,0f4h,064h,0e4h,069h,0e4h,069h,0d4h,06eh,0d4h,06eh,0c4h,073h,0c4h,073h	; cf6c  .d.d.i.i.n.n.s.s
	defb 0b4h,078h,0b4h,078h,0a4h,07dh,0a4h,07dh,094h,082h,094h,082h,084h,087h,084h,087h	; cf7c  .x.x.}.}........
	defb 074h,08ch,074h,08ch,064h,091h,064h,091h,054h,096h,054h,096h,044h,09bh,044h,09bh	; cf8c  t.t.d.d.T.T.D.D.
	defb 034h,0a0h,034h,0a0h,024h,0a5h,024h,0a5h,014h,0aah,014h,0aah,0ffh,000h,000h,000h	; cf9c  4.4.$.$.........
	defb 000h	; cfac

; ----------------------------------------------------------------------
; DATOS s_enemigo: El disparo de los enemigos; detras, seis ceros
;   0xcfad..0xcfda  (45 bytes)
DATA_s_enemigo:
	defb 0a1h,02ch,0b1h,036h,0c1h,040h,0d1h,04ah,0e1h,054h,0f1h,05eh,0e1h,072h,0d1h,086h	; cfad  .,.6.@.J.T.^.r..
	defb 0c1h,09ah,0b1h,0aeh,0a1h,0c2h,091h,0d6h,081h,0eah,071h,0feh,062h,012h,052h,026h	; cfbd  ..........q.b.R&
	defb 042h,03ah,032h,04eh,022h,062h,012h,076h,0ffh,000h,000h,000h,000h	; cfcd  B:2N"b.v.....

; ----------------------------------------------------------------------
; DATOS s_pared: Un tiro que da en el fondo; detras, tres ceros
;   0xcfda..0xcfee  (20 bytes)
DATA_s_pared:
	defb 0d7h,02ah,0b7h,034h,097h,03eh,077h,048h,057h,052h,037h,05ch,017h,066h,017h,070h	; cfda  .*.4.>wHWR7\.f.p
	defb 0ffh,000h,000h,000h	; cfea

; ----------------------------------------------------------------------
; DATOS s_explosion: Un enemigo destruido, y tambien la nave; detras, un cero
;   0xcfee..0xd034  (70 bytes)
DATA_s_explosion:
	defb 0f5h,0f4h,0f5h,0f4h,0f5h,0f4h,0e5h,0feh,0e5h,0feh,0e5h,0feh,0d6h,008h,0d6h,008h	; cfee  ................
	defb 0d6h,008h,0c6h,012h,0c6h,012h,0c6h,012h,0b6h,01ch,0b6h,01ch,0b6h,01ch,0a6h,026h	; cffe  ...............&
	defb 0a6h,026h,0a6h,026h,096h,030h,096h,030h,096h,030h,086h,03ah,086h,03ah,076h,044h	; d00e  .&.&.0.0.0.:.:vD
	defb 076h,044h,066h,04eh,066h,04eh,056h,058h,056h,058h,046h,062h,036h,06ch,026h,076h	; d01e  vDfNfNVXVXFb6l&v
	defb 016h,080h,006h,08ah,0ffh,000h	; d02e

; ----------------------------------------------------------------------
; DATOS s_premio: Coger una capsula
;   0xd034..0xd054  (32 bytes)
DATA_s_premio:
	defb 0f0h,01eh,0f0h,028h,0f0h,032h,0f0h,03ch,0f0h,046h,0f0h,050h,0f0h,05ah,0f0h,064h	; d034  ...(.2.<.F.P.Z.d
	defb 0d0h,05ah,0b0h,050h,090h,046h,070h,03ch,050h,032h,030h,028h,010h,01eh,0ffh,000h	; d044  .Z.P.Fp<P20(....

; ----------------------------------------------------------------------
; DATOS ceros_d054: Ceros
;   0xd054..0xd066  (18 bytes)
DATA_ceros_d054:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d054  ................
	defb 000h,000h	; d064

; ----------------------------------------------------------------------
; DATOS resto_d066: Otro trozo de un programa de MSX-DOS: escribir letras y
;   textos con 0x0005. Los ultimos bytes los tapan los parametros de la
;   biblioteca
;   0xd066..0xd099  (51 bytes)
DATA_resto_d066:
	defb 00fh,028h,002h,00eh,000h,0f6h,030h,091h,018h,00bh,03eh,00dh,0cdh,07bh,0d0h,03eh	; d066  .(....0...>..{.>
	defb 00ah,018h,002h,03eh,020h,0f5h,0c5h,0d5h,0e5h,05fh,00eh,002h,0cdh,005h,000h,0e1h	; d076  ...> ...._......
	defb 0d1h,0c1h,0f1h,0c9h,01ah,013h,0b7h,0c8h,0d5h,05fh,00eh,006h,0cdh,005h,000h,0d1h	; d086  ........._......
	defb 018h,0f2h,003h	; d096
