; Back to the Future (Pony, 1986; programa de Data West) para MSX2, en dos discos: las escenas 32 a 56, 300 lineas
; Es el fichero NO3. El mismo programa, solo en texto: src/no3.bas. Generado por tools/programa.py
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
;   IU   1 si ya le ha dado la orden a su padre dormido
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
	defb 03ah,08fh,0e6h,053h,041h,056h,045h,022h,04eh,06fh,033h,022h	;8005   'SAVE"No3"
	defb 000h
l1_fin:

; Preparativos, como en NO1
l10:	defw l10_fin,10		;8012   10
	defb 092h,020h,00fh,0c8h,02ch,00ch,0ffh,0d8h,03ah	;8016   CLEAR 200,&HD8FF:
	defb 0cdh,0b7h,0efh,013h	;801f   MAXFILES=2
	defb 000h
l10_fin:
l15:	defw l15_fin,15		;8024   15
	defb 095h,020h,090h,020h,08dh,020h,00eh,070h,017h,03ah	;8028   ON STOP GOSUB 6000:
	defb 090h,020h,095h	;8032   STOP ON
	defb 000h
l15_fin:
l20:	defw l20_fin,20		;8036   20
	defb 0ach,020h,041h,0f2h,05ah,03ah	;803a   DEFINT A-Z:
	defb 097h,0ddh,011h,0efh,00ch,000h,0dbh,03ah	;8040   DEFUSR0=&HDB00:
	defb 095h,020h,0a6h,020h,089h,020h,020h,00eh,0c8h,0afh	;8048   ON ERROR GOTO  45000
	defb 000h
l20_fin:
l25:	defw l25_fin,25		;8053   25
	defb 086h,020h,041h,024h,028h,00fh,00bh,029h,02ch,04dh,04fh,054h,028h,00fh,00bh,029h,02ch,056h,052h,028h,00fh,00eh,029h,03ah	;8057   DIM A$(11),MOT(11),VR(14):
	defb 08dh,020h,00eh,058h,01bh	;806f   GOSUB 7000
	defb 000h
l25_fin:
l30:	defw l30_fin,30		;8075   30
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h,03ah	;8079   OPEN "GRP:" FOR OUTPUT AS #1:
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h	;808d   COLOR 15,0,0
	defb 000h
l30_fin:

; La paleta, otra vez
l40:	defw l40_fin,40		;8096   40
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;809a   COLOR=(0,0,0,0):
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,018h,029h,03ah	;80a6   COLOR=(1,0,0,7):
	defb 0bdh,0efh,028h,013h,02ch,018h,02ch,011h,02ch,011h,029h	;80b2   COLOR=(2,7,0,0)
	defb 000h
l40_fin:
l43:	defw l43_fin,43		;80be   43
	defb 0bdh,0efh,028h,014h,02ch,018h,02ch,011h,02ch,018h,029h,03ah	;80c2   COLOR=(3,7,0,7):
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,018h,02ch,011h,029h,03ah	;80ce   COLOR=(4,0,7,0):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,018h,02ch,018h,029h	;80da   COLOR=(5,0,7,7)
	defb 000h
l43_fin:
l47:	defw l47_fin,47		;80e6   47
	defb 0bdh,0efh,028h,017h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;80ea   COLOR=(6,7,7,0):
	defb 0bdh,0efh,028h,018h,02ch,018h,02ch,018h,02ch,018h,029h	;80f6   COLOR=(7,7,7,7)
	defb 000h
l47_fin:

; Las doce ordenes del menu: mirar, enseniar, hablar, decir, escuchar, preguntar, buscar, coger, ir, usar, no hacer nada y SAVE
l60:	defw l60_fin,60		;8102   60
	defb 084h,020h,031h,031h,02ch,0d0h,0d9h,02ch,0d0h,0beh,0d9h,02ch,0cah,0c5h,0bdh,02ch,0b2h,0b3h,02ch,0b7h,0b8h,02ch,0c0h,0bdh	;8106   DATA 11,ミル,ミセル,ハナス,イウ,キク,タス゛ネル,サカ゛ス,トル,イク,ツカウ,ナニモシナイ,SAVE
	defb 0deh,0c8h,0d9h,02ch,0bbh,0b6h,0deh,0bdh,02ch,0c4h,0d9h,02ch,0b2h,0b8h,02ch,0c2h,0b6h,0b3h,02ch,0c5h,0c6h,0d3h,0bch,0c5h	;811e
	defb 0b2h,02ch,053h,041h,056h,045h	;8136
	defb 000h
l60_fin:

; A la escena SC, de la 32 a la 56
l70:	defw l70_fin,70		;813d   70
	defb 095h,020h,053h,043h,0f2h,00fh,01fh,020h,089h,020h,020h,00eh,0b4h,05fh,02ch,00eh,090h,065h,02ch,00eh,06ch,06bh,02ch,00eh	;8141   ON SC-31 GOTO  24500,26000,27500,28000,28100,28300,28500,28700,29000,29100,29200,29300,29500,31000,31100,31200,32500,34000,34100,34200,35500,35600,36000,36100,36200
	defb 060h,06dh,02ch,00eh,0c4h,06dh,02ch,00eh,08ch,06eh,02ch,00eh,054h,06fh,02ch,00eh,01ch,070h,02ch,00eh,048h,071h,02ch,00eh	;8159
	defb 0ach,071h,02ch,00eh,010h,072h,02ch,00eh,074h,072h,02ch,00eh,03ch,073h,02ch,00eh,018h,079h,02ch,00eh,07ch,079h,02ch,00eh	;8171
	defb 0e0h,079h,02ch,00eh,0f4h,07eh,02ch,00eh,0d0h,084h,02ch,00eh,034h,085h,02ch,00eh,098h,085h,02ch,00eh,0ach,08ah,02ch,00eh	;8189
	defb 010h,08bh,02ch,00eh,0a0h,08ch,02ch,00eh,004h,08dh,02ch,00eh,068h,08dh	;81a1
	defb 000h
l70_fin:

; Un menu: lee cuantas opciones hay y las escribe a la derecha
l90:	defw l90_fin,90		;81b0   90
	defb 03ah,08fh,0e6h,043h,04fh,04dh,04dh,041h,04eh,044h	;81b4   'COMMAND
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;81bf   100
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;81c3   GOSUB 3000:
	defb 087h,020h,04dh	;81c9   READ M
	defb 000h
l100_fin:
l105:	defw l105_fin,105		;81cd   105
	defb 043h,0efh,012h,03ah	;81d1   C=1:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04dh,03ah	;81d5   FOR I=0 TO M:
	defb 087h,020h,041h,024h,028h,049h,029h,03ah	;81df   READ A$(I):
	defb 0c3h,028h,01ch,090h,001h,02ch,028h,013h,0f1h,049h,029h,0f3h,019h,029h,03ah	;81e7   PRESET(400,(2+I)*8):
	defb 04dh,053h,024h,0efh,041h,024h,028h,049h,029h,03ah	;81f6   MS$=A$(I):
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8200   GOSUB 2000:
	defb 083h	;8206   NEXT
	defb 000h
l105_fin:

; Elegir, como en NO1
l110:	defw l110_fin,110		;8208   110
	defb 059h,04fh,04dh,024h,0efh,022h,022h,03ah	;820c   YOM$="":
	defb 04ch,0efh,011h,03ah	;8214   L=0:
	defb 04ch,031h,0efh,011h,03ah	;8218   L1=0:
	defb 043h,0efh,011h	;821d   C=0
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;8221   120
	defb 08bh,020h,059h,04fh,04dh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,0d2h,000h	;8225   IF YOM$=CHR$(13) GOTO 210
	defb 000h
l120_fin:
l125:	defw l125_fin,125		;8239   125
	defb 0afh,028h,01ch,089h,001h,02ch,00fh,00fh,0f1h,04ch,0f3h,019h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,016h,0f1h,04ch,0f3h	;823d   LINE(393,15+L*8)-(511,22+L*8),1,BF,XOR:
	defb 019h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;8255
	defb 04ch,0efh,04ch,031h	;825f   L=L1
	defb 000h
l125_fin:
l130:	defw l130_fin,130		;8264   130
	defb 059h,04fh,04dh,024h,0efh,085h,024h,028h,012h,029h,03ah	;8268   YOM$=INPUT$(1):
	defb 059h,04fh,0efh,0ffh,095h,028h,059h,04fh,04dh,024h,029h,03ah	;8273   YO=ASC(YOM$):
	defb 04ch,031h,0efh,04ch,0f1h,028h,059h,04fh,0efh,00fh,01eh,029h,0f2h,028h,059h,04fh,0efh,00fh,01fh,029h	;827f   L1=L+(YO=30)-(YO=31)
	defb 000h
l130_fin:
l135:	defw l135_fin,135		;8294   135
	defb 08bh,020h,04ch,031h,0efh,0eeh,04dh,0f1h,012h,020h,0dah	;8298   IF L1=>M+1 THEN
	defb 020h,04ch,031h,0efh,011h	;82a3    L1=0
	defb 000h
l135_fin:
l136:	defw l136_fin,136		;82a9   136
	defb 08bh,020h,04ch,031h,0f0h,011h,020h,0dah	;82ad   IF L1<0 THEN
	defb 020h,04ch,031h,0efh,04dh	;82b5    L1=M
	defb 000h
l136_fin:
l140:	defw l140_fin,140		;82bb   140
	defb 0afh,028h,01ch,089h,001h,02ch,00fh,00fh,0f1h,04ch,031h,0f3h,019h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,016h,0f1h,04ch	;82bf   LINE(393,15+L1*8)-(511,22+L1*8),1,BF,XOR
	defb 031h,0f3h,019h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h	;82d7
	defb 000h
l140_fin:
l200:	defw l200_fin,200		;82e3   200
	defb 089h,020h,00eh,078h,000h	;82e7   GOTO 120
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;82ed   210
	defb 04ch,0efh,04ch,0f1h,012h,03ah	;82f1   L=L+1:
	defb 08dh,020h,00eh,0b8h,00bh	;82f7   GOSUB 3000
	defb 000h
l210_fin:

; Borra la zona de los textos, de la fila 160 abajo
l300:	defw l300_fin,300		;82fd   300
	defb 0afh,020h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h,03ah	;8301   LINE (0,160)-(511,211),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;8318   PRESET(0,160):
	defb 08eh	;8320   RETURN
	defb 000h
l300_fin:

; La pregunta Yes / No. S1 = 0 es que si. La barra empieza donde se quedo en la pregunta anterior
l500:	defw l500_fin,500		;8322   500
	defb 03ah,08fh,0e6h,059h,045h,053h,020h,04eh,04fh	;8326   'YES NO
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8330   510
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8334   GOSUB 3000:
	defb 059h,04eh,024h,0efh,022h,022h	;833a   YN$=""
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;8341   520
	defb 0c3h,028h,01ch,090h,001h,02ch,00fh,010h,029h,03ah	;8345   PRESET(400,16):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,020h,06fh,072h,020h,04eh,06fh,03fh,022h	;834f   PRINT #1,"Yes or No?"
	defb 000h
l520_fin:
;     ¿Si o no?
l530:	defw l530_fin,530		;8361   530
	defb 0c3h,028h,01ch,0a6h,001h,02ch,00fh,020h,029h,03ah	;8365   PRESET(422,32):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,022h,03ah	;836f   PRINT #1,"Yes":
	defb 0c3h,028h,01ch,0a6h,001h,02ch,00fh,030h,029h,03ah	;837a   PRESET(422,48):
	defb 091h,020h,023h,012h,02ch,022h,04eh,06fh,022h	;8384   PRINT #1,"No"
	defb 000h
l530_fin:
;     Si
l550:	defw l550_fin,550		;838e   550
	defb 08bh,020h,059h,04eh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,06ch,002h	;8392   IF YN$=CHR$(13) GOTO 620
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;83a5   560
	defb 0afh,028h,01ch,0a5h,001h,02ch,00fh,020h,0f1h,053h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h,053h	;83a9   LINE(421,32+S*16)-(464,38+S*16),1,BF,XOR:
	defb 0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;83c1
	defb 053h,0efh,053h,031h	;83cd   S=S1
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;83d2   570
	defb 059h,04eh,024h,0efh,085h,024h,028h,012h,029h,03ah	;83d6   YN$=INPUT$(1):
	defb 059h,04eh,0efh,0ffh,095h,028h,059h,04eh,024h,029h,03ah	;83e0   YN=ASC(YN$):
	defb 053h,031h,0efh,053h,031h,0f1h,028h,059h,04eh,0efh,00fh,01eh,029h,0f2h,028h,059h,04eh,0efh,00fh,01fh,029h	;83eb   S1=S1+(YN=30)-(YN=31)
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8401   580
	defb 08bh,020h,053h,031h,0f0h,011h,020h,0dah	;8405   IF S1<0 THEN
	defb 020h,053h,031h,0efh,011h	;840d    S1=0
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8413   590
	defb 08bh,020h,053h,031h,0eeh,012h,020h,0dah	;8417   IF S1>1 THEN
	defb 020h,053h,031h,0efh,012h	;841f    S1=1
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8425   600
	defb 0afh,028h,01ch,0a5h,001h,02ch,00fh,020h,0f1h,053h,031h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h	;8429   LINE(421,32+S1*16)-(464,38+S1*16),1,BF,XOR
	defb 053h,031h,0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h	;8441
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;844f   610
	defb 089h,020h,00eh,026h,002h	;8453   GOTO 550
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;8459   620
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;845d   GOSUB 3000:
	defb 089h,020h,00eh,02ch,001h	;8463   GOTO 300
	defb 000h
l620_fin:

; Pintar el dibujo PN: borra el hueco, abre el fichero solo para saber su primer cluster (bytes 26 y 27 de su ficha), lo pasa a sector y llama a 0xDB00
l1000:	defw l1000_fin,1000		;8469   1000
	defb 03ah,08fh,0e6h	;846d   '
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;8471   1010
	defb 0afh,028h,018h,02ch,00fh,024h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,092h,029h,02ch,011h,02ch,042h,046h,03ah	;8475   LINE(7,36)-(386,146),0,BF:
	defb 046h,049h,024h,0efh,022h,050h,049h,043h,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,050h,04eh,029h,02ch,013h,029h	;848b   FI$="PIC"+MID$(STR$(PN),2)
	defb 000h
l1010_fin:
l1040:	defw l1040_fin,1040		;84a2   1040
	defb 0b0h,020h,046h,049h,024h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;84a6   OPEN FI$ FOR INPUT AS #2:
	defb 041h,0efh,0e7h,028h,023h,013h,029h,03ah	;84b6   A=VARPTR(#2):
	defb 042h,0efh,0ffh,097h,028h,041h,0f1h,012h,029h,0f1h,0ffh,097h,028h,041h,0f1h,013h,029h,0f3h,01ch,000h,001h,0f2h,01dh,045h	;84be   B=PEEK(A+1)+PEEK(A+2)*256-65536:
	defb 065h,053h,060h,03ah	;84d6
	defb 041h,0efh,0ffh,097h,028h,042h,0f1h,00fh,01ah,029h,0f1h,0ffh,097h,028h,042h,0f1h,00fh,01bh,029h,0f3h,01ch,000h,001h,03ah	;84da   A=PEEK(B+26)+PEEK(B+27)*256:
	defb 0b4h,020h,023h,013h,03ah	;84f2   CLOSE #2:
	defb 041h,0efh,041h,0f3h,013h,0f1h,019h	;84f7   A=A*2+8
	defb 000h
l1040_fin:
l1045:	defw l1045_fin,1045		;84ff   1045
	defb 098h,020h,00ch,000h,0dch,02ch,041h,020h,0fbh,020h,01ch,000h,001h,03ah	;8503   POKE &HDC00,A MOD 256:
	defb 098h,020h,00ch,001h,0dch,02ch,0ffh,085h,028h,041h,0f4h,01ch,000h,001h,029h	;8511   POKE &HDC01,INT(A/256)
	defb 000h
l1045_fin:
l1060:	defw l1060_fin,1060		;8521   1060
	defb 041h,025h,0efh,0ddh,011h,028h,041h,025h,029h,03ah	;8525   A%=USR0(A%):
	defb 089h,020h,00eh,02ch,001h	;852f   GOTO 300
	defb 000h
l1060_fin:

; Escribir MS$: empieza en hiragana; con C = 1 (las opciones de un menu) no deja margen
l2000:	defw l2000_fin,2000		;8535   2000
	defb 04bh,04eh,0efh,012h,03ah	;8539   KN=1:
	defb 042h,0efh,012h,03ah	;853e   B=1:
	defb 08bh,020h,043h,0efh,011h,020h,0dah	;8542   IF C=0 THEN
	defb 020h,091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,022h,03bh	;8549    PRINT #1,"    ";
	defb 000h
l2000_fin:

; Letra a letra: una raya baja cambia entre hiragana y katakana; en hiragana, a cada letra le resta o suma 32
l2010:	defw l2010_fin,2010		;8557   2010
	defb 082h,020h,04bh,04bh,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,04dh,053h,024h,029h	;855b   FOR KK=1 TO LEN(MS$)
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;856c   2020
	defb 041h,024h,0efh,0ffh,083h,028h,04dh,053h,024h,02ch,04bh,04bh,02ch,012h,029h	;8570   A$=MID$(MS$,KK,1)
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;8580   2030
	defb 08bh,020h,041h,024h,0efh,022h,05fh,022h,020h,0dah	;8584   IF A$="_" THEN
	defb 020h,04bh,04eh,0efh,012h,0f2h,04bh,04eh,03ah	;858e    KN=1-KN:
	defb 041h,024h,0efh,022h,022h,03ah	;8597   A$="":
	defb 089h,020h,00eh,03eh,008h	;859d   GOTO 2110
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;85a3   2040
	defb 08bh,020h,028h,041h,024h,0eeh,0efh,022h,0a6h,022h,020h,0f6h,020h,041h,024h,0f0h,0efh,022h,0bfh,022h,029h,020h,0f6h,020h	;85a7   IF (A$>="ヲ" AND A$<="ソ") AND KN THEN
	defb 04bh,04eh,020h,0dah	;85bf
	defb 020h,041h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,041h,024h,029h,0f2h,00ch,020h,000h,029h	;85c3    A$=CHR$(ASC(A$)-&H20)
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;85d6   2050
	defb 08bh,020h,028h,041h,024h,0eeh,0efh,022h,0c0h,022h,020h,0f6h,020h,041h,024h,0f0h,0efh,022h,0ddh,022h,029h,020h,0f6h,020h	;85da   IF (A$>="タ" AND A$<="ン") AND KN THEN
	defb 04bh,04eh,020h,0dah	;85f2
	defb 020h,041h,024h,0efh,0ffh,096h,028h,0ffh,095h,028h,041h,024h,029h,0f1h,00ch,020h,000h,029h,03ah	;85f6    A$=CHR$(ASC(A$)+&H20):
	defb 089h,020h,00eh,034h,008h	;8609   GOTO 2100
	defb 000h
l2050_fin:

; Seis abreviaturas: め anio, も mes, や dia, ゆ hora, よ minuto, ら segundo
l2060:	defw l2060_fin,2060		;860f   2060
	defb 08bh,020h,041h,024h,0efh,022h,0f2h,022h,020h,0dah	;8613   IF A$="め" THEN
	defb 020h,041h,024h,0efh,022h,0e8h,0fdh,022h	;861d    A$="ねん"
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8626   2070
	defb 08bh,020h,041h,024h,0efh,022h,0f3h,022h,020h,0dah	;862a   IF A$="も" THEN
	defb 020h,041h,024h,0efh,022h,096h,0deh,0e2h,022h	;8634    A$="か゛つ"
	defb 000h
l2070_fin:
l2075:	defw l2075_fin,2075		;863e   2075
	defb 08bh,020h,041h,024h,0efh,022h,0f4h,022h,020h,0dah	;8642   IF A$="や" THEN
	defb 020h,041h,024h,0efh,022h,0e6h,0e1h,022h	;864c    A$="にち"
	defb 000h
l2075_fin:
l2080:	defw l2080_fin,2080		;8655   2080
	defb 08bh,020h,041h,024h,0efh,022h,0f5h,022h,020h,0dah	;8659   IF A$="ゆ" THEN
	defb 020h,041h,024h,0efh,022h,09ch,0deh,022h	;8663    A$="し゛"
	defb 000h
l2080_fin:
l2085:	defw l2085_fin,2085		;866c   2085
	defb 08bh,020h,041h,024h,0efh,022h,0f6h,022h,020h,0dah	;8670   IF A$="よ" THEN
	defb 020h,041h,024h,0efh,022h,0ech,0dfh,0fdh,022h	;867a    A$="ふ゜ん"
	defb 000h
l2085_fin:
l2090:	defw l2090_fin,2090		;8684   2090
	defb 08bh,020h,041h,024h,0efh,022h,0f7h,022h,020h,0dah	;8688   IF A$="ら" THEN
	defb 020h,041h,024h,0efh,022h,0ebh,0deh,08eh,093h,022h	;8692    A$="ひ゛ょう"
	defb 000h
l2090_fin:

; La escribe; a las 40 letras salta de renglon, aunque parta una palabra
l2100:	defw l2100_fin,2100		;869d   2100
	defb 082h,020h,04bh,04ah,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,041h,024h,029h	;86a1   FOR KJ=1 TO LEN(A$)
	defb 000h
l2100_fin:
l2103:	defw l2103_fin,2103		;86b1   2103
	defb 08bh,020h,042h,0efh,00fh,029h,020h,0dah	;86b5   IF B=41 THEN
	defb 020h,091h,020h,023h,012h,02ch,022h,020h,022h,03ah	;86bd    PRINT #1," ":
	defb 091h,020h,023h,012h,02ch,022h,020h,020h,020h,020h,022h,03bh,03ah	;86c7   PRINT #1,"    ";:
	defb 042h,0efh,012h	;86d4   B=1
	defb 000h
l2103_fin:
l2105:	defw l2105_fin,2105		;86d8   2105
	defb 091h,020h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,04bh,04ah,02ch,012h,029h,03bh,03ah	;86dc   PRINT #1,MID$(A$,KJ,1);:
	defb 042h,0efh,042h,0f1h,012h	;86ee   B=B+1
	defb 000h
l2105_fin:
l2107:	defw l2107_fin,2107		;86f4   2107
	defb 083h	;86f8   NEXT
	defb 000h
l2107_fin:
l2110:	defw l2110_fin,2110		;86fa   2110
	defb 083h	;86fe   NEXT
	defb 000h
l2110_fin:
l2130:	defw l2130_fin,2130		;8700   2130
	defb 091h,020h,023h,012h,02ch,022h,022h	;8704   PRINT #1,""
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;870c   2140
	defb 08eh	;8710   RETURN
	defb 000h
l2140_fin:

; Borra el menu
l3000:	defw l3000_fin,3000		;8712   3000
	defb 0afh,028h,01ch,082h,001h,02ch,00fh,00fh,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,076h,029h,02ch,011h,02ch,042h,046h,03ah	;8716   LINE(386,15)-(511,118),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;872e   PRESET(0,160):
	defb 08eh	;8736   RETURN
	defb 000h
l3000_fin:

; Pide la barra espaciadora, la espera y borra los textos
l4000:	defw l4000_fin,4000		;8738   4000
	defb 091h,020h,023h,012h,02ch,0dfh,00fh,014h,029h,03bh,03ah	;873c   PRINT #1,SPC(20);:
	defb 04dh,053h,024h,0efh,022h,05fh,0bdh,0cdh,0dfh,0b0h,0bdh,0a5h,0b7h,0b0h,05fh,0a6h,020h,0b5h,0bch,0c3h,0b8h,0c0h,0deh,0bbh	;8747   MS$="_スヘ゜ース・キー_ヲ オシテクタ゛サイ":
	defb 0b2h,022h,03ah	;875f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8762   GOSUB 2000:
	defb 057h,024h,0efh,022h,022h	;8768   W$=""
	defb 000h
l4000_fin:
;     Pulsa la barra espaciadora
l4010:	defw l4010_fin,4010		;876e   4010
	defb 08bh,020h,057h,024h,0efh,0ffh,096h,028h,00fh,020h,029h,020h,0dah	;8772   IF W$=CHR$(32) THEN
	defb 020h,0afh,020h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,01ch,0ffh,001h,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h,03ah	;877f    LINE (0,160)-(511,211),0,BF:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h,03ah	;8797   PRESET(0,160):
	defb 08eh	;879f   RETURN
	defb 000h
l4010_fin:
l4020:	defw l4020_fin,4020		;87a1   4020
	defb 057h,024h,0efh,085h,024h,028h,012h,029h,03ah	;87a5   W$=INPUT$(1):
	defb 089h,020h,00eh,0aah,00fh	;87ae   GOTO 4010
	defb 000h
l4020_fin:

; SAVE, igual; pide el disco 1 antes y el 2 despues
l5000:	defw l5000_fin,5000		;87b4   5000
	defb 03ah,08fh,0e6h,053h,041h,056h,045h	;87b8   'SAVE
	defb 000h
l5000_fin:
l5005:	defw l5005_fin,5005		;87c0   5005
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,04eh,06fh,031h,0c6h,020h,0b2h,0dah,0b6h,0b4h,0c3h,020h,0b8h	;87c4   MS$="_テ゛ィスク_No1ニ イレカエテ クタ゛サイ。":
	defb 0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;87dc
	defb 08dh,020h,00eh,0d0h,007h,03ah	;87e3   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;87e9   GOSUB 4000
	defb 000h
l5005_fin:
;     Cambia al disco numero 1, por favor.
l5010:	defw l5010_fin,5010		;87ef   5010
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;87f3   OPEN "save" FOR INPUT AS #2:
	defb 049h,024h,0efh,085h,024h,028h,016h,02ch,013h,029h,03ah	;8806   I$=INPUT$(5,2):
	defb 08bh,020h,049h,024h,0efh,022h,042h,054h,054h,046h,062h,022h,020h,0dah	;8811   IF I$="BTTFb" THEN
	defb 020h,0b4h,020h,023h,013h,03ah	;881f    CLOSE #2:
	defb 0d4h,022h,053h,041h,056h,045h,022h,03ah	;8825   KILL"SAVE":
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,013h,020h	;882d   OPEN "save" FOR OUTPUT AS #2 
	defb 03ah,0a1h,020h,0b4h,03ah	;8841   ELSE CLOSE:
	defb 0a6h,020h,00fh,03fh	;8846   ERROR 63
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;884b   5020
	defb 08dh,020h,00eh,04ch,01dh,03ah	;884f   GOSUB 7500:
	defb 091h,020h,023h,013h,02ch,022h,042h,054h,054h,046h,062h,022h,03ah	;8855   PRINT #2,"BTTFb":
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8862   FOR I=1 TO 14:
	defb 091h,020h,023h,013h,02ch,056h,052h,028h,049h,029h,03ah	;886d   PRINT #2,VR(I):
	defb 083h	;8878   NEXT
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;887a   5030
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;887e   FOR I=0 TO 11:
	defb 091h,020h,023h,013h,02ch,04dh,04fh,054h,028h,049h,029h,03ah	;8889   PRINT #2,MOT(I):
	defb 083h,03ah	;8895   NEXT:
	defb 0b4h,020h,023h,013h	;8897   CLOSE #2
	defb 000h
l5030_fin:
l5040:	defw l5040_fin,5040		;889c   5040
	defb 04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,04eh,06fh,032h,0c6h,020h,0b2h,0dah,0b6h,0b4h,0c3h,020h,0b8h	;88a0   MS$="_テ゛ィスク_No2ニ イレカエテ クタ゛サイ。":
	defb 0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;88b8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;88bf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;88c5   GOSUB 4000
	defb 000h
l5040_fin:
;     Cambia al disco numero 2, por favor.

; Volver sin hacer nada: es lo que hacen las ordenes que no sirven en una escena
l6000:	defw l6000_fin,6000		;88cb   6000
	defb 08eh,020h	;88cf   RETURN 
	defb 000h
l6000_fin:

; Las catorce variables y el equipaje, de la memoria al programa (7000) y al reves (7200)
l7000:	defw l7000_fin,7000		;88d2   7000
	defb 044h,0efh,00ch,010h,0dch	;88d6   D=&HDC10
	defb 000h
l7000_fin:
l7010:	defw l7010_fin,7010		;88dc   7010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;88e0   FOR I=1 TO 14:
	defb 056h,052h,028h,049h,029h,0efh,0ffh,097h,028h,044h,0f1h,049h,029h,03ah	;88eb   VR(I)=PEEK(D+I):
	defb 083h,03ah	;88f9   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;88fb   FOR I=0 TO 11:
	defb 04dh,04fh,054h,028h,049h,029h,0efh,0ffh,097h,028h,044h,0f1h,00fh,00fh,0f1h,049h,029h,03ah	;8906   MOT(I)=PEEK(D+15+I):
	defb 083h	;8918   NEXT
	defb 000h
l7010_fin:
l7100:	defw l7100_fin,7100		;891a   7100
	defb 041h,044h,0efh,056h,052h,028h,012h,029h,03ah	;891e   AD=VR(1):
	defb 044h,045h,0efh,056h,052h,028h,013h,029h,03ah	;8927   DE=VR(2):
	defb 042h,046h,0efh,056h,052h,028h,014h,029h,03ah	;8930   BF=VR(3):
	defb 044h,041h,0efh,056h,052h,028h,015h,029h,03ah	;8939   DA=VR(4):
	defb 045h,049h,0efh,056h,052h,028h,016h,029h,03ah	;8942   EI=VR(5):
	defb 050h,041h,0efh,056h,052h,028h,017h,029h,03ah	;894b   PA=VR(6):
	defb 053h,043h,0efh,056h,052h,028h,018h,029h,03ah	;8954   SC=VR(7):
	defb 053h,053h,0efh,011h,03ah	;895d   SS=0:
	defb 054h,055h,0efh,056h,052h,028h,01ah,029h,03ah	;8962   TU=VR(9):
	defb 056h,044h,0efh,056h,052h,028h,00fh,00ah,029h,03ah	;896b   VD=VR(10):
	defb 050h,04dh,0efh,056h,052h,028h,00fh,00bh,029h,03ah	;8975   PM=VR(11):
	defb 054h,054h,0efh,056h,052h,028h,00fh,00ch,029h,03ah	;897f   TT=VR(12):
	defb 048h,045h,043h,0efh,056h,052h,028h,00fh,00dh,029h,03ah	;8989   HEC=VR(13):
	defb 054h,045h,0efh,056h,052h,028h,00fh,00eh,029h,03ah	;8994   TE=VR(14):
	defb 08eh	;899e   RETURN
	defb 000h
l7100_fin:
l7200:	defw l7200_fin,7200		;89a0   7200
	defb 08dh,020h,00eh,04ch,01dh,03ah	;89a4   GOSUB 7500:
	defb 044h,0efh,00ch,010h,0dch,03ah	;89aa   D=&HDC10:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;89b0   FOR I=1 TO 14:
	defb 098h,020h,044h,0f1h,049h,02ch,0ffh,086h,028h,056h,052h,028h,049h,029h,029h,03ah	;89bb   POKE D+I,ABS(VR(I)):
	defb 083h,03ah	;89cb   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;89cd   FOR I=0 TO 11:
	defb 098h,020h,044h,0f1h,049h,0f1h,00fh,00fh,02ch,0ffh,086h,028h,04dh,04fh,054h,028h,049h,029h,029h,03ah	;89d8   POKE D+I+15,ABS(MOT(I)):
	defb 083h,03ah	;89ec   NEXT:
	defb 08eh	;89ee   RETURN
	defb 000h
l7200_fin:
l7500:	defw l7500_fin,7500		;89f0   7500
	defb 056h,052h,028h,012h,029h,0efh,041h,044h,03ah	;89f4   VR(1)=AD:
	defb 056h,052h,028h,013h,029h,0efh,044h,045h,03ah	;89fd   VR(2)=DE:
	defb 056h,052h,028h,014h,029h,0efh,042h,046h,03ah	;8a06   VR(3)=BF:
	defb 056h,052h,028h,015h,029h,0efh,044h,041h,03ah	;8a0f   VR(4)=DA:
	defb 056h,052h,028h,016h,029h,0efh,045h,049h,03ah	;8a18   VR(5)=EI:
	defb 056h,052h,028h,017h,029h,0efh,050h,041h,03ah	;8a21   VR(6)=PA:
	defb 056h,052h,028h,018h,029h,0efh,053h,043h,03ah	;8a2a   VR(7)=SC:
	defb 056h,052h,028h,019h,029h,0efh,053h,053h,03ah	;8a33   VR(8)=SS:
	defb 056h,052h,028h,01ah,029h,0efh,054h,055h,03ah	;8a3c   VR(9)=TU:
	defb 056h,052h,028h,00fh,00ah,029h,0efh,056h,044h,03ah	;8a45   VR(10)=VD:
	defb 056h,052h,028h,00fh,00bh,029h,0efh,050h,04dh,03ah	;8a4f   VR(11)=PM:
	defb 056h,052h,028h,00fh,00ch,029h,0efh,054h,054h,03ah	;8a59   VR(12)=TT:
	defb 056h,052h,028h,00fh,00dh,029h,0efh,048h,045h,043h,03ah	;8a63   VR(13)=HEC:
	defb 056h,052h,028h,00fh,00eh,029h,0efh,054h,045h,03ah	;8a6e   VR(14)=TE:
	defb 08eh	;8a78   RETURN
	defb 000h
l7500_fin:

; ESCENA 32, de noche en la habitacion de George (PIC33). Sin el walkman en el equipaje se salta hasta la 36 o la 37
l24500:	defw l24500_fin,24500		;8a7a   24500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,032h	;8a7e   'シーン32
	defb 000h
l24500_fin:
l24505:	defw l24505_fin,24505		;8a87   24505
	defb 08bh,020h,04dh,04fh,054h,028h,011h,029h,0efh,011h,020h,0dah	;8a8b   IF MOT(0)=0 THEN
	defb 020h,00eh,088h,06dh	;8a97    28040
	defb 000h
l24505_fin:
l24510:	defw l24510_fin,24510		;8a9c   24510
	defb 053h,043h,0efh,00fh,020h,03ah	;8aa0   SC=32:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8aa6   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,021h,03ah	;8aac   PN=33:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;8ab2   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,020h,0b1h,0d9h,020h,0b7h,0cah,0deh,0c2h,0c5h,020h,0bbh,0b8h,0beh,0ddh	;8ab8   MS$="ホ゛クハ、 アル キハ゛ツナ サクセンヲ シ゛ッコウニ ウツシタ。 ソノタメ シンヤ チチノヘヤニ シノヒ゛コンタ゛。 ホ゛クハ ネムッテイル チチノアタマニ _ヘット゛ホーン_ヲ トリツケタ。":
	defb 0a6h,020h,0bch,0deh,0afh,0bah,0b3h,0c6h,020h,0b3h,0c2h,0bch,0c0h,0a1h,020h,0bfh,0c9h,0c0h,0d2h,020h,0bch,0ddh,0d4h,020h	;8ad0
	defb 0c1h,0c1h,0c9h,0cdh,0d4h,0c6h,020h,0bch,0c9h,0cbh,0deh,0bah,0ddh,0c0h,0deh,0a1h,020h,0ceh,0deh,0b8h,0cah,020h,0c8h,0d1h	;8ae8
	defb 0afh,0c3h,0b2h,0d9h,020h,0c1h,0c1h,0c9h,0b1h,0c0h,0cfh,0c6h,020h,05fh,0cdh,0afh,0c4h,0deh,0ceh,0b0h,0ddh,05fh,0a6h,020h	;8b00
	defb 0c4h,0d8h,0c2h,0b9h,0c0h,0a1h,022h,03ah	;8b18
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8b20   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8b26   GOSUB 4000
	defb 000h
l24510_fin:
;     Puse en marcha un plan estrafalario. En plena noche me cole en la habitacion de mi padre y, mientras dormia, le puse unos auriculares en la cabeza.
l24515:	defw l24515_fin,24515		;8b2c   24515
	defb 04dh,053h,024h,0efh,022h,0b1h,0b2h,0d6h,0b3h,0c9h,020h,05fh,0b6h,0beh,0afh,0c4h,0cch,0dfh,0dah,0b0h,0d4h,0b0h,05fh,0a6h	;8b30   MS$="アイヨウノ _カセットフ゜レーヤー_ヲトリタ゛シ _テーフ゜_ヲ_セット。ホ゛リューム_ハ サイタ゛イタ゛。":
	defb 0c4h,0d8h,0c0h,0deh,0bch,020h,05fh,0c3h,0b0h,0cch,0dfh,05fh,0a6h,05fh,0beh,0afh,0c4h,0a1h,0ceh,0deh,0d8h,0adh,0b0h,0d1h	;8b48
	defb 05fh,0cah,020h,0bbh,0b2h,0c0h,0deh,0b2h,0c0h,0deh,0a1h,022h,03ah	;8b60
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8b6d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;8b73   GOSUB 4000
	defb 000h
l24515_fin:
;     Saque mi walkman de siempre y meti la cinta. El volumen, a tope.

; Mirar; hablar como Darth Vader; dar la orden (IU = 1)
l24520:	defw l24520_fin,24520		;8b79   24520
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;8b7d   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;8b84   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,020h,00eh,022h,060h,02ch,00eh,070h,017h,02ch,00eh,0eah,060h,02ch,00eh,04eh,061h,02ch,00eh	;8b8a   ON L GOSUB  24610,6000,24810,24910,6000,6000,6000,6000,6000,25510,6000,5000
	defb 070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0a6h,063h,02ch,00eh	;8ba2
	defb 070h,017h,02ch,00eh,088h,013h	;8bba
	defb 000h
l24520_fin:
l24530:	defw l24530_fin,24530		;8bc1   24530
	defb 089h,020h,020h,00eh,0c8h,05fh	;8bc5   GOTO  24520
	defb 000h
l24530_fin:
l24610:	defw l24610_fin,24610		;8bcc   24610
	defb 08ch,020h,020h,00eh,022h,060h,03ah	;8bd0   RESTORE  24610:
	defb 084h,020h,031h,02ch,0c1h,0c1h,02ch,05fh,0b6h,0beh,0afh,0c4h,05fh	;8bd7   DATA 1,チチ,_カセット_
	defb 000h
l24610_fin:
;     Padre
;     Walkman
l24620:	defw l24620_fin,24620		;8be5   24620
	defb 08dh,020h,00eh,064h,000h,03ah	;8be9   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,036h,060h,02ch,00eh,040h,060h	;8bef   ON L GOTO  24630,24640
	defb 000h
l24620_fin:
l24630:	defw l24630_fin,24630		;8bfe   24630
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0b5h,0c4h,0deh,0dbh,0b8h,0c4h,0c4h,0d3h,0c6h,020h,0b5h,0cbh,0deh,0b4h,0c3h	;8c02   MS$="チチハ オト゛ロクトトモニ オヒ゛エテイルヨウタ゛。ト゛ウヤラ サクセンハ ウマクイキソウタ゛。":
	defb 0b2h,0d9h,0d6h,0b3h,0c0h,0deh,0a1h,0c4h,0deh,0b3h,0d4h,0d7h,020h,0bbh,0b8h,0beh,0ddh,0cah,020h,0b3h,0cfh,0b8h,0b2h,0b7h	;8c1a
	defb 0bfh,0b3h,0c0h,0deh,0a1h,022h,03ah	;8c32
	defb 089h,020h,00eh,0d0h,007h	;8c39   GOTO 2000
	defb 000h
l24630_fin:
;     Mi padre esta sorprendido y muerto de miedo. Parece que el plan va a salir bien.
l24640:	defw l24640_fin,24640		;8c3f   24640
	defb 04dh,053h,024h,0efh,022h,0b7h,0c6h,0b2h,0afh,0c3h,0b2h,0d9h,05fh,0c3h,0b0h,0cch,0dfh,020h,0d7h,0cdh,0deh,0d9h,05fh,0c6h	;8c43   MS$="キニイッテイル_テーフ゜ ラヘ゛ル_ニハ `_ウ゛ァン・ヘイレン_`ト カカレテイル。":
	defb 0cah,020h,060h,05fh,0b3h,0deh,0a7h,0ddh,0a5h,0cdh,0b2h,0dah,0ddh,05fh,060h,0c4h,020h,0b6h,0b6h,0dah,0c3h,0b2h,0d9h,0a1h	;8c5b
	defb 022h,03ah	;8c73
	defb 089h,020h,00eh,0d0h,007h	;8c75   GOTO 2000
	defb 000h
l24640_fin:
;     En la etiqueta de mi cinta favorita pone "Van Halen".
l24810:	defw l24810_fin,24810		;8c7b   24810
	defb 04dh,053h,024h,0efh,022h,0a2h,0c1h,0b7h,0adh,0b3h,0bch,0deh,0ddh,0d6h,0a4h,0d6h,0b8h,0b7h,0b9h,0a4h,0dch,0c0h,0bch,0c9h	;8c7f   MS$="「チキュウシ゛ンヨ、ヨクキケ、ワタシノナハ ・・・ _タ゛ースヘ゛イタ゛ー_、トオク _ハ゛ルカン_セイヨリ ヤッテキタ。」カレハ アマリノコトニクチカ゛ キケナイ。":
	defb 0c5h,0cah,020h,0a5h,0a5h,0a5h,020h,05fh,0c0h,0deh,0b0h,0bdh,0cdh,0deh,0b2h,0c0h,0deh,0b0h,05fh,0a4h,0c4h,0b5h,0b8h,020h	;8c97
	defb 05fh,0cah,0deh,0d9h,0b6h,0ddh,05fh,0beh,0b2h,0d6h,0d8h,020h,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,0a3h,0b6h,0dah,0cah,020h,0b1h	;8caf
	defb 0cfh,0d8h,0c9h,0bah,0c4h,0c6h,0b8h,0c1h,0b6h,0deh,020h,0b7h,0b9h,0c5h,0b2h,0a1h,022h,03ah	;8cc7
	defb 089h,020h,00eh,0d0h,007h	;8cd9   GOTO 2000
	defb 000h
l24810_fin:
;     "Terricola, escucha bien. Me llamo... Darth Vader, y vengo del lejano planeta Vulcano." Del susto no le salen las palabras.
l24910:	defw l24910_fin,24910		;8cdf   24910
	defb 04dh,053h,024h,0efh,022h,0a2h,0bch,0dah,0b2h,0a6h,0b1h,0c0h,0b4h,0d9h,0a1h,020h,0b5h,0cfh,0b4h,0cah,020h,0bch,0deh,0b8h	;8ce3   MS$="「シレイヲアタエル。 オマエハ シ゛クウレンソ゛クタイニ サケメヲ ツクッテシマッタ。ソコテ゛ _ロレイン・ヘ゛インス゛_ナルオンナヲ ト゛ヨウヒ゛ _ヒルハ゛レーハイスクール_テ゛ オコナワレル _タ゛ンスハ゜ーティ_ニ ツレテイカナケレハ゛ ナラナイ。」":
	defb 0b3h,0dah,0ddh,0bfh,0deh,0b8h,0c0h,0b2h,0c6h,020h,0bbh,0b9h,0d2h,0a6h,020h,0c2h,0b8h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h	;8cfb
	defb 0bfh,0bah,0c3h,0deh,020h,05fh,0dbh,0dah,0b2h,0ddh,0a5h,0cdh,0deh,0b2h,0ddh,0bdh,0deh,05fh,0c5h,0d9h,0b5h,0ddh,0c5h,0a6h	;8d13
	defb 020h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,020h,05fh,0cbh,0d9h,0cah,0deh,0dah,0b0h,0cah,0b2h,0bdh,0b8h,0b0h,0d9h,05fh,0c3h,0deh	;8d2b
	defb 020h,0b5h,0bah,0c5h,0dch,0dah,0d9h,020h,05fh,0c0h,0deh,0ddh,0bdh,0cah,0dfh,0b0h,0c3h,0a8h,05fh,0c6h,020h,0c2h,0dah,0c3h	;8d43
	defb 0b2h,0b6h,0c5h,0b9h,0dah,0cah,0deh,020h,0c5h,0d7h,0c5h,0b2h,0a1h,0a3h,022h,03ah	;8d5b
	defb 049h,055h,0efh,012h,03ah	;8d6b   IU=1:
	defb 089h,020h,00eh,0d0h,007h	;8d70   GOTO 2000
	defb 000h
l24910_fin:
;     "Te ordeno lo siguiente. Has abierto una grieta en el continuo espacio-tiempo. Por eso debes llevar a la mujer llamada Lorraine Baines al baile del sabado en el instituto de Hill Valley."

; Usar el walkman, el secador (si se lleva) o el anestesico, que solo sale en la lista despues de dar la orden y es la salida
l25510:	defw l25510_fin,25510		;8d76   25510
	defb 08ch,020h,00eh,0a6h,063h,03ah	;8d7a   RESTORE 25510:
	defb 084h,020h,05fh,0b6h,0beh,0afh,0c4h,05fh,02ch,05fh,0c4h,0deh,0d7h,0b2h,0d4h,0b0h,05fh,02ch,0cfh,0bdh,0b2h	;8d80   DATA _カセット_,_ト゛ライヤー_,マスイ
	defb 000h
l25510_fin:
;     Walkman
;     Secador de pelo
;     Anestesico
l25515:	defw l25515_fin,25515		;8d96   25515
	defb 08bh,020h,049h,055h,020h,0dah	;8d9a   IF IU THEN
	defb 020h,04dh,0efh,013h,020h	;8da0    M=2 
	defb 03ah,0a1h,020h,04dh,0efh,012h	;8da5   ELSE M=1
	defb 000h
l25515_fin:
l25520:	defw l25520_fin,25520		;8dac   25520
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8db0   GOSUB 3000:
	defb 08dh,020h,00eh,069h,000h,03ah	;8db6   GOSUB 105:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0bah,063h,02ch,00eh,0c4h,063h,02ch,00eh,0d8h,063h	;8dbc   ON L GOTO  25530,25540,25560
	defb 000h
l25520_fin:
l25530:	defw l25530_fin,25530		;8dcf   25530
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0c4h,0cbh,0deh,0b5h,0b7h,0c0h,0a1h,0ceh,0deh,0b8h,0c9h,0bdh,0b6h,0deh,0c0h	;8dd3   MS$="チチハ トヒ゛オキタ。ホ゛クノスカ゛タニ ヒ゛ックリシテイル。ホ゛クハ _テーフ゜_ヲトメタ。":
	defb 0c6h,020h,0cbh,0deh,0afh,0b8h,0d8h,0bch,0c3h,0b2h,0d9h,0a1h,0ceh,0deh,0b8h,0cah,020h,05fh,0c3h,0b0h,0cch,0dfh,05fh,0a6h	;8deb
	defb 0c4h,0d2h,0c0h,0a1h,022h,03ah	;8e03
	defb 089h,020h,00eh,0d0h,007h	;8e09   GOTO 2000
	defb 000h
l25530_fin:
;     Mi padre se levanto de un salto y se asusto al verme. Pare la cinta.
l25540:	defw l25540_fin,25540		;8e0f   25540
	defb 08bh,020h,04dh,04fh,054h,028h,00fh,00bh,029h,020h,0dah	;8e13   IF MOT(11) THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,0dch,0c0h,0bch,0c9h,020h,0d2h,0b2h,0dah,0b2h,0a6h,0b7h,0b9h,021h,020h,0bbh,0b6h,0d7h	;8e1e    MS$="「ワタシノ メイレイヲキケ! サカラエハ゛ オマエノノウハ ネツテ゛ _ト゛ロト゛ロ_ニ トケルソ゛。」":
	defb 0b4h,0cah,0deh,020h,0b5h,0cfh,0b4h,0c9h,0c9h,0b3h,0cah,020h,0c8h,0c2h,0c3h,0deh,020h,05fh,0c4h,0deh,0dbh,0c4h,0deh,0dbh	;8e36
	defb 05fh,0c6h,020h,0c4h,0b9h,0d9h,0bfh,0deh,0a1h,0a3h,022h,03ah	;8e4e
	defb 089h,020h,00eh,0d0h,007h,020h	;8e5a   GOTO 2000 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0d7h,0b2h,0d4h,0b0h,05fh,0a6h,020h,0d3h	;8e60   ELSE MS$="ホ゛クハ _ト゛ライヤー_ヲ モッテクルノヲ ワスレタンタ゛。":
	defb 0afh,0c3h,0b8h,0d9h,0c9h,0a6h,020h,0dch,0bdh,0dah,0c0h,0ddh,0c0h,0deh,0a1h,022h,03ah	;8e78
	defb 089h,020h,00eh,0d0h,007h	;8e89   GOTO 2000
	defb 000h
l25540_fin:
;     "¡Obedece mis ordenes! Si te resistes, el calor te derretira el cerebro."
;     Se me olvido traer el secador.
l25560:	defw l25560_fin,25560		;8e8f   25560
	defb 08bh,020h,049h,055h,020h,0dah	;8e93   IF IU THEN
	defb 020h,04dh,053h,024h,0efh,022h,0a2h,0bah,0c9h,0bah,0c4h,0cah,020h,0c0h,0bah,0deh,0ddh,0bch,0c3h,0cah,020h,0c5h,0d7h,0c7h	;8e99    MS$="「コノコトハ タコ゛ンシテハ ナラヌ。」 トイイノコシ チチノハナニ マスイヲカカ゛セテ ネムラセタ。":
	defb 0a1h,0a3h,020h,0c4h,0b2h,0b2h,0c9h,0bah,0bch,020h,0c1h,0c1h,0c9h,0cah,0c5h,0c6h,020h,0cfh,0bdh,0b2h,0a6h,0b6h,0b6h,0deh	;8eb1
	defb 0beh,0c3h,020h,0c8h,0d1h,0d7h,0beh,0c0h,0a1h,022h,03ah	;8ec9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;8ed4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;8eda   GOSUB 4000:
	defb 08eh,020h,00eh,09ah,065h,020h	;8ee0   RETURN 26010 
	defb 03ah,0a1h,020h,08eh,020h	;8ee6   ELSE RETURN 
	defb 000h
l25560_fin:
;     "No se lo cuentes a nadie." Le hice oler el anestesico y se durmio.

; ESCENA 33, George a la puerta de la cafeteria (PIC34): enseniarle que decir, y entrar
l26000:	defw l26000_fin,26000		;8eec   26000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,033h	;8ef0   'シーン33
	defb 000h
l26000_fin:
l26010:	defw l26010_fin,26010		;8ef9   26010
	defb 053h,043h,0efh,00fh,021h,03ah	;8efd   SC=33:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;8f03   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,022h,03ah	;8f09   PN=34:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;8f0f   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0c2h,0b7h,0deh,0c9h,0cbh,020h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh,0afh	;8f15   MS$="ツキ゛ノヒ ホ゛クハ、_ソータ゛ショッフ゜_マエノ _コーラ_シ゛ト゛ウハンハ゛イキノマエテ゛ _コーラ_ヲ アケヨウトシテタトキ、チチカ゛ヤッテキタ。":
	defb 0cch,0dfh,05fh,0cfh,0b4h,0c9h,020h,05fh,0bah,0b0h,0d7h,05fh,0bch,0deh,0c4h,0deh,0b3h,0cah,0ddh,0cah,0deh,0b2h,0b7h,0c9h	;8f2d
	defb 0cfh,0b4h,0c3h,0deh,020h,05fh,0bah,0b0h,0d7h,05fh,0a6h,020h,0b1h,0b9h,0d6h,0b3h,0c4h,0bch,0c3h,0c0h,0c4h,0b7h,0a4h,0c1h	;8f45
	defb 0c1h,0b6h,0deh,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,022h,03ah	;8f5d
	defb 08dh,020h,00eh,0d0h,007h	;8f68   GOSUB 2000
	defb 000h
l26010_fin:
;     Al dia siguiente iba a abrir una Coca-Cola delante de la maquina que hay a la puerta de la cafeteria cuando llego mi padre.
l26020:	defw l26020_fin,26020		;8f6e   26020
	defb 08ch,020h,00eh,03ch,000h,03ah	;8f72   RESTORE 60:
	defb 08dh,020h,00eh,064h,000h,03ah	;8f78   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0feh,065h,02ch,00eh,070h,017h,02ch,00eh,0c6h,066h,02ch,00eh,070h,017h,02ch,00eh,070h	;8f7e   ON L GOSUB 26110,6000,26310,6000,6000,26410,6000,6000,26910,6000,6000,5000
	defb 017h,02ch,00eh,02ah,067h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,01eh,069h,02ch,00eh,070h,017h,02ch,00eh,070h	;8f96
	defb 017h,02ch,00eh,088h,013h	;8fae
	defb 000h
l26020_fin:
l26030:	defw l26030_fin,26030		;8fb4   26030
	defb 089h,020h,00eh,0a4h,065h	;8fb8   GOTO 26020
	defb 000h
l26030_fin:
l26110:	defw l26110_fin,26110		;8fbe   26110
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0bbh,0b8h,0d4h,0c9h,0bah,0c4h,0c3h,0deh,020h,0c0h,0deh,0b2h,0cch,0deh,0c4h	;8fc2   MS$="チチハ サクヤノコトテ゛ タ゛イフ゛ト゛ウヨウシテイル、サクセンハ ウマクイッタミタイタ゛。":
	defb 0deh,0b3h,0d6h,0b3h,0bch,0c3h,0b2h,0d9h,0a4h,0bbh,0b8h,0beh,0ddh,0cah,020h,0b3h,0cfh,0b8h,0b2h,0afh,0c0h,0d0h,0c0h,0b2h	;8fda
	defb 0c0h,0deh,0a1h,022h,03ah	;8ff2
	defb 089h,020h,00eh,0d0h,007h	;8ff7   GOTO 2000
	defb 000h
l26110_fin:
;     Mi padre esta bastante alterado por lo de anoche. Parece que el plan ha funcionado.
l26310:	defw l26310_fin,26310		;8ffd   26310
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0cah,0cah,0a6h,020h,0bbh,0bfh,0b3h,0ceh,0b3h,0ceh,0b3h,0a6h,020h,0b5h,0bch	;9001   MS$="チチハ ハハヲ サソウホウホウヲ オシエテホシイトイウ。":
	defb 0b4h,0c3h,0ceh,0bch,0b2h,0c4h,0b2h,0b3h,0a1h,022h,03ah	;9019
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9024   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,04fh,04bh,020h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,0a4h,0bah,0b3h,0b2h,0b3h,0ddh,0c0h	;902a   MS$="「OK _シ゛ョーシ゛_、コウイウンタ゛。`ホ゛クカ゛ アナタニアッタノハ、ウンメイタ゛。`ッテネ。」カレハ _メモ_シテイル。":
	defb 0deh,0a1h,060h,0ceh,0deh,0b8h,0b6h,0deh,020h,0b1h,0c5h,0c0h,0c6h,0b1h,0afh,0c0h,0c9h,0cah,0a4h,0b3h,0ddh,0d2h,0b2h,0c0h	;9042
	defb 0deh,0a1h,060h,0afh,0c3h,0c8h,0a1h,0a3h,0b6h,0dah,0cah,020h,05fh,0d2h,0d3h,05fh,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;905a
	defb 089h,020h,00eh,0d0h,007h	;9071   GOTO 2000
	defb 000h
l26310_fin:
;     Mi padre quiere que le ensenie a invitar a mi madre.
;     "Vale, George, tienes que decirle esto: "Haberte conocido ha sido el destino"." Lo esta apuntando.
l26410:	defw l26410_fin,26410		;9077   26410
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,0c4h,0deh,0b3h,0bch,0c0h,0ddh,0c0h,0deh,0b2h,0a1h	;907b   MS$="「_シ゛ョーシ゛_ト゛ウシタンタ゛イ。」トホ゛クカ゛ キクト「シ゛ツハ キノウ ホ゛クノイエニ ウチュウシ゛ンカ゛キテネ。」「ソノハナシハ ココタ゛ケニシヨウ。」":
	defb 0a3h,0c4h,0ceh,0deh,0b8h,0b6h,0deh,020h,0b7h,0b8h,0c4h,0a2h,0bch,0deh,0c2h,0cah,020h,0b7h,0c9h,0b3h,020h,0ceh,0deh,0b8h	;9093
	defb 0c9h,0b2h,0b4h,0c6h,020h,0b3h,0c1h,0adh,0b3h,0bch,0deh,0ddh,0b6h,0deh,0b7h,0c3h,0c8h,0a1h,0a3h,0a2h,0bfh,0c9h,0cah,0c5h	;90ab
	defb 0bch,0cah,020h,0bah,0bah,0c0h,0deh,0b9h,0c6h,0bch,0d6h,0b3h,0a1h,0a3h,022h,03ah	;90c3
	defb 089h,020h,00eh,0d0h,007h	;90d3   GOTO 2000
	defb 000h
l26410_fin:
;     "¿Que te pasa, George?", le pregunte. "Es que ayer vino un extraterrestre a mi casa." "Que eso quede entre nosotros."
l26910:	defw l26910_fin,26910		;90d9   26910
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0dbh,0dah,0b2h,0ddh,05fh,0c5h,0d7h,020h,05fh,0bfh,0b0h,0c0h,0deh,0bch,0aeh,0afh,0cch	;90dd   MS$="「_ロレイン_ナラ _ソータ゛ショッフ゜_ニイルヨ。」ホ゛クハ、チチトイッショニ_ソータ゛ショッフ゜_ニハイッタ。":
	defb 0dfh,05fh,0c6h,0b2h,0d9h,0d6h,0a1h,0a3h,0ceh,0deh,0b8h,0cah,0a4h,0c1h,0c1h,0c4h,0b2h,0afh,0bch,0aeh,0c6h,05fh,0bfh,0b0h	;90f5
	defb 0c0h,0deh,0bch,0aeh,0afh,0cch,0dfh,05fh,0c6h,0cah,0b2h,0afh,0c0h,0a1h,022h,03ah	;910d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;911d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9123   GOSUB 4000:
	defb 08eh,020h,00eh,076h,06bh	;9129   RETURN 27510
	defb 000h
l26910_fin:
;     "Lorraine esta en la cafeteria." Entre con mi padre en la cafeteria.

; ESCENA 34, George habla con Lorraine y llega Biff (PIC35)
l27500:	defw l27500_fin,27500		;912f   27500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,034h	;9133   'シーン34
	defb 000h
l27500_fin:
l27510:	defw l27510_fin,27510		;913c   27510
	defb 053h,043h,0efh,00fh,022h,03ah	;9140   SC=34:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9146   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,023h,03ah	;914c   PN=35:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9152   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0d0h,0beh,0c9h,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,0c3h,0deh,020h,05fh,0c1h	;9158   MS$="チチハ ミセノ_カウンター_テ゛ _チョコレートミルク_ヲ イッキノミシテ、ハハノイル _テーフ゛ル_ヘ チカツ゛イテイッタ。":
	defb 0aeh,0bah,0dah,0b0h,0c4h,0d0h,0d9h,0b8h,05fh,0a6h,020h,0b2h,0afh,0b7h,0c9h,0d0h,0bch,0c3h,0a4h,0cah,0cah,0c9h,0b2h,0d9h	;9170
	defb 020h,05fh,0c3h,0b0h,0cch,0deh,0d9h,05fh,0cdh,020h,0c1h,0b6h,0c2h,0deh,0b2h,0c3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;9188
	defb 08dh,020h,00eh,0d0h,007h,03ah	;919e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;91a4   GOSUB 4000
	defb 000h
l27510_fin:
;     En la barra, mi padre se bebio de un trago un batido de chocolate y se acerco a la mesa de mi madre.
l27520:	defw l27520_fin,27520		;91aa   27520
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0cah,020h,0b5h,0c4h,0deh,0b5h,0c4h,0deh,0c4h,020h,0cah,0cah,0c6h,020h,0cah,0c5h,0bch	;91ae   MS$="チチハ オト゛オト゛ト ハハニ ハナシカケタ 「アノ ・・_ロレイン_、ホ゛クハ、アナタノ ウンテンテ゛ス ・・・」チチハ アカ゛ッテシマッテイル。「ト゛コカテ゛ オアイシマシタ?」ハハハ、ワラウノヲコラエテ タス゛ネタ。":
	defb 0b6h,0b9h,0c0h,020h,0a2h,0b1h,0c9h,020h,0a5h,0a5h,05fh,0dbh,0dah,0b2h,0ddh,05fh,0a4h,0ceh,0deh,0b8h,0cah,0a4h,0b1h,0c5h	;91c6
	defb 0c0h,0c9h,020h,0b3h,0ddh,0c3h,0ddh,0c3h,0deh,0bdh,020h,0a5h,0a5h,0a5h,0a3h,0c1h,0c1h,0cah,020h,0b1h,0b6h,0deh,0afh,0c3h	;91de
	defb 0bch,0cfh,0afh,0c3h,0b2h,0d9h,0a1h,0a2h,0c4h,0deh,0bah,0b6h,0c3h,0deh,020h,0b5h,0b1h,0b2h,0bch,0cfh,0bch,0c0h,03fh,0a3h	;91f6
	defb 0cah,0cah,0cah,0a4h,0dch,0d7h,0b3h,0c9h,0a6h,0bah,0d7h,0b4h,0c3h,020h,0c0h,0bdh,0deh,0c8h,0c0h,0a1h,022h,03ah	;920e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9224   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;922a   GOSUB 4000
	defb 000h
l27520_fin:
;     Mi padre le hablo muerto de verguenza: "Esto... Lorraine, yo soy tu... conductor...". Esta nerviosisimo. "¿Nos conocemos de algo?", le pregunto ella, aguantandose la risa. (Queria decir "destino", unmei, y dice "conduccion", unten.)
l27530:	defw l27530_fin,27530		;9230   27530
	defb 04dh,053h,024h,0efh,022h,0a2h,0b4h,0b4h,020h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,0c3h,0deh,0bdh,0a4h,05fh,0bch,0deh	;9234   MS$="「エエ _シ゛ョーシ゛_テ゛ス、_シ゛ョーシ゛・マクフライ_、ホ゛クカ゛アナタニアッタノハ ウンメイテ゛ス。」ナカナカ、ウマクイキソウタ゛ト オモッタトタン _ヒ゛フ_カ゛ミセニ ハイッテキタ。 コレテ゛マタ ケイカクカ゛ _ハ゜ー_タ゛。":
	defb 0aeh,0b0h,0bch,0deh,0a5h,0cfh,0b8h,0cch,0d7h,0b2h,05fh,0a4h,0ceh,0deh,0b8h,0b6h,0deh,0b1h,0c5h,0c0h,0c6h,0b1h,0afh,0c0h	;924c
	defb 0c9h,0cah,020h,0b3h,0ddh,0d2h,0b2h,0c3h,0deh,0bdh,0a1h,0a3h,0c5h,0b6h,0c5h,0b6h,0a4h,0b3h,0cfh,0b8h,0b2h,0b7h,0bfh,0b3h	;9264
	defb 0c0h,0deh,0c4h,020h,0b5h,0d3h,0afh,0c0h,0c4h,0c0h,0ddh,020h,05fh,0cbh,0deh,0cch,05fh,0b6h,0deh,0d0h,0beh,0c6h,020h,0cah	;927c
	defb 0b2h,0afh,0c3h,0b7h,0c0h,0a1h,020h,0bah,0dah,0c3h,0deh,0cfh,0c0h,020h,0b9h,0b2h,0b6h,0b8h,0b6h,0deh,020h,05fh,0cah,0dfh	;9294
	defb 0b0h,05fh,0c0h,0deh,0a1h,022h,03ah	;92ac
	defb 08dh,020h,00eh,0d0h,007h,03ah	;92b3   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;92b9   GOSUB 4000
	defb 000h
l27530_fin:
;     "Si, soy George, George McFly. Haberte conocido ha sido el destino." Parecia que iba bien la cosa cuando Biff entro en el local. Otra vez se nos va a fastidiar el plan.
l27540:	defw l27540_fin,27540		;92bf   27540
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cfh,0b8h,0cch,0d7h,0b2h,05fh,021h,020h,0c5h,0c6h,0bch,0c6h,0b7h,0c3h,0d9h,0ddh,0c0h	;92c3   MS$="「_マクフライ_! ナニシニキテルンタ゛。」_ヒ゛フ_ハ、マタ チチヲ イシ゛メヨウト チチニ チカツ゛イテイク。":
	defb 0deh,0a1h,0a3h,05fh,0cbh,0deh,0cch,05fh,0cah,0a4h,0cfh,0c0h,020h,0c1h,0c1h,0a6h,020h,0b2h,0bch,0deh,0d2h,0d6h,0b3h,0c4h	;92db
	defb 020h,0c1h,0c1h,0c6h,020h,0c1h,0b6h,0c2h,0deh,0b2h,0c3h,0b2h,0b8h,0a1h,022h,03ah	;92f3
	defb 08dh,020h,00eh,0d0h,007h	;9303   GOSUB 2000
	defb 000h
l27540_fin:
;     "¡McFly! ¿Que haces tu aqui?" Biff se acerca a mi padre para meterse con el otra vez.

; Cuatro respuestas: hablar o huir suman un punto malo (BF); el punietazo no suma; la zancadilla da la persecucion
l27550:	defw l27550_fin,27550		;9309   27550
	defb 08ch,020h,020h,00eh,09eh,06bh,03ah	;930d   RESTORE  27550:
	defb 084h,020h,033h,02ch,0cah,0c5h,0bch,0b1h,0b3h,02ch,0c6h,0b9h,0deh,0d9h,02ch,0c5h,0b8h,0deh,0d8h,0b6h,0b6h,0d9h,02ch,0b1h	;9314   DATA 3,ハナシアウ,ニケ゛ル,ナク゛リカカル,アシヲヒッカケル
	defb 0bch,0a6h,0cbh,0afh,0b6h,0b9h,0d9h	;932c
	defb 000h
l27550_fin:
;     Hablar
;     Huir
;     Liarme a punietazos
;     Ponerle la zancadilla
l27560:	defw l27560_fin,27560		;9334   27560
	defb 08dh,020h,00eh,064h,000h,03ah	;9338   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0b2h,06bh,02ch,00eh,0bch,06bh,02ch,00eh,0c6h,06bh,02ch,00eh,0d0h,06bh	;933e   ON L GOTO  27570,27580,27590,27600
	defb 000h
l27560_fin:
l27570:	defw l27570_fin,27570		;9355   27570
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0cbh,0deh,0cch,05fh,0c9h,0cfh,0b4h,0c6h,020h,0c0h,0c1h,0cch,0bbh	;9359   MS$="ホ゛クハ _ヒ゛フ_ノマエニ タチフサカ゛リ イッタ 「_ヒ゛フ_ マアオチツケヨ。」 シカシ _ヒ゛フ_ハ ナカマヲヨヒ゛ 4んカ゛カリテ゛ ナク゛リカカッテ キタ。  ホ゛クハ メチャクチャニナク゛ラレ ソノハ゛ニ タオレタ。":
	defb 0b6h,0deh,0d8h,020h,0b2h,0afh,0c0h,020h,0a2h,05fh,0cbh,0deh,0cch,05fh,020h,0cfh,0b1h,0b5h,0c1h,0c2h,0b9h,0d6h,0a1h,0a3h	;9371
	defb 020h,0bch,0b6h,0bch,020h,05fh,0cbh,0deh,0cch,05fh,0cah,020h,0c5h,0b6h,0cfh,0a6h,0d6h,0cbh,0deh,020h,034h,0fdh,0b6h,0deh	;9389
	defb 0b6h,0d8h,0c3h,0deh,020h,0c5h,0b8h,0deh,0d8h,0b6h,0b6h,0afh,0c3h,020h,0b7h,0c0h,0a1h,020h,020h,0ceh,0deh,0b8h,0cah,020h	;93a1
	defb 0d2h,0c1h,0ach,0b8h,0c1h,0ach,0c6h,0c5h,0b8h,0deh,0d7h,0dah,020h,0bfh,0c9h,0cah,0deh,0c6h,020h,0c0h,0b5h,0dah,0c0h,0a1h	;93b9
	defb 022h,03ah	;93d1
	defb 089h,020h,00eh,0dah,06bh	;93d3   GOTO 27610
	defb 000h
l27570_fin:
;     Me puse delante de Biff y le dije: "Tranquilo, Biff". Pero llamo a sus amigos y me pegaron entre los cuatro. Me dieron una paliza y me quede alli tirado.
l27580:	defw l27580_fin,27580		;93d9   27580
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bah,0dch,0bbh,0c9h,0b1h,0cfh,0d8h,020h,0d0h,0beh,0c9h,0bfh,0c4h,0cdh	;93dd   MS$="ホ゛クハ コワサノアマリ ミセノソトヘ ニケ゛タ゛シテシマッタ":
	defb 020h,0c6h,0b9h,0deh,0c0h,0deh,0bch,0c3h,0bch,0cfh,0afh,0c0h,022h,03ah	;93f5
	defb 089h,020h,00eh,0dah,06bh	;9403   GOTO 27610
	defb 000h
l27580_fin:
;     Me dio tanto miedo que sali corriendo a la calle.
l27590:	defw l27590_fin,27590		;9409   27590
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,0b2h,0b7h,0c5h,0d8h,020h,05fh,0cbh,0deh,0cch,05fh,0c6h,0c5h,0b8h,0deh	;940d   MS$="ホ゛クハ、イキナリ _ヒ゛フ_ニナク゛リカカッタ。 スルト ウマイク゛アイニ カ゛ンメンニ _ハ゜ンチ_カ゛ キマッテ _ヒ゛フ_ハノヒ゛テシマッタ。":
	defb 0d8h,0b6h,0b6h,0afh,0c0h,0a1h,020h,0bdh,0d9h,0c4h,020h,0b3h,0cfh,0b2h,0b8h,0deh,0b1h,0b2h,0c6h,020h,0b6h,0deh,0ddh,0d2h	;9425
	defb 0ddh,0c6h,020h,05fh,0cah,0dfh,0ddh,0c1h,05fh,0b6h,0deh,020h,0b7h,0cfh,0afh,0c3h,020h,05fh,0cbh,0deh,0cch,05fh,0cah,0c9h	;943d
	defb 0cbh,0deh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;9455
	defb 08dh,020h,00eh,0d0h,007h,03ah	;945f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;9465   GOSUB 4000:
	defb 089h,020h,00eh,0e4h,06bh	;946b   GOTO 27620
	defb 000h
l27590_fin:
;     Sin mas, le solte un punietazo a Biff. Le di de lleno en la cara y se quedo K. O.
l27600:	defw l27600_fin,27600		;9471   27600
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,05fh,0cbh,0deh,0cch,05fh,0c9h,0b1h,0bch,0a6h,0cbh,0afh,0b6h,0b9h,0c3h	;9475   MS$="ホ゛クハ、_ヒ゛フ_ノアシヲヒッカケテ ツマツ゛カセタ。 _ヒ゛フ_ハタチアカ゛リ イマニモナク゛リカカロウトシテイル。ホ゛クハ カレノキヲソラシ、ホオニ _ハ゜ンチ_ヲ オミマイシタ。":
	defb 020h,0c2h,0cfh,0c2h,0deh,0b6h,0beh,0c0h,0a1h,020h,05fh,0cbh,0deh,0cch,05fh,0cah,0c0h,0c1h,0b1h,0b6h,0deh,0d8h,020h,0b2h	;948d
	defb 0cfh,0c6h,0d3h,0c5h,0b8h,0deh,0d8h,0b6h,0b6h,0dbh,0b3h,0c4h,0bch,0c3h,0b2h,0d9h,0a1h,0ceh,0deh,0b8h,0cah,020h,0b6h,0dah	;94a5
	defb 0c9h,0b7h,0a6h,0bfh,0d7h,0bch,0a4h,0ceh,0b5h,0c6h,020h,05fh,0cah,0dfh,0ddh,0c1h,05fh,0a6h,020h,0b5h,0d0h,0cfh,0b2h,0bch	;94bd
	defb 0c0h,0a1h,022h,03ah	;94d5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;94d9   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;94df   GOSUB 4000:
	defb 089h,020h,00eh,06ah,06dh	;94e5   GOTO 28010
	defb 000h
l27600_fin:
;     Le puse la zancadilla a Biff y tropezo. Se levanta, a punto de pegarme. Lo distraje y le di un punietazo en la mejilla.
l27610:	defw l27610_fin,27610		;94eb   27610
	defb 08dh,020h,00eh,0d0h,007h,03ah	;94ef   GOSUB 2000:
	defb 042h,046h,0efh,042h,046h,0f1h,012h,03ah	;94f5   BF=BF+1:
	defb 08dh,020h,00eh,0a0h,00fh	;94fd   GOSUB 4000
	defb 000h
l27610_fin:
l27620:	defw l27620_fin,27620		;9503   27620
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9507   GOSUB 3000:
	defb 08bh,020h,048h,045h,043h,020h,0dah	;950d   IF HEC THEN
	defb 020h,00eh,096h,06eh	;9514    28310
	defb 03ah,0a1h,020h,00eh,0ceh,06dh	;9518   ELSE 28110
	defb 000h
l27620_fin:

; ESCENA 35, la persecucion en monopatin (PIC36, 37 y 38)
l28000:	defw l28000_fin,28000		;951f   28000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,035h	;9523   'シーン35
	defb 000h
l28000_fin:
l28010:	defw l28010_fin,28010		;952c   28010
	defb 053h,043h,0efh,00fh,023h,03ah	;9530   SC=35:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9536   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,024h,03ah	;953c   PN=36:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9542   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0bfh,0c4h,0cdh,0c4h,0cbh,0deh,0c0h,0deh,0bdh,0c4h,020h,05fh,0bdh,0b8h,0b0h,0c0h,0b0h,05fh,0c6h	;9548   MS$="ソトヘトヒ゛タ゛スト _スクーター_ニノッタ コト゛モカ゛イタ。 コト゛モカラ _スクーター_ヲ ウハ゛イトリ キハ゛コヲ ケリトハ゛スト、_インスタント・スケートホ゛ート゛_カ゛テ゛キタ。ホ゛クハ ソレヲ イッキニ ハシラセタ。":
	defb 0c9h,0afh,0c0h,020h,0bah,0c4h,0deh,0d3h,0b6h,0deh,0b2h,0c0h,0a1h,020h,0bah,0c4h,0deh,0d3h,0b6h,0d7h,020h,05fh,0bdh,0b8h	;9560
	defb 0b0h,0c0h,0b0h,05fh,0a6h,020h,0b3h,0cah,0deh,0b2h,0c4h,0d8h,020h,0b7h,0cah,0deh,0bah,0a6h,020h,0b9h,0d8h,0c4h,0cah,0deh	;9578
	defb 0bdh,0c4h,0a4h,05fh,0b2h,0ddh,0bdh,0c0h,0ddh,0c4h,0a5h,0bdh,0b9h,0b0h,0c4h,0ceh,0deh,0b0h,0c4h,0deh,05fh,0b6h,0deh,0c3h	;9590
	defb 0deh,0b7h,0c0h,0a1h,0ceh,0deh,0b8h,0cah,020h,0bfh,0dah,0a6h,020h,0b2h,0afh,0b7h,0c6h,020h,0cah,0bch,0d7h,0beh,0c0h,0a1h	;95a8
	defb 022h,03ah	;95c0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;95c2   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;95c8   GOSUB 4000
	defb 000h
l28010_fin:
;     Sali a la calle y vi a un ninio en un patinete. Se lo quite, arranque el cajon de una patada y ya tenia un monopatin improvisado. Sali a toda velocidad.
l28020:	defw l28020_fin,28020		;95ce   28020
	defb 050h,04eh,0efh,00fh,025h,03ah	;95d2   PN=37:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;95d8   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0cah,0bch,0afh,0c3h,0d3h,020h,0b5h,0b2h,0c2h,0b9h,0c5h,0b2h,0c4h,0d0h,0c0h,05fh,0cbh,0deh,0cch	;95de   MS$="ハシッテモ オイツケナイトミタ_ヒ゛フ_タチハ クルマテ゛ オイカケテキタ。 _ヒ゛フ_ノクルマトノサハ ト゛ント゛ンチチ゛マル。 ツイニ、クルマニオサレル カタチニ ナッテシマッタ。マエニハ _トラック_カ゛ トマッテイル。":
	defb 05fh,0c0h,0c1h,0cah,020h,0b8h,0d9h,0cfh,0c3h,0deh,020h,0b5h,0b2h,0b6h,0b9h,0c3h,0b7h,0c0h,0a1h,020h,05fh,0cbh,0deh,0cch	;95f6
	defb 05fh,0c9h,0b8h,0d9h,0cfh,0c4h,0c9h,0bbh,0cah,020h,0c4h,0deh,0ddh,0c4h,0deh,0ddh,0c1h,0c1h,0deh,0cfh,0d9h,0a1h,020h,0c2h	;960e
	defb 0b2h,0c6h,0a4h,0b8h,0d9h,0cfh,0c6h,0b5h,0bbh,0dah,0d9h,020h,0b6h,0c0h,0c1h,0c6h,020h,0c5h,0afh,0c3h,0bch,0cfh,0afh,0c0h	;9626
	defb 0a1h,0cfh,0b4h,0c6h,0cah,020h,05fh,0c4h,0d7h,0afh,0b8h,05fh,0b6h,0deh,020h,0c4h,0cfh,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;963e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9656   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;965c   GOSUB 4000
	defb 000h
l28020_fin:
;     Biff y los suyos vieron que corriendo no me alcanzaban y me persiguieron en coche. Cada vez estan mas cerca. Al final el coche me iba empujando. Delante hay un camion parado.
l28030:	defw l28030_fin,28030		;9662   28030
	defb 050h,04eh,0efh,00fh,026h,03ah	;9666   PN=38:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;966c   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b7h,0b7h,0b2h,0afh,0cah,0dfh,0c2h,021h,020h,0bfh,0c9h,0c4h,0b7h,020h,0ceh,0deh,0b8h,0cah,020h	;9672   MS$="キキイッハ゜ツ! ソノトキ ホ゛クハ クルマニトヒ゛ノリ、4ニンノ アタマノウエヲ _シ゛ャンフ゜_シテ、クルマノシタヲクク゛リヌケテキタ _スケート・ホ゛ート゛_ニ トヒ゛ノッタ。":
	defb 0b8h,0d9h,0cfh,0c6h,0c4h,0cbh,0deh,0c9h,0d8h,0a4h,034h,0c6h,0ddh,0c9h,020h,0b1h,0c0h,0cfh,0c9h,0b3h,0b4h,0a6h,020h,05fh	;968a
	defb 0bch,0deh,0ach,0ddh,0cch,0dfh,05fh,0bch,0c3h,0a4h,0b8h,0d9h,0cfh,0c9h,0bch,0c0h,0a6h,0b8h,0b8h,0deh,0d8h,0c7h,0b9h,0c3h	;96a2
	defb 0b7h,0c0h,020h,05fh,0bdh,0b9h,0b0h,0c4h,0a5h,0ceh,0deh,0b0h,0c4h,0deh,05fh,0c6h,020h,0c4h,0cbh,0deh,0c9h,0afh,0c0h,0a1h	;96ba
	defb 022h,03ah	;96d2
	defb 08dh,020h,00eh,0d0h,007h,03ah	;96d4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;96da   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,05fh,0cbh,0deh,0cch,05fh,0c0h,0c1h,0cah,0a4h,0cbh,0d8h,0aeh,0b3h,0c9h,05fh,0c4h,0d7h,0afh,0b8h	;96e0   MS$="_ヒ゛フ_タチハ、ヒリョウノ_トラック_ニツッコミ アタマカラ ヒリョウヲカフ゛ッテシマッタ。":
	defb 05fh,0c6h,0c2h,0afh,0bah,0d0h,020h,0b1h,0c0h,0cfh,0b6h,0d7h,020h,0cbh,0d8h,0aeh,0b3h,0a6h,0b6h,0cch,0deh,0afh,0c3h,0bch	;96f8
	defb 0cfh,0afh,0c0h,0a1h,022h,03ah	;9710
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9716   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;971c   GOSUB 4000
	defb 000h
l28030_fin:
;     ¡Por los pelos! Salte al coche, pase por encima de las cabezas de los cuatro y volvi a caer sobre el monopatin, que habia pasado por debajo.
;     Biff y los suyos chocaron contra el camion de abono y les cayo todo encima.
l28040:	defw l28040_fin,28040		;9722   28040
	defb 08bh,020h,048h,045h,043h,020h,0dah	;9726   IF HEC THEN
	defb 020h,00eh,096h,06eh	;972d    28310
	defb 000h
l28040_fin:

; ESCENA 36, la maqueta de la torre (PIC39), solo con el plan del rayo
l28100:	defw l28100_fin,28100		;9732   28100
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,036h	;9736   'シーン36
	defb 000h
l28100_fin:
l28110:	defw l28110_fin,28110		;973f   28110
	defb 053h,043h,0efh,00fh,024h,03ah	;9743   SC=36:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;9749   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,027h,03ah	;974f   PN=39:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9755   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0bch,0adh,0b3h,0cdh,0ddh,0c9h,020h	;975b   MS$="_ト゛ク_ハ トケイトウシュウヘンノ モケイヲツクリ ト゛ヨウヒ゛ノ _タイムトラヘ゛ル_ノ セツメイヲ ハシ゛メタ。":
	defb 0d3h,0b9h,0b2h,0a6h,0c2h,0b8h,0d8h,020h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0c9h,020h,05fh,0c0h,0b2h,0d1h,0c4h,0d7h,0cdh,0deh	;9773
	defb 0d9h,05fh,0c9h,020h,0beh,0c2h,0d2h,0b2h,0a6h,020h,0cah,0bch,0deh,0d2h,0c0h,0a1h,022h,03ah	;978b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;979d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;97a3   GOSUB 4000
	defb 000h
l28110_fin:
;     Doc hizo una maqueta de los alrededores de la torre del reloj y me explico el viaje del sabado.
l28120:	defw l28120_fin,28120		;97a9   28120
	defb 04dh,053h,024h,0efh,022h,0a2h,0b7h,0d0h,0cah,020h,0b8h,0d9h,0cfh,0c9h,0c5h,0b6h,0c3h,0deh,020h,0cfh,0afh,0c3h,0b2h,0d9h	;97ad   MS$="「キミハ クルマノナカテ゛ マッテイル、ソシテ アイス゛トトモニ ヒライシンカラノヒ゛テイル _ケーフ゛ル_ニ ムカッテハシリタ゛ス。ACテ゛ンケ゛ンハ カミナリニナル。」":
	defb 0a4h,0bfh,0bch,0c3h,020h,0b1h,0b2h,0bdh,0deh,0c4h,0c4h,0d3h,0c6h,020h,0cbh,0d7h,0b2h,0bch,0ddh,0b6h,0d7h,0c9h,0cbh,0deh	;97c5
	defb 0c3h,0b2h,0d9h,020h,05fh,0b9h,0b0h,0cch,0deh,0d9h,05fh,0c6h,020h,0d1h,0b6h,0afh,0c3h,0cah,0bch,0d8h,0c0h,0deh,0bdh,0a1h	;97dd
	defb 041h,043h,0c3h,0deh,0ddh,0b9h,0deh,0ddh,0cah,020h,0b6h,0d0h,0c5h,0d8h,0c6h,0c5h,0d9h,0a1h,0a3h,022h,03ah	;97f5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;980a   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9810   GOSUB 4000
	defb 000h
l28120_fin:
;     "Tu esperas en el coche. Cuando te haga la senial, arrancas hacia el cable que baja del pararrayos. La corriente la pondra el rayo."
l28140:	defw l28140_fin,28140		;9816   28140
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h,0bah,0b3h,0cch,0deh,0c6h,020h,0cah,0d8h,0b6h,0deh,0c8h,0c9h	;981a   MS$="_ト゛ク_ハ、コウフ゛ニ ハリカ゛ネノツイタオモチャノクルマヲ ホ゛クニワタシタ。 「ソノハリカ゛ネノ_フック_カ゛、 _ケーフ゛ル_ニフレルト、シ゛ケ゛ンカイロニ _エネルキ゛ー_カ゛ ナカ゛レコムトイウシカケサ。ヨウイハ イイカ _マーティ_?」":
	defb 0c2h,0b2h,0c0h,0b5h,0d3h,0c1h,0ach,0c9h,0b8h,0d9h,0cfh,0a6h,020h,0ceh,0deh,0b8h,0c6h,0dch,0c0h,0bch,0c0h,0a1h,020h,0a2h	;9832
	defb 0bfh,0c9h,0cah,0d8h,0b6h,0deh,0c8h,0c9h,05fh,0cch,0afh,0b8h,05fh,0b6h,0deh,0a4h,020h,05fh,0b9h,0b0h,0cch,0deh,0d9h,05fh	;984a
	defb 0c6h,0cch,0dah,0d9h,0c4h,0a4h,0bch,0deh,0b9h,0deh,0ddh,0b6h,0b2h,0dbh,0c6h,020h,05fh,0b4h,0c8h,0d9h,0b7h,0deh,0b0h,05fh	;9862
	defb 0b6h,0deh,020h,0c5h,0b6h,0deh,0dah,0bah,0d1h,0c4h,0b2h,0b3h,0bch,0b6h,0b9h,0bbh,0a1h,0d6h,0b3h,0b2h,0cah,020h,0b2h,0b2h	;987a
	defb 0b6h,020h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,03fh,0a3h,022h,03ah	;9892
	defb 08dh,020h,00eh,0d0h,007h,03ah	;989e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;98a4   GOSUB 4000
	defb 000h
l28140_fin:
;     Doc me dio un coche de juguete con un alambre detras. "Cuando el gancho del alambre toque el cable, la energia entrara en el circuito temporal. ¿Listo, Marty?"
l28160:	defw l28160_fin,28160		;98aa   28160
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b8h,0d9h,0cfh,0a6h,05fh,0c3h,0b0h,0cch,0deh,0d9h,05fh,0c9h,0b3h,0b4h	;98ae   MS$="ホ゛クハ クルマヲ_テーフ゛ル_ノウエニオイテ マッタ。「_スタート_!」クルマハ ハシリタ゛シ _ケーフ゛ル_ニ _フック_カ゛セッショクスルト、ヒハ゛ナトトモニ クルマハ モエアカ゛ッタ。":
	defb 0c6h,0b5h,0b2h,0c3h,020h,0cfh,0afh,0c0h,0a1h,0a2h,05fh,0bdh,0c0h,0b0h,0c4h,05fh,021h,0a3h,0b8h,0d9h,0cfh,0cah,020h,0cah	;98c6
	defb 0bch,0d8h,0c0h,0deh,0bch,020h,05fh,0b9h,0b0h,0cch,0deh,0d9h,05fh,0c6h,020h,05fh,0cch,0afh,0b8h,05fh,0b6h,0deh,0beh,0afh	;98de
	defb 0bch,0aeh,0b8h,0bdh,0d9h,0c4h,0a4h,0cbh,0cah,0deh,0c5h,0c4h,0c4h,0d3h,0c6h,020h,0b8h,0d9h,0cfh,0cah,020h,0d3h,0b4h,0b1h	;98f6
	defb 0b6h,0deh,0afh,0c0h,0a1h,022h,03ah	;990e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9915   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;991b   GOSUB 4000
	defb 000h
l28160_fin:
;     Puse el coche en la mesa y espere. "¡Ya!" El coche salio corriendo y, cuando el gancho toco el cable, saltaron chispas y se incendio.
l28170:	defw l28170_fin,28170		;9921   28170
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0cah,020h,0bfh,0c9h,0cfh,0cfh,0a4h,0cah,0bch,0afh,0c3h,020h,05fh,0c3h,0b0h,0cch	;9925   MS$="クルマハ ソノママ、ハシッテ _テーフ゛ル_カラオチ、マト゛ノソハ゛ノ_カーテン_ニ ヒカ゛ウツッタ。_ト゛ク_ハ アワテテ ショウカキヲ ツカンタ゛。":
	defb 0deh,0d9h,05fh,0b6h,0d7h,0b5h,0c1h,0a4h,0cfh,0c4h,0deh,0c9h,0bfh,0cah,0deh,0c9h,05fh,0b6h,0b0h,0c3h,0ddh,05fh,0c6h,020h	;993d
	defb 0cbh,0b6h,0deh,0b3h,0c2h,0afh,0c0h,0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0dch,0c3h,0c3h,020h,0bch,0aeh,0b3h,0b6h	;9955
	defb 0b7h,0a6h,020h,0c2h,0b6h,0ddh,0c0h,0deh,0a1h,022h,03ah	;996d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9978   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;997e   GOSUB 4000
	defb 000h
l28170_fin:
;     El coche siguio corriendo, se cayo de la mesa y prendio la cortina de la ventana. Doc agarro el extintor a toda prisa.
l28180:	defw l28180_fin,28180		;9984   28180
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0d4h,0cah,020h,0bdh,0b8h,0deh,0c6h,0b5h,0bbh,0cfh,0afh,0c0h,0b6h,0deh,0a4h,0ceh,0ddh	;9988   MS$="ホ゛ヤハ スク゛ニオサマッタカ゛、ホントウニ ホンハ゛ンカ゛ タ゛イシ゛ョウフ゛カ シンハ゜イニナッテキタ。":
	defb 0c4h,0b3h,0c6h,020h,0ceh,0ddh,0cah,0deh,0ddh,0b6h,0deh,020h,0c0h,0deh,0b2h,0bch,0deh,0aeh,0b3h,0cch,0deh,0b6h,020h,0bch	;99a0
	defb 0ddh,0cah,0dfh,0b2h,0c6h,0c5h,0afh,0c3h,0b7h,0c0h,0a1h,022h,03ah	;99b8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;99c5   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;99cb   GOSUB 4000
	defb 000h
l28180_fin:
;     El fuego se apago enseguida, pero empieza a preocuparme lo del dia de verdad.

; ESCENA 37, Lorraine le pide que la lleve al baile (PIC40). Decir que no suma un punto malo y se salta el baile entero (DA = 1)
l28300:	defw l28300_fin,28300		;99d1   28300
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,037h	;99d5   'シーン37
	defb 000h
l28300_fin:
l28310:	defw l28310_fin,28310		;99de   28310
	defb 08bh,020h,054h,054h,0efh,011h,020h,0dah	;99e2   IF TT=0 THEN
	defb 020h,00eh,026h,070h,020h	;99ea    28710 
	defb 03ah,0a1h,020h,053h,043h,0efh,00fh,025h,03ah	;99ef   ELSE SC=37:
	defb 050h,04eh,0efh,00fh,028h,03ah	;99f8   PN=40:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;99fe   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b1h,05fh,0a6h,020h,05fh,0c9h,0afh,0b8h,05fh,0bdh,0d9h,0b5h,0c4h,0b6h,0deh,0bdh	;9a04   MS$="_ト゛ア_ヲ _ノック_スルオトカ゛スルノテ゛、_ト゛ク_カ゛ミニイッタ。":
	defb 0d9h,0c9h,0c3h,0deh,0a4h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,0d0h,0c6h,0b2h,0afh,0c0h,0a1h,022h,03ah	;9a1c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9a30   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c0h,0b2h,0cdh,0ddh,0c0h,0deh,020h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,0a4h,0b5h,0cch,0b8h,0dbh	;9a36   MS$="「タイヘンタ゛ _マーティ_、オフクロサンタ゛ソ゛!」ホ゛クタチハ アワテテ、_テ゛ロリアン_ニ _カハ゛ー_ヲ カケタ。":
	defb 0bbh,0ddh,0c0h,0deh,0bfh,0deh,021h,0a3h,0ceh,0deh,0b8h,0c0h,0c1h,0cah,020h,0b1h,0dch,0c3h,0c3h,0a4h,05fh,0c3h,0deh,0dbh	;9a4e
	defb 0d8h,0b1h,0ddh,05fh,0c6h,020h,05fh,0b6h,0cah,0deh,0b0h,05fh,0a6h,020h,0b6h,0b9h,0c0h,0a1h,022h,03ah	;9a66
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9a7a   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9a80   GOSUB 4000
	defb 000h
l28310_fin:
;     Llamaron a la puerta y Doc fue a ver.
;     "¡Ay, Marty, que es tu madre!" Tapamos el DeLorean con la funda a toda prisa.
l28320:	defw l28320_fin,28320		;9a86   28320
	defb 04dh,053h,024h,0efh,022h,0cah,0cah,0b6h,0deh,020h,0cah,0b2h,0afh,0c3h,0b7h,0c0h,0a1h,0a2h,05fh,0cfh,0b0h,0c3h,0a8h,05fh	;9a8a   MS$="ハハカ゛ ハイッテキタ。「_マーティ_、シ゛ツハ ・・・、 ト゛ヨウヒ゛ノ _タ゛ンスハ゜ーティ_ニ、アナタニサソッテホシインタ゛ケレト゛ ・・・。」ハハハ、テレクサソウニ イッタ。":
	defb 0a4h,0bch,0deh,0c2h,0cah,020h,0a5h,0a5h,0a5h,0a4h,020h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0c9h,020h,05fh,0c0h,0deh,0ddh,0bdh	;9aa2
	defb 0cah,0dfh,0b0h,0c3h,0a8h,05fh,0c6h,0a4h,0b1h,0c5h,0c0h,0c6h,0bbh,0bfh,0afh,0c3h,0ceh,0bch,0b2h,0ddh,0c0h,0deh,0b9h,0dah	;9aba
	defb 0c4h,0deh,020h,0a5h,0a5h,0a5h,0a1h,0a3h,0cah,0cah,0cah,0a4h,0c3h,0dah,0b8h,0bbh,0bfh,0b3h,0c6h,020h,0b2h,0afh,0c0h,0a1h	;9ad2
	defb 022h,03ah	;9aea
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9aec   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9af2   GOSUB 4000
	defb 000h
l28320_fin:
;     Entro mi madre. "Marty, veras... Me gustaria que me invitaras al baile del sabado...", dijo con verguenza.
l28330:	defw l28330_fin,28330		;9af8   28330
	defb 04dh,053h,024h,0efh,022h,0a2h,0c3h,0deh,0d3h,020h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,0b6h,0deh,020h,0bbh,0bfh,0afh	;9afc   MS$="「テ゛モ _シ゛ョーシ゛_カ゛ サソッタンシ゛ャナイ?」「_シ゛ョーシ゛_ ? カレハ カレナリニ_キュート_タ゛ケレト゛。・・・」オトコハ オンナヲ カラタ゛ヲハッテ マモッテクレナイト ナンテイウ":
	defb 0c0h,0ddh,0bch,0deh,0ach,0c5h,0b2h,03fh,0a3h,0a2h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,020h,03fh,020h,0b6h,0dah,0cah	;9b14
	defb 020h,0b6h,0dah,0c5h,0d8h,0c6h,05fh,0b7h,0adh,0b0h,0c4h,05fh,0c0h,0deh,0b9h,0dah,0c4h,0deh,0a1h,0a5h,0a5h,0a5h,0a3h,0b5h	;9b2c
	defb 0c4h,0bah,0cah,020h,0b5h,0ddh,0c5h,0a6h,020h,0b6h,0d7h,0c0h,0deh,0a6h,0cah,0afh,0c3h,020h,0cfh,0d3h,0afh,0c3h,0b8h,0dah	;9b44
	defb 0c5h,0b2h,0c4h,020h,0c5h,0ddh,0c3h,0b2h,0b3h,022h,03ah	;9b5c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9b67   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9b6d   GOSUB 4000
	defb 000h
l28330_fin:
;     "¿Pero no te ha invitado George?" "¿George? Si, a su manera es mono, pero..." Y va y dice que un hombre tiene que jugarse el tipo por una mujer.
l28340:	defw l28340_fin,28340		;9b73   28340
	defb 04dh,053h,024h,0efh,022h,0b6h,0c9h,0bch,0deh,0aeh,0a6h,020h,05fh,0c0h,0deh,0ddh,0bdh,05fh,0c6h,020h,0bbh,0bfh,0b3h,03fh	;9b77   MS$="カノシ゛ョヲ _タ゛ンス_ニ サソウ?":
	defb 022h,03ah	;9b8f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9b91   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;9b97   GOSUB 500:
	defb 08dh,020h,00eh,0b8h,00bh	;9b9d   GOSUB 3000
	defb 000h
l28340_fin:
;     ¿La invitas al baile?
l28350:	defw l28350_fin,28350		;9ba3   28350
	defb 08bh,020h,053h,031h,020h,0dah	;9ba7   IF S1 THEN
	defb 020h,042h,046h,0efh,042h,046h,0f1h,012h,03ah	;9bad    BF=BF+1:
	defb 044h,041h,0efh,012h,03ah	;9bb6   DA=1:
	defb 089h,020h,00eh,026h,070h	;9bbb   GOTO 28710
	defb 000h
l28350_fin:

; ESCENA 38, el ensayo con George (PIC41, el mismo dibujo que la 31)
l28500:	defw l28500_fin,28500		;9bc1   28500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,038h	;9bc5   'シーン38
	defb 000h
l28500_fin:
l28510:	defw l28510_fin,28510		;9bce   28510
	defb 053h,043h,0efh,00fh,026h,03ah	;9bd2   SC=38:
	defb 050h,04eh,0efh,00fh,029h,03ah	;9bd8   PN=41:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9bde   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0c9h,020h,05fh,0c0h,0deh,0ddh,0bdh,05fh,0c9h,0cbh,0a4h,0c1h,0c1h	;9be4   MS$="ト゛ヨウヒ゛ノ _タ゛ンス_ノヒ、チチト ハハヲ アワセルタメ 1ツシハ゛イヲ ウツコトニシタ。チチヲ セットクシテ、ケイカクヲ タテタ。":
	defb 0c4h,020h,0cah,0cah,0a6h,020h,0b1h,0dch,0beh,0d9h,0c0h,0d2h,020h,031h,0c2h,0bch,0cah,0deh,0b2h,0a6h,020h,0b3h,0c2h,0bah	;9bfc
	defb 0c4h,0c6h,0bch,0c0h,0a1h,0c1h,0c1h,0a6h,020h,0beh,0afh,0c4h,0b8h,0bch,0c3h,0a4h,0b9h,0b2h,0b6h,0b8h,0a6h,020h,0c0h,0c3h	;9c14
	defb 0c0h,0a1h,022h,03ah	;9c2c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9c30   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9c36   GOSUB 4000
	defb 000h
l28510_fin:
;     El sabado del baile ibamos a montar un poco de teatro para juntar a mis padres. Convenci a mi padre y preparamos el plan.
l28520:	defw l28520_fin,28520		;9c3c   28520
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0ddh,0d4h,020h,039h,0f5h,0c1h,0aeh,0b3h,0c4h,0deh,020h,0b6h,0c9h,0bch,0deh,0aeh,0cah	;9c40   MS$="「コンヤ 9ゆチョウト゛ カノシ゛ョハ ホ゛クニハラヲタテル。ソシテキミハ チュウシャシ゛ョウテ゛、ホ゛クト_ロレイン_カ゛ クルマノナカテ゛ アラソッテイルケ゛ンハ゛ニキテ イウンタ゛。`ソノ キタナイテヲト゛ケロ!`ッテネ。」":
	defb 020h,0ceh,0deh,0b8h,0c6h,0cah,0d7h,0a6h,0c0h,0c3h,0d9h,0a1h,0bfh,0bch,0c3h,0b7h,0d0h,0cah,020h,0c1h,0adh,0b3h,0bch,0ach	;9c58
	defb 0bch,0deh,0aeh,0b3h,0c3h,0deh,0a4h,0ceh,0deh,0b8h,0c4h,05fh,0dbh,0dah,0b2h,0ddh,05fh,0b6h,0deh,020h,0b8h,0d9h,0cfh,0c9h	;9c70
	defb 0c5h,0b6h,0c3h,0deh,020h,0b1h,0d7h,0bfh,0afh,0c3h,0b2h,0d9h,0b9h,0deh,0ddh,0cah,0deh,0c6h,0b7h,0c3h,020h,0b2h,0b3h,0ddh	;9c88
	defb 0c0h,0deh,0a1h,060h,0bfh,0c9h,020h,0b7h,0c0h,0c5h,0b2h,0c3h,0a6h,0c4h,0deh,0b9h,0dbh,021h,060h,0afh,0c3h,0c8h,0a1h,0a3h	;9ca0
	defb 022h,03ah	;9cb8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9cba   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9cc0   GOSUB 4000
	defb 000h
l28520_fin:
;     "Esta noche, a las 9 en punto, ella se enfadara conmigo. Tu vienes al aparcamiento, nos pillas discutiendo en el coche a Lorraine y a mi, y dices: "¡Quitale tus sucias manos de encima!"."
l28530:	defw l28530_fin,28530		;9cc6   28530
	defb 04dh,053h,024h,0efh,022h,0a2h,0bfh,0bch,0c3h,0a4h,0ceh,0deh,0b8h,0cah,0a4h,0b7h,0d0h,0c6h,0c5h,0b8h,0deh,0d7h,0dah,0c3h	;9cca   MS$="「ソシテ、ホ゛クハ、キミニナク゛ラレテ _タ゛ウン_スルンタ゛。」 「ウマク イクカナ。」チチハ シンハ゜イソウタ゛。 サッソク レンシュウヲ ハシ゛メタ。":
	defb 020h,05fh,0c0h,0deh,0b3h,0ddh,05fh,0bdh,0d9h,0ddh,0c0h,0deh,0a1h,0a3h,020h,0a2h,0b3h,0cfh,0b8h,020h,0b2h,0b8h,0b6h,0c5h	;9ce2
	defb 0a1h,0a3h,0c1h,0c1h,0cah,020h,0bch,0ddh,0cah,0dfh,0b2h,0bfh,0b3h,0c0h,0deh,0a1h,020h,0bbh,0afh,0bfh,0b8h,020h,0dah,0ddh	;9cfa
	defb 0bch,0adh,0b3h,0a6h,020h,0cah,0bch,0deh,0d2h,0c0h,0a1h,022h,03ah	;9d12
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9d1f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9d25   GOSUB 4000
	defb 000h
l28530_fin:
;     "Entonces me pegas y yo me caigo." "¿Tu crees que saldra bien?" Mi padre esta preocupado. Nos pusimos a ensayar.

; ESCENA 39, el sabado: la carta a Doc (PIC42)
l28700:	defw l28700_fin,28700		;9d2b   28700
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,033h,039h	;9d2f   'シーン39
	defb 000h
l28700_fin:
l28710:	defw l28710_fin,28710		;9d38   28710
	defb 050h,04eh,0efh,00fh,02ah,03ah	;9d3c   PN=42:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;9d42   GOSUB 1000:
	defb 08bh,020h,048h,045h,043h,0efh,011h,020h,0dah	;9d48   IF HEC=0 THEN
	defb 020h,04dh,053h,024h,0efh,022h,0c2h,0b2h,0c6h,020h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0c9h,0d6h,0d9h,0c6h,0c5h,0afh,0c0h,0a1h	;9d51    MS$="ツイニ ト゛ヨウヒ゛ノヨルニナッタ。_ト゛ク_ハ トケイトウカラ _ワイヤー_ヲノハ゛シシ゛ュンヒ゛ヲ オエテイル。":
	defb 05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0b6h,0d7h,020h,05fh,0dch,0b2h,0d4h,0b0h,05fh,0a6h,0c9h,0cah	;9d69
	defb 0deh,0bch,0bch,0deh,0adh,0ddh,0cbh,0deh,0a6h,020h,0b5h,0b4h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;9d81
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9d93   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9d99   GOSUB 4000
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,0c2h,0b2h,0c6h,020h,0c4h,0deh,0d6h,0b3h,0cbh,0deh,0c6h,020h,0c5h,0afh,0c0h,0a1h	;9d9e   ELSE MS$="ツイニ ト゛ヨウヒ゛ニ ナッタ。":
	defb 022h,03ah	;9db6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9db8   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9dbe   GOSUB 4000
	defb 000h
l28710_fin:
;     Por fin llego la noche del sabado. Doc ya ha tendido el cable desde la torre del reloj y lo tiene todo listo.
;     Por fin llego el sabado.
l28720:	defw l28720_fin,28720		;9dc4   28720
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0a4h,0b1h,0c9h,0bch,0deh,0afh,0b9h,0ddh,0c9h,0cbh,0c9h,0bah,0c4h,0a6h,020h	;9dc8   MS$="ホ゛クハ、アノシ゛ッケンノヒノコトヲ _ト゛ク_ニハナソウトシタカ゛、_ト゛ク_ハ キコウトシナイ。「ミライノコトヲシッテ キミノヨウナ キケンニオチルノハイヤタ゛。」ト イウノタ゛。":
	defb 05fh,0c4h,0deh,0b8h,05fh,0c6h,0cah,0c5h,0bfh,0b3h,0c4h,0bch,0c0h,0b6h,0deh,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b7h	;9de0
	defb 0bah,0b3h,0c4h,0bch,0c5h,0b2h,0a1h,0a2h,0d0h,0d7h,0b2h,0c9h,0bah,0c4h,0a6h,0bch,0afh,0c3h,020h,0b7h,0d0h,0c9h,0d6h,0b3h	;9df8
	defb 0c5h,020h,0b7h,0b9h,0ddh,0c6h,0b5h,0c1h,0d9h,0c9h,0cah,0b2h,0d4h,0c0h,0deh,0a1h,0a3h,0c4h,020h,0b2h,0b3h,0c9h,0c0h,0deh	;9e10
	defb 0a1h,022h,03ah	;9e28
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9e2b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9e31   GOSUB 4000
	defb 000h
l28720_fin:
;     Quise contarle a Doc lo que paso la noche del experimento, pero no quiere ni oirlo. "Si se cosas del futuro acabare en peligro, como tu", dice.
l28730:	defw l28730_fin,28730		;9e37   28730
	defb 04dh,053h,024h,0efh,022h,0bfh,0bah,0c3h,0deh,0a4h,0ceh,0deh,0b8h,0cah,020h,031h,0c2h,0b3h,0c9h,0c3h,0b6h,0deh,0d0h,0a6h	;9e3b   MS$="ソコテ゛、ホ゛クハ 1ツウノテカ゛ミヲカイタ":
	defb 0b6h,0b2h,0c0h,022h,03ah	;9e53
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9e58   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,060h,0bch,0ddh,0b1h,0b2h,0c5h,0d9h,020h,05fh,0c4h,0deh,0b8h,0a5h,0cch,0deh,0d7h,0b3h,0ddh,05fh	;9e5e   MS$="`シンアイナル _ト゛ク・フ゛ラウン_ヘ`":
	defb 0cdh,060h,022h,03ah	;9e76
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9e7a   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9e80   GOSUB 4000
	defb 000h
l28730_fin:
;     Asi que escribi una carta.
;     "Querido Doc Brown:
l28740:	defw l28740_fin,28740		;9e86   28740
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0b6h,0deh,020h,0d3h,0c4h,0deh,0afh,0c0h,0cbh,0c9h,0d6h,0d9h,0a4h,020h,0bah,0deh	;9e8a   MS$="ホ゛クカ゛ モト゛ッタヒノヨル、 コ゛セ゛ン 1ゆ30よコ゛ロ アナタハ _テロリスト_ニ ウタレマス。キケンカラ ミヲ マモルタメ テキセツナソチヲ トッテクタ゛サイ。 アナタノ シンユウ _マーティ_`":
	defb 0beh,0deh,0ddh,020h,031h,0f5h,033h,030h,0f6h,0bah,0deh,0dbh,020h,0b1h,0c5h,0c0h,0cah,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h	;9ea2
	defb 05fh,0c6h,020h,0b3h,0c0h,0dah,0cfh,0bdh,0a1h,0b7h,0b9h,0ddh,0b6h,0d7h,020h,0d0h,0a6h,020h,0cfh,0d3h,0d9h,0c0h,0d2h,020h	;9eba
	defb 0c3h,0b7h,0beh,0c2h,0c5h,0bfh,0c1h,0a6h,020h,0c4h,0afh,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,020h,0b1h,0c5h,0c0h,0c9h,020h	;9ed2
	defb 0bch,0ddh,0d5h,0b3h,020h,05fh,0cfh,0b0h,0c3h,0a8h,05fh,060h,022h,03ah	;9eea
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9ef8   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;9efe   GOSUB 4000
	defb 000h
l28740_fin:
;     La noche en que me fui, hacia la 1:30 de la madrugada, los terroristas te dispararan. Toma las medidas necesarias para protegerte. Tu amigo, Marty"
l28750:	defw l28750_fin,28750		;9f04   28750
	defb 04dh,053h,024h,0efh,022h,0c3h,0b6h,0deh,0d0h,0a6h,020h,0c4h,0deh,0bah,0c6h,020h,0b2h,0dah,0d9h,03fh,022h,03ah	;9f08   MS$="テカ゛ミヲ ト゛コニ イレル?":
	defb 08dh,020h,00eh,0d0h,007h	;9f1e   GOSUB 2000
	defb 000h
l28750_fin:
;     ¿Donde metes la carta?

; La carta: en el bolsillo (TE = 1) o en el buzon (TE = 2) salva a Doc; darsela en mano, no
l28760:	defw l28760_fin,28760		;9f24   28760
	defb 08ch,020h,00eh,058h,070h,03ah	;9f28   RESTORE 28760:
	defb 08dh,020h,00eh,064h,000h,03ah	;9f2e   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,062h,070h,02ch,00eh,06ch,070h,02ch,00eh,076h,070h,03ah	;9f34   ON L GOTO 28770,28780,28790:
	defb 084h,020h,032h,02ch,05fh,0ceh,0dfh,0b9h,0afh,0c4h,05fh,02ch,0c3h,0dch,0c0h,0bdh,02ch,05fh,0ceh,0dfh,0bdh,0c4h,05fh	;9f46   DATA 2,_ホ゜ケット_,テワタス,_ホ゜スト_
	defb 000h
l28760_fin:
;     Bolsillo
;     Darsela en mano
;     Buzon
l28770:	defw l28770_fin,28770		;9f5e   28770
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0bdh,0b7h,0a6h,0d0h,0cah,0b6h,0d7h,0afh	;9f62   MS$="ホ゛クハ _ト゛ク_ノスキヲミハカラッテ _ト゛ク_ノ_コート_ノ _ホ゜ケット_ニ テカ゛ミヲイレタ。":
	defb 0c3h,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,05fh,0bah,0b0h,0c4h,05fh,0c9h,020h,05fh,0ceh,0dfh,0b9h,0afh,0c4h,05fh,0c6h,020h	;9f7a
	defb 0c3h,0b6h,0deh,0d0h,0a6h,0b2h,0dah,0c0h,0a1h,022h,03ah	;9f92
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9f9d   GOSUB 2000:
	defb 054h,045h,0efh,012h,03ah	;9fa3   TE=1:
	defb 089h,020h,00eh,080h,070h	;9fa8   GOTO 28800
	defb 000h
l28770_fin:
;     Aproveche un descuido de Doc y le meti la carta en el bolsillo del abrigo.
l28780:	defw l28780_fin,28780		;9fae   28780
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a2h,0dch,0c0h,0bch,0cah,020h,0d0h,0d7h,0b2h,0c9h,020h,0c3h,0deh	;9fb2   MS$="_ト゛ク_ハ「ワタシハ ミライノ テ゛キコ゛トヲ オシエルナト イッタハス゛タ゛。」トイッテ テカ゛ミヲ ヤフ゛リステテシマッタ。":
	defb 0b7h,0bah,0deh,0c4h,0a6h,020h,0b5h,0bch,0b4h,0d9h,0c5h,0c4h,020h,0b2h,0afh,0c0h,0cah,0bdh,0deh,0c0h,0deh,0a1h,0a3h,0c4h	;9fca
	defb 0b2h,0afh,0c3h,020h,0c3h,0b6h,0deh,0d0h,0a6h,020h,0d4h,0cch,0deh,0d8h,0bdh,0c3h,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;9fe2
	defb 08dh,020h,00eh,0d0h,007h,03ah	;9ffa   GOSUB 2000:
	defb 089h,020h,00eh,080h,070h	;a000   GOTO 28800
	defb 000h
l28780_fin:
;     Doc dijo: "Te he dicho que no me cuentes lo que va a pasar", y rompio la carta y la tiro.
l28790:	defw l28790_fin,28790		;a006   28790
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b7h,0afh,0c3h,0a6h,0cah,0afh,0c3h,020h,05fh,0ceh,0dfh,0bdh,0c4h,05fh	;a00a   MS$="ホ゛クハ キッテヲハッテ _ホ゜スト_ニイレタ。":
	defb 0c6h,0b2h,0dah,0c0h,0a1h,022h,03ah	;a022
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a029   GOSUB 2000:
	defb 054h,045h,0efh,013h	;a02f   TE=2
	defb 000h
l28790_fin:
;     Le puse un sello y la eche al buzon.

; Sin haber salvado al padre, o si no se la invito, directo a la 47
l28800:	defw l28800_fin,28800		;a034   28800
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a038   GOSUB 4000:
	defb 08bh,020h,054h,054h,0efh,011h,020h,0f7h,020h,044h,041h,0efh,012h,020h,0dah	;a03e   IF TT=0 OR DA=1 THEN
	defb 020h,00eh,0f4h,079h	;a04d    31220
	defb 000h
l28800_fin:

; ESCENA 40, en el coche con Lorraine; llega Biff (PIC44). Apunta SC = 43, no 40
l29000:	defw l29000_fin,29000		;a052   29000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,030h	;a056   'シーン40
	defb 000h
l29000_fin:
l29010:	defw l29010_fin,29010		;a05f   29010
	defb 053h,043h,0efh,00fh,02bh,03ah	;a063   SC=43:
	defb 08dh,020h,00eh,02ch,001h,03ah	;a069   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,05fh,0cah,0dfh,0b0h,0c3h,0a8h,05fh,0b6h,0b2h,0bch,0deh,0aeh,0b3h,0c9h,020h,0c1h,0adh,0b3h,0bch	;a06f   MS$="_ハ゜ーティ_カイシ゛ョウノ チュウシャシ゛ョウテ゛ クルマヲトメタ。ハハハ、_シ゛ン_ノコヒ゛ンヲ トリタ゛シ、ノミタ゛シタ。":
	defb 0ach,0bch,0deh,0aeh,0b3h,0c3h,0deh,020h,0b8h,0d9h,0cfh,0a6h,0c4h,0d2h,0c0h,0a1h,0cah,0cah,0cah,0a4h,05fh,0bch,0deh,0ddh	;a087
	defb 05fh,0c9h,0bah,0cbh,0deh,0ddh,0a6h,020h,0c4h,0d8h,0c0h,0deh,0bch,0a4h,0c9h,0d0h,0c0h,0deh,0bch,0c0h,0a1h,022h,03ah	;a09f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a0b6   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a0bc   GOSUB 4000
	defb 000h
l29010_fin:
;     Aparque delante del baile. Mi madre saco una petaca de ginebra y se puso a beber.
l29020:	defw l29020_fin,29020		;a0c2   29020
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c4h,0d8h,0b1h,0b4h,0bdh,0deh,0a4h,0cah,0cah,0c4h,020h,0c1h,0aeh,0b3h	;a0c6   MS$="ホ゛クハ トリアエス゛、ハハト チョウシヲアワスタメ _シ゛ン_ヲ ノンタ゛カ゛、スク゛ニフキタ゛シテシマッタ。 ハハカ゛ コント゛ハ _タハ゛コ_ヲ フカシタ゛シタノタ゛。コレカ゛アノカタイ ハハタ゛ナンテ。・・・":
	defb 0bch,0a6h,0b1h,0dch,0bdh,0c0h,0d2h,020h,05fh,0bch,0deh,0ddh,05fh,0a6h,020h,0c9h,0ddh,0c0h,0deh,0b6h,0deh,0a4h,0bdh,0b8h	;a0de
	defb 0deh,0c6h,0cch,0b7h,0c0h,0deh,0bch,0c3h,0bch,0cfh,0afh,0c0h,0a1h,020h,0cah,0cah,0b6h,0deh,020h,0bah,0ddh,0c4h,0deh,0cah	;a0f6
	defb 020h,05fh,0c0h,0cah,0deh,0bah,05fh,0a6h,020h,0cch,0b6h,0bch,0c0h,0deh,0bch,0c0h,0c9h,0c0h,0deh,0a1h,0bah,0dah,0b6h,0deh	;a10e
	defb 0b1h,0c9h,0b6h,0c0h,0b2h,020h,0cah,0cah,0c0h,0deh,0c5h,0ddh,0c3h,0a1h,0a5h,0a5h,0a5h,022h,03ah	;a126
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a139   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a13f   GOSUB 4000
	defb 000h
l29020_fin:
;     Bebi un trago para no quedar mal, pero lo escupi enseguida. Entonces mi madre encendio un cigarrillo. ¿Esta es mi madre, la que era tan formal?
l29030:	defw l29030_fin,29030		;a145   29030
	defb 04dh,053h,024h,0efh,022h,0d4h,0b8h,0bfh,0b8h,0c9h,020h,039h,0f5h,0c6h,0c5h,0afh,0c0h,0a1h,0c1h,0c1h,0cah,020h,0cfh,0c0h	;a149   MS$="ヤクソクノ 9ゆニナッタ。チチハ マタ゛ヤッテコナイ。 ホ゛クカ゛ソワソワシテイルト、イキナリ ハハカ゛セマッテキテ _キス_サレテシマッタ。_キス_シタアト ハハハフシキ゛ナカオヲ シテイル。":
	defb 0deh,0d4h,0afh,0c3h,0bah,0c5h,0b2h,0a1h,020h,0ceh,0deh,0b8h,0b6h,0deh,0bfh,0dch,0bfh,0dch,0bch,0c3h,0b2h,0d9h,0c4h,0a4h	;a161
	defb 0b2h,0b7h,0c5h,0d8h,020h,0cah,0cah,0b6h,0deh,0beh,0cfh,0afh,0c3h,0b7h,0c3h,020h,05fh,0b7h,0bdh,05fh,0bbh,0dah,0c3h,0bch	;a179
	defb 0cfh,0afh,0c0h,0a1h,05fh,0b7h,0bdh,05fh,0bch,0c0h,0b1h,0c4h,020h,0cah,0cah,0cah,0cch,0bch,0b7h,0deh,0c5h,0b6h,0b5h,0a6h	;a191
	defb 020h,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;a1a9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a1b1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a1b7   GOSUB 4000
	defb 000h
l29030_fin:
;     Llegaron las 9, la hora acordada, y mi padre no viene. Yo estaba hecho un manojo de nervios cuando mi madre se me echo encima y me beso. Despues del beso puso una cara rara.
l29040:	defw l29040_fin,29040		;a1bd   29040
	defb 04dh,053h,024h,0efh,022h,0a2h,0b1h,0c5h,0c0h,0c4h,05fh,0b7h,0bdh,05fh,0bdh,0d9h,0c4h,020h,0b5h,0c4h,0b3h,0c4h,0c4h,020h	;a1c1   MS$="「アナタト_キス_スルト オトウトト _キス_シテイルミタイ。」":
	defb 05fh,0b7h,0bdh,05fh,0bch,0c3h,0b2h,0d9h,0d0h,0c0h,0b2h,0a1h,0a3h,022h,03ah	;a1d9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a1e8   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a1ee   GOSUB 4000
	defb 000h
l29040_fin:
;     "Besarte es como besar a mi hermano pequenio."
l29050:	defw l29050_fin,29050		;a1f4   29050
	defb 04dh,053h,024h,0efh,022h,0c0h,0deh,0dah,0b6h,0b6h,0deh,020h,0b8h,0d9h,0cfh,0c9h,05fh,0c4h,0deh,0b1h,05fh,0a6h,0b1h,0b9h	;a1f8   MS$="タ゛レカカ゛ クルマノ_ト゛ア_ヲアケタ。ヤット チチカ゛キタノカト オモッタカ゛、ソコニイルノハ _ヒ゛フ_タ゛ッタ。 _ヒ゛フ_ハ ヨッハ゜ラッテイル。":
	defb 0c0h,0a1h,0d4h,0afh,0c4h,020h,0c1h,0c1h,0b6h,0deh,0b7h,0c0h,0c9h,0b6h,0c4h,020h,0b5h,0d3h,0afh,0c0h,0b6h,0deh,0a4h,0bfh	;a210
	defb 0bah,0c6h,0b2h,0d9h,0c9h,0cah,020h,05fh,0cbh,0deh,0cch,05fh,0c0h,0deh,0afh,0c0h,0a1h,020h,05fh,0cbh,0deh,0cch,05fh,0cah	;a228
	defb 020h,0d6h,0afh,0cah,0dfh,0d7h,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;a240
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a24d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a253   GOSUB 4000
	defb 000h
l29050_fin:
;     Alguien abrio la puerta del coche. Pense que por fin era mi padre, pero era Biff. Esta borracho.
l29060:	defw l29060_fin,29060		;a259   29060
	defb 050h,04eh,0efh,00fh,02ch,03ah	;a25d   PN=44:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a263   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0b2h,0b2h,0c4h,0bah,0dbh,0c3h,0deh,020h,0b1h,0afh,0c0h,0c5h,0a1h,0cfh,0b4h,0b6h,0d7h,020h	;a269   MS$="「イイトコロテ゛ アッタナ。マエカラ オマエハ メサ゛ワリナンタ゛。」ホ゛クハ クルマノソトニツレタ゛サレ、_ヒ゛フ_ノナカマニ ツカマッテシマッタ。":
	defb 0b5h,0cfh,0b4h,0cah,020h,0d2h,0bbh,0deh,0dch,0d8h,0c5h,0ddh,0c0h,0deh,0a1h,0a3h,0ceh,0deh,0b8h,0cah,020h,0b8h,0d9h,0cfh	;a281
	defb 0c9h,0bfh,0c4h,0c6h,0c2h,0dah,0c0h,0deh,0bbh,0dah,0a4h,05fh,0cbh,0deh,0cch,05fh,0c9h,0c5h,0b6h,0cfh,0c6h,020h,0c2h,0b6h	;a299
	defb 0cfh,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a2b1
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a2bb   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a2c1   GOSUB 4000
	defb 000h
l29060_fin:
;     "¡Mira a quien tenemos aqui! Hace tiempo que te tengo ganas." Me sacaron del coche y me agarraron sus amigos.

; ESCENA 41: pelear o huir acaban igual, en el maletero; huir suma un punto malo
l29100:	defw l29100_fin,29100		;a2c7   29100
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,031h	;a2cb   'シーン41
	defb 000h
l29100_fin:
l29110:	defw l29110_fin,29110		;a2d4   29110
	defb 053h,043h,0efh,00fh,029h,03ah	;a2d8   SC=41:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0cah,0ddh,0b9h,0deh,0b7h,0bch,0d6h,0b3h,0c4h,0bdh,0d9h,0c9h,0c0h,0deh	;a2de   MS$="ホ゛クハ ハンケ゛キシヨウトスルノタ゛カ゛ 4タイ1テ゛ハ カチメハナカッタ。":
	defb 0b6h,0deh,020h,034h,0c0h,0b2h,031h,0c3h,0deh,0cah,020h,0b6h,0c1h,0d2h,0cah,0c5h,0b6h,0afh,0c0h,0a1h,022h,03ah	;a2f6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a30c   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0bfh,0dah,0c3h,0deh,0d3h,020h,0c0h,0c0h,0b6h,0b3h,03fh,022h,03ah	;a312   MS$="ソレテ゛モ タタカウ?":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a324   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;a32a   GOSUB 500:
	defb 08dh,020h,00eh,02ch,001h	;a330   GOSUB 300
	defb 000h
l29110_fin:
;     Intento defenderme, pero son cuatro contra uno: no tengo nada que hacer.
;     ¿Peleas de todos modos?
l29115:	defw l29115_fin,29115		;a336   29115
	defb 08bh,020h,053h,031h,020h,0dah	;a33a   IF S1 THEN
	defb 020h,00eh,0cah,071h,020h	;a340    29130 
	defb 03ah,0a1h,020h,00eh,0c0h,071h	;a345   ELSE 29120
	defb 000h
l29115_fin:
l29120:	defw l29120_fin,29120		;a34c   29120
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0cbh,0deh,0cch,05fh,0c6h,0c5h,0b8h,0deh,0d8h,0b6h,0b6h,0dbh,0b3h	;a350   MS$="ホ゛クハ _ヒ゛フ_ニナク゛リカカロウトシタカ゛ キ゛ャクニ_ヒ゛フ_ノナカマニナク゛ラレ クルマノ_トランク_ニ トシ゛コメラレテシマッタ。":
	defb 0c4h,0bch,0c0h,0b6h,0deh,020h,0b7h,0deh,0ach,0b8h,0c6h,05fh,0cbh,0deh,0cch,05fh,0c9h,0c5h,0b6h,0cfh,0c6h,0c5h,0b8h,0deh	;a368
	defb 0d7h,0dah,020h,0b8h,0d9h,0cfh,0c9h,05fh,0c4h,0d7h,0ddh,0b8h,05fh,0c6h,020h,0c4h,0bch,0deh,0bah,0d2h,0d7h,0dah,0c3h,0bch	;a380
	defb 0cfh,0afh,0c0h,0a1h,022h,03ah	;a398
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a39e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a3a4   GOSUB 4000:
	defb 089h,020h,00eh,010h,072h	;a3aa   GOTO 29200
	defb 000h
l29120_fin:
;     Fui a pegar a Biff, pero sus amigos me pegaron a mi y me encerraron en el maletero de un coche.
l29130:	defw l29130_fin,29130		;a3b0   29130
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bah,0dch,0b8h,0c5h,0afh,0c3h,020h,0c6h,0b9h,0deh,0c0h,0deh,0bch,0c3h	;a3b4   MS$="ホ゛クハ コワクナッテ ニケ゛タ゛シテシマッタ。ケッキョク ホ゛クモ、アノ_シ゛ョーシ゛_ノ ムスコナノタ゛。タ゛カ゛ ニケ゛ルトチュウ _ヒ゛フ_ノナカマニ ツカマッテ クルマノ _トランク_ニ トシ゛コメラレテ シマッタ。":
	defb 0bch,0cfh,0afh,0c0h,0a1h,0b9h,0afh,0b7h,0aeh,0b8h,020h,0ceh,0deh,0b8h,0d3h,0a4h,0b1h,0c9h,05fh,0bch,0deh,0aeh,0b0h,0bch	;a3cc
	defb 0deh,05fh,0c9h,020h,0d1h,0bdh,0bah,0c5h,0c9h,0c0h,0deh,0a1h,0c0h,0deh,0b6h,0deh,020h,0c6h,0b9h,0deh,0d9h,0c4h,0c1h,0adh	;a3e4
	defb 0b3h,020h,05fh,0cbh,0deh,0cch,05fh,0c9h,0c5h,0b6h,0cfh,0c6h,020h,0c2h,0b6h,0cfh,0afh,0c3h,020h,0b8h,0d9h,0cfh,0c9h,020h	;a3fc
	defb 05fh,0c4h,0d7h,0ddh,0b8h,05fh,0c6h,020h,0c4h,0bch,0deh,0bah,0d2h,0d7h,0dah,0c3h,020h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a414
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a42c   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a432   GOSUB 4000:
	defb 042h,046h,0efh,042h,046h,0f1h,012h	;a438   BF=BF+1
	defb 000h
l29130_fin:
;     Me entro miedo y eche a correr. Al fin y al cabo soy hijo de George. Pero los amigos de Biff me cogieron y me encerraron en el maletero de un coche.

; ESCENA 42, dentro del maletero, a oscuras
l29200:	defw l29200_fin,29200		;a440   29200
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,032h	;a444   'シーン42
	defb 000h
l29200_fin:
l29210:	defw l29210_fin,29210		;a44d   29210
	defb 053h,043h,0efh,00fh,02ah,03ah	;a451   SC=42:
	defb 0afh,028h,019h,02ch,00fh,024h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,096h,029h,02ch,011h,02ch,042h,046h,03ah	;a457   LINE(8,36)-(386,150),0,BF:
	defb 08dh,020h,00eh,02ch,001h,03ah	;a46d   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0d7h,0ddh,0b8h,05fh,0c9h,0bfh,0c4h,0c3h,0deh,0cah,020h,0b8h,0d9h,0cfh,0c6h,0c9h,0afh	;a473   MS$="_トランク_ノソトテ゛ハ クルマニノッテイタ コクシ゛ンタチカ゛トシ゛コメラレタホ゛クヲ タスケヨウト _トランク_ヲコシ゛アケテイル。":
	defb 0c3h,0b2h,0c0h,020h,0bah,0b8h,0bch,0deh,0ddh,0c0h,0c1h,0b6h,0deh,0c4h,0bch,0deh,0bah,0d2h,0d7h,0dah,0c0h,0ceh,0deh,0b8h	;a48b
	defb 0a6h,020h,0c0h,0bdh,0b9h,0d6h,0b3h,0c4h,020h,05fh,0c4h,0d7h,0ddh,0b8h,05fh,0a6h,0bah,0bch,0deh,0b1h,0b9h,0c3h,0b2h,0d9h	;a4a3
	defb 0a1h,022h,03ah	;a4bb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a4be   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a4c4   GOSUB 4000
	defb 000h
l29210_fin:
;     Fuera, los negros que iban en el coche intentan forzar el maletero para sacarme.

; ESCENA 43, fuera (PIC45): decir que no ayuda a su padre suma un punto malo; George tumba a Biff de todos modos
l29300:	defw l29300_fin,29300		;a4ca   29300
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,033h	;a4ce   'シーン43
	defb 000h
l29300_fin:
l29310:	defw l29310_fin,29310		;a4d7   29310
	defb 053h,043h,0efh,00fh,02bh,03ah	;a4db   SC=43:
	defb 050h,04eh,0efh,00fh,02dh,03ah	;a4e1   PN=45:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a4e7   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0d7h,0ddh,0b8h,05fh,0b6h,0deh,0b1h,0b7h,020h,0b1h,0dch,0c3h,0c3h,020h,0bfh,0c4h,0c6h	;a4ed   MS$="_トランク_カ゛アキ アワテテ ソトニテ゛ルト 5ニンノ コクシ゛ン _ミューシ゛シャン_タチカ゛イタ。 ハハカ゛シンハ゜イタ゛。 ホ゛クハ クルマヘ カケツケタ。":
	defb 0c3h,0deh,0d9h,0c4h,020h,035h,0c6h,0ddh,0c9h,020h,0bah,0b8h,0bch,0deh,0ddh,020h,05fh,0d0h,0adh,0b0h,0bch,0deh,0bch,0ach	;a505
	defb 0ddh,05fh,0c0h,0c1h,0b6h,0deh,0b2h,0c0h,0a1h,020h,0cah,0cah,0b6h,0deh,0bch,0ddh,0cah,0dfh,0b2h,0c0h,0deh,0a1h,020h,0ceh	;a51d
	defb 0deh,0b8h,0cah,020h,0b8h,0d9h,0cfh,0cdh,020h,0b6h,0b9h,0c2h,0b9h,0c0h,0a1h,022h,03ah	;a535
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a546   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a54c   GOSUB 4000
	defb 000h
l29310_fin:
;     Se abrio el maletero y sali corriendo. Eran cinco musicos negros. Me preocupa mi madre. Corri hacia el coche.
l29320:	defw l29320_fin,29320		;a552   29320
	defb 04dh,053h,024h,0efh,022h,0bfh,0bah,0c6h,0cah,020h,0c1h,0c1h,0b6h,0deh,05fh,0cbh,0deh,0cch,05fh,0c6h,020h,0c8h,0bch,0deh	;a556   MS$="ソコニハ チチカ゛_ヒ゛フ_ニ ネシ゛リアケ゛ラレテイル スカ゛タカ゛ アッタ。":
	defb 0d8h,0b1h,0b9h,0deh,0d7h,0dah,0c3h,0b2h,0d9h,020h,0bdh,0b6h,0deh,0c0h,0b6h,0deh,020h,0b1h,0afh,0c0h,0a1h,022h,03ah	;a56e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a585   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0c1h,0c1h,0a6h,020h,0c0h,0bdh,0b9h,0d9h,03fh,022h,03ah	;a58b   MS$="チチヲ タスケル?":
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a59b   GOSUB 2000:
	defb 08dh,020h,00eh,0f4h,001h,03ah	;a5a1   GOSUB 500:
	defb 08dh,020h,00eh,0b8h,00bh	;a5a7   GOSUB 3000
	defb 000h
l29320_fin:
;     Alli estaba mi padre, con Biff retorciendole el brazo.
;     ¿Ayudas a tu padre?
l29325:	defw l29325_fin,29325		;a5ad   29325
	defb 08bh,020h,053h,031h,020h,0dah	;a5b1   IF S1 THEN
	defb 020h,042h,046h,0efh,042h,046h,0f1h,012h	;a5b7    BF=BF+1
	defb 000h
l29325_fin:
l29330:	defw l29330_fin,29330		;a5c0   29330
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0c4h,0b7h,020h,0c1h,0c1h,0cah,0bah,0cch,0deh,0bch,0a6h,020h,0c6h,0b7h,0deh,0d8h,0bch	;a5c4   MS$="ソノトキ チチハコフ゛シヲ ニキ゛リシメ、_ヒ゛フ_ヲ _ノックアウト_シタ! ホ゛クハウレシクナッテシマッタ。ホ゛クハ、モウタ゛イシ゛ョウフ゛タ゛トオモイ シャシンヲミタ。":
	defb 0d2h,0a4h,05fh,0cbh,0deh,0cch,05fh,0a6h,020h,05fh,0c9h,0afh,0b8h,0b1h,0b3h,0c4h,05fh,0bch,0c0h,021h,020h,0ceh,0deh,0b8h	;a5dc
	defb 0cah,0b3h,0dah,0bch,0b8h,0c5h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,0ceh,0deh,0b8h,0cah,0a4h,0d3h,0b3h,0c0h,0deh,0b2h,0bch	;a5f4
	defb 0deh,0aeh,0b3h,0cch,0deh,0c0h,0deh,0c4h,0b5h,0d3h,0b2h,020h,0bch,0ach,0bch,0ddh,0a6h,0d0h,0c0h,0a1h,022h,03ah	;a60c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a622   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a628   GOSUB 4000
	defb 000h
l29330_fin:
;     Entonces mi padre cerro el punio y ¡dejo K. O. a Biff! Que alegria me dio. Pense que ya estaba todo arreglado y mire la foto.
l29340:	defw l29340_fin,29340		;a62e   29340
	defb 04dh,053h,024h,0efh,022h,0bch,0b6h,0bch,0a4h,0bfh,0bah,0c6h,0cah,020h,0cfh,0c0h,0deh,0ceh,0deh,0b8h,020h,0cbh,0c4h,0d8h	;a632   MS$="シカシ、ソコニハ マタ゛ホ゛ク ヒトリシカ ウツッテイナカッタ。「ソウカ _タ゛ンスハ゜ーティ_テ゛ _キス_ヲシナクチャイケナインタ゛!」":
	defb 0bch,0b6h,020h,0b3h,0c2h,0afh,0c3h,0b2h,0c5h,0b6h,0afh,0c0h,0a1h,0a2h,0bfh,0b3h,0b6h,020h,05fh,0c0h,0deh,0ddh,0bdh,0cah	;a64a
	defb 0dfh,0b0h,0c3h,0a8h,05fh,0c3h,0deh,020h,05fh,0b7h,0bdh,05fh,0a6h,0bch,0c5h,0b8h,0c1h,0ach,0b2h,0b9h,0c5h,0b2h,0ddh,0c0h	;a662
	defb 0deh,021h,0a3h,022h,03ah	;a67a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a67f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a685   GOSUB 4000
	defb 000h
l29340_fin:
;     Pero en la foto sigo saliendo yo solo. "¡Claro, tienen que besarse en el baile!"
l29360:	defw l29360_fin,29360		;a68b   29360
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b6h,0b4h,0dbh,0b3h,0c4h,0bdh,0d9h,020h,05fh,0d0h,0adh,0b0h,0bch,0deh	;a68f   MS$="ホ゛クハ カエロウトスル _ミューシ゛シャン_タチヲ ヒキトメ モウイチト゛ エンソウスルヨウタノンタ゛。「サッキ キミヲ_トランク_カラタ゛ストキ _キ゛ター_ノヤツカ゛テヲキッチマッタンタ゛。」":
	defb 0bch,0ach,0ddh,05fh,0c0h,0c1h,0a6h,020h,0cbh,0b7h,0c4h,0d2h,020h,0d3h,0b3h,0b2h,0c1h,0c4h,0deh,020h,0b4h,0ddh,0bfh,0b3h	;a6a7
	defb 0bdh,0d9h,0d6h,0b3h,0c0h,0c9h,0ddh,0c0h,0deh,0a1h,0a2h,0bbh,0afh,0b7h,020h,0b7h,0d0h,0a6h,05fh,0c4h,0d7h,0ddh,0b8h,05fh	;a6bf
	defb 0b6h,0d7h,0c0h,0deh,0bdh,0c4h,0b7h,020h,05fh,0b7h,0deh,0c0h,0b0h,05fh,0c9h,0d4h,0c2h,0b6h,0deh,0c3h,0a6h,0b7h,0afh,0c1h	;a6d7
	defb 0cfh,0afh,0c0h,0ddh,0c0h,0deh,0a1h,0a3h,022h,03ah	;a6ef
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a6f9   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a6ff   GOSUB 4000
	defb 000h
l29360_fin:
;     Los musicos se marchaban y les pedi que tocaran otra vez. "Al sacarte del maletero, el de la guitarra se ha cortado la mano."
l29370:	defw l29370_fin,29370		;a705   29370
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bch,0deh,0bch,0ddh,0a6h,0d3h,0afh,0c3h,020h,0b2h,0afh,0c0h,020h,0a2h	;a709   MS$="ホ゛クハ シ゛シンヲモッテ イッタ 「_キ゛ター_ナラ ホ゛クカ゛ヒクヨ。」":
	defb 05fh,0b7h,0deh,0c0h,0b0h,05fh,0c5h,0d7h,020h,0ceh,0deh,0b8h,0b6h,0deh,0cbh,0b8h,0d6h,0a1h,0a3h,022h,03ah	;a721
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a736   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a73c   GOSUB 4000:
	defb 08dh,020h,00eh,0b8h,00bh	;a742   GOSUB 3000
	defb 000h
l29370_fin:
;     Dije, muy seguro: "Si es la guitarra, la toco yo".

; ESCENA 44, la guitarra (PIC46). Con mas de dos puntos malos, Marty desaparece (final 4)
l29500:	defw l29500_fin,29500		;a748   29500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,034h	;a74c   'シーン44
	defb 000h
l29500_fin:
l29510:	defw l29510_fin,29510		;a755   29510
	defb 053h,043h,0efh,00fh,02ch,03ah	;a759   SC=44:
	defb 050h,04eh,0efh,00fh,02eh,03ah	;a75f   PN=46:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a765   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b6h,0b2h,0bch,0deh,0aeh,0b3h,0c3h,0deh,0cah,020h,0d3h,0b3h,0b2h,0c1h,0c4h,0deh,020h,05fh,0c0h	;a76b   MS$="カイシ゛ョウテ゛ハ モウイチト゛ _タ゛ンス_カ゛ハシ゛マッタ。エンソウハ ホ゛クト_スターライタース゛_タ゛。":
	defb 0deh,0ddh,0bdh,05fh,0b6h,0deh,0cah,0bch,0deh,0cfh,0afh,0c0h,0a1h,0b4h,0ddh,0bfh,0b3h,0cah,020h,0ceh,0deh,0b8h,0c4h,05fh	;a783
	defb 0bdh,0c0h,0b0h,0d7h,0b2h,0c0h,0b0h,0bdh,0deh,05fh,0c0h,0deh,0a1h,022h,03ah	;a79b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a7aa   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;a7b0   GOSUB 4000
	defb 000h
l29510_fin:
;     En la sala volvio a empezar el baile. Tocamos los Starlighters y yo.
l29515:	defw l29515_fin,29515		;a7b6   29515
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0b7h,0deh,0c0h,0b0h,05fh,0a6h,020h,0c2h,0b6h,0d0h,020h,05fh,0d8h	;a7ba   MS$="ホ゛クハ _キ゛ター_ヲ ツカミ _リート゛_ヲ トッタ。シカシ 、シタ゛イニ ミキ゛テカ゛ ツカエナクナッタ。":
	defb 0b0h,0c4h,0deh,05fh,0a6h,020h,0c4h,0afh,0c0h,0a1h,0bch,0b6h,0bch,020h,0a4h,0bch,0c0h,0deh,0b2h,0c6h,020h,0d0h,0b7h,0deh	;a7d2
	defb 0c3h,0b6h,0deh,020h,0c2h,0b6h,0b4h,0c5h,0b8h,0c5h,0afh,0c0h,0a1h,022h,03ah	;a7ea
	defb 08dh,020h,00eh,0d0h,007h	;a7f9   GOSUB 2000
	defb 000h
l29515_fin:
;     Cogi la guitarra y me puse a tocar la solista, pero poco a poco dejo de responderme la mano derecha.
l29520:	defw l29520_fin,29520		;a7ff   29520
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;a803   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;a80a   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,0aah,073h,02ch,00eh,070h,017h,02ch,00eh,072h,074h,02ch,00eh,0d6h,074h,02ch,00eh,070h	;a810   ON L GOSUB 29610,6000,29810,29910,6000,6000,6000,6000,6000,6000,6000,5000
	defb 017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h	;a828
	defb 017h,02ch,00eh,088h,013h	;a840
	defb 000h
l29520_fin:
l29530:	defw l29530_fin,29530		;a846   29530
	defb 089h,020h,020h,00eh,050h,073h	;a84a   GOTO  29520
	defb 000h
l29530_fin:
l29570:	defw l29570_fin,29570		;a851   29570
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bch,0deh,0cch,0deh,0ddh,0c9h,020h,0b2h,0bch,0b7h,0b6h,0deh,020h,0c4h	;a855   MS$="ホ゛クハ シ゛フ゛ンノ イシキカ゛ トオノクノヲ カンシ゛タ。":
	defb 0b5h,0c9h,0b8h,0c9h,0a6h,020h,0b6h,0ddh,0bch,0deh,0c0h,0a1h,022h,03ah	;a86d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a87b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a881   GOSUB 4000:
	defb 089h,020h,020h,00eh,002h,08fh	;a887   GOTO  36610
	defb 000h
l29570_fin:
;     Senti que perdia el sentido.

; Mirar la mano, la foto o a los padres; hablar
l29610:	defw l29610_fin,29610		;a88e   29610
	defb 08ch,020h,020h,00eh,0aah,073h,03ah	;a892   RESTORE  29610:
	defb 084h,020h,032h,02ch,0c3h,02ch,0bch,0ach,0bch,0ddh,02ch,0d8h,0aeh,0b3h,0bch,0ddh	;a899   DATA 2,テ,シャシン,リョウシン
	defb 000h
l29610_fin:
;     Mano
;     Foto
;     Mis padres
l29620:	defw l29620_fin,29620		;a8aa   29620
	defb 08dh,020h,00eh,064h,000h,03ah	;a8ae   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,0beh,073h,02ch,00eh,0c8h,073h,02ch,00eh,0d2h,073h	;a8b4   ON L GOTO  29630,29640,29650
	defb 000h
l29620_fin:
l29630:	defw l29630_fin,29630		;a8c7   29630
	defb 04dh,053h,024h,0efh,022h,0c5h,0ddh,0c4h,0b2h,0b3h,0bah,0c4h,0c0h,0deh,021h,020h,0ceh,0deh,0b8h,0c9h,020h,0d0h,0b7h,0deh	;a8cb   MS$="ナントイウコトタ゛! ホ゛クノ ミキ゛テカ゛ スケテミエル!":
	defb 0c3h,0b6h,0deh,020h,0bdh,0b9h,0c3h,0d0h,0b4h,0d9h,021h,022h,03ah	;a8e3
	defb 089h,020h,00eh,0d0h,007h	;a8f0   GOTO 2000
	defb 000h
l29630_fin:
;     ¡No puede ser! ¡La mano derecha se me transparenta!
l29640:	defw l29640_fin,29640		;a8f6   29640
	defb 04dh,053h,024h,0efh,022h,0b1h,0c6h,0d3h,020h,0b1h,0c8h,0d3h,020h,0b7h,0b4h,0c3h,0a4h,0ceh,0deh,0b8h,0bch,0deh,0bch,0ddh	;a8fa   MS$="アニモ アネモ キエテ、ホ゛クシ゛シンモ スカ゛タカ゛ キエカカッテイル":
	defb 0d3h,020h,0bdh,0b6h,0deh,0c0h,0b6h,0deh,020h,0b7h,0b4h,0b6h,0b6h,0afh,0c3h,0b2h,0d9h,022h,03ah	;a912
	defb 089h,020h,00eh,0d0h,007h	;a925   GOTO 2000
	defb 000h
l29640_fin:
;     Mi hermano y mi hermana ya no estan, y yo tambien estoy desapareciendo.
l29650:	defw l29650_fin,29650		;a92b   29650
	defb 04dh,053h,024h,0efh,022h,05fh,0c0h,0deh,0ddh,0bdh,05fh,0a6h,020h,0b5h,0c4h,0deh,0afh,0c3h,0b2h,0c0h,0c1h,0c1h,0cah,0a4h	;a92f   MS$="_タ゛ンス_ヲ オト゛ッテイタチチハ、ヘ゛ツノオトコニ オシノケラレテシマッタ。":
	defb 0cdh,0deh,0c2h,0c9h,0b5h,0c4h,0bah,0c6h,020h,0b5h,0bch,0c9h,0b9h,0d7h,0dah,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;a947
	defb 089h,020h,00eh,0d0h,007h	;a95e   GOTO 2000
	defb 000h
l29650_fin:
;     Mi padre estaba bailando, pero otro chico lo ha apartado de un empujon.
l29810:	defw l29810_fin,29810		;a964   29810
	defb 04dh,053h,024h,0efh,022h,0a2h,0c0h,0deh,0b2h,0bch,0deh,0aeh,0b3h,0cch,0deh,0b6h,03fh,0a3h,05fh,0cbh,0dfh,0b1h,0c6h,0bdh	;a968   MS$="「タ゛イシ゛ョウフ゛カ?」_ヒ゜アニスト_カ゛ シンハ゜イソウニ イウカ゛ ヘンシ゛モテ゛キナイ。":
	defb 0c4h,05fh,0b6h,0deh,020h,0bch,0ddh,0cah,0dfh,0b2h,0bfh,0b3h,0c6h,020h,0b2h,0b3h,0b6h,0deh,020h,0cdh,0ddh,0bch,0deh,0d3h	;a980
	defb 0c3h,0deh,0b7h,0c5h,0b2h,0a1h,022h,03ah	;a998
	defb 089h,020h,00eh,0d0h,007h	;a9a0   GOTO 2000
	defb 000h
l29810_fin:
;     "¿Estas bien?", me pregunta preocupado el pianista, pero no puedo ni contestar.

; Decir "¡George!": es lo que hace seguir la escena
l29910:	defw l29910_fin,29910		;a9a6   29910
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh,05fh,021h,0a3h,0ceh,0deh,0b8h,0cah,020h,0bbh,0b9h,0ceh	;a9aa   MS$="「_シ゛ョーシ゛_!」ホ゛クハ サケホ゛ウトシタカ゛ コエカ゛テ゛ナイ":
	defb 0deh,0b3h,0c4h,0bch,0c0h,0b6h,0deh,020h,0bah,0b4h,0b6h,0deh,0c3h,0deh,0c5h,0b2h,022h,03ah	;a9c2
	defb 08dh,020h,00eh,0d0h,007h,03ah	;a9d4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;a9da   GOSUB 4000:
	defb 08bh,020h,042h,046h,0eeh,013h,020h,0dah	;a9e0   IF BF>2 THEN
	defb 00eh,082h,073h	;a9e8   29570
	defb 000h
l29910_fin:
;     "¡George!", quise gritar, pero no me sale la voz.

; El beso (PIC47)
l30700:	defw l30700_fin,30700		;a9ec   30700
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;a9f0   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,02fh,03ah	;a9f6   PN=47:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;a9fc   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0b6h,0deh,0bch,0b6h,0bch,020h,0c4h,0c2h,0beh,0deh,0ddh,020h,0b6h,0d7h,0c0h,0deh,0c9h,0c5h,0b6h	;aa02   MS$="カ゛シカシ トツセ゛ン カラタ゛ノナカヲ_エネルキ゛ー_カ゛ カケヌケタ。ホ゛クハ イキカエッタノタ゛。チチカ゛ハハヲヒキヨセ _キス_ヲシテイタ。":
	defb 0a6h,05fh,0b4h,0c8h,0d9h,0b7h,0deh,0b0h,05fh,0b6h,0deh,020h,0b6h,0b9h,0c7h,0b9h,0c0h,0a1h,0ceh,0deh,0b8h,0cah,020h,0b2h	;aa1a
	defb 0b7h,0b6h,0b4h,0afh,0c0h,0c9h,0c0h,0deh,0a1h,0c1h,0c1h,0b6h,0deh,0cah,0cah,0a6h,0cbh,0b7h,0d6h,0beh,020h,05fh,0b7h,0bdh	;aa32
	defb 05fh,0a6h,0bch,0c3h,0b2h,0c0h,0a1h,022h,03ah	;aa4a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aa53   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aa59   GOSUB 4000
	defb 000h
l30700_fin:
;     Pero de repente me recorrio el cuerpo una corriente de energia. Habia vuelto a la vida. Mi padre habia abrazado a mi madre y la estaba besando.
l30710:	defw l30710_fin,30710		;aa5f   30710
	defb 04dh,053h,024h,0efh,022h,0bch,0ach,0bch,0ddh,0c6h,0cah,020h,0b7h,0b4h,0c0h,0cah,0bdh,0deh,0c9h,020h,0b1h,0c6h,0d3h,0b1h	;aa63   MS$="シャシンニハ キエタハス゛ノ アニモアネモ ソシテシ゛フ゛ンモ ウツッテイル。":
	defb 0c8h,0d3h,020h,0bfh,0bch,0c3h,0bch,0deh,0cch,0deh,0ddh,0d3h,020h,0b3h,0c2h,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;aa7b
	defb 08dh,020h,00eh,0d0h,007h	;aa91   GOSUB 2000
	defb 000h
l30710_fin:
;     En la foto salen otra vez mi hermano, mi hermana y yo.
l30720:	defw l30720_fin,30720		;aa97   30720
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bch,0deh,0bch,0ddh,0a6h,0d3h,0afh,0c3h,020h,05fh,0d8h,0b0h,0c4h,0deh	;aa9b   MS$="ホ゛クハ シ゛シンヲモッテ _リート゛_ヲトリ 1キョクヒキオエタ。":
	defb 05fh,0a6h,0c4h,0d8h,020h,031h,0b7h,0aeh,0b8h,0cbh,0b7h,0b5h,0b4h,0c0h,0a1h,022h,03ah	;aab3
	defb 08dh,020h,00eh,0d0h,007h,03ah	;aac4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;aaca   GOSUB 4000
	defb 000h
l30720_fin:
;     Toque la solista muy seguro y termine la cancion.

; ESCENA 45, ¿otra cancion? (PIC49). Decir que no se salta la despedida; nada mas
l31000:	defw l31000_fin,31000		;aad0   31000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,035h	;aad4   'シーン45
	defb 000h
l31000_fin:
l31010:	defw l31010_fin,31010		;aadd   31010
	defb 053h,043h,0efh,00fh,02dh,03ah	;aae1   SC=45:
	defb 04dh,053h,024h,0efh,022h,05fh,0cah,0deh,0ddh,0c4h,0deh,05fh,0c9h,020h,05fh,0d8h,0b0h,0c0h,0deh,0b0h,05fh,0b6h,0deh,020h	;aae7   MS$="_ハ゛ント゛_ノ _リータ゛ー_カ゛ ヤッテキテ モウ1キョク ヤッテクレナイカトイウ":
	defb 0d4h,0afh,0c3h,0b7h,0c3h,020h,0d3h,0b3h,031h,0b7h,0aeh,0b8h,020h,0d4h,0afh,0c3h,0b8h,0dah,0c5h,0b2h,0b6h,0c4h,0b2h,0b3h	;aaff
	defb 022h,03ah	;ab17
	defb 08dh,020h,00eh,0d0h,007h	;ab19   GOSUB 2000
	defb 000h
l31010_fin:
;     El lider del grupo me pide que toque otra.
l31015:	defw l31015_fin,31015		;ab1f   31015
	defb 08dh,020h,00eh,0f4h,001h,03ah	;ab23   GOSUB 500:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;ab29   GOSUB 3000:
	defb 08bh,020h,053h,031h,020h,0dah	;ab2f   IF S1 THEN
	defb 020h,00eh,040h,079h	;ab35    31040
	defb 000h
l31015_fin:
l31020:	defw l31020_fin,31020		;ab3a   31020
	defb 050h,04eh,0efh,00fh,031h,03ah	;ab3e   PN=49:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;ab44   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0b6h,0ddh,0cah,020h,0b7h,0c6h,0c5h,0d9h,0b6h,0deh,0a4h,0d8h,0aeh,0b3h,0bch,0ddh,0c9h	;ab4a   MS$="シ゛カンハ キニナルカ゛、リョウシンノタメ 1キョクヤリタカッタ。スク゛サマ ヒトリ ヒトリニ シシ゛ヲアタエタ。":
	defb 0c0h,0d2h,020h,031h,0b7h,0aeh,0b8h,0d4h,0d8h,0c0h,0b6h,0afh,0c0h,0a1h,0bdh,0b8h,0deh,0bbh,0cfh,020h,0cbh,0c4h,0d8h,020h	;ab62
	defb 0cbh,0c4h,0d8h,0c6h,020h,0bch,0bch,0deh,0a6h,0b1h,0c0h,0b4h,0c0h,0a1h,022h,03ah	;ab7a
	defb 08dh,020h,00eh,0d0h,007h	;ab8a   GOSUB 2000
	defb 000h
l31020_fin:
;     No me sobra el tiempo, pero queria tocar una mas por mis padres. Les di instrucciones uno por uno.
l31030:	defw l31030_fin,31030		;ab90   31030
	defb 04dh,053h,024h,0efh,022h,0bfh,0bch,0c3h,020h,0ceh,0deh,0b8h,0cah,0cbh,0b7h,0cah,0bch,0deh,0d2h,0c0h,020h,05fh,0dbh,0afh	;ab94   MS$="ソシテ ホ゛クハヒキハシ゛メタ _ロック_ヲ `_シ゛ョニー・_B_・ク゛ット゛_`ヲ。":
	defb 0b8h,05fh,0a6h,020h,060h,05fh,0bch,0deh,0aeh,0c6h,0b0h,0a5h,05fh,042h,05fh,0a5h,0b8h,0deh,0afh,0c4h,0deh,05fh,060h,0a6h	;abac
	defb 0a1h,022h,03ah	;abc4
	defb 08dh,020h,00eh,0d0h,007h,03ah	;abc7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;abcd   GOSUB 4000:
	defb 089h,020h,00eh,086h,079h	;abd3   GOTO 31110
	defb 000h
l31030_fin:
;     Y empece a tocar rock: "Johnny B. Goode".
l31040:	defw l31040_fin,31040		;abd9   31040
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c4h,0deh,0b3h,0bch,0c3h,0d3h,020h,0b2h,0bfh,0b8h,0deh,0d6h,0b3h,0bch	;abdd   MS$="ホ゛クハ ト゛ウシテモ イソク゛ヨウシ゛カ゛アルカラト エンソウヲ コトワッタ":
	defb 0deh,0b6h,0deh,0b1h,0d9h,0b6h,0d7h,0c4h,020h,0b4h,0ddh,0bfh,0b3h,0a6h,020h,0bah,0c4h,0dch,0afh,0c0h,022h,03ah	;abf5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ac0b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;ac11   GOSUB 4000:
	defb 089h,020h,00eh,0f4h,079h	;ac17   GOTO 31220
	defb 000h
l31040_fin:
;     Les dije que no, que tenia algo muy urgente que hacer.

; ESCENA 46, la despedida de los padres (PIC50)
l31100:	defw l31100_fin,31100		;ac1d   31100
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,036h	;ac21   'シーン46
	defb 000h
l31100_fin:
l31110:	defw l31110_fin,31110		;ac2a   31110
	defb 053h,043h,0efh,00fh,02eh,03ah	;ac2e   SC=46:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;ac34   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,032h,03ah	;ac3a   PN=50:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;ac40   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0cch,0deh,0c0h,0b2h,0c9h,0d6h,0bah,0c3h,0deh,020h,0c1h,0c1h,0cah,020h,0cah,0cah,0c4h,0c4h,0d3h	;ac46   MS$="フ゛タイノヨコテ゛ チチハ ハハトトモニ ホ゛クニアイニキタ":
	defb 0c6h,020h,0ceh,0deh,0b8h,0c6h,0b1h,0b2h,0c6h,0b7h,0c0h,022h,03ah	;ac5e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ac6b   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;ac71   GOSUB 4000
	defb 000h
l31110_fin:
;     Junto al escenario, mis padres vinieron a verme.
l31130:	defw l31130_fin,31130		;ac77   31130
	defb 04dh,053h,024h,0efh,022h,0a2h,0b1h,0d8h,0b6h,0deh,0c4h,0b3h,0a1h,0a3h,0c4h,0c1h,0c1h,020h,0a2h,0dah,0b2h,0a6h,0b2h,0b3h	;ac7b   MS$="「アリカ゛トウ。」トチチ 「レイヲイウノハ ホ゛クノホウタ゛ヨ。」コレテ゛ フタリハ ハナレルコトハナイタ゛ロウ。ホ゛クハ フタリニ サヨナラヲツケ゛タ。":
	defb 0c9h,0cah,020h,0ceh,0deh,0b8h,0c9h,0ceh,0b3h,0c0h,0deh,0d6h,0a1h,0a3h,0bah,0dah,0c3h,0deh,020h,0cch,0c0h,0d8h,0cah,020h	;ac93
	defb 0cah,0c5h,0dah,0d9h,0bah,0c4h,0cah,0c5h,0b2h,0c0h,0deh,0dbh,0b3h,0a1h,0ceh,0deh,0b8h,0cah,020h,0cch,0c0h,0d8h,0c6h,020h	;acab
	defb 0bbh,0d6h,0c5h,0d7h,0a6h,0c2h,0b9h,0deh,0c0h,0a1h,022h,03ah	;acc3
	defb 08dh,020h,00eh,0d0h,007h,03ah	;accf   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;acd5   GOSUB 4000
	defb 000h
l31130_fin:
;     "Gracias", dijo mi padre. "Gracias a vosotros." Ahora ya no se separaran. Me despedi de los dos.
l31140:	defw l31140_fin,31140		;acdb   31140
	defb 04dh,053h,024h,0efh,022h,0d0h,0d7h,0b2h,0c6h,020h,0b6h,0b4h,0d9h,0cfh,0b4h,0c6h,020h,0b7h,0b6h,0deh,0b4h,0c5h,0b9h,0d8h	;acdf   MS$="ミライニ カエルマエニ キカ゛エナケリャイケナイ。 コンナカッコウテ゛1985めニカエルノハ マッヒ゜ラタ゛。":
	defb 0ach,0b2h,0b9h,0c5h,0b2h,0a1h,020h,0bah,0ddh,0c5h,0b6h,0afh,0bah,0b3h,0c3h,0deh,031h,039h,038h,035h,0f2h,0c6h,0b6h,0b4h	;acf7
	defb 0d9h,0c9h,0cah,020h,0cfh,0afh,0cbh,0dfh,0d7h,0c0h,0deh,0a1h,022h,03ah	;ad0f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ad1d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;ad23   GOSUB 4000
	defb 000h
l31140_fin:
;     Antes de volver al futuro tengo que cambiarme de ropa. Ni loco vuelvo a 1985 con estas pintas.

; ESCENA 47, delante de la torre (PIC51). Con el conversor, a la 50
l31200:	defw l31200_fin,31200		;ad29   31200
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,037h	;ad2d   'シーン47
	defb 000h
l31200_fin:
l31220:	defw l31220_fin,31220		;ad36   31220
	defb 08bh,020h,048h,045h,043h,020h,0dah	;ad3a   IF HEC THEN
	defb 020h,00eh,048h,085h,020h	;ad41    34120 
	defb 03ah,0a1h,020h,08dh,020h,00eh,0b8h,00bh,03ah	;ad46   ELSE GOSUB 3000:
	defb 053h,043h,0efh,00fh,02fh,03ah	;ad4f   SC=47:
	defb 050h,04eh,0efh,00fh,033h,03ah	;ad55   PN=51:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;ad5b   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0c4h,0b9h,0b2h,0c4h,0b3h,0c9h,0cfh,0b4h,0c3h,0deh,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0cfh	;ad61   MS$="トケイトウノマエテ゛ _ト゛ク_ハ マッテイタ。「スク゛ニ シタクヲシナサイ。」 ト_ト゛ク_ハイッタ。ステ゛ニ クロクモカ゛タチコメ、ライメイカ゛トト゛ロイテイル。 _ト゛ク_ハ、 ワスレモノカ゛ナイカ シラヘ゛テイル。":
	defb 0afh,0c3h,0b2h,0c0h,0a1h,0a2h,0bdh,0b8h,0deh,0c6h,020h,0bch,0c0h,0b8h,0a6h,0bch,0c5h,0bbh,0b2h,0a1h,0a3h,020h,0c4h,05fh	;ad79
	defb 0c4h,0deh,0b8h,05fh,0cah,0b2h,0afh,0c0h,0a1h,0bdh,0c3h,0deh,0c6h,020h,0b8h,0dbh,0b8h,0d3h,0b6h,0deh,0c0h,0c1h,0bah,0d2h	;ad91
	defb 0a4h,0d7h,0b2h,0d2h,0b2h,0b6h,0deh,0c4h,0c4h,0deh,0dbh,0b2h,0c3h,0b2h,0d9h,0a1h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a4h	;ada9
	defb 020h,0dch,0bdh,0dah,0d3h,0c9h,0b6h,0deh,0c5h,0b2h,0b6h,020h,0bch,0d7h,0cdh,0deh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;adc1
	defb 08dh,020h,00eh,0d0h,007h,03ah	;add7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;addd   GOSUB 4000
	defb 000h
l31220_fin:
;     Doc me esperaba delante de la torre. "Preparate, corre." El cielo esta negro y no paran los truenos. Doc comprueba que no se me olvide nada.

; Si la carta esta en el bolsillo, Doc la encuentra y la rompe; TE sigue valiendo 1
l31230:	defw l31230_fin,31230		;ade3   31230
	defb 08bh,020h,054h,045h,0efh,011h,020h,0dah	;ade7   IF TE=0 THEN
	defb 020h,00eh,01ch,07ah	;adef    31260
	defb 000h
l31230_fin:
l31235:	defw l31235_fin,31235		;adf4   31235
	defb 08bh,020h,054h,045h,0efh,013h,020h,0dah	;adf8   IF TE=2 THEN
	defb 020h,00eh,01ch,07ah	;ae00    31260
	defb 000h
l31235_fin:
l31240:	defw l31240_fin,31240		;ae05   31240
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0c4h,0b7h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0ceh,0deh,0b8h,0c9h,0c3h,0b6h,0deh	;ae09   MS$="ソノトキ _ト゛ク_ハ ホ゛クノテカ゛ミヲ ミツケテシマッタ。":
	defb 0d0h,0a6h,020h,0d0h,0c2h,0b9h,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;ae21
	defb 08dh,020h,00eh,0d0h,007h	;ae2f   GOSUB 2000
	defb 000h
l31240_fin:
;     Entonces Doc encontro mi carta.
l31250:	defw l31250_fin,31250		;ae35   31250
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0dah,0cah,0a4h,0d0h,0d7h,0b2h,0c6h,0b6h,0ddh,0bdh,0d9h,020h,0c3h,0b6h,0deh,0d0h,0c0h	;ae39   MS$="「コレハ、ミライニカンスル テカ゛ミタ゛ロウ。 ワタシハ ミライヲ シラナイホウカ゛ イインタ゛。」トイッテ、_ト゛ク_ハ テカ゛ミヲヤフ゛ッテシマッタ。":
	defb 0deh,0dbh,0b3h,0a1h,020h,0dch,0c0h,0bch,0cah,020h,0d0h,0d7h,0b2h,0a6h,020h,0bch,0d7h,0c5h,0b2h,0ceh,0b3h,0b6h,0deh,020h	;ae51
	defb 0b2h,0b2h,0ddh,0c0h,0deh,0a1h,0a3h,0c4h,0b2h,0afh,0c3h,0a4h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c3h,0b6h,0deh,0d0h,0a6h	;ae69
	defb 0d4h,0cch,0deh,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;ae81
	defb 08dh,020h,00eh,0d0h,007h,03ah	;ae8d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;ae93   GOSUB 4000
	defb 000h
l31250_fin:
;     "Seguro que esto es una carta sobre el futuro. Es mejor que yo no sepa nada." Y la rompio.

; El cable se suelta. Mirar, hablar, decir, escuchar
l31260:	defw l31260_fin,31260		;ae99   31260
	defb 04dh,053h,024h,0efh,022h,0bfh,0c9h,0c4h,0b7h,020h,0c4h,0afh,0cch,0dfh,0b3h,0b6h,0deh,0cch,0b7h,0a4h,0b7h,0a6h,020h,0c5h	;ae9d   MS$="ソノトキ トッフ゜ウカ゛フキ、キヲ ナキ゛タオシ _ケーフ゛ル_ヲ ハス゛シテシマッタ。_ト゛ク_ハ アワテテトケイタ゛イヘ ノホ゛リ _ケーフ゛ル_ノ_ソケット_ヲ ツナコ゛ウトシテイル。":
	defb 0b7h,0deh,0c0h,0b5h,0bch,020h,05fh,0b9h,0b0h,0cch,0deh,0d9h,05fh,0a6h,020h,0cah,0bdh,0deh,0bch,0c3h,0bch,0cfh,0afh,0c0h	;aeb5
	defb 0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0dch,0c3h,0c3h,0c4h,0b9h,0b2h,0c0h,0deh,0b2h,0cdh,020h,0c9h,0ceh,0deh,0d8h	;aecd
	defb 020h,05fh,0b9h,0b0h,0cch,0deh,0d9h,05fh,0c9h,05fh,0bfh,0b9h,0afh,0c4h,05fh,0a6h,020h,0c2h,0c5h,0bah,0deh,0b3h,0c4h,0bch	;aee5
	defb 0c3h,0b2h,0d9h,0a1h,022h,03ah	;aefd
	defb 08dh,020h,00eh,0d0h,007h	;af03   GOSUB 2000
	defb 000h
l31260_fin:
;     Entonces una rafaga derribo un arbol y solto el cable. Doc subio corriendo al reloj y esta intentando volver a enchufarlo.
l31270:	defw l31270_fin,31270		;af09   31270
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;af0d   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;af14   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,04eh,07ah,02ch,00eh,070h,017h,02ch,00eh,016h,07bh,02ch,00eh,07ah,07bh,02ch,00eh,0deh	;af1a   ON L GOSUB 31310,6000,31510,31610,31710,6000,6000,6000,32110,6000,6000,5000
	defb 07bh,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,06eh,07dh,02ch,00eh,070h,017h,02ch,00eh,070h	;af32
	defb 017h,02ch,00eh,088h,013h	;af4a
	defb 000h
l31270_fin:
l31280:	defw l31280_fin,31280		;af50   31280
	defb 089h,020h,020h,00eh,026h,07ah	;af54   GOTO  31270
	defb 000h
l31280_fin:
l31310:	defw l31310_fin,31310		;af5b   31310
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b1h,0cch,0deh,0c5h,0afh,0b6h,0bch,0b8h,020h,0c4h,0b3h,0c6h	;af5f   MS$="_ト゛ク_ハ アフ゛ナッカシク トウニ ヨシ゛ノホ゛ッテイル。":
	defb 020h,0d6h,0bch,0deh,0c9h,0ceh,0deh,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;af77
	defb 089h,020h,00eh,0d0h,007h	;af85   GOTO 2000
	defb 000h
l31310_fin:
;     Doc trepa por la torre. Da miedo verlo.
l31510:	defw l31510_fin,31510		;af8b   31510
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c4h,0deh,0b8h,05fh,020h,0cah,0c5h,0bch,0a6h,020h,0b7h,0b2h,0c3h,0b8h,0c0h,0deh,0bbh	;af8f   MS$="「_ト゛ク_ ハナシヲ キイテクタ゛サイ!」サケンタ゛カ゛ _ト゛ク_ハ「シ゛カンカ゛ナイ! _テ゛ロリアン_ヘイケ。」":
	defb 0b2h,021h,0a3h,0bbh,0b9h,0ddh,0c0h,0deh,0b6h,0deh,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0a2h,0bch,0deh,0b6h,0ddh,0b6h,0deh	;afa7
	defb 0c5h,0b2h,021h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0cdh,0b2h,0b9h,0a1h,0a3h,022h,03ah	;afbf
	defb 089h,020h,00eh,0d0h,007h	;afd2   GOTO 2000
	defb 000h
l31510_fin:
;     "¡Doc, escuchame!", grite. "¡No hay tiempo! ¡Ve al DeLorean!"
l31610:	defw l31610_fin,31610		;afd8   31610
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c4h,0deh,0b8h,05fh,020h,0b1h,0c5h,0c0h,0c9h,0beh,0b2h,0bch,0c6h,020h,0b6h,0b6h,0dch	;afdc   MS$="「_ト゛ク_ アナタノセイシニ カカワルコトナンテ゛ス!」 ソノトキ、トケイトウカ゛10ゆノカネヲ ツキハシ゛メタ。_ト゛ク_ハ_テ゛ロリアン_ヘ イケト アイス゛スル。":
	defb 0d9h,0bah,0c4h,0c5h,0ddh,0c3h,0deh,0bdh,021h,0a3h,020h,0bfh,0c9h,0c4h,0b7h,0a4h,0c4h,0b9h,0b2h,0c4h,0b3h,0b6h,0deh,031h	;aff4
	defb 030h,0f5h,0c9h,0b6h,0c8h,0a6h,020h,0c2h,0b7h,0cah,0bch,0deh,0d2h,0c0h,0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,05fh,0c3h,0deh	;b00c
	defb 0dbh,0d8h,0b1h,0ddh,05fh,0cdh,020h,0b2h,0b9h,0c4h,020h,0b1h,0b2h,0bdh,0deh,0bdh,0d9h,0a1h,022h,03ah	;b024
	defb 089h,020h,00eh,0d0h,007h	;b038   GOTO 2000
	defb 000h
l31610_fin:
;     "¡Doc, es cuestion de vida o muerte!" En ese momento la torre empezo a dar las 10. Doc me hace senias para que vaya al DeLorean.
l31710:	defw l31710_fin,31710		;b03e   31710
	defb 04dh,053h,024h,0efh,022h,0bdh,0bbh,0cfh,0bch,0deh,0b2h,020h,0d7h,0b2h,0d2h,0b2h,0b6h,0deh,020h,0b7h,0bah,0b4h,0c3h,0b8h	;b042   MS$="スサマシ゛イ ライメイカ゛ キコエテクル。":
	defb 0d9h,0a1h,022h,03ah	;b05a
	defb 089h,020h,00eh,0d0h,007h	;b05e   GOTO 2000
	defb 000h
l31710_fin:
;     Se oyen unos truenos terribles.

; Un resto al que no se llega: la pregunta de la escena 45 copiada detras de un GOTO
l31715:	defw l31715_fin,31715		;b064   31715
	defb 08dh,020h,00eh,0f4h,001h,03ah	;b068   GOSUB 500:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b06e   GOSUB 3000:
	defb 08bh,020h,053h,031h,020h,0dah	;b074   IF S1 THEN
	defb 020h,00eh,040h,079h	;b07a    31040
	defb 000h
l31715_fin:

; Al DeLorean
l32110:	defw l32110_fin,32110		;b07f   32110
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0b6h,0ddh,0b6h,0deh,0c5h,0b2h,0a1h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c9h	;b083   MS$="シ゛カンカ゛ナイ。 _テ゛ロリアン_ノハ゛ショヘ ムカッタ。":
	defb 0cah,0deh,0bch,0aeh,0cdh,020h,0d1h,0b6h,0afh,0c0h,0a1h,022h,03ah	;b09b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b0a8   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b0ae   GOSUB 4000:
	defb 08eh,020h,00eh,0f4h,07eh	;b0b4   RETURN 32500
	defb 000h
l32110_fin:
;     No hay tiempo. Fui hacia el DeLorean.

; ESCENA 48, en el punto de salida (PIC52)
l32500:	defw l32500_fin,32500		;b0ba   32500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,038h	;b0be   'シーン48
	defb 000h
l32500_fin:
l32510:	defw l32510_fin,32510		;b0c7   32510
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b0cb   GOSUB 3000:
	defb 053h,043h,0efh,00fh,030h,03ah	;b0d1   SC=48:
	defb 050h,04eh,0efh,00fh,034h,03ah	;b0d7   PN=52:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b0dd   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0a6h,020h,05fh,0bdh,0c0h,0b0h	;b0e3   MS$="ホ゛クハ _テ゛ロリアン_ヲ _スタート_イチヘ ハシラセタ。":
	defb 0c4h,05fh,0b2h,0c1h,0cdh,020h,0cah,0bch,0d7h,0beh,0c0h,0a1h,022h,03ah	;b0fb
	defb 08dh,020h,00eh,0d0h,007h	;b109   GOSUB 2000
	defb 000h
l32510_fin:
;     Lleve el DeLorean al punto de salida.
l32520:	defw l32520_fin,32520		;b10f   32520
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;b113   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;b11a   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,062h,07fh,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,0f2h	;b120   ON L GOSUB 32610,6000,6000,6000,33010,6000,6000,6000,33410,6000,6000,5000
	defb 080h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,082h,082h,02ch,00eh,070h,017h,02ch,00eh,070h	;b138
	defb 017h,02ch,00eh,088h,013h	;b150
	defb 000h
l32520_fin:
l32530:	defw l32530_fin,32530		;b156   32530
	defb 089h,020h,020h,00eh,008h,07fh	;b15a   GOTO  32520
	defb 000h
l32530_fin:

; Mirar el contador: es lo que hace seguir, porque adelanta la llegada a la 1:24. Mirar el cielo o la torre, y escuchar
l32610:	defw l32610_fin,32610		;b161   32610
	defb 08ch,020h,020h,00eh,062h,07fh,03ah	;b165   RESTORE  32610:
	defb 084h,020h,032h,02ch,05fh,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,02ch,0bfh,0d7h,02ch,0c4h,0b9h,0b2h,0c4h,0b3h	;b16c   DATA 2,_カウンター_,ソラ,トケイトウ
	defb 000h
l32610_fin:
;     Barra
;     Cielo
;     Torre del reloj
l32620:	defw l32620_fin,32620		;b181   32620
	defb 08dh,020h,00eh,064h,000h,03ah	;b185   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,076h,07fh,02ch,00eh,080h,07fh,02ch,00eh,08ah,07fh	;b18b   ON L GOTO  32630,32640,32650
	defb 000h
l32620_fin:
l32630:	defw l32630_fin,32630		;b19e   32630
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c3h,0deh,0bch,0deh,0c0h,0d9h,0b6h,0b3h,0ddh,0c0h,0b0h,05fh,0a6h	;b1a2   MS$="ホ゛クハ _テ゛シ゛タルカウンター_ヲミテ アルコトヲ オモイツイタ。トウチャクシ゛カンヲ1:35 カラ 1:24ニヘンコウシタ。コレテ゛_ト゛ク_ヲスクウコトカ゛テ゛キル。":
	defb 0d0h,0c3h,020h,0b1h,0d9h,0bah,0c4h,0a6h,020h,0b5h,0d3h,0b2h,0c2h,0b2h,0c0h,0a1h,0c4h,0b3h,0c1h,0ach,0b8h,0bch,0deh,0b6h	;b1ba
	defb 0ddh,0a6h,031h,03ah,033h,035h,020h,0b6h,0d7h,020h,031h,03ah,032h,034h,0c6h,0cdh,0ddh,0bah,0b3h,0bch,0c0h,0a1h,0bah,0dah	;b1d2
	defb 0c3h,0deh,05fh,0c4h,0deh,0b8h,05fh,0a6h,0bdh,0b8h,0b3h,0bah,0c4h,0b6h,0deh,0c3h,0deh,0b7h,0d9h,0a1h,022h,03ah	;b1ea
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b200   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b206   GOSUB 4000:
	defb 08eh,020h,00eh,0d0h,084h	;b20c   RETURN 34000
	defb 000h
l32630_fin:
;     Al mirar el contador digital tuve una idea. Cambie la hora de llegada de la 1:35 a la 1:24. Asi podre salvar a Doc.
l32640:	defw l32640_fin,32640		;b212   32640
	defb 04dh,053h,024h,0efh,022h,0b6h,0d0h,0c5h,0d8h,0b6h,0deh,020h,0c4h,0bah,0dbh,0c4h,0deh,0bah,0dbh,0c3h,0deh,020h,0b6h,0b6h	;b216   MS$="カミナリカ゛ トコロト゛コロテ゛ カカ゛ヤイテイル。":
	defb 0deh,0d4h,0b2h,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b22e
	defb 089h,020h,00eh,0d0h,007h	;b237   GOTO 2000
	defb 000h
l32640_fin:
;     Se ven relampagos por todas partes.
l32650:	defw l32650_fin,32650		;b23d   32650
	defb 04dh,053h,024h,0efh,022h,0bah,0bah,0b6h,0d7h,0c3h,0deh,0cah,020h,0d6h,0b8h,0d0h,0b4h,0c5h,0b2h,0a1h,05fh,0c4h,0deh,0b8h	;b241   MS$="ココカラテ゛ハ ヨクミエナイ。_ト゛ク_ハ タ゛イシ゛ョウフ゛タ゛ロウカ。":
	defb 05fh,0cah,020h,0c0h,0deh,0b2h,0bch,0deh,0aeh,0b3h,0cch,0deh,0c0h,0deh,0dbh,0b3h,0b6h,0a1h,022h,03ah	;b259
	defb 089h,020h,00eh,0d0h,007h	;b26d   GOTO 2000
	defb 000h
l32650_fin:
;     Desde aqui no se ve bien. ¿Estara bien Doc?
l33010:	defw l33010_fin,33010		;b273   33010
	defb 04dh,053h,024h,0efh,022h,0b6h,0d0h,0c5h,0d8h,0c9h,020h,0c4h,0c4h,0deh,0dbh,0b8h,020h,0b5h,0c4h,0b6h,0deh,020h,0b7h,0bah	;b277   MS$="カミナリノ トト゛ロク オトカ゛ キコエテクル。":
	defb 0b4h,0c3h,0b8h,0d9h,0a1h,022h,03ah	;b28f
	defb 089h,020h,00eh,0d0h,007h	;b296   GOTO 2000
	defb 000h
l33010_fin:
;     Se oyen los truenos.

; Ir a la maquina de Coca-Cola, o volver a la torre, que acaba en la Villa (final 5)
l33410:	defw l33410_fin,33410		;b29c   33410
	defb 08ch,020h,020h,00eh,082h,082h,03ah	;b2a0   RESTORE  33410:
	defb 084h,020h,031h,02ch,05fh,0bah,0b0h,0d7h,05fh,0cah,0ddh,0cah,0deh,0b2h,0b7h,02ch,0c4h,0b9h,0b2h,0c4h,0b3h	;b2a7   DATA 1,_コーラ_ハンハ゛イキ,トケイトウ
	defb 000h
l33410_fin:
;     Maquina de Coca-Cola
;     Torre del reloj
l33420:	defw l33420_fin,33420		;b2bd   33420
	defb 08dh,020h,00eh,064h,000h,03ah	;b2c1   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,096h,082h,02ch,00eh,0a0h,082h	;b2c7   ON L GOTO  33430,33440
	defb 000h
l33420_fin:
l33430:	defw l33430_fin,33430		;b2d6   33430
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b6h,0dch,0b2h,0c0h,0c9h,0c4h,0deh,0a6h,020h,0b3h,0d9h,0b5h,0bfh,0b3h	;b2da   MS$="ホ゛クハ カワイタノト゛ヲ ウルオソウト _コーラ_ノシ゛ト゛ウハンハ゛イキヘ クルマテ゛ノリツケ ヒ゛ンイリ_コーラ_ヲ カイモト゛ッタ。":
	defb 0c4h,020h,05fh,0bah,0b0h,0d7h,05fh,0c9h,0bch,0deh,0c4h,0deh,0b3h,0cah,0ddh,0cah,0deh,0b2h,0b7h,0cdh,020h,0b8h,0d9h,0cfh	;b2f2
	defb 0c3h,0deh,0c9h,0d8h,0c2h,0b9h,020h,0cbh,0deh,0ddh,0b2h,0d8h,05fh,0bah,0b0h,0d7h,05fh,0a6h,020h,0b6h,0b2h,0d3h,0c4h,0deh	;b30a
	defb 0afh,0c0h,0a1h,022h,03ah	;b322
	defb 089h,020h,00eh,0d0h,007h	;b327   GOTO 2000
	defb 000h
l33430_fin:
;     Tenia la garganta seca, asi que fui en coche a la maquina, compre una Coca-Cola en botella y volvi.
l33440:	defw l33440_fin,33440		;b32d   33440
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c6h,020h,0b9h,0b2h,0bah,0b8h,0bdh,0d9h,0c0h	;b331   MS$="ホ゛クハ _ト゛ク_ニ ケイコクスルタメ、_テ゛ロリアン_テ゛ トケイトウヘイソイタ゛。_ト゛ク_ハ トケイトウノウエテ゛ サキ゛ョウシテイタカ゛、ホ゛クノスカ゛タヲミルト「_ケーフ゛ル_ヲツナケ゛!」ト サケンテ゛イル。":
	defb 0d2h,0a4h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c3h,0deh,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0cdh,0b2h,0bfh,0b2h,0c0h,0deh	;b349
	defb 0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0c9h,0b3h,0b4h,0c3h,0deh,020h,0bbh,0b7h,0deh,0aeh,0b3h	;b361
	defb 0bch,0c3h,0b2h,0c0h,0b6h,0deh,0a4h,0ceh,0deh,0b8h,0c9h,0bdh,0b6h,0deh,0c0h,0a6h,0d0h,0d9h,0c4h,0a2h,05fh,0b9h,0b0h,0cch	;b379
	defb 0deh,0d9h,05fh,0a6h,0c2h,0c5h,0b9h,0deh,021h,0a3h,0c4h,020h,0bbh,0b9h,0ddh,0c3h,0deh,0b2h,0d9h,0a1h,022h,03ah	;b391
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b3a7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b3ad   GOSUB 4000
	defb 000h
l33440_fin:
;     Volvi corriendo a la torre con el DeLorean para avisar a Doc. Esta trabajando arriba. Al verme grito: "¡Conecta el cable!".
l33450:	defw l33450_fin,33450		;b3b3   33450
	defb 04dh,053h,024h,0efh,022h,0d0h,0d9h,0c4h,020h,05fh,0b9h,0b0h,0cch,0deh,0d9h,05fh,0c9h,020h,0c4h,0c1h,0adh,0b3h,0b6h,0deh	;b3b7   MS$="ミルト _ケーフ゛ル_ノ トチュウカ゛ ハス゛レテイタ。アワテテツナイタ゛トキ、トケイトウニ カミナリカ゛オチタ。ホ゛クハ メノマエカ゛ マッシロニナルノヲカンシ゛タ。":
	defb 020h,0cah,0bdh,0deh,0dah,0c3h,0b2h,0c0h,0a1h,0b1h,0dch,0c3h,0c3h,0c2h,0c5h,0b2h,0c0h,0deh,0c4h,0b7h,0a4h,0c4h,0b9h,0b2h	;b3cf
	defb 0c4h,0b3h,0c6h,020h,0b6h,0d0h,0c5h,0d8h,0b6h,0deh,0b5h,0c1h,0c0h,0a1h,0ceh,0deh,0b8h,0cah,020h,0d2h,0c9h,0cfh,0b4h,0b6h	;b3e7
	defb 0deh,020h,0cfh,0afh,0bch,0dbh,0c6h,0c5h,0d9h,0c9h,0a6h,0b6h,0ddh,0bch,0deh,0c0h,0a1h,022h,03ah	;b3ff
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b412   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b418   GOSUB 4000:
	defb 089h,020h,00eh,066h,08fh	;b41e   GOTO 36710
	defb 000h
l33450_fin:
;     El cable estaba suelto por la mitad. Justo cuando lo conectaba cayo el rayo en la torre. Lo vi todo blanco.

; ESCENA 49, el motor no arranca, el rayo (PIC53)
l34000:	defw l34000_fin,34000		;b424   34000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,034h,039h	;b428   'シーン49
	defb 000h
l34000_fin:
l34010:	defw l34010_fin,34010		;b431   34010
	defb 053h,043h,0efh,00fh,031h,03ah	;b435   SC=49:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b43b   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,035h,03ah	;b441   PN=53:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b447   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0b6h,0deh,020h,05fh,0b7h,0deh,0b1h,05fh,0a6h,0b2h,0dah,0d9h,0c4h,020h,0c4h,0c0h	;b44d   MS$="ホ゛クカ゛ _キ゛ア_ヲイレルト トタンニ _エンシ゛ン_カ゛ _ストッフ゜_シテシマッタ。_ト゛ク_カ゛ヨウイシテクレタ メサ゛マシト゛ケイカ゛ナリ _スタート_ノ シ゛コクヲツケ゛タ。":
	defb 0ddh,0c6h,020h,05fh,0b4h,0ddh,0bch,0deh,0ddh,05fh,0b6h,0deh,020h,05fh,0bdh,0c4h,0afh,0cch,0dfh,05fh,0bch,0c3h,0bch,0cfh	;b465
	defb 0afh,0c0h,0a1h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,0d6h,0b3h,0b2h,0bch,0c3h,0b8h,0dah,0c0h,020h,0d2h,0bbh,0deh,0cfh,0bch	;b47d
	defb 0c4h,0deh,0b9h,0b2h,0b6h,0deh,0c5h,0d8h,020h,05fh,0bdh,0c0h,0b0h,0c4h,05fh,0c9h,020h,0bch,0deh,0bah,0b8h,0a6h,0c2h,0b9h	;b495
	defb 0deh,0c0h,0a1h,022h,03ah	;b4ad
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b4b2   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b4b8   GOSUB 4000
	defb 000h
l34010_fin:
;     En cuanto meti la marcha, se calo el motor. El despertador que me habia dejado Doc sono: era la hora de salir.
l34020:	defw l34020_fin,34020		;b4be   34020
	defb 04dh,053h,024h,0efh,022h,05fh,0b2h,0b8h,0deh,0c6h,0afh,0bch,0aeh,0ddh,0b7h,0b0h,05fh,0a6h,020h,0c5h,0ddh,0c4h,0deh,0d3h	;b4c2   MS$="_イク゛ニッションキー_ヲ ナント゛モマワスカ゛ _エンシ゛ン_カ゛ カカラナイ!":
	defb 0cfh,0dch,0bdh,0b6h,0deh,020h,05fh,0b4h,0ddh,0bch,0deh,0ddh,05fh,0b6h,0deh,020h,0b6h,0b6h,0d7h,0c5h,0b2h,021h,022h,03ah	;b4da
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b4f2   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0c0h,0c9h,0d1h,021h,020h,0b6h,0b6h,0dah,021h,0a3h,020h,0bfh,0c9h,0c4h,0c0h,0ddh,0a4h,05fh	;b4f8   MS$="「タノム! カカレ!」 ソノトタン、_エンシ゛ン_カ゛ カカッタ!":
	defb 0b4h,0ddh,0bch,0deh,0ddh,05fh,0b6h,0deh,020h,0b6h,0b6h,0afh,0c0h,021h,022h,03ah	;b510
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b520   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b526   GOSUB 4000
	defb 000h
l34020_fin:
;     ¡Le doy una y otra vez a la llave y el motor no arranca!
;     "¡Por favor, arranca!" Y entonces, ¡arranco!
l34030:	defw l34030_fin,34030		;b52c   34030
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0b1h,0b8h,0beh,0d9h,05fh,0a6h,020h,0b2h,0afh,0cah,0dfh,0b2h,0cfh	;b530   MS$="ホ゛クハ _アクセル_ヲ イッハ゜イマテ゛ フミコンテ゛ カソクシタ。シ゛ソク 140kmニ タッシ セ゛ンホ゜ウニ_ワイヤー_カ゛ミエタトタン、マワリカ゛マッシロニナッタ。":
	defb 0c3h,0deh,020h,0cch,0d0h,0bah,0ddh,0c3h,0deh,020h,0b6h,0bfh,0b8h,0bch,0c0h,0a1h,0bch,0deh,0bfh,0b8h,020h,031h,034h,030h	;b548
	defb 06bh,06dh,0c6h,020h,0c0h,0afh,0bch,020h,0beh,0deh,0ddh,0ceh,0dfh,0b3h,0c6h,05fh,0dch,0b2h,0d4h,0b0h,05fh,0b6h,0deh,0d0h	;b560
	defb 0b4h,0c0h,0c4h,0c0h,0ddh,0a4h,0cfh,0dch,0d8h,0b6h,0deh,0cfh,0afh,0bch,0dbh,0c6h,0c5h,0afh,0c0h,0a1h,022h,03ah	;b578
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b58e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b594   GOSUB 4000:
	defb 089h,020h,00eh,0a2h,085h	;b59a   GOTO 34210
	defb 000h
l34030_fin:
;     Pise el acelerador a fondo. A 140 km/h vi el cable delante de mi y lo vi todo blanco.

; ESCENA 50, la salida con el conversor (PIC53): siempre acaba en la Villa
l34100:	defw l34100_fin,34100		;b5a0   34100
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,030h	;b5a4   'シーン50
	defb 000h
l34100_fin:
l34120:	defw l34120_fin,34120		;b5ad   34120
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;b5b1   GOSUB 3000:
	defb 053h,043h,0efh,00fh,032h,03ah	;b5b7   SC=50:
	defb 050h,04eh,0efh,00fh,035h,03ah	;b5bd   PN=53:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b5c3   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0c9h,020h,0bch,0deh	;b5c9   MS$="_ト゛ク_ハ _テ゛ロリアン_ノ シ゛ョシュセキノ オモソウナ キカイヲ チョウセイシオエテ「イヨイヨ シュッハ゜ツタ゛。ワタシノ _ハイハ゜ワー・エナシ゛ー・コンハ゛ーター_ノシ゛ッケンヲスルソ゛。」トサケンタ゛。":
	defb 0aeh,0bch,0adh,0beh,0b7h,0c9h,020h,0b5h,0d3h,0bfh,0b3h,0c5h,020h,0b7h,0b6h,0b2h,0a6h,020h,0c1h,0aeh,0b3h,0beh,0b2h,0bch	;b5e1
	defb 0b5h,0b4h,0c3h,0a2h,0b2h,0d6h,0b2h,0d6h,020h,0bch,0adh,0afh,0cah,0dfh,0c2h,0c0h,0deh,0a1h,0dch,0c0h,0bch,0c9h,020h,05fh	;b5f9
	defb 0cah,0b2h,0cah,0dfh,0dch,0b0h,0a5h,0b4h,0c5h,0bch,0deh,0b0h,0a5h,0bah,0ddh,0cah,0deh,0b0h,0c0h,0b0h,05fh,0c9h,0bch,0deh	;b611
	defb 0afh,0b9h,0ddh,0a6h,0bdh,0d9h,0bfh,0deh,0a1h,0a3h,0c4h,0bbh,0b9h,0ddh,0c0h,0deh,0a1h,022h,03ah	;b629
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b63c   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b642   GOSUB 4000
	defb 000h
l34120_fin:
;     Doc termino de ajustar la pesada maquina del asiento del copiloto. "¡Llego la hora! ¡Vamos a probar mi conversor de energia de alta potencia!", grito.
l34140:	defw l34140_fin,34140		;b648   34140
	defb 04dh,053h,024h,0efh,022h,0a2h,0c4h,0b2h,0b3h,0bah,0c4h,0cah,020h,0cfh,0c0h,0deh,0bch,0deh,0afh,0b9h,0ddh,0c0h,0deh,0ddh	;b64c   MS$="「トイウコトハ マタ゛シ゛ッケンタ゛ンカイノキカイナンテ゛スカ?」トキクト「_イエス_。シカシシンハ゜イハ イランヨ!」トワラッテイル。":
	defb 0b6h,0b2h,0c9h,0b7h,0b6h,0b2h,0c5h,0ddh,0c3h,0deh,0bdh,0b6h,03fh,0a3h,0c4h,0b7h,0b8h,0c4h,0a2h,05fh,0b2h,0b4h,0bdh,05fh	;b664
	defb 0a1h,0bch,0b6h,0bch,0bch,0ddh,0cah,0dfh,0b2h,0cah,020h,0b2h,0d7h,0ddh,0d6h,021h,0a3h,0c4h,0dch,0d7h,0afh,0c3h,0b2h,0d9h	;b67c
	defb 0a1h,022h,03ah	;b694
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b697   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b69d   GOSUB 4000
	defb 000h
l34140_fin:
;     "¿Entonces todavia esta en pruebas?", le pregunte. "Yes. ¡Pero no hay de que preocuparse!", se rie.
l34150:	defw l34150_fin,34150		;b6a3   34150
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c6h,0b2h,0cfh,0cfh,0c3h,0deh,0c9h,020h,0dah	;b6a7   MS$="ホ゛クハ _ト゛ク_ニイママテ゛ノ レイヲイッテ クルマニノリコンタ゛。_ト゛ク_ハ テヲフッテ ニコニコシテイル。サア シュッハ゜ツタ゛。":
	defb 0b2h,0a6h,0b2h,0afh,0c3h,020h,0b8h,0d9h,0cfh,0c6h,0c9h,0d8h,0bah,0ddh,0c0h,0deh,0a1h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h	;b6bf
	defb 0c3h,0a6h,0cch,0afh,0c3h,020h,0c6h,0bah,0c6h,0bah,0bch,0c3h,0b2h,0d9h,0a1h,0bbh,0b1h,020h,0bch,0adh,0afh,0cah,0dfh,0c2h	;b6d7
	defb 0c0h,0deh,0a1h,022h,03ah	;b6ef
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b6f4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b6fa   GOSUB 4000
	defb 000h
l34150_fin:
;     Le di las gracias a Doc por todo y subi al coche. Me dice adios con la mano, sonriendo. Venga, en marcha.
l34160:	defw l34160_fin,34160		;b700   34160
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0cah,020h,05fh,0bdh,0cbh,0dfh,0b0h,0c4h,0deh,05fh,0a6h,0cfh,0bch,020h,0bch,0deh	;b704   MS$="クルマハ _スヒ゜ート゛_ヲマシ シ゛ソクハ 140km ヲコエ シ゛ョシュセキノ キカイカ゛_フ゛ーン_ト オトヲタ゛シタトキ クルマハ ヒカリニツツマレタ。    ソシテ・・・":
	defb 0bfh,0b8h,0cah,020h,031h,034h,030h,06bh,06dh,020h,0a6h,0bah,0b4h,020h,0bch,0deh,0aeh,0bch,0adh,0beh,0b7h,0c9h,020h,0b7h	;b71c
	defb 0b6h,0b2h,0b6h,0deh,05fh,0cch,0deh,0b0h,0ddh,05fh,0c4h,020h,0b5h,0c4h,0a6h,0c0h,0deh,0bch,0c0h,0c4h,0b7h,020h,0b8h,0d9h	;b734
	defb 0cfh,0cah,020h,0cbh,0b6h,0d8h,0c6h,0c2h,0c2h,0cfh,0dah,0c0h,0a1h,020h,020h,020h,020h,0bfh,0bch,0c3h,0a5h,0a5h,0a5h,022h	;b74c
	defb 03ah	;b764
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b765   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b76b   GOSUB 4000:
	defb 089h,020h,00eh,066h,08fh	;b771   GOTO 36710
	defb 000h
l34160_fin:
;     El coche fue cogiendo velocidad y paso de 140 km/h. Cuando la maquina del asiento de al lado hizo "buuun", el coche se envolvio en luz. Y entonces...

; ESCENA 51, 1985, la 1:24 (PIC54)
l34200:	defw l34200_fin,34200		;b777   34200
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,031h	;b77b   'シーン51
	defb 000h
l34200_fin:
l34210:	defw l34210_fin,34210		;b784   34210
	defb 053h,043h,0efh,00fh,033h,03ah	;b788   SC=51:
	defb 050h,04eh,0efh,00fh,036h,03ah	;b78e   PN=54:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;b794   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0b8h,0d9h,0cfh,0c4h,0c4h,0d3h,0c6h,020h,0d4h,0d0h,0c9h,0c5h,0b6h,0c6h	;b79a   MS$="ホ゛クハ クルマトトモニ ヤミノナカニイタ。クルマヲ_ハ゛ック_サセ トケイトウヲミルト、ソコハ タシカニ1985めタ゛ッタ。ツイニ カエッテキタ。シカシ ヨロコンテ゛ハ゛カリイラレナイ。":
	defb 0b2h,0c0h,0a1h,0b8h,0d9h,0cfh,0a6h,05fh,0cah,0deh,0afh,0b8h,05fh,0bbh,0beh,020h,0c4h,0b9h,0b2h,0c4h,0b3h,0a6h,0d0h,0d9h	;b7b2
	defb 0c4h,0a4h,0bfh,0bah,0cah,020h,0c0h,0bch,0b6h,0c6h,031h,039h,038h,035h,0f2h,0c0h,0deh,0afh,0c0h,0a1h,0c2h,0b2h,0c6h,020h	;b7ca
	defb 0b6h,0b4h,0afh,0c3h,0b7h,0c0h,0a1h,0bch,0b6h,0bch,020h,0d6h,0dbh,0bah,0ddh,0c3h,0deh,0cah,0deh,0b6h,0d8h,0b2h,0d7h,0dah	;b7e2
	defb 0c5h,0b2h,0a1h,022h,03ah	;b7fa
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b7ff   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;b805   GOSUB 4000
	defb 000h
l34210_fin:
;     El coche y yo estabamos a oscuras. Di marcha atras y mire la torre: no hay duda, es 1985. Por fin he vuelto. Pero no es momento de celebrarlo.
l34220:	defw l34220_fin,34220		;b80b   34220
	defb 04dh,053h,024h,0efh,022h,0b8h,0d9h,0cfh,0a6h,020h,05fh,0bdh,0c0h,0b0h,0c4h,05fh,0bbh,0beh,0d6h,0b3h,0c4h,020h,0bch,0c0h	;b80f   MS$="クルマヲ _スタート_サセヨウト シタトタン、マタ_エンシ゛ン_カ゛ トマッテシマッタ。":
	defb 0c4h,0c0h,0ddh,0a4h,0cfh,0c0h,05fh,0b4h,0ddh,0bch,0deh,0ddh,05fh,0b6h,0deh,020h,0c4h,0cfh,0afh,0c3h,0bch,0cfh,0afh,0c0h	;b827
	defb 0a1h,022h,03ah	;b83f
	defb 08dh,020h,00eh,0d0h,007h	;b842   GOSUB 2000
	defb 000h
l34220_fin:
;     Iba a arrancar cuando se paro el motor otra vez.
l34230:	defw l34230_fin,34230		;b848   34230
	defb 08ch,020h,020h,00eh,03ch,000h,03ah	;b84c   RESTORE  60:
	defb 08dh,020h,00eh,064h,000h,03ah	;b853   GOSUB 100:
	defb 095h,020h,04ch,020h,08dh,020h,00eh,006h,086h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,096h	;b859   ON L GOSUB 34310,6000,6000,6000,34710,6000,6000,6000,35110,35210,6000,5000
	defb 087h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,070h,017h,02ch,00eh,026h,089h,02ch,00eh,08ah,089h,02ch,00eh,070h	;b871
	defb 017h,02ch,00eh,088h,013h	;b889
	defb 000h
l34230_fin:
l34240:	defw l34240_fin,34240		;b88f   34240
	defb 089h,020h,020h,00eh,0b6h,085h	;b893   GOTO  34230
	defb 000h
l34240_fin:

; Mirar los alrededores o el reloj; escuchar
l34310:	defw l34310_fin,34310		;b89a   34310
	defb 08ch,020h,020h,00eh,006h,086h,03ah	;b89e   RESTORE  34310:
	defb 084h,020h,031h,02ch,0cfh,0dch,0d8h,02ch,0c4h,0b9h,0b2h	;b8a5   DATA 1,マワリ,トケイ
	defb 000h
l34310_fin:
;     Alrededores
;     Reloj
l34320:	defw l34320_fin,34320		;b8b1   34320
	defb 08dh,020h,00eh,064h,000h,03ah	;b8b5   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,020h,00eh,01ah,086h,02ch,00eh,024h,086h	;b8bb   ON L GOTO  34330,34340
	defb 000h
l34320_fin:
l34330:	defw l34330_fin,34330		;b8ca   34330
	defb 04dh,053h,024h,0efh,022h,0c4h,0c5h,0d8h,0a6h,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c9h,020h,0b8h,0d9h,0cfh,0b6h,0deh	;b8ce   MS$="トナリヲ _テロリスト_ノ クルマカ゛ ハシリヌケテイッタ! _ト゛ク_カ゛アフ゛ナイ。":
	defb 020h,0cah,0bch,0d8h,0c7h,0b9h,0c3h,0b2h,0afh,0c0h,021h,020h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,0b1h,0cch,0deh,0c5h,0b2h	;b8e6
	defb 0a1h,022h,03ah	;b8fe
	defb 089h,020h,00eh,0d0h,007h	;b901   GOTO 2000
	defb 000h
l34330_fin:
;     ¡Los terroristas acaban de pasar a mi lado! Doc esta en peligro.
l34340:	defw l34340_fin,34340		;b907   34340
	defb 04dh,053h,024h,0efh,022h,031h,0f5h,032h,034h,0f6h,0a6h,020h,0bbh,0bch,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b90b   MS$="1ゆ24よヲ サシテイル。":
	defb 089h,020h,00eh,0d0h,007h	;b91f   GOTO 2000
	defb 000h
l34340_fin:
;     Marca la 1:24.
l34710:	defw l34710_fin,34710		;b925   34710
	defb 04dh,053h,024h,0efh,022h,0b1h,0c0h,0d8h,0cah,020h,0bch,0ddh,0c4h,0bch,0bdh,0deh,0cfh,0afh,0c3h,0b2h,0d9h,0a1h,022h,03ah	;b929   MS$="アタリハ シントシス゛マッテイル。":
	defb 089h,020h,00eh,0d0h,007h	;b941   GOTO 2000
	defb 000h
l34710_fin:
;     Todo esta en silencio.

; Ir a casa (dos puntos malos: Doc se queda solo) o al centro comercial; usar la llave
l35110:	defw l35110_fin,35110		;b947   35110
	defb 08ch,020h,020h,00eh,026h,089h,03ah	;b94b   RESTORE  35110:
	defb 084h,020h,031h,02ch,0b2h,0b4h,02ch,05fh,0bch,0aeh,0afh,0cbh,0dfh,0ddh,0b8h,0deh,05fh	;b952   DATA 1,イエ,_ショッヒ゜ンク゛_
	defb 000h
l35110_fin:
;     Casa
;     Centro comercial
l35120:	defw l35120_fin,35120		;b964   35120
	defb 08dh,020h,00eh,064h,000h,03ah	;b968   GOSUB 100:
	defb 095h,020h,04ch,020h,089h,020h,00eh,03ah,089h,02ch,00eh,044h,089h	;b96e   ON L GOTO 35130,35140
	defb 000h
l35120_fin:
l35130:	defw l35130_fin,35130		;b97c   35130
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0c2h,0b6h,0dah,0c0h,0a1h,0d3h,0b3h,0b2h,0b4h,0c6h,0b6h,0b4h,0dbh,0b3h,0a1h	;b980   MS$="ホ゛クハツカレタ。モウイエニカエロウ。":
	defb 022h,03ah	;b998
	defb 042h,046h,0efh,042h,046h,0f1h,013h,03ah	;b99a   BF=BF+2:
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b9a2   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b9a8   GOSUB 4000:
	defb 08eh,020h,00eh,072h,08dh	;b9ae   RETURN 36210
	defb 000h
l35130_fin:
;     Estoy agotado. Me voy a casa.
l35140:	defw l35140_fin,35140		;b9b4   35140
	defb 04dh,053h,024h,0efh,022h,0cah,0d4h,0b8h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0d3h,0c4h,0cdh,020h,0b2h,0b6h,0c8h,0cah,0deh,0a1h	;b9b8   MS$="ハヤク_ト゛ク_ノモトヘ イカネハ゛。 ホ゛クハクルマヲオイテ ハシッタ。":
	defb 020h,0ceh,0deh,0b8h,0cah,0b8h,0d9h,0cfh,0a6h,0b5h,0b2h,0c3h,020h,0cah,0bch,0afh,0c0h,0a1h,022h,03ah	;b9d0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;b9e4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;b9ea   GOSUB 4000:
	defb 08eh,020h,00eh,0b6h,08ah	;b9f0   RETURN 35510
	defb 000h
l35140_fin:
;     Tengo que llegar hasta Doc cuanto antes. Deje el coche y eche a correr.
l35210:	defw l35210_fin,35210		;b9f6   35210
	defb 08ch,020h,020h,00eh,08ah,089h,03ah	;b9fa   RESTORE  35210:
	defb 08dh,020h,00eh,064h,000h,03ah	;ba01   GOSUB 100:
	defb 04dh,053h,024h,0efh,022h,05fh,0b4h,0ddh,0bch,0deh,0ddh,05fh,0cah,020h,0b6h,0b6h,0d7h,0c5h,0b2h,0a1h,020h,0c4h,0deh,0b3h	;ba07   MS$="_エンシ゛ン_ハ カカラナイ。 ト゛ウシヨウ。":
	defb 0bch,0d6h,0b3h,0a1h,022h,03ah	;ba1f
	defb 089h,020h,00eh,0d0h,007h,03ah	;ba25   GOTO 2000:
	defb 084h,030h,02ch,05fh,0b6h,0b7h,0deh,05fh	;ba2b   DATA0,_カキ゛_
	defb 000h
l35210_fin:
;     El motor no arranca. ¿Que hago?
;     Llave

; ESCENA 52, Lone Pine (PIC55): se repite el tiroteo
l35500:	defw l35500_fin,35500		;ba34   35500
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,032h	;ba38   'シーン52
	defb 000h
l35500_fin:
l35510:	defw l35510_fin,35510		;ba41   35510
	defb 053h,043h,0efh,00fh,034h,03ah	;ba45   SC=52:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;ba4b   GOSUB 3000:
	defb 050h,04eh,0efh,00fh,037h,03ah	;ba51   PN=55:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;ba57   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,060h,05fh,0c2h,0b2h,0ddh,0cah,0dfh,0b2h,0ddh,0bdh,0deh,0bch,0aeh,0afh,0cch	;ba5d   MS$="ホ゛クハ`_ツインハ゜インス゛ショッフ゜_`ヘヤッテキタ。ミルト カンハ゛ンカ゛`_ローンハ゜インショッフ゜_`ニカワッテイル!":
	defb 0dfh,05fh,060h,0cdh,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,0d0h,0d9h,0c4h,020h,0b6h,0ddh,0cah,0deh,0ddh,0b6h,0deh,060h,05fh,0dbh	;ba75
	defb 0b0h,0ddh,0cah,0dfh,0b2h,0ddh,0bch,0aeh,0afh,0cch,0dfh,05fh,060h,0c6h,0b6h,0dch,0afh,0c3h,0b2h,0d9h,021h,022h,03ah	;ba8d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;baa4   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;baaa   GOSUB 4000
	defb 000h
l35510_fin:
;     Llegue al centro comercial Twin Pines. ¡En el cartel ahora pone "Lone Pine"!
l35520:	defw l35520_fin,35520		;bab0   35520
	defb 04dh,053h,024h,0efh,022h,0bch,0deh,0afh,0b9h,0ddh,0bch,0deh,0aeh,0b3h,0cdh,020h,0d4h,0afh,0c3h,0b7h,0c0h,0c4h,0b7h,0a4h	;bab4   MS$="シ゛ッケンシ゛ョウヘ ヤッテキタトキ、スヘ゛テノコウケイカ゛ フタタヒ゛クリカエサレテイタ。_ト゛ク_カ゛、チョウト゛ウタレヨウトシテイル!":
	defb 0bdh,0cdh,0deh,0c3h,0c9h,0bah,0b3h,0b9h,0b2h,0b6h,0deh,020h,0cch,0c0h,0c0h,0cbh,0deh,0b8h,0d8h,0b6h,0b4h,0bbh,0dah,0c3h	;bacc
	defb 0b2h,0c0h,0a1h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,0a4h,0c1h,0aeh,0b3h,0c4h,0deh,0b3h,0c0h,0dah,0d6h,0b3h,0c4h,0bch,0c3h	;bae4
	defb 0b2h,0d9h,021h,022h,03ah	;bafc
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bb01   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bb07   GOSUB 4000
	defb 000h
l35520_fin:
;     Cuando llegue, se estaba repitiendo la misma escena. ¡Estan a punto de disparar a Doc!
l35530:	defw l35530_fin,35530		;bb0d   35530
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bfh,0c9h,0cah,0deh,0cdh,0d1h,0b6h,0afh,0c0h,0a1h,0bdh,0c3h,0deh,0c6h	;bb11   MS$="ホ゛クハ ソノハ゛ヘムカッタ。ステ゛ニ _テロリスト_ハ モウ1タ゛イノ _テ゛ロリアン_ヲ オイカケテイル。ソノトキ、_テ゛ロリアン_ハ ヒカリトトモニ キエルトコロタ゛ッタ。":
	defb 020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0cah,020h,0d3h,0b3h,031h,0c0h,0deh,0b2h,0c9h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h	;bb29
	defb 0ddh,05fh,0a6h,020h,0b5h,0b2h,0b6h,0b9h,0c3h,0b2h,0d9h,0a1h,0bfh,0c9h,0c4h,0b7h,0a4h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh	;bb41
	defb 05fh,0cah,020h,0cbh,0b6h,0d8h,0c4h,0c4h,0d3h,0c6h,020h,0b7h,0b4h,0d9h,0c4h,0bah,0dbh,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;bb59
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bb71   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bb77   GOSUB 4000
	defb 000h
l35530_fin:
;     Fui hacia alli. Los terroristas ya persiguen al otro DeLorean, que justo desaparecia envuelto en luz.
l35540:	defw l35540_fin,35540		;bb7d   35540
	defb 04dh,053h,024h,0efh,022h,0b1h,0c4h,0a6h,0b5h,0b3h,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c9h,05fh,0cah,0deh,0ddh,05fh	;bb81   MS$="アトヲオウ _テロリスト_ノ_ハ゛ン_ハ シャシン_スタント゛_ヘ ツッコミ ヨコタ゛オシニナッテシマッタ。ホ゛クハ _ト゛ク_ノ モトヘ ハシッテイッタ。":
	defb 0cah,020h,0bch,0ach,0bch,0ddh,05fh,0bdh,0c0h,0ddh,0c4h,0deh,05fh,0cdh,020h,0c2h,0afh,0bah,0d0h,020h,0d6h,0bah,0c0h,0deh	;bb99
	defb 0b5h,0bch,0c6h,0c5h,0afh,0c3h,0bch,0cfh,0afh,0c0h,0a1h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,0d3h	;bbb1
	defb 0c4h,0cdh,020h,0cah,0bch,0afh,0c3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;bbc9
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bbd6   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bbdc   GOSUB 4000
	defb 000h
l35540_fin:
;     La furgoneta de los terroristas, que iba detras, choco contra la caseta de fotos y volco. Corri hacia Doc.
l35550:	defw l35550_fin,35550		;bbe2   35550
	defb 08bh,020h,054h,045h,020h,0dah	;bbe6   IF TE THEN
	defb 020h,00eh,0aah,08ch	;bbec    36010
	defb 000h
l35550_fin:

; ESCENA 53, sin carta: Doc ha muerto (PIC57). Dos puntos malos
l35600:	defw l35600_fin,35600		;bbf1   35600
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,033h	;bbf5   'シーン53
	defb 000h
l35600_fin:
l35610:	defw l35610_fin,35610		;bbfe   35610
	defb 053h,043h,0efh,00fh,035h,03ah	;bc02   SC=53:
	defb 050h,04eh,0efh,00fh,039h,03ah	;bc08   PN=57:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;bc0e   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c0h,0b5h,0dah,0c3h,0b2h,0d9h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0d3h,0c4h	;bc14   MS$="ホ゛クハ タオレテイル_ト゛ク_ノモトヘ カケヨッタ「_ト゛ク_・・・シナナイテ゛!」 _ト゛ク_ハ _テロリスト_ニヨッテ コロサレテシマッタ。":
	defb 0cdh,020h,0b6h,0b9h,0d6h,0afh,0c0h,0a2h,05fh,0c4h,0deh,0b8h,05fh,0a5h,0a5h,0a5h,0bch,0c5h,0c5h,0b2h,0c3h,0deh,021h,0a3h	;bc2c
	defb 020h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,05fh,0c3h,0dbh,0d8h,0bdh,0c4h,05fh,0c6h,0d6h,0afh,0c3h,020h,0bah,0dbh,0bbh,0dah	;bc44
	defb 0c3h,0bch,0cfh,0afh,0c0h,0a1h,022h,03ah	;bc5c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bc64   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bc6a   GOSUB 4000
	defb 000h
l35610_fin:
;     Corri hacia Doc, que estaba en el suelo. "¡Doc... no te mueras!" Los terroristas lo habian matado.
l35620:	defw l35620_fin,35620		;bc70   35620
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,0b3h,0c0h,0dah,0d9h,0bah,0c4h,0a6h	;bc74   MS$="ホ゛クハ _ト゛ク_カ゛ウタレルコトヲ ツケ゛ラレナカッタコトヲ クヤンタ゛。ホ゛クハ カナシミヲ コラエ _ショッヒ゜ンク゛センター_ヲ アトニシタ。":
	defb 020h,0c2h,0b9h,0deh,0d7h,0dah,0c5h,0b6h,0afh,0c0h,0bah,0c4h,0a6h,020h,0b8h,0d4h,0ddh,0c0h,0deh,0a1h,0ceh,0deh,0b8h,0cah	;bc8c
	defb 020h,0b6h,0c5h,0bch,0d0h,0a6h,020h,0bah,0d7h,0b4h,020h,05fh,0bch,0aeh,0afh,0cbh,0dfh,0ddh,0b8h,0deh,0beh,0ddh,0c0h,0b0h	;bca4
	defb 05fh,0a6h,020h,0b1h,0c4h,0c6h,0bch,0c0h,0a1h,022h,03ah	;bcbc
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bcc7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;bccd   GOSUB 4000:
	defb 042h,046h,0efh,042h,046h,0f1h,013h,03ah	;bcd3   BF=BF+2:
	defb 089h,020h,00eh,072h,08dh	;bcdb   GOTO 36210
	defb 000h
l35620_fin:
;     Me arrepenti de no haber podido avisar a Doc. Aguantandome la pena, me fui del centro comercial.

; ESCENA 54, con carta: el chaleco antibalas (PIC56)
l36000:	defw l36000_fin,36000		;bce1   36000
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,034h	;bce5   'シーン54
	defb 000h
l36000_fin:
l36010:	defw l36010_fin,36010		;bcee   36010
	defb 053h,043h,0efh,00fh,036h,03ah	;bcf2   SC=54:
	defb 050h,04eh,0efh,00fh,038h,03ah	;bcf8   PN=56:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;bcfe   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0c0h,0b5h,0dah,0c3h,0b2h,0d9h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0d3h,0c4h	;bd04   MS$="ホ゛クハ タオレテイル_ト゛ク_ノモトヘカケヨッタ":
	defb 0cdh,0b6h,0b9h,0d6h,0afh,0c0h,022h,03ah	;bd1c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bd24   GOSUB 2000:
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c4h,0deh,0b8h,05fh,0a5h,0a5h,0a5h,0bch,0c5h,0c5h,0b2h,0c3h,0deh,021h,020h,05fh,0c4h	;bd2a   MS$="「_ト゛ク_・・・シナナイテ゛! _ト゛ク_」":
	defb 0deh,0b8h,05fh,0a3h,022h,03ah	;bd42
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bd48   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bd4e   GOSUB 4000
	defb 000h
l36010_fin:
;     Corri hacia Doc, que estaba en el suelo.
;     "¡Doc... no te mueras! ¡Doc!"
l36020:	defw l36020_fin,36020		;bd54   36020
	defb 04dh,053h,024h,0efh,022h,0a2h,0dch,0bch,0ach,020h,0bfh,0ddh,0c5h,0c6h,0b6h,0ddh,0c0h,0ddh,0c6h,0cah,020h,0bch,0c5h,0c5h	;bd58   MS$="「ワシャ ソンナニカンタンニハ シナナイヨ。」シタイカ゛シャヘ゛ッタ! _ト゛ク_ハオキアカ゛リ ムネヲヒライテ ホ゛ウタ゛ン_チョッキ_ヲ ミセタ。":
	defb 0b2h,0d6h,0a1h,0a3h,0bch,0c0h,0b2h,0b6h,0deh,0bch,0ach,0cdh,0deh,0afh,0c0h,021h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,0b5h	;bd70
	defb 0b7h,0b1h,0b6h,0deh,0d8h,020h,0d1h,0c8h,0a6h,0cbh,0d7h,0b2h,0c3h,020h,0ceh,0deh,0b3h,0c0h,0deh,0ddh,05fh,0c1h,0aeh,0afh	;bd88
	defb 0b7h,05fh,0a6h,020h,0d0h,0beh,0c0h,0a1h,022h,03ah	;bda0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bdaa   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bdb0   GOSUB 4000
	defb 000h
l36020_fin:
;     "No es tan facil acabar conmigo." ¡El cadaver ha hablado! Doc se levanto, se abrio la ropa y me ensenio un chaleco antibalas.
l36030:	defw l36030_fin,36030		;bdb6   36030
	defb 04dh,053h,024h,0efh,022h,0a2h,0b7h,0d0h,0b6h,0deh,0b9h,0b2h,0bah,0b8h,0bch,0c3h,0b8h,0dah,0c5h,0b6h,0afh,0c0h,0d7h,0a5h	;bdba   MS$="「キミカ゛ケイコクシテクレナカッタラ・・・」トイッテ フルクサイ ツキ゛ハキ゛ タ゛ラケノ カミヲトリタ゛シタ。 ソレハ 1955めテ゛ホ゛クノカイタテカ゛ミタ゛ッタ。":
	defb 0a5h,0a5h,0a3h,0c4h,0b2h,0afh,0c3h,020h,0cch,0d9h,0b8h,0bbh,0b2h,020h,0c2h,0b7h,0deh,0cah,0b7h,0deh,020h,0c0h,0deh,0d7h	;bdd2
	defb 0b9h,0c9h,020h,0b6h,0d0h,0a6h,0c4h,0d8h,0c0h,0deh,0bch,0c0h,0a1h,020h,0bfh,0dah,0cah,020h,031h,039h,035h,035h,0f2h,0c3h	;bdea
	defb 0deh,0ceh,0deh,0b8h,0c9h,0b6h,0b2h,0c0h,0c3h,0b6h,0deh,0d0h,0c0h,0deh,0afh,0c0h,0a1h,022h,03ah	;be02
	defb 08dh,020h,00eh,0d0h,007h,03ah	;be15   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;be1b   GOSUB 4000
	defb 000h
l36030_fin:
;     "Si no me hubieras avisado..." Doc saco un papel viejo lleno de remiendos. Era la carta que le escribi en 1955.

; ESCENA 55, Doc se va al futuro (PIC10)
l36100:	defw l36100_fin,36100		;be21   36100
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,035h	;be25   'シーン55
	defb 000h
l36100_fin:
l36110:	defw l36110_fin,36110		;be2e   36110
	defb 053h,043h,0efh,00fh,037h,03ah	;be32   SC=55:
	defb 050h,04eh,0efh,00fh,00ah,03ah	;be38   PN=10:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;be3e   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0a2h,0bah,0dah,0b6h,0d7h,020h,0d0h,0d7h,0b2h,0c6h,020h,0b2h,0b8h,0c2h,0d3h,0d8h,0c0h,0deh,0a1h	;be44   MS$="「コレカラ ミライニ イクツモリタ゛。」「_フ゜ルトニウム_ ハ?」「アァ カエリノフ゛ンモツンタ゛。」「ト゛レクライ サキノミライナノ?」「キリノイイトコロテ゛30めサキニスルヨ。」":
	defb 0a3h,0a2h,05fh,0cch,0dfh,0d9h,0c4h,0c6h,0b3h,0d1h,05fh,020h,0cah,03fh,0a3h,0a2h,0b1h,0a7h,020h,0b6h,0b4h,0d8h,0c9h,0cch	;be5c
	defb 0deh,0ddh,0d3h,0c2h,0ddh,0c0h,0deh,0a1h,0a3h,0a2h,0c4h,0deh,0dah,0b8h,0d7h,0b2h,020h,0bbh,0b7h,0c9h,0d0h,0d7h,0b2h,0c5h	;be74
	defb 0c9h,03fh,0a3h,0a2h,0b7h,0d8h,0c9h,0b2h,0b2h,0c4h,0bah,0dbh,0c3h,0deh,033h,030h,0f2h,0bbh,0b7h,0c6h,0bdh,0d9h,0d6h,0a1h	;be8c
	defb 0a3h,022h,03ah	;bea4
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bea7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bead   GOSUB 4000
	defb 000h
l36110_fin:
;     "Ahora me voy al futuro." "¿Y el plutonio?" "Llevo tambien para la vuelta." "¿A que anio vas?" "Treinta anios, que es un numero redondo."
l36120:	defw l36120_fin,36120		;beb3   36120
	defb 04dh,053h,024h,0efh,022h,0a2h,0beh,0deh,0cbh,020h,0ceh,0deh,0b8h,0c6h,0b1h,0b2h,0c6h,0b7h,0c3h,0b8h,0c0h,0deh,0bbh,0b2h	;beb7   MS$="「セ゛ヒ ホ゛クニアイニキテクタ゛サイネ。」_ト゛ク_ハ _ウインク_シタ。 ホ゛クハ _ト゛ア_ヲシメ _ト゛ク_ノ _タイムトラヘ゛ル_ヲ ミオクッタ。_ト゛ク_ノノッタ _テ゛ロリアン_ハ ヒカリノナカニ キエテイッタ。":
	defb 0c8h,0a1h,0a3h,05fh,0c4h,0deh,0b8h,05fh,0cah,020h,05fh,0b3h,0b2h,0ddh,0b8h,05fh,0bch,0c0h,0a1h,020h,0ceh,0deh,0b8h,0cah	;becf
	defb 020h,05fh,0c4h,0deh,0b1h,05fh,0a6h,0bch,0d2h,020h,05fh,0c4h,0deh,0b8h,05fh,0c9h,020h,05fh,0c0h,0b2h,0d1h,0c4h,0d7h,0cdh	;bee7
	defb 0deh,0d9h,05fh,0a6h,020h,0d0h,0b5h,0b8h,0afh,0c0h,0a1h,05fh,0c4h,0deh,0b8h,05fh,0c9h,0c9h,0afh,0c0h,020h,05fh,0c3h,0deh	;beff
	defb 0dbh,0d8h,0b1h,0ddh,05fh,0cah,020h,0cbh,0b6h,0d8h,0c9h,0c5h,0b6h,0c6h,020h,0b7h,0b4h,0c3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;bf17
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bf2f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bf35   GOSUB 4000
	defb 000h
l36120_fin:
;     "No dejes de venir a verme." Doc me guinio un ojo. Cerre la puerta y lo vi partir. El DeLorean desaparecio en la luz.

; ESCENA 56, en su cama (PIC8). Con dos puntos malos o mas, o sin haber salvado al padre, el final 2; si no, el 1
l36200:	defw l36200_fin,36200		;bf3b   36200
	defb 03ah,08fh,0e6h,0bch,0b0h,0ddh,035h,036h	;bf3f   'シーン56
	defb 000h
l36200_fin:
l36210:	defw l36210_fin,36210		;bf48   36210
	defb 053h,043h,0efh,00fh,038h,03ah	;bf4c   SC=56:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;bf52   GOSUB 3000:
	defb 050h,04eh,0efh,019h,03ah	;bf58   PN=8:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;bf5d   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0d2h,0a6h,020h,0bbh,0cfh,0bdh,0c4h,020h,0bch,0deh,0cch,0deh,0ddh,0c9h,0cdh,0d4h,0c0h,0deh,0afh	;bf63   MS$="メヲ サマスト シ゛フ゛ンノヘヤタ゛ッタ。_カレンタ゛ー_ハ10も26やタ゛。アレハ ワルイユメタ゛ッタノカ?":
	defb 0c0h,0a1h,05fh,0b6h,0dah,0ddh,0c0h,0deh,0b0h,05fh,0cah,031h,030h,0f3h,032h,036h,0f4h,0c0h,0deh,0a1h,0b1h,0dah,0cah,020h	;bf7b
	defb 0dch,0d9h,0b2h,0d5h,0d2h,0c0h,0deh,0afh,0c0h,0c9h,0b6h,03fh,022h,03ah	;bf93
	defb 08dh,020h,00eh,0d0h,007h,03ah	;bfa1   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;bfa7   GOSUB 4000
	defb 000h
l36210_fin:
;     Cuando me desperte estaba en mi habitacion. En el calendario pone 26 de octubre. ¿Habra sido todo una pesadilla?
l36220:	defw l36220_fin,36220		;bfad   36220
	defb 08bh,020h,042h,046h,0eeh,012h,020h,0f7h,020h,054h,054h,0efh,011h,020h,0dah	;bfb1   IF BF>1 OR TT=0 THEN
	defb 020h,00eh,09eh,08eh	;bfc0    36510
	defb 000h
l36220_fin:

; FINAL 1, el bueno: la familia nueva (PIC59), y Doc vuelve a por ellos (PIC60 y 61)
l36300:	defw l36300_fin,36300		;bfc5   36300
	defb 03ah,08fh,0e6h,045h,04eh,044h,031h	;bfc9   'END1
	defb 000h
l36300_fin:
l36310:	defw l36310_fin,36310		;bfd1   36310
	defb 050h,04eh,0efh,00fh,03bh,03ah	;bfd5   PN=59:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;bfdb   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,05fh,0c0h,0deh,0b2h,0c6h,0ddh,0b8h,0deh,0d9h,0b0h,0d1h,05fh,0c6h,0b2h,0b8h,0c4h,020h,05fh,0bdh	;bfe1   MS$="_タ゛イニンク゛ルーム_ニイクト _スーツ_スカ゛タノアニト _ト゛レス_ヲキタアネカ゛ハナシヲシテイタ。チチトハハカ゛ヘヤニハイッテキタ。フタリトモ _ラフ_ナスカ゛タテ゛ ト゛ウシタコトタ゛ロウ! トクニハハハ ホッソリシテイタ。":
	defb 0b0h,0c2h,05fh,0bdh,0b6h,0deh,0c0h,0c9h,0b1h,0c6h,0c4h,020h,05fh,0c4h,0deh,0dah,0bdh,05fh,0a6h,0b7h,0c0h,0b1h,0c8h,0b6h	;bff9
	defb 0deh,0cah,0c5h,0bch,0a6h,0bch,0c3h,0b2h,0c0h,0a1h,0c1h,0c1h,0c4h,0cah,0cah,0b6h,0deh,0cdh,0d4h,0c6h,0cah,0b2h,0afh,0c3h	;c011
	defb 0b7h,0c0h,0a1h,0cch,0c0h,0d8h,0c4h,0d3h,020h,05fh,0d7h,0cch,05fh,0c5h,0bdh,0b6h,0deh,0c0h,0c3h,0deh,020h,0c4h,0deh,0b3h	;c029
	defb 0bch,0c0h,0bah,0c4h,0c0h,0deh,0dbh,0b3h,021h,020h,0c4h,0b8h,0c6h,0cah,0cah,0cah,020h,0ceh,0afh,0bfh,0d8h,0bch,0c3h,0b2h	;c041
	defb 0c0h,0a1h,022h,03ah	;c059
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c05d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c063   GOSUB 4000
	defb 000h
l36310_fin:
;     En el comedor estaban mi hermano, de traje, y mi hermana, muy arreglada. Entraron mis padres. ¿Que hacen vestidos de sport? Y mi madre esta delgada.
l36320:	defw l36320_fin,36320		;c069   36320
	defb 04dh,053h,024h,0efh,022h,0cch,0c0h,0d8h,0c4h,0d3h,020h,0dch,0b6h,0b6h,0deh,0b4h,0afh,0c0h,0d6h,0b3h,0c0h,0deh,0a1h,0b2h	;c06d   MS$="フタリトモ ワカカ゛エッタヨウタ゛。イエノマエテ゛ハ アノ_ヒ゛フ_カ゛ BMWヲミカ゛イテイタ。カオツキモナセ゛カアカルクカワッタヨウタ゛。":
	defb 0b4h,0c9h,0cfh,0b4h,0c3h,0deh,0cah,020h,0b1h,0c9h,05fh,0cbh,0deh,0cch,05fh,0b6h,0deh,020h,042h,04dh,057h,0a6h,0d0h,0b6h	;c085
	defb 0deh,0b2h,0c3h,0b2h,0c0h,0a1h,0b6h,0b5h,0c2h,0b7h,0d3h,0c5h,0beh,0deh,0b6h,0b1h,0b6h,0d9h,0b8h,0b6h,0dch,0afh,0c0h,0d6h	;c09d
	defb 0b3h,0c0h,0deh,0a1h,022h,03ah	;c0b5
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c0bb   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c0c1   GOSUB 4000
	defb 000h
l36320_fin:
;     Parecen mas jovenes. Delante de casa, el mismisimo Biff limpiaba un BMW. Hasta la cara le ha cambiado: parece mas alegre.
l36325:	defw l36325_fin,36325		;c0c7   36325
	defb 04dh,053h,024h,0efh,022h,05fh,0cbh,0deh,0cch,05fh,0b6h,0deh,020h,05fh,0c0h,0deh,0ddh,0ceh,0deh,0b0h,0d9h,05fh,0cah,0deh	;c0cb   MS$="_ヒ゛フ_カ゛ _タ゛ンホ゛ール_ハ゛コヲ カカエ イエニハイッテキタ。ハコノナカカラ ホンカ゛テ゛テキタ。":
	defb 0bah,0a6h,020h,0b6h,0b6h,0b4h,020h,0b2h,0b4h,0c6h,0cah,0b2h,0afh,0c3h,0b7h,0c0h,0a1h,0cah,0bah,0c9h,0c5h,0b6h,0b6h,0d7h	;c0e3
	defb 020h,0ceh,0ddh,0b6h,0deh,0c3h,0deh,0c3h,0b7h,0c0h,0a1h,022h,03ah	;c0fb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c108   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c10e   GOSUB 4000
	defb 000h
l36325_fin:
;     Biff entro en casa con una caja de carton. Dentro habia libros.
l36330:	defw l36330_fin,36330		;c114   36330
	defb 04dh,053h,024h,0efh,022h,05fh,0c0h,0b2h,0c4h,0d9h,05fh,0cah,020h,0a2h,05fh,0b1h,0a5h,0cfh,0afh,0c1h,0a5h,0d2h,0b0h,0c4h	;c118   MS$="_タイトル_ハ 「_ア・マッチ・メート゛イン・スヘ゜ース_」チョシャハ _シ゛ョーシ゛・マクフライ_タ゛。チチハ SFショウセツヲ シュッハ゜ンシタノタ゛。":
	defb 0deh,0b2h,0ddh,0a5h,0bdh,0cdh,0dfh,0b0h,0bdh,05fh,0a3h,0c1h,0aeh,0bch,0ach,0cah,020h,05fh,0bch,0deh,0aeh,0b0h,0bch,0deh	;c130
	defb 0a5h,0cfh,0b8h,0cch,0d7h,0b2h,05fh,0c0h,0deh,0a1h,0c1h,0c1h,0cah,020h,053h,046h,0bch,0aeh,0b3h,0beh,0c2h,0a6h,020h,0bch	;c148
	defb 0adh,0afh,0cah,0dfh,0ddh,0bch,0c0h,0c9h,0c0h,0deh,0a1h,022h,03ah	;c160
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c16d   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c173   GOSUB 4000
	defb 000h
l36330_fin:
;     El titulo es "A Match Made in Space" y el autor, George McFly. Mi padre ha publicado una novela de ciencia ficcion.
l36340:	defw l36340_fin,36340		;c179   36340
	defb 04dh,053h,024h,0efh,022h,05fh,0cbh,0deh,0cch,05fh,0cah,020h,0ceh,0deh,0b8h,0c6h,0b2h,0afh,0c0h,0a2h,0b7h,0d0h,0c9h,0b8h	;c17d   MS$="_ヒ゛フ_ハ ホ゛クニイッタ「キミノクルマモ _ワックス_ヲカケテオイタヨ。」ソシテ _キー_ヲ ワタシテクレタ。_カ゛レーシ゛_ニイッテミルト ソコニハ マエカラホシカッタ4WD _ヒ゜ックアッフ゜_カ゛オカレテイタ。":
	defb 0d9h,0cfh,0d3h,020h,05fh,0dch,0afh,0b8h,0bdh,05fh,0a6h,0b6h,0b9h,0c3h,0b5h,0b2h,0c0h,0d6h,0a1h,0a3h,0bfh,0bch,0c3h,020h	;c195
	defb 05fh,0b7h,0b0h,05fh,0a6h,020h,0dch,0c0h,0bch,0c3h,0b8h,0dah,0c0h,0a1h,05fh,0b6h,0deh,0dah,0b0h,0bch,0deh,05fh,0c6h,0b2h	;c1ad
	defb 0afh,0c3h,0d0h,0d9h,0c4h,020h,0bfh,0bah,0c6h,0cah,020h,0cfh,0b4h,0b6h,0d7h,0ceh,0bch,0b6h,0afh,0c0h,034h,057h,044h,020h	;c1c5
	defb 05fh,0cbh,0dfh,0afh,0b8h,0b1h,0afh,0cch,0dfh,05fh,0b6h,0deh,0b5h,0b6h,0dah,0c3h,0b2h,0c0h,0a1h,022h,03ah	;c1dd
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c1f2   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c1f8   GOSUB 4000
	defb 000h
l36340_fin:
;     Biff me dijo: "Tambien te he encerado el coche", y me dio la llave. Fui al garaje y alli estaba la camioneta 4x4 que yo tanto queria.
l36350:	defw l36350_fin,36350		;c1fe   36350
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0cah,0b0h,0b2h,05fh,020h,0b8h,0d9h,0cfh,0c6h,020h,0c9h,0beh,0c3h,0b8h,0dah,0c5h,0b2h	;c202   MS$="「_ハーイ_ クルマニ ノセテクレナイ?」 ウシロカラ コエヲカケタノハ _シ゛ェニファー_タ゛ッタ。ホ゛クハカノシ゛ョヲ タ゛キヨセ _キス_シヨウトシタトキ・・・":
	defb 03fh,0a3h,020h,0b3h,0bch,0dbh,0b6h,0d7h,020h,0bah,0b4h,0a6h,0b6h,0b9h,0c0h,0c9h,0cah,020h,05fh,0bch,0deh,0aah,0c6h,0cch	;c21a
	defb 0a7h,0b0h,05fh,0c0h,0deh,0afh,0c0h,0a1h,0ceh,0deh,0b8h,0cah,0b6h,0c9h,0bch,0deh,0aeh,0a6h,020h,0c0h,0deh,0b7h,0d6h,0beh	;c232
	defb 020h,05fh,0b7h,0bdh,05fh,0bch,0d6h,0b3h,0c4h,0bch,0c0h,0c4h,0b7h,0a5h,0a5h,0a5h,022h,03ah	;c24a
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c25c   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c262   GOSUB 4000
	defb 000h
l36350_fin:
;     "Hola, ¿me llevas en tu coche?", dijo alguien detras de mi. Era Jennifer. La abrace, y cuando iba a besarla...
l36360:	defw l36360_fin,36360		;c268   36360
	defb 050h,04eh,0efh,00fh,03ch,03ah	;c26c   PN=60:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;c272   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0bah,0deh,0b3h,0b5h,0ddh,0c4h,0c4h,0d3h,0c6h,020h,05fh,0c3h,0deh,0dbh,0d8h,0b1h,0ddh,05fh,0b6h	;c278   MS$="コ゛ウオントトモニ _テ゛ロリアン_カ゛ヤッテキタ。ナカカラ_ト゛ク_カ゛オリテキタ。キンイロノ_マント_ト ヘンナ_マスク_ヲシテイル。「スク゛イッショニキテクレ。ミライニカエルンタ゛。」":
	defb 0deh,0d4h,0afh,0c3h,0b7h,0c0h,0a1h,0c5h,0b6h,0b6h,0d7h,05fh,0c4h,0deh,0b8h,05fh,0b6h,0deh,0b5h,0d8h,0c3h,0b7h,0c0h,0a1h	;c290
	defb 0b7h,0ddh,0b2h,0dbh,0c9h,05fh,0cfh,0ddh,0c4h,05fh,0c4h,020h,0cdh,0ddh,0c5h,05fh,0cfh,0bdh,0b8h,05fh,0a6h,0bch,0c3h,0b2h	;c2a8
	defb 0d9h,0a1h,0a2h,0bdh,0b8h,0deh,0b2h,0afh,0bch,0aeh,0c6h,0b7h,0c3h,0b8h,0dah,0a1h,0d0h,0d7h,0b2h,0c6h,0b6h,0b4h,0d9h,0ddh	;c2c0
	defb 0c0h,0deh,0a1h,0a3h,022h,03ah	;c2d8
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c2de   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c2e4   GOSUB 4000
	defb 000h
l36360_fin:
;     Con un estruendo llego el DeLorean. De el bajo Doc, con una capa dorada y una mascara rara. "Ven conmigo ahora mismo. ¡Volvemos al futuro!"
l36370:	defw l36370_fin,36370		;c2ea   36370
	defb 04dh,053h,024h,0efh,022h,0a2h,0b2h,0afh,0c0h,0b2h,020h,0c4h,0deh,0b3h,0bch,0c0h,0ddh,0c3h,0deh,0bdh,03fh,0a3h,0a2h,0b7h	;c2ee   MS$="「イッタイ ト゛ウシタンテ゛ス?」「キミタチノ コト゛モカ゛ タイヘンナンタ゛ チョウト゛イイ フタリトモ クルマニノッテ!」 _ト゛ク_ハ_コ゛ミハ゛コ_カラ_コ゛ミ_ヲヒロイ ソウテン_ホッハ゜ー_ニ ホウリコンタ゛。":
	defb 0d0h,0c0h,0c1h,0c9h,020h,0bah,0c4h,0deh,0d3h,0b6h,0deh,020h,0c0h,0b2h,0cdh,0ddh,0c5h,0ddh,0c0h,0deh,020h,0c1h,0aeh,0b3h	;c306
	defb 0c4h,0deh,0b2h,0b2h,020h,0cch,0c0h,0d8h,0c4h,0d3h,020h,0b8h,0d9h,0cfh,0c6h,0c9h,0afh,0c3h,021h,0a3h,020h,05fh,0c4h,0deh	;c31e
	defb 0b8h,05fh,0cah,05fh,0bah,0deh,0d0h,0cah,0deh,0bah,05fh,0b6h,0d7h,05fh,0bah,0deh,0d0h,05fh,0a6h,0cbh,0dbh,0b2h,020h,0bfh	;c336
	defb 0b3h,0c3h,0ddh,05fh,0ceh,0afh,0cah,0dfh,0b0h,05fh,0c6h,020h,0ceh,0b3h,0d8h,0bah,0ddh,0c0h,0deh,0a1h,022h,03ah	;c34e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c364   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c36a   GOSUB 4000
	defb 000h
l36370_fin:
;     "¿Pero que pasa?" "¡Vuestros hijos tienen un problema! Me vienes bien con ella: ¡subid los dos!" Doc cogio basura del cubo y la echo en la tolva.
l36380:	defw l36380_fin,36380		;c370   36380
	defb 04dh,053h,024h,0efh,022h,0bbh,0ddh,0c6h,0ddh,020h,0b6h,0deh,0b8h,0d9h,0cfh,0c6h,020h,0c9h,0d8h,0bah,0ddh,0c0h,0deh,0a1h	;c374   MS$="サンニン カ゛クルマニ ノリコンタ゛。_ト゛ク_ハ ウンテンセキタ゛。":
	defb 05fh,0c4h,0deh,0b8h,05fh,0cah,020h,0b3h,0ddh,0c3h,0ddh,0beh,0b7h,0c0h,0deh,0a1h,022h,03ah	;c38c
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c39e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c3a4   GOSUB 4000
	defb 000h
l36380_fin:
;     Subimos los tres. Conduce Doc.
l36390:	defw l36390_fin,36390		;c3aa   36390
	defb 04dh,053h,024h,0efh,022h,0a2h,0b8h,0d9h,0cfh,020h,05fh,0cah,0deh,0afh,0b8h,05fh,0bch,0c0h,0ceh,0b3h,0b6h,0deh,0b2h,0b2h	;c3ae   MS$="「クルマ _ハ゛ック_シタホウカ゛イイテ゛スヨ。」「イヤ シンハ゜イイランヨ。」ソウイッテ _ト゛ク_ハ'MFHEC'トカカレタ_スイッチ_ヲイレタ。":
	defb 0c3h,0deh,0bdh,0d6h,0a1h,0a3h,0a2h,0b2h,0d4h,020h,0bch,0ddh,0cah,0dfh,0b2h,0b2h,0d7h,0ddh,0d6h,0a1h,0a3h,0bfh,0b3h,0b2h	;c3c6
	defb 0afh,0c3h,020h,05fh,0c4h,0deh,0b8h,05fh,0cah,027h,04dh,046h,048h,045h,043h,027h,0c4h,0b6h,0b6h,0dah,0c0h,05fh,0bdh,0b2h	;c3de
	defb 0afh,0c1h,05fh,0a6h,0b2h,0dah,0c0h,0a1h,022h,03ah	;c3f6
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c400   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c406   GOSUB 4000
	defb 000h
l36390_fin:
;     "Deberias dar marcha atras." "No te preocupes." Doc pulso un interruptor en el que pone "MFHEC".
l36400:	defw l36400_fin,36400		;c40c   36400
	defb 050h,04eh,0efh,00fh,03dh,03ah	;c410   PN=61:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;c416   GOSUB 1000:
	defb 04dh,053h,024h,0efh,022h,0bdh,0d9h,0c4h,020h,0b8h,0d9h,0cfh,0cah,0cch,0bch,0deh,0aeh,0b3h,0bch,0cah,0bch,0deh,0d2h,020h	;c41c   MS$="スルト クルマハフシ゛ョウシハシ゛メ イッキニ_スヒ゜ート゛_ヲアケ゛タ。ソシテ クルマハヒカリニツツマレ・・・ ヒカリノムコウニ ミライカ゛ミエタ。":
	defb 0b2h,0afh,0b7h,0c6h,05fh,0bdh,0cbh,0dfh,0b0h,0c4h,0deh,05fh,0a6h,0b1h,0b9h,0deh,0c0h,0a1h,0bfh,0bch,0c3h,020h,0b8h,0d9h	;c434
	defb 0cfh,0cah,0cbh,0b6h,0d8h,0c6h,0c2h,0c2h,0cfh,0dah,0a5h,0a5h,0a5h,020h,0cbh,0b6h,0d8h,0c9h,0d1h,0bah,0b3h,0c6h,020h,0d0h	;c44c
	defb 0d7h,0b2h,0b6h,0deh,0d0h,0b4h,0c0h,0a1h,022h,03ah	;c464
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c46e   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c474   GOSUB 4000:
	defb 04dh,053h,024h,0efh,022h,0b5h,0d2h,0c3h,0deh,0c4h,0b3h,021h,020h,0ceh,0deh,0b3h,0b9h,0ddh,0cah,020h,0bah,0dah,0c3h,0deh	;c47a   MS$="オメテ゛トウ! ホ゛ウケンハ コレテ゛ オワリテ゛ス アラタニハシ゛メマスカ?":
	defb 020h,0b5h,0dch,0d8h,0c3h,0deh,0bdh,020h,0b1h,0d7h,0c0h,0c6h,0cah,0bch,0deh,0d2h,0cfh,0bdh,0b6h,03fh,022h,03ah	;c492
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c4a8   GOSUB 2000:
	defb 089h,020h,00eh,04ah,09ch	;c4ae   GOTO 40010
	defb 000h
l36400_fin:
;     El coche empezo a elevarse y acelero de golpe. Se envolvio en luz... y al otro lado de la luz se veia el futuro.
;     ¡Enhorabuena! La aventura termina aqui. ¿Quieres empezar una nueva?

; FINAL 2: todo sigue como siempre
l36500:	defw l36500_fin,36500		;c4b4   36500
	defb 03ah,08fh,0e6h,045h,04eh,044h,032h	;c4b8   'END2
	defb 000h
l36500_fin:
l36510:	defw l36510_fin,36510		;c4c0   36510
	defb 04dh,053h,024h,0efh,022h,05fh,0c0h,0deh,0b2h,0c6h,0ddh,0b8h,0deh,0d9h,0b0h,0d1h,05fh,0c6h,0b2h,0b8h,0c4h,020h,0c1h,0c1h	;c4c4   MS$="_タ゛イニンク゛ルーム_ニイクト チチト ハハカ゛イタ。チチハ _ヒ゛フ_ノホウコクショヲ カイテイル。ハハハ ニチヨウヒ゛ノアサカラ タヘ゛ノコシノ_ケーキ_ヲ ホオハ゛ッテイル。":
	defb 0c4h,020h,0cah,0cah,0b6h,0deh,0b2h,0c0h,0a1h,0c1h,0c1h,0cah,020h,05fh,0cbh,0deh,0cch,05fh,0c9h,0ceh,0b3h,0bah,0b8h,0bch	;c4dc
	defb 0aeh,0a6h,020h,0b6h,0b2h,0c3h,0b2h,0d9h,0a1h,0cah,0cah,0cah,020h,0c6h,0c1h,0d6h,0b3h,0cbh,0deh,0c9h,0b1h,0bbh,0b6h,0d7h	;c4f4
	defb 020h,0c0h,0cdh,0deh,0c9h,0bah,0bch,0c9h,05fh,0b9h,0b0h,0b7h,05fh,0a6h,020h,0ceh,0b5h,0cah,0deh,0afh,0c3h,0b2h,0d9h,0a1h	;c50c
	defb 022h,03ah	;c524
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c526   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c52c   GOSUB 4000
	defb 000h
l36510_fin:
;     En el comedor estaban mis padres. Mi padre esta escribiendo un informe para Biff. Mi madre, domingo por la maniana, se atiborra de un pastel que sobro.
l36520:	defw l36520_fin,36520		;c532   36520
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,0c2h,0b2h,039h,0f5h,0b6h,0ddh,0ceh,0c4h,0deh,0cfh,0b4h,0cfh,0c3h,0deh,0c6h	;c536   MS$="ホ゛クハツイ9ゆカンホト゛マエマテ゛ニオコッタ テ゛キコ゛トニツイテ リョウシンニ ハナソウトハオモワナカッタ。タフ゛ンシンヨウシテクレナイタ゛ロウ。_テレヒ゛_テ゛ハアイカワラス゛シロクロシ゛タ゛イノ_コメテ゛ィー_ヲ サイホウソウシテイタ。":
	defb 0b5h,0bah,0afh,0c0h,020h,0c3h,0deh,0b7h,0bah,0deh,0c4h,0c6h,0c2h,0b2h,0c3h,020h,0d8h,0aeh,0b3h,0bch,0ddh,0c6h,020h,0cah	;c54e
	defb 0c5h,0bfh,0b3h,0c4h,0cah,0b5h,0d3h,0dch,0c5h,0b6h,0afh,0c0h,0a1h,0c0h,0cch,0deh,0ddh,0bch,0ddh,0d6h,0b3h,0bch,0c3h,0b8h	;c566
	defb 0dah,0c5h,0b2h,0c0h,0deh,0dbh,0b3h,0a1h,05fh,0c3h,0dah,0cbh,0deh,05fh,0c3h,0deh,0cah,0b1h,0b2h,0b6h,0dch,0d7h,0bdh,0deh	;c57e
	defb 0bch,0dbh,0b8h,0dbh,0bch,0deh,0c0h,0deh,0b2h,0c9h,05fh,0bah,0d2h,0c3h,0deh,0a8h,0b0h,05fh,0a6h,020h,0bbh,0b2h,0ceh,0b3h	;c596
	defb 0bfh,0b3h,0bch,0c3h,0b2h,0c0h,0a1h,022h,03ah	;c5ae
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c5b7   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c5bd   GOSUB 4000:
	defb 089h,020h,00eh,040h,09ch	;c5c3   GOTO 40000
	defb 000h
l36520_fin:
;     No quise contarles a mis padres lo que me habia pasado hasta hacia nueve horas. Seguramente no me creerian. En la tele reponian, como siempre, una comedia en blanco y negro.

; FINAL 4: Marty desaparece
l36600:	defw l36600_fin,36600		;c5c9   36600
	defb 03ah,08fh,0e6h,045h,04eh,044h,034h	;c5cd   'END4
	defb 000h
l36600_fin:
l36610:	defw l36610_fin,36610		;c5d5   36610
	defb 0afh,028h,019h,02ch,00fh,024h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,096h,029h,02ch,011h,02ch,042h,046h,03ah	;c5d9   LINE(8,36)-(386,150),0,BF:
	defb 08dh,020h,00eh,0b8h,00bh,03ah	;c5ef   GOSUB 3000:
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0c9h,0b6h,0d7h,0c0h,0deh,0cah,020h,0c4h,0b3h,0d2h,0b2h,0c6h,0c5h,0d8h,020h,0b2h	;c5f5   MS$="ホ゛クノカラタ゛ハ トウメイニナリ イシキカ゛トオノイテイク・・・。ソウ ホ゛クハシンタ゛。シ゛ンルイサイショノ _タイムトラヘ゛ラー_ノ ヒサンナ マツロテ゛アッタ。":
	defb 0bch,0b7h,0b6h,0deh,0c4h,0b5h,0c9h,0b2h,0c3h,0b2h,0b8h,0a5h,0a5h,0a5h,0a1h,0bfh,0b3h,020h,0ceh,0deh,0b8h,0cah,0bch,0ddh	;c60d
	defb 0c0h,0deh,0a1h,0bch,0deh,0ddh,0d9h,0b2h,0bbh,0b2h,0bch,0aeh,0c9h,020h,05fh,0c0h,0b2h,0d1h,0c4h,0d7h,0cdh,0deh,0d7h,0b0h	;c625
	defb 05fh,0c9h,020h,0cbh,0bbh,0ddh,0c5h,020h,0cfh,0c2h,0dbh,0c3h,0deh,0b1h,0afh,0c0h,0a1h,022h,03ah	;c63d
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c650   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c656   GOSUB 4000:
	defb 089h,020h,00eh,040h,09ch	;c65c   GOTO 40000
	defb 000h
l36610_fin:
;     Mi cuerpo se vuelve transparente y voy perdiendo el sentido... Si, he muerto. Ese fue el triste final del primer viajero del tiempo de la humanidad.

; FINAL 5: la Villa
l36700:	defw l36700_fin,36700		;c662   36700
	defb 03ah,08fh,0e6h,045h,04eh,044h,020h,035h	;c666   'END 5
	defb 000h
l36700_fin:
l36710:	defw l36710_fin,36710		;c66f   36710
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,01ch,082h,001h,02ch,00fh,096h,029h,02ch,018h,02ch,042h,046h,02ch,0f8h,03ah	;c673   LINE(0,0)-(386,150),7,BF,XOR:
	defb 08dh,020h,00eh,02ch,001h,03ah	;c68a   GOSUB 300:
	defb 04dh,053h,024h,0efh,022h,0bah,0bah,0cah,020h,0c4h,0deh,0bah,0c0h,0deh,0dbh,0b3h,03fh,020h,0ceh,0deh,0b8h,0cah,020h,0bch	;c690   MS$="ココハ ト゛コタ゛ロウ? ホ゛クハ シラナイヘヤノ _ヘ゛ット゛_テ゛ ネテイルヨウタ゛。マト゛カラ ミエルソトノケシキハ アキラカニ 1985め テ゛モ マシテ1955め テ゛モナイ フシキ゛ナフウケイタ゛。":
	defb 0d7h,0c5h,0b2h,0cdh,0d4h,0c9h,020h,05fh,0cdh,0deh,0afh,0c4h,0deh,05fh,0c3h,0deh,020h,0c8h,0c3h,0b2h,0d9h,0d6h,0b3h,0c0h	;c6a8
	defb 0deh,0a1h,0cfh,0c4h,0deh,0b6h,0d7h,020h,0d0h,0b4h,0d9h,0bfh,0c4h,0c9h,0b9h,0bch,0b7h,0cah,020h,0b1h,0b7h,0d7h,0b6h,0c6h	;c6c0
	defb 020h,031h,039h,038h,035h,0f2h,020h,0c3h,0deh,0d3h,020h,0cfh,0bch,0c3h,031h,039h,035h,035h,0f2h,020h,0c3h,0deh,0d3h,0c5h	;c6d8
	defb 0b2h,020h,0cch,0bch,0b7h,0deh,0c5h,0cch,0b3h,0b9h,0b2h,0c0h,0deh,0a1h,022h,03ah	;c6f0
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c700   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c706   GOSUB 4000
	defb 000h
l36710_fin:
;     ¿Donde estoy? Estoy tumbado en la cama de una habitacion que no conozco. Lo que se ve por la ventana es un lugar extranio, que desde luego no es 1985 y mucho menos 1955.
l36720:	defw l36720_fin,36720		;c70c   36720
	defb 04dh,053h,024h,0efh,022h,0a2h,0b5h,0d2h,0bbh,0deh,0d2h,0b6h,0c5h,03fh,0a3h,020h,0c4h,0deh,0bah,0c6h,0b2h,0c0h,0c9h,0c0h	;c710   MS$="「オメサ゛メカナ?」 ト゛コニイタノタ゛ロウ? トツセ゛ン ヒトリノ クロフクノオトコカ゛ コエヲ カケテキタ。":
	defb 0deh,0dbh,0b3h,03fh,020h,0c4h,0c2h,0beh,0deh,0ddh,020h,0cbh,0c4h,0d8h,0c9h,020h,0b8h,0dbh,0cch,0b8h,0c9h,0b5h,0c4h,0bah	;c728
	defb 0b6h,0deh,020h,0bah,0b4h,0a6h,020h,0b6h,0b9h,0c3h,0b7h,0c0h,0a1h,022h,03ah	;c740
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c74f   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c755   GOSUB 4000
	defb 000h
l36720_fin:
;     "¿Ya te has despertado?" ¿Donde se habia metido? De repente me habla un hombre vestido de negro.
l36730:	defw l36730_fin,36730		;c75b   36730
	defb 04dh,053h,024h,0efh,022h,0ceh,0deh,0b8h,0cah,020h,0bch,0c2h,0d3h,0ddh,0bch,0c0h,0a1h,0a2h,0bah,0bah,0cah,0c4h,0deh,0bah	;c75f   MS$="ホ゛クハ シツモンシタ。「ココハト゛コテ゛スカ?」オトコハコタエタ「ムラタ゛。」サイト゛シツモンシタ。「アナタハ タ゛レテ゛スカ?」 オトコハ ホ゛クノメヲミテコウイッタ。":
	defb 0c3h,0deh,0bdh,0b6h,03fh,0a3h,0b5h,0c4h,0bah,0cah,0bah,0c0h,0b4h,0c0h,0a2h,0d1h,0d7h,0c0h,0deh,0a1h,0a3h,0bbh,0b2h,0c4h	;c777
	defb 0deh,0bch,0c2h,0d3h,0ddh,0bch,0c0h,0a1h,0a2h,0b1h,0c5h,0c0h,0cah,020h,0c0h,0deh,0dah,0c3h,0deh,0bdh,0b6h,03fh,0a3h,020h	;c78f
	defb 0b5h,0c4h,0bah,0cah,020h,0ceh,0deh,0b8h,0c9h,0d2h,0a6h,0d0h,0c3h,0bah,0b3h,0b2h,0afh,0c0h,0a1h,022h,03ah	;c7a7
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c7bc   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c7c2   GOSUB 4000
	defb 000h
l36730_fin:
;     Le pregunte: "¿Donde estoy?". "En la Villa", contesto. Le pregunte otra vez: "¿Quien es usted?". Me miro a los ojos y dijo:
l36740:	defw l36740_fin,36740		;c7c8   36740
	defb 04dh,053h,024h,0efh,022h,0a2h,05fh,0c5h,0ddh,0cah,0deh,0b0h,05fh,032h,0c0h,0deh,0a1h,0bfh,0bch,0c3h,0b7h,0d0h,0cah,020h	;c7cc   MS$="「_ナンハ゛ー_2タ゛。ソシテキミハ キョウカラ _ナンハ゛ー_6タ゛。」":
	defb 0b7h,0aeh,0b3h,0b6h,0d7h,020h,05fh,0c5h,0ddh,0cah,0deh,0b0h,05fh,036h,0c0h,0deh,0a1h,0a3h,022h,03ah	;c7e4
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c7f8   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh	;c7fe   GOSUB 4000
	defb 000h
l36740_fin:
;     "Soy el numero 2. Y tu, desde hoy, eres el numero 6."

; Volver a empezar, con el disco 1, o NEW
l40000:	defw l40000_fin,40000		;c804   40000
	defb 04dh,053h,024h,0efh,022h,0b1h,0c5h,0c0h,0c9h,020h,0ceh,0deh,0b3h,0b9h,0ddh,0cah,020h,0bah,0bah,0c3h,0deh,020h,0b5h,0dch	;c808   MS$="アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス。 モウイチト゛ チョウセン シマスカ?":
	defb 0d8h,0c3h,0deh,0bdh,0a1h,020h,0d3h,0b3h,0b2h,0c1h,0c4h,0deh,020h,0c1h,0aeh,0b3h,0beh,0ddh,020h,0bch,0cfh,0bdh,0b6h,03fh	;c820
	defb 022h,03ah	;c838
	defb 08dh,020h,00eh,0d0h,007h	;c83a   GOSUB 2000
	defb 000h
l40000_fin:
;     Tu aventura termina aqui. ¿Quieres volver a intentarlo?
l40010:	defw l40010_fin,40010		;c840   40010
	defb 08dh,020h,00eh,0f4h,001h,03ah	;c844   GOSUB 500:
	defb 08bh,020h,053h,031h,020h,0dah	;c84a   IF S1 THEN
	defb 020h,094h,020h	;c850    NEW 
	defb 03ah,0a1h,020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,04eh,06fh,031h,0a6h,020h,0b2h,0dah,0c3h,0b8h	;c853   ELSE MS$="_テ゛ィスク_No1ヲ イレテクタ゛サイ。":
	defb 0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;c86b
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c872   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c878   GOSUB 4000:
	defb 08ah,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h	;c87e   RUN "autoexec.bas
	defb 000h
l40010_fin:
;     Mete el disco numero 1, por favor.

; Los errores: 53 (fichero que no esta), 69 (error de lectura) y 68 (protegido), avisa y reintenta; 54 (ya abierto), solo pide la barra; cualquier otro, un pitido y otra vez lo mismo. Sin disco el error es el 70, asi que pita y no dice que pasa
l45000:	defw l45000_fin,45000		;c88e   45000
	defb 03ah,08fh,0e6h,045h,052h,052h,04fh,052h	;c892   'ERROR
	defb 000h
l45000_fin:
l45005:	defw l45005_fin,45005		;c89b   45005
	defb 08dh,020h,00eh,02ch,001h	;c89f   GOSUB 300
	defb 000h
l45005_fin:
l45010:	defw l45010_fin,45010		;c8a5   45010
	defb 08bh,020h,0e2h,0efh,00fh,036h,020h,0dah	;c8a9   IF ERR=54 THEN
	defb 020h,0b4h,020h,023h,013h,03ah	;c8b1    CLOSE #2:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c8b7   GOSUB 4000:
	defb 0a7h	;c8bd   RESUME
	defb 000h
l45010_fin:
l45020:	defw l45020_fin,45020		;c8bf   45020
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;c8c3   IF ERR=53 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,05fh,0b6h,0deh,020h,0c1h,0b6h,0deh,0b2h,0cfh,0bdh	;c8cb    MS$="_テ゛ィスケット_カ゛ チカ゛イマス _テ゛ィスク_ヲ カクニン シテクタ゛サイ。":
	defb 020h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0a6h,020h,0b6h,0b8h,0c6h,0ddh,020h,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h	;c8e3
	defb 03ah	;c8fb
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c8fc   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c902   GOSUB 4000:
	defb 0a7h	;c908   RESUME
	defb 000h
l45020_fin:
;     El disquete no es el que toca. Compruebalo, por favor.
l45030:	defw l45030_fin,45030		;c90a   45030
	defb 08bh,020h,0e2h,0efh,00fh,045h,020h,0dah	;c90e   IF ERR=69 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,05fh,0b6h,0deh,020h,0cah,0b2h,0afh,0c3h,0b2h,0cfh	;c916    MS$="_テ゛ィスケット_カ゛ ハイッテイマセン _テ゛ィスク_ヲ イレテクタ゛サイ。":
	defb 0beh,0ddh,020h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0a6h,020h,0b2h,0dah,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,022h,03ah	;c92e
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c945   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c94b   GOSUB 4000:
	defb 0a7h	;c951   RESUME
	defb 000h
l45030_fin:
;     No hay ningun disquete puesto. Mete el disco, por favor.
l45040:	defw l45040_fin,45040		;c953   45040
	defb 08bh,020h,0e2h,0efh,00fh,044h,020h,0dah	;c957   IF ERR=68 THEN
	defb 020h,04dh,053h,024h,0efh,022h,05fh,0c3h,0deh,0a8h,0bdh,0b8h,05fh,0c6h,020h,05fh,0d7h,0b2h,0c4h,0cch,0dfh,0dbh,0c3h,0b8h	;c95f    MS$="_テ゛ィスク_ニ _ライトフ゜ロテクト_カ゛ カカッテイマス ハス゛シテクタ゛サイ。":
	defb 0c4h,05fh,0b6h,0deh,020h,0b6h,0b6h,0afh,0c3h,0b2h,0cfh,0bdh,020h,0cah,0bdh,0deh,0bch,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h	;c977
	defb 022h,03ah	;c98f
	defb 08dh,020h,00eh,0d0h,007h,03ah	;c991   GOSUB 2000:
	defb 08dh,020h,00eh,0a0h,00fh,03ah	;c997   GOSUB 4000:
	defb 0b4h,020h,023h,013h,03ah	;c99d   CLOSE #2:
	defb 0a7h,00eh,070h,017h	;c9a2   RESUME6000
	defb 000h
l45040_fin:
;     El disco esta protegido contra escritura. Quitale la proteccion, por favor.
l45050:	defw l45050_fin,45050		;c9a7   45050
	defb 0c0h,03ah	;c9ab   BEEP:
	defb 0a7h	;c9ad   RESUME
	defb 000h
l45050_fin:

; No hay mas lineas
	defw 00000h		;c9af
