; ==========================================================================
; Back to the Future (Pony, 1986) para MSX2: el codigo maquina, CPU.OBJ
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0db00


; ======================================================================
; CODIGO 0xdb00..0xdbfa  (250 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CPU.OBJ: PINTAR UN DIBUJO DEL DISCO, Y EL CANDADO =====
; Es todo el codigo maquina del juego: 334 bytes que AUTOEXEC.BAS carga en 0xDB00 (linea 150). Lo demas es BASIC.
;
; El BASIC deja en 0xDC00 el primer sector del dibujo (lo calcula en su linea 1040: cluster x 2 + 8, sacado de la ficha del fichero
; abierto), en 0xDC02 la columna y en 0xDC04 la fila donde va, y llama con USR0. El dibujo se lee por sectores absolutos, sin pasar por el
; sistema de ficheros, y se pinta mientras llega: por columnas, de arriba abajo, cada punto con una orden PSET del VDP.
;
; EL DIBUJO (0xD900 es el sector leido): los siete bytes de cabecera de BSAVE, que no se miran; ancho en 0xD907 (el alto delante); alto en
; 0xD909-0xD90A; y desde 0xD90B los puntos por parejas: bits 7-5 un color, 4-2 el otro, 1-0 las veces (0: van en el byte que sigue).
;
; LOS REGISTROS mientras pinta. Juego de detras: C el puerto 0x99, H la fila, L los puntos que faltan en la columna, D y E los dos colores,
; B las veces. Juego de delante: DE por donde va el sector.
; ----------------------------------------------------------------------
pinta_dibujo:
	di			;db00   ; Nadie debe tocar el VDP entre las dos mitades de cada escritura
	push bc			;db01   ; Los registros que espera de vuelta el BASIC
	push de			;db02   ; Tambien lleva la cuenta por el sector
	push hl			;db03
	call lee_sector		;db04   ; El primer sector del dibujo
	ld hl,0d907h		;db07   ; El ancho: aqui el byte alto va delante
	ld d,(hl)			;db0a   ; D: 0 o 1
	inc hl			;db0b
	ld e,(hl)			;db0c   ; E: el byte bajo, 377 = 0x179
	inc hl			;db0d
	ld (0dc07h),de		;db0e   ; Columnas que faltan
	inc hl			;db12   ; Se salta el byte alto del alto, que siempre es 0
	ld a,(hl)			;db13   ; El alto
	ld (0dc09h),a		;db14   ; Para volver a cargarlo en cada columna
	ex de,hl			;db17
	exx			;db18   ; Al juego de detras
	ld l,a			;db19   ; L: los puntos que tiene cada columna
	ld a,(0dc04h)		;db1a   ; H: la fila de arriba (36; en el titulo, 1 para el rotulo)
	ld h,a			;db1d
	ld a,(00007h)		;db1e   ; El puerto del VDP segun la BIOS del ordenador: 0x98...
	inc a			;db21   ; ...mas uno, el de los registros
	ld c,a			;db22   ; Se queda en C para todos los out
	exx			;db23
	ld c,a			;db24   ; Nadie lee esta copia del alto
	ld hl,(0dc02h)		;db25   ; La primera columna: 8 en el titulo, 10 en la aventura
	ld (0dc05h),hl		;db28   ; La columna por la que va
	out (c),l		;db2b   ; Registro 36: la columna de destino, el byte bajo
	ld a,0a4h		;db2d   ; 0xA4: el registro 36 con el bit de escribir
	out (c),a		;db2f
	out (c),h		;db31   ; Registro 37: el byte alto (la pantalla tiene 512 de ancho)
	ld a,0a5h		;db33
	out (c),a		;db35
	ld de,0d90ah		;db37   ; Justo antes del primer byte de puntos
otra_pareja:
	call siguiente_byte		;db3a   ; El byte de la pareja
	exx			;db3d   ; A pintar, con los registros del VDP
	ld b,a			;db3e
	rlca			;db3f   ; El primer color, de los bits 7-5 a los 2-0
	rlca			;db40
	rlca			;db41
	and 007h		;db42   ; Un color de 0 a 7
	ld d,a			;db44
	ld a,b			;db45   ; Y el segundo, de los bits 4-2
	rrca			;db46
	rrca			;db47
	and 007h		;db48   ; De 0 a 7 tambien
	ld e,a			;db4a
	ld a,003h		;db4b   ; Las veces, de 1 a 3
	and b			;db4d
	jr nz,con_las_veces		;db4e   ; Con 0...
	exx			;db50
	call siguiente_byte		;db51   ; ...las veces son el byte siguiente (0 vale por 256)
	exx			;db54
con_las_veces:
	ld b,a			;db55   ; B: lo que cuenta el djnz de 0xDB8F
dos_puntos:
	out (c),h		;db56   ; Registro 38: la fila
	ld a,0a6h		;db58
	out (c),a		;db5a
	out (c),d		;db5c   ; Registro 44: el primer color
	ld a,0ach		;db5e
	out (c),a		;db60
	xor a			;db62   ; Registro 45 a cero: destino en la VRAM normal
	out (c),a		;db63
	ld a,0adh		;db65
	out (c),a		;db67   ; Registro 46, 0x50: PSET, un punto. No espera a que el VDP acabe
	ld a,050h		;db69
	out (c),a		;db6b
	ld a,0aeh		;db6d
	out (c),a		;db6f
	inc h			;db71   ; La fila de debajo
	dec l			;db72
	call z,siguiente_columna		;db73   ; Se ha acabado la columna: a la siguiente
	out (c),h		;db76   ; El segundo punto de la pareja, igual, con el otro color
	ld a,0a6h		;db78
	out (c),a		;db7a
	out (c),e		;db7c
	ld a,0ach		;db7e
	out (c),a		;db80
	ld a,050h		;db82
	out (c),a		;db84
	ld a,0aeh		;db86
	out (c),a		;db88
	inc h			;db8a   ; Y otra fila mas
	dec l			;db8b
	call z,siguiente_columna		;db8c   ; Si el alto es impar, la pareja se parte entre dos columnas
	djnz dos_puntos		;db8f   ; La pareja, tantas veces como dice
	exx			;db91
	jr otra_pareja		;db92   ; El final lo decide siguiente_columna
siguiente_byte:
	inc e			;db94   ; El byte que sigue en 0xD900-0xDAFF
	jr nz,coge_byte		;db95
	inc d			;db97   ; A la segunda mitad del sector, 0xDA00
	ld a,d			;db98
	cp 0dbh		;db99   ; Pasado el ultimo...
	call z,lee_sector		;db9b   ; ...se lee otro sector y se empieza por 0xD900
coge_byte:
	ld a,(de)			;db9e   ; En A, y DE se queda en el
	ret			;db9f
lee_sector:
	ei			;dba0   ; El disco necesita las interrupciones
	push bc			;dba1   ; Los dos juegos de registros, a salvo
	push hl			;dba2
	exx			;dba3
	push bc			;dba4
	push de			;dba5
	push hl			;dba6
	ld c,01ah		;dba7   ; BDOS 0x1A: donde dejar lo que se lea
	ld de,0d900h		;dba9   ; El sector, en 0xD900-0xDAFF
	call 0f37dh		;dbac   ; La entrada del BDOS cuando se trabaja en BASIC
	ld de,(0dc00h)		;dbaf   ; El sector que toca...
	inc de			;dbb3   ; ...y el siguiente, apuntado para la proxima
	ld (0dc00h),de		;dbb4
	dec de			;dbb8
	ld c,02fh		;dbb9   ; BDOS 0x2F: leer sectores absolutos
	ld hl,00100h		;dbbb   ; Uno, de la unidad A
	call 0f37dh		;dbbe
	pop hl			;dbc1
	pop de			;dbc2
	pop bc			;dbc3
	exx			;dbc4
	pop hl			;dbc5
	pop bc			;dbc6
	ld de,0d900h		;dbc7   ; Vuelve al principio del sector
	di			;dbca   ; Otra vez con el VDP
	ret			;dbcb
siguiente_columna:
	ld hl,(0dc05h)		;dbcc   ; La columna de al lado
	inc hl			;dbcf
	ld (0dc05h),hl		;dbd0
	out (c),l		;dbd3   ; Registros 36 y 37, como al empezar
	ld a,0a4h		;dbd5
	out (c),a		;dbd7
	out (c),h		;dbd9   ; Las columnas pasan de 255: hacen falta los dos bytes
	ld a,0a5h		;dbdb
	out (c),a		;dbdd
	ld hl,(0dc07h)		;dbdf   ; Una columna menos
	dec hl			;dbe2
	ld (0dc07h),hl		;dbe3   ; Las que quedan
	ld a,h			;dbe6
	or l			;dbe7
	jr z,acaba		;dbe8   ; No queda ninguna: se acabo
	ld a,(0dc04h)		;dbea   ; La fila de arriba otra vez...
	ld h,a			;dbed
	ld a,(0dc09h)		;dbee   ; ...y la columna entera por pintar
	ld l,a			;dbf1
	ret			;dbf2
acaba:
	exx			;dbf3   ; Al juego de delante
	pop hl			;dbf4   ; Tira la vuelta a dos_puntos: sale directamente al BASIC
	pop hl			;dbf5   ; Los tres del principio
	pop de			;dbf6
	pop bc			;dbf7
	ei			;dbf8   ; El BASIC las quiere abiertas
	ret			;dbf9

; ----------------------------------------------------------------------
; DATOS acaba_repetido: Los seis bytes finales otra vez, detras del ret: no se
;   llega
;   0xdbfa..0xdc00  (6 bytes)
DATA_acaba_repetido:
	defb 0e1h,0e1h,0d1h,0c1h,0fbh,0c9h	; dbfa

; ----------------------------------------------------------------------
; DATOS sector: El sector que toca leer del dibujo. Lo pone el BASIC con POKE
;   (NO1, 1045; en el titulo es el 12, AUTOEXEC 155)
;   0xdc00..0xdc02  (2 bytes)
DATA_sector:
	defb 0ffh,0ffh	; dc00

; ----------------------------------------------------------------------
; DATOS columna_0: La columna donde empieza el dibujo: 8, y 10 desde la linea
;   175 de AUTOEXEC
;   0xdc02..0xdc04  (2 bytes)
DATA_columna_0:
	defb 0ffh,0ffh	; dc02

; ----------------------------------------------------------------------
; DATOS fila_0: La fila: 1 en el titulo, 36 en la aventura
;   0xdc04..0xdc05  (1 bytes)
DATA_fila_0:
	defb 0ffh	; dc04

; ----------------------------------------------------------------------
; DATOS columna: La columna por la que va
;   0xdc05..0xdc07  (2 bytes)
DATA_columna:
	defb 0ffh,0ffh	; dc05

; ----------------------------------------------------------------------
; DATOS columnas_que_faltan: 377 en todos los dibujos menos el del titulo, 495
;   0xdc07..0xdc09  (2 bytes)
DATA_columnas_que_faltan:
	defb 0ffh,0ffh	; dc07

; ----------------------------------------------------------------------
; DATOS alto: El alto del dibujo: 110 o 111; el titulo, 145
;   0xdc09..0xdc0a  (1 bytes)
DATA_alto:
	defb 0ffh	; dc09

; ----------------------------------------------------------------------
; DATOS sin_usar: No los usa nadie
;   0xdc0a..0xdc11  (7 bytes)
DATA_sin_usar:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dc0a

; ----------------------------------------------------------------------
; DATOS variables_del_basic: Las catorce variables que pasan de un programa a
;   otro (linea 7200): AD DE BF DA EI PA SC SS TU VD PM TT HEC TE. A partir de
;   la siguiente, las doce cosas del equipaje
;   0xdc11..0xdc1f  (14 bytes)
DATA_variables_del_basic:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dc11  ..............

; ----------------------------------------------------------------------
; DATOS equipaje: MOT(0). Las otras once caen encima de la rutina que sigue:
;   cuando se guardan, el candado ya ha pasado y no hace falta
;   0xdc1f..0xdc20  (1 bytes)
DATA_equipaje:
	defb 0ffh	; dc1f

; ======================================================================
; CODIGO 0xdc20..0xdc4e  (46 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CANDADO =====
; Lee el sector 10 del disco, uno de los siete del directorio (las fichas 80 a 95, que el juego no usa) y busca 0xF5, 0xF6 y 0xF7 en su primer
; byte, el de en medio y el ultimo. Si se han copiado los ficheros uno a uno a otro disco, ese sector sale en blanco y el juego se cuelga aqui.
; El BASIC guarda despues las once ultimas cosas del equipaje en 0xDC20-0xDC2A, encima de esta rutina: solo sirve una vez.
; ----------------------------------------------------------------------
candado:
	ld de,0dd00h		;dc20   ; BDOS 0x1A: el sector, en 0xDD00
	ld c,01ah		;dc23
	call 0f37dh		;dc25
	ld de,0000ah		;dc28   ; El sector 10...
	ld hl,00100h		;dc2b   ; ...uno, de la unidad A
	ld c,02fh		;dc2e   ; BDOS 0x2F: leer sectores absolutos
	call 0f37dh		;dc30
	ld hl,0dd00h		;dc33   ; El primer byte leido
	ld a,(hl)			;dc36   ; El primer byte
	cp 0f5h		;dc37   ; 0xF5: en un disco al dar formato es una marca
	jr nz,cuelga		;dc39   ; No es el disco bueno
	ld bc,00100h		;dc3b   ; El byte 256
	add hl,bc			;dc3e
	ld a,(hl)			;dc3f
	cp 0f6h		;dc40   ; Tiene que ser 0xF6
	jr nz,cuelga		;dc42   ; Tampoco
	dec bc			;dc44   ; 255 mas alla: el ultimo del sector
	add hl,bc			;dc45
	ld a,(hl)			;dc46
	cp 0f7h		;dc47   ; Y este, 0xF7
	jp z,pinta_dibujo		;dc49   ; Es el disco bueno: pinta el titulo y vuelve al BASIC desde ahi
cuelga:
	jr cuelga		;dc4c   ; Copia: aqui se queda para siempre, sin decir nada
