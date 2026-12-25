; Back to the Future (Pony, 1986; programa de Data West) para MSX2, en dos discos: las escenas 16 a 31, 243 lineas
; Es el fichero NO2. El mismo programa, solo en texto: src/no2.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A    una direccion y el sector del dibujo (linea 1040)
;   A$   las opciones del menu; y, sin parentesis, la letra que se escribe
;   A%   lo que devuelve la rutina de dibujar; no se mira
;   AD   1 si se sabe la direccion de Doc en 1955
;   B    la columna del texto, de 1 a 41; y una direccion (linea 1040)
;   BF   los puntos malos: con dos ya no hay final bueno; con tres, Marty desaparece en el baile
;   C    1 mientras se escribe un menu: sin margen
;   D    0xDC10, donde se dejan las variables al cambiar de programa
;   DA   1 si no ha querido llevar a Lorraine al baile
;   DE   1 si se ha dejado sin hablar con Doc por telefono
;   EI   1 si ha ido al cine
;   FI$  el nombre del fichero del dibujo
;   HE   HEC: 1 si vuelve con el conversor de Doc
;   I    cuentas
;   I$   lo leido del disco
;   KJ   lo mismo, dentro de una abreviatura
;   KK   por que letra va el texto
;   KN   1 si se escribe en hiragana
;   L    la opcion elegida, desde 1
;   L1   la opcion donde esta la barra
;   M    cuantas opciones tiene el menu, menos una
;   MO   MOT(0) a MOT(11): 1 si lleva esa cosa del equipaje
;   MS$  el texto que se va a escribir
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


; La orden para volver a grabar el programa
l1:	defw l1_fin,1		;8001   1
	defb 03ah,08fh,0e6h,053h,041h,056h,045h,022h,04eh,06fh,032h,022h	;8005   'SAVE"No2"
	defb 000h
l1_fin:

; Preparativos, y si toca, pide el disco 2 (46000)
l5:	defw l5_fin,5		;8012   5
	defb 092h,020h,00fh,0c8h,02ch,00ch,0ffh,0d8h,03ah	;8016   CLEAR 200,&HD8FF:
	defb 0cdh,0b7h,0efh,013h	;801f   MAXFILES=2
	defb 000h
l5_fin:
l7:	defw l7_fin,7		;8024   7
	defb 095h,020h,090h,020h,08dh,020h,00eh,070h,017h,03ah	;8028   ON STOP GOSUB 6000:
	defb 090h,020h,095h	;8032   STOP ON
	defb 000h
l7_fin:
l10:	defw l10_fin,10		;8036   10
	defb 0ach,020h,041h,0f2h,05ah,03ah	;803a   DEFINT A-Z:
	defb 097h,0ddh,011h,0efh,00ch,000h,0dbh,03ah	;8040   DEFUSR0=&HDB00:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0c8h,0afh	;8048   ON ERROR GOTO 45000
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8052   20
	defb 086h,020h,041h,024h,028h,00fh,00bh,029h,02ch,04dh,04fh,054h,028h,00fh,00bh,029h,02ch,056h,052h,028h,00fh,00eh,029h,03ah	;8056   DIM A$(11),MOT(11),VR(14):
	defb 08dh,020h,00eh,058h,01bh	;806e   GOSUB 7000
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8074   30
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h,03ah	;8078   OPEN "GRP:" FOR OUTPUT AS #1:
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h	;808c   COLOR 15,0,0
	defb 000h
l30_fin:
l35:	defw l35_fin,35		;8095   35
	defb 08dh,020h,00eh,0b0h,0b3h	;8099   GOSUB 46000
	defb 000h
l35_fin:

; La paleta, otra vez
l40:	defw l40_fin,40		;809f   40
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;80a3   COLOR=(0,0,0,0):
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,018h,029h,03ah	;80af   COLOR=(1,0,0,7):
	defb 0bdh,0efh,028h,013h,02ch,018h,02ch,011h,02ch,011h,029h	;80bb   COLOR=(2,7,0,0)
	defb 000h
l40_fin:
l43:	defw l43_fin,43		;80c7   43
	defb 0bdh,0efh,028h,014h,02ch,018h,02ch,011h,02ch,018h,029h,03ah	;80cb   COLOR=(3,7,0,7):
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,018h,02ch,011h,029h,03ah	;80d7   COLOR=(4,0,7,0):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,018h,02ch,018h,029h	;80e3   COLOR=(5,0,7,7)
	defb 000h
l43_fin:
l47:	defw l47_fin,47		;80ef   47
	defb 0bdh,0efh,028h,017h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;80f3   COLOR=(6,7,7,0):
	defb 0bdh,0efh,028h,018h,02ch,018h,02ch,018h,02ch,018h,029h	;80ff   COLOR=(7,7,7,7)
	defb 000h
l47_fin:

; Las doce ordenes del menu: mirar, enseniar, hablar, decir, escuchar, preguntar, buscar, coger, ir, usar, no hacer nada y SAVE
l60:	defw l60_fin,60		;810b   60
	defb 084h,020h,031h,031h,02ch,0d0h,0d9h,02ch,0d0h,0beh,0d9h,02ch,0cah,0c5h,0bdh,02ch,0b2h,0b3h,02ch,0b7h,0b8h,02ch,0c0h,0bdh	;810f   DATA 11,ミル,ミセル,ハナス,イウ,キク,タス゛ネル,サカ゛ス,トル,イク,ツカウ,ナニモシナイ,SAVE
	defb 0deh,0c8h,0d9h,02ch,0bbh,0b6h,0deh,0bdh,02ch,0c4h,0d9h,02ch,0b2h,0b8h,02ch,0c2h,0b6h,0b3h,02ch,0c5h,0c6h,0d3h,0bch,0c5h	;8127
	defb 0b2h,02ch,053h,041h,056h,045h	;813f
	defb 000h
l60_fin:

; De la 32 en adelante, a NO3. Tambien es la salida de la escena 21 sin haber salvado al padre, que pone SC = 39
l65:	defw l65_fin,65		;8146   65
	defb 08bh,020h,053h,043h,0eeh,00fh,01fh,020h,0dah	;814a   IF SC>31 THEN
	defb 00eh,0f2h,05dh	;8153   24050
	defb 000h
l65_fin:

; A la escena SC, de la 16 a la 31
l70:	defw l70_fin,70		;8157   70
	defb 095h,020h,053h,043h,0f2h,00fh,00fh,020h,089h,020h,00eh,010h,027h,02ch,00eh,0d2h,028h,02ch,00eh,082h,02dh,02ch,00eh,02ch	;815b   ON SC-15 GOTO 10000,10450,11650,13100,14200,15250,16750,16900,17150,17300,20000,21500,23000,23090,23500,24000
	defb 033h,02ch,00eh,078h,037h,02ch,00eh,092h,03bh,02ch,00eh,06eh,041h,02ch,00eh,004h,042h,02ch,00eh,0feh,042h,02ch,00eh,094h	;8173
	defb 043h,02ch,00eh,020h,04eh,02ch,00eh,0fch,053h,02ch,00eh,0d8h,059h,02ch,00eh,032h,05ah,02ch,00eh,0cch,05bh,02ch,00eh,0c0h	;818b
	defb 05dh	;81a3
	defb 000h
l70_fin:

; Un menu: lee cuantas opciones hay y las escribe a la derecha
l90:	defw l90_fin,90		;81a5   90
	defb 03ah,08fh,0e6h,043h,04fh,04dh,04dh,041h,04eh,044h	;81a9   'COMMAND
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;81b4   100
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;81b8   GOSUB 3000:
	defb 087h,020h,04dh,03ah	;81be   READ M:
	defb 043h,0efh,012h	;81c2   C=1
	defb 000h
l100_fin:
l105:	defw l105_fin,105		;81c6   105
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04dh,03ah	;81ca   FOR I=0 TO M:
	defb 087h,020h,041h,024h,028h,049h,029h,03ah	;81d4   READ A$(I):
	defb 0c3h,028h,01ch,090h,001h,02ch,028h,049h,0f1h,013h,029h,0f3h,019h,029h,03ah	;81dc   PRESET(400,(I+2)*8):
	defb 04dh,053h,024h,0efh,041h,024h,028h,049h,029h,03ah	;81eb   MS$=A$(I):
	defb 08dh,020h,00eh,0d0h,007h,03ah	;81f5   GOSUB 2000:
	defb 083h	;81fb   NEXT
	defb 000h
l105_fin:

; Elegir, como en NO1
l110:	defw l110_fin,110		;81fd   110
	defb 059h,04fh,04dh,024h,0efh,022h,022h,03ah	;8201   YOM$="":
	defb 04ch,0efh,011h,03ah	;8209   L=0:
	defb 04ch,031h,0efh,011h,03ah	;820d   L1=0:
	defb 043h,0efh,011h	;8212   C=0
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;8216   120
	defb 08bh,020h,059h,04fh,04dh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,0d2h,000h	;821a   IF YOM$=CHR$(13) GOTO 210
	defb 000h
l120_fin:
l125:	defw l125_fin,125		;822e   125
	defb 0afh,028h,01ch,089h,001h,02ch,00fh,00fh,0f1h,04ch,0f3h,019h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,016h,0f1h,04ch,0f3h	;8232   LINE(393,15+L*8)-(511,22+L*8),1,BF,XOR:
	defb 019h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;824a
	defb 04ch,0efh,04ch,031h	;8254   L=L1
	defb 000h
l125_fin:
l130:	defw l130_fin,130		;8259   130
	defb 059h,04fh,04dh,024h,0efh,085h,024h,028h,012h,029h,03ah	;825d   YOM$=INPUT$(1):
	defb 059h,04fh,0efh,0ffh,095h,028h,059h,04fh,04dh,024h,029h,03ah	;8268   YO=ASC(YOM$):
	defb 04ch,031h,0efh,04ch,0f1h,028h,059h,04fh,0efh,00fh,01eh,029h,0f2h,028h,059h,04fh,0efh,00fh,01fh,029h	;8274   L1=L+(YO=30)-(YO=31)
	defb 000h
l130_fin:
l135:	defw l135_fin,135		;8289   135
	defb 08bh,020h,04ch,031h,0efh,0eeh,04dh,0f1h,012h,020h,0dah	;828d   IF L1=>M+1 THEN
	defb 020h,04ch,031h,0efh,011h	;8298    L1=0
	defb 000h
l135_fin:
l136:	defw l136_fin,136		;829e   136
	defb 08bh,020h,04ch,031h,0f0h,011h,020h,0dah	;82a2   IF L1<0 THEN
	defb 020h,04ch,031h,0efh,04dh	;82aa    L1=M
	defb 000h
l136_fin:
l140:	defw l140_fin,140		;82b0   140
	defb 0afh,028h,01ch,089h,001h,02ch,00fh,00fh,0f1h,04ch,031h,0f3h,019h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,016h,0f1h,04ch	;82b4   LINE(393,15+L1*8)-(511,22+L1*8),1,BF,XOR
	defb 031h,0f3h,019h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h	;82cc
	defb 000h
l140_fin:
l200:	defw l200_fin,200		;82d8   200
	defb 089h,020h,00eh,078h,000h	;82dc   GOTO 120
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;82e2   210
	defb 04ch,0efh,04ch,0f1h,012h,03ah	;82e6   L=L+1:
	defb 08dh,020h,00eh,0b8h,00bh	;82ec   GOSUB 3000
	defb 000h
l210_fin:

; Borra la zona de los textos, de la fila 160 abajo
l300:	defw l300_fin,300		;82f2   300
	defb 0afh,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h,03ah	;82f6   LINE(0,160)-(511,211),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;830c   PRESET(0,160):
	defb 08eh	;8314   RETURN
	defb 000h
l300_fin:

; La pregunta Yes / No. S1 = 0 es que si. La barra empieza donde se quedo en la pregunta anterior
l500:	defw l500_fin,500		;8316   500
	defb 03ah,08fh,0e6h,059h,045h,053h,020h,04eh,04fh	;831a   'YES NO
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8324   510
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8328   GOSUB 3000:
	defb 059h,04eh,024h,0efh,022h,022h	;832e   YN$=""
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;8335   520
	defb 0c3h,028h,01ch,090h,001h,02ch,00fh,010h,029h,03ah	;8339   PRESET(400,16):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,020h,06fh,072h,020h,04eh,06fh,03fh,022h	;8343   PRINT #1,"Yes or No?"
	defb 000h
l520_fin:
;     ¿Si o no?
l530:	defw l530_fin,530		;8355   530
	defb 0c3h,028h,01ch,0a6h,001h,02ch,00fh,020h,029h,03ah	;8359   PRESET(422,32):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,022h,03ah	;8363   PRINT #1,"Yes":
	defb 0c3h,028h,01ch,0a6h,001h,02ch,00fh,030h,029h,03ah	;836e   PRESET(422,48):
	defb 091h,020h,023h,012h,02ch,022h,04eh,06fh,022h	;8378   PRINT #1,"No"
	defb 000h
l530_fin:
;     Si
l550:	defw l550_fin,550		;8382   550
	defb 08bh,020h,059h,04eh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,06ch,002h	;8386   IF YN$=CHR$(13) GOTO 620
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8399   560
	defb 0afh,028h,01ch,0a4h,001h,02ch,00fh,020h,0f1h,053h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h,053h	;839d   LINE(420,32+S*16)-(464,38+S*16),1,BF,XOR:
	defb 0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;83b5
	defb 053h,0efh,053h,031h	;83c1   S=S1
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;83c6   570
	defb 059h,04eh,024h,0efh,085h,024h,028h,012h,029h,03ah	;83ca   YN$=INPUT$(1):
	defb 059h,04eh,0efh,0ffh,095h,028h,059h,04eh,024h,029h,03ah	;83d4   YN=ASC(YN$):
	defb 053h,031h,0efh,053h,031h,0f1h,028h,059h,04eh,0efh,00fh,01eh,029h,0f2h,028h,059h,04eh,0efh,00fh,01fh,029h	;83df   S1=S1+(YN=30)-(YN=31)
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;83f5   580
	defb 08bh,020h,053h,031h,0f0h,011h,020h,0dah	;83f9   IF S1<0 THEN
	defb 020h,053h,031h,0efh,011h	;8401    S1=0
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8407   590
	defb 08bh,020h,053h,031h,0eeh,012h,020h,0dah	;840b   IF S1>1 THEN
	defb 020h,053h,031h,0efh,012h	;8413    S1=1
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8419   600
	defb 0afh,028h,01ch,0a4h,001h,02ch,00fh,020h,0f1h,053h,031h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h	;841d   LINE(420,32+S1*16)-(464,38+S1*16),1,BF,XOR
	defb 053h,031h,0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h	;8435
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8443   610
	defb 089h,020h,00eh,026h,002h	;8447   GOTO 550
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;844d   620
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8451   GOSUB 3000:
	defb 089h,020h,00eh,02ch,001h	;8457   GOTO 300
	defb 000h
l620_fin:

; Pintar el dibujo PN: borra el hueco, abre el fichero solo para saber su primer cluster (bytes 26 y 27 de su ficha), lo pasa a sector y llama a 0xDB00
l1000:	defw l1000_fin,1000		;845d   1000
	defb 03ah,08fh,0e6h,050h,049h,043h,054h,055h,052h,045h	;8461   'PICTURE
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;846c   1010
	defb 0afh,028h,018h,02ch,00fh,023h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,092h,029h,02ch,011h,02ch,042h,046h,03ah	;8470   LINE(7,35)-(386,146),0,BF:
	defb 046h,049h,024h,0efh,022h,050h,049h,043h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,050h,04eh,029h,02ch,013h,029h	;8486   FI$="PIC"+MID$(STR$(PN),2)
	defb 000h
l1010_fin:
l1040:	defw l1040_fin,1040		;849d   1040
	defb 0b0h,020h,046h,049h,024h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;84a1   OPEN FI$ FOR INPUT AS #2:
	defb 041h,0efh,0e7h,028h,023h,013h,029h,03ah	;84b1   A=VARPTR(#2):
	defb 042h,0efh,0ffh,097h,028h,041h,0f1h,012h,029h,0f1h,0ffh,097h,028h,041h,0f1h,013h,029h,0f3h,01ch,000h,001h,0f2h,01dh,045h	;84b9   B=PEEK(A+1)+PEEK(A+2)*256-65536:
	defb 065h,053h,060h,03ah	;84d1
	defb 041h,0efh,0ffh,097h,028h,042h,0f1h,00fh,01ah,029h,0f1h,0ffh,097h,028h,042h,0f1h,00fh,01bh,029h,0f3h,01ch,000h,001h,03ah	;84d5   A=PEEK(B+26)+PEEK(B+27)*256:
	defb 041h,0efh,013h,0f3h,041h,0f1h,019h,03ah	;84ed   A=2*A+8:
	defb 0b4h,020h,023h,013h	;84f5   CLOSE #2
	defb 000h
l1040_fin:
l1045:	defw l1045_fin,1045		;84fa   1045
	defb 098h,020h,00ch,000h,0dch,02ch,041h,020h,0fbh,020h,01ch,000h,001h,03ah	;84fe   POKE &HDC00,A MOD 256:
	defb 098h,020h,00ch,001h,0dch,02ch,0ffh,085h,028h,041h,0f4h,01ch,000h,001h,029h	;850c   POKE &HDC01,INT(A/256)
	defb 000h
l1045_fin:
l1060:	defw l1060_fin,1060		;851c   1060
	defb 041h,025h,0efh,0ddh,011h,028h,041h,025h,029h	;8520   A%=USR0(A%)
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;852a   1070
	defb 089h,020h,00eh,02ch,001h	;852e   GOTO 300
	defb 000h
l1070_fin:

; Escribir MS$: empieza en hiragana; con C = 1 (las opciones de un menu) no deja margen
l2000:	defw l2000_fin,2000		;8534   2000
	defb 04bh,04eh,0efh,012h,03ah	;8538   KN=1:
	defb 042h,0efh,012h,03ah	;853d   B=1:
	defb 08bh,020h,043h,0efh,011h,020h,0dah	;8541   IF C=0 THEN
	defb 020h,091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,022h,03bh	;8548    PRINT #1,"    ";
	defb 000h
l2000_fin:

; Letra a letra: una raya baja cambia entre hiragana y katakana; en hiragana, a cada letra le resta o suma 32
l2010:	defw l2010_fin,2010		;8556   2010
	defb 082h,020h,04bh,04bh,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,04dh,053h,024h,029h	;855a   FOR KK=1 TO LEN(MS$)
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;856b   2020
	defb 041h,024h,0efh,0ffh,083h,028h,04dh,053h,024h,02ch,04bh,04bh,02ch,012h,029h	;856f   A$=MID$(MS$,KK,1)
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;857f   2030
	defb 08bh,020h,041h,024h,0efh,022h,05fh,022h,020h,0dah	;8583   IF A$="_" THEN
	defb 020h,04bh,04eh,0efh,012h,0f2h,04bh,04eh,03ah	;858d    KN=1-KN:
	defb 041h,024h,0efh,022h,022h,03ah	;8596   A$="":
	defb 089h,020h,00eh,03eh,008h	;859c   GOTO 2110
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;85a2   2040
	defb 08bh,020h,028h,041h,024h,0eeh,0efh,022h,0a6h,022h,020h,0f6h,020h,041h,024h,0f0h,0efh,022h,0bfh,022h,029h,020h,0f6h,020h	;85a6   IF (A$>="ヲ" AND A$<="ソ") AND KN THEN
	defb 04bh,04eh,020h,0dah	;85be
	defb 020h,041h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,041h,024h,029h,0f2h,00ch,020h,000h,029h	;85c2    A$=CHR$(ASC(A$)-&H20)
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;85d5   2050
	defb 08bh,020h,028h,041h,024h,0eeh,0efh,022h,0c0h,022h,020h,0f6h,020h,041h,024h,0f0h,0efh,022h,0ddh,022h,029h,020h,0f6h,020h	;85d9   IF (A$>="タ" AND A$<="ン") AND KN THEN
	defb 04bh,04eh,020h,0dah	;85f1
	defb 020h,041h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,041h,024h,029h,0f1h,00ch,020h,000h,029h,03ah	;85f5    A$=CHR$(ASC(A$)+&H20):
	defb 089h,020h,00eh,034h,008h	;8608   GOTO 2100
	defb 000h
l2050_fin:

; Seis abreviaturas: め anio, も mes, や dia, ゆ hora, よ minuto, ら segundo
l2060:	defw l2060_fin,2060		;860e   2060
	defb 08bh,020h,041h,024h,0efh,022h,0f2h,022h,020h,0dah	;8612   IF A$="め" THEN
	defb 020h,041h,024h,0efh,022h,0e8h,0fdh,022h	;861c    A$="ねん"
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8625   2070
	defb 08bh,020h,041h,024h,0efh,022h,0f3h,022h,020h,0dah	;8629   IF A$="も" THEN
	defb 020h,041h,024h,0efh,022h,096h,0deh,0e2h,022h	;8633    A$="か゛つ"
	defb 000h
l2070_fin:
l2075:	defw l2075_fin,2075		;863d   2075
	defb 08bh,020h,041h,024h,0efh,022h,0f4h,022h,020h,0dah	;8641   IF A$="や" THEN
	defb 020h,041h,024h,0efh,022h,0e6h,0e1h,022h	;864b    A$="にち"
	defb 000h
l2075_fin:
l2080:	defw l2080_fin,2080		;8654   2080
	defb 08bh,020h,041h,024h,0efh,022h,0f5h,022h,020h,0dah	;8658   IF A$="ゆ" THEN
	defb 020h,041h,024h,0efh,022h,09ch,0deh,022h	;8662    A$="し゛"
	defb 000h
l2080_fin:
l2085:	defw l2085_fin,2085		;866b   2085
	defb 08bh,020h,041h,024h,0efh,022h,0f6h,022h,020h,0dah	;866f   IF A$="よ" THEN
	defb 020h,041h,024h,0efh,022h,0ech,0dfh,0fdh,022h	;8679    A$="ふ゜ん"
	defb 000h
l2085_fin:
l2090:	defw l2090_fin,2090		;8683   2090
	defb 08bh,020h,041h,024h,0efh,022h,0f7h,022h,020h,0dah	;8687   IF A$="ら" THEN
	defb 020h,041h,024h,0efh,022h,0ebh,0deh,08eh,093h,022h	;8691    A$="ひ゛ょう"
	defb 000h
l2090_fin:

; La escribe; a las 40 letras salta de renglon, aunque parta una palabra
l2100:	defw l2100_fin,2100		;869c   2100
	defb 082h,020h,04bh,04ah,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,041h,024h,029h	;86a0   FOR KJ=1 TO LEN(A$)
	defb 000h
l2100_fin:
l2103:	defw l2103_fin,2103		;86b0   2103
	defb 08bh,020h,042h,0efh,00fh,029h,020h,0dah	;86b4   IF B=41 THEN
	defb 020h,091h,020h,023h,012h,02ch,022h,020h,022h,03ah	;86bc    PRINT #1," ":
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,022h,03bh,03ah	;86c6   PRINT #1,"    ";:
	defb 042h,0efh,012h	;86d3   B=1
	defb 000h
l2103_fin:
l2105:	defw l2105_fin,2105		;86d7   2105
	defb 091h,020h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,04bh,04ah,02ch,012h,029h,03bh,03ah	;86db   PRINT #1,MID$(A$,KJ,1);:
	defb 042h,0efh,042h,0f1h,012h	;86ed   B=B+1
	defb 000h
l2105_fin:
l2107:	defw l2107_fin,2107		;86f3   2107
	defb 083h	;86f7   NEXT
	defb 000h
l2107_fin:
l2110:	defw l2110_fin,2110		;86f9   2110
	defb 083h	;86fd   NEXT
	defb 000h
l2110_fin:
l2130:	defw l2130_fin,2130		;86ff   2130
	defb 091h,020h,023h,012h,02ch,022h,022h	;8703   PRINT #1,""
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;870b   2140
	defb 08eh	;870f   RETURN
	defb 000h
l2140_fin:

; Borra el menu
l3000:	defw l3000_fin,3000		;8711   3000
	defb 0afh,028h,01ch,081h,001h,02ch,00fh,00fh,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,076h,029h,02ch,011h,02ch,042h,046h,03ah	;8715   LINE(385,15)-(511,118),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;872d   PRESET(0,160):
	defb 08eh	;8735   RETURN
	defb 000h
l3000_fin:

; Pide la barra espaciadora, la espera y borra los textos
l4000:	defw l4000_fin,4000		;8737   4000
	defb 091h,020h,023h,012h,02ch,0dfh,00fh,014h,029h,03bh,03ah	;873b   PRINT #1,SPC(20);:
	defb 04dh,053h,024h,0efh,022h,05fh,0bdh,0cdh,0dfh,0b0h,0bdh,0a5h,0b7h,0b0h,05fh,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h,0deh,0bbh	;8746   MS$="_スヘ゜ース・キー_ヲ オシテクタ゛サイ":
	defb 0b2h,022h,03ah	;875e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8761   GOSUB 2000:
	defb 057h,024h,0efh,022h,022h	;8767   W$=""
	defb 000h
l4000_fin:
;     Pulsa la barra espaciadora
l4010:	defw l4010_fin,4010		;876d   4010
	defb 08bh,020h,057h,024h,0efh,022h,020h,022h,020h,0dah	;8771   IF W$=" " THEN
	defb 020h,00eh,02ch,001h	;877b    300
	defb 000h
l4010_fin:
l4020:	defw l4020_fin,4020		;8780   4020
	defb 057h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8784   W$=INPUT$(1):
	defb 089h,020h,00eh,0aah,00fh	;878d   GOTO 4010
	defb 000h
l4020_fin:

; SAVE, igual; de la escena 20 en adelante pide el disco 1 antes y el 2 despues
l5000:	defw l5000_fin,5000		;8793   5000
	defb 03ah,08fh,0e6h,053h,041h,056h,045h	;8797   'SAVE
	defb 000h
l5000_fin:
l5005:	defw l5005_fin,5005		;879f   5005
	defb 08bh,020h,053h,043h,0eeh,00fh,013h,020h,0dah	;87a3   IF SC>19 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,020h,04eh,06fh,031h,0c6h,020h,0b2h,0dah,0b6h,0b4h,0c3h	;87ac    MS$="_テ゛ィスク_ No1ニ イレカエテクタ゛サイ。":
	defb 0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;87c4
	defb 08dh,020h,00eh,0d0h,007h,03ah	;87cc   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;87d2   GOSUB 4000
	defb 000h
l5005_fin:
;     Cambia al disco numero 1, por favor.
l5010:	defw l5010_fin,5010		;87d8   5010
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;87dc   OPEN "save" FOR INPUT AS #2:
	defb 049h,024h,0efh,085h,024h,028h,016h,02ch,013h,029h,03ah	;87ef   I$=INPUT$(5,2):
	defb 08bh,020h,049h,024h,0efh,022h,042h,054h,054h,046h,062h,022h,020h,0dah	;87fa   IF I$="BTTFb" THEN
	defb 020h,0b4h,020h,023h,013h,03ah	;8808    CLOSE #2:
	defb 0d4h,022h,053h,041h,056h,045h,022h,03ah	;880e   KILL"SAVE":
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,013h,020h	;8816   OPEN "save" FOR OUTPUT AS #2 
	defb 03ah,0a1h,020h,0b4h,020h,023h,013h,03ah	;882a   ELSE CLOSE #2:
	defb 0a6h,020h,00fh,03fh	;8832   ERROR 63
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;8837   5020
	defb 08dh,020h,00eh,04ch,01dh,03ah	;883b   GOSUB 7500:
	defb 091h,020h,023h,013h,02ch,022h,042h,054h,054h,046h,062h,022h,03ah	;8841   PRINT #2,"BTTFb":
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;884e   FOR I=1 TO 14:
	defb 091h,020h,023h,013h,02ch,056h,052h,028h,049h,029h,03ah	;8859   PRINT #2,VR(I):
	defb 083h	;8864   NEXT
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;8866   5030
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;886a   FOR I=0 TO 11:
	defb 091h,020h,023h,013h,02ch,04dh,04fh,054h,028h,049h,029h,03ah	;8875   PRINT #2,MOT(I):
	defb 083h,03ah	;8881   NEXT:
	defb 0b4h,020h,023h,013h	;8883   CLOSE #2
	defb 000h
l5030_fin:
l5040:	defw l5040_fin,5040		;8888   5040
	defb 08bh,020h,053h,043h,0eeh,00fh,013h,020h,0dah	;888c   IF SC>19 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,020h,04eh,06fh,032h,0c6h,020h,0b2h,0dah,0b6h,0b4h,0c3h	;8895    MS$="_テ゛ィスク_ No2ニ イレカエテクタ゛サイ。":
	defb 0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;88ad
	defb 08dh,020h,00eh,0d0h,007h,03ah	;88b5   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;88bb   GOSUB 4000
	defb 000h
l5040_fin:
;     Cambia al disco numero 2, por favor.

; Volver sin hacer nada: es lo que hacen las ordenes que no sirven en una escena
l6000:	defw l6000_fin,6000		;88c1   6000
	defb 08eh,020h	;88c5   RETURN 
	defb 000h
l6000_fin:

; Las catorce variables y el equipaje, de la memoria al programa (7000) y al reves (7200)
l7000:	defw l7000_fin,7000		;88c8   7000
	defb 044h,0efh,00ch,010h,0dch	;88cc   D=&HDC10
	defb 000h
l7000_fin:
l7010:	defw l7010_fin,7010		;88d2   7010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;88d6   FOR I=1 TO 14:
	defb 056h,052h,028h,049h,029h,0efh,0ffh,097h,028h,044h,0f1h,049h,029h,03ah	;88e1   VR(I)=PEEK(D+I):
	defb 083h,03ah	;88ef   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;88f1   FOR I=0 TO 11:
	defb 04dh,04fh,054h,028h,049h,029h,0efh,0ffh,097h,028h,044h,0f1h,00fh,00fh,0f1h,049h,029h,03ah	;88fc   MOT(I)=PEEK(D+15+I):
	defb 083h	;890e   NEXT
	defb 000h
l7010_fin:
l7100:	defw l7100_fin,7100		;8910   7100
	defb 041h,044h,0efh,056h,052h,028h,012h,029h,03ah	;8914   AD=VR(1):
	defb 044h,045h,0efh,056h,052h,028h,013h,029h,03ah	;891d   DE=VR(2):
	defb 042h,046h,0efh,056h,052h,028h,014h,029h,03ah	;8926   BF=VR(3):
	defb 044h,041h,0efh,056h,052h,028h,015h,029h,03ah	;892f   DA=VR(4):
	defb 045h,049h,0efh,056h,052h,028h,016h,029h,03ah	;8938   EI=VR(5):
	defb 050h,041h,0efh,056h,052h,028h,017h,029h,03ah	;8941   PA=VR(6):
	defb 053h,043h,0efh,056h,052h,028h,018h,029h,03ah	;894a   SC=VR(7):
	defb 053h,053h,0efh,056h,052h,028h,019h,029h,03ah	;8953   SS=VR(8):
	defb 054h,055h,0efh,056h,052h,028h,01ah,029h,03ah	;895c   TU=VR(9):
	defb 056h,044h,0efh,056h,052h,028h,00fh,00ah,029h,03ah	;8965   VD=VR(10):
	defb 050h,04dh,0efh,056h,052h,028h,00fh,00bh,029h,03ah	;896f   PM=VR(11):
	defb 054h,054h,0efh,056h,052h,028h,00fh,00ch,029h,03ah	;8979   TT=VR(12):
	defb 048h,045h,043h,0efh,056h,052h,028h,00fh,00dh,029h,03ah	;8983   HEC=VR(13):
	defb 054h,045h,0efh,056h,052h,028h,00fh,00eh,029h,03ah	;898e   TE=VR(14):
	defb 08eh	;8998   RETURN
	defb 000h
l7100_fin:
l7200:	defw l7200_fin,7200		;899a   7200
	defb 08dh,020h,00eh,04ch,01dh,03ah	;899e   GOSUB 7500:
	defb 044h,0efh,00ch,010h,0dch,03ah	;89a4   D=&HDC10:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;89aa   FOR I=1 TO 14:
	defb 098h,020h,044h,0f1h,049h,02ch,0ffh,086h,028h,056h,052h,028h,049h,029h,029h,03ah	;89b5   POKE D+I,ABS(VR(I)):
	defb 083h,03ah	;89c5   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;89c7   FOR I=0 TO 11:
	defb 098h,020h,044h,0f1h,049h,0f1h,00fh,00fh,02ch,0ffh,086h,028h,04dh,04fh,054h,028h,049h,029h,029h,03ah	;89d2   POKE D+I+15,ABS(MOT(I)):
	defb 083h,03ah	;89e6   NEXT:
	defb 08eh	;89e8   RETURN
	defb 000h
l7200_fin:
l7500:	defw l7500_fin,7500		;89ea   7500
	defb 056h,052h,028h,012h,029h,0efh,041h,044h,03ah	;89ee   VR(1)=AD:
	defb 056h,052h,028h,013h,029h,0efh,044h,045h,03ah	;89f7   VR(2)=DE:
	defb 056h,052h,028h,014h,029h,0efh,042h,046h,03ah	;8a00   VR(3)=BF:
	defb 056h,052h,028h,015h,029h,0efh,044h,041h,03ah	;8a09   VR(4)=DA:
	defb 056h,052h,028h,016h,029h,0efh,045h,049h,03ah	;8a12   VR(5)=EI:
	defb 056h,052h,028h,017h,029h,0efh,050h,041h,03ah	;8a1b   VR(6)=PA:
	defb 056h,052h,028h,018h,029h,0efh,053h,043h,03ah	;8a24   VR(7)=SC:
	defb 056h,052h,028h,019h,029h,0efh,053h,053h,03ah	;8a2d   VR(8)=SS:
	defb 056h,052h,028h,01ah,029h,0efh,054h,055h,03ah	;8a36   VR(9)=TU:
	defb 056h,052h,028h,00fh,00ah,029h,0efh,056h,044h,03ah	;8a3f   VR(10)=VD:
	defb 056h,052h,028h,00fh,00bh,029h,0efh,050h,04dh,03ah	;8a49   VR(11)=PM:
	defb 056h,052h,028h,00fh,00ch,029h,0efh,054h,054h,03ah	;8a53   VR(12)=TT:
	defb 056h,052h,028h,00fh,00dh,029h,0efh,048h,045h,043h,03ah	;8a5d   VR(13)=HEC:
	defb 056h,052h,028h,00fh,00eh,029h,0efh,054h,045h,03ah	;8a68   VR(14)=TE:
	defb 08eh	;8a72   RETURN
	defb 000h
l7500_fin:

; ESCENA 16, George espia subido a un arbol y se cae (PIC22). La primera pregunta de verdad: salvarlo o no
l10000:	defw l10000_fin,10000		;8a74   10000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,031h,036h	;8a78   'シーン16
	defb 000h
l10000_fin:
l10050:	defw l10050_fin,10050		;8a81   10050
	defb 053h,043h,0efh,00fh,010h,03ah	;8a85   SC=16:
	defb 050h,04eh,0efh,00fh,016h,03ah	;8a8b   PN=22:
	defb 08dh,020h,020h,00eh,0e8h,003h,03ah	;8a91   GOSUB  1000:
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0a6h,020h,0b5h,0b2h,0b6h,0b9h,0c3h,020h,0b7h,0c3h,0d0h,0d9h,0c4h,0a4h,020h,0c1h,0c1h	;8a98   MS$="チチヲ オイカケテ キテミルト、 チチハ キノウエカラ ムカイノイエノ 2カイヲノソ゛イテイタ。ナンテコッタ。":
	defb 0cah,020h,0b7h,0c9h,0b3h,0b4h,0b6h,0d7h,020h,0d1h,0b6h,0b2h,0c9h,0b2h,0b4h,0c9h,020h,032h,0b6h,0b2h,0a6h,0c9h,0bfh,0deh	;8ab0
	defb 0b2h,0c3h,0b2h,0c0h,0a1h,0c5h,0ddh,0c3h,0bah,0afh,0c0h,0a1h,022h,03ah	;8ac8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8ad6   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8adc   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0c4h,0c2h,0beh,0deh,0ddh,020h,05fh,0cah,0deh,0d7h,0ddh,0bdh,05fh,0a6h,020h	;8ae2   MS$="チチハ トツセ゛ン _ハ゛ランス_ヲ クス゛シ キノウエカラ オチテシマッタ。 ソコヘ ウンワルク クルマカ゛ ヤッテキタ。! タスケル?":
	defb 0b8h,0bdh,0deh,0bch,020h,0b7h,0c9h,0b3h,0b4h,0b6h,0d7h,020h,0b5h,0c1h,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0bfh,0bah,0cdh	;8afa
	defb 020h,0b3h,0ddh,0dch,0d9h,0b8h,020h,0b8h,0d9h,0cfh,0b6h,0deh,020h,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,021h,020h,0c0h,0bdh,0b9h	;8b12
	defb 0d9h,03fh,022h,03ah	;8b2a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8b2e   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;8b34   GOSUB 500:
	defb 08dh,020h,00eh,0b8h,00bh	;8b3a   GOSUB 3000
	defb 000h
l10050_fin:
;     Segui a mi padre y me lo encontre subido a un arbol, espiando el segundo piso de la casa de enfrente. Madre mia.
;     De repente mi padre perdio el equilibrio y se cayo del arbol. Y, por mala suerte, venia un coche. ¿Lo salvas?

; Salvarlo: TT = 1 (PIC23). Atropellan a Marty
l10100:	defw l10100_fin,10100		;8b40   10100
	defb 08bh,020h,053h,031h,0efh,011h,020h,0dah	;8b44   IF S1=0 THEN
	defb 020h,054h,054h,0efh,012h,03ah	;8b4c    TT=1:
	defb 050h,04eh,0efh,00fh,017h,03ah	;8b52   PN=23:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;8b58   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c1h,0c1h,0a6h,020h,0c2h,0b7h,0c4h,0cah,0deh,0bch,0a4h,0d0h,0b6h,0deh	;8b5e   MS$="ホ゛クハ チチヲ ツキトハ゛シ、ミカ゛ワリニ クルマニ ハネラレテシマッタ。 タオレタトキ シ゛メンニアタマヲウッタヨウタ゛ タ゛ンタ゛ン イシキカ゛ ウスレテクル。":
	defb 0dch,0d8h,0c6h,020h,0b8h,0d9h,0cfh,0c6h,020h,0cah,0c8h,0d7h,0dah,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0c0h,0b5h,0dah,0c0h	;8b76
	defb 0c4h,0b7h,020h,0bch,0deh,0d2h,0ddh,0c6h,0b1h,0c0h,0cfh,0a6h,0b3h,0afh,0c0h,0d6h,0b3h,0c0h,0deh,020h,0c0h,0deh,0ddh,0c0h	;8b8e
	defb 0deh,0ddh,020h,0b2h,0bch,0b7h,0b6h,0deh,020h,0b3h,0bdh,0dah,0c3h,0b8h,0d9h,0a1h,022h,03ah	;8ba6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8bb8   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8bbe   GOSUB 4000:
	defb 089h,020h,00eh,03ch,028h	;8bc4   GOTO 10300
	defb 000h
l10100_fin:
;     Aparte a mi padre de un empujon y el coche me atropello a mi. Al caer me debi de dar en la cabeza. Cada vez estoy mas mareado.

; No salvarlo, sabiendo la direccion de Doc: los padres se conocen y va a casa de Doc. BF = 2: el final bueno ya no sale
l10150:	defw l10150_fin,10150		;8bca   10150
	defb 08bh,020h,041h,044h,020h,0dah	;8bce   IF AD THEN
	defb 020h,04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0b8h,0d9h,0cfh,0c6h,020h,0cah,0c8h,0d7h,0dah,0a4h,0b2h,0bch,0b7h,0a6h	;8bd4    MS$="チチハ クルマニ ハネラレ、イシキヲ ウシナッテイル。クルマカラ オリテキタ ウンテンシュヲミルト ナント! ホ゛クノ オシ゛イチャンタ゛ッタ。 ":
	defb 020h,0b3h,0bch,0c5h,0afh,0c3h,0b2h,0d9h,0a1h,0b8h,0d9h,0cfh,0b6h,0d7h,020h,0b5h,0d8h,0c3h,0b7h,0c0h,020h,0b3h,0ddh,0c3h	;8bec
	defb 0ddh,0bch,0adh,0a6h,0d0h,0d9h,0c4h,020h,0c5h,0ddh,0c4h,021h,020h,0ceh,0deh,0b8h,0c9h,020h,0b5h,0bch,0deh,0b2h,0c1h,0ach	;8c04
	defb 0ddh,0c0h,0deh,0afh,0c0h,0a1h,020h,022h,03ah	;8c1c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8c25   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8c2b   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,0c1h,0c1h,0c4h,020h,0cah,0cah,0c9h,020h,0c3h,0deh,0b1h,0b2h,0a6h,020h	;8c31   MS$="ホ゛クハ、チチト ハハノ テ゛アイヲ モクケ゛キシタンタ゛。 ホ゛クハ トリアエス゛、_ト゛ク_ノイエニ イッテミルコトニシタ。":
	defb 0d3h,0b8h,0b9h,0deh,0b7h,0bch,0c0h,0ddh,0c0h,0deh,0a1h,020h,0ceh,0deh,0b8h,0cah,020h,0c4h,0d8h,0b1h,0b4h,0bdh,0deh,0a4h	;8c49
	defb 05fh,0c4h,0deh,0b8h,05fh,0c9h,0b2h,0b4h,0c6h,020h,0b2h,0afh,0c3h,0d0h,0d9h,0bah,0c4h,0c6h,0bch,0c0h,0a1h,022h,03ah	;8c61
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8c78   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8c7e   GOSUB 4000:
	defb 042h,046h,0efh,013h,03ah	;8c84   BF=2:
	defb 089h,020h,00eh,082h,02dh	;8c89   GOTO 11650
	defb 000h
l10150_fin:
;     El coche atropello a mi padre, que esta inconsciente. Mire al conductor que bajaba del coche y... ¡era mi abuelo!
;     He sido testigo de como se conocieron mis padres. De momento decidi acercarme a casa de Doc.

; No salvarlo sin la direccion: Marty desaparece (final 4)
l10200:	defw l10200_fin,10200		;8c8f   10200
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0b6h,0deh,020h,0cah,0c8h,0d7h,0dah,0c0h,0c4h,0c0h,0ddh,0a4h,0ceh,0deh,0b8h,0cfh,0c3h	;8c93   MS$="チチカ゛ ハネラレタトタン、ホ゛クマテ゛ イシキカ゛ウスレテキタ。 コノトキニナッテ、チチカ゛シンタ゛ラ ホ゛クノソンサ゛イカ゛ ナクナルコトニ キカ゛ツイタ。シカシ、キカ゛ツクノカ゛ チョット オソカッタ ミタイタ゛。":
	defb 0deh,020h,0b2h,0bch,0b7h,0b6h,0deh,0b3h,0bdh,0dah,0c3h,0b7h,0c0h,0a1h,020h,0bah,0c9h,0c4h,0b7h,0c6h,0c5h,0afh,0c3h,0a4h	;8cab
	defb 0c1h,0c1h,0b6h,0deh,0bch,0ddh,0c0h,0deh,0d7h,020h,0ceh,0deh,0b8h,0c9h,0bfh,0ddh,0bbh,0deh,0b2h,0b6h,0deh,020h,0c5h,0b8h	;8cc3
	defb 0c5h,0d9h,0bah,0c4h,0c6h,020h,0b7h,0b6h,0deh,0c2h,0b2h,0c0h,0a1h,0bch,0b6h,0bch,0a4h,0b7h,0b6h,0deh,0c2h,0b8h,0c9h,0b6h	;8cdb
	defb 0deh,020h,0c1h,0aeh,0afh,0c4h,020h,0b5h,0bfh,0b6h,0afh,0c0h,020h,0d0h,0c0h,0b2h,0c0h,0deh,0a1h,022h,03ah	;8cf3
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8d08   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8d0e   GOSUB 4000:
	defb 089h,020h,00eh,002h,08fh	;8d14   GOTO 36610
	defb 000h
l10200_fin:
;     En cuanto atropellaron a mi padre, yo tambien empece a perder el sentido. Entonces cai en la cuenta: si el muere, yo dejare de existir. Pero parece que lo he pensado un poco tarde.

; ESCENA 17: despierta a oscuras; su madre, joven (PIC24)
l10250:	defw l10250_fin,10250		;8d1a   10250
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,031h,037h	;8d1e   'シーン17
	defb 000h
l10250_fin:
l10300:	defw l10300_fin,10300		;8d27   10300
	defb 053h,043h,0efh,00fh,011h,03ah	;8d2b   SC=17:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8d31   GOSUB 3000:
	defb 0afh,028h,019h,02ch,00fh,024h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,096h,029h,02ch,011h,02ch,042h,046h,03ah	;8d37   LINE(8,36)-(386,150),0,BF:
	defb 08dh,020h,00eh,02ch,001h,03ah	;8d4d   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,0b7h,0b6h,0deh,0c2h,0b8h,0c4h,020h,0cfh,0afh,0b8h,0d7h,0c5h,020h,0cdh,0d4h,0c9h,020h,0c5h,0b6h	;8d53   MS$="キカ゛ツクト マックラナ ヘヤノ ナカタ゛ッタ。 ナツカシイ ハハノ コエカ゛シタ。 イママテ゛ノ コトハ キット ユメタ゛ッタニ チカ゛イナイ。":
	defb 0c0h,0deh,0afh,0c0h,0a1h,020h,0c5h,0c2h,0b6h,0bch,0b2h,020h,0cah,0cah,0c9h,020h,0bah,0b4h,0b6h,0deh,0bch,0c0h,0a1h,020h	;8d6b
	defb 0b2h,0cfh,0cfh,0c3h,0deh,0c9h,020h,0bah,0c4h,0cah,020h,0b7h,0afh,0c4h,020h,0d5h,0d2h,0c0h,0deh,0afh,0c0h,0c6h,020h,0c1h	;8d83
	defb 0b6h,0deh,0b2h,0c5h,0b2h,0a1h,022h,03ah	;8d9b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8da3   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8da9   GOSUB 4000
	defb 000h
l10300_fin:
;     Cuando volvi en mi estaba en una habitacion a oscuras. Oi la voz de mi madre, que alivio. Todo ha tenido que ser un suenio.
l10350:	defw l10350_fin,10350		;8daf   10350
	defb 04dh,053h,024h,0efh,022h,0a2h,0b5h,0b6h,0bch,0c5h,020h,0d5h,0d2h,0a6h,020h,0d0h,0c0h,0ddh,0c0h,0deh,0a1h,033h,030h,0f2h	;8db3   MS$="「オカシナ ユメヲ ミタンタ゛。30めモ カコヘ イッタユメ」ト ホ゛クカ゛イウト、ハハ ハ、「モウ タ゛イシ゛ョウフ゛ヨ、アナタハ フ゛シ゛ニ カエッテキタノヨ 1955めニ。」トイッタ。":
	defb 0d3h,020h,0b6h,0bah,0cdh,020h,0b2h,0afh,0c0h,0d5h,0d2h,0a3h,0c4h,020h,0ceh,0deh,0b8h,0b6h,0deh,0b2h,0b3h,0c4h,0a4h,0cah	;8dcb
	defb 0cah,020h,0cah,0a4h,0a2h,0d3h,0b3h,020h,0c0h,0deh,0b2h,0bch,0deh,0aeh,0b3h,0cch,0deh,0d6h,0a4h,0b1h,0c5h,0c0h,0cah,020h	;8de3
	defb 0cch,0deh,0bch,0deh,0c6h,020h,0b6h,0b4h,0afh,0c3h,0b7h,0c0h,0c9h,0d6h,020h,031h,039h,035h,035h,0f2h,0c6h,0a1h,0a3h,0c4h	;8dfb
	defb 0b2h,0afh,0c0h,0a1h,022h,03ah	;8e13
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8e19   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8e1f   GOSUB 4000
	defb 000h
l10350_fin:
;     "He tenido un suenio rarisimo. Sonie que me iba 30 anios atras." Y mi madre me dijo: "Tranquilo, ya ha pasado. Has vuelto sano y salvo a 1955".
l10400:	defw l10400_fin,10400		;8e25   10400
	defb 050h,04eh,0efh,00fh,018h,03ah	;8e29   PN=24:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;8e2f   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,031h,039h,035h,035h,0f2h,021h,0a3h,022h,03ah	;8e35   MS$="「1955め!」":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8e44   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0b5h,0d3h,0dch,0bdh,0deh,020h,0c4h,0cbh,0deh,0b5h,0b7h,020h,0b1h,0b6h,0d8h,0a6h,0c2h,0b9h,0d9h	;8e4a   MS$="オモワス゛ トヒ゛オキ アカリヲツケルト、ソハ゛ニハ マタ゛ ワカイコロノ ハハカ゛イタ。":
	defb 0c4h,0a4h,0bfh,0cah,0deh,0c6h,0cah,020h,0cfh,0c0h,0deh,020h,0dch,0b6h,0b2h,0bah,0dbh,0c9h,020h,0cah,0cah,0b6h,0deh,0b2h	;8e62
	defb 0c0h,0a1h,022h,03ah	;8e7a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8e7e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8e84   GOSUB 4000
	defb 000h
l10400_fin:
;     "¡¿1955?!"
;     Me levante de un salto y encendi la luz. A mi lado estaba mi madre, todavia joven.

; La cena con los Baines (PIC25)
l10450:	defw l10450_fin,10450		;8e8a   10450
	defb 050h,04eh,0efh,00fh,019h,03ah	;8e8e   PN=25:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;8e94   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0cdh,0deh,0b2h,0ddh,0bdh,0deh,05fh,020h,0b2h,0afh,0b6h,0c9h,0d5h	;8e9a   MS$="ホ゛クハ、_ヘ゛インス゛_ イッカノユウショクニ マネカレタ。ホ゛クノセキハ ハハノトナリテ゛ ハハハ、ナントナク アツイマナサ゛シヲ オクッテクル。":
	defb 0b3h,0bch,0aeh,0b8h,0c6h,020h,0cfh,0c8h,0b6h,0dah,0c0h,0a1h,0ceh,0deh,0b8h,0c9h,0beh,0b7h,0cah,020h,0cah,0cah,0c9h,0c4h	;8eb2
	defb 0c5h,0d8h,0c3h,0deh,020h,0cah,0cah,0cah,0a4h,0c5h,0ddh,0c4h,0c5h,0b8h,020h,0b1h,0c2h,0b2h,0cfh,0c5h,0bbh,0deh,0bch,0a6h	;8eca
	defb 020h,0b5h,0b8h,0afh,0c3h,0b8h,0d9h,0a1h,022h,03ah	;8ee2
	defb 08dh,020h,00eh,0d0h,007h	;8eec   GOSUB 2000
	defb 000h
l10450_fin:
;     La familia Baines me invito a cenar. Me ha tocado al lado de mi madre, que me lanza unas miradas un tanto apasionadas.
l10500:	defw l10500_fin,10500		;8ef2   10500
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;8ef6   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;8efd   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,09ah,029h,02ch,00eh,094h,02ah,02ch,00eh,0f8h,02ah,02ch,00eh,070h,017h,02ch,00eh,070h	;8f03   ON L GOSUB 10650,10900,11000,6000,6000,11150,6000,6000,11350,6000,6000,5000
	defb 017h,02ch,00eh,08eh,02bh,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,056h,02ch,02ch,00eh,070h,017h,02ch,00eh,070h	;8f1b
	defb 017h,02ch,00eh,088h,013h	;8f33
	defb 000h
l10500_fin:
l10550:	defw l10550_fin,10550		;8f39   10550
	defb 089h,020h,020h,00eh,004h,029h	;8f3d   GOTO  10500
	defb 000h
l10550_fin:

; Mirar, enseniar, hablar y preguntar por la calle de Doc
l10650:	defw l10650_fin,10650		;8f44   10650
	defb 08ch,020h,020h,00eh,09ah,029h,03ah	;8f48   RESTORE  10650:
	defb 084h,020h,031h,02ch,05fh,0c3h,0dah,0cbh,0deh,05fh,02ch,05fh,0c3h,0b0h,0cch,0deh,0d9h,05fh	;8f4f   DATA 1,_テレヒ゛_,_テーフ゛ル_
	defb 000h
l10650_fin:
;     Television
;     Mesa
l10700:	defw l10700_fin,10700		;8f62   10700
	defb 08dh,020h,00eh,064h,000h,03ah	;8f66   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0feh,029h,02ch,00eh,030h,02ah	;8f6c   ON L GOTO 10750,10800
	defb 000h
l10700_fin:
l10750:	defw l10750_fin,10750		;8f7a   10750
	defb 04dh,053h,024h,0efh,022h,0b7h,0aeh,0b3h,0cah,0bch,0deh,0d2h,0c3h,0c4h,0c4h,0deh,0b2h,0c0h,0c4h,0b2h,0b3h,020h,05fh,0c3h	;8f7e   MS$="キョウハシ゛メテトト゛イタトイウ _テレヒ゛_ヲ ミテイルト、`_ハネムーンナース゛_`ノ ホウソウチュウ タ゛ッタ。 ホ゛クハ、サイホウソウテ゛ ナント゛モ ミテイタカ゛、ホンホウソウハ ハシ゛メテタ゛ッタ。":
	defb 0dah,0cbh,0deh,05fh,0a6h,020h,0d0h,0c3h,0b2h,0d9h,0c4h,0a4h,060h,05fh,0cah,0c8h,0d1h,0b0h,0ddh,0c5h,0b0h,0bdh,0deh,05fh	;8f96
	defb 060h,0c9h,020h,0ceh,0b3h,0bfh,0b3h,0c1h,0adh,0b3h,020h,0c0h,0deh,0afh,0c0h,0a1h,020h,0ceh,0deh,0b8h,0cah,0a4h,0bbh,0b2h	;8fae
	defb 0ceh,0b3h,0bfh,0b3h,0c3h,0deh,020h,0c5h,0ddh,0c4h,0deh,0d3h,020h,0d0h,0c3h,0b2h,0c0h,0b6h,0deh,0a4h,0ceh,0ddh,0ceh,0b3h	;8fc6
	defb 0bfh,0b3h,0cah,020h,0cah,0bch,0deh,0d2h,0c3h,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;8fde
	defb 089h,020h,00eh,0d0h,007h	;8fee   GOTO 2000
	defb 000h
l10750_fin:
;     En la tele, que segun dicen les ha llegado hoy, estan dando "The Honeymooners". Yo la he visto mil veces repuesta, pero nunca en su primera emision.
l10800:	defw l10800_fin,10800		;8ff4   10800
	defb 04dh,053h,024h,0efh,022h,0b3h,0c1h,0c3h,0deh,020h,0c3h,0deh,0c3h,0b8h,0d9h,020h,0d8h,0aeh,0b3h,0d8h,0c4h,020h,0b5h,0c5h	;8ff8   MS$="ウチテ゛ テ゛テクル リョウリト オナシ゛ _マッシュホ゜テト_ヤ、 _ミート・ローフ_ナト゛カ゛ ナランテ゛イル。":
	defb 0bch,0deh,020h,05fh,0cfh,0afh,0bch,0adh,0ceh,0dfh,0c3h,0c4h,05fh,0d4h,0a4h,020h,05fh,0d0h,0b0h,0c4h,0a5h,0dbh,0b0h,0cch	;9010
	defb 05fh,0c5h,0c4h,0deh,0b6h,0deh,020h,0c5h,0d7h,0ddh,0c3h,0deh,0b2h,0d9h,0a1h,022h,03ah	;9028
	defb 089h,020h,00eh,0d0h,007h	;9039   GOTO 2000
	defb 000h
l10800_fin:
;     Hay pure de patatas, pastel de carne y las mismas cosas que comemos en casa.
l10900:	defw l10900_fin,10900		;903f   10900
	defb 04dh,053h,024h,0efh,022h,0bah,0bah,0c3h,0deh,020h,0d0h,0d7h,0b2h,0c9h,0d3h,0c9h,0a6h,020h,0d0h,0beh,0cbh,0deh,0d7h,0b6h	;9043   MS$="ココテ゛ ミライノモノヲ ミセヒ゛ラカシテモ シカタナイミタイタ゛。 ナンタッテ_タ゛ウンヘ゛スト_ヲ キュウメイト゛ウイト イウ ヒトタチナンタ゛カラ。":
	defb 0bch,0c3h,0d3h,020h,0bch,0b6h,0c0h,0c5h,0b2h,0d0h,0c0h,0b2h,0c0h,0deh,0a1h,020h,0c5h,0ddh,0c0h,0afh,0c3h,05fh,0c0h,0deh	;905b
	defb 0b3h,0ddh,0cdh,0deh,0bdh,0c4h,05fh,0a6h,020h,0b7h,0adh,0b3h,0d2h,0b2h,0c4h,0deh,0b3h,0b2h,0c4h,020h,0b2h,0b3h,020h,0cbh	;9073
	defb 0c4h,0c0h,0c1h,0c5h,0ddh,0c0h,0deh,0b6h,0d7h,0a1h,022h,03ah	;908b
	defb 089h,020h,00eh,0d0h,007h	;9097   GOTO 2000
	defb 000h
l10900_fin:
;     Aqui no sirve de nada presumir de cosas del futuro. Esta gente llama "chaleco salvavidas" a mi chaleco de plumas.
l11000:	defw l11000_fin,11000		;909d   11000
	defb 04dh,053h,024h,0efh,022h,0b6h,0bfh,0deh,0b8h,0c9h,0cbh,0c4h,0c0h,0c1h,0cah,0a4h,0bah,0ddh,0d4h,020h,0c4h,0cfh,0afh,0c3h	;90a1   MS$="カソ゛クノヒトタチハ、コンヤ トマッテイクヨウニ、 ススメテクレタ。":
	defb 0b2h,0b8h,0d6h,0b3h,0c6h,0a4h,020h,0bdh,0bdh,0d2h,0c3h,0b8h,0dah,0c0h,0a1h,022h,03ah	;90b9
	defb 089h,020h,00eh,0d0h,007h	;90ca   GOTO 2000
	defb 000h
l11000_fin:
;     La familia me ofrecio quedarme a dormir esta noche.
l11150:	defw l11150_fin,11150		;90d0   11150
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0d8h,0cah,0deh,0b0h,0bbh,0b2h,0c4h,0deh,0a5h,0c4h,0deh,0d7h,0b2h,0cch,0deh,05fh,0afh	;90d4   MS$="「_リハ゛ーサイト゛・ト゛ライフ゛_ッテ ト゛コテ゛スカ?」ホ゛クハ _ト゛ク_ノ シ゛ュウショヲ タシカメルタメ キイテミタ。「マチノ ヒカ゛シカ゛ワ _メーフ゜ル_ノ1_フ゛ロック_サキタ゛ヨ」":
	defb 0c3h,020h,0c4h,0deh,0bah,0c3h,0deh,0bdh,0b6h,03fh,0a3h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0bch	;90ec
	defb 0deh,0adh,0b3h,0bch,0aeh,0a6h,020h,0c0h,0bch,0b6h,0d2h,0d9h,0c0h,0d2h,020h,0b7h,0b2h,0c3h,0d0h,0c0h,0a1h,0a2h,0cfh,0c1h	;9104
	defb 0c9h,020h,0cbh,0b6h,0deh,0bch,0b6h,0deh,0dch,020h,05fh,0d2h,0b0h,0cch,0dfh,0d9h,05fh,0c9h,031h,05fh,0cch,0deh,0dbh,0afh	;911c
	defb 0b8h,05fh,0bbh,0b7h,0c0h,0deh,0d6h,0a3h,022h,03ah	;9134
	defb 08dh,020h,00eh,0d0h,007h,03ah	;913e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9144   GOSUB 4000
	defb 000h
l11150_fin:
;     "¿Donde esta Riverside Drive?", pregunte, para asegurarme de la direccion de Doc. "En el lado este del pueblo, una manzana mas alla de Maple."
l11160:	defw l11160_fin,11160		;914a   11160
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0bch,0deh,0aeh,0ddh,0a5h,05fh,046h,05fh,0a5h,0b9h,0c8h,0c3h,0deh,0a8h,0a5h,0c4h,0deh	;914e   MS$="「_シ゛ョン・_F_・ケネテ゛ィ・ト゛ライフ゛_ノコトカ・・」イッテシマッテカラ シマッタトオモッタ、ミンナ ケケ゛ンナカオテ゛ ホ゛クヲ ミテイル。":
	defb 0d7h,0b2h,0cch,0deh,05fh,0c9h,0bah,0c4h,0b6h,0a5h,0a5h,0a3h,0b2h,0afh,0c3h,0bch,0cfh,0afh,0c3h,0b6h,0d7h,020h,0bch,0cfh	;9166
	defb 0afh,0c0h,0c4h,0b5h,0d3h,0afh,0c0h,0a4h,0d0h,0ddh,0c5h,020h,0b9h,0b9h,0deh,0ddh,0c5h,0b6h,0b5h,0c3h,0deh,020h,0ceh,0deh	;917e
	defb 0b8h,0a6h,020h,0d0h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9196
	defb 089h,020h,00eh,0d0h,007h	;91a0   GOTO 2000
	defb 000h
l11160_fin:
;     "Ah, John F. Kennedy Drive..." En cuanto lo dije me di cuenta del error. Todos me miran extraniados.

; A casa de Doc, o quedarse a dormir, que es el final 3: todo era un suenio
l11350:	defw l11350_fin,11350		;91a6   11350
	defb 08ch,020h,020h,00eh,056h,02ch,03ah	;91aa   RESTORE  11350:
	defb 084h,020h,031h,02ch,05fh,0c4h,0deh,0b8h,05fh,0c9h,0b2h,0b4h,02ch,0bah,0bah,0c6h,0c4h,0c4h,0deh,0cfh,0d9h	;91b1   DATA 1,_ト゛ク_ノイエ,ココニトト゛マル
	defb 000h
l11350_fin:
;     Casa de Doc
;     Quedarme aqui
l11400:	defw l11400_fin,11400		;91c7   11400
	defb 08dh,020h,00eh,064h,000h,03ah	;91cb   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,0bah,02ch,02ch,00eh,0ech,02ch	;91d1   ON L GOTO 11450,11500
	defb 000h
l11400_fin:
l11450:	defw l11450_fin,11450		;91df   11450
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0cdh,0deh,0b2h,0ddh,0bdh,0deh,05fh,020h,0b2h,0afh,0b6h,0c9h,020h	;91e3   MS$="ホ゛クハ、_ヘ゛インス゛_ イッカノ ヒトタチカ゛、コンヤ トマッテイクヨウニ ススメルノヲ コトワッテ、_ト゛ク_ノイエニ ムカッタ。":
	defb 0cbh,0c4h,0c0h,0c1h,0b6h,0deh,0a4h,0bah,0ddh,0d4h,020h,0c4h,0cfh,0afh,0c3h,0b2h,0b8h,0d6h,0b3h,0c6h,020h,0bdh,0bdh,0d2h	;91fb
	defb 0d9h,0c9h,0a6h,020h,0bah,0c4h,0dch,0afh,0c3h,0a4h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0b2h,0b4h,0c6h,020h,0d1h,0b6h,0afh,0c0h	;9213
	defb 0a1h,022h,03ah	;922b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;922e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9234   GOSUB 4000:
	defb 08eh,020h,00eh,082h,02dh	;923a   RETURN 11650
	defb 000h
l11450_fin:
;     La familia Baines insistia en que me quedara a dormir, pero les dije que no y me fui a casa de Doc.
l11500:	defw l11500_fin,11500		;9240   11500
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0cdh,0deh,0b2h,0ddh,0bdh,0deh,05fh,020h,0b2h,0afh,0b6h,0c9h,020h	;9244   MS$="ホ゛クハ、_ヘ゛インス゛_ イッカノ ススメニ オウシ゛、ココニ トマルコトヲ ショウチ シタ。":
	defb 0bdh,0bdh,0d2h,0c6h,020h,0b5h,0b3h,0bch,0deh,0a4h,0bah,0bah,0c6h,020h,0c4h,0cfh,0d9h,0bah,0c4h,0a6h,020h,0bch,0aeh,0b3h	;925c
	defb 0c1h,020h,0bch,0c0h,0a1h,022h,03ah	;9274
	defb 08dh,020h,00eh,0d0h,007h,03ah	;927b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9281   GOSUB 4000:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9287   GOSUB 3000:
	defb 08eh,020h,020h,00eh,068h,08dh	;928d   RETURN  36200
	defb 000h
l11500_fin:
;     Acepte la invitacion de la familia Baines y dije que me quedaba a dormir.

; ESCENA 18, la casa de Doc (PIC26)
l11650:	defw l11650_fin,11650		;9294   11650
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,031h,038h	;9298   'シーン18
	defb 000h
l11650_fin:
l11700:	defw l11700_fin,11700		;92a1   11700
	defb 053h,043h,0efh,00fh,012h,03ah	;92a5   SC=18:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;92ab   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01ah,03ah	;92b1   PN=26:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;92b7   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0b2h,0b4h,0c6h,0c2h,0b2h,0c0h,0a1h,0ceh,0deh,0b8h,0b6h,0deh	;92bd   MS$="_ト゛ク_ノ イエニツイタ。ホ゛クカ゛ _ノック_ヲスルナリ、_ト゛ク_ハ、ホ゛クヲイエニ ヒキコミ イッタ。「キミハ ナニモ シャヘ゛ッチャイカン。 コノキカイテ゛ キミノコトヲ アテテヤロウ。」":
	defb 020h,05fh,0c9h,0afh,0b8h,05fh,0a6h,0bdh,0d9h,0c5h,0d8h,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,0ceh,0deh,0b8h,0a6h,0b2h	;92d5
	defb 0b4h,0c6h,020h,0cbh,0b7h,0bah,0d0h,020h,0b2h,0afh,0c0h,0a1h,0a2h,0b7h,0d0h,0cah,020h,0c5h,0c6h,0d3h,020h,0bch,0ach,0cdh	;92ed
	defb 0deh,0afh,0c1h,0ach,0b2h,0b6h,0ddh,0a1h,020h,0bah,0c9h,0b7h,0b6h,0b2h,0c3h,0deh,020h,0b7h,0d0h,0c9h,0bah,0c4h,0a6h,020h	;9305
	defb 0b1h,0c3h,0c3h,0d4h,0dbh,0b3h,0a1h,0a3h,022h,03ah	;931d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9327   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;932d   GOSUB 4000
	defb 000h
l11700_fin:
;     Llegue a casa de Doc. En cuanto llame a la puerta, me metio dentro de un tiron. "¡Tu no digas nada! Voy a adivinarlo todo sobre ti con esta maquina."
l11750:	defw l11750_fin,11750		;9333   11750
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0ceh,0deh,0b8h,0b6h,0deh,0bch,0ach,0cdh,0deh,0dbh,0b3h,0c4h	;9337   MS$="_ト゛ク_ハ ホ゛クカ゛シャヘ゛ロウトスルノヲ サエキ゛リ イッタ。 「キミハ、シンフ゛ンノ カンユウニ キタ。チカ゛ウ? シ゛ャア キフヲ モトメニキタ!」":
	defb 0bdh,0d9h,0c9h,0a6h,020h,0bbh,0b4h,0b7h,0deh,0d8h,020h,0b2h,0afh,0c0h,0a1h,020h,0a2h,0b7h,0d0h,0cah,0a4h,0bch,0ddh,0cch	;934f
	defb 0deh,0ddh,0c9h,020h,0b6h,0ddh,0d5h,0b3h,0c6h,020h,0b7h,0c0h,0a1h,0c1h,0b6h,0deh,0b3h,03fh,020h,0bch,0deh,0ach,0b1h,020h	;9367
	defb 0b7h,0cch,0a6h,020h,0d3h,0c4h,0d2h,0c6h,0b7h,0c0h,021h,0a3h,022h,03ah	;937f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;938d   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b5h,0d3h,0dch,0bdh,0deh,020h,0bbh,0b9h,0ddh,0c0h,0deh,0a1h,022h,03ah	;9393   MS$="ホ゛クハ オモワス゛ サケンタ゛。":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;93ab   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;93b1   GOSUB 4000
	defb 000h
l11750_fin:
;     Fui a hablar, pero Doc me corto. "Has venido a que me suscriba al periodico. ¿No? ¡Entonces vienes a pedir un donativo!"
;     No pude mas y grite.
l11800:	defw l11800_fin,11800		;93b7   11800
	defb 04dh,053h,024h,0efh,022h,0a2h,0c1h,0b6h,0deh,0b3h,0ddh,0c3h,0deh,0bdh,05fh,0c4h,0deh,0b8h,05fh,0a1h,020h,0ceh,0deh,0b8h	;93bb   MS$="「チカ゛ウンテ゛ス_ト゛ク_。 ホ゛クハ アナタノ ツクッタ _タイムマシン_テ゛1985めノ ミライカラ ヤッテキタンテ゛ス。」":
	defb 0cah,020h,0b1h,0c5h,0c0h,0c9h,020h,0c2h,0b8h,0afh,0c0h,020h,05fh,0c0h,0b2h,0d1h,0cfh,0bch,0ddh,05fh,0c3h,0deh,031h,039h	;93d3
	defb 038h,035h,0f2h,0c9h,020h,0d0h,0d7h,0b2h,0b6h,0d7h,020h,0d4h,0afh,0c3h,0b7h,0c0h,0ddh,0c3h,0deh,0bdh,0a1h,0a3h,022h,03ah	;93eb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9403   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0b7h,0dah,0c0h,0b6h,0b5h,0c3h,0deh,020h,0b2h,0b7h,0c5h	;9409   MS$="_ト゛ク_ハ アキレタカオテ゛ イキナリ ホ゛クヲ オイタ゛ソウトシタ。":
	defb 0d8h,020h,0ceh,0deh,0b8h,0a6h,020h,0b5h,0b2h,0c0h,0deh,0bfh,0b3h,0c4h,0bch,0c0h,0a1h,022h,03ah	;9421
	defb 08dh,020h,00eh,0d0h,007h	;9434   GOSUB 2000
	defb 000h
l11800_fin:
;     "¡Que no, Doc! ¡Vengo del futuro, de 1985, en una maquina del tiempo que construiste tu!"
;     Doc puso cara de no creerselo e intento echarme a la calle.
l11850:	defw l11850_fin,11850		;943a   11850
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;943e   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;9445   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0e0h,02eh,02ch,00eh,0dah,02fh,02ch,00eh,006h,031h,02ch,00eh,06ah,031h,02ch,00eh,070h	;944b   ON L GOSUB 12000,12250,12550,12650,6000,12750,12800,6000,12950,6000,6000,5000
	defb 017h,02ch,00eh,0ceh,031h,02ch,00eh,000h,032h,02ch,00eh,070h,017h,02ch,00eh,096h,032h,02ch,00eh,070h,017h,02ch,00eh,070h	;9463
	defb 017h,02ch,00eh,088h,013h	;947b
	defb 000h
l11850_fin:
l11900:	defw l11900_fin,11900		;9481   11900
	defb 089h,020h,00eh,04ah,02eh	;9485   GOTO 11850
	defb 000h
l11900_fin:

; Mirar: Doc lleva una tirita, y es la pista
l12000:	defw l12000_fin,12000		;948b   12000
	defb 08ch,020h,020h,00eh,0e0h,02eh,03ah	;948f   RESTORE  12000:
	defb 084h,020h,031h,02ch,05fh,0c4h,0deh,0b8h,05fh,02ch,0cfh,0dch,0d8h	;9496   DATA 1,_ト゛ク_,マワリ
	defb 000h
l12000_fin:
;     Doc
;     Alrededores
l12050:	defw l12050_fin,12050		;94a4   12050
	defb 08dh,020h,00eh,064h,000h,03ah	;94a8   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,044h,02fh,02ch,00eh,076h,02fh	;94ae   ON L GOTO 12100,12150
	defb 000h
l12050_fin:
l12100:	defw l12100_fin,12100		;94bc   12100
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0cbh,0c0h,0b2h,0c6h,0cah,0a4h,05fh,0cah,0deh,0ddh,0bfh,0b0h	;94c0   MS$="_ト゛ク_ノ ヒタイニハ、_ハ゛ンソーコー_カ゛アッタ。 キットキョウ _トイレ_テ゛スヘ゛ッテ アタマヲウッタンタ゛。":
	defb 0bah,0b0h,05fh,0b6h,0deh,0b1h,0afh,0c0h,0a1h,020h,0b7h,0afh,0c4h,0b7h,0aeh,0b3h,020h,05fh,0c4h,0b2h,0dah,05fh,0c3h,0deh	;94d8
	defb 0bdh,0cdh,0deh,0afh,0c3h,020h,0b1h,0c0h,0cfh,0a6h,0b3h,0afh,0c0h,0ddh,0c0h,0deh,0a1h,022h,03ah	;94f0
	defb 089h,020h,00eh,0d0h,007h	;9503   GOTO 2000
	defb 000h
l12100_fin:
;     Doc llevaba una tirita en la frente. Seguro que hoy ha resbalado en el vater y se ha dado en la cabeza.
l12150:	defw l12150_fin,12150		;9509   12150
	defb 04dh,053h,024h,0efh,022h,0cdh,0d4h,0c9h,0b6h,0cdh,0deh,0c6h,0cah,020h,0d5h,0b3h,0d2h,0b2h,0c5h,020h,0cah,0c2h,0d2h,0b2h	;950d   MS$="ヘヤノカヘ゛ニハ ユウメイナ ハツメイカヤ カカ゛クシャノ ショウソ゛ウカ゛カ゛カサ゛ッテアル。":
	defb 0b6h,0d4h,020h,0b6h,0b6h,0deh,0b8h,0bch,0ach,0c9h,020h,0bch,0aeh,0b3h,0bfh,0deh,0b3h,0b6h,0deh,0b6h,0deh,0b6h,0bbh,0deh	;9525
	defb 0afh,0c3h,0b1h,0d9h,0a1h,022h,03ah	;953d
	defb 089h,020h,00eh,0d0h,007h	;9544   GOTO 2000
	defb 000h
l12150_fin:
;     En las paredes hay retratos de inventores y cientificos famosos.

; Enseniarle la foto, el carnet o el reloj, y hablarle del presidente Reagan: no se lo cree
l12250:	defw l12250_fin,12250		;954a   12250
	defb 08ch,020h,020h,00eh,0dah,02fh,03ah	;954e   RESTORE  12250:
	defb 084h,020h,032h,02ch,0bch,0ach,0bch,0ddh,02ch,0d2h,0ddh,0b7h,0aeh,0bch,0aeh,0b3h,02ch,0c4h,0b9h,0b2h	;9555   DATA 2,シャシン,メンキョショウ,トケイ
	defb 000h
l12250_fin:
;     Foto
;     Carnet de conducir
;     Reloj
l12300:	defw l12300_fin,12300		;956a   12300
	defb 08dh,020h,00eh,064h,000h,03ah	;956e   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,03eh,030h,02ch,00eh,070h,030h,02ch,00eh,0a2h,030h	;9574   ON L GOTO 12350,12400,12450
	defb 000h
l12300_fin:
l12350:	defw l12350_fin,12350		;9586   12350
	defb 04dh,053h,024h,0efh,022h,0a2h,0ceh,0d7h,020h,0ceh,0deh,0b8h,0c9h,020h,0b6h,0bfh,0deh,0b8h,0c9h,0bch,0ach,0bch,0ddh,0a1h	;958a   MS$="「ホラ ホ゛クノ カソ゛クノシャシン。アネノT_シャツ_ニ 1984めト アルテ゛ショウ。」シカシ、_ト゛ク_ハ「コンナシャシン ショウコニ ナラン。ニイサンノ アタマカ゛ ナイソ゛!」トイッタ。":
	defb 0b1h,0c8h,0c9h,054h,05fh,0bch,0ach,0c2h,05fh,0c6h,020h,031h,039h,038h,034h,0f2h,0c4h,020h,0b1h,0d9h,0c3h,0deh,0bch,0aeh	;95a2
	defb 0b3h,0a1h,0a3h,0bch,0b6h,0bch,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a2h,0bah,0ddh,0c5h,0bch,0ach,0bch,0ddh,020h,0bch,0aeh	;95ba
	defb 0b3h,0bah,0c6h,020h,0c5h,0d7h,0ddh,0a1h,0c6h,0b2h,0bbh,0ddh,0c9h,020h,0b1h,0c0h,0cfh,0b6h,0deh,020h,0c5h,0b2h,0bfh,0deh	;95d2
	defb 021h,0a3h,0c4h,0b2h,0afh,0c0h,0a1h,022h,03ah	;95ea
	defb 089h,020h,00eh,0d0h,007h	;95f3   GOTO 2000
	defb 000h
l12350_fin:
;     "Mira, una foto de mi familia. En la camiseta de mi hermana pone 1984." Pero Doc dijo: "Esta foto no demuestra nada. ¡A tu hermano le falta la cabeza!".
l12400:	defw l12400_fin,12400		;95f9   12400
	defb 08bh,020h,04dh,04fh,054h,028h,00fh,00ah,029h,020h,0dah	;95fd   IF MOT(10) THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,0d2h,0ddh,0b7h,0aeh,0bch,0aeh,0b3h,0c9h,0cbh,0c2h,0deh,0b9h,0a6h,020h,0d0h,0c3h,0b8h	;9608    MS$="「メンキョショウノヒツ゛ケヲ ミテクタ゛サイ! キケ゛ンカ゛1987めニナッテ イルテ゛ショウ。」「タシカニ ホンモノミタイタ゛ナ・・・」テ゛モ マタ゛_ト゛ク_ハ シンヨウ シテナイミタイタ゛。":
	defb 0c0h,0deh,0bbh,0b2h,021h,020h,0b7h,0b9h,0deh,0ddh,0b6h,0deh,031h,039h,038h,037h,0f2h,0c6h,0c5h,0afh,0c3h,020h,0b2h,0d9h	;9620
	defb 0c3h,0deh,0bch,0aeh,0b3h,0a1h,0a3h,0a2h,0c0h,0bch,0b6h,0c6h,020h,0ceh,0ddh,0d3h,0c9h,0d0h,0c0h,0b2h,0c0h,0deh,0c5h,0a5h	;9638
	defb 0a5h,0a5h,0a3h,0c3h,0deh,0d3h,020h,0cfh,0c0h,0deh,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0bch,0ddh,0d6h,0b3h,020h,0bch,0c3h	;9650
	defb 0c5h,0b2h,0d0h,0c0h,0b2h,0c0h,0deh,0a1h,022h,03ah	;9668
	defb 089h,020h,00eh,0d0h,007h,020h	;9672   GOTO 2000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0bch,0cfh,0afh,0c0h,021h,020h,0d2h,0ddh,0b7h,0aeh,0bch,0aeh,0b3h,0a6h,020h,0d3h	;9678   ELSE MS$="シマッタ! メンキョショウヲ モッテキテナインタ゛。":
	defb 0afh,0c3h,0b7h,0c3h,0c5h,0b2h,0ddh,0c0h,0deh,0a1h,022h,03ah	;9690
	defb 089h,020h,00eh,0d0h,007h	;969c   GOTO 2000
	defb 000h
l12400_fin:
;     "¡Mira la fecha del carnet de conducir! Caduca en 1987." "Pues si que parece autentico..." Pero Doc todavia no me cree.
;     ¡Mierda! No me he traido el carnet de conducir.
l12450:	defw l12450_fin,12450		;96a2   12450
	defb 08bh,020h,04dh,04fh,054h,028h,014h,029h,020h,0dah	;96a6   IF MOT(3) THEN
	defb 020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0c9h,020h,05fh,0c3h,0deh,0bch,0deh,0c0h,0d9h,05fh,0c4h,0deh,0b9h,0b2h,0a6h	;96b0    MS$="ホ゛クノ _テ゛シ゛タル_ト゛ケイヲ _ト゛ク_ニ ミセタ。 シカシト゛クハ、「タシカニメス゛ラシイモノタ゛カ゛、 シンハツメイヲ ワシニ ミセニキタタ゛ケカモ シレンシ゛ャナイカ。」トイウ。":
	defb 020h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0d0h,0beh,0c0h,0a1h,020h,0bch,0b6h,0bch,0c4h,0deh,0b8h,0cah,0a4h,0a2h,0c0h,0bch	;96c8
	defb 0b6h,0c6h,0d2h,0bdh,0deh,0d7h,0bch,0b2h,0d3h,0c9h,0c0h,0deh,0b6h,0deh,0a4h,020h,0bch,0ddh,0cah,0c2h,0d2h,0b2h,0a6h,020h	;96e0
	defb 0dch,0bch,0c6h,020h,0d0h,0beh,0c6h,0b7h,0c0h,0c0h,0deh,0b9h,0b6h,0d3h,020h,0bch,0dah,0ddh,0bch,0deh,0ach,0c5h,0b2h,0b6h	;96f8
	defb 0a1h,0a3h,0c4h,0b2h,0b3h,0a1h,022h,03ah	;9710
	defb 089h,020h,00eh,0d0h,007h,020h	;9718   GOTO 2000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0bch,0cfh,0afh,0c0h,021h,020h,0c4h,0b9h,0b2h,0a6h,020h,0d3h,0afh,0c3h,0c5h,0b2h	;971e   ELSE MS$="シマッタ! トケイヲ モッテナインタ゛。":
	defb 0ddh,0c0h,0deh,0a1h,022h,03ah	;9736
	defb 089h,020h,00eh,0d0h,007h	;973c   GOTO 2000
	defb 000h
l12450_fin:
;     Le ensenie a Doc mi reloj digital. Pero me dijo: "Es curioso, si, pero a lo mejor solo has venido a enseniarme un invento nuevo".
;     ¡Mierda! No llevo reloj.
l12550:	defw l12550_fin,12550		;9742   12550
	defb 04dh,053h,024h,0efh,022h,0a2h,0ceh,0deh,0b8h,0c6h,020h,0d0h,0d7h,0b2h,0c9h,0bah,0c4h,0a6h,020h,0c0h,0bdh,0deh,0c8h,0c3h	;9746   MS$="「ホ゛クニ ミライノコトヲ タス゛ネテミテクタ゛サイ。」「ソレシ゛ャ、1985ネンノタ゛イトウリョウハ タ゛レカネ?」「_ロナルト゛・レーカ゛ン_!」「ハイユウカ゛ タ゛イトウリョウニ!」_ト゛ク_ハ オオコ゛エテ゛ ワライタ゛シタ。":
	defb 0d0h,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,0a3h,0a2h,0bfh,0dah,0bch,0deh,0ach,0a4h,031h,039h,038h,035h,0c8h,0ddh,0c9h,0c0h	;975e
	defb 0deh,0b2h,0c4h,0b3h,0d8h,0aeh,0b3h,0cah,020h,0c0h,0deh,0dah,0b6h,0c8h,03fh,0a3h,0a2h,05fh,0dbh,0c5h,0d9h,0c4h,0deh,0a5h	;9776
	defb 0dah,0b0h,0b6h,0deh,0ddh,05fh,021h,0a3h,0a2h,0cah,0b2h,0d5h,0b3h,0b6h,0deh,020h,0c0h,0deh,0b2h,0c4h,0b3h,0d8h,0aeh,0b3h	;978e
	defb 0c6h,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b5h,0b5h,0bah,0deh,0b4h,0c3h,0deh,020h,0dch,0d7h,0b2h,0c0h,0deh,0bch	;97a6
	defb 0c0h,0a1h,022h,03ah	;97be
	defb 08dh,020h,00eh,0d0h,007h,03ah	;97c2   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0bah,0c9h,0cfh,0cfh,0c3h,0deh,0cah,020h,0b5h,0b2h,0c0h,0deh,0bbh,0dah,0c3h,0bch,0cfh,0b3h,0a1h	;97c8   MS$="コノママテ゛ハ オイタ゛サレテシマウ。":
	defb 022h,03ah	;97e0
	defb 089h,020h,00eh,0d0h,007h	;97e2   GOTO 2000
	defb 000h
l12550_fin:
;     "Preguntame algo del futuro." "A ver, ¿quien es el presidente en 1985?" "¡Ronald Reagan!" "¿¡Un actor, presidente!?" Doc se echo a reir a carcajadas.
;     Como siga asi, me va a echar.

; Decir lo del golpe en el vater: es lo unico que lo convence
l12650:	defw l12650_fin,12650		;97e8   12650
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c0h,0deh,0b2h,0bch,0deh,0c5h,0bah,0c4h,0a6h,020h,0b5h,0d3h,0b2h,0c0h	;97ec   MS$="ホ゛クハ タ゛イシ゛ナコトヲ オモイタ゛シ オオコ゛エテ゛ ウッタエタ。":
	defb 0deh,0bch,020h,0b5h,0b5h,0bah,0deh,0b4h,0c3h,0deh,020h,0b3h,0afh,0c0h,0b4h,0c0h,0a1h,022h,03ah	;9804
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9817   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;981d   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b7h,0aeh,0b3h,0a4h,05fh,0c4h,0b2h,0dah,05fh,0c3h,0deh,020h,0bdh,0cdh,0deh,0afh,0c3h,020h	;9823   MS$="「キョウ、_トイレ_テ゛ スヘ゛ッテ アタマヲ フ゛ツケテ、ソノトキニ シ゛ケ゛ンテンイリロンヲ オモイツイタテ゛ショウ。」 _ト゛ク_ハ ヤット シンヨウ シテクレタミタイタ゛。":
	defb 0b1h,0c0h,0cfh,0a6h,020h,0cch,0deh,0c2h,0b9h,0c3h,0a4h,0bfh,0c9h,0c4h,0b7h,0c6h,020h,0bch,0deh,0b9h,0deh,0ddh,0c3h,0ddh	;983b
	defb 0b2h,0d8h,0dbh,0ddh,0a6h,020h,0b5h,0d3h,0b2h,0c2h,0b2h,0c0h,0c3h,0deh,0bch,0aeh,0b3h,0a1h,0a3h,020h,05fh,0c4h,0deh,0b8h	;9853
	defb 05fh,0cah,020h,0d4h,0afh,0c4h,020h,0bch,0ddh,0d6h,0b3h,020h,0bch,0c3h,0b8h,0dah,0c0h,0d0h,0c0h,0b2h,0c0h,0deh,0a1h,022h	;986b
	defb 03ah	;9883
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9884   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;988a   GOSUB 4000:
	defb 08eh,020h,00eh,05eh,033h	;9890   RETURN 13150
	defb 000h
l12650_fin:
;     Me acorde de algo importante y se lo dije a gritos.
;     "Hoy has resbalado en el vater, te has dado en la cabeza y se te ha ocurrido la teoria del desplazamiento temporal." Por fin parece que Doc me cree.

; Preguntar, buscar e ir: nada
l12750:	defw l12750_fin,12750		;9896   12750
	defb 04dh,053h,024h,0efh,022h,0a2h,0c4h,0deh,0b3h,0d4h,0dah,0cah,0deh,020h,0bch,0ddh,0bch,0deh,0c3h,0d3h,0d7h,0b4h,0d9h,0ddh	;989a   MS$="「ト゛ウヤレハ゛ シンシ゛テモラエルンテ゛スカ?」 「ナニカ ショウコニナルコトテ゛モ イッテミタマエ!」":
	defb 0c3h,0deh,0bdh,0b6h,03fh,0a3h,020h,0a2h,0c5h,0c6h,0b6h,020h,0bch,0aeh,0b3h,0bah,0c6h,0c5h,0d9h,0bah,0c4h,0c3h,0deh,0d3h	;98b2
	defb 020h,0b2h,0afh,0c3h,0d0h,0c0h,0cfh,0b4h,021h,0a3h,022h,03ah	;98ca
	defb 089h,020h,00eh,0d0h,007h	;98d6   GOTO 2000
	defb 000h
l12750_fin:
;     "¿Que hago para que me creas?" "¡Dime algo que sirva de prueba!"
l12800:	defw l12800_fin,12800		;98dc   12800
	defb 04dh,053h,024h,0efh,022h,0bch,0aeh,0b3h,0bah,0c6h,020h,0c5h,0d9h,0d3h,0c9h,0a6h,020h,0bbh,0b6h,0deh,0bch,0c3h,0d0h,0c0h	;98e0   MS$="ショウコニ ナルモノヲ サカ゛シテミタカ゛ ニモツハ クルマノナカニ ホトント゛オイテキテシマッタ。":
	defb 0b6h,0deh,020h,0c6h,0d3h,0c2h,0cah,020h,0b8h,0d9h,0cfh,0c9h,0c5h,0b6h,0c6h,020h,0ceh,0c4h,0ddh,0c4h,0deh,0b5h,0b2h,0c3h	;98f8
	defb 0b7h,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;9910
	defb 089h,020h,00eh,0d0h,007h	;9919   GOTO 2000
	defb 000h
l12800_fin:
;     Busque algo que sirviera de prueba, pero me he dejado casi todo en el coche.
l12950:	defw l12950_fin,12950		;991f   12950
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c4h,0deh,0b8h,05fh,020h,0bfh,0dah,0bch,0deh,0ach,0b1h,0c5h,0c0h,0c9h,0c2h,0b8h,0afh	;9923   MS$="「_ト゛ク_ ソレシ゛ャアナタノツクッタ _タイムマシン_ノトコロヘ イキマショウ。」トイッタカ゛ _ト゛ク_ハ ショウチ シテクレナイ。":
	defb 0c0h,020h,05fh,0c0h,0b2h,0d1h,0cfh,0bch,0ddh,05fh,0c9h,0c4h,0bah,0dbh,0cdh,020h,0b2h,0b7h,0cfh,0bch,0aeh,0b3h,0a1h,0a3h	;993b
	defb 0c4h,0b2h,0afh,0c0h,0b6h,0deh,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0bch,0aeh,0b3h,0c1h,020h,0bch,0c3h,0b8h,0dah,0c5h	;9953
	defb 0b2h,0a1h,022h,03ah	;996b
	defb 089h,020h,00eh,0d0h,007h	;996f   GOTO 2000
	defb 000h
l12950_fin:
;     "Doc, entonces vamos a donde esta la maquina del tiempo que construiste." Pero Doc no quiere.

; ESCENA 19, a por el DeLorean (PIC27)
l13100:	defw l13100_fin,13100		;9975   13100
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,031h,039h	;9979   'シーン19
	defb 000h
l13100_fin:
l13150:	defw l13150_fin,13150		;9982   13150
	defb 053h,043h,0efh,00fh,013h,03ah	;9986   SC=19:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;998c   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01bh,03ah	;9992   PN=27:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9998   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0cfh,0d6h,0c5h,0b6h,0a4h,05fh,0c4h,0deh,0b8h,05fh,0c4h,020h,0ceh,0deh,0b8h,0cah,020h,05fh,0c3h	;999e   MS$="マヨナカ、_ト゛ク_ト ホ゛クハ _テ゛ロリアン_ヲ トリニイッタ。":
	defb 0deh,0dbh,0d8h,0b1h,0ddh,05fh,0a6h,020h,0c4h,0d8h,0c6h,0b2h,0afh,0c0h,0a1h,022h,03ah	;99b6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;99c7   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bdh,0cah,0deh,0d7h,0bch,0b2h,021h,0dch,0c0h,0bch,0b6h,0deh,020h,0bah,0dah,0a6h,020h,0cah	;99cd   MS$="「スハ゛ラシイ!ワタシカ゛ コレヲ ハツメイスルノカ!」_ト゛ク_ハ シキリニ カンケ゛キ シテイタ。":
	defb 0c2h,0d2h,0b2h,0bdh,0d9h,0c9h,0b6h,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0bch,0b7h,0d8h,0c6h,020h,0b6h,0ddh,0b9h	;99e5
	defb 0deh,0b7h,020h,0bch,0c3h,0b2h,0c0h,0a1h,022h,03ah	;99fd
	defb 08dh,020h,00eh,0d0h,007h	;9a07   GOSUB 2000
	defb 000h
l13150_fin:
;     En plena noche, Doc y yo fuimos a por el DeLorean.
;     "¡Maravilloso! ¿¡Y esto lo inventare yo!?" Doc no salia de su asombro.
l13200:	defw l13200_fin,13200		;9a0d   13200
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;9a11   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;9a18   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,026h,034h,02ch,00eh,020h,035h,02ch,00eh,084h,035h,02ch,00eh,0b6h,035h,02ch,00eh,070h	;9a1e   ON L GOSUB 13350,13600,13700,13750,6000,13850,6000,6000,14050,6000,6000,5000
	defb 017h,02ch,00eh,01ah,036h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0e2h,036h,02ch,00eh,070h,017h,02ch,00eh,070h	;9a36
	defb 017h,02ch,00eh,088h,013h	;9a4e
	defb 000h
l13200_fin:
l13250:	defw l13250_fin,13250		;9a54   13250
	defb 089h,020h,00eh,090h,033h	;9a58   GOTO 13200
	defb 000h
l13250_fin:
l13350:	defw l13350_fin,13350		;9a5e   13350
	defb 08ch,020h,00eh,026h,034h,03ah	;9a62   RESTORE 13350:
	defb 084h,020h,031h,02ch,0b6h,0ddh,0cah,0deh,0ddh,02ch,0cfh,0dch,0d8h	;9a68   DATA 1,カンハ゛ン,マワリ
	defb 000h
l13350_fin:
;     Cartel
;     Alrededores
l13400:	defw l13400_fin,13400		;9a76   13400
	defb 08dh,020h,00eh,064h,000h,03ah	;9a7a   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,08ah,034h,02ch,00eh,0bch,034h	;9a80   ON L GOTO  13450,13500
	defb 000h
l13400_fin:
l13450:	defw l13450_fin,13450		;9a8f   13450
	defb 04dh,053h,024h,0efh,022h,05fh,0d3h,0c3h,0deh,0d9h,0cah,0b3h,0bdh,05fh,060h,0b7h,0aeh,0b3h,0b6h,0d7h,020h,0b1h,0bch,0c0h	;9a93   MS$="_モテ゛ルハウス_`キョウカラ アシタノ イエニスム! _ライアン_シ゛ュウタク。 コノフユ カンセイヨテイ`":
	defb 0c9h,020h,0b2h,0b4h,0c6h,0bdh,0d1h,021h,020h,05fh,0d7h,0b2h,0b1h,0ddh,05fh,0bch,0deh,0adh,0b3h,0c0h,0b8h,0a1h,020h,0bah	;9aab
	defb 0c9h,0cch,0d5h,020h,0b6h,0ddh,0beh,0b2h,0d6h,0c3h,0b2h,060h,022h,03ah	;9ac3
	defb 089h,020h,00eh,0d0h,007h	;9ad1   GOTO 2000
	defb 000h
l13450_fin:
;     Casa piloto. "¡Viva desde hoy en la casa del maniana! Viviendas Lyon. Terminacion prevista: este invierno"
l13500:	defw l13500_fin,13500		;9ad7   13500
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0b8h,0d9h,0cfh,0c9h,020h,0b1h,0b6h,0d8h,020h,0b2h,0b6h,0deh	;9adb   MS$="_ト゛ク_ノ クルマノ アカリ イカ゛イ、マックラテ゛ ナニモ ミエナイ。":
	defb 0b2h,0a4h,0cfh,0afh,0b8h,0d7h,0c3h,0deh,020h,0c5h,0c6h,0d3h,020h,0d0h,0b4h,0c5h,0b2h,0a1h,022h,03ah	;9af3
	defb 089h,020h,00eh,0d0h,007h	;9b07   GOTO 2000
	defb 000h
l13500_fin:
;     Aparte de las luces del coche de Doc, esta todo negro y no se ve nada.
l13600:	defw l13600_fin,13600		;9b0d   13600
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0bch,0deh,0b9h,0deh,0ddh,020h,0c3h	;9b11   MS$="ホ゛クハ _ト゛ク_ニ シ゛ケ゛ン テンイ カイロヲ ミセタ":
	defb 0ddh,0b2h,020h,0b6h,0b2h,0dbh,0a6h,020h,0d0h,0beh,0c0h,022h,03ah	;9b29
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9b36   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0cfh,0bbh,0bch,0b8h,020h,0bch,0deh,0b9h,0deh,0ddh,020h,0c3h,0ddh,0b2h,0b6h,0b2h,0dbh,0c0h	;9b3c   MS$="「マサシク シ゛ケ゛ン テンイカイロタ゛!」_ト゛ク_ノ テニハ、オナシ゛モノカ゛ エカ゛カレタ カミキレカ゛ アッタ。":
	defb 0deh,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0c3h,0c6h,0cah,0a4h,0b5h,0c5h,0bch,0deh,0d3h,0c9h,0b6h,0deh,020h,0b4h	;9b54
	defb 0b6h,0deh,0b6h,0dah,0c0h,020h,0b6h,0d0h,0b7h,0dah,0b6h,0deh,020h,0b1h,0afh,0c0h,0a1h,022h,03ah	;9b6c
	defb 089h,020h,00eh,0d0h,007h	;9b7f   GOTO 2000
	defb 000h
l13600_fin:
;     Le ensenie a Doc el circuito de desplazamiento temporal.
;     "¡Es el circuito de desplazamiento temporal, no hay duda!" Doc tenia en la mano un papel con el mismo dibujo.
l13700:	defw l13700_fin,13700		;9b85   13700
	defb 04dh,053h,024h,0efh,022h,0a2h,0d4h,0afh,0c0h,0bfh,0deh,021h,0cah,0bch,0deh,0d2h,0c3h,020h,0d4h,0b8h,0c6h,0c0h,0c2h,0d3h	;9b89   MS$="「ヤッタソ゛!ハシ゛メテ ヤクニタツモノヲ ハツメイシタソ゛!」_ト゛ク_ハ シキリニ サケヒ゛コ゛エヲ アケ゛テイル。":
	defb 0c9h,0a6h,020h,0cah,0c2h,0d2h,0b2h,0bch,0c0h,0bfh,0deh,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0bch,0b7h,0d8h,0c6h	;9ba1
	defb 020h,0bbh,0b9h,0cbh,0deh,0bah,0deh,0b4h,0a6h,020h,0b1h,0b9h,0deh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9bb9
	defb 089h,020h,00eh,0d0h,007h	;9bcc   GOTO 2000
	defb 000h
l13700_fin:
;     "¡Bravo! ¡Por fin he inventado algo que funciona!" Doc no para de dar gritos.
l13750:	defw l13750_fin,13750		;9bd2   13750
	defb 04dh,053h,024h,0efh,022h,0a2h,0ceh,0deh,0b8h,0c9h,020h,0b2h,0afh,0c0h,0bah,0c4h,0a6h,020h,0bch,0ddh,0bch,0deh,0c3h,0d3h	;9bd6   MS$="「ホ゛クノ イッタコトヲ シンシ゛テモラエマシタネ。」「アァ スマナカッタ。」 _ト゛ク_ハ _テ゛ロリアン_ニ ヒタスラカンケ゛キシテイル。":
	defb 0d7h,0b4h,0cfh,0bch,0c0h,0c8h,0a1h,0a3h,0a2h,0b1h,0a7h,020h,0bdh,0cfh,0c5h,0b6h,0afh,0c0h,0a1h,0a3h,020h,05fh,0c4h,0deh	;9bee
	defb 0b8h,05fh,0cah,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c6h,020h,0cbh,0c0h,0bdh,0d7h,0b6h,0ddh,0b9h,0deh,0b7h,0bch	;9c06
	defb 0c3h,0b2h,0d9h,0a1h,022h,03ah	;9c1e
	defb 089h,020h,00eh,0d0h,007h	;9c24   GOTO 2000
	defb 000h
l13750_fin:
;     "Ahora ya me crees, ¿no?" "Si, perdoname." Doc no aparta los ojos del DeLorean.
l13850:	defw l13850_fin,13850		;9c2a   13850
	defb 04dh,053h,024h,0efh,022h,0a2h,0b3h,0bah,0deh,0b6h,0beh,0bfh,0b3h,0c3h,0deh,0bdh,0b6h,03fh,0a3h,0a2h,0cfh,0c0h,0deh,0dch	;9c2e   MS$="「ウコ゛カセソウテ゛スカ?」「マタ゛ワカランナ、トニカク ケンキュウシツヘ ハコホ゛ウ。」":
	defb 0b6h,0d7h,0ddh,0c5h,0a4h,0c4h,0c6h,0b6h,0b8h,020h,0b9h,0ddh,0b7h,0adh,0b3h,0bch,0c2h,0cdh,020h,0cah,0bah,0ceh,0deh,0b3h	;9c46
	defb 0a1h,0a3h,022h,03ah	;9c5e
	defb 089h,020h,00eh,0d0h,007h	;9c62   GOTO 2000
	defb 000h
l13850_fin:
;     "¿Podras hacerlo funcionar?" "Todavia no lo se. Lo primero es llevarlo al laboratorio."

; Se llevan el coche. Con la camara (VD) a la escena 20; sin ella, a la 24. Aqui se cambia de disco
l14050:	defw l14050_fin,14050		;9c68   14050
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0c0h,0c1h,0cah,0a4h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0a6h,020h,05fh	;9c6c   MS$="ホ゛クタチハ、 _テ゛ロリアン_ヲ _ト゛ク_ノケンキュウシツマテ゛ ハコンテ゛イッタ。":
	defb 0c4h,0deh,0b8h,05fh,0c9h,0b9h,0ddh,0b7h,0adh,0b3h,0bch,0c2h,0cfh,0c3h,0deh,020h,0cah,0bah,0ddh,0c3h,0deh,0b2h,0afh,0c0h	;9c84
	defb 0a1h,022h,03ah	;9c9c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9c9f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9ca5   GOSUB 4000:
	defb 08bh,020h,056h,044h,020h,0dah	;9cab   IF VD THEN
	defb 020h,053h,043h,0efh,00fh,014h,03ah	;9cb1    SC=20:
	defb 08dh,020h,00eh,0b0h,0b3h,03ah	;9cb8   GOSUB 46000:
	defb 089h,020h,00eh,0aah,037h,020h	;9cbe   GOTO 14250 
	defb 03ah,0a1h,020h,053h,043h,0efh,00fh,018h,03ah	;9cc4   ELSE SC=24:
	defb 08dh,020h,00eh,0b0h,0b3h,03ah	;9ccd   GOSUB 46000:
	defb 08eh,020h,00eh,030h,043h	;9cd3   RETURN 17200
	defb 000h
l14050_fin:
;     Llevamos el DeLorean al laboratorio de Doc.

; ESCENA 20, el video (PIC28). Mirarlo o preguntar hace que Doc oiga lo de los 1,21 gigavatios
l14200:	defw l14200_fin,14200		;9cd9   14200
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,030h	;9cdd   'シーン20
	defb 000h
l14200_fin:
l14250:	defw l14250_fin,14250		;9ce6   14250
	defb 053h,043h,0efh,00fh,014h,03ah	;9cea   SC=20:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9cf0   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01ch,03ah	;9cf6   PN=28:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9cfc   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0a6h,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0b2h,0b4h,0cdh,020h,0cah,0bah,0cbh	;9d02   MS$="クルマヲ _ト゛ク_ノ イエヘ ハコヒ゛コミ、ホ゛クハ _ヒ゛テ゛オ_ヲ _テレヒ゛_ニツナイテ゛、アノシ゛ッケンノ キロクヲ ミセタ。":
	defb 0deh,0bah,0d0h,0a4h,0ceh,0deh,0b8h,0cah,020h,05fh,0cbh,0deh,0c3h,0deh,0b5h,05fh,0a6h,020h,05fh,0c3h,0dah,0cbh,0deh,05fh	;9d1a
	defb 0c6h,0c2h,0c5h,0b2h,0c3h,0deh,0a4h,0b1h,0c9h,0bch,0deh,0afh,0b9h,0ddh,0c9h,020h,0b7h,0dbh,0b8h,0a6h,020h,0d0h,0beh,0c0h	;9d32
	defb 0a1h,022h,03ah	;9d4a
	defb 08dh,020h,00eh,0d0h,007h	;9d4d   GOSUB 2000
	defb 000h
l14250_fin:
;     Metimos el coche en casa de Doc, conecte el video al televisor y le ensenie la grabacion del experimento.
l14300:	defw l14300_fin,14300		;9d53   14300
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;9d57   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;9d5e   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,072h,038h,02ch,00eh,06ch,039h,02ch,00eh,0d0h,039h,02ch,00eh,070h,017h,02ch,00eh,070h	;9d64   ON L GOSUB 14450,14700,14800,6000,6000,14950,6000,6000,6000,6000,6000,5000
	defb 017h,02ch,00eh,066h,03ah,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h	;9d7c
	defb 017h,02ch,00eh,088h,013h	;9d94
	defb 000h
l14300_fin:
l14350:	defw l14350_fin,14350		;9d9a   14350
	defb 089h,020h,00eh,0dch,037h	;9d9e   GOTO 14300
	defb 000h
l14350_fin:
l14450:	defw l14450_fin,14450		;9da4   14450
	defb 08ch,020h,020h,00eh,072h,038h,03ah	;9da8   RESTORE  14450:
	defb 084h,020h,031h,02ch,05fh,0c4h,0deh,0b8h,05fh,02ch,05fh,0cbh,0deh,0c3h,0deh,0b5h,05fh	;9daf   DATA 1,_ト゛ク_,_ヒ゛テ゛オ_
	defb 000h
l14450_fin:
;     Doc
;     Video
l14500:	defw l14500_fin,14500		;9dc1   14500
	defb 08dh,020h,00eh,064h,000h,03ah	;9dc5   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0d6h,038h,02ch,00eh,008h,039h	;9dcb   ON L GOTO  14550,14600
	defb 000h
l14500_fin:
l14550:	defw l14550_fin,14550		;9dda   14550
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,05fh,0cbh,0deh,0c3h,0deh,0b5h,05fh,0a6h,020h,0d0h,0c3h,0a4h	;9dde   MS$="_ト゛ク_ハ _ヒ゛テ゛オ_ヲ ミテ、「ケイタイ_テレヒ゛_キョクトハ オト゛ロイタ! タ゛イトウリョウカ゛ ハイユウナワケタ゛。」ナト゛ト カンシン シテイル。":
	defb 0a2h,0b9h,0b2h,0c0h,0b2h,05fh,0c3h,0dah,0cbh,0deh,05fh,0b7h,0aeh,0b8h,0c4h,0cah,020h,0b5h,0c4h,0deh,0dbh,0b2h,0c0h,021h	;9df6
	defb 020h,0c0h,0deh,0b2h,0c4h,0b3h,0d8h,0aeh,0b3h,0b6h,0deh,020h,0cah,0b2h,0d5h,0b3h,0c5h,0dch,0b9h,0c0h,0deh,0a1h,0a3h,0c5h	;9e0e
	defb 0c4h,0deh,0c4h,020h,0b6h,0ddh,0bch,0ddh,020h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9e26
	defb 089h,020h,00eh,0d0h,007h	;9e36   GOTO 2000
	defb 000h
l14550_fin:
;     Doc mira el video admirado: "¡Una emisora de television portatil, que barbaridad! Asi cualquiera entiende que el presidente sea un actor".
l14600:	defw l14600_fin,14600		;9e3c   14600
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0dah,0cbh,0deh,05fh,0c9h,020h,0c5h,0b6h,0c9h,020h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh	;9e40   MS$="_テレヒ゛_ノ ナカノ _ト゛ク_カ゛ セツメイシテイル。":
	defb 020h,0beh,0c2h,0d2h,0b2h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9e58
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9e64   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9e6a   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0a5h,0a5h,0a5h,0bah,0c9h,0b8h,0d9h,0cfh,0cah,0a4h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h	;9e70   MS$="「・・・コノクルマハ、_フ゜ルトニウム_テ゛ カクハンノウヲオコシ 1.21_キ゛カ゛ワット_ノ テ゛ンリョクヲ ハツテ゛ンシ・・・」ソノトタン、_ト゛ク_ハ アタマヲカカエテ ワメキタ゛シタ。":
	defb 05fh,0c3h,0deh,020h,0b6h,0b8h,0cah,0ddh,0c9h,0b3h,0a6h,0b5h,0bah,0bch,020h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh	;9e88
	defb 0dch,0afh,0c4h,05fh,0c9h,020h,0c3h,0deh,0ddh,0d8h,0aeh,0b8h,0a6h,020h,0cah,0c2h,0c3h,0deh,0ddh,0bch,0a5h,0a5h,0a5h,0a3h	;9ea0
	defb 0bfh,0c9h,0c4h,0c0h,0ddh,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0c0h,0cfh,0a6h,0b6h,0b6h,0b4h,0c3h,020h,0dch,0d2h	;9eb8
	defb 0b7h,0c0h,0deh,0bch,0c0h,0a1h,022h,03ah	;9ed0
	defb 08eh,020h,00eh,06ah,03bh	;9ed8   RETURN 15210
	defb 000h
l14600_fin:
;     El Doc de la tele esta dando explicaciones.
;     "...este coche provoca una reaccion nuclear con plutonio, genera 1,21 gigavatios de electricidad y..." Al oirlo, Doc se llevo las manos a la cabeza y se puso a gritar.
l14700:	defw l14700_fin,14700		;9ede   14700
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c6h,0a4h,0ceh,0deh,0b8h,0c9h,020h,0d3h,0c1h,0d3h,0c9h,0a6h,020h,0d0h	;9ee2   MS$="_ト゛ク_ニ、ホ゛クノ モチモノヲ ミセルタヒ゛、_ト゛ク_ハ ムチュウニナッテ ナカ゛メマワシタ。":
	defb 0beh,0d9h,0c0h,0cbh,0deh,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0d1h,0c1h,0adh,0b3h,0c6h,0c5h,0afh,0c3h,020h,0c5h,0b6h	;9efa
	defb 0deh,0d2h,0cfh,0dch,0bch,0c0h,0a1h,022h,03ah	;9f12
	defb 089h,020h,00eh,0d0h,007h	;9f1b   GOTO 2000
	defb 000h
l14700_fin:
;     Cada vez que le ensenio una de mis cosas, Doc la mira por todos lados, embobado.
l14800:	defw l14800_fin,14800		;9f21   14800
	defb 04dh,053h,024h,0efh,022h,0a2h,0d0h,0c3h,0d0h,0dbh,021h,020h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,0a1h,0b4h,0d7h,0b2h,020h,0bch	;9f25   MS$="「ミテミロ! _マーティ_。エライ シ゛イサンニ ナッテルナァ。 ヨカッタ マタ゛ カミノケカ゛ アルソ゛!」_ト゛ク_ノ カケイハ ハケ゛ニ ナルラシイ。":
	defb 0deh,0b2h,0bbh,0ddh,0c6h,020h,0c5h,0afh,0c3h,0d9h,0c5h,0a7h,0a1h,020h,0d6h,0b6h,0afh,0c0h,020h,0cfh,0c0h,0deh,020h,0b6h	;9f3d
	defb 0d0h,0c9h,0b9h,0b6h,0deh,020h,0b1h,0d9h,0bfh,0deh,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0b6h,0b9h,0b2h,0cah,020h	;9f55
	defb 0cah,0b9h,0deh,0c6h,020h,0c5h,0d9h,0d7h,0bch,0b2h,0a1h,022h,03ah	;9f6d
	defb 089h,020h,00eh,0d0h,007h	;9f7a   GOTO 2000
	defb 000h
l14800_fin:
;     "¡Mira, Marty! Que viejo estoy ahi. ¡Menos mal, todavia tengo pelo!" Por lo visto, en la familia de Doc se quedan todos calvos.
l14950:	defw l14950_fin,14950		;9f80   14950
	defb 04dh,053h,024h,0efh,022h,0a2h,0d0h,0d7h,0b2h,0c6h,020h,0b6h,0b4h,0dah,0bfh,0b3h,0c3h,0deh,0bdh,0b6h,03fh,0a3h,0ceh,0deh	;9f84   MS$="「ミライニ カエレソウテ゛スカ?」ホ゛クハ _ヒ゛テ゛オ_ヲミテイタ_ト゛ク_ニ タス゛ネタ。ソノトキ _ト゛ク_ハ トツセ゛ンワメキハシ゛メタ。":
	defb 0b8h,0cah,020h,05fh,0cbh,0deh,0c3h,0deh,0b5h,05fh,0a6h,0d0h,0c3h,0b2h,0c0h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0c0h,0bdh	;9f9c
	defb 0deh,0c8h,0c0h,0a1h,0bfh,0c9h,0c4h,0b7h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c4h,0c2h,0beh,0deh,0ddh,0dch,0d2h,0b7h	;9fb4
	defb 0cah,0bch,0deh,0d2h,0c0h,0a1h,022h,03ah	;9fcc
	defb 08eh,020h,00eh,06ah,03bh	;9fd4   RETURN 15210
	defb 000h
l14950_fin:
;     "¿Podre volver al futuro?", le pregunte a Doc mientras miraba el video. De repente se puso a gritar.

; La bifurcacion del juego: con el folleto en el equipaje (MOT(1)), a la 21, el plan del rayo; sin el, a la 22, el conversor
l15210:	defw l15210_fin,15210		;9fda   15210
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9fde   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9fe4   GOSUB 4000:
	defb 08bh,020h,04dh,04fh,054h,028h,012h,029h,020h,0dah	;9fea   IF MOT(1) THEN
	defb 020h,00eh,092h,03bh,020h	;9ff4    15250 
	defb 03ah,0a1h,020h,00eh,0a0h,041h	;9ff9   ELSE 16800
	defb 000h
l15210_fin:

; ESCENA 21, de donde sacar 1,21 gigavatios. Mirar las cosas, el video o el folleto
l15250:	defw l15250_fin,15250		;a000   15250
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,031h	;a004   'シーン21
	defb 000h
l15250_fin:
l15300:	defw l15300_fin,15300		;a00d   15300
	defb 053h,043h,0efh,00fh,015h,03ah	;a011   SC=21:
	defb 04dh,053h,024h,0efh,022h,0a2h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh,0c4h,05fh,021h,020h,0bfh,0ddh,0c5h	;a017   MS$="「1.21_キ゛カ゛ワット_! ソンナ オオキナテ゛ンリョクヲ ツクリタ゛スコトナンテ トテモ ムリタ゛・・・」_ト゛ク_ハ アタマヲ カカエテ ワメイテイル。":
	defb 020h,0b5h,0b5h,0b7h,0c5h,0c3h,0deh,0ddh,0d8h,0aeh,0b8h,0a6h,020h,0c2h,0b8h,0d8h,0c0h,0deh,0bdh,0bah,0c4h,0c5h,0ddh,0c3h	;a02f
	defb 020h,0c4h,0c3h,0d3h,020h,0d1h,0d8h,0c0h,0deh,0a5h,0a5h,0a5h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0c0h,0cfh,0a6h	;a047
	defb 020h,0b6h,0b6h,0b4h,0c3h,020h,0dch,0d2h,0b2h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;a05f
	defb 08dh,020h,00eh,0d0h,007h	;a06e   GOSUB 2000
	defb 000h
l15300_fin:
;     "¡1,21 gigavatios! Es imposible producir tanta electricidad..." Doc grita con las manos en la cabeza.
l15350:	defw l15350_fin,15350		;a074   15350
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;a078   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;a07f   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,08ch,03ch,02ch,00eh,0b8h,03dh,02ch,00eh,08ah,03eh,02ch,00eh,070h,017h,02ch,00eh,070h	;a085   ON L GOSUB 15500,15800,16010,6000,6000,16250,16500,6000,6000,6000,6000,5000
	defb 017h,02ch,00eh,07ah,03fh,02ch,00eh,074h,040h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h	;a09d
	defb 017h,02ch,00eh,088h,013h	;a0b5
	defb 000h
l15350_fin:
l15400:	defw l15400_fin,15400		;a0bb   15400
	defb 089h,020h,020h,00eh,0f6h,03bh	;a0bf   GOTO  15350
	defb 000h
l15400_fin:
l15500:	defw l15500_fin,15500		;a0c6   15500
	defb 08ch,020h,020h,00eh,08ch,03ch,03ah	;a0ca   RESTORE  15500:
	defb 084h,020h,032h,02ch,0d3h,0c1h,0d3h,0c9h,02ch,05fh,0cbh,0deh,0c3h,0deh,0b5h,05fh,02ch,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh	;a0d1   DATA 2,モチモノ,_ヒ゛テ゛オ_,_ハ゜ンフレット_
	defb 0c4h,05fh	;a0e9
	defb 000h
l15500_fin:
;     Mis cosas
;     Video
;     Folleto
l15550:	defw l15550_fin,15550		;a0ec   15550
	defb 08dh,020h,00eh,064h,000h,03ah	;a0f0   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0f0h,03ch,02ch,00eh,022h,03dh,02ch,00eh,054h,03dh	;a0f6   ON L GOTO  15600,15650,15700
	defb 000h
l15550_fin:
l15600:	defw l15600_fin,15600		;a109   15600
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,0c5h,0c6h,0b6h,020h,0c3h,0b6h,0deh,0b6h,0d8h,0b6h,0deh,0c5h,0b2h,0b6h	;a10d   MS$="ホ゛クハ、ナニカ テカ゛カリカ゛ナイカ シ゛フ゛ンノ モッテイルモノヲ タ゛シテミタ。":
	defb 020h,0bch,0deh,0cch,0deh,0ddh,0c9h,020h,0d3h,0afh,0c3h,0b2h,0d9h,0d3h,0c9h,0a6h,020h,0c0h,0deh,0bch,0c3h,0d0h,0c0h,0a1h	;a125
	defb 022h,03ah	;a13d
	defb 089h,020h,00eh,0d0h,007h	;a13f   GOTO 2000
	defb 000h
l15600_fin:
;     Saque lo que llevaba encima, por si habia alguna pista.
l15650:	defw l15650_fin,15650		;a145   15650
	defb 04dh,053h,024h,0efh,022h,0c5h,0c6h,0b6h,020h,0c3h,0b6h,0deh,0b6h,0d8h,0c6h,0c5h,0d9h,0bah,0c4h,0a6h,020h,0d0h,0b5h,0c4h	;a149   MS$="ナニカ テカ゛カリニナルコトヲ ミオトシテナイカ、 モウ1ト゛ ミナオシタカ゛、アタラシイ ハッケンハ ナニモ ナカッタ。":
	defb 0bch,0c3h,0c5h,0b2h,0b6h,0a4h,020h,0d3h,0b3h,031h,0c4h,0deh,020h,0d0h,0c5h,0b5h,0bch,0c0h,0b6h,0deh,0a4h,0b1h,0c0h,0d7h	;a161
	defb 0bch,0b2h,020h,0cah,0afh,0b9h,0ddh,0cah,020h,0c5h,0c6h,0d3h,020h,0c5h,0b6h,0afh,0c0h,0a1h,022h,03ah	;a179
	defb 089h,020h,00eh,0d0h,007h	;a18d   GOTO 2000
	defb 000h
l15650_fin:
;     Volvi a ver la grabacion por si se me habia escapado alguna pista, pero no encontre nada nuevo.
l15700:	defw l15700_fin,15700		;a193   15700
	defb 04dh,053h,024h,0efh,022h,060h,031h,039h,038h,035h,0f2h,020h,0c4h,0b9h,0b2h,0c4h,0b3h,020h,0ceh,0bfh,0deh,0ddh,020h,05fh	;a197   MS$="`1985め トケイトウ ホソ゛ン _キャンヘ゜ーン_`1955め11も13やツ゛ケノ シンフ゛ンカ゛ ノッテイテ、`トケイトウ、カミナリノタメ トマル。ハリハ10ゆ4よヲ サシタママ。`トアル":
	defb 0b7h,0ach,0ddh,0cdh,0dfh,0b0h,0ddh,05fh,060h,031h,039h,035h,035h,0f2h,031h,031h,0f3h,031h,033h,0f4h,0c2h,0deh,0b9h,0c9h	;a1af
	defb 020h,0bch,0ddh,0cch,0deh,0ddh,0b6h,0deh,020h,0c9h,0afh,0c3h,0b2h,0c3h,0a4h,060h,0c4h,0b9h,0b2h,0c4h,0b3h,0a4h,0b6h,0d0h	;a1c7
	defb 0c5h,0d8h,0c9h,0c0h,0d2h,020h,0c4h,0cfh,0d9h,0a1h,0cah,0d8h,0cah,031h,030h,0f5h,034h,0f6h,0a6h,020h,0bbh,0bch,0c0h,0cfh	;a1df
	defb 0cfh,0a1h,060h,0c4h,0b1h,0d9h,022h,03ah	;a1f7
	defb 089h,020h,00eh,0d0h,007h	;a1ff   GOTO 2000
	defb 000h
l15700_fin:
;     "1985. Campania para salvar la torre del reloj." Trae un periodico del 13 de noviembre de 1955: "Un rayo para el reloj de la torre. Las agujas se quedaron en las 10:04".

; Enseniar el folleto: el plan del rayo. Si se salvo al padre (TT) hay que arreglar lo de los padres, a la 23; si no, directo a la noche del rayo (SC = 39, en NO3)
l15800:	defw l15800_fin,15800		;a205   15800
	defb 08ch,020h,020h,00eh,0b8h,03dh,03ah	;a209   RESTORE  15800:
	defb 084h,020h,031h,02ch,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh,0c4h,05fh,02ch,0bfh,0c9h,0c0h,0c9h,0d3h,0c9h	;a210   DATA 1,_ハ゜ンフレット_,ソノタノモノ
	defb 000h
l15800_fin:
;     Folleto
;     Otras cosas
l15850:	defw l15850_fin,15850		;a225   15850
	defb 08dh,020h,00eh,064h,000h,03ah	;a229   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,01ch,03eh,02ch,00eh,04eh,03eh	;a22f   ON L GOTO  15900,15950
	defb 000h
l15850_fin:
l15900:	defw l15900_fin,15900		;a23e   15900
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,05fh,0cah,0dfh,0ddh,0cch,0dah,0afh,0c4h,05fh,0a6h,020h,0d0h	;a242   MS$="_ト゛ク_ニ _ハ゜ンフレット_ヲ ミセタ。「コレタ゛!」_ト゛ク_ハ サケンタ゛":
	defb 0beh,0c0h,0a1h,0a2h,0bah,0dah,0c0h,0deh,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0bbh,0b9h,0ddh,0c0h,0deh,022h,03ah	;a25a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a272   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a278   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b7h,0d0h,0a6h,0d0h,0d7h,0b2h,0c6h,020h,0b6h,0b4h,0beh,0d9h,0bfh,0deh,021h,021h,0c4h,0deh	;a27e   MS$="「キミヲミライニ カエセルソ゛!!ト゛ヨウノヨルニ カミナリカ゛ オチルトテ゛テイル、コレヲ リヨウスルンタ゛。」コレテ゛ ノソ゛ミカ゛ テ゛テキタソ゛! _ハ゛ンサ゛イ_":
	defb 0d6h,0b3h,0c9h,0d6h,0d9h,0c6h,020h,0b6h,0d0h,0c5h,0d8h,0b6h,0deh,020h,0b5h,0c1h,0d9h,0c4h,0c3h,0deh,0c3h,0b2h,0d9h,0a4h	;a296
	defb 0bah,0dah,0a6h,020h,0d8h,0d6h,0b3h,0bdh,0d9h,0ddh,0c0h,0deh,0a1h,0a3h,0bah,0dah,0c3h,0deh,020h,0c9h,0bfh,0deh,0d0h,0b6h	;a2ae
	defb 0deh,020h,0c3h,0deh,0c3h,0b7h,0c0h,0bfh,0deh,021h,020h,05fh,0cah,0deh,0ddh,0bbh,0deh,0b2h,05fh,022h,03ah	;a2c6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a2db   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a2e1   GOSUB 4000:
	defb 08bh,020h,054h,054h,020h,0dah	;a2e7   IF TT THEN
	defb 020h,08eh,020h,00eh,036h,042h,020h	;a2ed    RETURN 16950 
	defb 03ah,0a1h,020h,053h,043h,0efh,00fh,027h,03ah	;a2f4   ELSE SC=39:
	defb 08eh,020h,00eh,041h,000h	;a2fd   RETURN 65
	defb 000h
l15900_fin:
;     Le ensenie el folleto a Doc. "¡Esto es!", grito.
;     "¡¡Podremos devolverte al futuro!! Aqui dice que el sabado por la noche caera un rayo. Vamos a aprovecharlo." ¡Por fin hay esperanza! ¡Hurra!
l15950:	defw l15950_fin,15950		;a303   15950
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0d0h,0beh,0c0h,0b6h,0deh,020h,0d4h,0b8h,0c6h,020h,0c0h,0c1h	;a307   MS$="_ト゛ク_ニ ミセタカ゛ ヤクニ タチソウモ ナカッタ。":
	defb 0bfh,0b3h,0d3h,020h,0c5h,0b6h,0afh,0c0h,0a1h,022h,03ah	;a31f
	defb 089h,020h,00eh,0d0h,007h	;a32a   GOTO 2000
	defb 000h
l15950_fin:
;     Se lo ensenie a Doc, pero no parece que sirva de nada.

; Hablar, preguntar por el plutonio o por otra energia, y buscar
l16010:	defw l16010_fin,16010		;a330   16010
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,0bah,0c9h,0bch,0deh,0c0h,0deh,0b2h,0d3h,020h,0dch,0d9h,0b8h	;a334   MS$="_ト゛ク_ハ、コノシ゛タ゛イモ ワルクハナイ、ナト゛ト ムセキニンナ コトヲ イウ。ホ゛クハ、「1985めニハ、ホ゛クノ セイカツカ゛ アルンタ゛! コイヒ゛ト タ゛ッテイルシ、ホ゛クヲ カエシテクタ゛サイ。」ト オモワス゛ ト゛ナッテシマッタ。":
	defb 0cah,0c5h,0b2h,0a4h,0c5h,0c4h,0deh,0c4h,020h,0d1h,0beh,0b7h,0c6h,0ddh,0c5h,020h,0bah,0c4h,0a6h,020h,0b2h,0b3h,0a1h,0ceh	;a34c
	defb 0deh,0b8h,0cah,0a4h,0a2h,031h,039h,038h,035h,0f2h,0c6h,0cah,0a4h,0ceh,0deh,0b8h,0c9h,020h,0beh,0b2h,0b6h,0c2h,0b6h,0deh	;a364
	defb 020h,0b1h,0d9h,0ddh,0c0h,0deh,021h,020h,0bah,0b2h,0cbh,0deh,0c4h,020h,0c0h,0deh,0afh,0c3h,0b2h,0d9h,0bch,0a4h,0ceh,0deh	;a37c
	defb 0b8h,0a6h,020h,0b6h,0b4h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,0a3h,0c4h,020h,0b5h,0d3h,0dch,0bdh,0deh,020h,0c4h,0deh	;a394
	defb 0c5h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a3ac
	defb 089h,020h,00eh,0d0h,007h	;a3b6   GOTO 2000
	defb 000h
l16010_fin:
;     Doc me suelta, tan tranquilo, que esta epoca tampoco esta tan mal. "¡En 1985 esta mi vida! Tengo novia y todo. ¡Mandame de vuelta!", le grite sin querer.
l16250:	defw l16250_fin,16250		;a3bc   16250
	defb 08ch,020h,020h,00eh,07ah,03fh,03ah	;a3c0   RESTORE  16250:
	defb 084h,020h,031h,02ch,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,02ch,0c0h,0c9h,0c3h,0deh,0ddh,0d8h,0aeh,0b8h	;a3c7   DATA 1,_フ゜ルトニウム_,タノテ゛ンリョク
	defb 000h
l16250_fin:
;     Plutonio
;     Otra fuente de energia
l16300:	defw l16300_fin,16300		;a3de   16300
	defb 08dh,020h,00eh,064h,000h,03ah	;a3e2   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0deh,03fh,02ch,00eh,010h,040h	;a3e8   ON L GOTO  16350,16400
	defb 000h
l16300_fin:
l16350:	defw l16350_fin,16350		;a3f7   16350
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0b6h,0deh,020h,0c3h,0c6h	;a3fb   MS$="ホ゛クハ _フ゜ルトニウム_カ゛ テニハイラナイカ タス゛ネタ。":
	defb 0cah,0b2h,0d7h,0c5h,0b2h,0b6h,020h,0c0h,0bdh,0deh,0c8h,0c0h,0a1h,022h,03ah	;a413
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a422   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c5h,0a7h,020h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,031h,039h,038h,035h,0f2h,0c3h,0deh,0cah,020h	;a428   MS$="「ナァ _マーティ_1985めテ゛ハ ミセテ゛_フ゜ルトニウム_カ゛ カエルカモ シレンカ゛1955めテ゛ハ、 テニハイルモンシ゛ャ ナインタ゛ヨ。」":
	defb 0d0h,0beh,0c3h,0deh,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0b6h,0deh,020h,0b6h,0b4h,0d9h,0b6h,0d3h,020h,0bch,0dah	;a440
	defb 0ddh,0b6h,0deh,031h,039h,035h,035h,0f2h,0c3h,0deh,0cah,0a4h,020h,0c3h,0c6h,0cah,0b2h,0d9h,0d3h,0ddh,0bch,0deh,0ach,020h	;a458
	defb 0c5h,0b2h,0ddh,0c0h,0deh,0d6h,0a1h,0a3h,022h,03ah	;a470
	defb 089h,020h,00eh,0d0h,007h	;a47a   GOTO 2000
	defb 000h
l16350_fin:
;     Le pregunte si se podia conseguir plutonio.
;     "Mira, Marty, puede que en 1985 vendan plutonio en las tiendas, pero en 1955 no hay quien lo consiga."
l16400:	defw l16400_fin,16400		;a480   16400
	defb 04dh,053h,024h,0efh,022h,0a2h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh,0c4h,05fh,0ceh,0c4h,0deh,0c9h,020h	;a484   MS$="「1.21_キ゛カ゛ワット_ホト゛ノ テ゛ンリョクトモナルト カミナリノ_エネルキ゛ー_テ゛テ゛モナイトタ゛メタ゛・・・」_ト゛ク_ハ タメイキヲ ツイタ。":
	defb 0c3h,0deh,0ddh,0d8h,0aeh,0b8h,0c4h,0d3h,0c5h,0d9h,0c4h,020h,0b6h,0d0h,0c5h,0d8h,0c9h,05fh,0b4h,0c8h,0d9h,0b7h,0deh,0b0h	;a49c
	defb 05fh,0c3h,0deh,0c3h,0deh,0d3h,0c5h,0b2h,0c4h,0c0h,0deh,0d2h,0c0h,0deh,0a5h,0a5h,0a5h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah	;a4b4
	defb 020h,0c0h,0d2h,0b2h,0b7h,0a6h,020h,0c2h,0b2h,0c0h,0a1h,022h,03ah	;a4cc
	defb 089h,020h,00eh,0d0h,007h	;a4d9   GOTO 2000
	defb 000h
l16400_fin:
;     "Para tener 1,21 gigavatios haria falta por lo menos la energia de un rayo..." Doc suspiro.
l16450:	defw l16450_fin,16450		;a4df   16450
	defb 03ah,08fh,0e6h,0bbh,0b6h,0deh,0bdh	;a4e3   'サカ゛ス
	defb 000h
l16450_fin:
l16500:	defw l16500_fin,16500		;a4eb   16500
	defb 04dh,053h,024h,0efh,022h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh,0c4h,05fh,0c9h,020h,0c3h,0deh,0ddh,0d8h	;a4ef   MS$="1.21_キ゛カ゛ワット_ノ テ゛ンリョクヲ タ゛ス ホウホウヲ イロイロサカ゛シタカ゛、_ト゛ク_ハ カミナリノ _エネルキ゛ー_テ゛テ゛モ ナイカキ゛リ ソンナモノハ ツクリタ゛セナイ トイッタ。":
	defb 0aeh,0b8h,0a6h,020h,0c0h,0deh,0bdh,020h,0ceh,0b3h,0ceh,0b3h,0a6h,020h,0b2h,0dbh,0b2h,0dbh,0bbh,0b6h,0deh,0bch,0c0h,0b6h	;a507
	defb 0deh,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b6h,0d0h,0c5h,0d8h,0c9h,020h,05fh,0b4h,0c8h,0d9h,0b7h,0deh,0b0h,05fh,0c3h	;a51f
	defb 0deh,0c3h,0deh,0d3h,020h,0c5h,0b2h,0b6h,0b7h,0deh,0d8h,020h,0bfh,0ddh,0c5h,0d3h,0c9h,0cah,020h,0c2h,0b8h,0d8h,0c0h,0deh	;a537
	defb 0beh,0c5h,0b2h,020h,0c4h,0b2h,0afh,0c0h,0a1h,022h,03ah	;a54f
	defb 089h,020h,00eh,0d0h,007h	;a55a   GOTO 2000
	defb 000h
l16500_fin:
;     Buscamos mil maneras de sacar 1,21 gigavatios, pero Doc dijo que, sin la energia de un rayo, no hay forma de producirlos.

; ESCENA 22: Doc ya tenia hecho un conversor. HEC = 1: por este camino no se llega al final bueno
l16750:	defw l16750_fin,16750		;a560   16750
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,032h	;a564   'シーン22
	defb 000h
l16750_fin:
l16800:	defw l16800_fin,16800		;a56d   16800
	defb 04dh,053h,024h,0efh,022h,0a2h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh,0c4h,05fh,021h,0c5h,0ddh,0c3h,020h	;a571   MS$="「1.21_キ゛カ゛ワット_!ナンテ ク゛ウセ゛ン ナンタ゛。 シ゛ツハ コンナコトモ アロウカト _ハイハ゜ワー・エナシ゛ー・コンハ゛ータ_ヲ ツクッテオイタンタ゛。":
	defb 0b8h,0deh,0b3h,0beh,0deh,0ddh,020h,0c5h,0ddh,0c0h,0deh,0a1h,020h,0bch,0deh,0c2h,0cah,020h,0bah,0ddh,0c5h,0bah,0c4h,0d3h	;a589
	defb 020h,0b1h,0dbh,0b3h,0b6h,0c4h,020h,05fh,0cah,0b2h,0cah,0dfh,0dch,0b0h,0a5h,0b4h,0c5h,0bch,0deh,0b0h,0a5h,0bah,0ddh,0cah	;a5a1
	defb 0deh,0b0h,0c0h,05fh,0a6h,020h,0c2h,0b8h,0afh,0c3h,0b5h,0b2h,0c0h,0ddh,0c0h,0deh,0a1h,022h,03ah	;a5b9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a5cc   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a5d2   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bah,0dah,0c3h,0deh,020h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh,0c4h,05fh,0c9h	;a5d8   MS$="コレテ゛ 1.21_キ゛カ゛ワット_ノ テ゛ンリョクヲ ツクリタ゛セルソ゛!」_ト゛ク_ハ ニヤット ワラッタ。":
	defb 020h,0c3h,0deh,0ddh,0d8h,0aeh,0b8h,0a6h,020h,0c2h,0b8h,0d8h,0c0h,0deh,0beh,0d9h,0bfh,0deh,021h,0a3h,05fh,0c4h,0deh,0b8h	;a5f0
	defb 05fh,0cah,020h,0c6h,0d4h,0afh,0c4h,020h,0dch,0d7h,0afh,0c0h,0a1h,022h,03ah	;a608
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a617   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a61d   GOSUB 4000:
	defb 048h,045h,043h,0efh,012h	;a623   HEC=1
	defb 000h
l16800_fin:
;     "¡1,21 gigavatios! ¡Que casualidad! Resulta que, por si algun dia hacia falta, tenia ya construido un conversor de energia de alta potencia.
;     ¡Con el sacaremos los 1,21 gigavatios!" Doc sonrio de oreja a oreja.
l16850:	defw l16850_fin,16850		;a629   16850
	defb 08bh,020h,054h,054h,020h,0dah	;a62d   IF TT THEN
	defb 020h,053h,043h,0efh,00fh,017h,020h	;a633    SC=23 
	defb 03ah,0a1h,020h,053h,043h,0efh,00fh,019h	;a63a   ELSE SC=25
	defb 000h
l16850_fin:
l16860:	defw l16860_fin,16860		;a643   16860
	defb 089h,020h,020h,00eh,046h,000h	;a647   GOTO  70
	defb 000h
l16860_fin:

; ESCENA 23: en la foto falta la cabeza del hermano; hay que juntar a los padres antes del sabado
l16900:	defw l16900_fin,16900		;a64e   16900
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,033h	;a652   'シーン23
	defb 000h
l16900_fin:
l16950:	defw l16950_fin,16950		;a65b   16950
	defb 053h,043h,0efh,00fh,017h,03ah	;a65f   SC=23:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;a665   GOSUB 3000:
	defb 08dh,020h,00eh,02ch,001h,03ah	;a66b   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,0d4h,0afh,0c4h,020h,0c9h,0bfh,0deh,0d0h,0b6h,0deh,020h,0c3h,0deh,0c3h,0b7h,0c0h,0a1h,0bch,0b6h	;a671   MS$="ヤット ノソ゛ミカ゛ テ゛テキタ。シカシ、マタシテモ モンタ゛イカ゛ オコッタ。「ナント、リョウシンニ アッタッテ!」_ト゛ク_ハ ホ゛クカ゛ カコヘ キテカラノ タイケンタ゛ンノ ナカテ゛ チチトハハニ アッタコトニ キョウミヲ シメシタ。":
	defb 0bch,0a4h,0cfh,0c0h,0bch,0c3h,0d3h,020h,0d3h,0ddh,0c0h,0deh,0b2h,0b6h,0deh,020h,0b5h,0bah,0afh,0c0h,0a1h,0a2h,0c5h,0ddh	;a689
	defb 0c4h,0a4h,0d8h,0aeh,0b3h,0bch,0ddh,0c6h,020h,0b1h,0afh,0c0h,0afh,0c3h,021h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0ceh	;a6a1
	defb 0deh,0b8h,0b6h,0deh,020h,0b6h,0bah,0cdh,020h,0b7h,0c3h,0b6h,0d7h,0c9h,020h,0c0h,0b2h,0b9h,0ddh,0c0h,0deh,0ddh,0c9h,020h	;a6b9
	defb 0c5h,0b6h,0c3h,0deh,020h,0c1h,0c1h,0c4h,0cah,0cah,0c6h,020h,0b1h,0afh,0c0h,0bah,0c4h,0c6h,020h,0b7h,0aeh,0b3h,0d0h,0a6h	;a6d1
	defb 020h,0bch,0d2h,0bch,0c0h,0a1h,022h,03ah	;a6e9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a6f1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a6f7   GOSUB 4000
	defb 000h
l16950_fin:
;     Por fin habia esperanza, pero surgio otro problema. "¿¡Que has visto a tus padres!?" De todo lo que le conte desde que llegue al pasado, a Doc le llamo la atencion que me hubiera encontrado con ellos.
l17000:	defw l17000_fin,17000		;a6fd   17000
	defb 04dh,053h,024h,0efh,022h,0c4h,0b8h,0c6h,020h,0c1h,0c1h,0b6h,0deh,020h,0b8h,0d9h,0cfh,0c6h,0cah,0c8h,0d7h,0dah,0d9h,0c9h	;a701   MS$="トクニ チチカ゛ クルマニハネラレルノヲ スクッタコトニキョウミヲ シメシタ。 「キミハ リョウシンノ サイショノテ゛アイヲ シ゛ャマシタンタ゛ヨ。 キミノ カソ゛クノ シャシンヲ ミセテクレ。」":
	defb 0a6h,020h,0bdh,0b8h,0afh,0c0h,0bah,0c4h,0c6h,0b7h,0aeh,0b3h,0d0h,0a6h,020h,0bch,0d2h,0bch,0c0h,0a1h,020h,0a2h,0b7h,0d0h	;a719
	defb 0cah,020h,0d8h,0aeh,0b3h,0bch,0ddh,0c9h,020h,0bbh,0b2h,0bch,0aeh,0c9h,0c3h,0deh,0b1h,0b2h,0a6h,020h,0bch,0deh,0ach,0cfh	;a731
	defb 0bch,0c0h,0ddh,0c0h,0deh,0d6h,0a1h,020h,0b7h,0d0h,0c9h,020h,0b6h,0bfh,0deh,0b8h,0c9h,020h,0bch,0ach,0bch,0ddh,0a6h,020h	;a749
	defb 0d0h,0beh,0c3h,0b8h,0dah,0a1h,0a3h,022h,03ah	;a761
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a76a   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a770   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0bch,0ach,0bch,0ddh,0a6h,020h,0d0h,0d9h,0c5h,0d8h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b5h	;a776   MS$="シャシンヲ ミルナリ _ト゛ク_ハ オモイ ヒョウシ゛ョウニナッタ。":
	defb 0d3h,0b2h,020h,0cbh,0aeh,0b3h,0bch,0deh,0aeh,0b3h,0c6h,0c5h,0afh,0c0h,0a1h,022h,03ah	;a78e
	defb 08dh,020h,00eh,0d0h,007h	;a79f   GOSUB 2000
	defb 000h
l17000_fin:
;     Le intereso sobre todo que salvara a mi padre del atropello. "Impediste el primer encuentro de tus padres. Enseniame la foto de tu familia."
;     En cuanto vio la foto, Doc se puso muy serio.
l17050:	defw l17050_fin,17050		;a7a5   17050
	defb 04dh,053h,024h,0efh,022h,0bch,0ach,0bch,0ddh,0c9h,020h,0c5h,0b6h,0c3h,0deh,0a4h,0b1h,0c6h,0c9h,020h,0b1h,0c0h,0cfh,0c9h	;a7a9   MS$="シャシンノ ナカテ゛、アニノ アタマノフ゛フ゛ンカ゛ キエテイタ。":
	defb 0cch,0deh,0cch,0deh,0ddh,0b6h,0deh,020h,0b7h,0b4h,0c3h,0b2h,0c0h,0a1h,022h,03ah	;a7c1
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a7d1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a7d7   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b7h,0d0h,0c9h,0bch,0c0h,0bah,0c4h,0c3h,0deh,0a4h,0d8h,0aeh,0b3h,0bch,0ddh,0b6h,0deh,020h	;a7dd   MS$="「キミノシタコトテ゛、リョウシンカ゛ ケッコン シナイカモ シレナイ。シタカ゛ッテ キミノ ニイサンモ ウマレナクナルワケタ゛。ツキ゛ハ ネエサンカ゛キエルタ゛ロウ。ソノツキ゛ハ キミタ゛。」":
	defb 0b9h,0afh,0bah,0ddh,020h,0bch,0c5h,0b2h,0b6h,0d3h,020h,0bch,0dah,0c5h,0b2h,0a1h,0bch,0c0h,0b6h,0deh,0afh,0c3h,020h,0b7h	;a7f5
	defb 0d0h,0c9h,020h,0c6h,0b2h,0bbh,0ddh,0d3h,020h,0b3h,0cfh,0dah,0c5h,0b8h,0c5h,0d9h,0dch,0b9h,0c0h,0deh,0a1h,0c2h,0b7h,0deh	;a80d
	defb 0cah,020h,0c8h,0b4h,0bbh,0ddh,0b6h,0deh,0b7h,0b4h,0d9h,0c0h,0deh,0dbh,0b3h,0a1h,0bfh,0c9h,0c2h,0b7h,0deh,0cah,020h,0b7h	;a825
	defb 0d0h,0c0h,0deh,0a1h,0a3h,022h,03ah	;a83d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a844   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a84a   GOSUB 4000
	defb 000h
l17050_fin:
;     En la foto, la cabeza de mi hermano habia desaparecido.
;     "Por lo que has hecho, puede que tus padres no se casen, asi que tu hermano no nacera. Despues desaparecera tu hermana. Y despues, tu."
l17100:	defw l17100_fin,17100		;a850   17100
	defb 04dh,053h,024h,0efh,022h,0a2h,0bdh,0b8h,0deh,0c6h,020h,0b6h,0deh,0afh,0bah,0b3h,0c6h,020h,0b2h,0b7h,0c5h,0bbh,0b2h,0a1h	;a854   MS$="「スク゛ニ カ゛ッコウニ イキナサイ。キミハ リョウシンノナカヲ トリモタナクテハ イケナイ。 ソレモ ツキ゛ノ ト゛ヨウヒ゛マテ゛ニ。」":
	defb 0b7h,0d0h,0cah,020h,0d8h,0aeh,0b3h,0bch,0ddh,0c9h,0c5h,0b6h,0a6h,020h,0c4h,0d8h,0d3h,0c0h,0c5h,0b8h,0c3h,0cah,020h,0b2h	;a86c
	defb 0b9h,0c5h,0b2h,0a1h,020h,0bfh,0dah,0d3h,020h,0c2h,0b7h,0deh,0c9h,020h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0cfh,0c3h,0deh,0c6h	;a884
	defb 0a1h,0a3h,022h,03ah	;a89c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a8a0   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a8a6   GOSUB 4000:
	defb 089h,020h,00eh,084h,04eh	;a8ac   GOTO 20100
	defb 000h
l17100_fin:
;     "Ve ahora mismo al instituto. Tienes que conseguir que tus padres se junten. Y antes del sabado."

; ESCENA 24, sin la camara: Doc mira el coche y Marty recuerda los 1,21 gigavatios. A la 22
l17150:	defw l17150_fin,17150		;a8b2   17150
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,034h	;a8b6   'シーン24
	defb 000h
l17150_fin:
l17200:	defw l17200_fin,17200		;a8bf   17200
	defb 053h,043h,0efh,00fh,018h,03ah	;a8c3   SC=24:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;a8c9   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01ch,03ah	;a8cf   PN=28:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a8d5   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0a6h,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0b2h,0b4h,0c6h,020h,0cah,0bah,0cbh	;a8db   MS$="クルマヲ _ト゛ク_ノ イエニ ハコヒ゛コンタ゛。_ト゛ク_ハ クルマヲ シラヘ゛テイルウチニ、ヒョウシ゛ョウカ゛ カタクナッテイッタ。":
	defb 0deh,0bah,0ddh,0c0h,0deh,0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b8h,0d9h,0cfh,0a6h,020h,0bch,0d7h,0cdh,0deh,0c3h,0b2h	;a8f3
	defb 0d9h,0b3h,0c1h,0c6h,0a4h,0cbh,0aeh,0b3h,0bch,0deh,0aeh,0b3h,0b6h,0deh,020h,0b6h,0c0h,0b8h,0c5h,0afh,0c3h,0b2h,0afh,0c0h	;a90b
	defb 0a1h,022h,03ah	;a923
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a926   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a92c   GOSUB 4000
	defb 000h
l17200_fin:
;     Metimos el coche en casa de Doc. Mientras lo examinaba, la cara se le iba poniendo cada vez mas seria.
l17250:	defw l17250_fin,17250		;a932   17250
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,0a4h,0bah,0c9h,0bfh,0b3h,0c1h,0c6h,0cah,020h,0c0h,0b2h,0cdh	;a936   MS$="「_マーティ_、コノソウチニハ タイヘンナ_エネルキ゛ー_カ゛ヒツヨウナ ヨウタ゛ネ。」「ソウイッテミレハ゛、ホ゛クカ゛ シュッハ゜ツスルマエ、_ト゛ク_カ゛ 1.21_キ゛カ゛ワット_ノテ゛ンリョクヲ _フ゜ルトニウム_テ゛ツクリタ゛ストカ イッテタナァ。」":
	defb 0ddh,0c5h,05fh,0b4h,0c8h,0d9h,0b7h,0deh,0b0h,05fh,0b6h,0deh,0cbh,0c2h,0d6h,0b3h,0c5h,020h,0d6h,0b3h,0c0h,0deh,0c8h,0a1h	;a94e
	defb 0a3h,0a2h,0bfh,0b3h,0b2h,0afh,0c3h,0d0h,0dah,0cah,0deh,0a4h,0ceh,0deh,0b8h,0b6h,0deh,020h,0bch,0adh,0afh,0cah,0dfh,0c2h	;a966
	defb 0bdh,0d9h,0cfh,0b4h,0a4h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,020h,031h,02eh,032h,031h,05fh,0b7h,0deh,0b6h,0deh,0dch,0afh	;a97e
	defb 0c4h,05fh,0c9h,0c3h,0deh,0ddh,0d8h,0aeh,0b8h,0a6h,020h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,0c3h,0deh,0c2h,0b8h	;a996
	defb 0d8h,0c0h,0deh,0bdh,0c4h,0b6h,020h,0b2h,0afh,0c3h,0c0h,0c5h,0a7h,0a1h,0a3h,022h,03ah	;a9ae
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a9bf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a9c5   GOSUB 4000:
	defb 089h,020h,00eh,0a0h,041h	;a9cb   GOTO 16800
	defb 000h
l17250_fin:
;     "Marty, este aparato necesita muchisima energia." "Ahora que lo dices, antes de que me fuera hablabas de sacar 1,21 gigavatios con plutonio."

; ESCENA 25, con el conversor y sin haber salvado al padre: se va enseguida, y acaba en la Villa (final 5)
l17300:	defw l17300_fin,17300		;a9d1   17300
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,035h	;a9d5   'シーン25
	defb 000h
l17300_fin:
l17350:	defw l17350_fin,17350		;a9de   17350
	defb 053h,043h,0efh,00fh,019h,03ah	;a9e2   SC=25:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;a9e8   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,00ah,03ah	;a9ee   PN=10:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a9f4   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c6h,05fh,0cah,0b2h	;a9fa   MS$="_ト゛ク_ハ _テ゛ロリアン_ニ_ハイハ゜ワー・エナシ゛ー・コンハ゛ータ_ ヲトリツケタ。":
	defb 0cah,0dfh,0dch,0b0h,0a5h,0b4h,0c5h,0bch,0deh,0b0h,0a5h,0bah,0ddh,0cah,0deh,0b0h,0c0h,05fh,020h,0a6h,0c4h,0d8h,0c2h,0b9h	;aa12
	defb 0c0h,0a1h,022h,03ah	;aa2a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aa2e   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0dah,0c3h,0deh,0b7h,0d0h,0a6h,020h,0d0h,0d7h,0b2h,0c6h,020h,0b6h,0b4h,0bch,0c3h,0b1h	;aa34   MS$="「コレテ゛キミヲ ミライニ カエシテアケ゛ラレルソ゛。サアノッタノッタ!!」 ":
	defb 0b9h,0deh,0d7h,0dah,0d9h,0bfh,0deh,0a1h,0bbh,0b1h,0c9h,0afh,0c0h,0c9h,0afh,0c0h,021h,021h,0a3h,020h,022h,03ah	;aa4c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aa62   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aa68   GOSUB 4000
	defb 000h
l17350_fin:
;     Doc instalo en el DeLorean el conversor de energia de alta potencia.
;     "Con esto te podre devolver al futuro. ¡Venga, sube, sube!"
l17400:	defw l17400_fin,17400		;aa6e   17400
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0c9h,020h,0bch,0deh,0aeh,0bch,0adh,0beh,0b7h,0c6h,0cah,020h,0b5h,0b5h,0b7h,0c5h	;aa72   MS$="クルマノ シ゛ョシュセキニハ オオキナハコカ゛ オカレテイル。ホ゛クハ クルマニノリコミ _ト゛ク_ニ サヨナラヲ イッタ。_ト゛ク_ハ ワライナカ゛ラ テヲ フッテイル。":
	defb 0cah,0bah,0b6h,0deh,020h,0b5h,0b6h,0dah,0c3h,0b2h,0d9h,0a1h,0ceh,0deh,0b8h,0cah,020h,0b8h,0d9h,0cfh,0c6h,0c9h,0d8h,0bah	;aa8a
	defb 0d0h,020h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0bbh,0d6h,0c5h,0d7h,0a6h,020h,0b2h,0afh,0c0h,0a1h,05fh,0c4h,0deh,0b8h,05fh	;aaa2
	defb 0cah,020h,0dch,0d7h,0b2h,0c5h,0b6h,0deh,0d7h,020h,0c3h,0a6h,020h,0cch,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;aaba
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aacf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aad5   GOSUB 4000
	defb 000h
l17400_fin:
;     En el asiento del copiloto hay una caja enorme. Subi al coche y me despedi de Doc, que me dice adios con la mano, sonriendo.
l17450:	defw l17450_fin,17450		;aadb   17450
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0a6h,020h,05fh,0bdh,0c0h,0b0h,0c4h,05fh,0bbh,0beh,020h,0b6h,0bfh,0b8h,0bch,0c0h	;aadf   MS$="クルマヲ _スタート_サセ カソクシタ。 _スヒ゜ート゛_ハ ツイニ 140km/hヲ _オーハ゛ー_シ 150km/hニ チカイ。 ソノトキ シ゛ョシュセキノ キカイカ゛ウナリタ゛シ ツイニ クルマハ ヒカリニ ツツマレタ。":
	defb 0a1h,020h,05fh,0bdh,0cbh,0dfh,0b0h,0c4h,0deh,05fh,0cah,020h,0c2h,0b2h,0c6h,020h,031h,034h,030h,06bh,06dh,02fh,068h,0a6h	;aaf7
	defb 020h,05fh,0b5h,0b0h,0cah,0deh,0b0h,05fh,0bch,020h,031h,035h,030h,06bh,06dh,02fh,068h,0c6h,020h,0c1h,0b6h,0b2h,0a1h,020h	;ab0f
	defb 0bfh,0c9h,0c4h,0b7h,020h,0bch,0deh,0aeh,0bch,0adh,0beh,0b7h,0c9h,020h,0b7h,0b6h,0b2h,0b6h,0deh,0b3h,0c5h,0d8h,0c0h,0deh	;ab27
	defb 0bch,020h,0c2h,0b2h,0c6h,020h,0b8h,0d9h,0cfh,0cah,020h,0cbh,0b6h,0d8h,0c6h,020h,0c2h,0c2h,0cfh,0dah,0c0h,0a1h,022h,03ah	;ab3f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ab57   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ab5d   GOSUB 4000:
	defb 089h,020h,00eh,066h,08fh	;ab63   GOTO 36710
	defb 000h
l17450_fin:
;     Arranque y acelere. Pase de 140 km/h y ya casi iba a 150. Entonces la maquina del asiento de al lado empezo a rugir y el coche se envolvio en luz.

; ESCENA 26, el instituto en 1955 (PIC29)
l20000:	defw l20000_fin,20000		;ab69   20000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,036h	;ab6d   'シーン26
	defb 000h
l20000_fin:
l20100:	defw l20100_fin,20100		;ab76   20100
	defb 053h,043h,0efh,00fh,01ah,03ah	;ab7a   SC=26:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;ab80   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01dh,03ah	;ab86   PN=29:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;ab8c   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b6h,0deh,0afh,0bah,0b3h,0c3h,0deh,020h,0c2h,0b2h,0c6h,0c1h,0c1h,0a6h,020h,0d0h,0c2h,0b9h,0c0h	;ab92   MS$="カ゛ッコウテ゛ ツイニチチヲ ミツケタ。 チチハ ホ゛クヲミテ _ホ゜カン_トシテイタカ゛、コ゛ウインニ ウテ゛ヲツカミ ハハノマエヘ ツレテイッタ。":
	defb 0a1h,020h,0c1h,0c1h,0cah,020h,0ceh,0deh,0b8h,0a6h,0d0h,0c3h,020h,05fh,0ceh,0dfh,0b6h,0ddh,05fh,0c4h,0bch,0c3h,0b2h,0c0h	;abaa
	defb 0b6h,0deh,0a4h,0bah,0deh,0b3h,0b2h,0ddh,0c6h,020h,0b3h,0c3h,0deh,0a6h,0c2h,0b6h,0d0h,020h,0cah,0cah,0c9h,0cfh,0b4h,0cdh	;abc2
	defb 020h,0c2h,0dah,0c3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;abda
	defb 08dh,020h,00eh,0d0h,007h	;abe4   GOSUB 2000
	defb 000h
l20100_fin:
;     Por fin encontre a mi padre en el instituto. Se quedo mirandome con la boca abierta, pero lo agarre del brazo y lo lleve a la fuerza delante de mi madre.
l20200:	defw l20200_fin,20200		;abea   20200
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;abee   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;abf5   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,020h,00eh,056h,04fh,02ch,00eh,070h,017h,02ch,00eh,01eh,050h,02ch,00eh,070h,017h,02ch,00eh	;abfb   ON L GOSUB  20310,6000,20510,6000,20710,6000,6000,6000,21210,6000,6000,5000
	defb 0e6h,050h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0dah,052h,02ch,00eh,070h,017h,02ch,00eh	;ac13
	defb 070h,017h,02ch,00eh,088h,013h	;ac2b
	defb 000h
l20200_fin:
l20300:	defw l20300_fin,20300		;ac32   20300
	defb 089h,020h,020h,00eh,0e8h,04eh	;ac36   GOTO  20200
	defb 000h
l20300_fin:

; Mirar (el poster del baile pone PM = 1), hablar, escuchar
l20310:	defw l20310_fin,20310		;ac3d   20310
	defb 08ch,020h,020h,00eh,056h,04fh,03ah	;ac41   RESTORE  20310:
	defb 084h,020h,034h,02ch,05fh,0c4h,0deh,0b8h,05fh,02ch,0c1h,0c1h,02ch,05fh,0bdh,0c4h,0d8h,0b8h,0d7h,0ddh,0c4h,0deh,05fh,02ch	;ac48   DATA 4,_ト゛ク_,チチ,_ストリクラント゛_,_ホ゜スター_,ハハ
	defb 05fh,0ceh,0dfh,0bdh,0c0h,0b0h,05fh,02ch,0cah,0cah	;ac60
	defb 000h
l20310_fin:
;     Doc
;     Padre
;     Strickland
;     Poster
;     Madre
l20320:	defw l20320_fin,20320		;ac6b   20320
	defb 08dh,020h,00eh,064h,000h,03ah	;ac6f   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,06ah,04fh,02ch,00eh,074h,04fh,02ch,00eh,07eh,04fh,02ch,00eh,088h,04fh,02ch,00eh,092h	;ac75   ON L GOTO 20330,20340,20350,20360,20370
	defb 04fh	;ac8d
	defb 000h
l20320_fin:
l20330:	defw l20330_fin,20330		;ac8f   20330
	defb 04dh,053h,024h,0efh,022h,0dbh,0b3h,0b6h,0c9h,020h,0bdh,0d0h,0c3h,0deh,05fh,0ceh,0dfh,0bdh,0c0h,0b0h,05fh,0a6h,020h,0d0h	;ac93   MS$="ロウカノ スミテ゛_ホ゜スター_ヲ ミテイル":
	defb 0c3h,0b2h,0d9h,022h,03ah	;acab
	defb 089h,020h,00eh,0d0h,007h	;acb0   GOTO 2000
	defb 000h
l20330_fin:
;     Esta en un rincon del pasillo mirando un poster.
l20340:	defw l20340_fin,20340		;acb6   20340
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0b2h,0b7h,0b6h,0deh,0afh,0c3h,020h,05fh,0ceh,0dfh,0b0h,0bdh,0deh,05fh,0a6h	;acba   MS$="チチハ イキカ゛ッテ _ホ゜ース゛_ヲ ツケテイル":
	defb 020h,0c2h,0b9h,0c3h,0b2h,0d9h,022h,03ah	;acd2
	defb 089h,020h,00eh,0d0h,007h	;acda   GOTO 2000
	defb 000h
l20340_fin:
;     Mi padre se las da de duro y pone poses.
l20350:	defw l20350_fin,20350		;ace0   20350
	defb 04dh,053h,024h,0efh,022h,05fh,0bdh,0c4h,0d8h,0b8h,0d7h,0ddh,0c4h,0deh,05fh,0beh,0ddh,0beh,0b2h,0b6h,0deh,0b2h,0d9h,021h	;ace4   MS$="_ストリクラント゛_センセイカ゛イル! ホ゛クノ シッテイル センセイト チットモカワッテイナイ。 センセイハ ムカシカラ ハケ゛テイタンタ゛。":
	defb 020h,0ceh,0deh,0b8h,0c9h,020h,0bch,0afh,0c3h,0b2h,0d9h,020h,0beh,0ddh,0beh,0b2h,0c4h,020h,0c1h,0afh,0c4h,0d3h,0b6h,0dch	;acfc
	defb 0afh,0c3h,0b2h,0c5h,0b2h,0a1h,020h,0beh,0ddh,0beh,0b2h,0cah,020h,0d1h,0b6h,0bch,0b6h,0d7h,020h,0cah,0b9h,0deh,0c3h,0b2h	;ad14
	defb 0c0h,0ddh,0c0h,0deh,0a1h,022h,03ah	;ad2c
	defb 089h,020h,00eh,0d0h,007h	;ad33   GOTO 2000
	defb 000h
l20350_fin:
;     ¡Es el profesor Strickland! Esta igual que el que yo conozco. Ya entonces era calvo.
l20360:	defw l20360_fin,20360		;ad39   20360
	defb 050h,04dh,0efh,012h,03ah	;ad3d   PM=1:
	defb 04dh,053h,024h,0efh,022h,060h,0bch,0ddh,0b6h,0b2h,0c9h,020h,05fh,0c0h,0deh,0ddh,0bdh,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,05fh	;ad42   MS$="`シンカイノ _タ゛ンスハ゜ーティー_・11も12やト゛ヨウヒ゛カイサイ`":
	defb 0a5h,031h,031h,0f3h,031h,032h,0f4h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0b6h,0b2h,0bbh,0b2h,060h,022h,03ah	;ad5a
	defb 089h,020h,00eh,0d0h,007h	;ad6e   GOTO 2000
	defb 000h
l20360_fin:
;     "Baile "El fondo del mar", sabado 12 de noviembre"
l20370:	defw l20370_fin,20370		;ad74   20370
	defb 04dh,053h,024h,0efh,022h,0cah,0cah,0cah,0a4h,0c5h,0ddh,0c4h,0c5h,0b8h,020h,0b3h,0afh,0c4h,0d8h,0bch,0c0h,0d2h,0c2h,0b7h	;ad78   MS$="ハハハ、ナントナク ウットリシタメツキテ゛ ホ゛クヲ ミテイル。":
	defb 0c3h,0deh,020h,0ceh,0deh,0b8h,0a6h,020h,0d0h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;ad90
	defb 089h,020h,00eh,0d0h,007h	;ad9f   GOTO 2000
	defb 000h
l20370_fin:
;     Mi madre me mira con ojos soniadores.
l20510:	defw l20510_fin,20510		;ada5   20510
	defb 08ch,020h,020h,00eh,01eh,050h,03ah	;ada9   RESTORE  20510:
	defb 084h,020h,031h,02ch,0cah,0cah,02ch,05fh,0c4h,0deh,0b8h,05fh	;adb0   DATA 1,ハハ,_ト゛ク_
	defb 000h
l20510_fin:
;     Madre
;     Doc
l20520:	defw l20520_fin,20520		;adbd   20520
	defb 08dh,020h,00eh,064h,000h,03ah	;adc1   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,032h,050h,02ch,00eh,03ch,050h	;adc7   ON L GOTO  20530,20540
	defb 000h
l20520_fin:
l20530:	defw l20530_fin,20530		;add6   20530
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0dbh,0dah,0b2h,0ddh,05fh,020h,0bch,0aeh,0b3h,0b6h,0b2h,0bdh,0d9h,0d6h,0a4h,0bah,0c1h	;adda   MS$="「_ロレイン_ ショウカイスルヨ、コチラハ _シ゛ョーシ゛・マクフライ_」 シカシ ハハハ、ホ゛クノホウ ハ゛カリミテイル。 「アタマノケカ゛ハ タ゛イシ゛ョウフ゛?」":
	defb 0d7h,0cah,020h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,0a5h,0cfh,0b8h,0cch,0d7h,0b2h,05fh,0a3h,020h,0bch,0b6h,0bch,020h,0cah	;adf2
	defb 0cah,0cah,0a4h,0ceh,0deh,0b8h,0c9h,0ceh,0b3h,020h,0cah,0deh,0b6h,0d8h,0d0h,0c3h,0b2h,0d9h,0a1h,020h,0a2h,0b1h,0c0h,0cfh	;ae0a
	defb 0c9h,0b9h,0b6h,0deh,0cah,020h,0c0h,0deh,0b2h,0bch,0deh,0aeh,0b3h,0cch,0deh,03fh,0a3h,022h,03ah	;ae22
	defb 089h,020h,00eh,0d0h,007h	;ae35   GOTO 2000
	defb 000h
l20530_fin:
;     "Lorraine, te presento a George McFly." Pero mi madre solo me mira a mi. "¿Que tal la herida de la cabeza?"
l20540:	defw l20540_fin,20540		;ae3b   20540
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cfh,0b0h,0c3h,0a8h,0a4h,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,0a6h,020h,0b2h,0ddh,0bch	;ae3f   MS$="「_マーティ、シ゛ョーシ゛_ヲ インショウ ツ゛ケルンタ゛。」ソンナニ カンタンニイケハ゛ クロウシナイヨ。":
	defb 0aeh,0b3h,020h,0c2h,0deh,0b9h,0d9h,0ddh,0c0h,0deh,0a1h,0a3h,0bfh,0ddh,0c5h,0c6h,020h,0b6h,0ddh,0c0h,0ddh,0c6h,0b2h,0b9h	;ae57
	defb 0cah,0deh,020h,0b8h,0dbh,0b3h,0bch,0c5h,0b2h,0d6h,0a1h,022h,03ah	;ae6f
	defb 089h,020h,00eh,0d0h,007h	;ae7c   GOTO 2000
	defb 000h
l20540_fin:
;     "Marty, haz que George la impresione." Como si fuera tan facil.
l20710:	defw l20710_fin,20710		;ae82   20710
	defb 04dh,053h,024h,0efh,022h,05fh,0c1h,0ach,0b2h,0d1h,05fh,0b6h,0deh,0c5h,0afh,0c3h,0a4h,0d0h,0ddh,0c5h,0b7h,0aeh,0b3h,0bch	;ae86   MS$="_チャイム_カ゛ナッテ、ミンナキョウシツヘ イコウトシテイル。":
	defb 0c2h,0cdh,020h,0b2h,0bah,0b3h,0c4h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;ae9e
	defb 089h,020h,00eh,0d0h,007h	;aeac   GOTO 2000
	defb 000h
l20710_fin:
;     Suena el timbre y todos se van a clase.

; Ir: si no se ha mirado el poster, no pasa nada y no se explica por que
l21210:	defw l21210_fin,21210		;aeb2   21210
	defb 08bh,020h,050h,04dh,020h,0dah	;aeb6   IF PM THEN
	defb 020h,04dh,053h,024h,0efh,022h,0d0h,0ddh,0c5h,020h,0b7h,0aeh,0b3h,0bch,0c2h,0c6h,020h,0d1h,0b6h,0afh,0c0h,0c9h,0c3h,0deh	;aebc    MS$="ミンナ キョウシツニ ムカッタノテ゛、 ホ゛クハ _ト゛ク_ノトコロヘ イッタ。":
	defb 0a4h,020h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0c4h,0bah,0dbh,0cdh,020h,0b2h,0afh,0c0h,0a1h,022h,03ah	;aed4
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aeec   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bbh,0b8h,0beh,0ddh,0a6h,020h,0c8h,0d8h,0c5h,0b5h,0bfh,0b3h,0a1h,0b7h,0d0h,0c9h,020h,0b5h	;aef2   MS$="「サクセンヲ ネリナオソウ。キミノ オトウサンニ オカアサンヲ _タ゛ンス・ハ゜ーティー_ニ サソワセルンタ゛。」":
	defb 0c4h,0b3h,0bbh,0ddh,0c6h,020h,0b5h,0b6h,0b1h,0bbh,0ddh,0a6h,020h,05fh,0c0h,0deh,0ddh,0bdh,0a5h,0cah,0dfh,0b0h,0c3h,0a8h	;af0a
	defb 0b0h,05fh,0c6h,020h,0bbh,0bfh,0dch,0beh,0d9h,0ddh,0c0h,0deh,0a1h,0a3h,022h,03ah	;af22
	defb 08dh,020h,00eh,0d0h,007h,03ah	;af32   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;af38   GOSUB 4000:
	defb 08eh,020h,020h,00eh,006h,054h,020h	;af3e   RETURN  21510 
	defb 03ah,0a1h,020h,08eh,020h	;af45   ELSE RETURN 
	defb 000h
l21210_fin:
;     Como todos se habian ido a clase, volvi a casa de Doc.
;     "Hay que cambiar de plan. Vamos a hacer que tu padre invite a tu madre al baile."

; ESCENA 27, el comedor (PIC30). Hay que decirle a George que Lorraine quiere ir con el
l21500:	defw l21500_fin,21500		;af4b   21500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,037h	;af4f   'シーン27
	defb 000h
l21500_fin:
l21510:	defw l21510_fin,21510		;af58   21510
	defb 053h,043h,0efh,00fh,01bh,03ah	;af5c   SC=27:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;af62   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01eh,03ah	;af68   PN=30:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;af6e   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0bch,0aeh,0b8h,0c4h,0deh,0b3h,0c3h,0deh,020h,0c5h,0c6h,0b6h,0b6h,0b7h,0d3h	;af74   MS$="チチハ ショクト゛ウテ゛ ナニカカキモノヲ シテイル。":
	defb 0c9h,0a6h,020h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;af8c
	defb 08dh,020h,00eh,0d0h,007h	;af96   GOSUB 2000
	defb 000h
l21510_fin:
;     Mi padre esta escribiendo algo en el comedor.
l21520:	defw l21520_fin,21520		;af9c   21520
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;afa0   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;afa7   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,020h,00eh,06ah,054h,02ch,00eh,070h,017h,02ch,00eh,032h,055h,02ch,00eh,096h,055h,02ch,00eh	;afad   ON L GOSUB  21610,6000,21810,21910,6000,6000,22210,6000,6000,6000,6000,5000
	defb 070h,017h,02ch,00eh,070h,017h,02ch,00eh,0c2h,056h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh	;afc5
	defb 070h,017h,02ch,00eh,088h,013h	;afdd
	defb 000h
l21520_fin:
l21530:	defw l21530_fin,21530		;afe4   21530
	defb 089h,020h,020h,00eh,010h,054h	;afe8   GOTO  21520
	defb 000h
l21530_fin:
l21610:	defw l21610_fin,21610		;afef   21610
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0a6h,020h,0d0h,0d9h,0c4h,0a4h,0b2h,0afh,0bch,0aeh,0b3h,0b9h,0ddh,0d2h,0b2h,020h,0c5h	;aff3   MS$="チチヲ ミルト、イッショウケンメイ ナニカカキモノヲ シテイル。 ホ゛クノ コトナト゛ カ゛ンチュウニ ナイミタイタ゛。":
	defb 0c6h,0b6h,0b6h,0b7h,0d3h,0c9h,0a6h,020h,0bch,0c3h,0b2h,0d9h,0a1h,020h,0ceh,0deh,0b8h,0c9h,020h,0bah,0c4h,0c5h,0c4h,0deh	;b00b
	defb 020h,0b6h,0deh,0ddh,0c1h,0adh,0b3h,0c6h,020h,0c5h,0b2h,0d0h,0c0h,0b2h,0c0h,0deh,0a1h,022h,03ah	;b023
	defb 089h,020h,020h,00eh,0d0h,007h	;b036   GOTO  2000
	defb 000h
l21610_fin:
;     Mi padre esta escribiendo, muy concentrado. No me hace ni caso.
l21810:	defw l21810_fin,21810		;b03d   21810
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cah,0b2h,0a4h,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,0a4h,0c5h,0c6h,0a6h,020h,0b6h,0b2h	;b041   MS$="「_ハイ、シ゛ョーシ゛_、ナニヲ カイテイルノ。」「ショウセツサ、SFショウセツヲ カイテイルンタ゛」「キミニ ソンナサイノウカ゛ アルトハ シラナカッタヨ。ネェ ヨマセテ?」「タ゛メタ゛ヨ。ハス゛カシイシ、サイノウカ゛ナイッテ イワレルノハ イヤタ゛シ ・・・。」":
	defb 0c3h,0b2h,0d9h,0c9h,0a1h,0a3h,0a2h,0bch,0aeh,0b3h,0beh,0c2h,0bbh,0a4h,053h,046h,0bch,0aeh,0b3h,0beh,0c2h,0a6h,020h,0b6h	;b059
	defb 0b2h,0c3h,0b2h,0d9h,0ddh,0c0h,0deh,0a3h,0a2h,0b7h,0d0h,0c6h,020h,0bfh,0ddh,0c5h,0bbh,0b2h,0c9h,0b3h,0b6h,0deh,020h,0b1h	;b071
	defb 0d9h,0c4h,0cah,020h,0bch,0d7h,0c5h,0b6h,0afh,0c0h,0d6h,0a1h,0c8h,0aah,020h,0d6h,0cfh,0beh,0c3h,03fh,0a3h,0a2h,0c0h,0deh	;b089
	defb 0d2h,0c0h,0deh,0d6h,0a1h,0cah,0bdh,0deh,0b6h,0bch,0b2h,0bch,0a4h,0bbh,0b2h,0c9h,0b3h,0b6h,0deh,0c5h,0b2h,0afh,0c3h,020h	;b0a1
	defb 0b2h,0dch,0dah,0d9h,0c9h,0cah,020h,0b2h,0d4h,0c0h,0deh,0bch,020h,0a5h,0a5h,0a5h,0a1h,0a3h,022h,03ah	;b0b9
	defb 089h,020h,020h,00eh,0d0h,007h	;b0cd   GOTO  2000
	defb 000h
l21810_fin:
;     "Hola, George, ¿que escribes?" "Un relato. De ciencia ficcion." "No sabia que se te daba bien. ¿Me lo dejas leer?" "No, que verguenza. Y no quiero que me digan que no valgo para esto..."
l21910:	defw l21910_fin,21910		;b0d4   21910
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0bch,0deh,0aeh,02dh,0bch,0deh,05fh,0a4h,0bch,0deh,0c2h,0cah,020h,05fh,0dbh,0dah,0b2h	;b0d8   MS$="「_シ゛ョ-シ゛_、シ゛ツハ _ロレイン_ニ キミヲ _タ゛ンス_ニ サソウヨウ、タノマレタンタ゛。カノシ゛ョ、キミヲ キニイッタヨウタ゛セ゛。」":
	defb 0ddh,05fh,0c6h,020h,0b7h,0d0h,0a6h,020h,05fh,0c0h,0deh,0ddh,0bdh,05fh,0c6h,020h,0bbh,0bfh,0b3h,0d6h,0b3h,0a4h,0c0h,0c9h	;b0f0
	defb 0cfh,0dah,0c0h,0ddh,0c0h,0deh,0a1h,0b6h,0c9h,0bch,0deh,0aeh,0a4h,0b7h,0d0h,0a6h,020h,0b7h,0c6h,0b2h,0afh,0c0h,0d6h,0b3h	;b108
	defb 0c0h,0deh,0beh,0deh,0a1h,0a3h,022h,03ah	;b120
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b128   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b12e   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0ceh,0ddh,0c4h,0b3h,0b6h,0b2h,03fh,020h,0c3h,0deh,0d3h,0bbh,0bfh,0afh,0c3h,020h,0bah,0c4h	;b134   MS$="「ホントウカイ? テ゛モサソッテ コトワラレタライヤタ゛シ ・・・ ソレニ、カノシ゛ョノアイテハ キマッテイルミタイタ゛ヨ。」チチハ マエノ_テーフ゛ル_ヲ ユヒ゛サシタ。":
	defb 0dch,0d7h,0dah,0c0h,0d7h,0b2h,0d4h,0c0h,0deh,0bch,020h,0a5h,0a5h,0a5h,020h,0bfh,0dah,0c6h,0a4h,0b6h,0c9h,0bch,0deh,0aeh	;b14c
	defb 0c9h,0b1h,0b2h,0c3h,0cah,020h,0b7h,0cfh,0afh,0c3h,0b2h,0d9h,0d0h,0c0h,0b2h,0c0h,0deh,0d6h,0a1h,0a3h,0c1h,0c1h,0cah,020h	;b164
	defb 0cfh,0b4h,0c9h,05fh,0c3h,0b0h,0cch,0deh,0d9h,05fh,0a6h,020h,0d5h,0cbh,0deh,0bbh,0bch,0c0h,0a1h,022h,03ah	;b17c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b191   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b197   GOSUB 4000:
	defb 08eh,020h,00eh,0e2h,059h	;b19d   RETURN 23010
	defb 000h
l21910_fin:
;     "George, en realidad Lorraine me ha pedido que te diga que la invites al baile. Creo que le gustas."
;     "¿De verdad? Pero no quiero que me diga que no... Y ademas parece que ya tiene pareja." Mi padre senialo la mesa de delante.
l22210:	defw l22210_fin,22210		;b1a3   22210
	defb 04dh,053h,024h,0efh,022h,0cah,0cah,0d3h,020h,0bch,0aeh,0b8h,0c4h,0deh,0b3h,0c6h,020h,0b7h,0c3h,0b3h,0d9h,0b6h,0c4h,0b5h	;b1a7   MS$="ハハモ ショクト゛ウニ キテウルカトオモイ サカ゛スト、チチト サホト゛トオクナイ _テーフ゛ル_ニ スワッテイタ。":
	defb 0d3h,0b2h,020h,0bbh,0b6h,0deh,0bdh,0c4h,0a4h,0c1h,0c1h,0c4h,020h,0bbh,0ceh,0c4h,0deh,0c4h,0b5h,0b8h,0c5h,0b2h,020h,05fh	;b1bf
	defb 0c3h,0b0h,0cch,0deh,0d9h,05fh,0c6h,020h,0bdh,0dch,0afh,0c3h,0b2h,0c0h,0a1h,022h,03ah	;b1d7
	defb 089h,020h,00eh,0d0h,007h	;b1e8   GOTO 2000
	defb 000h
l22210_fin:
;     Pense que mi madre tambien estaria en el comedor. La busque y la vi sentada en una mesa cerca de la de mi padre.

; ESCENA 28, Biff molesta a Lorraine (PIC31): ayudarla o no
l23000:	defw l23000_fin,23000		;b1ee   23000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,038h	;b1f2   'シーン28
	defb 000h
l23000_fin:
l23010:	defw l23010_fin,23010		;b1fb   23010
	defb 053h,043h,0efh,00fh,01ch,03ah	;b1ff   SC=28:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b205   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,01fh,03ah	;b20b   PN=31:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b211   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b3h,0bch,0dbh,0c9h,05fh,0c3h,0b0h,0cch,0deh,0d9h,05fh,0c3h,0deh,0cah,0a4h,05fh,0cbh,0deh,0cch	;b217   MS$="ウシロノ_テーフ゛ル_テ゛ハ、_ヒ゛フ_カ゛ ハハノカタニテヲオキ、_ニヤニヤ_シナカ゛ラ クト゛イテイル。 ハハ ハ、イヤカ゛ッテ ニケ゛ヨウトシテイル。":
	defb 05fh,0b6h,0deh,020h,0cah,0cah,0c9h,0b6h,0c0h,0c6h,0c3h,0a6h,0b5h,0b7h,0a4h,05fh,0c6h,0d4h,0c6h,0d4h,05fh,0bch,0c5h,0b6h	;b22f
	defb 0deh,0d7h,020h,0b8h,0c4h,0deh,0b2h,0c3h,0b2h,0d9h,0a1h,020h,0cah,0cah,020h,0cah,0a4h,0b2h,0d4h,0b6h,0deh,0afh,0c3h,020h	;b247
	defb 0c6h,0b9h,0deh,0d6h,0b3h,0c4h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b25f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b26c   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0c0h,0bdh,0b9h,0d9h,03fh,022h,03ah	;b272   MS$="タスケル?":
	defb 08dh,020h,00eh,0d0h,007h	;b27e   GOSUB 2000
	defb 000h
l23010_fin:
;     En la mesa de atras, Biff le ha puesto la mano en el hombro a mi madre y le tira los tejos con una sonrisita. Ella no quiere e intenta apartarse.
;     ¿La ayudas?
l23020:	defw l23020_fin,23020		;b284   23020
	defb 08dh,020h,00eh,0f4h,001h,03ah	;b288   GOSUB 500:
	defb 08dh,020h,00eh,02ch,001h,03ah	;b28e   GOSUB 300:
	defb 08bh,020h,053h,031h,020h,0dah	;b294   IF S1 THEN
	defb 020h,00eh,0cch,05bh,020h	;b29a    23500 
	defb 03ah,0a1h,020h,00eh,03ch,05ah	;b29f   ELSE 23100
	defb 000h
l23020_fin:

; ESCENA 29, ayudarla: llega Strickland
l23090:	defw l23090_fin,23090		;b2a6   23090
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,032h,039h	;b2aa   'シーン29
	defb 000h
l23090_fin:
l23100:	defw l23100_fin,23100		;b2b3   23100
	defb 053h,043h,0efh,00fh,01dh,03ah	;b2b7   SC=29:
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cbh,0deh,0cch,0a4h,0dbh,0dah,0b2h,0ddh,05fh,0b6h,0d7h,020h,0c3h,0a6h,0c4h,0deh,0b9h	;b2bd   MS$="「_ヒ゛フ、ロレイン_カラ テヲト゛ケロ!」ホ゛クカ゛ イウト _ヒ゛フ_ハタチアカ゛ッタ。メカ゛ オコッテイル。":
	defb 0dbh,021h,0a3h,0ceh,0deh,0b8h,0b6h,0deh,020h,0b2h,0b3h,0c4h,020h,05fh,0cbh,0deh,0cch,05fh,0cah,0c0h,0c1h,0b1h,0b6h,0deh	;b2d5
	defb 0afh,0c0h,0a1h,0d2h,0b6h,0deh,020h,0b5h,0bah,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b2ed
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b2fd   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b303   GOSUB 4000
	defb 000h
l23100_fin:
;     "¡Biff, quitale las manos de encima a Lorraine!", le dije. Biff se levanto, con cara de furia.
l23110:	defw l23110_fin,23110		;b309   23110
	defb 04dh,053h,024h,0efh,022h,0a2h,0c5h,0ddh,0c0h,0deh,0a4h,0b7h,0bbh,0cfh,0a1h,0a3h,020h,05fh,0cbh,0deh,0cch,05fh,0cah,020h	;b30d   MS$="「ナンタ゛、キサマ。」 _ヒ゛フ_ハ ホ゛クノ ムナク゛ラヲ ツカンタ゛モノノスク゛テヲ ハナシタ。「オマエハ シンカ゛オタ゛カラナ。カンヘ゛ンシテヤル。」トイイノコシテ、テ゛テイッテシマッタ。":
	defb 0ceh,0deh,0b8h,0c9h,020h,0d1h,0c5h,0b8h,0deh,0d7h,0a6h,020h,0c2h,0b6h,0ddh,0c0h,0deh,0d3h,0c9h,0c9h,0bdh,0b8h,0deh,0c3h	;b325
	defb 0a6h,020h,0cah,0c5h,0bch,0c0h,0a1h,0a2h,0b5h,0cfh,0b4h,0cah,020h,0bch,0ddh,0b6h,0deh,0b5h,0c0h,0deh,0b6h,0d7h,0c5h,0a1h	;b33d
	defb 0b6h,0ddh,0cdh,0deh,0ddh,0bch,0c3h,0d4h,0d9h,0a1h,0a3h,0c4h,0b2h,0b2h,0c9h,0bah,0bch,0c3h,0a4h,0c3h,0deh,0c3h,0b2h,0afh	;b355
	defb 0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;b36d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b375   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b37b   GOSUB 4000
	defb 000h
l23110_fin:
;     "¿Y tu de que vas?" Biff me agarro de la pechera, pero enseguida me solto. "Como eres nuevo, te lo perdono", dijo, y se fue.
l23120:	defw l23120_fin,23120		;b381   23120
	defb 04dh,053h,024h,0efh,022h,0b2h,0d4h,0c6h,020h,0cbh,0b7h,0b7h,0deh,0dch,0b6h,0deh,0b2h,0b2h,0c9h,0c3h,0deh,0a4h,0b3h,0bch	;b385   MS$="イヤニ ヒキキ゛ワカ゛イイノテ゛、ウシロヲ フリカエッテミルト、_ストリクラント゛_センセイカ゛タッテイタ。「キミ、ミカケナイカオタ゛ナ。カ゛ッコウテ゛ハ _ハ゛カ_ナマネハ ヤメタホウカ゛イイソ゛。」":
	defb 0dbh,0a6h,020h,0cch,0d8h,0b6h,0b4h,0afh,0c3h,0d0h,0d9h,0c4h,0a4h,05fh,0bdh,0c4h,0d8h,0b8h,0d7h,0ddh,0c4h,0deh,05fh,0beh	;b39d
	defb 0ddh,0beh,0b2h,0b6h,0deh,0c0h,0afh,0c3h,0b2h,0c0h,0a1h,0a2h,0b7h,0d0h,0a4h,0d0h,0b6h,0b9h,0c5h,0b2h,0b6h,0b5h,0c0h,0deh	;b3b5
	defb 0c5h,0a1h,0b6h,0deh,0afh,0bah,0b3h,0c3h,0deh,0cah,020h,05fh,0cah,0deh,0b6h,05fh,0c5h,0cfh,0c8h,0cah,020h,0d4h,0d2h,0c0h	;b3cd
	defb 0ceh,0b3h,0b6h,0deh,0b2h,0b2h,0bfh,0deh,0a1h,0a3h,022h,03ah	;b3e5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b3f1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b3f7   GOSUB 4000:
	defb 089h,020h,00eh,0cah,05dh	;b3fd   GOTO 24010
	defb 000h
l23120_fin:
;     Me extranio que se rindiera tan pronto. Mire hacia atras y ahi estaba el profesor Strickland. "A ti no te conozco. En el instituto, mas vale que no hagas tonterias."

; ESCENA 30, no ayudarla: tambien llega Strickland. Las dos dan igual
l23500:	defw l23500_fin,23500		;b403   23500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,030h	;b407   'シーン30
	defb 000h
l23500_fin:
l23510:	defw l23510_fin,23510		;b410   23510
	defb 053h,043h,0efh,00fh,01eh,03ah	;b414   SC=30:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0cah,0cah,0a6h,0c0h,0bdh,0b9h,0d6h,0b3h,0c4h,020h,0b5h,0d3h,0afh,0c0h	;b41a   MS$="ホ゛クハ ハハヲタスケヨウト オモッタカ゛、ホ゛クシ゛シンカ゛ テ゛テイッテハ ナニモカイケツテ゛キナイコトニ キカ゛ツイタ。シカシ、チチカ゛ ハハヲ タスケルトモ オモエナイシ、ト゛ウシタライイカ コマッテシマッタ。":
	defb 0b6h,0deh,0a4h,0ceh,0deh,0b8h,0bch,0deh,0bch,0ddh,0b6h,0deh,020h,0c3h,0deh,0c3h,0b2h,0afh,0c3h,0cah,020h,0c5h,0c6h,0d3h	;b432
	defb 0b6h,0b2h,0b9h,0c2h,0c3h,0deh,0b7h,0c5h,0b2h,0bah,0c4h,0c6h,020h,0b7h,0b6h,0deh,0c2h,0b2h,0c0h,0a1h,0bch,0b6h,0bch,0a4h	;b44a
	defb 0c1h,0c1h,0b6h,0deh,020h,0cah,0cah,0a6h,020h,0c0h,0bdh,0b9h,0d9h,0c4h,0d3h,020h,0b5h,0d3h,0b4h,0c5h,0b2h,0bch,0a4h,0c4h	;b462
	defb 0deh,0b3h,0bch,0c0h,0d7h,0b2h,0b2h,0b6h,020h,0bah,0cfh,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;b47a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b48e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b494   GOSUB 4000
	defb 000h
l23510_fin:
;     Pense en ayudar a mi madre, pero me di cuenta de que, si me meto yo, no se arregla nada. Y tampoco creo que mi padre la vaya a ayudar. No sabia que hacer.
l23520:	defw l23520_fin,23520		;b49a   23520
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0c4h,0b7h,0a4h,05fh,0bdh,0c4h,0d8h,0b8h,0d7h,0ddh,0c4h,0deh,05fh,0beh,0ddh,0beh,0b2h	;b49e   MS$="ソノトキ、_ストリクラント゛_センセイカ゛ ヤッテキタ。ソレヲ ミタ_ヒ゛フ_ハ コソコソト ショクト゛ウヲ テ゛テイッタ。アノ _ヒ゛フ_モ、_ストリクラント゛_センセイニハアタマカ゛ アカ゛ラナイラシイ。 シカシ、タスカッタ。":
	defb 0b6h,0deh,020h,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,0bfh,0dah,0a6h,020h,0d0h,0c0h,05fh,0cbh,0deh,0cch,05fh,0cah,020h,0bah,0bfh	;b4b6
	defb 0bah,0bfh,0c4h,020h,0bch,0aeh,0b8h,0c4h,0deh,0b3h,0a6h,020h,0c3h,0deh,0c3h,0b2h,0afh,0c0h,0a1h,0b1h,0c9h,020h,05fh,0cbh	;b4ce
	defb 0deh,0cch,05fh,0d3h,0a4h,05fh,0bdh,0c4h,0d8h,0b8h,0d7h,0ddh,0c4h,0deh,05fh,0beh,0ddh,0beh,0b2h,0c6h,0cah,0b1h,0c0h,0cfh	;b4e6
	defb 0b6h,0deh,020h,0b1h,0b6h,0deh,0d7h,0c5h,0b2h,0d7h,0bch,0b2h,0a1h,020h,0bch,0b6h,0bch,0a4h,0c0h,0bdh,0b6h,0afh,0c0h,0a1h	;b4fe
	defb 022h,03ah	;b516
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b518   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b51e   GOSUB 4000
	defb 000h
l23520_fin:
;     Entonces llego el profesor Strickland. Al verlo, Biff se escabullo del comedor. Por lo visto ni el mismo Biff se atreve con Strickland. Menos mal.

; ESCENA 31, George se niega a invitarla (PIC41), y a NO3
l24000:	defw l24000_fin,24000		;b524   24000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,031h	;b528   'シーン31
	defb 000h
l24000_fin:
l24010:	defw l24010_fin,24010		;b531   24010
	defb 053h,043h,0efh,00fh,01fh,03ah	;b535   SC=31:
	defb 050h,04eh,0efh,00fh,029h,03ah	;b53b   PN=41:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b541   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0b3h,0b6h,0bah,0deh,0a4h,0b2h,0b4h,0c6h,0b6h,0b4h,0dbh,0b3h,0c4h,0bdh,0d9h,020h,0c1h,0c1h	;b547   MS$="ホウカコ゛、イエニカエロウトスル チチヲ ミツケタ。「_シ゛ョーシ゛、ロレイン_ハ ホントウニ キミニサソッテ ホシインタ゛ヨ。」":
	defb 0a6h,020h,0d0h,0c2h,0b9h,0c0h,0a1h,0a2h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,0a4h,0dbh,0dah,0b2h,0ddh,05fh,0cah,020h,0ceh	;b55f
	defb 0ddh,0c4h,0b3h,0c6h,020h,0b7h,0d0h,0c6h,0bbh,0bfh,0afh,0c3h,020h,0ceh,0bch,0b2h,0ddh,0c0h,0deh,0d6h,0a1h,0a3h,022h,03ah	;b577
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b58f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b595   GOSUB 4000
	defb 000h
l24010_fin:
;     A la salida vi a mi padre, que se iba a casa. "George, Lorraine quiere de verdad que la invites."
l24020:	defw l24020_fin,24020		;b59b   24020
	defb 04dh,053h,024h,0efh,022h,0a2h,0b2h,0d4h,0a4h,0d3h,0b3h,0bah,0deh,0d2h,0ddh,0c0h,0deh,0c8h,0a1h,0ceh,0deh,0b8h,0cah,020h	;b59f   MS$="「イヤ、モウコ゛メンタ゛ネ。ホ゛クハ _タ゛ンスハ゜ーティ_ナンカヨリ、_テレヒ゛_ノ `_サイエンス フィクション シアター_`ヲ ミルホウカ゛ イイヨ。」":
	defb 05fh,0c0h,0deh,0ddh,0bdh,0cah,0dfh,0b0h,0c3h,0a8h,05fh,0c5h,0ddh,0b6h,0d6h,0d8h,0a4h,05fh,0c3h,0dah,0cbh,0deh,05fh,0c9h	;b5b7
	defb 020h,060h,05fh,0bbh,0b2h,0b4h,0ddh,0bdh,020h,0cch,0a8h,0b8h,0bch,0aeh,0ddh,020h,0bch,0b1h,0c0h,0b0h,05fh,060h,0a6h,020h	;b5cf
	defb 0d0h,0d9h,0ceh,0b3h,0b6h,0deh,020h,0b2h,0b2h,0d6h,0a1h,0a3h,022h,03ah	;b5e7
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b5f5   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b5fb   GOSUB 4000
	defb 000h
l24020_fin:
;     "No, ya esta bien. Prefiero quedarme en casa viendo "Science Fiction Theatre" en la tele que ir al baile."
l24030:	defw l24030_fin,24030		;b601   24030
	defb 04dh,053h,024h,0efh,022h,0a2h,0c1h,0b7h,0adh,0b3h,0bch,0deh,0aeh,0b3h,0c9h,020h,0c0h,0deh,0dah,0c6h,0b2h,0dch,0dah,0c3h	;b605   MS$="「チキュウシ゛ョウノ タ゛レニイワレテモ、カノシ゛ョヲ サソウノハ コ゛メンタ゛!」 ソウイウト チチハ イッテシマッタ。":
	defb 0d3h,0a4h,0b6h,0c9h,0bch,0deh,0aeh,0a6h,020h,0bbh,0bfh,0b3h,0c9h,0cah,020h,0bah,0deh,0d2h,0ddh,0c0h,0deh,021h,0a3h,020h	;b61d
	defb 0bfh,0b3h,0b2h,0b3h,0c4h,020h,0c1h,0c1h,0cah,020h,0b2h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;b635
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b649   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b64f   GOSUB 4000:
	defb 053h,043h,0efh,00fh,020h	;b655   SC=32
	defb 000h
l24030_fin:
;     "¡Me da igual quien me lo pida en toda la Tierra: no pienso invitarla!" Y se fue.
l24050:	defw l24050_fin,24050		;b65b   24050
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b65f   GOSUB 3000:
	defb 04dh,053h,024h,0efh,022h,0bch,0cah,0deh,0d7h,0b8h,020h,0b5h,0cfh,0c1h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;b665   MS$="シハ゛ラク オマチクタ゛サイ。":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b67b   GOSUB 2000:
	defb 08dh,020h,00eh,020h,01ch,03ah	;b681   GOSUB 7200:
	defb 08ah,020h,022h,06eh,06fh,033h,022h	;b687   RUN "no3"
	defb 000h
l24050_fin:
;     Espera un momento, por favor.

; FINAL 3: despierta en su cama, era un suenio (PIC8)
l36200:	defw l36200_fin,36200		;b68f   36200
	defb 03ah,08fh,0e6h,045h,04eh,044h,033h	;b693   'END3
	defb 000h
l36200_fin:
l36210:	defw l36210_fin,36210		;b69b   36210
	defb 050h,04eh,0efh,019h,03ah	;b69f   PN=8:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b6a4   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0d2h,0a6h,020h,0bbh,0cfh,0bdh,0c4h,020h,0bch,0deh,0cch,0deh,0ddh,0c9h,0cdh,0d4h,0c0h,0deh,0afh	;b6aa   MS$="メヲ サマスト シ゛フ゛ンノヘヤタ゛ッタ。_カレンタ゛ー_ハ10も26やタ゛。アレハ ワルイユメタ゛ッタニチカ゛イナイ。":
	defb 0c0h,0a1h,05fh,0b6h,0dah,0ddh,0c0h,0deh,0b0h,05fh,0cah,031h,030h,0f3h,032h,036h,0f4h,0c0h,0deh,0a1h,0b1h,0dah,0cah,020h	;b6c2
	defb 0dch,0d9h,0b2h,0d5h,0d2h,0c0h,0deh,0afh,0c0h,0c6h,0c1h,0b6h,0deh,0b2h,0c5h,0b2h,0a1h,022h,03ah	;b6da
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b6ed   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b6f3   GOSUB 4000:
	defb 089h,020h,00eh,098h,0b7h	;b6f9   GOTO 47000
	defb 000h
l36210_fin:
;     Cuando me desperte estaba en mi habitacion. En el calendario pone 26 de octubre. Todo ha sido una pesadilla, seguro.

; FINAL 4: se vuelve transparente y muere
l36600:	defw l36600_fin,36600		;b6ff   36600
	defb 03ah,08fh,0e6h,045h,04eh,044h,034h	;b703   'END4
	defb 000h
l36600_fin:
l36610:	defw l36610_fin,36610		;b70b   36610
	defb 0afh,028h,019h,02ch,00fh,024h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,096h,029h,02ch,011h,02ch,042h,046h,03ah	;b70f   LINE(8,36)-(386,150),0,BF:
	defb 08dh,020h,00eh,02ch,001h,03ah	;b725   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0c9h,0b6h,0d7h,0c0h,0deh,0cah,020h,0c4h,0b3h,0d2h,0b2h,0c6h,0c5h,0d8h,020h,0b2h	;b72b   MS$="ホ゛クノカラタ゛ハ トウメイニナリ イシキカ゛トオノイテイク・・・。ソウ ホ゛クハシンタ゛。シ゛ンルイサイショノ _タイムトラヘ゛ラー_ノ ヒサンナ マツロテ゛アッタ。":
	defb 0bch,0b7h,0b6h,0deh,0c4h,0b5h,0c9h,0b2h,0c3h,0b2h,0b8h,0a5h,0a5h,0a5h,0a1h,0bfh,0b3h,020h,0ceh,0deh,0b8h,0cah,0bch,0ddh	;b743
	defb 0c0h,0deh,0a1h,0bch,0deh,0ddh,0d9h,0b2h,0bbh,0b2h,0bch,0aeh,0c9h,020h,05fh,0c0h,0b2h,0d1h,0c4h,0d7h,0cdh,0deh,0d7h,0b0h	;b75b
	defb 05fh,0c9h,020h,0cbh,0bbh,0ddh,0c5h,020h,0cfh,0c2h,0dbh,0c3h,0deh,0b1h,0afh,0c0h,0a1h,022h,03ah	;b773
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b786   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b78c   GOSUB 4000:
	defb 089h,020h,00eh,098h,0b7h	;b792   GOTO 47000
	defb 000h
l36610_fin:
;     Mi cuerpo se vuelve transparente y voy perdiendo el sentido... Si, he muerto. Ese fue el triste final del primer viajero del tiempo de la humanidad.

; FINAL 5: la pantalla en negativo; despierta en un sitio raro, ante el Numero 2: el es el Numero 6
l36700:	defw l36700_fin,36700		;b798   36700
	defb 03ah,08fh,0e6h,045h,04eh,044h,035h	;b79c   'END5
	defb 000h
l36700_fin:
l36710:	defw l36710_fin,36710		;b7a4   36710
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,01ch,080h,001h,02ch,00fh,096h,029h,02ch,018h,02ch,042h,046h,02ch,0f8h,03ah	;b7a8   LINE(0,0)-(384,150),7,BF,XOR:
	defb 08dh,020h,00eh,02ch,001h,03ah	;b7bf   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,0bah,0bah,0cah,020h,0c4h,0deh,0bah,0c0h,0deh,0dbh,0b3h,03fh,020h,0ceh,0deh,0b8h,0cah,020h,0bch	;b7c5   MS$="ココハ ト゛コタ゛ロウ? ホ゛クハ シラナイヘヤノ _ヘ゛ット゛_テ゛ ネテイルヨウタ゛。マト゛カラ ミエルソトノケシキハ アキラカニ 1985め テ゛モ マシテ1955め テ゛モナイ フシキ゛ナフウケイタ゛。":
	defb 0d7h,0c5h,0b2h,0cdh,0d4h,0c9h,020h,05fh,0cdh,0deh,0afh,0c4h,0deh,05fh,0c3h,0deh,020h,0c8h,0c3h,0b2h,0d9h,0d6h,0b3h,0c0h	;b7dd
	defb 0deh,0a1h,0cfh,0c4h,0deh,0b6h,0d7h,020h,0d0h,0b4h,0d9h,0bfh,0c4h,0c9h,0b9h,0bch,0b7h,0cah,020h,0b1h,0b7h,0d7h,0b6h,0c6h	;b7f5
	defb 020h,031h,039h,038h,035h,0f2h,020h,0c3h,0deh,0d3h,020h,0cfh,0bch,0c3h,031h,039h,035h,035h,0f2h,020h,0c3h,0deh,0d3h,0c5h	;b80d
	defb 0b2h,020h,0cch,0bch,0b7h,0deh,0c5h,0cch,0b3h,0b9h,0b2h,0c0h,0deh,0a1h,022h,03ah	;b825
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b835   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b83b   GOSUB 4000
	defb 000h
l36710_fin:
;     ¿Donde estoy? Estoy tumbado en la cama de una habitacion que no conozco. Lo que se ve por la ventana es un lugar extranio, que desde luego no es 1985 y mucho menos 1955.
l36720:	defw l36720_fin,36720		;b841   36720
	defb 04dh,053h,024h,0efh,022h,0a2h,0b5h,0d2h,0bbh,0deh,0d2h,0b6h,0c5h,03fh,0a3h,020h,0c4h,0deh,0bah,0c6h,0b2h,0c0h,0c9h,0c0h	;b845   MS$="「オメサ゛メカナ?」 ト゛コニイタノタ゛ロウ? トツセ゛ン ヒトリノ クロフクノオトコカ゛ コエヲ カケテキタ。":
	defb 0deh,0dbh,0b3h,03fh,020h,0c4h,0c2h,0beh,0deh,0ddh,020h,0cbh,0c4h,0d8h,0c9h,020h,0b8h,0dbh,0cch,0b8h,0c9h,0b5h,0c4h,0bah	;b85d
	defb 0b6h,0deh,020h,0bah,0b4h,0a6h,020h,0b6h,0b9h,0c3h,0b7h,0c0h,0a1h,022h,03ah	;b875
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b884   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b88a   GOSUB 4000
	defb 000h
l36720_fin:
;     "¿Ya te has despertado?" ¿Donde se habia metido? De repente me habla un hombre vestido de negro.
l36730:	defw l36730_fin,36730		;b890   36730
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bch,0c2h,0d3h,0ddh,0bch,0c0h,0a1h,0a2h,0bah,0bah,0cah,0c4h,0deh,0bah	;b894   MS$="ホ゛クハ シツモンシタ。「ココハト゛コテ゛スカ?」オトコハコタエタ「ムラタ゛。」サイト゛シツモンシタ。「アナタハ タ゛レテ゛スカ?」 オトコハ ホ゛クノメヲミテコウイッタ。":
	defb 0c3h,0deh,0bdh,0b6h,03fh,0a3h,0b5h,0c4h,0bah,0cah,0bah,0c0h,0b4h,0c0h,0a2h,0d1h,0d7h,0c0h,0deh,0a1h,0a3h,0bbh,0b2h,0c4h	;b8ac
	defb 0deh,0bch,0c2h,0d3h,0ddh,0bch,0c0h,0a1h,0a2h,0b1h,0c5h,0c0h,0cah,020h,0c0h,0deh,0dah,0c3h,0deh,0bdh,0b6h,03fh,0a3h,020h	;b8c4
	defb 0b5h,0c4h,0bah,0cah,020h,0ceh,0deh,0b8h,0c9h,0d2h,0a6h,0d0h,0c3h,0bah,0b3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;b8dc
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b8f1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b8f7   GOSUB 4000
	defb 000h
l36730_fin:
;     Le pregunte: "¿Donde estoy?". "En la Villa", contesto. Le pregunte otra vez: "¿Quien es usted?". Me miro a los ojos y dijo:
l36740:	defw l36740_fin,36740		;b8fd   36740
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c5h,0ddh,0cah,0deh,0b0h,05fh,032h,0c0h,0deh,0a1h,0bfh,0bch,0c3h,0b7h,0d0h,0cah,020h	;b901   MS$="「_ナンハ゛ー_2タ゛。ソシテキミハ キョウカラ _ナンハ゛ー_6タ゛。」":
	defb 0b7h,0aeh,0b3h,0b6h,0d7h,020h,05fh,0c5h,0ddh,0cah,0deh,0b0h,05fh,036h,0c0h,0deh,0a1h,0a3h,022h,03ah	;b919
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b92d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b933   GOSUB 4000:
	defb 089h,020h,00eh,098h,0b7h	;b939   GOTO 47000
	defb 000h
l36740_fin:
;     "Soy el numero 2. Y tu, desde hoy, eres el numero 6."

; Los errores: 53 (fichero que no esta), 69 (error de lectura) y 68 (protegido), avisa y reintenta; 54 (ya abierto), solo pide la barra; cualquier otro, un pitido y otra vez lo mismo. Sin disco el error es el 70, asi que pita y no dice que pasa
l45000:	defw l45000_fin,45000		;b93f   45000
	defb 03ah,08fh,0e6h,045h,052h,052h,04fh,052h	;b943   'ERROR
	defb 000h
l45000_fin:
l45005:	defw l45005_fin,45005		;b94c   45005
	defb 08dh,020h,00eh,02ch,001h	;b950   GOSUB 300
	defb 000h
l45005_fin:
l45010:	defw l45010_fin,45010		;b956   45010
	defb 08bh,020h,0e2h,0efh,00fh,036h,020h,0dah	;b95a   IF ERR=54 THEN
	defb 020h,0b4h,03ah	;b962    CLOSE:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b965   GOSUB 4000:
	defb 0a7h	;b96b   RESUME
	defb 000h
l45010_fin:
l45020:	defw l45020_fin,45020		;b96d   45020
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;b971   IF ERR=53 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,05fh,0b6h,0deh,020h,0c1h,0b6h,0deh,0b2h,0cfh,0bdh	;b979    MS$="_テ゛ィスケット_カ゛ チカ゛イマス _テ゛ィスク_ヲ カクニン シテクタ゛サイ。":
	defb 020h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0a6h,020h,0b6h,0b8h,0c6h,0ddh,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h	;b991
	defb 03ah	;b9a9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b9aa   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b9b0   GOSUB 4000:
	defb 0a7h	;b9b6   RESUME
	defb 000h
l45020_fin:
;     El disquete no es el que toca. Compruebalo, por favor.
l45030:	defw l45030_fin,45030		;b9b8   45030
	defb 08bh,020h,0e2h,0efh,00fh,045h,020h,0dah	;b9bc   IF ERR=69 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0b8h,0bdh,0b9h,0afh,0c4h,05fh,0b6h,0deh,020h,0cah,0b2h,0afh,0c3h,0b2h	;b9c4    MS$="_テ゛ィクスケット_カ゛ ハイッテイマセン _テ゛ィスク_ヲ イレテクタ゛サイ。":
	defb 0cfh,0beh,0ddh,020h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0a6h,020h,0b2h,0dah,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;b9dc
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b9f4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b9fa   GOSUB 4000:
	defb 0a7h	;ba00   RESUME
	defb 000h
l45030_fin:
;     No hay ningun disquete puesto (escrito "dikusuketto"). Mete el disco, por favor.
l45040:	defw l45040_fin,45040		;ba02   45040
	defb 08bh,020h,0e2h,0efh,00fh,044h,020h,0dah	;ba06   IF ERR=68 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0c6h,020h,05fh,0d7h,0b2h,0c4h,0cch,0dfh,0dbh,0c3h,0b8h	;ba0e    MS$="_テ゛ィスク_ニ _ライトフ゜ロテクト_カ゛ カカッテイマス ハス゛シテクタ゛サイ。":
	defb 0c4h,05fh,0b6h,0deh,020h,0b6h,0b6h,0afh,0c3h,0b2h,0cfh,0bdh,020h,0cah,0bdh,0deh,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h	;ba26
	defb 022h,03ah	;ba3e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ba40   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ba46   GOSUB 4000:
	defb 0b4h,03ah	;ba4c   CLOSE:
	defb 0a7h,020h,00eh,070h,017h	;ba4e   RESUME 6000
	defb 000h
l45040_fin:
;     El disco esta protegido contra escritura. Quitale la proteccion, por favor.
l45050:	defw l45050_fin,45050		;ba54   45050
	defb 0c0h,03ah	;ba58   BEEP:
	defb 0a7h	;ba5a   RESUME
	defb 000h
l45050_fin:

; De la escena 20 en adelante hace falta el disco 2: lo pide una vez (SS)
l46000:	defw l46000_fin,46000		;ba5c   46000
	defb 08bh,020h,053h,043h,0eeh,00fh,013h,020h,0f6h,020h,053h,053h,0efh,011h,020h,0dah	;ba60   IF SC>19 AND SS=0 THEN
	defb 020h,08dh,020h,00eh,02ch,001h,03ah	;ba70    GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,05fh,0a6h,020h,04eh,06fh,032h,0c6h,020h,0b2h,0dah,0b6h	;ba77   MS$="_テ゛ィスケット_ヲ No2ニ イレカエテクタ゛サイ。":
	defb 0b4h,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;ba8f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ba99   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ba9f   GOSUB 4000:
	defb 053h,053h,0efh,012h,03ah	;baa5   SS=1:
	defb 08eh,020h,020h	;baaa   RETURN  
	defb 03ah,0a1h,020h,08eh	;baad   ELSE RETURN
	defb 000h
l46000_fin:
;     Cambia al disquete numero 2, por favor.

; Volver a empezar: pide el disco 1 si hace falta
l47000:	defw l47000_fin,47000		;bab2   47000
	defb 04dh,053h,024h,0efh,022h,0b1h,0c5h,0c0h,0c9h,020h,0ceh,0deh,0b3h,0b9h,0ddh,0cah,020h,0bah,0bah,0c3h,0deh,020h,0b5h,0dch	;bab6   MS$="アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス。 モウイチト゛ チョウセン シマスカ?":
	defb 0d8h,0c3h,0deh,0bdh,0a1h,020h,0d3h,0b3h,0b2h,0c1h,0c4h,0deh,020h,0c1h,0aeh,0b3h,0beh,0ddh,020h,0bch,0cfh,0bdh,0b6h,03fh	;bace
	defb 022h,03ah	;bae6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bae8   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;baee   GOSUB 500:
	defb 08bh,020h,053h,031h,020h,0dah	;baf4   IF S1 THEN
	defb 020h,094h	;bafa    NEW
	defb 000h
l47000_fin:
;     Tu aventura termina aqui. ¿Quieres volver a intentarlo?
l47010:	defw l47010_fin,47010		;bafd   47010
	defb 08bh,020h,053h,043h,0eeh,00fh,013h,020h,0dah	;bb01   IF SC>19 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,05fh,0a6h,020h,04eh,06fh,031h,0c6h,020h,0b6h,0b4h	;bb0a    MS$="_テ゛ィスケット_ヲ No1ニ カエテクタ゛サイ。":
	defb 0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;bb22
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bb2b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;bb31   GOSUB 4000:
	defb 08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h,022h,020h	;bb37   RUN "autoexec.bas" 
	defb 03ah,0a1h,020h,08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h,022h	;bb48   ELSE RUN "autoexec.bas"
	defb 000h
l47010_fin:
;     Cambia al disquete numero 1, por favor.

; No hay mas lineas
	defw 00000h		;bb5c
