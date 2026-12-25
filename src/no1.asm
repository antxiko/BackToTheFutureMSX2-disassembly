; Back to the Future (Pony, 1986; programa de Data West) para MSX2, en dos discos: las escenas 1 a 15, 360 lineas
; Es el fichero NO1. El mismo programa, solo en texto: src/no1.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A    una direccion y el sector del dibujo (linea 1040)
;   A$   las opciones del menu; y, sin parentesis, la letra que se escribe
;   AD   1 si se sabe la direccion de Doc en 1955
;   B    la columna del texto, de 1 a 41; y una direccion (linea 1040)
;   BF   los puntos malos: con dos ya no hay final bueno; con tres, Marty desaparece en el baile
;   C    1 mientras se escribe un menu: sin margen
;   CL   1 mientras se hace el equipaje
;   D    0xDC10, donde se dejan las variables al cambiar de programa
;   DA   1 si no ha querido llevar a Lorraine al baile
;   DE   1 si se ha dejado sin hablar con Doc por telefono
;   EI   1 si ha ido al cine
;   FI$  el nombre del fichero del dibujo
;   HE   HEC: 1 si vuelve con el conversor de Doc
;   I    cuentas
;   I$   lo leido del disco
;   II   las cosas que faltan por coger, menos una
;   J$   las cosas que faltan, en letra
;   KJ   lo mismo, dentro de una abreviatura
;   KK   por que letra va el texto
;   KN   1 si se escribe en hiragana
;   L    la opcion elegida, desde 1
;   L1   la opcion donde esta la barra
;   M    cuantas opciones tiene el menu, menos una
;   MO   MOT(0) a MOT(11): 1 si lleva esa cosa del equipaje
;   MS$  el texto que se va a escribir
;   NA   1 mientras suena el telefono de noche, 2 despues
;   PA   1 si tiene el folleto de la torre
;   PM   1 si ha mirado el poster del baile
;   PN   el numero del dibujo
;   S    la respuesta donde estaba la barra
;   S1   la respuesta: 0 si, 1 no
;   SC   la escena
;   SS   1 si ya se ha pedido el disco 2
;   TE   la carta: 1 en el bolsillo, 2 en el buzon
;   TT   1 si ha salvado a su padre del atropello
;   TU   1 si ha pedido algo en la cafeteria
;   VD   1 si tiene la camara de video
;   VR   las catorce que se guardan, juntas
;   W$   la tecla de seguir
;   YN   su codigo
;   YN$  la tecla del Yes / No
;   YO   su codigo
;   YO$  la tecla del menu

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Preparativos: memoria, USR0 (pintar un dibujo), errores a la 45000, variables de vuelta de la memoria (7000)
l10:	defw l10_fin,10		;8001   10
	defb 092h,020h,00fh,05ah,02ch,00ch,0ffh,0d9h,03ah	;8005   CLEAR 90,&HD9FF:
	defb 0cdh,0b7h,0efh,013h	;800e   MAXFILES=2
	defb 000h
l10_fin:
l15:	defw l15_fin,15		;8013   15
	defb 095h,020h,090h,020h,08dh,020h,00eh,070h,017h,03ah	;8017   ON STOP GOSUB 6000:
	defb 090h,020h,095h	;8021   STOP ON
	defb 000h
l15_fin:
l20:	defw l20_fin,20		;8025   20
	defb 0ach,020h,041h,0f2h,05ah,03ah	;8029   DEFINT A-Z:
	defb 097h,0ddh,011h,0efh,00ch,000h,0dbh,03ah	;802f   DEFUSR0=&HDB00:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0c8h,0afh	;8037   ON ERROR GOTO 45000
	defb 000h
l20_fin:
l25:	defw l25_fin,25		;8041   25
	defb 086h,020h,041h,024h,028h,00fh,00bh,029h,02ch,04dh,04fh,054h,028h,00fh,00bh,029h,02ch,056h,052h,028h,00fh,00eh,029h,03ah	;8045   DIM A$(11),MOT(11),VR(14):
	defb 08dh,020h,00eh,058h,01bh	;805d   GOSUB 7000
	defb 000h
l25_fin:
l30:	defw l30_fin,30		;8063   30
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h,03ah	;8067   OPEN "GRP:" FOR OUTPUT AS #1:
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h	;807b   COLOR 15,0,0
	defb 000h
l30_fin:

; Las doce ordenes del menu: mirar, enseniar, hablar, decir, escuchar, preguntar, buscar, coger, ir, usar, no hacer nada y SAVE
l60:	defw l60_fin,60		;8084   60
	defb 084h,020h,031h,031h,02ch,0d0h,0d9h,02ch,0d0h,0beh,0d9h,02ch,0cah,0c5h,0bdh,02ch,0b2h,0b3h,02ch,0b7h,0b8h,02ch,0c0h,0bdh	;8088   DATA 11,ミル,ミセル,ハナス,イウ,キク,タス゛ネル,サカ゛ス,トル,イク,ツカウ,ナニモシナイ,SAVE
	defb 0deh,0c8h,0d9h,02ch,0bbh,0b6h,0deh,0bdh,02ch,0c4h,0d9h,02ch,0b2h,0b8h,02ch,0c2h,0b6h,0b3h,02ch,0c5h,0c6h,0d3h,0bch,0c5h	;80a0
	defb 0b2h,02ch,053h,041h,056h,045h	;80b8
	defb 000h
l60_fin:

; De la escena 16 en adelante, a NO2
l65:	defw l65_fin,65		;80bf   65
	defb 08bh,020h,053h,043h,0eeh,00fh,00fh,020h,0dah	;80c3   IF SC>15 THEN
	defb 00eh,048h,071h	;80cc   29000
	defb 000h
l65_fin:

; A la escena SC, de la 1 a la 15
l70:	defw l70_fin,70		;80d0   70
	defb 095h,020h,053h,043h,020h,089h,020h,00eh,010h,027h,02ch,00eh,0f8h,02ah,02ch,00eh,008h,02fh,02ch,00eh,0c8h,032h,02ch,00eh	;80d4   ON SC GOTO 10000,11000,12040,13000,13100,15000,17000,18180,20000,20100,21500,23000,24500,26000,27500
	defb 02ch,033h,02ch,00eh,098h,03ah,02ch,00eh,068h,042h,02ch,00eh,004h,047h,02ch,00eh,020h,04eh,02ch,00eh,084h,04eh,02ch,00eh	;80ec
	defb 0fch,053h,02ch,00eh,0d8h,059h,02ch,00eh,0b4h,05fh,02ch,00eh,090h,065h,02ch,00eh,06ch,06bh	;8104
	defb 000h
l70_fin:

; Un menu: lee cuantas opciones hay y las escribe a la derecha, una por renglon
l100:	defw l100_fin,100		;8117   100
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;811b   GOSUB 3000:
	defb 087h,020h,04dh	;8121   READ M
	defb 000h
l100_fin:
l105:	defw l105_fin,105		;8125   105
	defb 043h,0efh,012h,03ah	;8129   C=1:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04dh,03ah	;812d   FOR I=0 TO M:
	defb 087h,020h,04dh,053h,024h,03ah	;8137   READ MS$:
	defb 0c3h,028h,01ch,090h,001h,02ch,028h,013h,0f1h,049h,029h,0f3h,019h,029h,03ah	;813d   PRESET(400,(2+I)*8):
	defb 08dh,020h,00eh,0d0h,007h,03ah	;814c   GOSUB 2000:
	defb 083h	;8152   NEXT
	defb 000h
l105_fin:

; Elegir: la barra azul (XOR) sube y baja con el cursor y da la vuelta; RETURN acepta. Devuelve L, desde 1. En el equipaje (CL = 1) no borra el menu
l110:	defw l110_fin,110		;8154   110
	defb 059h,04fh,04dh,024h,0efh,022h,022h,03ah	;8158   YOM$="":
	defb 04ch,0efh,011h,03ah	;8160   L=0:
	defb 04ch,031h,0efh,011h,03ah	;8164   L1=0:
	defb 043h,0efh,011h	;8169   C=0
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;816d   120
	defb 08bh,020h,059h,04fh,04dh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,0d2h,000h	;8171   IF YOM$=CHR$(13) GOTO 210
	defb 000h
l120_fin:
l125:	defw l125_fin,125		;8185   125
	defb 0afh,028h,01ch,08ah,001h,02ch,00fh,00fh,0f1h,04ch,0f3h,019h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,016h,0f1h,04ch,0f3h	;8189   LINE(394,15+L*8)-(511,22+L*8),1,BF,XOR:
	defb 019h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;81a1
	defb 04ch,0efh,04ch,031h	;81ab   L=L1
	defb 000h
l125_fin:
l130:	defw l130_fin,130		;81b0   130
	defb 059h,04fh,04dh,024h,0efh,085h,024h,028h,012h,029h,03ah	;81b4   YOM$=INPUT$(1):
	defb 059h,04fh,0efh,0ffh,095h,028h,059h,04fh,04dh,024h,029h,03ah	;81bf   YO=ASC(YOM$):
	defb 04ch,031h,0efh,04ch,0f1h,028h,059h,04fh,0efh,00fh,01eh,029h,0f2h,028h,059h,04fh,0efh,00fh,01fh,029h	;81cb   L1=L+(YO=30)-(YO=31)
	defb 000h
l130_fin:
l135:	defw l135_fin,135		;81e0   135
	defb 08bh,020h,04ch,031h,0efh,0eeh,04dh,0f1h,012h,020h,0dah	;81e4   IF L1=>M+1 THEN
	defb 020h,04ch,031h,0efh,011h	;81ef    L1=0
	defb 000h
l135_fin:
l136:	defw l136_fin,136		;81f5   136
	defb 08bh,020h,04ch,031h,0f0h,011h,020h,0dah	;81f9   IF L1<0 THEN
	defb 020h,04ch,031h,0efh,04dh	;8201    L1=M
	defb 000h
l136_fin:
l140:	defw l140_fin,140		;8207   140
	defb 0afh,028h,01ch,08ah,001h,02ch,00fh,00fh,0f1h,04ch,031h,0f3h,019h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,016h,0f1h,04ch	;820b   LINE(394,15+L1*8)-(511,22+L1*8),1,BF,XOR:
	defb 031h,0f3h,019h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;8223
	defb 089h,020h,00eh,078h,000h	;822f   GOTO 120
	defb 000h
l140_fin:
l210:	defw l210_fin,210		;8235   210
	defb 04ch,0efh,04ch,0f1h,012h,03ah	;8239   L=L+1:
	defb 08bh,020h,043h,04ch,0efh,011h,020h,0dah	;823f   IF CL=0 THEN
	defb 020h,08dh,020h,00eh,0b8h,00bh	;8247    GOSUB 3000
	defb 000h
l210_fin:

; Borra la zona de los textos, de la fila 160 abajo
l300:	defw l300_fin,300		;824e   300
	defb 0afh,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h,03ah	;8252   LINE(0,160)-(511,211),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;8268   PRESET(0,160):
	defb 08eh	;8270   RETURN
	defb 000h
l300_fin:

; La pregunta Yes / No. S1 = 0 es que si. La barra empieza donde se quedo en la pregunta anterior
l500:	defw l500_fin,500		;8272   500
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8276   GOSUB 3000:
	defb 059h,04eh,024h,0efh,022h,022h	;827c   YN$=""
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8283   510
	defb 0c3h,028h,01ch,090h,001h,02ch,00fh,010h,029h,03ah	;8287   PRESET(400,16):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,020h,06fh,072h,020h,04eh,06fh,03fh,022h	;8291   PRINT #1,"Yes or No?"
	defb 000h
l510_fin:
;     ¿Si o no?
l530:	defw l530_fin,530		;82a3   530
	defb 0c3h,028h,01ch,0a6h,001h,02ch,00fh,020h,029h,03ah	;82a7   PRESET(422,32):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,022h,03ah	;82b1   PRINT #1,"Yes":
	defb 0c3h,028h,01ch,0a6h,001h,02ch,00fh,030h,029h,03ah	;82bc   PRESET(422,48):
	defb 091h,020h,023h,012h,02ch,022h,04eh,06fh,022h	;82c6   PRINT #1,"No"
	defb 000h
l530_fin:
;     Si
l550:	defw l550_fin,550		;82d0   550
	defb 08bh,020h,059h,04eh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,06ch,002h	;82d4   IF YN$=CHR$(13) GOTO 620
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;82e7   560
	defb 0afh,028h,01ch,0a5h,001h,02ch,00fh,020h,0f1h,053h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h,053h	;82eb   LINE(421,32+S*16)-(464,38+S*16),1,BF,XOR:
	defb 0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;8303
	defb 053h,0efh,053h,031h	;830f   S=S1
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8314   570
	defb 059h,04eh,024h,0efh,085h,024h,028h,012h,029h,03ah	;8318   YN$=INPUT$(1):
	defb 059h,04eh,0efh,0ffh,095h,028h,059h,04eh,024h,029h,03ah	;8322   YN=ASC(YN$):
	defb 053h,031h,0efh,053h,031h,0f1h,028h,059h,04eh,0efh,00fh,01eh,029h,0f2h,028h,059h,04eh,0efh,00fh,01fh,029h	;832d   S1=S1+(YN=30)-(YN=31)
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8343   580
	defb 08bh,020h,053h,031h,0f0h,011h,020h,0dah	;8347   IF S1<0 THEN
	defb 020h,053h,031h,0efh,011h	;834f    S1=0
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8355   590
	defb 08bh,020h,053h,031h,0eeh,012h,020h,0dah	;8359   IF S1>1 THEN
	defb 020h,053h,031h,0efh,012h	;8361    S1=1
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8367   600
	defb 0afh,028h,01ch,0a5h,001h,02ch,00fh,020h,0f1h,053h,031h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h	;836b   LINE(421,32+S1*16)-(464,38+S1*16),1,BF,XOR
	defb 053h,031h,0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h	;8383
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8391   610
	defb 089h,020h,00eh,026h,002h	;8395   GOTO 550
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;839b   620
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;839f   GOSUB 3000:
	defb 08dh,020h,00eh,02ch,001h,03ah	;83a5   GOSUB 300:
	defb 08eh	;83ab   RETURN
	defb 000h
l620_fin:

; Pintar el dibujo PN: borra el hueco, abre el fichero solo para saber su primer cluster (bytes 26 y 27 de su ficha), lo pasa a sector y llama a 0xDB00
l1000:	defw l1000_fin,1000		;83ad   1000
	defb 0afh,028h,018h,02ch,00fh,024h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,092h,029h,02ch,011h,02ch,042h,046h,03ah	;83b1   LINE(7,36)-(386,146),0,BF:
	defb 046h,049h,024h,0efh,022h,050h,049h,043h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,050h,04eh,029h,02ch,013h,029h	;83c7   FI$="PIC"+MID$(STR$(PN),2)
	defb 000h
l1000_fin:
l1040:	defw l1040_fin,1040		;83de   1040
	defb 0b0h,020h,046h,049h,024h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;83e2   OPEN FI$ FOR INPUT AS #2:
	defb 041h,0efh,0e7h,028h,023h,013h,029h,03ah	;83f2   A=VARPTR(#2):
	defb 042h,0efh,0ffh,097h,028h,041h,0f1h,012h,029h,0f1h,0ffh,097h,028h,041h,0f1h,013h,029h,0f3h,01ch,000h,001h,0f2h,01dh,045h	;83fa   B=PEEK(A+1)+PEEK(A+2)*256-65536:
	defb 065h,053h,060h,03ah	;8412
	defb 041h,0efh,0ffh,097h,028h,042h,0f1h,00fh,01ah,029h,0f1h,0ffh,097h,028h,042h,0f1h,00fh,01bh,029h,0f3h,01ch,000h,001h,03ah	;8416   A=PEEK(B+26)+PEEK(B+27)*256:
	defb 0b4h,020h,023h,013h,03ah	;842e   CLOSE #2:
	defb 041h,0efh,041h,0f3h,013h,0f1h,019h	;8433   A=A*2+8
	defb 000h
l1040_fin:
l1045:	defw l1045_fin,1045		;843b   1045
	defb 098h,020h,00ch,000h,0dch,02ch,041h,020h,0fbh,020h,01ch,000h,001h,03ah	;843f   POKE &HDC00,A MOD 256:
	defb 098h,020h,00ch,001h,0dch,02ch,0ffh,085h,028h,041h,0f4h,01ch,000h,001h,029h	;844d   POKE &HDC01,INT(A/256)
	defb 000h
l1045_fin:
l1060:	defw l1060_fin,1060		;845d   1060
	defb 041h,0efh,0ddh,011h,028h,041h,029h,03ah	;8461   A=USR0(A):
	defb 089h,020h,00eh,02ch,001h	;8469   GOTO 300
	defb 000h
l1060_fin:

; Escribir MS$: empieza en hiragana; con C = 1 (las opciones de un menu) no deja margen
l2000:	defw l2000_fin,2000		;846f   2000
	defb 04bh,04eh,0efh,012h,03ah	;8473   KN=1:
	defb 042h,0efh,012h,03ah	;8478   B=1:
	defb 08bh,020h,043h,0efh,011h,020h,0dah	;847c   IF C=0 THEN
	defb 020h,091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,022h,03bh	;8483    PRINT #1,"    ";
	defb 000h
l2000_fin:

; Letra a letra: una raya baja cambia entre hiragana y katakana; en hiragana, a cada letra le resta o suma 32
l2010:	defw l2010_fin,2010		;8491   2010
	defb 082h,020h,04bh,04bh,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,04dh,053h,024h,029h	;8495   FOR KK=1 TO LEN(MS$)
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;84a6   2020
	defb 041h,024h,0efh,0ffh,083h,028h,04dh,053h,024h,02ch,04bh,04bh,02ch,012h,029h	;84aa   A$=MID$(MS$,KK,1)
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;84ba   2030
	defb 08bh,020h,041h,024h,0efh,022h,05fh,022h,020h,0dah	;84be   IF A$="_" THEN
	defb 020h,04bh,04eh,0efh,012h,0f2h,04bh,04eh,03ah	;84c8    KN=1-KN:
	defb 089h,020h,00eh,03eh,008h	;84d1   GOTO 2110
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;84d7   2040
	defb 08bh,020h,028h,041h,024h,0eeh,0efh,022h,0a6h,022h,020h,0f6h,020h,041h,024h,0f0h,0efh,022h,0bfh,022h,029h,020h,0f6h,020h	;84db   IF (A$>="ヲ" AND A$<="ソ") AND KN THEN
	defb 04bh,04eh,020h,0dah	;84f3
	defb 020h,041h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,041h,024h,029h,0f2h,00ch,020h,000h,029h	;84f7    A$=CHR$(ASC(A$)-&H20)
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;850a   2050
	defb 08bh,020h,028h,041h,024h,0eeh,0efh,022h,0c0h,022h,020h,0f6h,020h,041h,024h,0f0h,0efh,022h,0ddh,022h,029h,020h,0f6h,020h	;850e   IF (A$>="タ" AND A$<="ン") AND KN THEN
	defb 04bh,04eh,020h,0dah	;8526
	defb 020h,041h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,041h,024h,029h,0f1h,00ch,020h,000h,029h,03ah	;852a    A$=CHR$(ASC(A$)+&H20):
	defb 089h,020h,00eh,034h,008h	;853d   GOTO 2100
	defb 000h
l2050_fin:

; Seis abreviaturas: め anio, も mes, や dia, ゆ hora, よ minuto, ら segundo
l2060:	defw l2060_fin,2060		;8543   2060
	defb 08bh,020h,041h,024h,0efh,022h,0f2h,022h,020h,0dah	;8547   IF A$="め" THEN
	defb 020h,041h,024h,0efh,022h,0e8h,0fdh,022h	;8551    A$="ねん"
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;855a   2070
	defb 08bh,020h,041h,024h,0efh,022h,0f3h,022h,020h,0dah	;855e   IF A$="も" THEN
	defb 020h,041h,024h,0efh,022h,096h,0deh,0e2h,022h	;8568    A$="か゛つ"
	defb 000h
l2070_fin:
l2075:	defw l2075_fin,2075		;8572   2075
	defb 08bh,020h,041h,024h,0efh,022h,0f4h,022h,020h,0dah	;8576   IF A$="や" THEN
	defb 020h,041h,024h,0efh,022h,0e6h,0e1h,022h	;8580    A$="にち"
	defb 000h
l2075_fin:
l2080:	defw l2080_fin,2080		;8589   2080
	defb 08bh,020h,041h,024h,0efh,022h,0f5h,022h,020h,0dah	;858d   IF A$="ゆ" THEN
	defb 020h,041h,024h,0efh,022h,09ch,0deh,022h	;8597    A$="し゛"
	defb 000h
l2080_fin:
l2085:	defw l2085_fin,2085		;85a0   2085
	defb 08bh,020h,041h,024h,0efh,022h,0f6h,022h,020h,0dah	;85a4   IF A$="よ" THEN
	defb 020h,041h,024h,0efh,022h,0ech,0fdh,022h	;85ae    A$="ふん"
	defb 000h
l2085_fin:
l2090:	defw l2090_fin,2090		;85b7   2090
	defb 08bh,020h,041h,024h,0efh,022h,0f7h,022h,020h,0dah	;85bb   IF A$="ら" THEN
	defb 020h,041h,024h,0efh,022h,0ebh,0deh,08eh,093h,022h	;85c5    A$="ひ゛ょう"
	defb 000h
l2090_fin:

; La escribe; a las 40 letras salta de renglon, aunque parta una palabra
l2100:	defw l2100_fin,2100		;85d0   2100
	defb 082h,020h,04bh,04ah,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,041h,024h,029h	;85d4   FOR KJ=1 TO LEN(A$)
	defb 000h
l2100_fin:
l2103:	defw l2103_fin,2103		;85e4   2103
	defb 08bh,020h,042h,0efh,00fh,029h,020h,0dah	;85e8   IF B=41 THEN
	defb 020h,091h,020h,023h,012h,02ch,022h,020h,022h,03ah	;85f0    PRINT #1," ":
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,022h,03bh,03ah	;85fa   PRINT #1,"    ";:
	defb 042h,0efh,012h	;8607   B=1
	defb 000h
l2103_fin:
l2105:	defw l2105_fin,2105		;860b   2105
	defb 091h,020h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,04bh,04ah,02ch,012h,029h,03bh,03ah	;860f   PRINT #1,MID$(A$,KJ,1);:
	defb 042h,0efh,042h,0f1h,012h	;8621   B=B+1
	defb 000h
l2105_fin:
l2107:	defw l2107_fin,2107		;8627   2107
	defb 083h	;862b   NEXT
	defb 000h
l2107_fin:
l2110:	defw l2110_fin,2110		;862d   2110
	defb 083h	;8631   NEXT
	defb 000h
l2110_fin:
l2130:	defw l2130_fin,2130		;8633   2130
	defb 091h,020h,023h,012h,02ch,022h,022h	;8637   PRINT #1,""
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;863f   2140
	defb 08eh	;8643   RETURN
	defb 000h
l2140_fin:

; Borra el menu
l3000:	defw l3000_fin,3000		;8645   3000
	defb 0afh,028h,01ch,081h,001h,02ch,00fh,00fh,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,076h,029h,02ch,011h,02ch,042h,046h,03ah	;8649   LINE(385,15)-(511,118),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;8661   PRESET(0,160):
	defb 08eh	;8669   RETURN
	defb 000h
l3000_fin:

; Pide la barra espaciadora, la espera y borra los textos
l4000:	defw l4000_fin,4000		;866b   4000
	defb 091h,020h,023h,012h,02ch,0dfh,00fh,014h,029h,03bh,03ah	;866f   PRINT #1,SPC(20);:
	defb 04dh,053h,024h,0efh,022h,05fh,0bdh,0cdh,0dfh,0b0h,0bdh,0a5h,0b7h,0b0h,05fh,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h,0deh,0bbh	;867a   MS$="_スヘ゜ース・キー_ヲ オシテクタ゛サイ":
	defb 0b2h,022h,03ah	;8692
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8695   GOSUB 2000:
	defb 057h,024h,0efh,022h,022h	;869b   W$=""
	defb 000h
l4000_fin:
;     Pulsa la barra espaciadora
l4010:	defw l4010_fin,4010		;86a1   4010
	defb 08bh,020h,057h,024h,0efh,022h,020h,022h,020h,0dah	;86a5   IF W$=" " THEN
	defb 020h,00eh,02ch,001h	;86af    300
	defb 000h
l4010_fin:
l4020:	defw l4020_fin,4020		;86b4   4020
	defb 057h,024h,0efh,085h,024h,028h,012h,029h,03ah	;86b8   W$=INPUT$(1):
	defb 089h,020h,00eh,0aah,00fh	;86c1   GOTO 4010
	defb 000h
l4020_fin:

; SAVE: mira que el fichero sea de este juego (BTTFb), lo borra y escribe uno nuevo. Si no lo es, ERROR 63: pitidos sin fin (45050)
l5000:	defw l5000_fin,5000		;86c7   5000
	defb 03ah,08fh,0e6h	;86cb   '
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;86cf   5010
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;86d3   OPEN "save" FOR INPUT AS #2:
	defb 049h,024h,0efh,085h,024h,028h,016h,02ch,013h,029h,03ah	;86e6   I$=INPUT$(5,2):
	defb 08bh,020h,049h,024h,0efh,022h,042h,054h,054h,046h,062h,022h,020h,0dah	;86f1   IF I$="BTTFb" THEN
	defb 020h,0b4h,020h,023h,013h,03ah	;86ff    CLOSE #2:
	defb 0d4h,022h,053h,041h,056h,045h,022h,03ah	;8705   KILL"SAVE":
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,013h,020h	;870d   OPEN "save" FOR OUTPUT AS #2 
	defb 03ah,0a1h,020h,0b4h,020h,023h,013h,03ah	;8721   ELSE CLOSE #2:
	defb 0a6h,020h,00fh,03fh	;8729   ERROR 63
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;872e   5020
	defb 08dh,020h,00eh,04ch,01dh,03ah	;8732   GOSUB 7500:
	defb 091h,020h,023h,013h,02ch,022h,042h,054h,054h,046h,062h,022h,03ah	;8738   PRINT #2,"BTTFb":
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8745   FOR I=1 TO 14:
	defb 091h,020h,023h,013h,02ch,056h,052h,028h,049h,029h,03ah	;8750   PRINT #2,VR(I):
	defb 083h	;875b   NEXT
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;875d   5030
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;8761   FOR I=0 TO 11:
	defb 091h,020h,023h,013h,02ch,04dh,04fh,054h,028h,049h,029h,03ah	;876c   PRINT #2,MOT(I):
	defb 083h,03ah	;8778   NEXT:
	defb 0b4h,020h,023h,013h	;877a   CLOSE #2
	defb 000h
l5030_fin:

; Volver sin hacer nada: es lo que hacen las ordenes que no sirven en una escena
l6000:	defw l6000_fin,6000		;877f   6000
	defb 08eh	;8783   RETURN
	defb 000h
l6000_fin:

; Las catorce variables y el equipaje, de la memoria al programa (7000) y al reves (7200)
l7000:	defw l7000_fin,7000		;8785   7000
	defb 044h,0efh,00ch,010h,0dch	;8789   D=&HDC10
	defb 000h
l7000_fin:
l7010:	defw l7010_fin,7010		;878f   7010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8793   FOR I=1 TO 14:
	defb 056h,052h,028h,049h,029h,0efh,0ffh,097h,028h,044h,0f1h,049h,029h,03ah	;879e   VR(I)=PEEK(D+I):
	defb 083h,03ah	;87ac   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;87ae   FOR I=0 TO 11:
	defb 04dh,04fh,054h,028h,049h,029h,0efh,0ffh,097h,028h,044h,0f1h,00fh,00fh,0f1h,049h,029h,03ah	;87b9   MOT(I)=PEEK(D+15+I):
	defb 083h	;87cb   NEXT
	defb 000h
l7010_fin:
l7100:	defw l7100_fin,7100		;87cd   7100
	defb 041h,044h,0efh,056h,052h,028h,012h,029h,03ah	;87d1   AD=VR(1):
	defb 044h,045h,0efh,056h,052h,028h,013h,029h,03ah	;87da   DE=VR(2):
	defb 042h,046h,0efh,056h,052h,028h,014h,029h,03ah	;87e3   BF=VR(3):
	defb 044h,041h,0efh,056h,052h,028h,015h,029h,03ah	;87ec   DA=VR(4):
	defb 045h,049h,0efh,056h,052h,028h,016h,029h,03ah	;87f5   EI=VR(5):
	defb 050h,041h,0efh,056h,052h,028h,017h,029h,03ah	;87fe   PA=VR(6):
	defb 053h,043h,0efh,056h,052h,028h,018h,029h,03ah	;8807   SC=VR(7):
	defb 053h,053h,0efh,011h,03ah	;8810   SS=0:
	defb 054h,055h,0efh,056h,052h,028h,01ah,029h,03ah	;8815   TU=VR(9):
	defb 056h,044h,0efh,056h,052h,028h,00fh,00ah,029h,03ah	;881e   VD=VR(10):
	defb 050h,04dh,0efh,056h,052h,028h,00fh,00bh,029h,03ah	;8828   PM=VR(11):
	defb 054h,054h,0efh,056h,052h,028h,00fh,00ch,029h,03ah	;8832   TT=VR(12):
	defb 048h,045h,043h,0efh,056h,052h,028h,00fh,00dh,029h,03ah	;883c   HEC=VR(13):
	defb 054h,045h,0efh,056h,052h,028h,00fh,00eh,029h,03ah	;8847   TE=VR(14):
	defb 08eh	;8851   RETURN
	defb 000h
l7100_fin:
l7200:	defw l7200_fin,7200		;8853   7200
	defb 08dh,020h,00eh,04ch,01dh,03ah	;8857   GOSUB 7500:
	defb 044h,0efh,00ch,010h,0dch,03ah	;885d   D=&HDC10:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8863   FOR I=1 TO 14:
	defb 098h,020h,044h,0f1h,049h,02ch,0ffh,086h,028h,056h,052h,028h,049h,029h,029h,03ah	;886e   POKE D+I,ABS(VR(I)):
	defb 083h,03ah	;887e   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;8880   FOR I=0 TO 11:
	defb 098h,020h,044h,0f1h,049h,0f1h,00fh,00fh,02ch,0ffh,086h,028h,04dh,04fh,054h,028h,049h,029h,029h,03ah	;888b   POKE D+I+15,ABS(MOT(I)):
	defb 083h,03ah	;889f   NEXT:
	defb 08eh	;88a1   RETURN
	defb 000h
l7200_fin:
l7500:	defw l7500_fin,7500		;88a3   7500
	defb 056h,052h,028h,012h,029h,0efh,041h,044h,03ah	;88a7   VR(1)=AD:
	defb 056h,052h,028h,013h,029h,0efh,044h,045h,03ah	;88b0   VR(2)=DE:
	defb 056h,052h,028h,014h,029h,0efh,042h,046h,03ah	;88b9   VR(3)=BF:
	defb 056h,052h,028h,015h,029h,0efh,044h,041h,03ah	;88c2   VR(4)=DA:
	defb 056h,052h,028h,016h,029h,0efh,045h,049h,03ah	;88cb   VR(5)=EI:
	defb 056h,052h,028h,017h,029h,0efh,050h,041h,03ah	;88d4   VR(6)=PA:
	defb 056h,052h,028h,018h,029h,0efh,053h,043h,03ah	;88dd   VR(7)=SC:
	defb 056h,052h,028h,019h,029h,0efh,053h,053h,03ah	;88e6   VR(8)=SS:
	defb 056h,052h,028h,01ah,029h,0efh,054h,055h,03ah	;88ef   VR(9)=TU:
	defb 056h,052h,028h,00fh,00ah,029h,0efh,056h,044h,03ah	;88f8   VR(10)=VD:
	defb 056h,052h,028h,00fh,00bh,029h,0efh,050h,04dh,03ah	;8902   VR(11)=PM:
	defb 056h,052h,028h,00fh,00ch,029h,0efh,054h,054h,03ah	;890c   VR(12)=TT:
	defb 056h,052h,028h,00fh,00dh,029h,0efh,048h,045h,043h,03ah	;8916   VR(13)=HEC:
	defb 056h,052h,028h,00fh,00eh,029h,0efh,054h,045h,03ah	;8921   VR(14)=TE:
	defb 08eh	;892b   RETURN
	defb 000h
l7500_fin:

; ESCENA 1, el laboratorio de Doc (PIC1). El telefono suena; de las once ordenes, ocho hacen algo
l10000:	defw l10000_fin,10000		;892d   10000
	defb 03ah,08fh,0e6h	;8931   '
	defb 000h
l10000_fin:
l10010:	defw l10010_fin,10010		;8935   10010
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8939   GOSUB 3000:
	defb 053h,043h,0efh,012h,03ah	;893f   SC=1:
	defb 08ch,020h,00eh,03ch,000h,03ah	;8944   RESTORE 60:
	defb 050h,04eh,0efh,012h,03ah	;894a   PN=1:
	defb 08dh,020h,00eh,0e8h,003h	;894f   GOSUB 1000
	defb 000h
l10010_fin:
l10020:	defw l10020_fin,10020		;8955   10020
	defb 04dh,053h,024h,0efh,022h,0b6h,0deh,0afh,0bah,0b3h,0c6h,020h,0b2h,0b8h,0c4h,0c1h,0adh,0b3h,0a4h,0ceh,0deh,0b8h,0cah,05fh	;8959   MS$="カ゛ッコウニ イクトチュウ、ホ゛クハ_キ゛ター_ノレンシュウヲシヨウト _ト゛ク・フ゛ラウン_ノ ケンキュウシツヘヤッテキタ。ココニハ、タクサンノトケイヤ アヤシケ゛ナキカイテ゛イッハ゜イタ゛。":
	defb 0b7h,0deh,0c0h,0b0h,05fh,0c9h,0dah,0ddh,0bch,0adh,0b3h,0a6h,0bch,0d6h,0b3h,0c4h,020h,05fh,0c4h,0deh,0b8h,0a5h,0cch,0deh	;8971
	defb 0d7h,0b3h,0ddh,05fh,0c9h,020h,0b9h,0ddh,0b7h,0adh,0b3h,0bch,0c2h,0cdh,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,0bah,0bah,0c6h,0cah	;8989
	defb 0a4h,0c0h,0b8h,0bbh,0ddh,0c9h,0c4h,0b9h,0b2h,0d4h,020h,0b1h,0d4h,0bch,0b9h,0deh,0c5h,0b7h,0b6h,0b2h,0c3h,0deh,0b2h,0afh	;89a1
	defb 0cah,0dfh,0b2h,0c0h,0deh,0a1h,022h,03ah	;89b9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;89c1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;89c7   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,0bah,0bah,0bdh,0b3h,0bch,0deh,0c2h,020h,0ceh,0deh,0b8h,0c6h	;89cd   MS$="_ト゛ク_ハ、ココスウシ゛ツ ホ゛クニタ゛マッテ ト゛コカヘクモカ゛クレシテイル。 イッタイト゛コヘイッテシマッタンタ゛ロウ?":
	defb 0c0h,0deh,0cfh,0afh,0c3h,020h,0c4h,0deh,0bah,0b6h,0cdh,0b8h,0d3h,0b6h,0deh,0b8h,0dah,0bch,0c3h,0b2h,0d9h,0a1h,020h,0b2h	;89e5
	defb 0afh,0c0h,0b2h,0c4h,0deh,0bah,0cdh,0b2h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0ddh,0c0h,0deh,0dbh,0b3h,03fh,022h,03ah	;89fd
	defb 08dh,020h,00eh,0d0h,007h	;8a13   GOSUB 2000
	defb 000h
l10020_fin:
;     De camino al instituto me pase por el laboratorio de Doc Brown para practicar con la guitarra. Esta lleno de relojes y de maquinas raras.
;     Doc lleva unos dias desaparecido, sin decirme nada. ¿Donde se habra metido?
l10030:	defw l10030_fin,10030		;8a19   10030
	defb 04dh,053h,024h,0efh,022h,0b2h,0b7h,0c5h,0d8h,020h,0c3h,0deh,0ddh,0dch,0b6h,0deh,020h,0b6h,0b6h,0afh,0c3h,0b7h,0c0h,0a1h	;8a1d   MS$="イキナリ テ゛ンワカ゛ カカッテキタ。":
	defb 022h,03ah	;8a35
	defb 08dh,020h,00eh,0d0h,007h	;8a37   GOSUB 2000
	defb 000h
l10030_fin:
;     De repente suena el telefono.
l10040:	defw l10040_fin,10040		;8a3d   10040
	defb 08ch,020h,00eh,03ch,000h,03ah	;8a41   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;8a47   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0a6h,027h,02ch,00eh,070h,017h,02ch,00eh,0d8h,027h,02ch,00eh,070h,017h,02ch,00eh,0f6h	;8a4d   ON L GOSUB 10150,6000,10200,6000,10230,6000,10250,10286,10300,10320,10400,5000
	defb 027h,02ch,00eh,070h,017h,02ch,00eh,00ah,028h,02ch,00eh,02eh,028h,02ch,00eh,03ch,028h,02ch,00eh,050h,028h,02ch,00eh,0a0h	;8a65
	defb 028h,02ch,00eh,088h,013h	;8a7d
	defb 000h
l10040_fin:
l10050:	defw l10050_fin,10050		;8a83   10050
	defb 089h,020h,00eh,038h,027h	;8a87   GOTO 10040
	defb 000h
l10050_fin:

; Mirar el reloj o la television: las noticias hablan del plutonio robado
l10150:	defw l10150_fin,10150		;8a8d   10150
	defb 08ch,020h,00eh,0a6h,027h,03ah	;8a91   RESTORE 10150:
	defb 084h,020h,031h,02ch,0c4h,0b9h,0b2h,02ch,05fh,0c3h,0dah,0cbh,0deh,05fh	;8a97   DATA 1,トケイ,_テレヒ゛_
	defb 000h
l10150_fin:
;     Reloj
;     Television
l10160:	defw l10160_fin,10160		;8aa6   10160
	defb 08dh,020h,00eh,064h,000h,03ah	;8aaa   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0bah,027h,02ch,00eh,0c4h,027h	;8ab0   ON L GOTO 10170,10180
	defb 000h
l10160_fin:
l10170:	defw l10170_fin,10170		;8abe   10170
	defb 04dh,053h,024h,0efh,022h,0cfh,0c0h,0deh,020h,038h,0f5h,0cfh,0b4h,0c0h,0deh,0a1h,022h,03ah	;8ac2   MS$="マタ゛ 8ゆマエタ゛。":
	defb 089h,020h,00eh,0d0h,007h	;8ad4   GOTO 2000
	defb 000h
l10170_fin:
;     Todavia no son las 8.
l10180:	defw l10180_fin,10180		;8ada   10180
	defb 04dh,053h,024h,0efh,022h,0b1h,0bbh,0c9h,05fh,0c6h,0adh,0b0h,0bdh,05fh,0b6h,0deh,020h,0c5h,0b6h,0deh,0dah,0c3h,0b2h,0d9h	;8ade   MS$="アサノ_ニュース_カ゛ ナカ゛レテイル。":
	defb 0a1h,022h,03ah	;8af6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8af9   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0b6h,0deh,020h,05fh,0d8h,0cbh,0deh,0b1h,05fh,0c9h	;8aff   MS$="_フ゜ルトニウム_カ゛ _リヒ゛ア_ノ_テロリスト_ニ ヌスマレタトイッテイル。ナニニツカウツモリタ゛ロウ":
	defb 05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c6h,020h,0c7h,0bdh,0cfh,0dah,0c0h,0c4h,0b2h,0afh,0c3h,0b2h,0d9h,0a1h,0c5h,0c6h,0c6h	;8b17
	defb 0c2h,0b6h,0b3h,0c2h,0d3h,0d8h,0c0h,0deh,0dbh,0b3h,022h,03ah	;8b2f
	defb 089h,020h,00eh,0d0h,007h	;8b3b   GOTO 2000
	defb 000h
l10180_fin:
;     Estan dando las noticias de la maniana.
;     Dicen que unos terroristas libios han robado plutonio. ¿Para que lo querran?

; Contestar: Doc cita a Marty a la 1:15 en el aparcamiento. Y al instituto
l10200:	defw l10200_fin,10200		;8b41   10200
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,0b6h,020h,0dch,0c0h,0bch,0c0h,0deh,0a1h,0a3h,020h,0c3h,0deh	;8b45   MS$="「_マーティ_カ ワタシタ゛。」 テ゛ンワハ、_ト゛ク_カラタ゛ッタ。":
	defb 0ddh,0dch,0cah,0a4h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0d7h,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;8b5d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8b6f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8b75   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c2h,0b2h,0c6h,020h,0c5h,0b6h,0deh,0c8h,0ddh,0c9h,020h,0b9h,0ddh,0b7h,0adh,0b3h,0a6h,020h	;8b7b   MS$="「ツイニ ナカ゛ネンノ ケンキュウヲ タメストキカ゛キタ。 ヨルノ 1ゆ15よニ _ツインハ゜インス゛ショッヒ゜ンク゛センター_ノ チュウシャシ゛ョウマテ゛ キテクレ。」":
	defb 0c0h,0d2h,0bdh,0c4h,0b7h,0b6h,0deh,0b7h,0c0h,0a1h,020h,0d6h,0d9h,0c9h,020h,031h,0f5h,031h,035h,0f6h,0c6h,020h,05fh,0c2h	;8b93
	defb 0b2h,0ddh,0cah,0dfh,0b2h,0ddh,0bdh,0deh,0bch,0aeh,0afh,0cbh,0dfh,0ddh,0b8h,0deh,0beh,0ddh,0c0h,0b0h,05fh,0c9h,020h,0c1h	;8bab
	defb 0adh,0b3h,0bch,0ach,0bch,0deh,0aeh,0b3h,0cfh,0c3h,0deh,020h,0b7h,0c3h,0b8h,0dah,0a1h,0a3h,022h,03ah	;8bc3
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8bd7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8bdd   GOSUB 4000
	defb 000h
l10200_fin:
;     "¿Marty? Soy yo." El que llamaba era Doc.
;     "Por fin ha llegado la hora de probar lo que llevo tantos anios investigando. Ven esta noche a la 1:15 al aparcamiento del centro comercial Twin Pines."
l10210:	defw l10210_fin,10210		;8be3   10210
	defb 04dh,053h,024h,0efh,022h,0a2h,04fh,06bh,020h,05fh,0c4h,0deh,0b8h,05fh,0a3h,020h,0bfh,0c9h,0c4h,0b7h,0a4h,0b2h,0afh,0beh	;8be7   MS$="「Ok _ト゛ク_」 ソノトキ、イッセイニ トケイカ゛ナッタ。":
	defb 0b2h,0c6h,020h,0c4h,0b9h,0b2h,0b6h,0deh,0c5h,0afh,0c0h,0a1h,022h,03ah	;8bff
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8c0d   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,038h,0f5h,0b6h,021h,020h,0d4h,0afh,0c0h,0a4h,032h,035h,0f6h,0cbh,0dfh,0afh,0c0h,0d8h,0b5h	;8c13   MS$="「8ゆカ! ヤッタ、25よヒ゜ッタリオクレタソ゛。」":
	defb 0b8h,0dah,0c0h,0bfh,0deh,0a1h,0a3h,022h,03ah	;8c2b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8c34   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8c3a   GOSUB 4000:
	defb 089h,020h,00eh,094h,02ah	;8c40   GOTO 10900
	defb 000h
l10210_fin:
;     "Vale, Doc." En ese momento se pusieron a sonar todos los relojes a la vez.
;     "¿Son las 8? ¡Bien, van exactamente 25 minutos atrasados!"

; Escuchar, buscar a Doc o al perro, y coger el telefono, que es contestar
l10230:	defw l10230_fin,10230		;8c46   10230
	defb 04dh,053h,024h,0efh,022h,0bbh,0afh,0b7h,0b6h,0d7h,020h,0c3h,0deh,0ddh,0dch,0b6h,0deh,020h,0c5h,0d8h,0afh,0cah,0dfh,0c5h	;8c4a   MS$="サッキカラ テ゛ンワカ゛ ナリッハ゜ナシタ゛。":
	defb 0bch,0c0h,0deh,0a1h,022h,03ah	;8c62
	defb 089h,020h,00eh,0d0h,007h	;8c68   GOTO 2000
	defb 000h
l10230_fin:
;     El telefono lleva un rato sonando sin parar.
l10250:	defw l10250_fin,10250		;8c6e   10250
	defb 08ch,020h,00eh,00ah,028h,03ah	;8c72   RESTORE 10250:
	defb 084h,020h,031h,02ch,05fh,0c4h,0deh,0b8h,05fh,02ch,05fh,0b1h,0b2h,0ddh,0bch,0adh,0c0h,0b2h,0ddh,05fh	;8c78   DATA 1,_ト゛ク_,_アインシュタイン_
	defb 000h
l10250_fin:
;     Doc
;     Einstein
l10260:	defw l10260_fin,10260		;8c8d   10260
	defb 08dh,020h,00eh,064h,000h,03ah	;8c91   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,01eh,028h,02ch,00eh,028h,028h	;8c97   ON L GOTO 10270,10280
	defb 000h
l10260_fin:
l10270:	defw l10270_fin,10270		;8ca5   10270
	defb 04dh,053h,024h,0efh,022h,0b7h,0aeh,0b3h,0d3h,020h,0b2h,0c5h,0b2h,0d7h,0bch,0b2h,0a1h,022h,03ah	;8ca9   MS$="キョウモ イナイラシイ。":
	defb 089h,020h,00eh,0d0h,007h	;8cbc   GOTO 2000
	defb 000h
l10270_fin:
;     Parece que hoy tampoco esta.
l10280:	defw l10280_fin,10280		;8cc2   10280
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0b1h,0b2h,0b9h,0ddh,020h,05fh,0b1h,0b2h,0ddh,0bch,0adh,0c0h	;8cc6   MS$="_ト゛ク_ノ アイケン _アインシュタイン_モ、 _ト゛ク_トイッショニ クモカ゛クレシテイル。":
	defb 0b2h,0ddh,05fh,0d3h,0a4h,020h,05fh,0c4h,0deh,0b8h,05fh,0c4h,0b2h,0afh,0bch,0aeh,0c6h,020h,0b8h,0d3h,0b6h,0deh,0b8h,0dah	;8cde
	defb 0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;8cf6
	defb 089h,020h,00eh,0d0h,007h	;8cfd   GOTO 2000
	defb 000h
l10280_fin:
;     Einstein, el perro de Doc, ha desaparecido con el.
l10286:	defw l10286_fin,10286		;8d03   10286
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8d07   GOSUB 3000:
	defb 04dh,0efh,011h,03ah	;8d0d   M=0:
	defb 041h,024h,028h,011h,029h,0efh,022h,0c3h,0deh,0ddh,0dch,022h,03ah	;8d11   A$(0)="テ゛ンワ":
	defb 0c3h,028h,01ch,090h,001h,02ch,00fh,010h,029h,03ah	;8d1e   PRESET(400,16):
	defb 04dh,053h,024h,0efh,041h,024h,028h,011h,029h,03ah	;8d28   MS$=A$(0):
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8d32   GOSUB 2000:
	defb 08dh,020h,00eh,06eh,000h,03ah	;8d38   GOSUB 110:
	defb 089h,020h,00eh,0d8h,027h	;8d3e   GOTO 10200
	defb 000h
l10286_fin:
;     Telefono

; Irse o no hacer nada: DE = 1, no se ha hablado con Doc. Usar: el telefono, o el amplificador, que lo lanza por los aires
l10300:	defw l10300_fin,10300		;8d44   10300
	defb 04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0cah,020h,0b7h,0b6h,0c5h,0b6h,0afh,0c0h,0bah,0c4h,0c6h,0bch,0c3h,0a4h,0b6h	;8d48   MS$="テ゛ンワハ キカナカッタコトニシテ、カ゛ッコウニイクコトニシタ。":
	defb 0deh,0afh,0bah,0b3h,0c6h,0b2h,0b8h,0bah,0c4h,0c6h,0bch,0c0h,0a1h,022h,03ah	;8d60
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8d6f   GOSUB 2000:
	defb 044h,045h,0efh,012h,03ah	;8d75   DE=1:
	defb 08eh,020h,00eh,094h,02ah	;8d7a   RETURN 10900
	defb 000h
l10300_fin:
;     Hice como que no oia el telefono y me fui al instituto.
l10320:	defw l10320_fin,10320		;8d80   10320
	defb 08ch,020h,00eh,050h,028h,03ah	;8d84   RESTORE 10320:
	defb 084h,020h,031h,02ch,0c3h,0deh,0ddh,0dch,02ch,05fh,0b1h,0ddh,0cch,0dfh,05fh	;8d8a   DATA 1,テ゛ンワ,_アンフ゜_
	defb 000h
l10320_fin:
;     Telefono
;     Amplificador
l10330:	defw l10330_fin,10330		;8d9a   10330
	defb 08dh,020h,00eh,064h,000h,03ah	;8d9e   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0d8h,027h,02ch,00eh,064h,028h	;8da4   ON L GOTO 10200,10340
	defb 000h
l10330_fin:
l10340:	defw l10340_fin,10340		;8db2   10340
	defb 04dh,053h,024h,0efh,022h,020h,05fh,0b7h,0deh,0c0h,0b0h,05fh,0c6h,0c2h,0c5h,0b2h,0c3h,0deh,020h,0b5h,0c4h,0a6h,020h,0c0h	;8db6   MS$=" _キ゛ター_ニツナイテ゛ オトヲ タ゛シタトタン、ホ゛クハ フキトハ゛サレテシマッタ。 _アンフ゜_ノ_オーハ゛ーロート゛_タ゛":
	defb 0deh,0bch,0c0h,0c4h,0c0h,0ddh,0a4h,0ceh,0deh,0b8h,0cah,020h,0cch,0b7h,0c4h,0cah,0deh,0bbh,0dah,0c3h,0bch,0cfh,0afh,0c0h	;8dce
	defb 0a1h,020h,05fh,0b1h,0ddh,0cch,0dfh,05fh,0c9h,05fh,0b5h,0b0h,0cah,0deh,0b0h,0dbh,0b0h,0c4h,0deh,05fh,0c0h,0deh,022h,03ah	;8de6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8dfe   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0b2h,0afh,0c0h,0b2h,020h,0c4h,0deh,0b3h,0c5h,0afh,0c3h,0d9h,0ddh,0c0h,0deh,021h,022h,03ah	;8e04   MS$="イッタイ ト゛ウナッテルンタ゛!":
	defb 089h,020h,00eh,0d0h,007h	;8e1b   GOTO 2000
	defb 000h
l10340_fin:
;     Lo conecte a la guitarra y, en cuanto toque una nota, sali volando por los aires. El amplificador se ha sobrecargado.
;     ¿Pero que ha pasado aqui?
l10400:	defw l10400_fin,10400		;8e21   10400
	defb 044h,045h,0efh,012h,03ah	;8e25   DE=1:
	defb 08eh,020h,00eh,094h,02ah	;8e2a   RETURN 10900
	defb 000h
l10400_fin:

; Al instituto, corriendo
l10900:	defw l10900_fin,10900		;8e30   10900
	defb 04dh,053h,024h,0efh,022h,0c1h,0bah,0b8h,0bch,0bfh,0b3h,0c0h,0deh,0a1h,020h,0ceh,0deh,0b8h,0cah,0b5h,0b5h,0b2h,0bfh,0b7h	;8e34   MS$="チコクシソウタ゛。 ホ゛クハオオイソキ゛テ゛、カ゛ッコウヘ ムカッタ。":
	defb 0deh,0c3h,0deh,0a4h,0b6h,0deh,0afh,0bah,0b3h,0cdh,020h,0d1h,0b6h,0afh,0c0h,0a1h,022h,03ah	;8e4c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8e5e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8e64   GOSUB 4000
	defb 000h
l10900_fin:
;     Voy a llegar tarde. Sali corriendo hacia el instituto.

; El instituto: tarde, con Strickland (PIC2), y la prueba del grupo (PIC3)
l11000:	defw l11000_fin,11000		;8e6a   11000
	defb 03ah,08fh,0e6h	;8e6e   '
	defb 000h
l11000_fin:
l11010:	defw l11010_fin,11010		;8e72   11010
	defb 050h,04eh,0efh,013h,03ah	;8e76   PN=2:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8e7b   GOSUB 3000:
	defb 08dh,020h,00eh,0e8h,003h	;8e81   GOSUB 1000
	defb 000h
l11010_fin:
l11020:	defw l11020_fin,11020		;8e87   11020
	defb 04dh,053h,024h,0efh,022h,0cfh,0c0h,0c1h,0bah,0b8h,0bch,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0bah,0dah,0c3h,0deh,034h,0b6h	;8e8b   MS$="マタチコクシテシマッタ。 コレテ゛4カレンソ゛ク。 オマケニ ミツカッタノカ゛ _ストリクラント゛_センセイテ゛ 「_マクフライ_ケノ ニンケ゛ンハ、オチコホ゛レハ゛カリタ゛。」ナンテイヤミマテ゛ イワレテシマッタ。":
	defb 0dah,0ddh,0bfh,0deh,0b8h,0a1h,020h,0b5h,0cfh,0b9h,0c6h,020h,0d0h,0c2h,0b6h,0afh,0c0h,0c9h,0b6h,0deh,020h,05fh,0bdh,0c4h	;8ea3
	defb 0d8h,0b8h,0d7h,0ddh,0c4h,0deh,05fh,0beh,0ddh,0beh,0b2h,0c3h,0deh,020h,0a2h,05fh,0cfh,0b8h,0cch,0d7h,0b2h,05fh,0b9h,0c9h	;8ebb
	defb 020h,0c6h,0ddh,0b9h,0deh,0ddh,0cah,0a4h,0b5h,0c1h,0bah,0ceh,0deh,0dah,0cah,0deh,0b6h,0d8h,0c0h,0deh,0a1h,0a3h,0c5h,0ddh	;8ed3
	defb 0c3h,0b2h,0d4h,0d0h,0cfh,0c3h,0deh,020h,0b2h,0dch,0dah,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;8eeb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8efe   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8f04   GOSUB 4000
	defb 000h
l11020_fin:
;     Otra vez tarde, y van cuatro dias seguidos. Encima me ha pillado el profesor Strickland, que me ha soltado: "En la familia McFly no hay mas que fracasados".
l11510:	defw l11510_fin,11510		;8f0a   11510
	defb 050h,04eh,0efh,014h,03ah	;8f0e   PN=3:
	defb 08dh,020h,00eh,0e8h,003h	;8f13   GOSUB 1000
	defb 000h
l11510_fin:
l11520:	defw l11520_fin,11520		;8f19   11520
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b2h,0cfh,05fh,0dbh,0afh,0b8h,05fh,0c6h,0d1h,0c1h,0adh,0b3h,0a1h,020h	;8f1d   MS$="ホ゛クハ イマ_ロック_ニムチュウ。 キョウハカ゛ッコウノ_タ゛ンスハ゜ーティー_ノ_ハ゛ント゛_ノ_オーテ゛ィション_ノヒタ゛。ホ゛クノ_ク゛ルーフ゜「ヒ゜ンヘット゛_」ナラセ゛ッタイコ゛ウカクタ゛トオモッタ。":
	defb 0b7h,0aeh,0b3h,0cah,0b6h,0deh,0afh,0bah,0b3h,0c9h,05fh,0c0h,0deh,0ddh,0bdh,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,05fh,0c9h,05fh	;8f35
	defb 0cah,0deh,0ddh,0c4h,0deh,05fh,0c9h,05fh,0b5h,0b0h,0c3h,0deh,0a8h,0bch,0aeh,0ddh,05fh,0c9h,0cbh,0c0h,0deh,0a1h,0ceh,0deh	;8f4d
	defb 0b8h,0c9h,05fh,0b8h,0deh,0d9h,0b0h,0cch,0dfh,0a2h,0cbh,0dfh,0ddh,0cdh,0afh,0c4h,0deh,05fh,0a3h,0c5h,0d7h,0beh,0deh,0afh	;8f65
	defb 0c0h,0b2h,0bah,0deh,0b3h,0b6h,0b8h,0c0h,0deh,0c4h,0b5h,0d3h,0afh,0c0h,0a1h,022h,03ah	;8f7d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8f8e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8f94   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bch,0b6h,0bch,0a4h,0b9h,0afh,0b6h,0cah,0d7h,0b8h,0beh,0ddh,0a1h,020h,0b7h,0aeh,0b3h,0cah,0c2h	;8f9a   MS$="シカシ、ケッカハラクセン。 キョウハツイテナイ。":
	defb 0b2h,0c3h,0c5h,0b2h,0a1h,022h,03ah	;8fb2
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8fb9   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8fbf   GOSUB 4000
	defb 000h
l11520_fin:
;     Ahora mismo vivo para el rock. Hoy es la prueba para elegir al grupo que tocara en el baile del instituto. Estaba convencido de que mi grupo, los Pinheads, la pasaria seguro.
;     Pero nos han rechazado. Hoy no es mi dia.

; ESCENA 3, el pueblo con Jennifer (PIC4) y la mujer que pide dinero para la torre (PIC5)
l12000:	defw l12000_fin,12000		;8fc5   12000
	defb 03ah,08fh,0e6h	;8fc9   '
	defb 000h
l12000_fin:
l12010:	defw l12010_fin,12010		;8fcd   12010
	defb 053h,043h,0efh,014h,03ah	;8fd1   SC=3:
	defb 050h,04eh,0efh,015h,03ah	;8fd6   PN=4:
	defb 08dh,020h,00eh,0e8h,003h	;8fdb   GOSUB 1000
	defb 000h
l12010_fin:
l12020:	defw l12020_fin,12020		;8fe1   12020
	defb 04dh,053h,024h,0efh,022h,0ceh,0b3h,0b6h,0bah,0deh,0a4h,05fh,0b6h,0deh,0b0h,0d9h,0cch,0dah,0ddh,0c4h,0deh,05fh,0c9h,05fh	;8fe5   MS$="ホウカコ゛、_カ゛ールフレント゛_ノ_シ゛ェニファー_トマチヲアルイテイタ。":
	defb 0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,0c4h,0cfh,0c1h,0a6h,0b1h,0d9h,0b2h,0c3h,0b2h,0c0h,0a1h,022h,03ah	;8ffd
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9012   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0cfh,0c1h,0c3h,0deh,0cah,020h,05fh,0bah,0deh,0b0h,0d9h,0c3h,0deh,0a8h,0a5h,0b3h,0b2h,0d9h,0bfh	;9018   MS$="マチテ゛ハ _コ゛ールテ゛ィ・ウイルソン_ヲ シチョウニサイセンシヨウト ハテ゛ニセンテ゛ンシテイル。":
	defb 0ddh,05fh,0a6h,020h,0bch,0c1h,0aeh,0b3h,0c6h,0bbh,0b2h,0beh,0ddh,0bch,0d6h,0b3h,0c4h,020h,0cah,0c3h,0deh,0c6h,0beh,0ddh	;9030
	defb 0c3h,0deh,0ddh,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9048
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9052   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9058   GOSUB 4000
	defb 000h
l12020_fin:
;     Despues de clase paseaba por el pueblo con mi novia, Jennifer.
;     En la calle hacen mucha propaganda para reelegir alcalde a Goldie Wilson.
l12030:	defw l12030_fin,12030		;905e   12030
	defb 04dh,053h,024h,0efh,022h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,0cah,0a4h,0a2h,0b1h,0c5h,0c0h,0c0h,0c1h,0c9h,0b4h	;9062   MS$="_シ゛ェニファー_ハ、「アナタタチノエンソウハ、スハ゛ラシカッタワ。 オトカ゛オオキスキ゛タタ゛ケヨ。 _テ゛モテーフ゜_ヲ _レコート゛_カ゛イシャニ オクレハ゛ セ゛ッタイヨ!」ト ハケ゛マシテクレタ。 シカシ、ホ゛クニハ シ゛シンカ゛ナイ。":
	defb 0ddh,0bfh,0b3h,0cah,0a4h,0bdh,0cah,0deh,0d7h,0bch,0b6h,0afh,0c0h,0dch,0a1h,020h,0b5h,0c4h,0b6h,0deh,0b5h,0b5h,0b7h,0bdh	;907a
	defb 0b7h,0deh,0c0h,0c0h,0deh,0b9h,0d6h,0a1h,020h,05fh,0c3h,0deh,0d3h,0c3h,0b0h,0cch,0dfh,05fh,0a6h,020h,05fh,0dah,0bah,0b0h	;9092
	defb 0c4h,0deh,05fh,0b6h,0deh,0b2h,0bch,0ach,0c6h,020h,0b5h,0b8h,0dah,0cah,0deh,020h,0beh,0deh,0afh,0c0h,0b2h,0d6h,021h,0a3h	;90aa
	defb 0c4h,020h,0cah,0b9h,0deh,0cfh,0bch,0c3h,0b8h,0dah,0c0h,0a1h,020h,0bch,0b6h,0bch,0a4h,0ceh,0deh,0b8h,0c6h,0cah,020h,0bch	;90c2
	defb 0deh,0bch,0ddh,0b6h,0deh,0c5h,0b2h,0a1h,022h,03ah	;90da
	defb 08dh,020h,00eh,0d0h,007h,03ah	;90e4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;90ea   GOSUB 4000
	defb 000h
l12030_fin:
;     Jennifer me animo: "Habeis tocado de maravilla. Solo que demasiado fuerte. Mandad una maqueta a una discografica y os cogen seguro". Pero yo no me fio nada de mi mismo.
l12040:	defw l12040_fin,12040		;90f0   12040
	defb 050h,04eh,0efh,016h,03ah	;90f4   PN=5:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;90f9   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0bfh,0ddh,0c5h,0c4h,0b7h,0a4h,0c1h,0adh,0b3h,0c8h,0ddh,0bch,0deh,0aeh,0beh,0b2h,0b6h,0deh,020h	;90ff   MS$="ソンナトキ、チュウネンシ゛ョセイカ゛ コエヲカケテキタ。カノシ゛ョハキフヲ モトメテイルノタ゛。":
	defb 0bah,0b4h,0a6h,0b6h,0b9h,0c3h,0b7h,0c0h,0a1h,0b6h,0c9h,0bch,0deh,0aeh,0cah,0b7h,0cch,0a6h,020h,0d3h,0c4h,0d2h,0c3h,0b2h	;9117
	defb 0d9h,0c9h,0c0h,0deh,0a1h,022h,03ah	;912f
	defb 08dh,020h,00eh,0d0h,007h	;9136   GOSUB 2000
	defb 000h
l12040_fin:
;     Entonces se nos acerco una mujer de mediana edad. Esta pidiendo donativos.
l12050:	defw l12050_fin,12050		;913c   12050
	defb 084h,020h,035h,02ch,0d0h,0d9h,02ch,0cah,0c5h,0bdh,02ch,0b7h,0b8h,02ch,0b2h,0b8h,02ch,0b7h,0cch,0bdh,0d9h,02ch,053h,041h	;9140   DATA 5,ミル,ハナス,キク,イク,キフスル,SAVE
	defb 056h,045h	;9158
	defb 000h
l12050_fin:
;     Mirar
;     Hablar
;     Escuchar
;     Ir
;     Dar dinero
;     GRABAR
l12060:	defw l12060_fin,12060		;915b   12060
	defb 08ch,020h,00eh,012h,02fh,03ah	;915f   RESTORE 12050:
	defb 08dh,020h,00eh,064h,000h,03ah	;9165   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,08ah,02fh,02ch,00eh,0e4h,02fh,02ch,00eh,02ah,030h,02ch,00eh,016h,030h,02ch,00eh,03ah	;916b   ON L GOSUB 12170,12260,12330,12310,12090,5000
	defb 02fh,02ch,00eh,088h,013h	;9183
	defb 000h
l12060_fin:
l12070:	defw l12070_fin,12070		;9189   12070
	defb 089h,020h,00eh,01ch,02fh	;918d   GOTO 12060
	defb 000h
l12070_fin:

; Dar dinero: con 10 centavos o nada, se va; de 25 para arriba da el folleto
l12090:	defw l12090_fin,12090		;9193   12090
	defb 084h,020h,034h,02ch,031h,030h,05fh,0beh,0ddh,0c4h,05fh,02ch,032h,035h,05fh,0beh,0ddh,0c4h,05fh,02ch,035h,030h,05fh,0beh	;9197   DATA 4,10_セント_,25_セント_,50_セント_,1_ト゛ル_,コトワル
	defb 0ddh,0c4h,05fh,02ch,031h,05fh,0c4h,0deh,0d9h,05fh,02ch,0bah,0c4h,0dch,0d9h	;91af
	defb 000h
l12090_fin:
;     10 centavos
;     25 centavos
;     50 centavos
;     1 dolar
;     Negarse
l12100:	defw l12100_fin,12100		;91bf   12100
	defb 08ch,020h,00eh,03ah,02fh,03ah	;91c3   RESTORE 12090:
	defb 08dh,020h,00eh,064h,000h,03ah	;91c9   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,058h,02fh,02ch,00eh,062h,02fh,02ch,00eh,06ch,02fh,02ch,00eh,076h,02fh,02ch,00eh,07bh	;91cf   ON L GOTO 12120,12130,12140,12150,12155
	defb 02fh	;91e7
	defb 000h
l12100_fin:
l12120:	defw l12120_fin,12120		;91e9   12120
	defb 04dh,053h,024h,0efh,022h,0a2h,0b1h,0d8h,0b6h,0deh,0c4h,0b3h,0a1h,0a3h,0c4h,0b2h,0afh,0c3h,020h,0bch,0deh,0aeh,0beh,0b2h	;91ed   MS$="「アリカ゛トウ。」トイッテ シ゛ョセイハ サッテイッタ。":
	defb 0cah,020h,0bbh,0afh,0c3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;9205
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9210   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9216   GOSUB 4000:
	defb 08eh,020h,00eh,0c8h,032h	;921c   RETURN 13000
	defb 000h
l12120_fin:
;     La mujer dijo "Gracias" y se marcho.
l12130:	defw l12130_fin,12130		;9222   12130
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0aeh,0beh,0b2h,0cah,020h,031h,0cfh,0b2h,0c9h,020h,0b6h,0d0h,0b7h,0dah,0a6h,020h,0b8h	;9226   MS$="シ゛ョセイハ 1マイノ カミキレヲ クレタ。":
	defb 0dah,0c0h,0a1h,022h,03ah	;923e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9243   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9249   GOSUB 4000:
	defb 08eh,020h,00eh,0d4h,030h	;924f   RETURN 12500
	defb 000h
l12130_fin:
;     La mujer me dio un papel.
l12140:	defw l12140_fin,12140		;9255   12140
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0aeh,0beh,0b2h,0cah,0a4h,0ceh,0deh,0b8h,0c4h,020h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h	;9259   MS$="シ゛ョセイハ、ホ゛クト _シ゛ェニファー_ニ 1マイス゛ツ カミキレヲ クレタ。":
	defb 0b0h,05fh,0c6h,020h,031h,0cfh,0b2h,0bdh,0deh,0c2h,020h,0b6h,0d0h,0b7h,0dah,0a6h,020h,0b8h,0dah,0c0h,0a1h,022h,03ah	;9271
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9288   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;928e   GOSUB 4000:
	defb 08eh,020h,00eh,0d4h,030h	;9294   RETURN 12500
	defb 000h
l12140_fin:
;     La mujer nos dio un papel a cada uno, a Jennifer y a mi.
l12150:	defw l12150_fin,12150		;929a   12150
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0aeh,0beh,0b2h,0cah,020h,0c0h,0b2h,0cdh,0ddh,0b6h,0ddh,0bch,0ach,0bch,0c3h,0a4h,031h	;929e   MS$="シ゛ョセイハ タイヘンカンシャシテ、1タハ゛ノ _ハ゜ンフレット_ヲ クレタ。":
	defb 0c0h,0cah,0deh,0c9h,020h,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh,0c4h,05fh,0a6h,020h,0b8h,0dah,0c0h,0a1h,022h,03ah	;92b6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;92cc   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b5h,0c4h,0d3h,0c0h,0deh,0c1h,0c6h,0d3h,020h,0b8h,0cah,0deh,0afh,0c3h,0b8h,0c0h,0deh,0bbh	;92d2   MS$="「オトモタ゛チニモ クハ゛ッテクタ゛サイ。":
	defb 0b2h,0a1h,022h,03ah	;92ea
	defb 08dh,020h,00eh,0d0h,007h,03ah	;92ee   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;92f4   GOSUB 4000:
	defb 08eh,020h,00eh,0d4h,030h	;92fa   RETURN 12500
	defb 000h
l12150_fin:
;     La mujer, agradecidisima, me dio un fajo entero de folletos.
;     "Repartelos tambien entre tus amigos."
l12155:	defw l12155_fin,12155		;9300   12155
	defb 04dh,053h,024h,0efh,022h,0a2h,0b2h,0cfh,020h,0c1h,0aeh,0afh,0c4h,020h,0d3h,0c1h,0b1h,0dch,0beh,0b6h,0deh,020h,0c5h,0b2h	;9304   MS$="「イマ チョット モチアワセカ゛ ナインタ゛。」トイウト、 シ゛ョセイハ ト゛コカヘ イッテシマッタ。":
	defb 0ddh,0c0h,0deh,0a1h,0a3h,0c4h,0b2h,0b3h,0c4h,0a4h,020h,0bch,0deh,0aeh,0beh,0b2h,0cah,020h,0c4h,0deh,0bah,0b6h,0cdh,020h	;931c
	defb 0b2h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;9334
	defb 08dh,020h,00eh,0d0h,007h,03ah	;933e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9344   GOSUB 4000:
	defb 08eh,020h,00eh,0c8h,032h	;934a   RETURN 13000
	defb 000h
l12155_fin:
;     Le dije: "Es que ahora mismo no llevo suelto", y la mujer se fue por ahi.

; Mirar la torre, el cine o los alrededores; hablar con la mujer o con Jennifer
l12170:	defw l12170_fin,12170		;9350   12170
	defb 08ch,020h,00eh,08ah,02fh,03ah	;9354   RESTORE 12170:
	defb 084h,020h,032h,02ch,0c4h,0b9h,0b2h,0c4h,0b3h,02ch,0b4h,0b2h,0b6h,0deh,0b6h,0ddh,02ch,0cfh,0dch,0d8h	;935a   DATA 2,トケイトウ,エイカ゛カン,マワリ
	defb 000h
l12170_fin:
;     Torre del reloj
;     Cine
;     Alrededores
l12180:	defw l12180_fin,12180		;936f   12180
	defb 08dh,020h,00eh,064h,000h,03ah	;9373   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,09eh,02fh,02ch,00eh,0a8h,02fh,02ch,00eh,0b2h,02fh	;9379   ON L GOTO 12190,12200,12210
	defb 000h
l12180_fin:
l12190:	defw l12190_fin,12190		;938b   12190
	defb 04dh,053h,024h,0efh,022h,031h,030h,0f5h,020h,034h,0cch,0dfh,0ddh,0a6h,020h,0bbh,0bch,0c0h,0cfh,0cfh,0c0h,0deh,0a1h,022h	;938f   MS$="10ゆ 4フ゜ンヲ サシタママタ゛。":
	defb 03ah	;93a7
	defb 089h,020h,00eh,0d0h,007h	;93a8   GOTO 2000
	defb 000h
l12190_fin:
;     Sigue parado a las 10:04.
l12200:	defw l12200_fin,12200		;93ae   12200
	defb 04dh,053h,024h,0efh,022h,0beh,0b2h,0bch,0deh,0ddh,0b4h,0b2h,0b6h,0deh,0a6h,020h,0d4h,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;93b2   MS$="セイシ゛ンエイカ゛ヲ ヤッテイル。":
	defb 089h,020h,00eh,0d0h,007h	;93ca   GOTO 2000
	defb 000h
l12200_fin:
;     Ponen una pelicula para adultos.
l12210:	defw l12210_fin,12210		;93d0   12210
	defb 04dh,053h,024h,0efh,022h,05fh,0bah,0deh,0b0h,0d9h,0c3h,0deh,0a8h,0a5h,0b3h,0a8h,0d9h,0bfh,0ddh,05fh,0c9h,020h,0beh,0ddh	;93d4   MS$="_コ゛ールテ゛ィ・ウィルソン_ノ センキョ_カー_カ゛ ハシッテイル。":
	defb 0b7h,0aeh,05fh,0b6h,0b0h,05fh,0b6h,0deh,020h,0cah,0bch,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;93ec
	defb 089h,020h,00eh,0d0h,007h	;93fe   GOTO 2000
	defb 000h
l12210_fin:
;     Pasa el coche electoral de Goldie Wilson.
l12260:	defw l12260_fin,12260		;9404   12260
	defb 084h,020h,031h,02ch,0bch,0deh,0aeh,0beh,0b2h,02ch,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh	;9408   DATA 1,シ゛ョセイ,_シ゛ェニファー_
	defb 000h
l12260_fin:
;     Mujer
;     Jennifer
l12270:	defw l12270_fin,12270		;941c   12270
	defb 08ch,020h,00eh,0e4h,02fh,03ah	;9420   RESTORE 12260:
	defb 08dh,020h,00eh,064h,000h,03ah	;9426   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0f8h,02fh,02ch,00eh,002h,030h	;942c   ON L GOTO 12280,12290
	defb 000h
l12270_fin:
l12280:	defw l12280_fin,12280		;943a   12280
	defb 04dh,053h,024h,0efh,022h,0a2h,033h,030h,0f2h,0cfh,0b4h,0a4h,0c4h,0b9h,0b2h,0c4h,0b3h,0c6h,020h,0b6h,0d0h,0c5h,0d8h,0b6h	;943e   MS$="「30めマエ、トケイトウニ カミナリカ゛オチテ イライ、アノトケイトウハ トキヲキサ゛ンテ゛イマセン。」":
	defb 0deh,0b5h,0c1h,0c3h,020h,0b2h,0d7h,0b2h,0a4h,0b1h,0c9h,0c4h,0b9h,0b2h,0c4h,0b3h,0cah,020h,0c4h,0b7h,0a6h,0b7h,0bbh,0deh	;9456
	defb 0ddh,0c3h,0deh,0b2h,0cfh,0beh,0ddh,0a1h,0a3h,022h,03ah	;946e
	defb 089h,020h,00eh,0d0h,007h	;9479   GOTO 2000
	defb 000h
l12280_fin:
;     "Hace 30 anios cayo un rayo en la torre, y desde entonces ese reloj no ha vuelto a dar la hora."
l12290:	defw l12290_fin,12290		;947f   12290
	defb 04dh,053h,024h,0efh,022h,0a2h,0b7h,0cch,0a6h,020h,0bch,0c3h,0b1h,0b9h,0deh,0dah,0cah,0deh,0a5h,0a5h,0a5h,0a3h,022h,03ah	;9483   MS$="「キフヲ シテアケ゛レハ゛・・・」":
	defb 089h,020h,00eh,0d0h,007h	;949b   GOTO 2000
	defb 000h
l12290_fin:
;     "Podrias darle algo..."

; Un resto: la linea dice "-12360". Es lo que quedaria de teclear "12300-12360" sin la orden delante (DELETE, por ejemplo). Si se ejecutara daria error; no se llega
l12300:	defw l12300_fin,12300		;94a1   12300
	defb 0f2h,01ch,048h,030h	;94a5   -12360
	defb 000h
l12300_fin:

; Irse (la mujer lo sigue) y escuchar el coche electoral
l12310:	defw l12310_fin,12310		;94aa   12310
	defb 04dh,053h,024h,0efh,022h,0cah,0deh,0bch,0aeh,0a6h,020h,0b6h,0b4h,0d6h,0b3h,0c4h,0bch,0c0h,0b6h,0deh,020h,0bch,0deh,0aeh	;94ae   MS$="ハ゛ショヲ カエヨウトシタカ゛ シ゛ョセイハ、シツコク ツイテクル。":
	defb 0beh,0b2h,0cah,0a4h,0bch,0c2h,0bah,0b8h,020h,0c2h,0b2h,0c3h,0b8h,0d9h,0a1h,022h,03ah	;94c6
	defb 089h,020h,00eh,0d0h,007h	;94d7   GOTO 2000
	defb 000h
l12310_fin:
;     Intente cambiar de sitio, pero la mujer nos sigue, muy pesada.
l12330:	defw l12330_fin,12330		;94dd   12330
	defb 04dh,053h,024h,0efh,022h,0a2h,0bch,0c1h,0aeh,0b3h,0c6h,0cah,0a4h,05fh,0bah,0deh,0b0h,0d9h,0c3h,0deh,0a8h,0a5h,0b3h,0a8h	;94e1   MS$="「シチョウニハ、_コ゛ールテ゛ィ・ウィルソン_ヲ!」ト センキョ_カー_カ゛、サケンテ゛イル。":
	defb 0d9h,0bfh,0ddh,05fh,0a6h,021h,0a3h,0c4h,020h,0beh,0ddh,0b7h,0aeh,05fh,0b6h,0b0h,05fh,0b6h,0deh,0a4h,0bbh,0b9h,0ddh,0c3h	;94f9
	defb 0deh,0b2h,0d9h,0a1h,022h,03ah	;9511
	defb 089h,020h,00eh,0d0h,007h	;9517   GOTO 2000
	defb 000h
l12330_fin:
;     "¡Goldie Wilson, alcalde!", grita el coche electoral.

; El folleto de la torre, PA = 1, con el telefono de Jennifer
l12500:	defw l12500_fin,12500		;951d   12500
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh,0c4h,05fh,0a6h,020h,0bbh,0bch,0b1h,0b9h,0deh,0cfh,0bch	;9521   MS$="「_ハ゜ンフレット_ヲ サシアケ゛マショウ。 トケイトウノコトカ゛ クワシク カカレテイマス。」":
	defb 0aeh,0b3h,0a1h,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0c9h,0bah,0c4h,0b6h,0deh,020h,0b8h,0dch,0bch,0b8h,020h,0b6h,0b6h,0dah,0c3h	;9539
	defb 0b2h,0cfh,0bdh,0a1h,0a3h,022h,03ah	;9551
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9558   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;955e   GOSUB 4000
	defb 000h
l12500_fin:
;     "Aqui tienes un folleto. Cuenta con detalle lo de la torre del reloj."
l12510:	defw l12510_fin,12510		;9564   12510
	defb 04dh,053h,024h,0efh,022h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,0cah,0a4h,0bah,0ddh,0d4h,020h,0c3h,0deh,0ddh,0dch	;9568   MS$="_シ゛ェニファー_ハ、コンヤ テ゛ンワシテトイッテ _ハ゜ンフレット_ニ ハ゛ンコ゛ウヲカイテクレタ。`アイシテルワ`トイウ _メッセーシ゛_トトモニ。":
	defb 0bch,0c3h,0c4h,0b2h,0afh,0c3h,020h,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh,0c4h,05fh,0c6h,020h,0cah,0deh,0ddh,0bah,0deh,0b3h	;9580
	defb 0a6h,0b6h,0b2h,0c3h,0b8h,0dah,0c0h,0a1h,060h,0b1h,0b2h,0bch,0c3h,0d9h,0dch,060h,0c4h,0b2h,0b3h,020h,05fh,0d2h,0afh,0beh	;9598
	defb 0b0h,0bch,0deh,05fh,0c4h,0c4h,0d3h,0c6h,0a1h,022h,03ah	;95b0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;95bb   GOSUB 2000:
	defb 050h,041h,0efh,012h,03ah	;95c1   PA=1:
	defb 08dh,020h,00eh,0a0h,00fh	;95c6   GOSUB 4000
	defb 000h
l12510_fin:
;     Jennifer me pidio que la llamara esta noche y me apunto el numero en el folleto, con un mensaje: "Te quiero".

; ESCENA 4, en casa: Biff y el coche destrozado (PIC6). Solo se lee
l12990:	defw l12990_fin,12990		;95cc   12990
	defb 03ah,08fh,0e6h	;95d0   '
	defb 000h
l12990_fin:
l13000:	defw l13000_fin,13000		;95d4   13000
	defb 053h,043h,0efh,015h,03ah	;95d8   SC=4:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;95dd   GOSUB 3000:
	defb 050h,04eh,0efh,017h,03ah	;95e3   PN=6:
	defb 08dh,020h,00eh,0e8h,003h	;95e8   GOSUB 1000
	defb 000h
l13000_fin:
l13010:	defw l13010_fin,13010		;95ee   13010
	defb 04dh,053h,024h,0efh,022h,0b2h,0b4h,0c6h,020h,0b6h,0b4h,0afh,0c3h,0d0h,0d9h,0c4h,0a4h,020h,0c1h,0c1h,0c9h,020h,0b8h,0d9h	;95f2   MS$="イエニ カエッテミルト、 チチノ クルマハ ヘ゜シャンコニ ナッテ_レッカー_シャニヒカレテキテイタ。 アスノヨルハ、_シ゛ェニファー_ト _ト゛ライフ゛_ノヤクソクタ゛ッタノニ。":
	defb 0cfh,0cah,020h,0cdh,0dfh,0bch,0ach,0ddh,0bah,0c6h,020h,0c5h,0afh,0c3h,05fh,0dah,0afh,0b6h,0b0h,05fh,0bch,0ach,0c6h,0cbh	;960a
	defb 0b6h,0dah,0c3h,0b7h,0c3h,0b2h,0c0h,0a1h,020h,0b1h,0bdh,0c9h,0d6h,0d9h,0cah,0a4h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h	;9622
	defb 05fh,0c4h,020h,05fh,0c4h,0deh,0d7h,0b2h,0cch,0deh,05fh,0c9h,0d4h,0b8h,0bfh,0b8h,0c0h,0deh,0afh,0c0h,0c9h,0c6h,0a1h,022h	;963a
	defb 03ah	;9652
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9653   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9659   GOSUB 4000
	defb 000h
l13010_fin:
;     Cuando llegue a casa, la grua acababa de traer el coche de mi padre hecho un acordeon. Y yo que habia quedado con Jennifer para salir en coche maniana por la noche.
l13020:	defw l13020_fin,13020		;965f   13020
	defb 04dh,053h,024h,0efh,022h,0b2h,0b4h,0c9h,020h,0c5h,0b6h,0c3h,0deh,0cah,020h,0c1h,0c1h,0c9h,0bch,0deh,0aeh,0b3h,0bch,0c9h	;9663   MS$="イエノ ナカテ゛ハ チチノシ゛ョウシノ_ヒ゛フ_カ゛ モンクヲイッテイル。":
	defb 05fh,0cbh,0deh,0cch,05fh,0b6h,0deh,020h,0d3h,0ddh,0b8h,0a6h,0b2h,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;967b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;968f   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b9h,0afh,0b6h,0ddh,0bch,0ach,0c4h,0d3h,020h,0b5h,0bch,0b4h,0c5h,0b2h,0c3h,0deh,0a4h,0b5h	;9695   MS$="「ケッカンシャトモ オシエナイテ゛、オレニ クルマヲ カシタナ!」":
	defb 0dah,0c6h,020h,0b8h,0d9h,0cfh,0a6h,020h,0b6h,0bch,0c0h,0c5h,021h,0a3h,022h,03ah	;96ad
	defb 08dh,020h,00eh,0d0h,007h,03ah	;96bd   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;96c3   GOSUB 4000
	defb 000h
l13020_fin:
;     Dentro de casa, Biff, el jefe de mi padre, esta protestando.
;     "¡Me has prestado un coche defectuoso y no me has dicho nada!"
l13030:	defw l13030_fin,13030		;96c9   13030
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cbh,0deh,0cch,05fh,0a4h,0b2h,0cfh,0cfh,0c3h,0deh,0c4h,0deh,0bah,0d3h,020h,0dch,0d9h	;96cd   MS$="「_ヒ゛フ_、イママテ゛ト゛コモ ワルイトコナンテ ナカッタンタ゛・・・」 チチハ、ヨワヨワシク イイカエスノカ゛ セイイッハ゜イタ゛。":
	defb 0b2h,0c4h,0bah,0c5h,0ddh,0c3h,020h,0c5h,0b6h,0afh,0c0h,0ddh,0c0h,0deh,0a5h,0a5h,0a5h,0a3h,020h,0c1h,0c1h,0cah,0a4h,0d6h	;96e5
	defb 0dch,0d6h,0dch,0bch,0b8h,020h,0b2h,0b2h,0b6h,0b4h,0bdh,0c9h,0b6h,0deh,020h,0beh,0b2h,0b2h,0afh,0cah,0dfh,0b2h,0c0h,0deh	;96fd
	defb 0a1h,022h,03ah	;9715
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9718   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;971e   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,020h,0b9h,0afh,0b7h,0aeh,0b8h,020h,0c1h,0c1h,0cah,0a4h,020h,05fh,0cbh,0deh,0cch,05fh,0c9h,020h	;9724   MS$=" ケッキョク チチハ、 _ヒ゛フ_ノ オコシタ シ゛コノ セキニンヲ トラサレタヨウタ゛。 チチハ、 _ハイスクール_シ゛タ゛イカラ _ヒ゛フ_ニ アタマカ゛アカ゛ラナイ ラシイ。":
	defb 0b5h,0bah,0bch,0c0h,020h,0bch,0deh,0bah,0c9h,020h,0beh,0b7h,0c6h,0ddh,0a6h,020h,0c4h,0d7h,0bbh,0dah,0c0h,0d6h,0b3h,0c0h	;973c
	defb 0deh,0a1h,020h,0c1h,0c1h,0cah,0a4h,020h,05fh,0cah,0b2h,0bdh,0b8h,0b0h,0d9h,05fh,0bch,0deh,0c0h,0deh,0b2h,0b6h,0d7h,020h	;9754
	defb 05fh,0cbh,0deh,0cch,05fh,0c6h,020h,0b1h,0c0h,0cfh,0b6h,0deh,0b1h,0b6h,0deh,0d7h,0c5h,0b2h,020h,0d7h,0bch,0b2h,0a1h,022h	;976c
	defb 03ah	;9784
	defb 08dh,020h,00eh,0d0h,007h	;9785   GOSUB 2000
	defb 000h
l13030_fin:
;     "Biff, hasta ahora ese coche no tenia nada malo..." Contestarle asi, con un hilo de voz, es todo lo que mi padre se atreve a hacer.
;     Por lo visto, al final han cargado a mi padre con la culpa del accidente de Biff. Parece que desde el instituto no es capaz de plantarle cara.
l13040:	defw l13040_fin,13040		;978b   13040
	defb 08dh,020h,00eh,0a0h,00fh	;978f   GOSUB 4000
	defb 000h
l13040_fin:

; ESCENA 5, la cena (PIC7): los padres cuentan como se conocieron. Es la pista de lo que hay que repetir en 1955
l13090:	defw l13090_fin,13090		;9795   13090
	defb 03ah,08fh,0e6h	;9799   '
	defb 000h
l13090_fin:
l13100:	defw l13100_fin,13100		;979d   13100
	defb 053h,043h,0efh,016h,03ah	;97a1   SC=5:
	defb 050h,04eh,0efh,018h,03ah	;97a6   PN=7:
	defb 08dh,020h,00eh,0e8h,003h	;97ab   GOSUB 1000
	defb 000h
l13100_fin:
l13110:	defw l13110_fin,13110		;97b1   13110
	defb 04dh,053h,024h,0efh,022h,0d5h,0b3h,0bch,0aeh,0b8h,0c9h,0bch,0deh,0b6h,0ddh,0c6h,0c5h,0d8h,0a4h,0b2h,0afh,0b6h,0beh,0deh	;97b5   MS$="ユウショクノシ゛カンニナリ、イッカセ゛ンインカ゛ ソロッタ。 ホ゛クノカソ゛クハ5ニン タヨリナイチチト サイキン フトリキ゛ミノハハ、ソレニ アニト アネカ゛イル。":
	defb 0ddh,0b2h,0ddh,0b6h,0deh,020h,0bfh,0dbh,0afh,0c0h,0a1h,020h,0ceh,0deh,0b8h,0c9h,0b6h,0bfh,0deh,0b8h,0cah,035h,0c6h,0ddh	;97cd
	defb 020h,0c0h,0d6h,0d8h,0c5h,0b2h,0c1h,0c1h,0c4h,020h,0bbh,0b2h,0b7h,0ddh,020h,0cch,0c4h,0d8h,0b7h,0deh,0d0h,0c9h,0cah,0cah	;97e5
	defb 0a4h,0bfh,0dah,0c6h,020h,0b1h,0c6h,0c4h,020h,0b1h,0c8h,0b6h,0deh,0b2h,0d9h,0a1h,022h,03ah	;97fd
	defb 08dh,020h,00eh,0d0h,007h,03ah	;980f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9815   GOSUB 4000
	defb 000h
l13110_fin:
;     A la hora de cenar nos juntamos toda la familia. Somos cinco: mi padre, que no inspira mucha confianza; mi madre, que ha engordado ultimamente; mi hermano y mi hermana.
l13120:	defw l13120_fin,13120		;981b   13120
	defb 04dh,053h,024h,0efh,022h,0b1h,0c8h,0b6h,0deh,0ceh,0deh,0b8h,0c6h,0a4h,0a2h,0bbh,0afh,0b7h,020h,05fh,0bch,0deh,0aah,0c6h	;981f   MS$="アネカ゛ホ゛クニ、「サッキ _シ゛ェニファー_ッテ イウコカラ テ゛ンワカ゛アッタワヨ。」トオシエテクレタ。":
	defb 0cch,0a7h,0b0h,05fh,0afh,0c3h,020h,0b2h,0b3h,0bah,0b6h,0d7h,020h,0c3h,0deh,0ddh,0dch,0b6h,0deh,0b1h,0afh,0c0h,0dch,0d6h	;9837
	defb 0a1h,0a3h,0c4h,0b5h,0bch,0b4h,0c3h,0b8h,0dah,0c0h,0a1h,022h,03ah	;984f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;985c   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9862   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bdh,0d9h,0c4h,020h,0cah,0cah,0b6h,0deh,0a4h,0a2h,0b5h,0c4h,0bah,0c9h,0bah,0c6h,020h,0cdh,0b2h	;9868   MS$="スルト ハハカ゛、「オトコノコニ ヘイキテ゛ テ゛ンワシテクルコハ、 スキシ゛ャナイワネ。 ワタシノ ワカイコロハ、ソンナコト シナカッタワヨ。」トホ゛クニイッタ。":
	defb 0b7h,0c3h,0deh,020h,0c3h,0deh,0ddh,0dch,0bch,0c3h,0b8h,0d9h,0bah,0cah,0a4h,020h,0bdh,0b7h,0bch,0deh,0ach,0c5h,0b2h,0dch	;9880
	defb 0c8h,0a1h,020h,0dch,0c0h,0bch,0c9h,020h,0dch,0b6h,0b2h,0bah,0dbh,0cah,0a4h,0bfh,0ddh,0c5h,0bah,0c4h,020h,0bch,0c5h,0b6h	;9898
	defb 0afh,0c0h,0dch,0d6h,0a1h,0a3h,0c4h,0ceh,0deh,0b8h,0c6h,0b2h,0afh,0c0h,0a1h,022h,03ah	;98b0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;98c1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;98c7   GOSUB 4000
	defb 000h
l13120_fin:
;     Mi hermana me dijo: "Antes te ha llamado una tal Jennifer".
;     Entonces mi madre me solto: "No me gustan las chicas que llaman a los chicos como si nada. Cuando yo era joven no hacia esas cosas".
l13130:	defw l13130_fin,13130		;98cd   13130
	defb 04dh,053h,024h,0efh,022h,0bfh,0dah,0a6h,0b7h,0b2h,0c0h,020h,0b1h,0c8h,0cah,0a4h,020h,0cah,0cah,0c6h,020h,0b7h,0b2h,0c0h	;98d1   MS$="ソレヲキイタ アネハ、 ハハニ キイタ。「ト゛ウヤッテ オトコノヒトト シリアウノ?」":
	defb 0a1h,0a2h,0c4h,0deh,0b3h,0d4h,0afh,0c3h,020h,0b5h,0c4h,0bah,0c9h,0cbh,0c4h,0c4h,020h,0bch,0d8h,0b1h,0b3h,0c9h,03fh,0a3h	;98e9
	defb 022h,03ah	;9901
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9903   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0cah,0cah,020h,0cah,0a4h,020h,0ceh,0ceh,0b4h,0d0h,0c5h,0b6h,0deh,0d7h,020h,0bah,0c0h,0b4h,0c0h	;9909   MS$="ハハ ハ、 ホホエミナカ゛ラ コタエタ。":
	defb 0a1h,022h,03ah	;9921
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9924   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;992a   GOSUB 4000
	defb 000h
l13130_fin:
;     Al oirla, mi hermana le pregunto: "¿Y como se conoce a los chicos?"
;     Mi madre contesto sonriendo.
l13140:	defw l13140_fin,13140		;9930   13140
	defb 04dh,053h,024h,0efh,022h,0a2h,0b8h,0deh,0b3h,0beh,0deh,0ddh,0d6h,0a4h,0b5h,0bch,0deh,0b2h,0bbh,0ddh,0b6h,0deh,020h,0b8h	;9934   MS$="「ク゛ウセ゛ンヨ、オシ゛イサンカ゛ ク゛ウセ゛ン、オトウサンヲ クルマテ゛ハネタノヲ ワタシカ゛カンコ゛シタノヨ。 ソシテ ツキ゛ノ シュウマツニカ゛ッコウテ゛ `シンカイノ_タ゛ンスハ゜ーティー_`カ゛アッテ、ハシ゛メテ _テ゛ート_シタノヨ":
	defb 0deh,0b3h,0beh,0deh,0ddh,0a4h,0b5h,0c4h,0b3h,0bbh,0ddh,0a6h,020h,0b8h,0d9h,0cfh,0c3h,0deh,0cah,0c8h,0c0h,0c9h,0a6h,020h	;994c
	defb 0dch,0c0h,0bch,0b6h,0deh,0b6h,0ddh,0bah,0deh,0bch,0c0h,0c9h,0d6h,0a1h,020h,0bfh,0bch,0c3h,020h,0c2h,0b7h,0deh,0c9h,020h	;9964
	defb 0bch,0adh,0b3h,0cfh,0c2h,0c6h,0b6h,0deh,0afh,0bah,0b3h,0c3h,0deh,020h,060h,0bch,0ddh,0b6h,0b2h,0c9h,05fh,0c0h,0deh,0ddh	;997c
	defb 0bdh,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,05fh,060h,0b6h,0deh,0b1h,0afh,0c3h,0a4h,0cah,0bch,0deh,0d2h,0c3h,020h,05fh,0c3h,0deh	;9994
	defb 0b0h,0c4h,05fh,0bch,0c0h,0c9h,0d6h,022h,03ah	;99ac
	defb 08dh,020h,00eh,0d0h,007h,03ah	;99b5   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;99bb   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c0h,0deh,0ddh,0bdh,0cch,0dbh,0b1h,05fh,0c3h,0deh,020h,0b5h,0c4h,0b3h,0bbh,0ddh,0b6h,0deh	;99c1   MS$="_タ゛ンスフロア_テ゛ オトウサンカ゛ _キス_シテクレテ・・・、 ソウイエハ゛ カミナリノ スコ゛イ ヨルタ゛ッタワネ。」":
	defb 020h,05fh,0b7h,0bdh,05fh,0bch,0c3h,0b8h,0dah,0c3h,0a5h,0a5h,0a5h,0a4h,020h,0bfh,0b3h,0b2h,0b4h,0cah,0deh,020h,0b6h,0d0h	;99d9
	defb 0c5h,0d8h,0c9h,020h,0bdh,0bah,0deh,0b2h,020h,0d6h,0d9h,0c0h,0deh,0afh,0c0h,0dch,0c8h,0a1h,0a3h,022h,03ah	;99f1
	defb 08dh,020h,00eh,0d0h,007h	;9a06   GOSUB 2000
	defb 000h
l13140_fin:
;     "Por casualidad. El abuelo atropello a tu padre por casualidad y yo lo cuide. El fin de semana siguiente hubo en el instituto el baile "El fondo del mar", y esa fue nuestra primera cita.
;     En la pista de baile tu padre me beso... Por cierto, aquella noche hubo una tormenta tremenda."
l13160:	defw l13160_fin,13160		;9a0c   13160
	defb 08ch,020h,00eh,03ch,000h,03ah	;9a10   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;9a16   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,09ah,033h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,02ah	;9a1c   ON L GOSUB 13210,6000,6000,6000,13610,6000,6000,6000,14010,14110,14210,5000
	defb 035h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0bah,036h,02ch,00eh,01eh,037h,02ch,00eh,082h	;9a34
	defb 037h,02ch,00eh,088h,013h	;9a4c
	defb 000h
l13160_fin:
l13170:	defw l13170_fin,13170		;9a52   13170
	defb 089h,020h,00eh,068h,033h	;9a56   GOTO 13160
	defb 000h
l13170_fin:

; Mirar la television, la madre o el reloj; escuchar
l13210:	defw l13210_fin,13210		;9a5c   13210
	defb 08ch,020h,00eh,09ah,033h,03ah	;9a60   RESTORE 13210:
	defb 084h,020h,032h,02ch,05fh,0c3h,0dah,0cbh,0deh,05fh,02ch,0cah,0cah,02ch,0c4h,0b9h,0b2h	;9a66   DATA 2,_テレヒ゛_,ハハ,トケイ
	defb 000h
l13210_fin:
;     Television
;     Madre
;     Reloj
l13220:	defw l13220_fin,13220		;9a78   13220
	defb 08dh,020h,00eh,064h,000h,03ah	;9a7c   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0aeh,033h,02ch,00eh,0b8h,033h,02ch,00eh,0c2h,033h	;9a82   ON L GOTO 13230,13240,13250
	defb 000h
l13220_fin:
l13230:	defw l13230_fin,13230		;9a94   13230
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0dah,0cbh,0deh,05fh,0c3h,0deh,0cah,0a4h,020h,0bch,0dbh,0b8h,0dbh,0c9h,05fh,0bah,0d2h	;9a98   MS$="_テレヒ゛_テ゛ハ、 シロクロノ_コメテ゛ィ_「_ハネムーンナース゛_」ヲサイホウソウ シテイル。ミアキタハ゛ンク゛ミタ゛カ゛ チチハ、オオワライシテイル。":
	defb 0c3h,0deh,0a8h,05fh,0a2h,05fh,0cah,0c8h,0d1h,0b0h,0ddh,0c5h,0b0h,0bdh,0deh,05fh,0a3h,0a6h,0bbh,0b2h,0ceh,0b3h,0bfh,0b3h	;9ab0
	defb 020h,0bch,0c3h,0b2h,0d9h,0a1h,0d0h,0b1h,0b7h,0c0h,0cah,0deh,0ddh,0b8h,0deh,0d0h,0c0h,0deh,0b6h,0deh,020h,0c1h,0c1h,0cah	;9ac8
	defb 0a4h,0b5h,0b5h,0dch,0d7h,0b2h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9ae0
	defb 089h,020h,00eh,0d0h,007h	;9aed   GOTO 2000
	defb 000h
l13230_fin:
;     En la tele estan reponiendo "The Honeymooners", una comedia en blanco y negro. La tenemos vistisima, pero mi padre se parte de risa.
l13240:	defw l13240_fin,13240		;9af3   13240
	defb 04dh,053h,024h,0efh,022h,0cfh,0c0h,020h,0b5h,0bbh,0b9h,0a6h,020h,0c9h,0d0h,0c0h,0deh,0bch,0c0h,0a1h,022h,03ah	;9af7   MS$="マタ オサケヲ ノミタ゛シタ。":
	defb 089h,020h,00eh,0d0h,007h	;9b0d   GOTO 2000
	defb 000h
l13240_fin:
;     Ya esta bebiendo otra vez.
l13250:	defw l13250_fin,13250		;9b13   13250
	defb 04dh,053h,024h,0efh,022h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,0c9h,020h,0b2h,0b4h,0c6h,020h,0c3h,0deh,0ddh,0dch	;9b17   MS$="_シ゛ェニファー_ノ イエニ テ゛ンワスルニハ スコシ オソイカモ シレナイ。":
	defb 0bdh,0d9h,0c6h,0cah,020h,0bdh,0bah,0bch,020h,0b5h,0bfh,0b2h,0b6h,0d3h,020h,0bch,0dah,0c5h,0b2h,0a1h,022h,03ah	;9b2f
	defb 089h,020h,00eh,0d0h,007h	;9b45   GOTO 2000
	defb 000h
l13250_fin:
;     Quiza sea un poco tarde para llamar a casa de Jennifer.
l13610:	defw l13610_fin,13610		;9b4b   13610
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0dah,0cbh,0deh,05fh,0c9h,020h,0b5h,0c4h,0c6h,020h,0ceh,0deh,0b8h,0cah,020h,0b3h,0ddh	;9b4f   MS$="_テレヒ゛_ノ オトニ ホ゛クハ ウンサ゛リシテキタ。":
	defb 0bbh,0deh,0d8h,0bch,0c3h,0b7h,0c0h,0a1h,022h,03ah	;9b67
	defb 089h,020h,00eh,0d0h,007h	;9b71   GOTO 2000
	defb 000h
l13610_fin:
;     El ruido de la tele ya me tiene harto.

; Irse a su habitacion, o llamar antes a Jennifer o a Doc
l14010:	defw l14010_fin,14010		;9b77   14010
	defb 04dh,053h,024h,0efh,022h,0bch,0b6h,0c0h,0c5h,0b8h,020h,0bch,0deh,0cch,0deh,0ddh,0c9h,020h,0cdh,0d4h,0cdh,020h,0b2h,0afh	;9b7b   MS$="シカタナク シ゛フ゛ンノ ヘヤヘ イッタ。":
	defb 0c0h,0a1h,022h,03ah	;9b93
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9b97   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9b9d   GOSUB 4000:
	defb 08eh,020h,00eh,098h,03ah	;9ba3   RETURN 15000
	defb 000h
l14010_fin:
;     No quedaba otra: me fui a mi habitacion.
l14110:	defw l14110_fin,14110		;9ba9   14110
	defb 08ch,020h,00eh,01eh,037h,03ah	;9bad   RESTORE 14110:
	defb 084h,020h,030h,02ch,0c3h,0deh,0ddh,0dch	;9bb3   DATA 0,テ゛ンワ
	defb 000h
l14110_fin:
;     Telefono
l14120:	defw l14120_fin,14120		;9bbc   14120
	defb 08dh,020h,00eh,064h,000h	;9bc0   GOSUB 100
	defb 000h
l14120_fin:
l14130:	defw l14130_fin,14130		;9bc6   14130
	defb 08ch,020h,00eh,032h,037h,03ah	;9bca   RESTORE 14130:
	defb 084h,020h,031h,02ch,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,02ch,05fh,0c4h,0deh,0b8h,05fh	;9bd0   DATA 1,_シ゛ェニファー_,_ト゛ク_
	defb 000h
l14130_fin:
;     Jennifer
;     Doc
l14140:	defw l14140_fin,14140		;9be4   14140
	defb 08dh,020h,00eh,064h,000h,03ah	;9be8   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,046h,037h,02ch,00eh,050h,037h	;9bee   ON L GOTO 14150,14160
	defb 000h
l14140_fin:
l14150:	defw l14150_fin,14150		;9bfc   14150
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,0c6h,020h,0b1h,0bdh,0c9h	;9c00   MS$="ホ゛クハ _シ゛ェニファー_ニ アスノ_ト゛ライフ゛_カ゛ _ハ゜ー_ニナッテシマッタトイッタ。_シ゛ェニファー_ハ スコ゛クサ゛ンネンカ゛ッテイタ。":
	defb 05fh,0c4h,0deh,0d7h,0b2h,0cch,0deh,05fh,0b6h,0deh,020h,05fh,0cah,0dfh,0b0h,05fh,0c6h,0c5h,0afh,0c3h,0bch,0cfh,0afh,0c0h	;9c18
	defb 0c4h,0b2h,0afh,0c0h,0a1h,05fh,0bch,0deh,0aah,0c6h,0cch,0a7h,0b0h,05fh,0cah,020h,0bdh,0bah,0deh,0b8h,0bbh,0deh,0ddh,0c8h	;9c30
	defb 0ddh,0b6h,0deh,0afh,0c3h,0b2h,0c0h,0a1h,022h,03ah	;9c48
	defb 089h,020h,00eh,0d0h,007h	;9c52   GOTO 2000
	defb 000h
l14150_fin:
;     Le dije a Jennifer que lo de salir maniana en coche se habia ido al traste. Se llevo un buen disgusto.
l14160:	defw l14160_fin,14160		;9c58   14160
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0c3h,0deh,0ddh,0dch,0bch,0c0h,0b6h,0deh,020h,0c0h,0deh,0dah	;9c5c   MS$="_ト゛ク_ニ テ゛ンワシタカ゛ タ゛レモテ゛ナイ。 ト゛コヘイッテルンタ゛ロウ?":
	defb 0d3h,0c3h,0deh,0c5h,0b2h,0a1h,020h,0c4h,0deh,0bah,0cdh,0b2h,0afh,0c3h,0d9h,0ddh,0c0h,0deh,0dbh,0b3h,03fh,022h,03ah	;9c74
	defb 089h,020h,00eh,0d0h,007h	;9c8b   GOTO 2000
	defb 000h
l14160_fin:
;     Llame a Doc, pero no contesta nadie. ¿Donde andara?
l14210:	defw l14210_fin,14210		;9c91   14210
	defb 089h,020h,00eh,0bah,036h	;9c95   GOTO 14010
	defb 000h
l14210_fin:

; ESCENA 6, de noche (PIC8). NA = 1: el telefono suena
l14900:	defw l14900_fin,14900		;9c9b   14900
	defb 03ah,08fh,0e6h,036h	;9c9f   '6
	defb 000h
l14900_fin:
l15000:	defw l15000_fin,15000		;9ca4   15000
	defb 053h,043h,0efh,017h,03ah	;9ca8   SC=6:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9cad   GOSUB 3000:
	defb 050h,04eh,0efh,019h,03ah	;9cb3   PN=8:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9cb8   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b7h,0aeh,0b3h,0c9h,020h,0bah,0c4h,0a6h,020h,0b6h,0ddh,0b6h,0deh,0b4h,0c3h,0b2h,0d9h,0b3h,0c1h	;9cbe   MS$="キョウノ コトヲ カンカ゛エテイルウチニ、 イツノマニカ ネムリコンテ゛イタ。 マヨナカ、 テ゛ンワノオトテ゛ メカ゛サメタ。":
	defb 0c6h,0a4h,020h,0b2h,0c2h,0c9h,0cfh,0c6h,0b6h,020h,0c8h,0d1h,0d8h,0bah,0ddh,0c3h,0deh,0b2h,0c0h,0a1h,020h,0cfh,0d6h,0c5h	;9cd6
	defb 0b6h,0a4h,020h,0c3h,0deh,0ddh,0dch,0c9h,0b5h,0c4h,0c3h,0deh,020h,0d2h,0b6h,0deh,0bbh,0d2h,0c0h,0a1h,022h,03ah	;9cee
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9d04   GOSUB 2000:
	defb 04eh,041h,0efh,012h	;9d0a   NA=1
	defb 000h
l15000_fin:
;     Pensando en todo lo de hoy, me quede dormido sin darme cuenta. En plena noche me desperto el telefono.
l15010:	defw l15010_fin,15010		;9d0f   15010
	defb 08ch,020h,00eh,03ch,000h,03ah	;9d13   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;9d19   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,006h,03bh,02ch,00eh,070h,017h,02ch,00eh,0ceh,03bh,02ch,00eh,070h,017h,02ch,00eh,096h	;9d1f   ON L GOSUB 15110,6000,15310,6000,15510,6000,6000,15810,15910,16010,16110,5000
	defb 03ch,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0c2h,03dh,02ch,00eh,026h,03eh,02ch,00eh,08ah,03eh,02ch,00eh,0eeh	;9d37
	defb 03eh,02ch,00eh,088h,013h	;9d4f
	defb 000h
l15010_fin:
l15020:	defw l15020_fin,15020		;9d55   15020
	defb 089h,020h,00eh,0a2h,03ah	;9d59   GOTO 15010
	defb 000h
l15020_fin:

; Mirar el reloj, hablar, escuchar y coger el telefono
l15110:	defw l15110_fin,15110		;9d5f   15110
	defb 04dh,053h,024h,0efh,022h,0cfh,0b8h,0d7h,0d3h,0c4h,0c9h,020h,05fh,0c3h,0deh,0bch,0deh,0c0h,0d9h,05fh,0c4h,0deh,0b9h,0b2h	;9d63   MS$="マクラモトノ _テ゛シ゛タル_ト゛ケイハ、 0ゆ28フ゜ンヲ サシテイタ。":
	defb 0cah,0a4h,020h,030h,0f5h,032h,038h,0cch,0dfh,0ddh,0a6h,020h,0bbh,0bch,0c3h,0b2h,0c0h,0a1h,022h,03ah	;9d7b
	defb 089h,020h,00eh,0d0h,007h	;9d8f   GOTO 2000
	defb 000h
l15110_fin:
;     El reloj digital de la mesilla marcaba las 0:28.
l15310:	defw l15310_fin,15310		;9d95   15310
	defb 089h,020h,00eh,09eh,03eh	;9d99   GOTO 16030
	defb 000h
l15310_fin:
l15510:	defw l15510_fin,15510		;9d9f   15510
	defb 095h,020h,04eh,041h,020h,089h,020h,00eh,0a0h,03ch,02ch,00eh,0aah,03ch	;9da3   ON NA GOTO 15520,15530
	defb 000h
l15510_fin:
l15520:	defw l15520_fin,15520		;9db2   15520
	defb 04dh,053h,024h,0efh,022h,0d4h,0b6h,0cfh,0bch,0b8h,020h,0c3h,0deh,0ddh,0dch,0b6h,0deh,020h,0c5h,0afh,0c3h,0b2h,0d9h,0a1h	;9db6   MS$="ヤカマシク テ゛ンワカ゛ ナッテイル。":
	defb 022h,03ah	;9dce
	defb 089h,020h,00eh,0d0h,007h	;9dd0   GOTO 2000
	defb 000h
l15520_fin:
;     El telefono suena armando un buen escandalo.
l15530:	defw l15530_fin,15530		;9dd6   15530
	defb 04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0cah,020h,0c5h,0d8h,0d4h,0d0h,0a4h,020h,0b2h,0cfh,0cah,020h,05fh,0d7h,0bch	;9dda   MS$="テ゛ンワハ ナリヤミ、 イマハ _ラシ゛オ_カラナカ゛レテクル オンカ゛クシカ キコエナイ。":
	defb 0deh,0b5h,05fh,0b6h,0d7h,0c5h,0b6h,0deh,0dah,0c3h,0b8h,0d9h,020h,0b5h,0ddh,0b6h,0deh,0b8h,0bch,0b6h,020h,0b7h,0bah,0b4h	;9df2
	defb 0c5h,0b2h,0a1h,022h,03ah	;9e0a
	defb 089h,020h,00eh,0d0h,007h	;9e0f   GOTO 2000
	defb 000h
l15530_fin:
;     El telefono ha dejado de sonar. Ahora solo se oye la musica de la radio.
l15810:	defw l15810_fin,15810		;9e15   15810
	defb 089h,020h,00eh,08ah,03eh	;9e19   GOTO 16010
	defb 000h
l15810_fin:

; Hacer el equipaje: cinco cosas de doce. Las elegidas se borran de la lista; sin el folleto (PA = 0), su sitio esta en blanco y no se puede elegir
l15910:	defw l15910_fin,15910		;9e1f   15910
	defb 084h,020h,05fh,0b6h,0beh,0afh,0c4h,0cch,0dfh,0dah,0b0h,0d4h,05fh,02ch,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh,0c4h,05fh,02ch	;9e23   DATA _カセットフ゜レーヤ_,_ハ゜ンフレット_,_マッチ_,トケイ,_サインヘ゜ン_,サイフ,_スケートホ゛ート゛_,_メモ_チョウ,_サンク゛ラス_,クシ,メンキョショウ,_ト゛ライヤー_
	defb 05fh,0cfh,0afh,0c1h,05fh,02ch,0c4h,0b9h,0b2h,02ch,05fh,0bbh,0b2h,0ddh,0cdh,0dfh,0ddh,05fh,02ch,0bbh,0b2h,0cch,02ch,05fh	;9e3b
	defb 0bdh,0b9h,0b0h,0c4h,0ceh,0deh,0b0h,0c4h,0deh,05fh,02ch,05fh,0d2h,0d3h,05fh,0c1h,0aeh,0b3h,02ch,05fh,0bbh,0ddh,0b8h,0deh	;9e53
	defb 0d7h,0bdh,05fh,02ch,0b8h,0bch,02ch,0d2h,0ddh,0b7h,0aeh,0bch,0aeh,0b3h,02ch,05fh,0c4h,0deh,0d7h,0b2h,0d4h,0b0h,05fh	;9e6b
	defb 000h
l15910_fin:
;     Walkman
;     Folleto
;     Cerillas
;     Reloj
;     Rotulador
;     Cartera
;     Monopatin
;     Libreta
;     Gafas de sol
;     Peine
;     Carnet de conducir
;     Secador de pelo
l15915:	defw l15915_fin,15915		;9e83   15915
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9e87   GOSUB 3000:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;9e8d   PRESET(0,160):
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0b1h,0b2h,0c6h,020h,0b2h,0b8h,0c0h	;9e95   MS$="ホ゛クハ _ト゛ク_ニ アイニ イクタメノ シタクヲ ハシ゛メタ。":
	defb 0d2h,0c9h,020h,0bch,0c0h,0b8h,0a6h,020h,0cah,0bch,0deh,0d2h,0c0h,0a1h,022h,03ah	;9ead
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9ebd   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0c2h,0b7h,0deh,0c9h,020h,0c5h,0b6h,0b6h,0d7h,020h,0cbh,0c2h,0d6h,0b3h,0c5h,0d3h,0c9h,0a6h,020h	;9ec3   MS$="ツキ゛ノ ナカカラ ヒツヨウナモノヲ エランテ゛クタ゛サイ。":
	defb 0b4h,0d7h,0ddh,0c3h,0deh,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;9edb
	defb 08dh,020h,00eh,0d0h,007h	;9ee8   GOSUB 2000
	defb 000h
l15915_fin:
;     Empece a prepararme para ir a ver a Doc.
;     Elige de esta lista lo que necesites.
l15920:	defw l15920_fin,15920		;9eee   15920
	defb 08ch,020h,00eh,026h,03eh,03ah	;9ef2   RESTORE 15910:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;9ef8   FOR I=0 TO 11:
	defb 087h,020h,041h,024h,028h,049h,029h,03ah	;9f03   READ A$(I):
	defb 083h,03ah	;9f0b   NEXT:
	defb 043h,04ch,0efh,012h	;9f0d   CL=1
	defb 000h
l15920_fin:
l15930:	defw l15930_fin,15930		;9f12   15930
	defb 082h,020h,049h,049h,0efh,015h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h,03ah	;9f16   FOR II=4 TO 0 STEP-1:
	defb 043h,0efh,012h,03ah	;9f25   C=1:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;9f29   FOR I=0 TO 11:
	defb 04dh,053h,024h,0efh,041h,024h,028h,049h,029h,03ah	;9f34   MS$=A$(I):
	defb 0c3h,028h,01ch,090h,001h,02ch,028h,013h,0f1h,049h,029h,0f3h,019h,029h,03ah	;9f3e   PRESET(400,(2+I)*8):
	defb 08bh,020h,050h,041h,0efh,011h,020h,0dah	;9f4d   IF PA=0 THEN
	defb 020h,041h,024h,028h,012h,029h,0efh,022h,020h,022h,03ah	;9f55    A$(1)=" ":
	defb 04dh,04fh,054h,028h,012h,029h,0efh,012h	;9f60   MOT(1)=1
	defb 000h
l15930_fin:
l15934:	defw l15934_fin,15934		;9f69   15934
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9f6d   GOSUB 2000:
	defb 083h	;9f73   NEXT
	defb 000h
l15934_fin:
l15935:	defw l15935_fin,15935		;9f75   15935
	defb 04ch,031h,0efh,011h,03ah	;9f79   L1=0:
	defb 04ch,0efh,011h,03ah	;9f7e   L=0:
	defb 043h,0efh,011h,03ah	;9f82   C=0:
	defb 059h,04fh,04dh,024h,0efh,022h,020h,022h,03ah	;9f86   YOM$=" ":
	defb 04ah,024h,0efh,0ffh,093h,028h,049h,049h,029h,03ah	;9f8f   J$=STR$(II):
	defb 08dh,020h,00eh,078h,000h,03ah	;9f99   GOSUB 120:
	defb 08bh,020h,04dh,04fh,054h,028h,04ch,0f2h,012h,029h,020h,0dah	;9f9f   IF MOT(L-1) THEN
	defb 020h,00eh,03fh,03eh,020h	;9fab    15935 
	defb 03ah,0a1h,020h,04dh,04fh,054h,028h,04ch,0f2h,012h,029h,0efh,012h,03ah	;9fb0   ELSE MOT(L-1)=1:
	defb 041h,024h,028h,04ch,0f2h,012h,029h,0efh,022h,020h,022h,03ah	;9fbe   A$(L-1)=" ":
	defb 08dh,020h,00eh,0b8h,00bh	;9fca   GOSUB 3000
	defb 000h
l15935_fin:
l15940:	defw l15940_fin,15940		;9fd0   15940
	defb 08bh,020h,049h,049h,0efh,011h,020h,0dah	;9fd4   IF II=0 THEN
	defb 020h,083h,020h	;9fdc    NEXT 
	defb 03ah,0a1h,020h,0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;9fdf   ELSE PRESET(0,160):
	defb 04dh,053h,024h,0efh,022h,0b1h,0c4h,022h,0f1h,04ah,024h,0f1h,022h,0bah,0cfh,0c3h,0deh,020h,0d3h,0c3h,0cfh,0bdh,022h,03ah	;9fea   MS$="アト"+J$+"コマテ゛ モテマス":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a002   GOSUB 2000:
	defb 083h	;a008   NEXT
	defb 000h
l15940_fin:
;     Puedes llevarte (delante de la cifra)
;     cosas mas (detras de la cifra)
l15945:	defw l15945_fin,15945		;a00a   15945
	defb 043h,04ch,0efh,011h,03ah	;a00e   CL=0:
	defb 08bh,020h,050h,041h,0efh,011h,020h,0dah	;a013   IF PA=0 THEN
	defb 020h,04dh,04fh,054h,028h,012h,029h,0efh,011h	;a01b    MOT(1)=0
	defb 000h
l15945_fin:

; Adonde ir: solo Twin Pines sigue la aventura. El instituto y la torre son un final malo
l15950:	defw l15950_fin,15950		;a025   15950
	defb 08ch,020h,00eh,04eh,03eh,03ah	;a029   RESTORE 15950:
	defb 084h,020h,032h,02ch,05fh,0c2h,0b2h,0ddh,0cah,0dfh,0b2h,0ddh,0bdh,0deh,05fh,02ch,0b6h,0deh,0afh,0bah,0b3h,02ch,0c4h,0b9h	;a02f   DATA 2,_ツインハ゜インス゛_,カ゛ッコウ,トケイトウマエ
	defb 0b2h,0c4h,0b3h,0cfh,0b4h	;a047
	defb 000h
l15950_fin:
;     Twin Pines
;     Instituto
;     Delante de la torre del reloj
l15960:	defw l15960_fin,15960		;a04d   15960
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;a051   PRESET(0,160):
	defb 04dh,053h,024h,0efh,022h,0b2h,0b7h,0bbh,0b7h,0cah,020h,03fh,022h,03ah	;a059   MS$="イキサキハ ?":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a067   GOSUB 2000:
	defb 08dh,020h,00eh,064h,000h,03ah	;a06d   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,062h,03eh,02ch,00eh,06ch,03eh,02ch,00eh,06ch,03eh	;a073   ON L GOTO  15970,15980,15980
	defb 000h
l15960_fin:
;     ¿Adonde vas?
l15970:	defw l15970_fin,15970		;a086   15970
	defb 08eh,020h,00eh,068h,042h	;a08a   RETURN 17000
	defb 000h
l15970_fin:
l15980:	defw l15980_fin,15980		;a090   15980
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c4h,0deh,0bah,0c6h,0d3h,020h,0b2h,0c5h,0b2h,0a1h,020h,0bch	;a094   MS$="_ト゛ク_ハ ト゛コニモ イナイ。 シカタナク ホ゛クハ ヒキカエシタ。":
	defb 0b6h,0c0h,0c5h,0b8h,020h,0ceh,0deh,0b8h,0cah,020h,0cbh,0b7h,0b6h,0b4h,0bch,0c0h,0a1h,022h,03ah	;a0ac
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a0bf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a0c5   GOSUB 4000:
	defb 08eh,020h,00eh,040h,09ch	;a0cb   RETURN 40000
	defb 000h
l15980_fin:
;     Doc no esta por ninguna parte. No tuve mas remedio que volverme.

; Contestar de noche: Doc pide la camara de video, VD = 1. Sin esto no hay experimento
l16010:	defw l16010_fin,16010		;a0d1   16010
	defb 08ch,020h,00eh,08ah,03eh,03ah	;a0d5   RESTORE 16010:
	defb 084h,020h,030h,02ch,0c3h,0deh,0ddh,0dch	;a0db   DATA 0,テ゛ンワ
	defb 000h
l16010_fin:
;     Telefono
l16020:	defw l16020_fin,16020		;a0e4   16020
	defb 08dh,020h,00eh,064h,000h	;a0e8   GOSUB 100
	defb 000h
l16020_fin:
l16030:	defw l16030_fin,16030		;a0ee   16030
	defb 08bh,020h,04eh,041h,0f0h,0eeh,013h,020h,0dah	;a0f2   IF NA<>2 THEN
	defb 020h,04eh,041h,0efh,013h,03ah	;a0fb    NA=2:
	defb 056h,044h,0efh,012h,03ah	;a101   VD=1:
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cah,0dbh,0b0h,0a3h,020h,0c4h,0deh,0b8h,05fh,0c9h,020h,0bah,0b4h,0c0h,0deh,0a1h,0a2h	;a106   MS$="「_ハロー」 ト゛ク_ノ コエタ゛。「_マーティ_、スマンカ゛ ヨウシ゛ヲ タノミタインタ゛。 _ヒ゛テ゛オカメラ_ヲ ワスレテナ。 イエヘヨッテ モッテキテクレ。」 ソウイウト テ゛ンワハ、 キレテシマッタ。":
	defb 05fh,0cfh,0b0h,0c3h,0a8h,05fh,0a4h,0bdh,0cfh,0ddh,0b6h,0deh,020h,0d6h,0b3h,0bch,0deh,0a6h,020h,0c0h,0c9h,0d0h,0c0h,0b2h	;a11e
	defb 0ddh,0c0h,0deh,0a1h,020h,05fh,0cbh,0deh,0c3h,0deh,0b5h,0b6h,0d2h,0d7h,05fh,0a6h,020h,0dch,0bdh,0dah,0c3h,0c5h,0a1h,020h	;a136
	defb 0b2h,0b4h,0cdh,0d6h,0afh,0c3h,020h,0d3h,0afh,0c3h,0b7h,0c3h,0b8h,0dah,0a1h,0a3h,020h,0bfh,0b3h,0b2h,0b3h,0c4h,020h,0c3h	;a14e
	defb 0deh,0ddh,0dch,0cah,0a4h,020h,0b7h,0dah,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a166
	defb 089h,020h,020h,00eh,0d0h,007h,020h	;a176   GOTO  2000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0cah,020h,0c5h,0d8h,0d4h,0ddh,0c3h,0deh,020h,0c0h,0deh,0dah	;a17d   ELSE MS$="テ゛ンワハ ナリヤンテ゛ タ゛レモ テ゛ナイ。":
	defb 0d3h,020h,0c3h,0deh,0c5h,0b2h,0a1h,022h,03ah	;a195
	defb 089h,020h,020h,00eh,0d0h,007h	;a19e   GOTO  2000
	defb 000h
l16030_fin:
;     "Hello." Es la voz de Doc. "Marty, perdona, pero necesito un favor. Se me ha olvidado la camara de video. Pasa por casa y traemela." Y colgo.
;     El telefono ya no suena; no contesta nadie.

; No hacer nada: el telefono calla. Si tampoco se hablo con Doc por la maniana (DE = 1), se queda dormido y se acaba
l16110:	defw l16110_fin,16110		;a1a5   16110
	defb 08bh,020h,04eh,041h,0efh,013h,020h,0dah	;a1a9   IF NA=2 THEN
	defb 020h,08eh,020h,020h	;a1b1    RETURN  
	defb 03ah,0a1h,020h,04eh,041h,0efh,013h,03ah	;a1b5   ELSE NA=2:
	defb 08bh,020h,044h,045h,020h,0dah	;a1bd   IF DE THEN
	defb 020h,089h,020h,00eh,048h,03fh	;a1c3    GOTO 16200
	defb 000h
l16110_fin:
l16120:	defw l16120_fin,16120		;a1ca   16120
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0b3h,0c1h,020h,0c3h,0deh,0ddh,0dch,0cah,020h,0c5h,0d9h,0c9h,0a6h,020h,0d4h,0d2h,0c3h	;a1ce   MS$="ソノウチ テ゛ンワハ ナルノヲ ヤメテシマッタ。":
	defb 0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a1e6
	defb 044h,045h,0efh,012h,03ah	;a1ed   DE=1:
	defb 089h,020h,00eh,0d0h,007h	;a1f2   GOTO 2000
	defb 000h
l16120_fin:
;     Al rato el telefono dejo de sonar.
l16200:	defw l16200_fin,16200		;a1f8   16200
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0b3h,0c1h,020h,0c3h,0deh,0ddh,0dch,0d3h,020h,0c5h,0d8h,0d4h,0d0h,020h,0ceh,0deh,0b8h	;a1fc   MS$="ソノウチ テ゛ンワモ ナリヤミ ホ゛クハ ク゛ッスリト ネイッテシマッタ。 オヤスミナサイ。":
	defb 0cah,020h,0b8h,0deh,0afh,0bdh,0d8h,0c4h,020h,0c8h,0b2h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0b5h,0d4h,0bdh,0d0h,0c5h	;a214
	defb 0bbh,0b2h,0a1h,022h,03ah	;a22c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a231   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a237   GOSUB 4000:
	defb 08eh,020h,00eh,040h,09ch	;a23d   RETURN 40000
	defb 000h
l16200_fin:
;     Al rato el telefono dejo de sonar y me quede dormido como un tronco. Buenas noches.

; ESCENA 7, el aparcamiento (PIC9): aparecen el DeLorean y Doc. Con la camara, a la 8
l17000:	defw l17000_fin,17000		;a243   17000
	defb 03ah,08fh,0e6h	;a247   '
	defb 000h
l17000_fin:
l17010:	defw l17010_fin,17010		;a24b   17010
	defb 053h,043h,0efh,018h,03ah	;a24f   SC=7:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;a254   GOSUB 3000:
	defb 050h,04eh,0efh,01ah,03ah	;a25a   PN=9:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a25f   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0bch,0aeh,0afh,0cbh,0dfh,0ddh,0b8h,0deh,0beh,0ddh,0c0h,0b0h,05fh,0c9h,020h,0c1h,0adh,0b3h	;a265   MS$="_ショッヒ゜ンク゛センター_ノ チュウシャシ゛ョウニハ、 ミナレタ _ト゛ク_ノ _ハ゛ン_ト アイケン_アインシュタイン_カ゛イタ。 ソノトキ、_ハ゛ン_ノ_ハッチ_カ゛ヒラキ _エンシ゛ン_オントトモニ キ゛ンイロニカカ゛ヤク クルマカ゛ テ゛テキタ。":
	defb 0bch,0ach,0bch,0deh,0aeh,0b3h,0c6h,0cah,0a4h,020h,0d0h,0c5h,0dah,0c0h,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,05fh,0cah	;a27d
	defb 0deh,0ddh,05fh,0c4h,020h,0b1h,0b2h,0b9h,0ddh,05fh,0b1h,0b2h,0ddh,0bch,0adh,0c0h,0b2h,0ddh,05fh,0b6h,0deh,0b2h,0c0h,0a1h	;a295
	defb 020h,0bfh,0c9h,0c4h,0b7h,0a4h,05fh,0cah,0deh,0ddh,05fh,0c9h,05fh,0cah,0afh,0c1h,05fh,0b6h,0deh,0cbh,0d7h,0b7h,020h,05fh	;a2ad
	defb 0b4h,0ddh,0bch,0deh,0ddh,05fh,0b5h,0ddh,0c4h,0c4h,0d3h,0c6h,020h,0b7h,0deh,0ddh,0b2h,0dbh,0c6h,0b6h,0b6h,0deh,0d4h,0b8h	;a2c5
	defb 020h,0b8h,0d9h,0cfh,0b6h,0deh,020h,0c3h,0deh,0c3h,0b7h,0c0h,0a1h,022h,03ah	;a2dd
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a2ec   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a2f2   GOSUB 4000
	defb 000h
l17010_fin:
;     En el aparcamiento del centro comercial estaban la furgoneta de Doc y Einstein, su perro. Entonces se abrio el porton y, rugiendo, salio un coche plateado y reluciente.
l17020:	defw l17020_fin,17020		;a2f8   17020
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c0h,0deh,021h,020h,0bch,0b6h,0d3h,020h,0bah,0b3h,0cch	;a2fc   MS$="_テ゛ロリアン_タ゛! シカモ コウフ゛ハ カイソ゛ウサレ、 マルテ゛SFエイカ゛ニテ゛テクルクルマノヨウタ゛。":
	defb 0deh,0cah,020h,0b6h,0b2h,0bfh,0deh,0b3h,0bbh,0dah,0a4h,020h,0cfh,0d9h,0c3h,0deh,053h,046h,0b4h,0b2h,0b6h,0deh,0c6h,0c3h	;a314
	defb 0deh,0c3h,0b8h,0d9h,0b8h,0d9h,0cfh,0c9h,0d6h,0b3h,0c0h,0deh,0a1h,022h,03ah	;a32c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a33b   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0c9h,020h,05fh,0c4h,0deh,0b1h,05fh,0b6h,0deh,0cbh,0d7h,0b7h,020h,0b1h,0d7h,0dch	;a341   MS$="クルマノ _ト゛ア_カ゛ヒラキ アラワレタノハ、 ナント _ト゛ク_タ゛ッタ。":
	defb 0dah,0c0h,0c9h,0cah,0a4h,020h,0c5h,0ddh,0c4h,020h,05fh,0c4h,0deh,0b8h,05fh,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;a359
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a36f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a375   GOSUB 4000
	defb 000h
l17020_fin:
;     ¡Es un DeLorean! Y encima lleva la parte de atras modificada: parece un coche de una pelicula de ciencia ficcion.
;     Se abrio la puerta del coche y el que aparecio fue... ¡Doc!
l17030:	defw l17030_fin,17030		;a37b   17030
	defb 08bh,020h,056h,044h,020h,0dah	;a37f   IF VD THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,05fh,0d4h,0b1h,021h,020h,0cfh,0b0h,0c3h,0a8h,05fh,0a1h,020h,0bah,0ddh,0d4h,0cah,0a4h	;a385    MS$="「_ヤア! マーティ_。 コンヤハ、ワタシノ ショウカ゛イノナカテ゛ オソラク サイタ゛イノ シ゛ッケンニ ナルタ゛ロウ。 サァ _ヒ゛テ゛オ_ヲ マワシテクレ。」":
	defb 0dch,0c0h,0bch,0c9h,020h,0bch,0aeh,0b3h,0b6h,0deh,0b2h,0c9h,0c5h,0b6h,0c3h,0deh,020h,0b5h,0bfh,0d7h,0b8h,020h,0bbh,0b2h	;a39d
	defb 0c0h,0deh,0b2h,0c9h,020h,0bch,0deh,0afh,0b9h,0ddh,0c6h,020h,0c5h,0d9h,0c0h,0deh,0dbh,0b3h,0a1h,020h,0bbh,0a7h,020h,05fh	;a3b5
	defb 0cbh,0deh,0c3h,0deh,0b5h,05fh,0a6h,020h,0cfh,0dch,0bch,0c3h,0b8h,0dah,0a1h,0a3h,022h,03ah	;a3cd
	defb 08dh,020h,020h,00eh,0d0h,007h,03ah	;a3df   GOSUB  2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a3e6   GOSUB 4000:
	defb 089h,020h,00eh,050h,046h	;a3ec   GOTO 18000
	defb 000h
l17030_fin:
;     "¡Hola, Marty! Lo de esta noche va a ser seguramente el mayor experimento de mi vida. Venga, pon a grabar el video."

; Sin la camara: tanto si va a por ella como si no, se acaba
l17040:	defw l17040_fin,17040		;a3f2   17040
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c5h,0c6h,0d4h,0d7h,020h,0cch,0cch,0b8h,0bfh,0b3h,0c5h,020h	;a3f6   MS$="_ト゛ク_ハ ナニヤラ フフクソウナ カオヲ シテイル。 「サッキ キミニ _ヒ゛テ゛オカメラ_ヲ モッテキテモラオウトオモッテ テ゛ンワヲシタンタ゛カ゛、ナンテ゛テ゛テクレナカッタンタ゛。スマンカ゛、トッテキテクレンカ。」":
	defb 0b6h,0b5h,0a6h,020h,0bch,0c3h,0b2h,0d9h,0a1h,020h,0a2h,0bbh,0afh,0b7h,020h,0b7h,0d0h,0c6h,020h,05fh,0cbh,0deh,0c3h,0deh	;a40e
	defb 0b5h,0b6h,0d2h,0d7h,05fh,0a6h,020h,0d3h,0afh,0c3h,0b7h,0c3h,0d3h,0d7h,0b5h,0b3h,0c4h,0b5h,0d3h,0afh,0c3h,020h,0c3h,0deh	;a426
	defb 0ddh,0dch,0a6h,0bch,0c0h,0ddh,0c0h,0deh,0b6h,0deh,0a4h,0c5h,0ddh,0c3h,0deh,0c3h,0deh,0c3h,0b8h,0dah,0c5h,0b6h,0afh,0c0h	;a43e
	defb 0ddh,0c0h,0deh,0a1h,0bdh,0cfh,0ddh,0b6h,0deh,0a4h,0c4h,0afh,0c3h,0b7h,0c3h,0b8h,0dah,0ddh,0b6h,0a1h,0a3h,022h,03ah	;a456
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a46d   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0c4h,0d8h,0c6h,0b6h,0b4h,0d9h,03fh,022h,03ah	;a473   MS$="トリニカエル?":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a481   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;a487   GOSUB 500:
	defb 08dh,020h,00eh,0b8h,00bh	;a48d   GOSUB 3000
	defb 000h
l17040_fin:
;     Doc parece molesto por algo. "Antes te he llamado para que me trajeras la camara de video. ¿Por que no has contestado? Perdona, pero ¿puedes ir a por ella?"
;     ¿Vuelves a por ella?
l17050:	defw l17050_fin,17050		;a493   17050
	defb 08bh,020h,053h,031h,020h,0dah	;a497   IF S1 THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,0bah,0dah,0b6h,0d7h,020h,0b2h,0b8h,0c9h,0cah,020h,0d2h,0ddh,0c4h,0deh,0b3h,0c0h,0deh	;a49d    MS$="「コレカラ イクノハ メント゛ウタ゛ヨ。」ト ホ゛クカ゛イウト、「シ゛ャア キョウノ シ゛ッケンハ チュウシタ゛!」 _ト゛ク_ハ ハラヲタテテ カエッテシマッタ。":
	defb 0d6h,0a1h,0a3h,0c4h,020h,0ceh,0deh,0b8h,0b6h,0deh,0b2h,0b3h,0c4h,0a4h,0a2h,0bch,0deh,0ach,0b1h,020h,0b7h,0aeh,0b3h,0c9h	;a4b5
	defb 020h,0bch,0deh,0afh,0b9h,0ddh,0cah,020h,0c1h,0adh,0b3h,0bch,0c0h,0deh,021h,0a3h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h	;a4cd
	defb 0cah,0d7h,0a6h,0c0h,0c3h,0c3h,020h,0b6h,0b4h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a4e5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a4f7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a4fd   GOSUB 4000:
	defb 089h,020h,00eh,040h,09ch	;a503   GOTO 40000
	defb 000h
l17050_fin:
;     "Menuda pereza ir ahora", dije. "¡Pues entonces se cancela el experimento!" Doc se enfado y se marcho.
l17060:	defw l17060_fin,17060		;a509   17060
	defb 04dh,053h,024h,0efh,022h,0a2h,04fh,06bh,020h,05fh,0c4h,0deh,0b8h,05fh,0a4h,020h,0c4h,0afh,0c3h,0b8h,0d9h,0d6h,0a1h,0a3h	;a50d   MS$="「Ok _ト゛ク_、 トッテクルヨ。」 ホ゛クハテ゛カケタ゛。":
	defb 020h,0ceh,0deh,0b8h,0cah,0c3h,0deh,0b6h,0b9h,0c0h,0deh,0a1h,022h,03ah	;a525
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a533   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0bch,0b6h,0bch,020h,0d3h,0c4h,0deh,0afh,0c3h,0d0h,0d9h,0c4h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah	;a539   MS$="シカシ モト゛ッテミルト _ト゛ク_ハ イナクナッテイタ。":
	defb 020h,0b2h,0c5h,0b8h,0c5h,0afh,0c3h,0b2h,0c0h,0a1h,022h,03ah	;a551
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a55d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a563   GOSUB 4000:
	defb 089h,020h,00eh,040h,09ch	;a569   GOTO 40000
	defb 000h
l17060_fin:
;     "Vale, Doc, voy a por ella." Y me fui.
;     Pero cuando volvi, Doc ya no estaba.

; ESCENA 8, el experimento, que se lee entero (PIC10, 11, 12, 9, 13 y 14) hasta que llegan los terroristas (PIC15). VD vuelve a 0: la camara esta en el suelo
l18000:	defw l18000_fin,18000		;a56f   18000
	defb 03ah,08fh,0e6h	;a573   '
	defb 000h
l18000_fin:
l18010:	defw l18010_fin,18010		;a577   18010
	defb 053h,043h,0efh,019h,03ah	;a57b   SC=8:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;a580   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,00ah,03ah	;a586   PN=10:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a58c   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0cbh,0deh,0c3h,0deh,0b5h,0b6h,0d2h,0d7h,05fh,0a6h,020h,0d1h,0b9h,0d9h,0c4h,0a4h,020h,05fh	;a592   MS$="_ヒ゛テ゛オカメラ_ヲ ムケルト、 _ト゛ク_ハ キュウニ マシ゛メナカオニナリ ハナシタ゛シタ。":
	defb 0c4h,0deh,0b8h,05fh,0cah,020h,0b7h,0adh,0b3h,0c6h,020h,0cfh,0bch,0deh,0d2h,0c5h,0b6h,0b5h,0c6h,0c5h,0d8h,020h,0cah,0c5h	;a5aa
	defb 0bch,0c0h,0deh,0bch,0c0h,0a1h,022h,03ah	;a5c2
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a5ca   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a5d0   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0d0h,0c5h,0bbh,0ddh,0a4h,0dch,0c0h,0bch,0cah,020h,05fh,0c4h,0deh,0b8h,0c0h,0b0h,0a5h,0b4h	;a5d6   MS$="「ミナサン、ワタシハ _ト゛クター・エメット・フ゛ラウン_テ゛ス。キョウハ コレカラ ワタシノ シ゛ケ゛ンテンイリロンニモトツ゛ク シ゛ッケンヲ オコナイマス。」":
	defb 0d2h,0afh,0c4h,0a5h,0cch,0deh,0d7h,0b3h,0ddh,05fh,0c3h,0deh,0bdh,0a1h,0b7h,0aeh,0b3h,0cah,020h,0bah,0dah,0b6h,0d7h,020h	;a5ee
	defb 0dch,0c0h,0bch,0c9h,020h,0bch,0deh,0b9h,0deh,0ddh,0c3h,0ddh,0b2h,0d8h,0dbh,0ddh,0c6h,0d3h,0c4h,0c2h,0deh,0b8h,020h,0bch	;a606
	defb 0deh,0afh,0b9h,0ddh,0a6h,020h,0b5h,0bah,0c5h,0b2h,0cfh,0bdh,0a1h,0a3h,022h,03ah	;a61e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a62e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a634   GOSUB 4000
	defb 000h
l18010_fin:
;     Cuando lo enfoque con la camara, Doc se puso serio de golpe y empezo a hablar.
;     "Senioras y seniores, soy el doctor Emmett Brown. Me dispongo a realizar un experimento basado en mi teoria del desplazamiento temporal."
l18020:	defw l18020_fin,18020		;a63a   18020
	defb 04dh,053h,024h,0efh,022h,0bfh,0b3h,0b2h,0b3h,0c4h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,05fh,0b1h,0b2h,0ddh,0bch,0adh	;a63e   MS$="ソウイウト _ト゛ク_ハ、_アインシュタイン_ヲ クルマニノセタ。":
	defb 0c0h,0b2h,0ddh,05fh,0a6h,020h,0b8h,0d9h,0cfh,0c6h,0c9h,0beh,0c0h,0a1h,022h,03ah	;a656
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a666   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c0h,0deh,0b2h,031h,0bch,0deh,0afh,0b9h,0ddh,020h,0b6h,0b2h,0bch,021h,0a3h,022h,03ah	;a66c   MS$="「タ゛イ1シ゛ッケン カイシ!」":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a683   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a689   GOSUB 4000
	defb 000h
l18020_fin:
;     Dicho esto, Doc subio a Einstein al coche.
;     "¡Comienza el experimento numero 1!"
l18030:	defw l18030_fin,18030		;a68f   18030
	defb 04dh,053h,024h,0efh,022h,0a2h,0b9h,0deh,0ddh,0bbh,0deh,0b2h,0a4h,031h,039h,038h,035h,0f2h,031h,030h,0f3h,032h,036h,0f4h	;a693   MS$="「ケ゛ンサ゛イ、1985め10も26や コ゛セ゛ン1ゆ19よ、ワタシノ テモトノトケイト _アインシュタイン_ノ シテイルトケイカ゛ イッチシテイルコトニ チュウモク シテクタ゛サイ。」 _ト゛ク_ハ、_テ゛ロリアン_ノ _ト゛ア_ヲ シメタ。":
	defb 020h,0bah,0deh,0beh,0deh,0ddh,031h,0f5h,031h,039h,0f6h,0a4h,0dch,0c0h,0bch,0c9h,020h,0c3h,0d3h,0c4h,0c9h,0c4h,0b9h,0b2h	;a6ab
	defb 0c4h,020h,05fh,0b1h,0b2h,0ddh,0bch,0adh,0c0h,0b2h,0ddh,05fh,0c9h,020h,0bch,0c3h,0b2h,0d9h,0c4h,0b9h,0b2h,0b6h,0deh,020h	;a6c3
	defb 0b2h,0afh,0c1h,0bch,0c3h,0b2h,0d9h,0bah,0c4h,0c6h,020h,0c1h,0adh,0b3h,0d3h,0b8h,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h	;a6db
	defb 0a1h,0a3h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c9h,020h,05fh,0c4h,0deh,0b1h	;a6f3
	defb 05fh,0a6h,020h,0bch,0d2h,0c0h,0a1h,022h,03ah	;a70b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a714   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a71a   GOSUB 4000
	defb 000h
l18030_fin:
;     "Es la 1:19 de la madrugada del 26 de octubre de 1985. Fijense en que mi reloj y el que lleva Einstein marcan lo mismo." Doc cerro la puerta del DeLorean.
l18040:	defw l18040_fin,18040		;a720   18040
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0c3h,0c6h,0cah,0a4h,020h,05fh,0d7h,0bch,0deh,0bah,0ddh,05fh	;a724   MS$="_ト゛ク_ノ テニハ、 _ラシ゛コン_ノ ソウシンキカ゛ アッタ。 ソレヲ ソウサスルト_テ゛ロリアン_ハ イキナリ ウナリヲアケ゛テ チュウシャシ゛ョウノ ハシマテ゛ イッテシマッタ。":
	defb 0c9h,020h,0bfh,0b3h,0bch,0ddh,0b7h,0b6h,0deh,020h,0b1h,0afh,0c0h,0a1h,020h,0bfh,0dah,0a6h,020h,0bfh,0b3h,0bbh,0bdh,0d9h	;a73c
	defb 0c4h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0cah,020h,0b2h,0b7h,0c5h,0d8h,020h,0b3h,0c5h,0d8h,0a6h,0b1h,0b9h,0deh,0c3h	;a754
	defb 020h,0c1h,0adh,0b3h,0bch,0ach,0bch,0deh,0aeh,0b3h,0c9h,020h,0cah,0bch,0cfh,0c3h,0deh,020h,0b2h,0afh,0c3h,0bch,0cfh,0afh	;a76c
	defb 0c0h,0a1h,022h,03ah	;a784
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a788   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a78e   GOSUB 4000
	defb 000h
l18040_fin:
;     Doc tenia en la mano un mando de radiocontrol. Al manejarlo, el DeLorean rugio y salio disparado hasta el otro extremo del aparcamiento.
l18050:	defw l18050_fin,18050		;a794   18050
	defb 04dh,053h,024h,0efh,022h,0a2h,031h,034h,030h,04bh,06dh,02fh,068h,0c6h,020h,0c0h,0afh,0bch,0c0h,0c4h,0b7h,0a4h,0bch,0deh	;a798   MS$="「140Km/hニ タッシタトキ、シ゛ョウシキヲ コエタ ケ゛ンショウカ゛ オコルハス゛タ゛。」ソウイウト、 _ト゛ク_ハ _テ゛ロリアン_ヲ シ゛フ゛ンタチニムカッテハッシンサセタ。":
	defb 0aeh,0b3h,0bch,0b7h,0a6h,020h,0bah,0b4h,0c0h,020h,0b9h,0deh,0ddh,0bch,0aeh,0b3h,0b6h,0deh,020h,0b5h,0bah,0d9h,0cah,0bdh	;a7b0
	defb 0deh,0c0h,0deh,0a1h,0a3h,0bfh,0b3h,0b2h,0b3h,0c4h,0a4h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,05fh,0c3h,0deh,0dbh,0d8h	;a7c8
	defb 0b1h,0ddh,05fh,0a6h,020h,0bch,0deh,0cch,0deh,0ddh,0c0h,0c1h,0c6h,0d1h,0b6h,0afh,0c3h,0cah,0afh,0bch,0ddh,0bbh,0beh,0c0h	;a7e0
	defb 0a1h,022h,03ah	;a7f8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a7fb   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a801   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0cch,0deh,0c2h,0b6h,0d9h,021h,020h,0c4h,0b5h,0d3h,0afh,0c0h,020h,0bch,0adh,0ddh,0b6h,0ddh,0a4h	;a807   MS$="フ゛ツカル! トオモッタ シュンカン、_テ゛ロリアン_ハ ヒカリニ ツツマレテ、キエテシマッタ。":
	defb 05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0cah,020h,0cbh,0b6h,0d8h,0c6h,020h,0c2h,0c2h,0cfh,0dah,0c3h,0a4h,0b7h,0b4h,0c3h	;a81f
	defb 0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a837
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a83e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a844   GOSUB 4000
	defb 000h
l18050_fin:
;     "Cuando alcance los 140 km/h ocurrira algo que desafia el sentido comun." Y Doc lanzo el DeLorean derecho hacia nosotros.
;     ¡Nos va a dar! Justo cuando lo pensaba, el DeLorean se envolvio en luz y desaparecio.
l18060:	defw l18060_fin,18060		;a84a   18060
	defb 050h,04eh,0efh,00fh,00bh,03ah	;a84e   PN=11:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a854   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0dbh,0d2h,0ddh,0c6h,0cah,020h,0ceh,0c9h,0b5h,0c9h,0b1h,0c4h,0b6h,0deh,020h,032h,0ceh,0ddh,020h	;a85a   MS$="ロメンニハ ホノオノアトカ゛ 2ホン ノコッテイルタ゛ケタ゛ッタ。":
	defb 0c9h,0bah,0afh,0c3h,0b2h,0d9h,0c0h,0deh,0b9h,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;a872
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a882   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,031h,0f5h,032h,030h,0cch,0dfh,0ddh,020h,0c1h,0aeh,0b3h,0c4h,0deh,0c0h,0deh,021h,0a3h,05fh	;a888   MS$="「1ゆ20フ゜ン チョウト゛タ゛!」_ト゛ク_ハ フタタヒ゛ _カメラ_ニ ムカッテ ハナシハシ゛メタ。":
	defb 0c4h,0deh,0b8h,05fh,0cah,020h,0cch,0c0h,0c0h,0cbh,0deh,020h,05fh,0b6h,0d2h,0d7h,05fh,0c6h,020h,0d1h,0b6h,0afh,0c3h,020h	;a8a0
	defb 0cah,0c5h,0bch,0cah,0bch,0deh,0d2h,0c0h,0a1h,022h,03ah	;a8b8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a8c3   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a8c9   GOSUB 4000
	defb 000h
l18060_fin:
;     En el suelo solo quedaban dos rastros de fuego.
;     "¡La 1:20 en punto!" Doc volvio a hablar a la camara.
l18070:	defw l18070_fin,18070		;a8cf   18070
	defb 04dh,053h,024h,0efh,022h,0a2h,0b2h,0cfh,0a4h,0dch,0c0h,0bch,0cah,020h,05fh,0b1h,0b2h,0ddh,0bch,0adh,0c0h,0b2h,0ddh,05fh	;a8d3   MS$="「イマ、ワタシハ _アインシュタイン_ヲ 1フ゜ンコ゛ノ ミライヘ オクリマシタ。 コ゛セ゛ン1ゆ21フ゜ン00チョウト゛ニ、 アノクルマハ アラワレルハス゛テ゛ス。」":
	defb 0a6h,020h,031h,0cch,0dfh,0ddh,0bah,0deh,0c9h,020h,0d0h,0d7h,0b2h,0cdh,020h,0b5h,0b8h,0d8h,0cfh,0bch,0c0h,0a1h,020h,0bah	;a8eb
	defb 0deh,0beh,0deh,0ddh,031h,0f5h,032h,031h,0cch,0dfh,0ddh,030h,030h,0c1h,0aeh,0b3h,0c4h,0deh,0c6h,0a4h,020h,0b1h,0c9h,0b8h	;a903
	defb 0d9h,0cfh,0cah,020h,0b1h,0d7h,0dch,0dah,0d9h,0cah,0bdh,0deh,0c3h,0deh,0bdh,0a1h,0a3h,022h,03ah	;a91b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a92e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a934   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,033h,0a5h,0a5h,032h,0a5h,0a5h,031h,0a5h,0a5h,030h,0a3h,0f7h,0d6h,0d0h,0c4h,0c4h,0deh,0b3h	;a93a   MS$="「3・・2・・1・・0」らヨミトト゛ウシ゛ニ _テ゛ロリアン_カ゛アラワレタ。":
	defb 0bch,0deh,0c6h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0b6h,0deh,0b1h,0d7h,0dch,0dah,0c0h,0a1h,022h,03ah	;a952
	defb 08dh,020h,00eh,0d0h,007h	;a968   GOSUB 2000
	defb 000h
l18070_fin:
;     "Acabo de enviar a Einstein un minuto al futuro. A la 1:21:00 en punto de la madrugada, ese coche deberia aparecer."
;     "3... 2... 1... 0." Al acabar la cuenta atras, aparecio el DeLorean.
l18080:	defw l18080_fin,18080		;a96e   18080
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0a6h,0c4h,0d2h,0a4h,05fh,0c4h,0deh,0b1h,05fh,0a6h,0b1h,0b9h,0d9h,0c4h,020h,0c5h	;a972   MS$="クルマヲトメ、_ト゛ア_ヲアケルト ナカカラ_アインシュタイン_カ゛トヒ゛タ゛シテキタ。_ト゛ク_ハ トケイヲ ミクラヘ゛テ サケンタ゛。":
	defb 0b6h,0b6h,0d7h,05fh,0b1h,0b2h,0ddh,0bch,0adh,0c0h,0b2h,0ddh,05fh,0b6h,0deh,0c4h,0cbh,0deh,0c0h,0deh,0bch,0c3h,0b7h,0c0h	;a98a
	defb 0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c4h,0b9h,0b2h,0a6h,020h,0d0h,0b8h,0d7h,0cdh,0deh,0c3h,020h,0bbh,0b9h,0ddh,0c0h	;a9a2
	defb 0deh,0a1h,022h,03ah	;a9ba
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a9be   GOSUB 2000:
	defb 08dh,020h,020h,00eh,0a0h,00fh	;a9c4   GOSUB  4000
	defb 000h
l18080_fin:
;     Doc paro el coche y abrio la puerta, y Einstein salio de un salto. Doc comparo los relojes y grito.
l18090:	defw l18090_fin,18090		;a9cb   18090
	defb 04dh,053h,024h,0efh,022h,0a2h,0c0h,0deh,0b2h,0beh,0b2h,0bah,0b3h,0c0h,0deh,021h,020h,031h,0cch,0dfh,0ddh,0c1h,0aeh,0b3h	;a9cf   MS$="「タ゛イセイコウタ゛! 1フ゜ンチョウト゛ノ チカ゛イタ゛。サァ _マーティ_ キミニモ ウコ゛カシカタヲ オシエテ アケ゛ヨウ。」":
	defb 0c4h,0deh,0c9h,020h,0c1h,0b6h,0deh,0b2h,0c0h,0deh,0a1h,0bbh,0a7h,020h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,020h,0b7h,0d0h,0c6h	;a9e7
	defb 0d3h,020h,0b3h,0bah,0deh,0b6h,0bch,0b6h,0c0h,0a6h,020h,0b5h,0bch,0b4h,0c3h,020h,0b1h,0b9h,0deh,0d6h,0b3h,0a1h,0a3h,022h	;a9ff
	defb 03ah	;aa17
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aa18   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;aa1e   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bfh,0b3h,0b2h,0b3h,0c4h,0a4h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b8h,0d9h,0cfh,0c9h,020h	;aa24   MS$="ソウイウト、 _ト゛ク_ハ クルマノ _インハ゜ネ_ニ ツイテイル _テ゛シ゛タルカウンター_ニ _カメラ_ヲ ムケサセタ。":
	defb 05fh,0b2h,0ddh,0cah,0dfh,0c8h,05fh,0c6h,020h,0c2h,0b2h,0c3h,0b2h,0d9h,020h,05fh,0c3h,0deh,0bch,0deh,0c0h,0d9h,0b6h,0b3h	;aa3c
	defb 0ddh,0c0h,0b0h,05fh,0c6h,020h,05fh,0b6h,0d2h,0d7h,05fh,0a6h,020h,0d1h,0b9h,0bbh,0beh,0c0h,0a1h,022h,03ah	;aa54
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aa69   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aa6f   GOSUB 4000
	defb 000h
l18090_fin:
;     "¡Un exito rotundo! Hay un minuto justo de diferencia. Ven, Marty, te voy a enseniar como funciona."
;     Y me hizo enfocar el contador digital del salpicadero.
l18100:	defw l18100_fin,18100		;aa75   18100
	defb 050h,04eh,0efh,00fh,00ch,03ah	;aa79   PN=12:
	defb 08dh,020h,020h,00eh,0e8h,003h,03ah	;aa7f   GOSUB  1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0c9h,020h,05fh,0b7h,0b0h,0ceh,0deh,0b0h,0c4h,0deh,05fh,0c3h,0deh,020h,0d3h,0b8h,0c3h	;aa86   MS$="「コノ _キーホ゛ート゛_テ゛ モクテキゆヲ ウチコム」":
	defb 0b7h,0f5h,0a6h,020h,0b3h,0c1h,0bah,0d1h,0a3h,022h,03ah	;aa9e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aaa9   GOSUB 2000:
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,031h,037h,037h,036h,02dh,037h,02dh,034h,022h,03ah	;aaaf   PRINT #1,"    1776-7-4":
	defb 04dh,053h,024h,0efh,022h,0a2h,0c4h,0deh,0b8h,0d8h,0c2h,0beh,0ddh,0b9h,0deh,0ddh,0c9h,020h,0bch,0aeh,0d2h,0b2h,0b9h,0deh	;aac3   MS$="「ト゛クリツセンケ゛ンノ ショメイケ゛ンハ゛ヲ ミタイカネ? ソレトモ・・・」":
	defb 0ddh,0cah,0deh,0a6h,020h,0d0h,0c0h,0b2h,0b6h,0c8h,03fh,020h,0bfh,0dah,0c4h,0d3h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;aadb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aaf1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aaf7   GOSUB 4000
	defb 000h
l18100_fin:
;     "Con este teclado se marca la fecha de destino."
;     "¿Quieres ver la firma de la Declaracion de Independencia? ¿O prefieres..."
l18110:	defw l18110_fin,18110		;aafd   18110
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,030h,030h,030h,030h,02dh,031h,032h,02dh,032h,035h,022h,03ah	;ab01   PRINT #1,"    0000-12-25":
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0b7h,0d8h,0bdh,0c4h,05fh,0c0h,0ddh,0bch,0deh,0aeh,0b3h,0c9h,020h,0d3h,0b8h,0b9h,0deh	;ab17   MS$="「_キリスト_タンシ゛ョウノ モクケ゛キシャニ ナリタイカネ。」":
	defb 0b7h,0bch,0ach,0c6h,020h,0c5h,0d8h,0c0h,0b2h,0b6h,0c8h,0a1h,0a3h,022h,03ah	;ab2f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ab3e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;ab44   GOSUB 4000
	defb 000h
l18110_fin:
;     "...ser testigo del nacimiento de Cristo?"
l18115:	defw l18115_fin,18115		;ab4a   18115
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,031h,039h,035h,035h,02dh,031h,031h,02dh,035h,022h,03ah	;ab4e   PRINT #1,"    1955-11-5":
	defb 04dh,053h,024h,0efh,022h,0a2h,0dah,0b7h,0bch,0bch,0deh,0aeh,0b3h,020h,0b7h,0c8h,0ddh,0bdh,0cdh,0deh,0b7h,0cbh,0c0h,0deh	;ab63   MS$="「レキシシ゛ョウ キネンスヘ゛キヒタ゛。 _タイムトラヘ゛ル_ノリロンヲ オモイツイタヒサ。」":
	defb 0a1h,020h,05fh,0c0h,0b2h,0d1h,0c4h,0d7h,0cdh,0deh,0d9h,05fh,0c9h,0d8h,0dbh,0ddh,0a6h,020h,0b5h,0d3h,0b2h,0c2h,0b2h,0c0h	;ab7b
	defb 0cbh,0bbh,0a1h,0a3h,022h,03ah	;ab93
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ab99   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ab9f   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bch,0deh,0c2h,0cah,0a4h,05fh,0c4h,0b2h,0dah,05fh,0c3h,0deh,0bdh,0cdh,0deh,0afh,0c3h,020h	;aba5   MS$="「シ゛ツハ、_トイレ_テ゛スヘ゛ッテ アタマヲウッタトキ オモイツイタンタ゛カ゛ネ。」":
	defb 0b1h,0c0h,0cfh,0a6h,0b3h,0afh,0c0h,0c4h,0b7h,020h,0b5h,0d3h,0b2h,0c2h,0b2h,0c0h,0ddh,0c0h,0deh,0b6h,0deh,0c8h,0a1h,0a3h	;abbd
	defb 022h,03ah	;abd5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;abd7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;abdd   GOSUB 4000
	defb 000h
l18115_fin:
;     "Una fecha que merece pasar a la historia. El dia en que se me ocurrio la teoria del viaje en el tiempo."
;     "La verdad es que se me ocurrio al resbalar en el vater y darme en la cabeza."
l18120:	defw l18120_fin,18120		;abe3   18120
	defb 050h,04eh,0efh,01ah,03ah	;abe7   PN=9:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;abec   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c4h,0bah,0dbh,0c3h,0deh,020h,0c8h,0ddh,0d8h,0aeh,0b3h,0cah,020h,0c5h,0c6h,0a6h,020h,0c2h	;abf2   MS$="「トコロテ゛ ネンリョウハ ナニヲ ツカウノ?」ホ゛クハ、キイテミタ。":
	defb 0b6h,0b3h,0c9h,03fh,0a3h,0ceh,0deh,0b8h,0cah,0a4h,0b7h,0b2h,0c3h,0d0h,0c0h,0a1h,022h,03ah	;ac0a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ac1c   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0bdh,0d9h,0c4h,0c4h,0c2h,0beh,0deh,0ddh,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,05fh,0b6h,0d2h	;ac22   MS$="スルトトツセ゛ン _ト゛ク_ハ、_カメラ_ニムカッテ エンセ゛ツクチョウテ゛ハナシタ゛シタ。":
	defb 0d7h,05fh,0c6h,0d1h,0b6h,0afh,0c3h,020h,0b4h,0ddh,0beh,0deh,0c2h,0b8h,0c1h,0aeh,0b3h,0c3h,0deh,0cah,0c5h,0bch,0c0h,0deh	;ac3a
	defb 0bch,0c0h,0a1h,022h,03ah	;ac52
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ac57   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;ac5d   GOSUB 4000
	defb 000h
l18120_fin:
;     "Por cierto, ¿que combustible usa?", le pregunte.
;     De repente Doc se puso a hablarle a la camara como en un discurso.
l18130:	defw l18130_fin,18130		;ac63   18130
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0c9h,0b8h,0d9h,0cfh,0cah,0a4h,020h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0c3h	;ac67   MS$="「コノクルマハ、 _フ゜ルトニウム_テ゛ カクハンノウヲオコシ、1.21_キ゛カ゛ワット_ノ テ゛ンリョクヲ ハツテ゛ンシテ、 シ゛ケ゛ンテンイカイロヲ サト゛ウサセマス。」":
	defb 0deh,020h,0b6h,0b8h,0cah,0ddh,0c9h,0b3h,0a6h,0b5h,0bah,0bch,0a4h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh	;ac7f
	defb 0c4h,05fh,0c9h,020h,0c3h,0deh,0ddh,0d8h,0aeh,0b8h,0a6h,020h,0cah,0c2h,0c3h,0deh,0ddh,0bch,0c3h,0a4h,020h,0bch,0deh,0b9h	;ac97
	defb 0deh,0ddh,0c3h,0ddh,0b2h,0b6h,0b2h,0dbh,0a6h,020h,0bbh,0c4h,0deh,0b3h,0bbh,0beh,0cfh,0bdh,0a1h,0a3h,022h,03ah	;acaf
	defb 08dh,020h,00eh,0d0h,007h,03ah	;acc5   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;accb   GOSUB 4000
	defb 000h
l18130_fin:
;     "Este coche provoca una reaccion nuclear con plutonio, genera 1,21 gigavatios de electricidad y pone en marcha el circuito de desplazamiento temporal."
l18140:	defw l18140_fin,18140		;acd1   18140
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0c5h,0ddh,0c3h,020h,0c4h,0deh,0b3h,0bch,0c0h	;acd5   MS$="「_フ゜ルトニウム_ナンテ ト゛ウシタノ? ミセテ゛ウッテイル ハス゛ナイシ・・・ マサカ! _ト゛ク_」「チ・チカ゛ウチカ゛ウ。」_ト゛ク_ハ アワテテイル。":
	defb 0c9h,03fh,020h,0d0h,0beh,0c3h,0deh,0b3h,0afh,0c3h,0b2h,0d9h,020h,0cah,0bdh,0deh,0c5h,0b2h,0bch,0a5h,0a5h,0a5h,020h,0cfh	;aced
	defb 0bbh,0b6h,021h,020h,05fh,0c4h,0deh,0b8h,05fh,0a3h,0a2h,0c1h,0a5h,0c1h,0b6h,0deh,0b3h,0c1h,0b6h,0deh,0b3h,0a1h,0a3h,05fh	;ad05
	defb 0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0dch,0c3h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;ad1d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ad2c   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ad32   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b1h,0a7h,020h,0b8h,0dch,0bch,0b8h,0cah,020h,0b2h,0b4h,0ddh,0b6h,0deh,0a4h,05fh,0c3h,0dbh	;ad38   MS$="「アァ クワシクハ イエンカ゛、_テロリスト_ト コウカン シテモラッタンタ゛。 ニセハ゛クタ゛ントネ。」":
	defb 0d8h,0bdh,0c4h,05fh,0c4h,020h,0bah,0b3h,0b6h,0ddh,020h,0bch,0c3h,0d3h,0d7h,0afh,0c0h,0ddh,0c0h,0deh,0a1h,020h,0c6h,0beh	;ad50
	defb 0cah,0deh,0b8h,0c0h,0deh,0ddh,0c4h,0c8h,0a1h,0a3h,022h,03ah	;ad68
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ad74   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;ad7a   GOSUB 4000
	defb 000h
l18140_fin:
;     "¿Plutonio? ¿De donde lo has sacado? Eso no lo venden en las tiendas... ¡No me digas que...! ¡Doc!" "N-no, no es eso." Doc se puso nervioso.
;     "Bueno, no puedo dar detalles, pero hice un trueque con unos terroristas. A cambio de una bomba falsa."
l18150:	defw l18150_fin,18150		;ad80   18150
	defb 050h,04eh,0efh,00fh,00dh,03ah	;ad84   PN=13:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;ad8a   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0a6h,020h,0c2h,0d2h,0b6h,0b4h,0d6h,0b3h,0a1h	;ad90   MS$="「_フ゜ルトニウム_ヲ ツメカエヨウ。 _タイムトラヘ゛ル_1カイニツキ、 1コカ゛ヒツヨウナンタ゛。 サァコレヲ キナサイ。」ソウイウト _ト゛ク_ハ、ホ゛ウコ゛フクヲ サシタ゛シタ。":
	defb 020h,05fh,0c0h,0b2h,0d1h,0c4h,0d7h,0cdh,0deh,0d9h,05fh,031h,0b6h,0b2h,0c6h,0c2h,0b7h,0a4h,020h,031h,0bah,0b6h,0deh,0cbh	;ada8
	defb 0c2h,0d6h,0b3h,0c5h,0ddh,0c0h,0deh,0a1h,020h,0bbh,0a7h,0bah,0dah,0a6h,020h,0b7h,0c5h,0bbh,0b2h,0a1h,0a3h,0bfh,0b3h,0b2h	;adc0
	defb 0b3h,0c4h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,0ceh,0deh,0b3h,0bah,0deh,0cch,0b8h,0a6h,020h,0bbh,0bch,0c0h,0deh,0bch	;add8
	defb 0c0h,0a1h,022h,03ah	;adf0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;adf4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;adfa   GOSUB 4000
	defb 000h
l18150_fin:
;     "Vamos a recargar el plutonio. Hace falta una carga por cada viaje. Toma, ponte esto." Doc me dio un traje protector.
l18160:	defw l18160_fin,18160		;ae00   18160
	defb 04dh,053h,024h,0efh,022h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0a6h,020h,0b8h,0d9h,0cfh,0c9h,020h,0bah,0b3h,0cch	;ae04   MS$="_フ゜ルトニウム_ヲ クルマノ コウフ゛ノ ソウテン_ホッハ゜ー_ニ ハメコンタ゛アト、_ト゛ク_ハ ミシ゛タクヲシテ _カメラ_ト ホ゛クニ ハナシタ゛シタ。":
	defb 0deh,0c9h,020h,0bfh,0b3h,0c3h,0ddh,05fh,0ceh,0afh,0cah,0dfh,0b0h,05fh,0c6h,020h,0cah,0d2h,0bah,0ddh,0c0h,0deh,0b1h,0c4h	;ae1c
	defb 0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0d0h,0bch,0deh,0c0h,0b8h,0a6h,0bch,0c3h,020h,05fh,0b6h,0d2h,0d7h,05fh,0c4h,020h	;ae34
	defb 0ceh,0deh,0b8h,0c6h,020h,0cah,0c5h,0bch,0c0h,0deh,0bch,0c0h,0a1h,022h,03ah	;ae4c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ae5b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ae61   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0dch,0c0h,0bch,0cah,020h,0bah,0dah,0b6h,0d7h,020h,032h,035h,0f2h,0bah,0deh,0c9h,020h,0d0h	;ae67   MS$="「ワタシハ コレカラ 25めコ゛ノ ミライヘノタヒ゛ニ シュッハ゜ツスル・・」_ト゛ク_カ゛ イイオワラナイウチニ 1タ゛イノ _ハ゛ン_カ゛ チカツ゛イテキタ。":
	defb 0d7h,0b2h,0cdh,0c9h,0c0h,0cbh,0deh,0c6h,020h,0bch,0adh,0afh,0cah,0dfh,0c2h,0bdh,0d9h,0a5h,0a5h,0a3h,05fh,0c4h,0deh,0b8h	;ae7f
	defb 05fh,0b6h,0deh,020h,0b2h,0b2h,0b5h,0dch,0d7h,0c5h,0b2h,0b3h,0c1h,0c6h,020h,031h,0c0h,0deh,0b2h,0c9h,020h,05fh,0cah,0deh	;ae97
	defb 0ddh,05fh,0b6h,0deh,020h,0c1h,0b6h,0c2h,0deh,0b2h,0c3h,0b7h,0c0h,0a1h,022h,03ah	;aeaf
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aebf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aec5   GOSUB 4000
	defb 000h
l18160_fin:
;     Despues de meter el plutonio en la tolva de la parte de atras, Doc se preparo y nos hablo a la camara y a mi.
;     "Me dispongo a viajar 25 anios hacia el futuro..." No habia acabado de decirlo cuando se acerco una furgoneta.
l18170:	defw l18170_fin,18170		;aecb   18170
	defb 050h,04eh,0efh,00fh,00eh,03ah	;aecf   PN=14:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;aed5   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bch,0cfh,0afh,0c0h,021h,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,020h,0c0h,0c1h,0c0h,0deh	;aedb   MS$="「シマッタ! _テロリスト_ タチタ゛! ヤツラニ ミツカッテシマッタ。 ニケ゛ルンタ゛。」_ト゛ク_ハ ケンシ゛ュウヲ トリタ゛スト _ハ゛ン_ニムカッテ ウトウトシタ。シカシ、_テロリスト_ノ _マシンカ゛ン_ノマエニ _ト゛ク_ハ タオレテシマッタ。":
	defb 021h,020h,0d4h,0c2h,0d7h,0c6h,020h,0d0h,0c2h,0b6h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0c6h,0b9h,0deh,0d9h,0ddh,0c0h	;aef3
	defb 0deh,0a1h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b9h,0ddh,0bch,0deh,0adh,0b3h,0a6h,020h,0c4h,0d8h,0c0h,0deh,0bdh,0c4h	;af0b
	defb 020h,05fh,0cah,0deh,0ddh,05fh,0c6h,0d1h,0b6h,0afh,0c3h,020h,0b3h,0c4h,0b3h,0c4h,0bch,0c0h,0a1h,0bch,0b6h,0bch,0a4h,05fh	;af23
	defb 0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c9h,020h,05fh,0cfh,0bch,0ddh,0b6h,0deh,0ddh,05fh,0c9h,0cfh,0b4h,0c6h,020h,05fh,0c4h,0deh	;af3b
	defb 0b8h,05fh,0cah,020h,0c0h,0b5h,0dah,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;af53
	defb 08dh,020h,00eh,0d0h,007h,03ah	;af62   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;af68   GOSUB 4000
	defb 000h
l18170_fin:
;     "¡Maldita sea! ¡Los terroristas! Nos han encontrado. ¡Huye!" Doc saco una pistola para disparar a la furgoneta, pero cayo ante la ametralladora de los terroristas.
l18180:	defw l18180_fin,18180		;af6e   18180
	defb 050h,04eh,0efh,00fh,00fh,03ah	;af72   PN=15:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;af78   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0cah,0deh,0ddh,05fh,0cah,020h,0ceh,0deh,0b8h,0c9h,0ceh,0b3h,0cdh,020h,0d1h,0b6h,0afh,0c3h	;af7e   MS$="_ハ゛ン_ハ ホ゛クノホウヘ ムカッテ イマニモ シ゛ュウケ゛キ シソウニ チカツ゛イテクル。":
	defb 020h,0b2h,0cfh,0c6h,0d3h,020h,0bch,0deh,0adh,0b3h,0b9h,0deh,0b7h,020h,0bch,0bfh,0b3h,0c6h,020h,0c1h,0b6h,0c2h,0deh,0b2h	;af96
	defb 0c3h,0b8h,0d9h,0a1h,022h,03ah	;afae
	defb 08dh,020h,00eh,0d0h,007h,03ah	;afb4   GOSUB 2000:
	defb 056h,044h,0efh,011h	;afba   VD=0
	defb 000h
l18180_fin:
;     La furgoneta viene hacia mi. Van a disparar en cualquier momento.

; El menu con los terroristas encima: mirar, escuchar el corazon, y hablar o decir, que no le sale la voz
l18190:	defw l18190_fin,18190		;afbf   18190
	defb 08ch,020h,00eh,03ch,000h,03ah	;afc3   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;afc9   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,020h,00eh,04eh,048h,02ch,00eh,070h,017h,02ch,00eh,016h,049h,02ch,00eh,07ah,049h,02ch,00eh	;afcf   ON L GOSUB  18510,6000,18710,18810,18910,6000,6000,19210,19310,6000,19510,5000
	defb 0deh,049h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,00ah,04bh,02ch,00eh,06eh,04bh,02ch,00eh,070h,017h,02ch,00eh	;afe7
	defb 036h,04ch,02ch,00eh,088h,013h	;afff
	defb 000h
l18190_fin:
l18200:	defw l18200_fin,18200		;b006   18200
	defb 089h,020h,00eh,00eh,047h	;b00a   GOTO 18190
	defb 000h
l18200_fin:
l18510:	defw l18510_fin,18510		;b010   18510
	defb 08ch,020h,00eh,04eh,048h,03ah	;b014   RESTORE 18510:
	defb 084h,020h,031h,02ch,05fh,0c4h,0deh,0b8h,05fh,02ch,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh	;b01a   DATA 1,_ト゛ク_,_テロリスト_
	defb 000h
l18510_fin:
;     Doc
;     Terroristas
l18520:	defw l18520_fin,18520		;b02c   18520
	defb 08dh,020h,00eh,064h,000h,03ah	;b030   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,062h,048h,02ch,00eh,06ch,048h	;b036   ON L GOTO  18530,18540
	defb 000h
l18520_fin:
l18530:	defw l18530_fin,18530		;b045   18530
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b8h,0deh,0afh,0c0h,0d8h,0bch,0c3h,0b2h,0d9h,020h,0d3h,0b3h	;b049   MS$="_ト゛ク_ハ ク゛ッタリシテイル モウ シンテ゛シマッタンタ゛ロウカ":
	defb 020h,0bch,0ddh,0c3h,0deh,0bch,0cfh,0afh,0c0h,0ddh,0c0h,0deh,0dbh,0b3h,0b6h,022h,03ah	;b061
	defb 089h,020h,00eh,0d0h,007h	;b072   GOTO 2000
	defb 000h
l18530_fin:
;     Doc esta inmovil. ¿Habra muerto ya?
l18540:	defw l18540_fin,18540		;b078   18540
	defb 04dh,053h,024h,0efh,022h,05fh,0cah,0deh,0ddh,05fh,0c9h,020h,0c3h,0ddh,0bch,0deh,0aeh,0b3h,0b6h,0d7h,020h,0ceh,0deh,0b8h	;b07c   MS$="_ハ゛ン_ノ テンシ゛ョウカラ ホ゛クヲ ウトウト マチカマエテイル。":
	defb 0a6h,020h,0b3h,0c4h,0b3h,0c4h,020h,0cfh,0c1h,0b6h,0cfh,0b4h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b094
	defb 089h,020h,00eh,0d0h,007h	;b0a6   GOTO 2000
	defb 000h
l18540_fin:
;     Esperan asomados al techo de la furgoneta para dispararme.
l18710:	defw l18710_fin,18710		;b0ac   18710
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c6h,020h,0cah,0c5h,0bdh,0c0h,0deh,0b9h,020h,0d1h,0c0h,0deh	;b0b0   MS$="_テロリスト_ニ ハナスタ゛ケ ムタ゛ノ ヨウタ゛ タ゛イイチ コエカ゛ テ゛ナイ。":
	defb 0c9h,020h,0d6h,0b3h,0c0h,0deh,020h,0c0h,0deh,0b2h,0b2h,0c1h,020h,0bah,0b4h,0b6h,0deh,020h,0c3h,0deh,0c5h,0b2h,0a1h,022h	;b0c8
	defb 03ah	;b0e0
	defb 089h,020h,00eh,0d0h,007h	;b0e1   GOTO 2000
	defb 000h
l18710_fin:
;     No parece que sirva de nada hablar con los terroristas. Y ademas no me sale la voz.
l18810:	defw l18810_fin,18810		;b0e7   18810
	defb 04dh,053h,024h,0efh,022h,0c0h,0bdh,0b9h,0a6h,020h,0d6h,0cch,0deh,0c0h,0d2h,020h,0bbh,0b9h,0ceh,0deh,0b3h,0c4h,0bch,0c0h	;b0eb   MS$="タスケヲ ヨフ゛タメ サケホ゛ウトシタカ゛ コエカ゛ セ゛ンセ゛ン テ゛ナイ。":
	defb 0b6h,0deh,020h,0bah,0b4h,0b6h,0deh,020h,0beh,0deh,0ddh,0beh,0deh,0ddh,020h,0c3h,0deh,0c5h,0b2h,0a1h,022h,03ah	;b103
	defb 089h,020h,00eh,0d0h,007h	;b119   GOTO 2000
	defb 000h
l18810_fin:
;     Quise gritar para pedir ayuda, pero no me sale la voz.
l18910:	defw l18910_fin,18910		;b11f   18910
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0cch,0deh,0ddh,0c9h,020h,0bch,0ddh,0bfh,0deh,0b3h,0c9h,020h,0b5h,0c4h,0b6h,0deh,020h	;b123   MS$="シ゛フ゛ンノ シンソ゛ウノ オトカ゛ キコエテクル。":
	defb 0b7h,0bah,0b4h,0c3h,0b8h,0d9h,0a1h,022h,03ah	;b13b
	defb 089h,020h,00eh,0d0h,007h	;b144   GOTO 2000
	defb 000h
l18910_fin:
;     Oigo los latidos de mi corazon.

; Coger la pistola (sin balas), la camara (VD = 1) o el monopatin, si lo traia
l19210:	defw l19210_fin,19210		;b14a   19210
	defb 08ch,020h,00eh,00ah,04bh,03ah	;b14e   RESTORE 19210:
	defb 084h,020h,032h,02ch,05fh,0cbh,0dfh,0bdh,0c4h,0d9h,05fh,02ch,05fh,0cbh,0deh,0c3h,0deh,0b5h,0b6h,0d2h,0d7h,05fh,02ch,05fh	;b154   DATA 2,_ヒ゜ストル_,_ヒ゛テ゛オカメラ_,_スケートホ゛ート゛_
	defb 0bdh,0b9h,0b0h,0c4h,0ceh,0deh,0b0h,0c4h,0deh,05fh	;b16c
	defb 000h
l19210_fin:
;     Pistola
;     Camara de video
;     Monopatin
l19220:	defw l19220_fin,19220		;b177   19220
	defb 08dh,020h,00eh,064h,000h,03ah	;b17b   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,01eh,04bh,02ch,00eh,028h,04bh,02ch,00eh,032h,04bh	;b181   ON L GOTO  19230,19240,19250
	defb 000h
l19220_fin:
l19230:	defw l19230_fin,19230		;b194   19230
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,05fh,0cbh,0dfh,0bdh,0c4h,0d9h,05fh,0b6h,0deh,020h,0bah,0dbh	;b198   MS$="_ト゛ク_ノ _ヒ゜ストル_カ゛ コロカ゛ッテイル! ホ゛クハ ソレヲ ヒロッテ ウトウトシタカ゛、タマカ゛ テ゛ナイ。 シカタナク マタナケ゛ステテシマッタ。":
	defb 0b6h,0deh,0afh,0c3h,0b2h,0d9h,021h,020h,0ceh,0deh,0b8h,0cah,020h,0bfh,0dah,0a6h,020h,0cbh,0dbh,0afh,0c3h,020h,0b3h,0c4h	;b1b0
	defb 0b3h,0c4h,0bch,0c0h,0b6h,0deh,0a4h,0c0h,0cfh,0b6h,0deh,020h,0c3h,0deh,0c5h,0b2h,0a1h,020h,0bch,0b6h,0c0h,0c5h,0b8h,020h	;b1c8
	defb 0cfh,0c0h,0c5h,0b9h,0deh,0bdh,0c3h,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;b1e0
	defb 089h,020h,00eh,0d0h,007h	;b1ef   GOTO 2000
	defb 000h
l19230_fin:
;     ¡La pistola de Doc esta en el suelo! La cogi para disparar, pero no tiene balas. Tuve que tirarla otra vez.
l19240:	defw l19240_fin,19240		;b1f5   19240
	defb 04dh,053h,024h,0efh,022h,0c0h,0b2h,0beh,0c2h,0c5h,020h,0b7h,0dbh,0b8h,0c0h,0deh,0a1h,020h,0ceh,0deh,0b8h,0cah,020h,0b5h	;b1f9   MS$="タイセツナ キロクタ゛。 ホ゛クハ オトサナイヨウ シッカリ カカエタ。":
	defb 0c4h,0bbh,0c5h,0b2h,0d6h,0b3h,020h,0bch,0afh,0b6h,0d8h,020h,0b6h,0b6h,0b4h,0c0h,0a1h,022h,03ah	;b211
	defb 056h,044h,0efh,012h,03ah	;b224   VD=1:
	defb 089h,020h,00eh,0d0h,007h	;b229   GOTO 2000
	defb 000h
l19240_fin:
;     Es una grabacion importante. La agarre bien para que no se me cayera.
l19250:	defw l19250_fin,19250		;b22f   19250
	defb 08bh,020h,04dh,04fh,054h,028h,017h,029h,020h,0dah	;b233   IF MOT(6) THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0bdh,0b9h,0ceh,0deh,0b0h,05fh,0c3h,0deh,020h,0c6h,0b9h,0deh,0d6h,0b3h,021h,020h,0c4h	;b23d    MS$="_スケホ゛ー_テ゛ ニケ゛ヨウ! トオモッタンタ゛カ゛、 _テロリスト_ノ_ハ゛ン_ノムコウニ オキッハ゜ナシテ゛ トリニイケソウモナイ。":
	defb 0b5h,0d3h,0afh,0c0h,0ddh,0c0h,0deh,0b6h,0deh,0a4h,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c9h,05fh,0cah,0deh,0ddh,05fh	;b255
	defb 0c9h,0d1h,0bah,0b3h,0c6h,020h,0b5h,0b7h,0afh,0cah,0dfh,0c5h,0bch,0c3h,0deh,020h,0c4h,0d8h,0c6h,0b2h,0b9h,0bfh,0b3h,0d3h	;b26d
	defb 0c5h,0b2h,0a1h,022h,03ah	;b285
	defb 089h,020h,020h,00eh,0d0h,007h,020h	;b28a   GOTO  2000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,05fh,0bdh,0b9h,0b0h,0c4h,0a5h,0ceh,0deh,0b0h,0c4h,0deh,05fh,0cah,020h,0b2h,0b4h	;b291   ELSE MS$="_スケート・ホ゛ート゛_ハ イエニ オキワスレテ キタンタ゛。":
	defb 0c6h,020h,0b5h,0b7h,0dch,0bdh,0dah,0c3h,020h,0b7h,0c0h,0ddh,0c0h,0deh,0a1h,022h,03ah	;b2a9
	defb 089h,020h,00eh,0d0h,007h	;b2ba   GOTO 2000
	defb 000h
l19250_fin:
;     ¡Escapemos en el monopatin! Eso pense, pero me lo he dejado al otro lado de la furgoneta de los terroristas y no hay forma de ir a por el.
;     El monopatin me lo he dejado en casa.

; Adonde ir: el DeLorean es la unica salida
l19310:	defw l19310_fin,19310		;b2c0   19310
	defb 08ch,020h,00eh,06eh,04bh,03ah	;b2c4   RESTORE 19310:
	defb 084h,020h,033h,02ch,05fh,0c4h,0deh,0b8h,05fh,0c9h,05fh,0cah,0deh,0ddh,05fh,02ch,05fh,0c4h,0deh,0b8h,05fh,0c9h,0c4h,0bah	;b2ca   DATA 3,_ト゛ク_ノ_ハ゛ン_,_ト゛ク_ノトコロ,_テ゛ロリアン_,ハシル
	defb 0dbh,02ch,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,02ch,0cah,0bch,0d9h	;b2e2
	defb 000h
l19310_fin:
;     Furgoneta de Doc
;     Donde esta Doc
;     DeLorean
;     Correr
l19320:	defw l19320_fin,19320		;b2f1   19320
	defb 08dh,020h,00eh,064h,000h,03ah	;b2f5   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,082h,04bh,02ch,00eh,08ch,04bh,02ch,00eh,096h,04bh,02ch,00eh,0a0h,04bh	;b2fb   ON L GOTO  19330,19340,19350,19360
	defb 000h
l19320_fin:
l19330:	defw l19330_fin,19330		;b312   19330
	defb 04dh,053h,024h,0efh,022h,05fh,0cah,0deh,0ddh,05fh,0c9h,0b6h,0b9h,0deh,0c6h,020h,0b6h,0b8h,0dah,0c0h,0b6h,0deh,0a4h,0bah	;b316   MS$="_ハ゛ン_ノカケ゛ニ カクレタカ゛、コノママテ゛ハ スク゛ニ ミツカッテシマウ。":
	defb 0c9h,0cfh,0cfh,0c3h,0deh,0cah,020h,0bdh,0b8h,0deh,0c6h,020h,0d0h,0c2h,0b6h,0afh,0c3h,0bch,0cfh,0b3h,0a1h,022h,03ah	;b32e
	defb 089h,020h,020h,00eh,0d0h,007h	;b345   GOTO  2000
	defb 000h
l19330_fin:
;     Me escondi detras de la furgoneta, pero asi me van a encontrar enseguida.
l19340:	defw l19340_fin,19340		;b34c   19340
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b8h,0deh,0afh,0c0h,0d8h,0bch,0c3h,0b2h,0d9h,020h,0c3h,0c9h	;b350   MS$="_ト゛ク_ハ ク゛ッタリシテイル テノ ホト゛コシヨウモ ナイ。":
	defb 020h,0ceh,0c4h,0deh,0bah,0bch,0d6h,0b3h,0d3h,020h,0c5h,0b2h,0a1h,022h,03ah	;b368
	defb 089h,020h,020h,00eh,0d0h,007h	;b377   GOTO  2000
	defb 000h
l19340_fin:
;     Doc esta inmovil. Ya no se puede hacer nada por el.
l19350:	defw l19350_fin,19350		;b37e   19350
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c6h,020h,0b6h,0b9h,0bah,0d0h	;b382   MS$="ホ゛クハ _テ゛ロリアン_ニ カケコミ、クルマヲ ハッシン サセタ!":
	defb 0a4h,0b8h,0d9h,0cfh,0a6h,020h,0cah,0afh,0bch,0ddh,020h,0bbh,0beh,0c0h,021h,022h,03ah	;b39a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b3ab   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b3b1   GOSUB 4000:
	defb 08eh,020h,00eh,020h,04eh	;b3b7   RETURN 20000
	defb 000h
l19350_fin:
;     ¡Me meti en el DeLorean y arranque!
l19360:	defw l19360_fin,19360		;b3bd   19360
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,0cah,0bch,0afh,0c3h,020h,0c6h,0b9h,0deh,0d6h,0b3h,0c4h,0bch,0c0h,0a1h	;b3c1   MS$="ホ゛クハ、ハシッテ ニケ゛ヨウトシタ。 シカシ、アイテハ クルマタ゛。アットイウマニ マエニ マワリコマレタ。":
	defb 020h,0bch,0b6h,0bch,0a4h,0b1h,0b2h,0c3h,0cah,020h,0b8h,0d9h,0cfh,0c0h,0deh,0a1h,0b1h,0afh,0c4h,0b2h,0b3h,0cfh,0c6h,020h	;b3d9
	defb 0cfh,0b4h,0c6h,020h,0cfh,0dch,0d8h,0bah,0cfh,0dah,0c0h,0a1h,022h,03ah	;b3f1
	defb 089h,020h,00eh,0d0h,007h	;b3ff   GOTO 2000
	defb 000h
l19360_fin:
;     Intente huir corriendo, pero ellos van en coche. En un visto y no visto me cortaron el paso.

; Rendirse: se acaba
l19510:	defw l19510_fin,19510		;b405   19510
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bdh,0cdh,0deh,0c3h,0a6h,020h,0b1h,0b7h,0d7h,0d2h,0c3h,020h,0c3h,0a6h	;b409   MS$="ホ゛クハ スヘ゛テヲ アキラメテ テヲアケ゛テ テ゛テイッタ。 _テロリス_トタチハソンナ ホ゛クヲ ユルシハ シナカッタ。 キカンシ゛ュウカ゛ ヒヲ フイタ・・・":
	defb 0b1h,0b9h,0deh,0c3h,020h,0c3h,0deh,0c3h,0b2h,0afh,0c0h,0a1h,020h,05fh,0c3h,0dbh,0d8h,0bdh,05fh,0c4h,0c0h,0c1h,0cah,0bfh	;b421
	defb 0ddh,0c5h,020h,0ceh,0deh,0b8h,0a6h,020h,0d5h,0d9h,0bch,0cah,020h,0bch,0c5h,0b6h,0afh,0c0h,0a1h,020h,0b7h,0b6h,0ddh,0bch	;b439
	defb 0deh,0adh,0b3h,0b6h,0deh,020h,0cbh,0a6h,020h,0cch,0b2h,0c0h,0a5h,0a5h,0a5h,022h,03ah	;b451
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b462   GOSUB 2000:
	defb 08dh,020h,020h,00eh,0a0h,00fh,03ah	;b468   GOSUB  4000:
	defb 08eh,020h,00eh,040h,09ch	;b46f   RETURN 40000
	defb 000h
l19510_fin:
;     Me rendi y sali con las manos en alto. Pero los terroristas no tuvieron piedad de mi. La ametralladora abrio fuego...

; ESCENA 9, la huida a 140 km/h (PIC10)
l20000:	defw l20000_fin,20000		;b475   20000
	defb 03ah,08fh,0e6h	;b479   '
	defb 000h
l20000_fin:
l20010:	defw l20010_fin,20010		;b47d   20010
	defb 053h,043h,0efh,01ah,03ah	;b481   SC=9:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b486   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,00ah,03ah	;b48c   PN=10:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b492   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b1h,0dch,0c3h,0c3h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c6h,020h,0c4h,0cbh,0deh,0bah	;b498   MS$="アワテテ _テ゛ロリアン_ニ トヒ゛コミ、_キ゛ヤ_ヲ イレ _アクセル_ヲ フンタ゛。 _クルマ_ハ モノスコ゛イ カソクリョクテ゛ ハシリタ゛シタ。":
	defb 0d0h,0a4h,05fh,0b7h,0deh,0d4h,05fh,0a6h,020h,0b2h,0dah,020h,05fh,0b1h,0b8h,0beh,0d9h,05fh,0a6h,020h,0cch,0ddh,0c0h,0deh	;b4b0
	defb 0a1h,020h,05fh,0b8h,0d9h,0cfh,05fh,0cah,020h,0d3h,0c9h,0bdh,0bah,0deh,0b2h,020h,0b6h,0bfh,0b8h,0d8h,0aeh,0b8h,0c3h,0deh	;b4c8
	defb 020h,0cah,0bch,0d8h,0c0h,0deh,0bch,0c0h,0a1h,022h,03ah	;b4e0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b4eb   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b4f1   GOSUB 4000
	defb 000h
l20010_fin:
;     Me meti a toda prisa en el DeLorean, puse una marcha y pise el acelerador. El coche salio disparado con una aceleracion increible.
l20020:	defw l20020_fin,20020		;b4f7   20020
	defb 04dh,053h,024h,0efh,022h,0b3h,0bch,0dbh,0b6h,0d7h,0cah,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c0h,0c1h,0c9h,020h,05fh	;b4fb   MS$="ウシロカラハ _テロリスト_タチノ _ハ゛ン_カ゛ セマッテクル。 _ハ゛ックミラー_コ゛シニ ミルト ヤツラハ _ハ゛ス゛ーカ_ホウミタイナモノマテ゛ モチタ゛シテキタ。":
	defb 0cah,0deh,0ddh,05fh,0b6h,0deh,020h,0beh,0cfh,0afh,0c3h,0b8h,0d9h,0a1h,020h,05fh,0cah,0deh,0afh,0b8h,0d0h,0d7h,0b0h,05fh	;b513
	defb 0bah,0deh,0bch,0c6h,020h,0d0h,0d9h,0c4h,020h,0d4h,0c2h,0d7h,0cah,020h,05fh,0cah,0deh,0bdh,0deh,0b0h,0b6h,05fh,0ceh,0b3h	;b52b
	defb 0d0h,0c0h,0b2h,0c5h,0d3h,0c9h,0cfh,0c3h,0deh,020h,0d3h,0c1h,0c0h,0deh,0bch,0c3h,0b7h,0c0h,0a1h,022h,03ah	;b543
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b558   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b55e   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bah,0c9h,0cfh,0cfh,0c3h,0deh,0cah,020h,0d4h,0d7h,0dah,0d9h,021h,020h,0ceh,0deh,0b8h,0cah,020h	;b564   MS$="コノママテ゛ハ ヤラレル! ホ゛クハ オモイキリ カソク シタ。":
	defb 0b5h,0d3h,0b2h,0b7h,0d8h,020h,0b6h,0bfh,0b8h,020h,0bch,0c0h,0a1h,022h,03ah	;b57c
	defb 08dh,020h,00eh,0d0h,007h	;b58b   GOSUB 2000
	defb 000h
l20020_fin:
;     La furgoneta de los terroristas me pisa los talones. Por el retrovisor vi que hasta habian sacado una especie de bazuca.
;     ¡Si sigo asi me matan! Acelere todo lo que pude.
l20030:	defw l20030_fin,20030		;b591   20030
	defb 04dh,053h,024h,0efh,022h,05fh,0bdh,0cbh,0dfh,0b0h,0c4h,0deh,0d2h,0b0h,0c0h,0b0h,05fh,0b6h,0deh,020h,031h,034h,030h,04bh	;b595   MS$="_スヒ゜ート゛メーター_カ゛ 140Km/hニ タッシタトタン マワリノ ケシキカ゛トツセ゛ン カワッテ シマッタ。":
	defb 06dh,02fh,068h,0c6h,020h,0c0h,0afh,0bch,0c0h,0c4h,0c0h,0ddh,020h,0cfh,0dch,0d8h,0c9h,020h,0b9h,0bch,0b7h,0b6h,0deh,0c4h	;b5ad
	defb 0c2h,0beh,0deh,0ddh,020h,0b6h,0dch,0afh,0c3h,020h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;b5c5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b5d6   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b5dc   GOSUB 4000
	defb 000h
l20030_fin:
;     En cuanto el velocimetro llego a 140 km/h, el paisaje cambio de repente.

; ESCENA 10, el granero (PIC16)
l20100:	defw l20100_fin,20100		;b5e2   20100
	defb 03ah,08fh,0e6h	;b5e6   '
	defb 000h
l20100_fin:
l20110:	defw l20110_fin,20110		;b5ea   20110
	defb 053h,043h,0efh,00fh,00ah,03ah	;b5ee   SC=10:
	defb 050h,04eh,0efh,00fh,010h,03ah	;b5f4   PN=16:
	defb 08dh,020h,020h,00eh,0e8h,003h,03ah	;b5fa   GOSUB  1000:
	defb 04dh,053h,024h,0efh,022h,0c5h,0c6h,0b6h,0c6h,020h,0cch,0deh,0c2h,0b6h,0afh,0c0h,020h,0d6h,0b3h,0c3h,0deh,0a4h,0b1h,0dch	;b601   MS$="ナニカニ フ゛ツカッタ ヨウテ゛、アワテテ _フ゛レーキ_ヲ フンタ゛カ゛ マニアワナカッタ。 キカ゛ツクト ナヤノ ナカタ゛ッタ。":
	defb 0c3h,0c3h,020h,05fh,0cch,0deh,0dah,0b0h,0b7h,05fh,0a6h,020h,0cch,0ddh,0c0h,0deh,0b6h,0deh,020h,0cfh,0c6h,0b1h,0dch,0c5h	;b619
	defb 0b6h,0afh,0c0h,0a1h,020h,0b7h,0b6h,0deh,0c2h,0b8h,0c4h,020h,0c5h,0d4h,0c9h,020h,0c5h,0b6h,0c0h,0deh,0afh,0c0h,0a1h,022h	;b631
	defb 03ah	;b649
	defb 08dh,020h,020h,00eh,0d0h,007h,03ah	;b64a   GOSUB  2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b651   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bch,0cah,0deh,0d7h,0b8h,0bdh,0d9h,0c4h,020h,0cbh,0c4h,0b6h,0deh,020h,0c1h,0b6h,0c2h,0deh,0b2h	;b657   MS$="シハ゛ラクスルト ヒトカ゛ チカツ゛イテクル。 シキリニ ナニカ サケンテ゛イルミタイタ゛。 トリアエス゛ クルマカラ オリテミタ。":
	defb 0c3h,0b8h,0d9h,0a1h,020h,0bch,0b7h,0d8h,0c6h,020h,0c5h,0c6h,0b6h,020h,0bbh,0b9h,0ddh,0c3h,0deh,0b2h,0d9h,0d0h,0c0h,0b2h	;b66f
	defb 0c0h,0deh,0a1h,020h,0c4h,0d8h,0b1h,0b4h,0bdh,0deh,020h,0b8h,0d9h,0cfh,0b6h,0d7h,020h,0b5h,0d8h,0c3h,0d0h,0c0h,0a1h,022h	;b687
	defb 03ah	;b69f
	defb 08dh,020h,00eh,0d0h,007h	;b6a0   GOSUB 2000
	defb 000h
l20110_fin:
;     Parece que choque contra algo. Pise el freno, pero ya era tarde. Cuando me quise dar cuenta estaba dentro de un granero.
;     Al rato se acerca gente. No paran de gritar algo. De momento baje del coche.
l20120:	defw l20120_fin,20120		;b6a6   20120
	defb 08ch,020h,00eh,03ch,000h,03ah	;b6aa   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;b6b0   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0f2h,04eh,02ch,00eh,070h,017h,02ch,00eh,0bah,04fh,02ch,00eh,070h,017h,02ch,00eh,082h	;b6b6   ON L GOSUB 20210,6000,20410,6000,20610,20710,6000,6000,21010,6000,6000,5000
	defb 050h,02ch,00eh,0e6h,050h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,012h,052h,02ch,00eh,070h,017h,02ch,00eh,070h	;b6ce
	defb 017h,02ch,00eh,088h,013h	;b6e6
	defb 000h
l20120_fin:
l20130:	defw l20130_fin,20130		;b6ec   20130
	defb 089h,020h,00eh,098h,04eh	;b6f0   GOTO 20120
	defb 000h
l20130_fin:

; Mirar, hablar, escuchar y preguntar: lo toman por un zombi del espacio
l20210:	defw l20210_fin,20210		;b6f6   20210
	defb 08ch,020h,00eh,0f2h,04eh,03ah	;b6fa   RESTORE 20210:
	defb 084h,020h,032h,02ch,0cbh,0c4h,02ch,0cfh,0dch,0d8h,02ch,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh	;b700   DATA 2,ヒト,マワリ,_テ゛ロリアン_
	defb 000h
l20210_fin:
;     Gente
;     Alrededores
;     DeLorean
l20220:	defw l20220_fin,20220		;b714   20220
	defb 08dh,020h,00eh,064h,000h,03ah	;b718   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,006h,04fh,02ch,00eh,010h,04fh,02ch,00eh,01ah,04fh	;b71e   ON L GOTO 20230,20240,20250
	defb 000h
l20220_fin:
l20230:	defw l20230_fin,20230		;b730   20230
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b1h,05fh,0c9h,020h,0c4h,0bah,0dbh,0c6h,0cah,020h,033h,02ch,034h,0c6h,0ddh,0c9h	;b734   MS$="_ト゛ア_ノ トコロニハ 3,4ニンノ ヒトカケ゛カ゛ タッテイテ、ソノヒトリハ _ライフル_ヲ カマエテイル。":
	defb 020h,0cbh,0c4h,0b6h,0b9h,0deh,0b6h,0deh,020h,0c0h,0afh,0c3h,0b2h,0c3h,0a4h,0bfh,0c9h,0cbh,0c4h,0d8h,0cah,020h,05fh,0d7h	;b74c
	defb 0b2h,0cch,0d9h,05fh,0a6h,020h,0b6h,0cfh,0b4h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b764
	defb 089h,020h,00eh,0d0h,007h	;b773   GOTO 2000
	defb 000h
l20230_fin:
;     En la puerta hay tres o cuatro siluetas, y una de ellas apunta con un rifle.
l20240:	defw l20240_fin,20240		;b779   20240
	defb 04dh,053h,024h,0efh,022h,0bah,0bah,0cah,020h,0b3h,0bch,0bah,0deh,0d4h,0c9h,020h,0d6h,0b3h,0c0h,0deh,0a1h,022h,03ah	;b77d   MS$="ココハ ウシコ゛ヤノ ヨウタ゛。":
	defb 089h,020h,020h,00eh,0d0h,007h	;b794   GOTO  2000
	defb 000h
l20240_fin:
;     Parece un establo.
l20250:	defw l20250_fin,20250		;b79b   20250
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0cah,020h,0c5h,0d4h,0c9h,020h,0b6h,0cdh,0deh,0a6h,020h	;b79f   MS$="_テ゛ロリアン_ハ ナヤノ カヘ゛ヲ フ゛チヤフ゛ッテモ ヒ゛クトモ シナイ。":
	defb 0cch,0deh,0c1h,0d4h,0cch,0deh,0afh,0c3h,0d3h,020h,0cbh,0deh,0b8h,0c4h,0d3h,020h,0bch,0c5h,0b2h,0a1h,022h,03ah	;b7b7
	defb 089h,020h,00eh,0d0h,007h	;b7cd   GOTO 2000
	defb 000h
l20250_fin:
;     El DeLorean ha atravesado la pared del granero y no tiene ni un rasgunio.
l20410:	defw l20410_fin,20410		;b7d3   20410
	defb 04dh,053h,024h,0efh,022h,0a2h,0c5h,0d4h,0a6h,020h,0bah,0dch,0bch,0c3h,0bch,0cfh,0afh,0c3h,020h,0bah,0deh,0d2h,0ddh,0c5h	;b7d7   MS$="「ナヤヲ コワシテシマッテ コ゛メンナサイ・・・」ト ハナシカケルト チチオヤラシイオトコカ゛ _ライフル_ヲ ムケテ ウッテキタ。":
	defb 0bbh,0b2h,0a5h,0a5h,0a5h,0a3h,0c4h,020h,0cah,0c5h,0bch,0b6h,0b9h,0d9h,0c4h,020h,0c1h,0c1h,0b5h,0d4h,0d7h,0bch,0b2h,0b5h	;b7ef
	defb 0c4h,0bah,0b6h,0deh,020h,05fh,0d7h,0b2h,0cch,0d9h,05fh,0a6h,020h,0d1h,0b9h,0c3h,020h,0b3h,0afh,0c3h,0b7h,0c0h,0a1h,022h	;b807
	defb 03ah	;b81f
	defb 089h,020h,020h,00eh,0d0h,007h	;b820   GOTO  2000
	defb 000h
l20410_fin:
;     "Perdon por haberles roto el granero..." En cuanto lo dije, el que parecia el padre me apunto con el rifle y disparo.
l20610:	defw l20610_fin,20610		;b827   20610
	defb 04dh,053h,024h,0efh,022h,0bah,0c4h,0deh,0d3h,0b6h,0deh,020h,0bbh,0b9h,0ddh,0c0h,0deh,0a1h,022h,03ah	;b82b   MS$="コト゛モカ゛ サケンタ゛。":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b83f   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c4h,0b3h,0c1h,0ach,0ddh,020h,05fh,0bdh,0cdh,0dfh,0b0h,0bdh,0a5h,0bfh,0deh,0ddh,0cbh,0deh	;b845   MS$="「トウチャン _スヘ゜ース・ソ゛ンヒ゛ー_タ゛!!」":
	defb 0b0h,05fh,0c0h,0deh,021h,021h,0a3h,022h,03ah	;b85d
	defb 089h,020h,00eh,0d0h,007h	;b866   GOTO 2000
	defb 000h
l20610_fin:
;     Un ninio grito.
;     "¡Papa, es un zombi del espacio!"
l20710:	defw l20710_fin,20710		;b86c   20710
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0bah,0cah,020h,0c4h,0deh,0bah,0c3h,0deh,0bdh,0b6h,03fh,0a3h,0c0h,0bdh,0deh,0c8h,0c0h	;b870   MS$="「ココハ ト゛コテ゛スカ?」タス゛ネタトタン、_ライフル_テ゛ ウタレソウニナッタ。":
	defb 0c4h,0c0h,0ddh,0a4h,05fh,0d7h,0b2h,0cch,0d9h,05fh,0c3h,0deh,020h,0b3h,0c0h,0dah,0bfh,0b3h,0c6h,0c5h,0afh,0c0h,0a1h,022h	;b888
	defb 03ah	;b8a0
	defb 089h,020h,00eh,0d0h,007h	;b8a1   GOTO 2000
	defb 000h
l20710_fin:
;     "¿Donde estoy?" En cuanto lo pregunte, casi me pegan un tiro.

; Salir: andando no, corriendo no; en el coche
l21010:	defw l21010_fin,21010		;b8a7   21010
	defb 08ch,020h,00eh,012h,052h,03ah	;b8ab   RESTORE 21010:
	defb 084h,020h,032h,02ch,0b1h,0d9h,0b2h,0c3h,02ch,0cah,0bch,0afh,0c3h,02ch,0b8h,0d9h,0cfh,0c6h,0c9h,0afh,0c3h	;b8b1   DATA 2,アルイテ,ハシッテ,クルマニノッテ
	defb 000h
l21010_fin:
;     Andando
;     Corriendo
;     En el coche
l21020:	defw l21020_fin,21020		;b8c7   21020
	defb 08dh,020h,00eh,064h,000h,03ah	;b8cb   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,026h,052h,02ch,00eh,030h,052h,02ch,00eh,03ah,052h	;b8d1   ON L GOTO  21030,21040,21050
	defb 000h
l21020_fin:
l21030:	defw l21030_fin,21030		;b8e4   21030
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,020h,0b1h,0d9h,0b2h,0c3h,0c5h,0d4h,0a6h,020h,0c3h,0deh,0d6h,0b3h,0c4h	;b8e8   MS$="ホ゛クハ、 アルイテナヤヲ テ゛ヨウトシタカ゛、ノウフハ _ライフル_テ゛ ネラッテイル。 アワテテ ニケ゛モト゛ッタ。":
	defb 0bch,0c0h,0b6h,0deh,0a4h,0c9h,0b3h,0cch,0cah,020h,05fh,0d7h,0b2h,0cch,0d9h,05fh,0c3h,0deh,020h,0c8h,0d7h,0afh,0c3h,0b2h	;b900
	defb 0d9h,0a1h,020h,0b1h,0dch,0c3h,0c3h,020h,0c6h,0b9h,0deh,0d3h,0c4h,0deh,0afh,0c0h,0a1h,022h,03ah	;b918
	defb 089h,020h,020h,00eh,0d0h,007h	;b92b   GOTO  2000
	defb 000h
l21030_fin:
;     Intente salir andando del granero, pero el granjero me apunta con el rifle. Volvi atras corriendo.
l21040:	defw l21040_fin,21040		;b932   21040
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0cah,0bch,0afh,0c0h,0a1h,020h,0bch,0b6h,0bch,0a4h,0ceh,0deh,0b3h,0bah	;b936   MS$="ホ゛クハ ハシッタ。 シカシ、ホ゛ウコ゛フクカ゛ オモクテ コロンテ゛シマッタ。":
	defb 0deh,0cch,0b8h,0b6h,0deh,020h,0b5h,0d3h,0b8h,0c3h,020h,0bah,0dbh,0ddh,0c3h,0deh,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;b94e
	defb 089h,020h,020h,00eh,0d0h,007h	;b965   GOTO  2000
	defb 000h
l21040_fin:
;     Eche a correr, pero el traje protector pesa tanto que me cai.
l21050:	defw l21050_fin,21050		;b96c   21050
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0cah,020h,0c5h,0d4h,0a6h,020h,0cch,0c0h,0c0h,0cbh,0deh	;b970   MS$="_テ゛ロリアン_ハ ナヤヲ フタタヒ゛ ツキヤフ゛リ マツノ ナエキ゛ヲ 1ホ゜ンタオシテ シ゛ャリミチヘ テ゛タ。 ウシロテ゛ シ゛ュウセイカ゛ トオサ゛カッテイク。":
	defb 020h,0c2h,0b7h,0d4h,0cch,0deh,0d8h,020h,0cfh,0c2h,0c9h,020h,0c5h,0b4h,0b7h,0deh,0a6h,020h,031h,0ceh,0dfh,0ddh,0c0h,0b5h	;b988
	defb 0bch,0c3h,020h,0bch,0deh,0ach,0d8h,0d0h,0c1h,0cdh,020h,0c3h,0deh,0c0h,0a1h,020h,0b3h,0bch,0dbh,0c3h,0deh,020h,0bch,0deh	;b9a0
	defb 0adh,0b3h,0beh,0b2h,0b6h,0deh,020h,0c4h,0b5h,0bbh,0deh,0b6h,0afh,0c3h,0b2h,0b8h,0a1h,022h,03ah	;b9b8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b9cb   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b9d1   GOSUB 4000:
	defb 08eh,020h,00eh,006h,054h	;b9d7   RETURN 21510
	defb 000h
l21050_fin:
;     El DeLorean volvio a atravesar la pared, derribo un pino joven y salio a un camino de grava. Los disparos se van quedando atras.

; ESCENA 11, el solar donde estara su casa (PIC17): mirar, escuchar (se acabo el plutonio) e ir al pueblo
l21500:	defw l21500_fin,21500		;b9dd   21500
	defb 03ah,08fh,0e6h	;b9e1   '
	defb 000h
l21500_fin:
l21510:	defw l21510_fin,21510		;b9e5   21510
	defb 053h,043h,0efh,00fh,00bh,03ah	;b9e9   SC=11:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b9ef   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,011h,03ah	;b9f5   PN=17:
	defb 08dh,020h,020h,00eh,0e8h,003h,03ah	;b9fb   GOSUB  1000:
	defb 04dh,053h,024h,0efh,022h,0cch,0bch,0b7h,0deh,0c5h,020h,0cch,0b3h,0b9h,0b2h,0b6h,0deh,020h,0cbh,0dbh,0b6h,0deh,0afh,0c3h	;ba02   MS$="フシキ゛ナ フウケイカ゛ ヒロカ゛ッテイタ。 ソコハ タシカニ シ゛フ゛ンノ ウチノアッタトコロナノニ イエナト゛ イッケンモナイ。 カワリニ`_ライアン_ フ゛ンシ゛ョウチ`ト カカレタ カンハ゛ンカ゛ タッテイルタ゛ケタ゛":
	defb 0b2h,0c0h,0a1h,020h,0bfh,0bah,0cah,020h,0c0h,0bch,0b6h,0c6h,020h,0bch,0deh,0cch,0deh,0ddh,0c9h,020h,0b3h,0c1h,0c9h,0b1h	;ba1a
	defb 0afh,0c0h,0c4h,0bah,0dbh,0c5h,0c9h,0c6h,020h,0b2h,0b4h,0c5h,0c4h,0deh,020h,0b2h,0afh,0b9h,0ddh,0d3h,0c5h,0b2h,0a1h,020h	;ba32
	defb 0b6h,0dch,0d8h,0c6h,060h,05fh,0d7h,0b2h,0b1h,0ddh,05fh,020h,0cch,0deh,0ddh,0bch,0deh,0aeh,0b3h,0c1h,060h,0c4h,020h,0b6h	;ba4a
	defb 0b6h,0dah,0c0h,020h,0b6h,0ddh,0cah,0deh,0ddh,0b6h,0deh,020h,0c0h,0afh,0c3h,0b2h,0d9h,0c0h,0deh,0b9h,0c0h,0deh,022h,03ah	;ba62
	defb 08dh,020h,020h,00eh,0d0h,007h	;ba7a   GOSUB  2000
	defb 000h
l21510_fin:
;     Ante mi se extendia un paisaje extranio. Este es el sitio donde estaba mi casa, no hay duda, pero no hay ni una sola vivienda. En su lugar solo hay un cartel: "Urbanizacion Lyon".
l21520:	defw l21520_fin,21520		;ba81   21520
	defb 08ch,020h,00eh,03ch,000h,03ah	;ba85   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;ba8b   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,06ah,054h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0fah	;ba91   ON L GOSUB 21610,6000,6000,6000,22010,6000,6000,6000,22410,6000,6000,5000
	defb 055h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,08ah,057h,02ch,00eh,070h,017h,02ch,00eh,070h	;baa9
	defb 017h,02ch,00eh,088h,013h	;bac1
	defb 000h
l21520_fin:
l21530:	defw l21530_fin,21530		;bac7   21530
	defb 089h,020h,00eh,010h,054h	;bacb   GOTO 21520
	defb 000h
l21530_fin:
l21610:	defw l21610_fin,21610		;bad1   21610
	defb 08ch,020h,00eh,06ah,054h,03ah	;bad5   RESTORE 21610:
	defb 084h,020h,032h,02ch,05fh,0b2h,0ddh,0cah,0dfh,0c8h,05fh,02ch,0cfh,0dch,0d8h,02ch,0b6h,0ddh,0cah,0deh,0ddh	;badb   DATA 2,_インハ゜ネ_,マワリ,カンハ゛ン
	defb 000h
l21610_fin:
;     Salpicadero
;     Alrededores
;     Cartel
l21620:	defw l21620_fin,21620		;baf1   21620
	defb 08dh,020h,00eh,064h,000h,03ah	;baf5   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,07eh,054h,02ch,00eh,088h,054h,02ch,00eh,092h,054h	;bafb   ON L GOTO 21630,21640,21650
	defb 000h
l21620_fin:
l21630:	defw l21630_fin,21630		;bb0d   21630
	defb 04dh,053h,024h,0efh,022h,05fh,0b2h,0ddh,0bdh,0c4h,0d9h,0d2h,0ddh,0c4h,0a5h,0cah,0dfh,0c8h,0d9h,05fh,0c9h,020h,0d6h,0bah	;bb11   MS$="_インストルメント・ハ゜ネル_ノ ヨコノ _テ゛シ゛タルカウンター_ハ 1955め11も 5やト ヒョウシ゛シテイル!":
	defb 0c9h,020h,05fh,0c3h,0deh,0bch,0deh,0c0h,0d9h,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,0cah,020h,031h,039h,035h,035h,0f2h,031h,031h	;bb29
	defb 0f3h,020h,035h,0f4h,0c4h,020h,0cbh,0aeh,0b3h,0bch,0deh,0bch,0c3h,0b2h,0d9h,021h,022h,03ah	;bb41
	defb 089h,020h,00eh,0d0h,007h	;bb53   GOTO 2000
	defb 000h
l21630_fin:
;     ¡El contador digital del salpicadero marca el 5 de noviembre de 1955!
l21640:	defw l21640_fin,21640		;bb59   21640
	defb 04dh,053h,024h,0efh,022h,0cbh,0dbh,0b2h,020h,0b1h,0b7h,0c1h,0c6h,020h,0b6h,0ddh,0cah,0deh,0ddh,0b6h,0deh,020h,0c0h,0afh	;bb5d   MS$="ヒロイ アキチニ カンハ゛ンカ゛ タッテイル。":
	defb 0c3h,0b2h,0d9h,0a1h,022h,03ah	;bb75
	defb 089h,020h,00eh,0d0h,007h	;bb7b   GOTO 2000
	defb 000h
l21640_fin:
;     En medio de un gran descampado hay un cartel.
l21650:	defw l21650_fin,21650		;bb81   21650
	defb 04dh,053h,024h,0efh,022h,060h,05fh,0d3h,0c3h,0deh,0d9h,0cah,0b3h,0bdh,05fh,020h,0b7h,0aeh,0b3h,0b6h,0d7h,020h,0b1h,0bdh	;bb85   MS$="`_モテ゛ルハウス_ キョウカラ アスノ イエニスム! _ライアン_シ゛ュウタク コノフユ カンセイヨテイ`":
	defb 0c9h,020h,0b2h,0b4h,0c6h,0bdh,0d1h,021h,020h,05fh,0d7h,0b2h,0b1h,0ddh,05fh,0bch,0deh,0adh,0b3h,0c0h,0b8h,020h,0bah,0c9h	;bb9d
	defb 0cch,0d5h,020h,0b6h,0ddh,0beh,0b2h,0d6h,0c3h,0b2h,060h,022h,03ah	;bbb5
	defb 089h,020h,00eh,0d0h,007h	;bbc2   GOTO 2000
	defb 000h
l21650_fin:
;     "Casa piloto. ¡Viva desde hoy en la casa del maniana! Viviendas Lyon. Terminacion prevista: este invierno"
l22010:	defw l22010_fin,22010		;bbc8   22010
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0c4h,0b7h,020h,05fh,0cch,0deh,0bbh,0deh,0b0h,05fh,0c9h,020h,0b5h,0c4h,0b6h,0deh,0bch	;bbcc   MS$="ソノトキ _フ゛サ゛ー_ノ オトカ゛シタ。ソノホウヲ ミルト _フ゜ルトニウム_ ネンリョウキ゛レノ _ランフ゜_カ゛ カカ゛ヤイテイル。":
	defb 0c0h,0a1h,0bfh,0c9h,0ceh,0b3h,0a6h,020h,0d0h,0d9h,0c4h,020h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,020h,0c8h,0ddh	;bbe4
	defb 0d8h,0aeh,0b3h,0b7h,0deh,0dah,0c9h,020h,05fh,0d7h,0ddh,0cch,0dfh,05fh,0b6h,0deh,020h,0b6h,0b6h,0deh,0d4h,0b2h,0c3h,0b2h	;bbfc
	defb 0d9h,0a1h,022h,03ah	;bc14
	defb 089h,020h,00eh,0d0h,007h	;bc18   GOTO 2000
	defb 000h
l22010_fin:
;     Entonces sono un zumbador. Mire hacia alli: esta encendido el piloto de falta de plutonio.
l22410:	defw l22410_fin,22410		;bc1e   22410
	defb 04dh,053h,024h,0efh,022h,0c4h,0d8h,0b1h,0b4h,0bdh,0deh,020h,0ceh,0deh,0b8h,0cah,020h,0b8h,0d9h,0cfh,0a6h,0b6h,0ddh,0cah	;bc22   MS$="トリアエス゛ ホ゛クハ クルマヲカンハ゛ンノ ウシロヘ カクシテ マチニ イクコトニシタ。":
	defb 0deh,0ddh,0c9h,020h,0b3h,0bch,0dbh,0cdh,020h,0b6h,0b8h,0bch,0c3h,020h,0cfh,0c1h,0c6h,020h,0b2h,0b8h,0bah,0c4h,0c6h,0bch	;bc3a
	defb 0c0h,0a1h,022h,03ah	;bc52
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bc56   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;bc5c   GOSUB 4000:
	defb 08eh,020h,00eh,0d8h,059h	;bc62   RETURN 23000
	defb 000h
l22410_fin:
;     De momento decidi esconder el coche detras del cartel e ir al pueblo.

; ESCENA 12, el pueblo en 1955 (PIC18)
l23000:	defw l23000_fin,23000		;bc68   23000
	defb 03ah,08fh,0e6h	;bc6c   '
	defb 000h
l23000_fin:
l23010:	defw l23010_fin,23010		;bc70   23010
	defb 053h,043h,0efh,00fh,00ch,03ah	;bc74   SC=12:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;bc7a   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,012h,03ah	;bc80   PN=18:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;bc86   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0d6h,0b6h,0deh,020h,0b1h,0b9h,0c3h,020h,0cfh,0c1h,0cdh,020h,0c3h,0deh,0c0h,0a1h,020h,0bah,0c9h	;bc8c   MS$="ヨカ゛ アケテ マチヘ テ゛タ。 コノマチテ゛ ミライヘ カエル ホウホウヲ ミツケナケレハ゛ イケナイ。":
	defb 0cfh,0c1h,0c3h,0deh,020h,0d0h,0d7h,0b2h,0cdh,020h,0b6h,0b4h,0d9h,020h,0ceh,0b3h,0ceh,0b3h,0a6h,020h,0d0h,0c2h,0b9h,0c5h	;bca4
	defb 0b9h,0dah,0cah,0deh,020h,0b2h,0b9h,0c5h,0b2h,0a1h,022h,03ah	;bcbc
	defb 08dh,020h,00eh,0d0h,007h	;bcc8   GOSUB 2000
	defb 000h
l23010_fin:
;     Amanecio y llegue al pueblo. Tengo que encontrar aqui la manera de volver al futuro.
l23020:	defw l23020_fin,23020		;bcce   23020
	defb 08ch,020h,00eh,03ch,000h,03ah	;bcd2   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;bcd8   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,046h,05ah,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0d6h	;bcde   ON L GOSUB 23110,6000,6000,6000,23510,23610,23710,23810,23910,6000,6000,5000
	defb 05bh,02ch,00eh,03ah,05ch,02ch,00eh,09eh,05ch,02ch,00eh,002h,05dh,02ch,00eh,066h,05dh,02ch,00eh,070h,017h,02ch,00eh,070h	;bcf6
	defb 017h,02ch,00eh,088h,013h	;bd0e
	defb 000h
l23020_fin:
l23030:	defw l23030_fin,23030		;bd14   23030
	defb 089h,020h,00eh,0ech,059h	;bd18   GOTO 23020
	defb 000h
l23030_fin:

; Mirar, escuchar, preguntar, buscar un telefono y coger el periodico con la fecha
l23110:	defw l23110_fin,23110		;bd1e   23110
	defb 08ch,020h,00eh,046h,05ah,03ah	;bd22   RESTORE 23110:
	defb 084h,020h,033h,02ch,0cfh,0c1h,0c5h,0d0h,02ch,0c4h,0b9h,0b2h,0c4h,0b3h,02ch,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh,0afh,0cch	;bd28   DATA 3,マチナミ,トケイトウ,_ソータ゛ショッフ゜_,エイカ゛カン
	defb 0dfh,05fh,02ch,0b4h,0b2h,0b6h,0deh,0b6h,0ddh	;bd40
	defb 000h
l23110_fin:
;     Las calles
;     Torre del reloj
;     Cafeteria
;     Cine
l23120:	defw l23120_fin,23120		;bd4a   23120
	defb 08dh,020h,020h,00eh,064h,000h,03ah	;bd4e   GOSUB  100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,05ah,05ah,02ch,00eh,064h,05ah,02ch,00eh,06eh,05ah,02ch,00eh,078h,05ah	;bd55   ON L GOTO  23130,23140,23150,23160
	defb 000h
l23120_fin:
l23130:	defw l23130_fin,23130		;bd6c   23130
	defb 04dh,053h,024h,0efh,022h,0c4h,0deh,0b3h,0d0h,0c3h,0d3h,020h,031h,039h,035h,030h,0f2h,0c0h,0deh,0b2h,0c9h,020h,0cfh,0c1h	;bd70   MS$="ト゛ウミテモ 1950めタ゛イノ マチナミタ゛。マルテ゛ エイカ゛ノ _セット_ ミタイタ゛。":
	defb 0c5h,0d0h,0c0h,0deh,0a1h,0cfh,0d9h,0c3h,0deh,020h,0b4h,0b2h,0b6h,0deh,0c9h,020h,05fh,0beh,0afh,0c4h,05fh,020h,0d0h,0c0h	;bd88
	defb 0b2h,0c0h,0deh,0a1h,022h,03ah	;bda0
	defb 089h,020h,00eh,0d0h,007h	;bda6   GOTO 2000
	defb 000h
l23130_fin:
;     Se mire por donde se mire, son unas calles de los anios cincuenta. Parecen el decorado de una pelicula.
l23140:	defw l23140_fin,23140		;bdac   23140
	defb 04dh,053h,024h,0efh,022h,0cfh,0c0h,0deh,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0cah,020h,0b7h,0dah,0b2h,0c3h,0deh,020h,0b3h,0bah	;bdb0   MS$="マタ゛ トケイトウハ キレイテ゛ ウコ゛イテイル。":
	defb 0deh,0b2h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;bdc8
	defb 089h,020h,00eh,0d0h,007h	;bdd0   GOTO 2000
	defb 000h
l23140_fin:
;     La torre del reloj todavia esta nueva, y el reloj funciona.
l23150:	defw l23150_fin,23150		;bdd6   23150
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0c4h,020h,0cah,0cah,0c9h,020h,0cah,0c5h,0bch,0c6h,020h,0d6h,0b8h,0c3h,0deh,0c3h,0b8h	;bdda   MS$="チチト ハハノ ハナシニ ヨクテ゛テクル _ソータ゛ショッフ゜_タ゛。":
	defb 0d9h,020h,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh,0afh,0cch,0dfh,05fh,0c0h,0deh,0a1h,022h,03ah	;bdf2
	defb 089h,020h,00eh,0d0h,007h	;be04   GOTO 2000
	defb 000h
l23150_fin:
;     Es la cafeteria que tanto sale en las historias de mis padres.
l23160:	defw l23160_fin,23160		;be0a   23160
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0dbh,0c5h,0d9h,0c4h,0deh,0a5h,0dah,0b0h,0b6h,0deh,0ddh,05fh,0a3h,0bch,0adh,0b4h,0ddh	;be0e   MS$="「_ロナルト゛・レーカ゛ン_」シュエン 「_ハ゛ッファロー_ヘイケ゛ン」ト カンハ゛ンニハ カカレテイル。":
	defb 020h,0a2h,05fh,0cah,0deh,0afh,0cch,0a7h,0dbh,0b0h,05fh,0cdh,0b2h,0b9h,0deh,0ddh,0a3h,0c4h,020h,0b6h,0ddh,0cah,0deh,0ddh	;be26
	defb 0c6h,0cah,020h,0b6h,0b6h,0dah,0c3h,0b2h,0d9h,0a1h,022h,03ah	;be3e
	defb 089h,020h,00eh,0d0h,007h	;be4a   GOTO 2000
	defb 000h
l23160_fin:
;     "Protagonista: Ronald Reagan. "La pradera de los bufalos"", pone en el cartel.
l23510:	defw l23510_fin,23510		;be50   23510
	defb 04dh,053h,024h,0efh,022h,05fh,0dah,0bah,0b0h,0c4h,0deh,0bch,0aeh,0afh,0cch,0dfh,05fh,0b6h,0d7h,0cah,020h,05fh,0b5h,0b0h	;be54   MS$="_レコート゛ショッフ゜_カラハ _オールテ゛ィース゛_カ゛ ナカ゛レテイル。":
	defb 0d9h,0c3h,0deh,0a8h,0b0h,0bdh,0deh,05fh,0b6h,0deh,020h,0c5h,0b6h,0deh,0dah,0c3h,0b2h,0d9h,0a1h,022h,03ah	;be6c
	defb 089h,020h,00eh,0d0h,007h	;be81   GOTO 2000
	defb 000h
l23510_fin:
;     De la tienda de discos sale musica de los viejos tiempos.
l23610:	defw l23610_fin,23610		;be87   23610
	defb 04dh,053h,024h,0efh,022h,0c0h,0deh,0dah,0b6h,0c6h,020h,0c5h,0c6h,0b6h,0a6h,020h,0c0h,0bdh,0deh,0c8h,0d6h,0b3h,0c4h,0bch	;be8b   MS$="タ゛レカニ ナニカヲ タス゛ネヨウトシタカ゛ ナニヲ タス゛ネレハ゛イイノカ ワカラナイ。":
	defb 0c0h,0b6h,0deh,020h,0c5h,0c6h,0a6h,020h,0c0h,0bdh,0deh,0c8h,0dah,0cah,0deh,0b2h,0b2h,0c9h,0b6h,020h,0dch,0b6h,0d7h,0c5h	;bea3
	defb 0b2h,0a1h,022h,03ah	;bebb
	defb 089h,020h,00eh,0d0h,007h	;bebf   GOTO 2000
	defb 000h
l23610_fin:
;     Quise preguntarle algo a alguien, pero no se que preguntar.
l23710:	defw l23710_fin,23710		;bec5   23710
	defb 08ch,020h,00eh,09eh,05ch,03ah	;bec9   RESTORE 23710:
	defb 084h,020h,031h,02ch,0c3h,0deh,0ddh,0dch,05fh,0ceh,0deh,0afh,0b8h,0bdh,05fh,02ch,0b9h,0b2h,0b6h,0ddh	;becf   DATA 1,テ゛ンワ_ホ゛ックス_,ケイカン
	defb 000h
l23710_fin:
;     Cabina de telefono
;     Policia
l23720:	defw l23720_fin,23720		;bee4   23720
	defb 08dh,020h,00eh,064h,000h,03ah	;bee8   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0b2h,05ch,02ch,00eh,0bch,05ch	;beee   ON L GOTO 23730,23740
	defb 000h
l23720_fin:
l23730:	defw l23730_fin,23730		;befc   23730
	defb 04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0cah,020h,0d0h,0c2h,0b6h,0d7h,0c5h,0b2h,0a1h,020h,0c4h,0deh,0bah,0b6h,0d0h	;bf00   MS$="テ゛ンワハ ミツカラナイ。 ト゛コカミセノナカニテ゛モ ハイレハ゛ アルカモ シレナイ。":
	defb 0beh,0c9h,0c5h,0b6h,0c6h,0c3h,0deh,0d3h,020h,0cah,0b2h,0dah,0cah,0deh,020h,0b1h,0d9h,0b6h,0d3h,020h,0bch,0dah,0c5h,0b2h	;bf18
	defb 0a1h,022h,03ah	;bf30
	defb 089h,020h,00eh,0d0h,007h	;bf33   GOTO 2000
	defb 000h
l23730_fin:
;     No encuentro ningun telefono. Quiza lo haya dentro de algun local.
l23740:	defw l23740_fin,23740		;bf39   23740
	defb 04dh,053h,024h,0efh,022h,0d0h,0c1h,0a6h,020h,0c0h,0bdh,0deh,0c8h,0d6h,0b3h,0c4h,020h,0b5h,0d3h,0afh,0c0h,0b6h,0deh,0a4h	;bf3d   MS$="ミチヲ タス゛ネヨウト オモッタカ゛、 カンシ゛ンノ シ゛ュウショカ゛ ワカラナイ。":
	defb 020h,0b6h,0ddh,0bch,0deh,0ddh,0c9h,020h,0bch,0deh,0adh,0b3h,0bch,0aeh,0b6h,0deh,020h,0dch,0b6h,0d7h,0c5h,0b2h,0a1h,022h	;bf55
	defb 03ah	;bf6d
	defb 089h,020h,00eh,0d0h,007h	;bf6e   GOTO 2000
	defb 000h
l23740_fin:
;     Quise preguntar el camino, pero me falta lo principal: la direccion.
l23810:	defw l23810_fin,23810		;bf74   23810
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0bah,0deh,0d0h,05fh,0b6h,0bah,0deh,0c6h,0bdh,0c3h,0d7h,0dah,0c0h	;bf78   MS$="ホ゛クハ _コ゛ミ_カコ゛ニステラレタ シンフ゛ンヲ ヒロッテヨンタ゛。 ヒツ゛ケハ`1955め11も5や`ト ナッテイタ。 ココハヤハリ 30めマエノ セカイ ナンタ゛。":
	defb 020h,0bch,0ddh,0cch,0deh,0ddh,0a6h,020h,0cbh,0dbh,0afh,0c3h,0d6h,0ddh,0c0h,0deh,0a1h,020h,0cbh,0c2h,0deh,0b9h,0cah,060h	;bf90
	defb 031h,039h,035h,035h,0f2h,031h,031h,0f3h,035h,0f4h,060h,0c4h,020h,0c5h,0afh,0c3h,0b2h,0c0h,0a1h,020h,0bah,0bah,0cah,0d4h	;bfa8
	defb 0cah,0d8h,020h,033h,030h,0f2h,0cfh,0b4h,0c9h,020h,0beh,0b6h,0b2h,020h,0c5h,0ddh,0c0h,0deh,0a1h,022h,03ah	;bfc0
	defb 089h,020h,020h,00eh,0d0h,007h	;bfd5   GOTO  2000
	defb 000h
l23810_fin:
;     Cogi un periodico tirado en una papelera y lo lei. La fecha era el 5 de noviembre de 1955. O sea, que esto es el mundo de hace 30 anios.

; Ir: la torre, no; el cine, si se lleva la cartera, y al salir es mas tarde (EI = 1); la cafeteria; o la casa de Doc, si se sabe la direccion (AD = 1)
l23910:	defw l23910_fin,23910		;bfdc   23910
	defb 08ch,020h,020h,00eh,066h,05dh,03ah	;bfe0   RESTORE  23910:
	defb 084h,020h,033h,02ch,0c4h,0b9h,0b2h,0c4h,0b3h,02ch,0b4h,0b2h,0b6h,0deh,0b6h,0ddh,02ch,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh	;bfe7   DATA 3,トケイトウ,エイカ゛カン,_ソータ゛ショッフ゜_,_ト゛ク_ノイエ
	defb 0afh,0cch,0dfh,05fh,02ch,05fh,0c4h,0deh,0b8h,05fh,0c9h,0b2h,0b4h	;bfff
	defb 000h
l23910_fin:
;     Torre del reloj
;     Cine
;     Cafeteria
;     Casa de Doc
l23920:	defw l23920_fin,23920		;c00d   23920
	defb 08dh,020h,00eh,064h,000h,03ah	;c011   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,07ah,05dh,02ch,00eh,084h,05dh,02ch,00eh,08eh,05dh,02ch,00eh,098h,05dh	;c017   ON L GOTO 23930,23940,23950,23960
	defb 000h
l23920_fin:
l23930:	defw l23930_fin,23930		;c02d   23930
	defb 04dh,053h,024h,0efh,022h,0b2h,0d8h,0b8h,0deh,0c1h,0c3h,0deh,020h,0a2h,0b6h,0ddh,0b9h,0b2h,0bch,0ach,020h,0b2h,0b6h,0deh	;c031   MS$="イリク゛チテ゛ 「カンケイシャ イカ゛イ タチイリキンシ」ト コトワラレタ。":
	defb 0b2h,020h,0c0h,0c1h,0b2h,0d8h,0b7h,0ddh,0bch,0a3h,0c4h,020h,0bah,0c4h,0dch,0d7h,0dah,0c0h,0a1h,022h,03ah	;c049
	defb 089h,020h,00eh,0d0h,007h	;c05e   GOTO 2000
	defb 000h
l23930_fin:
;     En la entrada no me dejaron pasar: "Prohibido el paso a toda persona ajena".
l23940:	defw l23940_fin,23940		;c064   23940
	defb 08bh,020h,04dh,04fh,054h,028h,016h,029h,020h,0dah	;c068   IF MOT(5) THEN
	defb 04dh,053h,024h,0efh,022h,0b4h,0b2h,0b6h,0deh,0a6h,020h,0d0h,0c5h,0b6h,0deh,0d7h,020h,0c2h,0b2h,020h,0c8h,0bah,0ddh,0c3h	;c072   MS$="エイカ゛ヲ ミナカ゛ラ ツイ ネコンテ゛ シマッタ。 キカ゛ツクト、エイカ゛カ゛チョウト゛ オワルトコロタ゛ッタ。 シカタナク、_ソータ゛ショッフ゜_ヘテ゛モ イクコトニシタ。":
	defb 0deh,020h,0bch,0cfh,0afh,0c0h,0a1h,020h,0b7h,0b6h,0deh,0c2h,0b8h,0c4h,0a4h,0b4h,0b2h,0b6h,0deh,0b6h,0deh,0c1h,0aeh,0b3h	;c08a
	defb 0c4h,0deh,020h,0b5h,0dch,0d9h,0c4h,0bah,0dbh,0c0h,0deh,0afh,0c0h,0a1h,020h,0bch,0b6h,0c0h,0c5h,0b8h,0a4h,05fh,0bfh,0b0h	;c0a2
	defb 0c0h,0deh,0bch,0aeh,0afh,0cch,0dfh,05fh,0cdh,0c3h,0deh,0d3h,020h,0b2h,0b8h,0bah,0c4h,0c6h,0bch,0c0h,0a1h,022h,03ah	;c0ba
	defb 045h,049h,0efh,012h,03ah	;c0d1   EI=1:
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c0d6   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c0dc   GOSUB 4000:
	defb 08eh,020h,00eh,0b4h,05fh,020h	;c0e2   RETURN 24500 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bbh,0b2h,0cch,0a6h,020h,0d3h,0afh,0c3h,0c5h,0b2h,0bah	;c0e8   ELSE MS$="ホ゛クハ サイフヲ モッテナイコトニ キカ゛ツイタ。":
	defb 0c4h,0c6h,020h,0b7h,0b6h,0deh,0c2h,0b2h,0c0h,0a1h,022h,03ah	;c100
	defb 089h,020h,00eh,0d0h,007h	;c10c   GOTO 2000
	defb 000h
l23940_fin:
;     Me quede dormido viendo la pelicula. Cuando me desperte estaba acabando. No tenia otra cosa que hacer, asi que fui a la cafeteria.
;     Me di cuenta de que no llevaba la cartera.
l23950:	defw l23950_fin,23950		;c112   23950
	defb 08eh,020h,020h,00eh,0b4h,05fh	;c116   RETURN  24500
	defb 000h
l23950_fin:
l23960:	defw l23960_fin,23960		;c11d   23960
	defb 08bh,020h,041h,044h,020h,0dah	;c121   IF AD THEN
	defb 020h,053h,043h,0efh,00fh,012h,03ah	;c127    SC=18:
	defb 08eh,020h,020h,00eh,048h,071h,020h	;c12e   RETURN  29000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0bah,0c9h,0bch,0deh,0c0h,0deh,0b2h,0c9h,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h	;c135   ELSE MS$="コノシ゛タ゛イノ _ト゛ク_ノ シ゛ュウショヲ ホ゛クハ シラナカッタ。":
	defb 0bch,0deh,0adh,0b3h,0bch,0aeh,0a6h,020h,0ceh,0deh,0b8h,0cah,020h,0bch,0d7h,0c5h,0b6h,0afh,0c0h,0a1h,022h,03ah	;c14d
	defb 089h,020h,020h,00eh,0d0h,007h	;c163   GOTO  2000
	defb 000h
l23960_fin:
;     No sabia la direccion de Doc en esta epoca.

; ESCENA 13, la cafeteria (PIC19)
l24500:	defw l24500_fin,24500		;c16a   24500
	defb 03ah,08fh,0e6h	;c16e   '
	defb 000h
l24500_fin:
l24510:	defw l24510_fin,24510		;c172   24510
	defb 053h,043h,0efh,00fh,00dh,03ah	;c176   SC=13:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;c17c   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,013h,03ah	;c182   PN=19:
	defb 08dh,020h,020h,00eh,0e8h,003h,03ah	;c188   GOSUB  1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh,0afh,0cch,0dfh,05fh,0c6h,020h,0cah,0b2h,0afh,0c0h,0a1h,020h	;c18f   MS$="_ソータ゛ショッフ゜_ニ ハイッタ。 ココハ チチト ハハカ゛ イツモ ハナシテイタトコロニ チカ゛イナイ。":
	defb 0bah,0bah,0cah,020h,0c1h,0c1h,0c4h,020h,0cah,0cah,0b6h,0deh,020h,0b2h,0c2h,0d3h,020h,0cah,0c5h,0bch,0c3h,0b2h,0c0h,0c4h	;c1a7
	defb 0bah,0dbh,0c6h,020h,0c1h,0b6h,0deh,0b2h,0c5h,0b2h,0a1h,022h,03ah	;c1bf
	defb 08dh,020h,00eh,0d0h,007h	;c1cc   GOSUB 2000
	defb 000h
l24510_fin:
;     Entre en la cafeteria. Seguro que este es el sitio del que siempre hablaban mis padres.
l24520:	defw l24520_fin,24520		;c1d2   24520
	defb 08ch,020h,00eh,03ch,000h,03ah	;c1d6   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;c1dc   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,022h,060h,02ch,00eh,070h,017h,02ch,00eh,0eah,060h,02ch,00eh,04eh,061h,02ch,00eh,0b2h	;c1e2   ON L GOSUB 24610,6000,24810,24910,25010,25430,25110,6000,25410,25510,6000,5000
	defb 061h,02ch,00eh,056h,063h,02ch,00eh,016h,062h,02ch,00eh,070h,017h,02ch,00eh,042h,063h,02ch,00eh,0a6h,063h,02ch,00eh,070h	;c1fa
	defb 017h,02ch,00eh,088h,013h	;c212
	defb 000h
l24520_fin:
l24530:	defw l24530_fin,24530		;c218   24530
	defb 089h,020h,00eh,0c8h,05fh	;c21c   GOTO 24520
	defb 000h
l24530_fin:

; Mirar; hablar con el duenio, que quiere que se pida algo primero. Pedir "Tab" o "Pepsi Free" no vale: el duenio no entiende esos nombres
l24610:	defw l24610_fin,24610		;c222   24610
	defb 08ch,020h,00eh,022h,060h,03ah	;c226   RESTORE 24610:
	defb 084h,020h,031h,02ch,0cfh,0dch,0d8h,02ch,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh	;c22c   DATA 1,マワリ,_カウンター_
	defb 000h
l24610_fin:
;     Alrededores
;     Barra
l24620:	defw l24620_fin,24620		;c23c   24620
	defb 08dh,020h,00eh,064h,000h,03ah	;c240   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,036h,060h,02ch,00eh,040h,060h	;c246   ON L GOTO 24630,24640
	defb 000h
l24620_fin:
l24630:	defw l24630_fin,24630		;c254   24630
	defb 04dh,053h,024h,0efh,022h,0b6h,0cdh,0deh,0c6h,0cah,020h,0b5h,0b5h,0b7h,0b8h,0a2h,05fh,0bah,0b0h,0cbh,0b0h,05fh,020h,031h	;c258   MS$="カヘ゛ニハ オオキク「_コーヒー_ 1ハ゜イ 5_セント_」 トハッテアル。":
	defb 0cah,0dfh,0b2h,020h,035h,05fh,0beh,0ddh,0c4h,05fh,0a3h,020h,0c4h,0cah,0afh,0c3h,0b1h,0d9h,0a1h,022h,03ah	;c270
	defb 089h,020h,00eh,0d0h,007h	;c285   GOTO 2000
	defb 000h
l24630_fin:
;     En la pared pone en grande: "Cafe, 5 centavos la taza".
l24640:	defw l24640_fin,24640		;c28b   24640
	defb 04dh,053h,024h,0efh,022h,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,0c3h,0deh,0cah,0a4h,0ceh,0deh,0b8h,0c4h,0b5h,0c5h,0b2h,0c4h	;c28f   MS$="_カウンター_テ゛ハ、ホ゛クトオナイト゛シ クライノ オトコカ゛ カキモノヲ シテイル。":
	defb 0deh,0bch,020h,0b8h,0d7h,0b2h,0c9h,020h,0b5h,0c4h,0bah,0b6h,0deh,020h,0b6h,0b7h,0d3h,0c9h,0a6h,020h,0bch,0c3h,0b2h,0d9h	;c2a7
	defb 0a1h,022h,03ah	;c2bf
	defb 089h,020h,00eh,0d0h,007h	;c2c2   GOTO 2000
	defb 000h
l24640_fin:
;     En la barra hay un chico mas o menos de mi edad escribiendo algo.
l24810:	defw l24810_fin,24810		;c2c8   24810
	defb 08bh,020h,054h,055h,020h,0dah	;c2cc   IF TU THEN
	defb 020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0c6h,020h,0cah,0c5h,0bch,0a6h,020h	;c2d2    MS$="ホ゛クハ、_マスター_ニ ハナシヲ キコウトシタ。 ソノトキ「_マクフライ_!」ト イキナリ ウシロカラ コエヲ カケラレタ。":
	defb 0b7h,0bah,0b3h,0c4h,0bch,0c0h,0a1h,020h,0bfh,0c9h,0c4h,0b7h,0a2h,05fh,0cfh,0b8h,0cch,0d7h,0b2h,05fh,021h,0a3h,0c4h,020h	;c2ea
	defb 0b2h,0b7h,0c5h,0d8h,020h,0b3h,0bch,0dbh,0b6h,0d7h,020h,0bah,0b4h,0a6h,020h,0b6h,0b9h,0d7h,0dah,0c0h,0a1h,022h,03ah	;c302
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c319   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c31f   GOSUB 4000:
	defb 08eh,020h,020h,00eh,06ch,06bh	;c325   RETURN  27500
	defb 000h
l24810_fin:
;     Iba a hablar con el duenio cuando, de repente, alguien grito detras de mi: "¡McFly!".
l24820:	defw l24820_fin,24820		;c32c   24820
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0c6h,020h,0cah,0c5h,0bch,0a6h,020h,0b7h	;c330   MS$="ホ゛クハ、_マスター_ニ ハナシヲ キコウト シタカ゛、_マスター_ハ「チュウモンヲ サキニシナ。」トイッタ。":
	defb 0bah,0b3h,0c4h,020h,0bch,0c0h,0b6h,0deh,0a4h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0cah,0a2h,0c1h,0adh,0b3h,0d3h,0ddh,0a6h,020h	;c348
	defb 0bbh,0b7h,0c6h,0bch,0c5h,0a1h,0a3h,0c4h,0b2h,0afh,0c0h,0a1h,022h,03ah	;c360
	defb 08dh,020h,00eh,0d0h,007h	;c36e   GOSUB 2000
	defb 000h
l24820_fin:
;     Quise hablar con el duenio, pero me dijo: "Primero pide algo".
l24830:	defw l24830_fin,24830		;c374   24830
	defb 08ch,020h,020h,00eh,0feh,060h,03ah	;c378   RESTORE  24830:
	defb 084h,020h,032h,02ch,05fh,0c0h,0cch,0deh,05fh,02ch,05fh,0cdh,0dfh,0cch,0dfh,0bch,0cch,0d8h,0b0h,05fh,02ch,05fh,0bah,0b0h	;c37f   DATA 2,_タフ゛_,_ヘ゜フ゜シフリー_,_コーヒー_
	defb 0cbh,0b0h,05fh	;c397
	defb 000h
l24830_fin:
;     Tab
;     Pepsi Free
;     Cafe
l24840:	defw l24840_fin,24840		;c39b   24840
	defb 08dh,020h,00eh,064h,000h,03ah	;c39f   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,012h,061h,02ch,00eh,01ch,061h,02ch,00eh,026h,061h	;c3a5   ON L GOTO 24850,24860,24870
	defb 000h
l24840_fin:
l24850:	defw l24850_fin,24850		;c3b7   24850
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c0h,0cch,0deh,05fh,0afh,0c3h,0c9h,0cah,020h,0b6h,0ddh,0bch,0deh,0aeh,0b3h,0b6h,0deh	;c3bb   MS$="「_タフ゛_ッテノハ カンシ゛ョウカ゛キノコトタ゛ チュウモンシナキャ _タフ゛_ハタ゛セナイセ゛。」":
	defb 0b7h,0c9h,0bah,0c4h,0c0h,0deh,020h,0c1h,0adh,0b3h,0d3h,0ddh,0bch,0c5h,0b7h,0ach,020h,05fh,0c0h,0cch,0deh,05fh,0cah,0c0h	;c3d3
	defb 0deh,0beh,0c5h,0b2h,0beh,0deh,0a1h,0a3h,022h,03ah	;c3eb
	defb 089h,020h,00eh,0d0h,007h	;c3f5   GOTO 2000
	defb 000h
l24850_fin:
;     ""Tab" es la cuenta. Si no pides nada, no te puedo dar la cuenta."
l24860:	defw l24860_fin,24860		;c3fb   24860
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cdh,0dfh,0cch,0dfh,0bch,05fh,020h,0cah,020h,0c0h,0c0h,0deh,0bch,0deh,0ach,020h,0c5h	;c3ff   MS$="「_ヘ゜フ゜シ_ ハ タタ゛シ゛ャ ナイセ゛。」":
	defb 0b2h,0beh,0deh,0a1h,0a3h,022h,03ah	;c417
	defb 089h,020h,00eh,0d0h,007h	;c41e   GOTO 2000
	defb 000h
l24860_fin:
;     "La Pepsi no es gratis, ¿eh?"
l24870:	defw l24870_fin,24870		;c424   24870
	defb 04dh,053h,024h,0efh,022h,0a2h,035h,05fh,0beh,0ddh,0c4h,05fh,0c0h,0deh,0a3h,022h,03ah	;c428   MS$="「5_セント_タ゛」":
	defb 054h,055h,0efh,012h,03ah	;c439   TU=1:
	defb 089h,020h,00eh,0d0h,007h	;c43e   GOTO 2000
	defb 000h
l24870_fin:
;     "Son 5 centavos."

; Decir "una bebida sin azucar" tambien es pedir (TU = 1); escuchar la gramola; buscar
l24910:	defw l24910_fin,24910		;c444   24910
	defb 08bh,020h,054h,055h,0efh,011h,020h,0dah	;c448   IF TU=0 THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,0bbh,0c4h,0b3h,0c7h,0b7h,0c9h,020h,0c9h,0d0h,0d3h,0c9h,0a3h,0c4h,020h,0c1h,0adh,0b3h	;c450    MS$="「サトウヌキノ ノミモノ」ト チュウモンスルト _コーヒー_カ゛ テ゛テキタ。":
	defb 0d3h,0ddh,0bdh,0d9h,0c4h,020h,05fh,0bah,0b0h,0cbh,0b0h,05fh,0b6h,0deh,020h,0c3h,0deh,0c3h,0b7h,0c0h,0a1h,022h,03ah	;c468
	defb 054h,055h,0efh,012h,03ah	;c47f   TU=1:
	defb 089h,020h,00eh,0d0h,007h,020h	;c484   GOTO 2000 
	defb 03ah,0a1h,020h,00eh,0eah,060h	;c48a   ELSE 24810
	defb 000h
l24910_fin:
;     Pedi "una bebida sin azucar" y me sirvieron un cafe.
l25010:	defw l25010_fin,25010		;c491   25010
	defb 04dh,053h,024h,0efh,022h,05fh,0bch,0deh,0adh,0b0h,0b8h,0ceh,0deh,0afh,0b8h,0bdh,05fh,0b6h,0d7h,0cah,020h,060h,05fh,0c3h	;c495   MS$="_シ゛ュークホ゛ックス_カラハ `_テ゛イヒ゛ー・クロケット_`カ゛ ナカ゛レテイル。":
	defb 0deh,0b2h,0cbh,0deh,0b0h,0a5h,0b8h,0dbh,0b9h,0afh,0c4h,05fh,060h,0b6h,0deh,020h,0c5h,0b6h,0deh,0dah,0c3h,0b2h,0d9h,0a1h	;c4ad
	defb 022h,03ah	;c4c5
	defb 089h,020h,00eh,0d0h,007h	;c4c7   GOTO 2000
	defb 000h
l25010_fin:
;     En la gramola suena "Davy Crockett".
l25110:	defw l25110_fin,25110		;c4cd   25110
	defb 04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0a6h,020h,0bbh,0b6h,0deh,0bch,0c0h,0b6h,0deh,020h,0dch,0b6h,0d7h,0c5h,0b2h	;c4d1   MS$="テ゛ンワヲ サカ゛シタカ゛ ワカラナイ _マスター_ニキクホウカ゛ ハヤソウタ゛。":
	defb 020h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0c6h,0b7h,0b8h,0ceh,0b3h,0b6h,0deh,020h,0cah,0d4h,0bfh,0b3h,0c0h,0deh,0a1h,022h,03ah	;c4e9
	defb 089h,020h,00eh,0d0h,007h	;c501   GOTO 2000
	defb 000h
l25110_fin:
;     Busque un telefono, pero no lo veo. Acabare antes preguntandole al duenio.

; Ir a la cabina, a la barra o a la calle; usar el telefono
l25410:	defw l25410_fin,25410		;c507   25410
	defb 08ch,020h,020h,00eh,042h,063h,03ah	;c50b   RESTORE  25410:
	defb 084h,020h,032h,02ch,0c3h,0deh,0ddh,0dch,05fh,0cch,0deh,0b0h,0bdh,05fh,02ch,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,02ch,0bfh	;c512   DATA 2,テ゛ンワ_フ゛ース_,_カウンター_,ソト
	defb 0c4h	;c52a
	defb 000h
l25410_fin:
;     Cabina
;     Barra
;     Fuera
l25420:	defw l25420_fin,25420		;c52c   25420
	defb 08dh,020h,00eh,064h,000h,03ah	;c530   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,056h,063h,02ch,00eh,060h,063h,02ch,00eh,06ah,063h	;c536   ON L GOTO 25430,25440,25450
	defb 000h
l25420_fin:
l25430:	defw l25430_fin,25430		;c548   25430
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0c6h,020h,0c3h,0deh,0ddh,0dch,05fh,0cch	;c54c   MS$="ホ゛クハ _マスター_ニ テ゛ンワ_フ゛ース_ノ ハ゛ショヲ キイタ。":
	defb 0deh,0b0h,0bdh,05fh,0c9h,020h,0cah,0deh,0bch,0aeh,0a6h,020h,0b7h,0b2h,0c0h,0a1h,022h,03ah	;c564
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c576   GOSUB 2000:
	defb 08eh,020h,00eh,090h,065h	;c57c   RETURN 26000
	defb 000h
l25430_fin:
;     Le pregunte al duenio donde estaba la cabina.
l25440:	defw l25440_fin,25440		;c582   25440
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b7h,0c9h,0d6h,0dch,0bfh,0b3h,0c5h,020h,0b5h,0c4h,0bah,0c9h,020h,0c4h	;c586   MS$="ホ゛クハ キノヨワソウナ オトコノ トナリニ スワッタ。":
	defb 0c5h,0d8h,0c6h,020h,0bdh,0dch,0afh,0c0h,0a1h,022h,03ah	;c59e
	defb 089h,020h,00eh,0d0h,007h	;c5a9   GOTO 2000
	defb 000h
l25440_fin:
;     Me sente al lado de un chico con pinta de apocado.
l25450:	defw l25450_fin,25450		;c5af   25450
	defb 04dh,053h,024h,0efh,022h,0bch,0b6h,0c0h,0c5h,0b8h,020h,0bfh,0c4h,0cdh,020h,0c3h,0deh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h	;c5b3   MS$="シカタナク ソトヘ テ゛テシマッタ。":
	defb 03ah	;c5cb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c5cc   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c5d2   GOSUB 4000:
	defb 08eh,020h,00eh,0d8h,059h	;c5d8   RETURN 23000
	defb 000h
l25450_fin:
;     Sin nada que hacer, sali a la calle.
l25510:	defw l25510_fin,25510		;c5de   25510
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c3h,0deh,0ddh,0dch,0a6h,020h,0c2h,0b6h,0b5h,0b3h,0c4h,0b5h,0d3h,0afh	;c5e2   MS$="ホ゛クハ テ゛ンワヲ ツカオウトオモッテ テ゛ンワ_フ゛ース_ノホウヘ イッタ。":
	defb 0c3h,020h,0c3h,0deh,0ddh,0dch,05fh,0cch,0deh,0b0h,0bdh,05fh,0c9h,0ceh,0b3h,0cdh,020h,0b2h,0afh,0c0h,0a1h,022h,03ah	;c5fa
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c611   GOSUB 2000:
	defb 08eh,020h,00eh,090h,065h	;c617   RETURN 26000
	defb 000h
l25510_fin:
;     Fui a la cabina para llamar por telefono.

; ESCENA 14, la cabina: no tiene dibujo (falta el PIC20). El menu va sin SAVE
l26000:	defw l26000_fin,26000		;c61d   26000
	defb 03ah,08fh,0e6h	;c621   '
	defb 000h
l26000_fin:
l26010:	defw l26010_fin,26010		;c625   26010
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c629   GOSUB 4000:
	defb 053h,043h,0efh,00fh,00eh,03ah	;c62f   SC=14:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;c635   GOSUB 3000:
	defb 04dh,053h,024h,0efh,022h,0c4h,0d8h,0b1h,0b4h,0bdh,0deh,0a4h,020h,0ceh,0deh,0b8h,0c9h,0bch,0afh,0c3h,0b2h,0d9h,0cbh,0c4h	;c63b   MS$="トリアエス゛、 ホ゛クノシッテイルヒトニ レンラクヲ トラナケリャ ナラナイ。 ソレモ コノシ゛タ゛イニ ホ゛クノ ハナシヲ キイテクレル ヒトニタ゛。":
	defb 0c6h,020h,0dah,0ddh,0d7h,0b8h,0a6h,020h,0c4h,0d7h,0c5h,0b9h,0d8h,0ach,020h,0c5h,0d7h,0c5h,0b2h,0a1h,020h,0bfh,0dah,0d3h	;c653
	defb 020h,0bah,0c9h,0bch,0deh,0c0h,0deh,0b2h,0c6h,020h,0ceh,0deh,0b8h,0c9h,020h,0cah,0c5h,0bch,0a6h,020h,0b7h,0b2h,0c3h,0b8h	;c66b
	defb 0dah,0d9h,020h,0cbh,0c4h,0c6h,0c0h,0deh,0a1h,022h,03ah	;c683
	defb 08dh,020h,00eh,0d0h,007h	;c68e   GOSUB 2000
	defb 000h
l26010_fin:
;     Lo primero es ponerme en contacto con alguien que conozca. Y tiene que ser alguien de esta epoca dispuesto a escucharme.
l26020:	defw l26020_fin,26020		;c694   26020
	defb 08ch,020h,00eh,03ch,000h,03ah	;c698   RESTORE 60:
	defb 087h,020h,04dh,03ah	;c69e   READ M:
	defb 04dh,0efh,04dh,0f2h,012h,03ah	;c6a2   M=M-1:
	defb 08dh,020h,00eh,069h,000h,03ah	;c6a8   GOSUB 105:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0feh,065h,02ch,00eh,070h,017h,02ch,00eh,0c6h,066h,02ch,00eh,070h,017h,02ch,00eh,08eh	;c6ae   ON L GOSUB 26110,6000,26310,6000,26510,6000,26710,6000,26910,27010,6000
	defb 067h,02ch,00eh,070h,017h,02ch,00eh,056h,068h,02ch,00eh,070h,017h,02ch,00eh,01eh,069h,02ch,00eh,082h,069h,02ch,00eh,070h	;c6c6
	defb 017h	;c6de
	defb 000h
l26020_fin:
l26030:	defw l26030_fin,26030		;c6e0   26030
	defb 089h,020h,00eh,0a4h,065h	;c6e4   GOTO 26020
	defb 000h
l26030_fin:

; Mirar el telefono o el reloj de pulsera; escuchar; buscar en la guia la direccion de Doc (AD = 1); volver
l26110:	defw l26110_fin,26110		;c6ea   26110
	defb 08ch,020h,00eh,0feh,065h,03ah	;c6ee   RESTORE 26110:
	defb 084h,020h,031h,02ch,0c3h,0deh,0ddh,0dch,0b7h,02ch,0c4h,0b9h,0b2h	;c6f4   DATA 1,テ゛ンワキ,トケイ
	defb 000h
l26110_fin:
;     Telefono
;     Reloj
l26120:	defw l26120_fin,26120		;c702   26120
	defb 08dh,020h,00eh,064h,000h,03ah	;c706   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,012h,066h,02ch,00eh,01ch,066h	;c70c   ON L GOTO  26130,26140
	defb 000h
l26120_fin:
l26130:	defw l26130_fin,26130		;c71b   26130
	defb 04dh,053h,024h,0efh,022h,05fh,0c0h,0deh,0b2h,0d4h,0d9h,05fh,0bch,0b7h,0c3h,0deh,020h,0b5h,0cfh,0b9h,0c6h,020h,0bch,0deh	;c71f   MS$="_タ゛イヤル_シキテ゛ オマケニ シ゛ュワキハ オオキクテ オモソウタ゛。":
	defb 0adh,0dch,0b7h,0cah,020h,0b5h,0b5h,0b7h,0b8h,0c3h,020h,0b5h,0d3h,0bfh,0b3h,0c0h,0deh,0a1h,022h,03ah	;c737
	defb 089h,020h,00eh,0d0h,007h	;c74b   GOTO 2000
	defb 000h
l26130_fin:
;     Es de disco, y el auricular es enorme y parece pesado.
l26140:	defw l26140_fin,26140		;c751   26140
	defb 08bh,020h,04dh,04fh,054h,028h,014h,029h,020h,0dah	;c755   IF MOT(3) THEN
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c5h,0c6h,0b9h,0deh,0c5h,0b8h,020h,0b3h,0c3h,0deh,0c4h,0deh,0b9h,0b2h	;c75f   MS$="ホ゛クハ ナニケ゛ナク ウテ゛ト゛ケイヲ ミヨウトシタ。 ソノトキ、 トケイノ _アラーム_カ゛ ナリタ゛シタ。 マス゛イ!アワテテ _ホ゜ケット_ニ カクシタ。":
	defb 0a6h,020h,0d0h,0d6h,0b3h,0c4h,0bch,0c0h,0a1h,020h,0bfh,0c9h,0c4h,0b7h,0a4h,020h,0c4h,0b9h,0b2h,0c9h,020h,05fh,0b1h,0d7h	;c777
	defb 0b0h,0d1h,05fh,0b6h,0deh,020h,0c5h,0d8h,0c0h,0deh,0bch,0c0h,0a1h,020h,0cfh,0bdh,0deh,0b2h,021h,0b1h,0dch,0c3h,0c3h,020h	;c78f
	defb 05fh,0ceh,0dfh,0b9h,0afh,0c4h,05fh,0c6h,020h,0b6h,0b8h,0bch,0c0h,0a1h,022h,03ah	;c7a7
	defb 089h,020h,00eh,0d0h,007h,020h	;c7b7   GOTO 2000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c4h,0b9h,0b2h,0a6h,020h,0d3h,0afh,0c3h,0b2h,0c5h,0b2h	;c7bd   ELSE MS$="ホ゛クハ トケイヲ モッテイナイコトニ キカ゛ツイタ。":
	defb 0bah,0c4h,0c6h,020h,0b7h,0b6h,0deh,0c2h,0b2h,0c0h,0a1h,022h,03ah	;c7d5
	defb 089h,020h,00eh,0d0h,007h	;c7e2   GOTO 2000
	defb 000h
l26140_fin:
;     Sin pensarlo, fui a mirar mi reloj de pulsera. Justo entonces se puso a sonar la alarma. ¡Mierda! Lo escondi corriendo en el bolsillo.
;     Me di cuenta de que no llevaba reloj.
l26310:	defw l26310_fin,26310		;c7e8   26310
	defb 08bh,020h,041h,044h,020h,0dah	;c7ec   IF AD THEN
	defb 020h,00eh,0a0h,069h,020h	;c7f2    27040 
	defb 03ah,0a1h,020h,00eh,096h,069h	;c7f7   ELSE 27030
	defb 000h
l26310_fin:
l26510:	defw l26510_fin,26510		;c7fe   26510
	defb 04dh,053h,024h,0efh,022h,0d0h,0beh,0c9h,020h,05fh,0bch,0deh,0adh,0b3h,0b8h,0ceh,0deh,0afh,0b8h,0bdh,05fh,0b6h,0d7h,0c9h	;c802   MS$="ミセノ _シ゛ュウクホ゛ックス_カラノ オンカ゛クカ゛ キコエテクル。":
	defb 020h,0b5h,0ddh,0b6h,0deh,0b8h,0b6h,0deh,020h,0b7h,0bah,0b4h,0c3h,0b8h,0d9h,0a1h,022h,03ah	;c81a
	defb 089h,020h,00eh,0d0h,007h	;c82c   GOTO 2000
	defb 000h
l26510_fin:
;     Se oye la musica de la gramola del local.
l26710:	defw l26710_fin,26710		;c832   26710
	defb 04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0c1h,0aeh,0b3h,0c3h,0deh,020h,0dch,0b6h,0afh,0c0h,0bah,0c4h,0cah,0a4h,05fh	;c836   MS$="テ゛ンワチョウテ゛ ワカッタコトハ、_ト゛ク_ノ シ゛ュウショト テ゛ンワハ゛ンコ゛ウ タ゛ッタ。":
	defb 0c4h,0deh,0b8h,05fh,0c9h,020h,0bch,0deh,0adh,0b3h,0bch,0aeh,0c4h,020h,0c3h,0deh,0ddh,0dch,0cah,0deh,0ddh,0bah,0deh,0b3h	;c84e
	defb 020h,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;c866
	defb 041h,044h,0efh,012h,03ah	;c86e   AD=1:
	defb 089h,020h,00eh,0d0h,007h	;c873   GOTO 2000
	defb 000h
l26710_fin:
;     En la guia encontre la direccion y el telefono de Doc.
l26910:	defw l26910_fin,26910		;c879   26910
	defb 08ch,020h,020h,00eh,01eh,069h,03ah	;c87d   RESTORE  26910:
	defb 084h,020h,031h,02ch,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,02ch,0bfh,0c4h	;c884   DATA 1,_カウンター_,ソト
	defb 000h
l26910_fin:
;     Barra
;     Fuera
l26920:	defw l26920_fin,26920		;c893   26920
	defb 08dh,020h,00eh,064h,000h,03ah	;c897   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,032h,069h,02ch,00eh,03ch,069h	;c89d   ON L GOTO 26930,26940
	defb 000h
l26920_fin:
l26930:	defw l26930_fin,26930		;c8ab   26930
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0c6h,020h,0cah,0c5h,0bch,0a6h,020h,0b7h	;c8af   MS$="ホ゛クハ _マスター_ニ ハナシヲ キコウト _カウンター_ヘ ムカッタ。":
	defb 0bah,0b3h,0c4h,020h,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,0cdh,020h,0d1h,0b6h,0afh,0c0h,0a1h,022h,03ah	;c8c7
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c8db   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c8e1   GOSUB 4000:
	defb 08eh,020h,00eh,0c8h,05fh	;c8e7   RETURN 24520
	defb 000h
l26930_fin:
;     Fui a la barra para hablar con el duenio.
l26940:	defw l26940_fin,26940		;c8ed   26940
	defb 04dh,053h,024h,0efh,022h,0bah,0bah,0c6h,0cah,020h,0d3h,0b3h,020h,0d6h,0b3h,0bch,0deh,0b6h,0deh,0c5h,0b2h,0a1h,020h,0ceh	;c8f1   MS$="ココニハ モウ ヨウシ゛カ゛ナイ。 ホ゛クハ _ソータ゛ショッフ゜_ヲ テ゛タ。":
	defb 0deh,0b8h,0cah,020h,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh,0afh,0cch,0dfh,05fh,0a6h,020h,0c3h,0deh,0c0h,0a1h,022h,03ah	;c909
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c920   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c926   GOSUB 4000:
	defb 08eh,020h,00eh,0d8h,059h	;c92c   RETURN 23000
	defb 000h
l26940_fin:
;     Aqui ya no tengo nada que hacer. Sali de la cafeteria.

; Llamar: sin el numero no se puede; si se ha ido al cine, Doc contesta y se va directo a su casa (escena 18), sin pasar por el accidente del padre
l27010:	defw l27010_fin,27010		;c932   27010
	defb 08ch,020h,00eh,082h,069h,03ah	;c936   RESTORE 27010:
	defb 084h,020h,031h,02ch,0c3h,0deh,0ddh,0dch,0b7h,02ch,0c3h,0deh,0ddh,0dch,0c1h,0aeh,0b3h	;c93c   DATA 1,テ゛ンワキ,テ゛ンワチョウ
	defb 000h
l27010_fin:
;     Telefono
;     Guia de telefonos
l27020:	defw l27020_fin,27020		;c94e   27020
	defb 08dh,020h,00eh,064h,000h,03ah	;c952   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,096h,069h,02ch,00eh,0b4h,069h	;c958   ON L GOTO 27030,27060
	defb 000h
l27020_fin:
l27030:	defw l27030_fin,27030		;c966   27030
	defb 08bh,020h,041h,044h,0efh,011h,020h,0dah	;c96a   IF AD=0 THEN
	defb 020h,04dh,053h,024h,0efh,022h,0c3h,0deh,0ddh,0dch,0a6h,020h,0b6h,0b9h,0d6h,0b3h,0c4h,020h,0b5h,0d3h,0afh,0c0h,0b6h,0deh	;c972    MS$="テ゛ンワヲ カケヨウト オモッタカ゛、 テ゛ンワハ゛ンコ゛ウカ゛ ワカラナイ。":
	defb 0a4h,020h,0c3h,0deh,0ddh,0dch,0cah,0deh,0ddh,0bah,0deh,0b3h,0b6h,0deh,020h,0dch,0b6h,0d7h,0c5h,0b2h,0a1h,022h,03ah	;c98a
	defb 089h,020h,00eh,0d0h,007h	;c9a1   GOTO 2000
	defb 000h
l27030_fin:
;     Quise llamar, pero no se el numero.
l27040:	defw l27040_fin,27040		;c9a7   27040
	defb 08bh,020h,045h,049h,020h,0dah	;c9ab   IF EI THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,05fh,0c4h,0deh,0b8h,0c0h,0b0h,0a5h,0cch,0deh,0d7h,0b3h,0ddh,05fh,0c3h,0deh,0bdh,0b6h	;c9b1    MS$="「_ト゛クター・フ゛ラウン_テ゛スカ?シ゛ツハ オリイッテ ソウタ゛ンシタイコトカ゛ アルンテ゛スカ゛・・・」_ト゛ク_カ゛ Okシタノテ゛ チョクセツ アイニ イクコトニシタ。":
	defb 03fh,0bch,0deh,0c2h,0cah,020h,0b5h,0d8h,0b2h,0afh,0c3h,020h,0bfh,0b3h,0c0h,0deh,0ddh,0bch,0c0h,0b2h,0bah,0c4h,0b6h,0deh	;c9c9
	defb 020h,0b1h,0d9h,0ddh,0c3h,0deh,0bdh,0b6h,0deh,0a5h,0a5h,0a5h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,020h,04fh,06bh,0bch	;c9e1
	defb 0c0h,0c9h,0c3h,0deh,020h,0c1h,0aeh,0b8h,0beh,0c2h,020h,0b1h,0b2h,0c6h,020h,0b2h,0b8h,0bah,0c4h,0c6h,0bch,0c0h,0a1h,022h	;c9f9
	defb 03ah	;ca11
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ca12   GOSUB 2000:
	defb 053h,043h,0efh,00fh,012h,03ah	;ca18   SC=18:
	defb 08eh,020h,00eh,048h,071h	;ca1e   RETURN 29000
	defb 000h
l27040_fin:
;     "¿El doctor Brown? Vera, es que me gustaria consultarle una cosa..." Doc dijo que si, asi que decidi ir a verlo en persona.
l27050:	defw l27050_fin,27050		;ca24   27050
	defb 04dh,053h,024h,0efh,022h,0c4h,0deh,0b3h,0bch,0c3h,0d3h,020h,0b6h,0b6h,0d7h,0c5h,0b2h,0a1h,020h,0ceh,0deh,0b8h,0cah,020h	;ca28   MS$="ト゛ウシテモ カカラナイ。 ホ゛クハ _ト゛ク_ノシ゛ュウショノ アル_ヘ゜ーシ゛_ヲ ヒキチキ゛リ、 テンナイヘ モト゛ッタ。":
	defb 05fh,0c4h,0deh,0b8h,05fh,0c9h,0bch,0deh,0adh,0b3h,0bch,0aeh,0c9h,020h,0b1h,0d9h,05fh,0cdh,0dfh,0b0h,0bch,0deh,05fh,0a6h	;ca40
	defb 020h,0cbh,0b7h,0c1h,0b7h,0deh,0d8h,0a4h,020h,0c3h,0ddh,0c5h,0b2h,0cdh,020h,0d3h,0c4h,0deh,0afh,0c0h,0a1h,022h,03ah	;ca58
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ca6f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ca75   GOSUB 4000:
	defb 08eh,020h,00eh,0c8h,05fh	;ca7b   RETURN 24520
	defb 000h
l27050_fin:
;     No hay manera de que contesten. Arranque la pagina con la direccion de Doc y volvi al local.
l27060:	defw l27060_fin,27060		;ca81   27060
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,0c3h,0deh,0ddh,0dch,0c1h,0aeh,0b3h,0c3h,0deh,020h,05fh,0c4h,0deh,0b8h	;ca85   MS$="ホ゛クハ、テ゛ンワチョウテ゛ _ト゛ク_ノシ゛ュウショト テ゛ンワハ゛ンコ゛ウヲ シラヘ゛タ。":
	defb 05fh,0c9h,0bch,0deh,0adh,0b3h,0bch,0aeh,0c4h,020h,0c3h,0deh,0ddh,0dch,0cah,0deh,0ddh,0bah,0deh,0b3h,0a6h,020h,0bch,0d7h	;ca9d
	defb 0cdh,0deh,0c0h,0a1h,022h,03ah	;cab5
	defb 041h,044h,0efh,012h,03ah	;cabb   AD=1:
	defb 089h,020h,00eh,0d0h,007h	;cac0   GOTO 2000
	defb 000h
l27060_fin:
;     Busque en la guia la direccion y el telefono de Doc.

; ESCENA 15, George y Biff en la cafeteria (PIC21)
l27500:	defw l27500_fin,27500		;cac6   27500
	defb 03ah,08fh,0e6h	;caca   '
	defb 000h
l27500_fin:
l27510:	defw l27510_fin,27510		;cace   27510
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;cad2   GOSUB 3000:
	defb 053h,043h,0efh,00fh,00fh,03ah	;cad8   SC=15:
	defb 050h,04eh,0efh,00fh,015h,03ah	;cade   PN=21:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;cae4   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0bah,0b4h,0c6h,020h,0b5h,0c4h,0deh,0dbh,0b2h,0c3h,020h,0cch,0d8h,0b6h,0b4h,0d9h,0c4h,0a4h,034h	;caea   MS$="コエニ オト゛ロイテ フリカエルト、4ニンノ フリョウッホ゜イオトコカ゛ タッテイタ。ソノウチノ ヒトリニハ ミオホ゛エカ゛アル。 _ヒ゛フ_タ゛。 カレハ、ホ゛クノ ヨコニイル オトコニ コエヲ カケタノタ゛。":
	defb 0c6h,0ddh,0c9h,020h,0cch,0d8h,0aeh,0b3h,0afh,0ceh,0dfh,0b2h,0b5h,0c4h,0bah,0b6h,0deh,020h,0c0h,0afh,0c3h,0b2h,0c0h,0a1h	;cb02
	defb 0bfh,0c9h,0b3h,0c1h,0c9h,020h,0cbh,0c4h,0d8h,0c6h,0cah,020h,0d0h,0b5h,0ceh,0deh,0b4h,0b6h,0deh,0b1h,0d9h,0a1h,020h,05fh	;cb1a
	defb 0cbh,0deh,0cch,05fh,0c0h,0deh,0a1h,020h,0b6h,0dah,0cah,0a4h,0ceh,0deh,0b8h,0c9h,020h,0d6h,0bah,0c6h,0b2h,0d9h,020h,0b5h	;cb32
	defb 0c4h,0bah,0c6h,020h,0bah,0b4h,0a6h,020h,0b6h,0b9h,0c0h,0c9h,0c0h,0deh,0a1h,022h,03ah	;cb4a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;cb5b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;cb61   GOSUB 4000
	defb 000h
l27510_fin:
;     Me volvi, sobresaltado por la voz, y vi a cuatro tipos con pinta de matones. A uno lo conozco. Es Biff. Le gritaba al chico que esta a mi lado.
l27520:	defw l27520_fin,27520		;cb67   27520
	defb 020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0c9h,020h,0d6h,0bah,0c6h,0b2h,0d9h,0b5h,0c4h,0bah,0cah,0a4h,0c5h,0ddh,0c4h	;cb6b    MS$="ホ゛クノ ヨコニイルオトコハ、ナント_シ゛ョーシ゛・マクフライ_!":
	defb 05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,0a5h,0cfh,0b8h,0cch,0d7h,0b2h,05fh,021h,022h,03ah	;cb83
	defb 08dh,020h,00eh,0d0h,007h,03ah	;cb94   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0c9h,020h,0c1h,0c1h,0b5h,0d4h,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;cb9a   MS$="ホ゛クノ チチオヤタ゛ッタ。":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;cbaf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;cbb5   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,0a4h,033h,030h,0f2h,0cfh,0b4h,0b6h,0d7h,0a4h,05fh,0cbh,0deh,0cch,05fh,0c6h,020h	;cbbb   MS$="チチハ、30めマエカラ、_ヒ゛フ_ニ アタマカ゛ アカ゛ラナカッタラシイ。_ヒ゛フ_ハチチニ シュクタ゛イヲヤッテオクヨウ イイツケテ テ゛テイッテ シマッタ。 ソレヲ ミテイタ コクシ゛ンテンインカ゛ チチヲ ハケ゛マシテイル。":
	defb 0b1h,0c0h,0cfh,0b6h,0deh,020h,0b1h,0b6h,0deh,0d7h,0c5h,0b6h,0afh,0c0h,0d7h,0bch,0b2h,0a1h,05fh,0cbh,0deh,0cch,05fh,0cah	;cbd3
	defb 0c1h,0c1h,0c6h,020h,0bch,0adh,0b8h,0c0h,0deh,0b2h,0a6h,0d4h,0afh,0c3h,0b5h,0b8h,0d6h,0b3h,020h,0b2h,0b2h,0c2h,0b9h,0c3h	;cbeb
	defb 020h,0c3h,0deh,0c3h,0b2h,0afh,0c3h,020h,0bch,0cfh,0afh,0c0h,0a1h,020h,0bfh,0dah,0a6h,020h,0d0h,0c3h,0b2h,0c0h,020h,0bah	;cc03
	defb 0b8h,0bch,0deh,0ddh,0c3h,0ddh,0b2h,0ddh,0b6h,0deh,020h,0c1h,0c1h,0a6h,020h,0cah,0b9h,0deh,0cfh,0bch,0c3h,0b2h,0d9h,0a1h	;cc1b
	defb 022h,03ah	;cc33
	defb 08dh,020h,00eh,0d0h,007h	;cc35   GOSUB 2000
	defb 000h
l27520_fin:
;     ¡El chico que tengo al lado es George McFly!
;     Era mi padre.
;     Por lo visto mi padre ya no se atrevia con Biff hace 30 anios. Biff le ordeno que le hiciera los deberes y se fue. Un empleado negro que lo ha visto esta animando a mi padre.
l27530:	defw l27530_fin,27530		;cc3b   27530
	defb 08ch,020h,00eh,03ch,000h,03ah	;cc3f   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;cc45   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0dah,06bh,02ch,00eh,070h,017h,02ch,00eh,0a2h,06ch,02ch,00eh,0b6h,06ch,02ch,00eh,070h	;cc4b   ON L GOSUB 27610,6000,27810,27830,6000,28110,28210,6000,28410,6000,6000,5000
	defb 017h,02ch,00eh,0ceh,06dh,02ch,00eh,032h,06eh,02ch,00eh,070h,017h,02ch,00eh,0fah,06eh,02ch,00eh,070h,017h,02ch,00eh,070h	;cc63
	defb 017h,02ch,00eh,088h,013h	;cc7b
	defb 000h
l27530_fin:
l27540:	defw l27540_fin,27540		;cc81   27540
	defb 089h,020h,00eh,08ah,06bh	;cc85   GOTO 27530
	defb 000h
l27540_fin:

; Mirar, hablar y preguntar a su padre, al duenio y a Goldie Wilson
l27600:	defw l27600_fin,27600		;cc8b   27600
	defb 03ah,08fh,0e6h	;cc8f   '
	defb 000h
l27600_fin:
l27610:	defw l27610_fin,27610		;cc93   27610
	defb 08ch,020h,00eh,0dah,06bh,03ah	;cc97   RESTORE 27610:
	defb 084h,020h,031h,02ch,0c1h,0c1h,0b5h,0d4h,02ch,0c3h,0ddh,0b2h,0ddh	;cc9d   DATA 1,チチオヤ,テンイン
	defb 000h
l27610_fin:
;     Mi padre
;     Empleado
l27620:	defw l27620_fin,27620		;ccab   27620
	defb 08dh,020h,00eh,064h,000h,03ah	;ccaf   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0eeh,06bh,02ch,00eh,0f8h,06bh	;ccb5   ON L GOTO 27630,27640
	defb 000h
l27620_fin:
l27630:	defw l27630_fin,27630		;ccc3   27630
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,020h,0b5h,0bfh,0d9h,0b5h,0bfh,0d9h,020h,0c1h,0c1h,0a6h,0d0h,0c0h,0a1h	;ccc7   MS$="ホ゛クハ、 オソルオソル チチヲミタ。 マチカ゛イナイ。 ホ゛クハ オト゛ロクトトモニ コノコロカラタ゛ラシナイチチニ カ゛ッカリシテシマッタ。":
	defb 020h,0cfh,0c1h,0b6h,0deh,0b2h,0c5h,0b2h,0a1h,020h,0ceh,0deh,0b8h,0cah,020h,0b5h,0c4h,0deh,0dbh,0b8h,0c4h,0c4h,0d3h,0c6h	;ccdf
	defb 020h,0bah,0c9h,0bah,0dbh,0b6h,0d7h,0c0h,0deh,0d7h,0bch,0c5h,0b2h,0c1h,0c1h,0c6h,020h,0b6h,0deh,0afh,0b6h,0d8h,0bch,0c3h	;ccf7
	defb 0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;cd0f
	defb 089h,020h,00eh,0d0h,007h	;cd16   GOTO 2000
	defb 000h
l27630_fin:
;     Mire a mi padre con miedo. No hay duda. Me quede de piedra, y tambien me decepciono que ya entonces fuera tan poca cosa.
l27640:	defw l27640_fin,27640		;cd1c   27640
	defb 04dh,053h,024h,0efh,022h,0bah,0b8h,0bch,0deh,0ddh,0c3h,0ddh,0b2h,0ddh,0cah,020h,0c1h,0c1h,0a6h,0cah,0b9h,0deh,0cfh,0bch	;cd20   MS$="コクシ゛ンテンインハ チチヲハケ゛マシテイルカ゛、 チチハ ナマヘンシ゛ヲ スルハ゛カリタ゛。":
	defb 0c3h,0b2h,0d9h,0b6h,0deh,0a4h,020h,0c1h,0c1h,0cah,020h,0c5h,0cfh,0cdh,0ddh,0bch,0deh,0a6h,020h,0bdh,0d9h,0cah,0deh,0b6h	;cd38
	defb 0d8h,0c0h,0deh,0a1h,022h,03ah	;cd50
	defb 089h,020h,00eh,0d0h,007h	;cd56   GOTO 2000
	defb 000h
l27640_fin:
;     El empleado negro anima a mi padre, pero el solo le contesta con vaguedades.
l27810:	defw l27810_fin,27810		;cd5c   27810
	defb 08ch,020h,00eh,0a2h,06ch,03ah	;cd60   RESTORE 27810:
	defb 084h,020h,032h,02ch,0c1h,0c1h,0b5h,0d4h,02ch,05fh,0cfh,0bdh,0c0h,0b0h,05fh,02ch,0c3h,0ddh,0b2h,0ddh	;cd66   DATA 2,チチオヤ,_マスター_,テンイン
	defb 000h
l27810_fin:
;     Mi padre
;     Duenio
;     Empleado
l27820:	defw l27820_fin,27820		;cd7b   27820
	defb 08dh,020h,00eh,064h,000h,03ah	;cd7f   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0b6h,06ch,02ch,00eh,0c0h,06ch,02ch,00eh,0cah,06ch	;cd85   ON L GOTO  27830,27840,27850
	defb 000h
l27820_fin:
l27830:	defw l27830_fin,27830		;cd98   27830
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,0a4h,0cbh,0deh,0cch,05fh,0c9h,0d6h,0b3h,0c5h,0d4h,0c2h	;cd9c   MS$="「_シ゛ョーシ゛、ヒ゛フ_ノヨウナヤツノ イイナリニナッチャ タ゛メタ゛ヨ。」ト  ホ゛クハ オモワス゛ イッテシマッタ。 チチハ ウサンクサソウニ ホ゛クヲミルト「ホットイテクレ。」トイッタ。":
	defb 0c9h,020h,0b2h,0b2h,0c5h,0d8h,0c6h,0c5h,0afh,0c1h,0ach,020h,0c0h,0deh,0d2h,0c0h,0deh,0d6h,0a1h,0a3h,0c4h,020h,020h,0ceh	;cdb4
	defb 0deh,0b8h,0cah,020h,0b5h,0d3h,0dch,0bdh,0deh,020h,0b2h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0c1h,0c1h,0cah,020h,0b3h	;cdcc
	defb 0bbh,0ddh,0b8h,0bbh,0bfh,0b3h,0c6h,020h,0ceh,0deh,0b8h,0a6h,0d0h,0d9h,0c4h,0a2h,0ceh,0afh,0c4h,0b2h,0c3h,0b8h,0dah,0a1h	;cde4
	defb 0a3h,0c4h,0b2h,0afh,0c0h,0a1h,022h,03ah	;cdfc
	defb 089h,020h,00eh,0d0h,007h	;ce04   GOTO 2000
	defb 000h
l27830_fin:
;     "George, no puedes dejar que un tipo como Biff te mangonee", se me escapo. Mi padre me miro con desconfianza y dijo: "Dejame en paz".
l27840:	defw l27840_fin,27840		;ce0a   27840
	defb 04dh,053h,024h,0efh,022h,05fh,0cfh,0bdh,0c0h,0b0h,05fh,0cah,0a2h,0c2h,0b2h,0b6h,020h,0c1h,0aeh,0b3h,0d3h,0ddh,0b6h,0deh	;ce0e   MS$="_マスター_ハ「ツイカ チョウモンカ゛ ナインナラ テ゛テイッテクレナイカ。」":
	defb 020h,0c5h,0b2h,0ddh,0c5h,0d7h,020h,0c3h,0deh,0c3h,0b2h,0afh,0c3h,0b8h,0dah,0c5h,0b2h,0b6h,0a1h,0a3h,022h,03ah	;ce26
	defb 089h,020h,00eh,0d0h,007h	;ce3c   GOTO 2000
	defb 000h
l27840_fin:
;     El duenio: "Si no vas a pedir nada mas, ¿te importaria marcharte?"
l27850:	defw l27850_fin,27850		;ce42   27850
	defb 04dh,053h,024h,0efh,022h,0bah,0b8h,0bch,0deh,0ddh,0c3h,0ddh,0b2h,0ddh,0c4h,020h,0cah,0c5h,0bch,0a6h,020h,0bdh,0d9h,0c4h	;ce46   MS$="コクシ゛ンテンイント ハナシヲ スルト「ワタシハ、_コ゛ールテ゛ィ・ウィルソン_。ワタシハ イッショウヲ コンナトコロテ゛ オワラセマセンヨ。」ト イキコ゛ンテ゛イル。 ソレモソノハス゛、 ミライノシチョウ ナンタ゛カラ。":
	defb 0a2h,0dch,0c0h,0bch,0cah,0a4h,05fh,0bah,0deh,0b0h,0d9h,0c3h,0deh,0a8h,0a5h,0b3h,0a8h,0d9h,0bfh,0ddh,05fh,0a1h,0dch,0c0h	;ce5e
	defb 0bch,0cah,020h,0b2h,0afh,0bch,0aeh,0b3h,0a6h,020h,0bah,0ddh,0c5h,0c4h,0bah,0dbh,0c3h,0deh,020h,0b5h,0dch,0d7h,0beh,0cfh	;ce76
	defb 0beh,0ddh,0d6h,0a1h,0a3h,0c4h,020h,0b2h,0b7h,0bah,0deh,0ddh,0c3h,0deh,0b2h,0d9h,0a1h,020h,0bfh,0dah,0d3h,0bfh,0c9h,0cah	;ce8e
	defb 0bdh,0deh,0a4h,020h,0d0h,0d7h,0b2h,0c9h,0bch,0c1h,0aeh,0b3h,020h,0c5h,0ddh,0c0h,0deh,0b6h,0d7h,0a1h,022h,03ah	;cea6
	defb 089h,020h,00eh,0d0h,007h	;cebc   GOTO 2000
	defb 000h
l27850_fin:
;     Hable con el empleado negro. "Me llamo Goldie Wilson. No pienso pasarme la vida en un sitio como este", dice muy decidido. Y no me extrania: es el futuro alcalde.
l28110:	defw l28110_fin,28110		;cec2   28110
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,0a4h,0bch,0deh,0aeh,0b0h,0bch,0deh,0a5h,0cfh,0b8h,0cch	;cec6   MS$="「_シ゛ョーシ゛、シ゛ョーシ゛・マクフライ_タ゛ロ?」ホ゛クカ゛ キクト、チチハ ウサンクサケ゛ニ ホ゛クヲミテイッタ。「ソウタ゛ケト゛、キミハタ゛レナンタ゛。」":
	defb 0d7h,0b2h,05fh,0c0h,0deh,0dbh,03fh,0a3h,0ceh,0deh,0b8h,0b6h,0deh,020h,0b7h,0b8h,0c4h,0a4h,0c1h,0c1h,0cah,020h,0b3h,0bbh	;cede
	defb 0ddh,0b8h,0bbh,0b9h,0deh,0c6h,020h,0ceh,0deh,0b8h,0a6h,0d0h,0c3h,0b2h,0afh,0c0h,0a1h,0a2h,0bfh,0b3h,0c0h,0deh,0b9h,0c4h	;cef6
	defb 0deh,0a4h,0b7h,0d0h,0cah,0c0h,0deh,0dah,0c5h,0ddh,0c0h,0deh,0a1h,0a3h,022h,03ah	;cf0e
	defb 089h,020h,00eh,0d0h,007h	;cf1e   GOTO 2000
	defb 000h
l28110_fin:
;     "¿Eres George? ¿George McFly?", le pregunte. Mi padre me miro con desconfianza: "Si, ¿y tu quien eres?"

; Seguir a su padre (escena 16) o ir a casa de Doc (18), aunque no se haya mirado la guia
l28210:	defw l28210_fin,28210		;cf24   28210
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0b2h,0c2h,0c9h,0cfh,0c6h,0b6h,020h,0c3h,0deh,0c3h,0b2h,0afh,0c3h,0bch,0cfh	;cf28   MS$="チチハ イツノマニカ テ゛テイッテシマッタ。ホ゛クハ チチヲサカ゛スタメ イソイテ゛ ミセヲテ゛タ。":
	defb 0afh,0c0h,0a1h,0ceh,0deh,0b8h,0cah,020h,0c1h,0c1h,0a6h,0bbh,0b6h,0deh,0bdh,0c0h,0d2h,020h,0b2h,0bfh,0b2h,0c3h,0deh,020h	;cf40
	defb 0d0h,0beh,0a6h,0c3h,0deh,0c0h,0a1h,022h,03ah	;cf58
	defb 08dh,020h,00eh,0d0h,007h,03ah	;cf61   GOSUB 2000:
	defb 053h,043h,0efh,00fh,010h,03ah	;cf67   SC=16:
	defb 08eh,020h,00eh,048h,071h	;cf6d   RETURN 29000
	defb 000h
l28210_fin:
;     Mi padre se ha ido sin que me diera cuenta. Sali corriendo del local a buscarlo.
l28410:	defw l28410_fin,28410		;cf73   28410
	defb 08ch,020h,00eh,0fah,06eh,03ah	;cf77   RESTORE 28410:
	defb 084h,020h,031h,02ch,0bfh,0c4h,02ch,05fh,0c4h,0deh,0b8h,05fh,0c9h,0b2h,0b4h	;cf7d   DATA 1,ソト,_ト゛ク_ノイエ
	defb 000h
l28410_fin:
;     Fuera
;     Casa de Doc
l28420:	defw l28420_fin,28420		;cf8d   28420
	defb 08dh,020h,00eh,064h,000h,03ah	;cf91   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,00eh,06fh,02ch,00eh,022h,06fh	;cf97   ON L GOTO  28430,28450
	defb 000h
l28420_fin:
l28430:	defw l28430_fin,28430		;cfa6   28430
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0b2h,0c2h,0c9h,0cfh,0c6h,0b6h,020h,0c3h,0deh,0c3h,0b2h,0afh,0c3h,0bch,0cfh	;cfaa   MS$="チチハ イツノマニカ テ゛テイッテシマッタ。 シカタナク、ホ゛クハ ミセヲ テ゛ルコトニシタ。":
	defb 0afh,0c0h,0a1h,020h,0bch,0b6h,0c0h,0c5h,0b8h,0a4h,0ceh,0deh,0b8h,0cah,020h,0d0h,0beh,0a6h,020h,0c3h,0deh,0d9h,0bah,0c4h	;cfc2
	defb 0c6h,0bch,0c0h,0a1h,022h,03ah	;cfda
	defb 08dh,020h,00eh,0d0h,007h,03ah	;cfe0   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;cfe6   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0d0h,0beh,0a6h,0c3h,0deh,0c0h,0c4h,0bah,0dbh,0c3h,0deh,020h,0bch,0deh,0c3h,0ddh,0bch,0ach,0c3h	;cfec   MS$="ミセヲテ゛タトコロテ゛ シ゛テンシャテ゛ハシル チチヲ ミツケタ。イソイテ゛ アトヲオイカケナキャ":
	defb 0deh,0cah,0bch,0d9h,020h,0c1h,0c1h,0a6h,020h,0d0h,0c2h,0b9h,0c0h,0a1h,0b2h,0bfh,0b2h,0c3h,0deh,020h,0b1h,0c4h,0a6h,0b5h	;d004
	defb 0b2h,0b6h,0b9h,0c5h,0b7h,0ach,022h,03ah	;d01c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d024   GOSUB 2000:
	defb 053h,043h,0efh,00fh,010h,03ah	;d02a   SC=16:
	defb 08eh,020h,00eh,048h,071h	;d030   RETURN 29000
	defb 000h
l28430_fin:
;     Mi padre se ha ido sin que me diera cuenta. No me quedaba nada que hacer alli, asi que sali del local.
;     Nada mas salir vi a mi padre alejarse en bicicleta. ¡Tengo que seguirlo, deprisa!
l28450:	defw l28450_fin,28450		;d036   28450
	defb 08bh,020h,041h,044h,020h,0dah	;d03a   IF AD THEN
	defb 020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0c4h,0deh,0b8h,05fh,0c6h,0b1h,0afh,0c3h,020h,0d0h,0d7h,0b2h	;d040    MS$="ホ゛クハ、_ト゛ク_ニアッテ ミライニモト゛ルホウホウヲ ソウタ゛ンスルコトニシタ。":
	defb 0c6h,0d3h,0c4h,0deh,0d9h,0ceh,0b3h,0ceh,0b3h,0a6h,020h,0bfh,0b3h,0c0h,0deh,0ddh,0bdh,0d9h,0bah,0c4h,0c6h,0bch,0c0h,0a1h	;d058
	defb 022h,03ah	;d070
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d072   GOSUB 2000:
	defb 053h,043h,0efh,00fh,012h,03ah	;d078   SC=18:
	defb 08eh,020h,00eh,048h,071h	;d07e   RETURN 29000
	defb 000h
l28450_fin:
;     Decidi ir a ver a Doc y preguntarle como volver al futuro.
l28460:	defw l28460_fin,28460		;d084   28460
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c3h,0deh,0ddh,0dch,0c1h,0aeh,0b3h,0c3h,0deh,020h,05fh,0c4h,0deh,0b8h	;d088   MS$="ホ゛クハ テ゛ンワチョウテ゛ _ト゛ク_ノシ゛ュウショヲ シラヘ゛、_ト゛ク_ニ チョクセツ アイニイクコトニシタ。":
	defb 05fh,0c9h,0bch,0deh,0adh,0b3h,0bch,0aeh,0a6h,020h,0bch,0d7h,0cdh,0deh,0a4h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0c1h,0aeh	;d0a0
	defb 0b8h,0beh,0c2h,020h,0b1h,0b2h,0c6h,0b2h,0b8h,0bah,0c4h,0c6h,0bch,0c0h,0a1h,022h,03ah	;d0b8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d0c9   GOSUB 2000:
	defb 053h,043h,0efh,00fh,012h,03ah	;d0cf   SC=18:
	defb 08eh,020h,00eh,048h,071h	;d0d5   RETURN 29000
	defb 000h
l28460_fin:
;     Busque la direccion de Doc en la guia y decidi ir a verlo en persona.

; Guarda las variables y carga NO2
l29000:	defw l29000_fin,29000		;d0db   29000
	defb 04dh,053h,024h,0efh,022h,0bch,0cah,0deh,0d7h,0b8h,020h,0b5h,0cfh,0c1h,020h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;d0df   MS$="シハ゛ラク オマチ クタ゛サイ。":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d0f6   GOSUB 2000:
	defb 08dh,020h,00eh,020h,01ch,03ah	;d0fc   GOSUB 7200:
	defb 08ah,020h,022h,06eh,06fh,032h	;d102   RUN "no2
	defb 000h
l29000_fin:
;     Espera un momento, por favor.

; Final malo: otra vez desde el titulo, o NEW, que borra el programa y deja el BASIC
l40000:	defw l40000_fin,40000		;d109   40000
	defb 04dh,053h,024h,0efh,022h,0b1h,0c5h,0c0h,0c9h,020h,0ceh,0deh,0b3h,0b9h,0ddh,0cah,020h,0bah,0bah,0c3h,0deh,020h,0b5h,0dch	;d10d   MS$="アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス。 モウイチト゛ チョウセン シマスカ?":
	defb 0d8h,0c3h,0deh,0bdh,0a1h,020h,0d3h,0b3h,0b2h,0c1h,0c4h,0deh,020h,0c1h,0aeh,0b3h,0beh,0ddh,020h,0bch,0cfh,0bdh,0b6h,03fh	;d125
	defb 022h,03ah	;d13d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d13f   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;d145   GOSUB 500:
	defb 08bh,020h,053h,031h,020h,0dah	;d14b   IF S1 THEN
	defb 020h,094h,020h	;d151    NEW 
	defb 03ah,0a1h,020h,08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h	;d154   ELSE RUN "autoexec.bas
	defb 000h
l40000_fin:
;     Tu aventura termina aqui. ¿Quieres volver a intentarlo?

; Los errores: 53 (fichero que no esta), 69 (error de lectura) y 68 (protegido), avisa y reintenta; 54 (ya abierto), solo pide la barra; cualquier otro, un pitido y otra vez lo mismo. Sin disco el error es el 70, asi que pita y no dice que pasa
l45000:	defw l45000_fin,45000		;d167   45000
	defb 03ah,08fh,0e6h	;d16b   '
	defb 000h
l45000_fin:
l45005:	defw l45005_fin,45005		;d16f   45005
	defb 08dh,020h,00eh,02ch,001h	;d173   GOSUB 300
	defb 000h
l45005_fin:
l45010:	defw l45010_fin,45010		;d179   45010
	defb 08bh,020h,0e2h,0efh,00fh,036h,020h,0dah	;d17d   IF ERR=54 THEN
	defb 020h,0b4h,020h,023h,013h,03ah	;d185    CLOSE #2:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;d18b   GOSUB 4000:
	defb 0a7h	;d191   RESUME
	defb 000h
l45010_fin:
l45020:	defw l45020_fin,45020		;d193   45020
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;d197   IF ERR=53 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,05fh,0b6h,0deh,020h,0c1h,0b6h,0deh,0b2h,0cfh,0bdh	;d19f    MS$="_テ゛ィスケット_カ゛ チカ゛イマス _テ゛ィスク_ヲ カクニン シテクタ゛サイ。":
	defb 020h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0a6h,020h,0b6h,0b8h,0c6h,0ddh,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h	;d1b7
	defb 03ah	;d1cf
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d1d0   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;d1d6   GOSUB 4000:
	defb 0a7h	;d1dc   RESUME
	defb 000h
l45020_fin:
;     El disquete no es el que toca. Compruebalo, por favor.
l45030:	defw l45030_fin,45030		;d1de   45030
	defb 08bh,020h,0e2h,0efh,00fh,045h,020h,0dah	;d1e2   IF ERR=69 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0b6h,0deh,020h,0cah,0b2h,0afh,0c3h,0b2h,0cfh,0beh,0ddh	;d1ea    MS$="_テ゛ィスク_カ゛ ハイッテイマセン _テ゛ィスク_ヲ イレテクタ゛サイ。":
	defb 020h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0a6h,020h,0b2h,0dah,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;d202
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d217   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;d21d   GOSUB 4000:
	defb 0a7h	;d223   RESUME
	defb 000h
l45030_fin:
;     No hay ningun disco puesto. Mete el disco, por favor.
l45040:	defw l45040_fin,45040		;d225   45040
	defb 08bh,020h,0e2h,0efh,00fh,044h,020h,0dah	;d229   IF ERR=68 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0c6h,020h,05fh,0d7h,0b2h,0c4h,0cch,0dfh,0dbh,0c3h,0b8h	;d231    MS$="_テ゛ィスク_ニ _ライトフ゜ロテクト_カ゛ カカッテイマス ハス゛シテクタ゛サイ。":
	defb 0c4h,05fh,0b6h,0deh,020h,0b6h,0b6h,0afh,0c3h,0b2h,0cfh,0bdh,020h,0cah,0bdh,0deh,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h	;d249
	defb 022h,03ah	;d261
	defb 08dh,020h,00eh,0d0h,007h,03ah	;d263   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;d269   GOSUB 4000:
	defb 0b4h,020h,023h,013h,03ah	;d26f   CLOSE #2:
	defb 0a7h,020h,00eh,070h,017h	;d274   RESUME 6000
	defb 000h
l45040_fin:
;     El disco esta protegido contra escritura. Quitale la proteccion, por favor.
l45050:	defw l45050_fin,45050		;d27a   45050
	defb 0c0h,03ah	;d27e   BEEP:
	defb 0a7h	;d280   RESUME
	defb 000h
l45050_fin:

; No hay mas lineas
	defw 00000h		;d282
