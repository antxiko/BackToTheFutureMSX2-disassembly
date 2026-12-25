; Back to the Future (Pony, 1986; programa de Data West) para MSX2, en dos discos: el arranque: titulo y partida grabada, 55 lineas
; Es el fichero AUTOEXEC.BAS. El mismo programa, solo en texto: src/autoexec.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; La orden para volver a grabar el programa, a mano desde el editor
l1:	defw l1_fin,1		;8001   1
	defb 03ah,08fh,0e6h,020h,073h,061h,076h,065h,020h,022h,061h,075h,074h,06fh,065h,078h,065h,063h,02eh,062h,061h,073h	;8005   ' save "autoexec.bas
	defb 000h
l1_fin:

; El letrero del programador: "Buck to the future" (asi, con u), STARTUP, (C)DATA WEST PONICA NEWON
l100:	defw l100_fin,100		;801c   100
	defb 03ah,08fh,0e6h,020h,020h,020h,042h,075h,063h,06bh,020h,074h,06fh,020h,074h,068h,065h,020h,066h,075h,074h,075h,072h,065h	;8020   '   Buck to the future
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;8039   110
	defb 03ah,08fh,0e6h,020h,020h,020h,020h,020h,020h,020h,053h,054h,041h,052h,054h,055h,050h	;803d   '       STARTUP
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;804f   120
	defb 03ah,08fh,0e6h,020h,020h,020h,020h,020h,020h,020h,020h,028h,043h,029h,044h,041h,054h,041h,020h,057h,045h,053h,054h,020h	;8053   '        (C)DATA WEST  PONICA  NEWON
	defb 020h,050h,04fh,04eh,049h,043h,041h,020h,020h,04eh,045h,057h,04fh,04eh	;806b
	defb 000h
l120_fin:

; Reserva la memoria de 0xDA00 en adelante para el codigo maquina; los errores van a la 450 y CTRL+STOP no hace nada
l130:	defw l130_fin,130		;807a   130
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0d9h,03ah	;807e   CLEAR300,&HD9FF:
	defb 0cdh,0b7h,0efh,013h,03ah	;8087   MAXFILES=2:
	defb 095h,020h,0a6h,020h,089h,020h,020h,00eh,0c2h,001h	;808c   ON ERROR GOTO  450
	defb 000h
l130_fin:
l133:	defw l133_fin,133		;8097   133
	defb 095h,020h,090h,020h,08dh,020h,00eh,058h,002h,03ah	;809b   ON STOP GOSUB 600:
	defb 090h,020h,095h	;80a5   STOP ON
	defb 000h
l133_fin:

; Todas las variables, enteras; SCREEN 7 (512 x 212, 16 colores) en negro
l135:	defw l135_fin,135		;80a9   135
	defb 0ach,020h,041h,0f2h,05ah,03ah	;80ad   DEFINT A-Z:
	defb 086h,020h,041h,024h,028h,00fh,00bh,029h,02ch,04dh,04fh,054h,028h,00fh,00bh,029h,02ch,056h,052h,028h,00fh,00eh,029h,03ah	;80b3   DIM A$(11),MOT(11),VR(14):
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h	;80cb   COLOR 15,0,0
	defb 000h
l135_fin:
l141:	defw l141_fin,141		;80d4   141
	defb 0c5h,020h,018h,03ah	;80d8   SCREEN 7:
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h	;80dc   COLOR 15,0,0
	defb 000h
l141_fin:

; La paleta: solo se usan ocho colores, los ocho que salen de encender o apagar del todo el rojo, el verde y el azul
l143:	defw l143_fin,143		;80e5   143
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;80e9   COLOR=(0,0,0,0):
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,018h,029h,03ah	;80f5   COLOR=(1,0,0,7):
	defb 0bdh,0efh,028h,013h,02ch,018h,02ch,011h,02ch,011h,029h	;8101   COLOR=(2,7,0,0)
	defb 000h
l143_fin:
l145:	defw l145_fin,145		;810d   145
	defb 0bdh,0efh,028h,014h,02ch,018h,02ch,011h,02ch,018h,029h,03ah	;8111   COLOR=(3,7,0,7):
	defb 0bdh,0efh,028h,015h,02ch,011h,02ch,018h,02ch,011h,029h,03ah	;811d   COLOR=(4,0,7,0):
	defb 0bdh,0efh,028h,016h,02ch,011h,02ch,018h,02ch,018h,029h	;8129   COLOR=(5,0,7,7)
	defb 000h
l145_fin:
l147:	defw l147_fin,147		;8135   147
	defb 0bdh,0efh,028h,017h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8139   COLOR=(6,7,7,0):
	defb 0bdh,0efh,028h,018h,02ch,018h,02ch,018h,02ch,018h,029h	;8145   COLOR=(7,7,7,7)
	defb 000h
l147_fin:

; Carga CPU.OBJ; USR0 es 0xDC20, el candado
l150:	defw l150_fin,150		;8151   150
	defb 0cfh,020h,022h,063h,070h,075h,02eh,06fh,062h,06ah,022h,03ah	;8155   BLOAD "cpu.obj":
	defb 097h,0ddh,011h,0efh,00ch,020h,0dch	;8161   DEFUSR0=&HDC20
	defb 000h
l150_fin:

; Para el dibujo del titulo: sector 12 (PIC0 tiene que ser el primer fichero del disco), columna 8, fila 1
l155:	defw l155_fin,155		;8169   155
	defb 098h,020h,00ch,000h,0dch,02ch,00fh,00ch,03ah	;816d   POKE &HDC00,12:
	defb 098h,020h,00ch,001h,0dch,02ch,011h,03ah	;8176   POKE &HDC01,0:
	defb 098h,020h,00ch,002h,0dch,02ch,019h,03ah	;817e   POKE &HDC02,8:
	defb 098h,020h,00ch,003h,0dch,02ch,011h,03ah	;8186   POKE &HDC03,0:
	defb 098h,020h,00ch,004h,0dch,02ch,012h	;818e   POKE &HDC04,1
	defb 000h
l155_fin:

; Abre la pantalla grafica para escribir en ella
l160:	defw l160_fin,160		;8196   160
	defb 0b0h,020h,022h,067h,072h,070h,03ah,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,020h,023h,012h,03ah	;819a   OPEN "grp:" FOR OUTPUT AS #1:
	defb 0c3h,028h,011h,02ch,00fh,0a0h,029h	;81ae   PRESET(0,160)
	defb 000h
l160_fin:

; Candado y titulo; espera una tecla; pregunta si seguir la partida grabada, borra la derecha del titulo (los creditos) y pone el Yes / No
l170:	defw l170_fin,170		;81b6   170
	defb 041h,0efh,0ddh,011h,028h,041h,029h,03ah	;81ba   A=USR0(A):
	defb 08dh,020h,00eh,0b8h,001h,03ah	;81c2   GOSUB 440:
	defb 04dh,053h,024h,0efh,0ffh,099h,028h,00fh,014h,029h,0f1h,022h,0efh,094h,0e9h,020h,0e2h,0e2h,0deh,097h,086h,020h,09ch,0efh	;81c8   MS$=SPACE$(20)+"まえの つつ゛きを しますか?":
	defb 09dh,096h,03fh,022h,03ah	;81e0
	defb 08dh,020h,00eh,0a4h,001h,03ah	;81e5   GOSUB 420:
	defb 0afh,028h,01ch,092h,001h,02ch,00fh,00fh,029h,0f2h,028h,01ch,07fh,002h,02ch,00fh,094h,029h,02ch,011h,02ch,042h,046h,03ah	;81eb   LINE(402,15)-(639,148),0,BF:
	defb 08dh,020h,00eh,0f0h,000h	;8203   GOSUB 240
	defb 000h
l170_fin:
;     ¿Quieres seguir donde lo dejaste?

; Los dibujos que vienen van en la columna 10, fila 36, debajo del rotulo del titulo, que ya no se borra
l175:	defw l175_fin,175		;8209   175
	defb 098h,020h,00ch,002h,0dch,02ch,00fh,00ah,03ah	;820d   POKE &HDC02,10:
	defb 098h,020h,00ch,004h,0dch,02ch,00fh,024h	;8216   POKE &HDC04,36
	defb 000h
l175_fin:

; No: escena 1 y a NO1
l180:	defw l180_fin,180		;821f   180
	defb 08bh,020h,053h,031h,020h,0dah	;8223   IF S1 THEN
	defb 020h,056h,052h,028h,018h,029h,0efh,012h,03ah	;8229    VR(7)=1:
	defb 08dh,020h,00eh,0e8h,003h,03ah	;8232   GOSUB 1000:
	defb 08ah,020h,022h,04eh,06fh,031h,022h	;8238   RUN "No1"
	defb 000h
l180_fin:

; Si: lee SAVE. Tiene que empezar por BTTFb; detras van catorce variables y las doce cosas del equipaje
l190:	defw l190_fin,190		;8240   190
	defb 0b0h,020h,022h,073h,061h,076h,065h,022h,020h,082h,020h,085h,020h,041h,053h,020h,023h,013h,03ah	;8244   OPEN "save" FOR INPUT AS #2:
	defb 085h,020h,023h,013h,02ch,049h,024h,03ah	;8257   INPUT #2,I$:
	defb 08bh,020h,049h,024h,0f0h,0eeh,022h,042h,054h,054h,046h,062h,022h,020h,0dah	;825f   IF I$<>"BTTFb" THEN
	defb 020h,0a6h,020h,00fh,035h,020h	;826e    ERROR 53 
	defb 03ah,0a1h,020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8274   ELSE FOR I=1 TO 14:
	defb 085h,020h,023h,013h,02ch,056h,052h,028h,049h,029h,03ah	;8282   INPUT #2,VR(I):
	defb 083h,03ah	;828d   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;828f   FOR I=0 TO 11:
	defb 085h,020h,023h,013h,02ch,04dh,04fh,054h,028h,049h,029h,03ah	;829a   INPUT #2,MOT(I):
	defb 083h,03ah	;82a6   NEXT:
	defb 0b4h,020h,023h,013h	;82a8   CLOSE #2
	defb 000h
l190_fin:

; Un comentario, y no deberia serlo: aqui las variables sueltas (SC=VR(7) y las demas) tomaban lo leido. Al estar anulada, SC vale 0 en las tres lineas que siguen
l200:	defw l200_fin,200		;82ad   200
	defb 03ah,08fh,0e6h,041h,044h,03dh,056h,052h,028h,031h,029h,03ah,044h,045h,03dh,056h,052h,028h,032h,029h,03ah,042h,046h,03dh	;82b1   'AD=VR(1):DE=VR(2):BF=VR(3):DA=VR(4):EI=VR(5):PA=VR(6):SC=VR(7):SS=0:TU=VR(9):VD=VR(10):PM=VR(11):TT=VR(12):HEC=VR(13):TE=VR(14)
	defb 056h,052h,028h,033h,029h,03ah,044h,041h,03dh,056h,052h,028h,034h,029h,03ah,045h,049h,03dh,056h,052h,028h,035h,029h,03ah	;82c9
	defb 050h,041h,03dh,056h,052h,028h,036h,029h,03ah,053h,043h,03dh,056h,052h,028h,037h,029h,03ah,053h,053h,03dh,030h,03ah,054h	;82e1
	defb 055h,03dh,056h,052h,028h,039h,029h,03ah,056h,044h,03dh,056h,052h,028h,031h,030h,029h,03ah,050h,04dh,03dh,056h,052h,028h	;82f9
	defb 031h,031h,029h,03ah,054h,054h,03dh,056h,052h,028h,031h,032h,029h,03ah,048h,045h,043h,03dh,056h,052h,028h,031h,033h,029h	;8311
	defb 03ah,054h,045h,03dh,056h,052h,028h,031h,034h,029h	;8329
	defb 000h
l200_fin:

; Las deja en la memoria para el programa que sigue
l205:	defw l205_fin,205		;8334   205
	defb 08dh,020h,00eh,0e8h,003h	;8338   GOSUB 1000
	defb 000h
l205_fin:

; Siempre va a NO1, porque SC es 0. Funciona porque NO1 pasa a NO2 las escenas de la 16 en adelante, y NO2 a NO3 las de la 32
l210:	defw l210_fin,210		;833e   210
	defb 08bh,020h,053h,043h,0f0h,00fh,020h,020h,0dah	;8342   IF SC<32 THEN
	defb 020h,08dh,020h,00eh,0aeh,001h,03ah	;834b    GOSUB 430:
	defb 08ah,020h,022h,04eh,06fh,031h,022h	;8352   RUN "No1"
	defb 000h
l210_fin:

; No se llega nunca (SC es 0): pedir el disco 2 e ir directo a NO3
l220:	defw l220_fin,220		;835a   220
	defb 08bh,020h,053h,043h,0eeh,00fh,01fh,020h,0dah	;835e   IF SC>31 THEN
	defb 020h,04dh,053h,024h,0efh,022h,020h,0c3h,0deh,0a8h,0bdh,0b9h,0afh,0c4h,086h,020h,04eh,06fh,032h,0e6h,020h,092h,0fah,096h	;8367    MS$=" テ゛ィスケットを No2に いれかえて くた゛さい":
	defb 094h,0e3h,020h,098h,0e0h,0deh,09bh,092h,022h,03ah	;837f
	defb 08dh,020h,00eh,0a4h,001h,03ah	;8389   GOSUB 420:
	defb 08dh,020h,00eh,0b8h,001h,03ah	;838f   GOSUB 440:
	defb 053h,053h,0efh,012h,03ah	;8395   SS=1:
	defb 098h,020h,044h,0f1h,019h,02ch,012h,03ah	;839a   POKE D+8,1:
	defb 08ah,020h,022h,04eh,06fh,033h,022h	;83a2   RUN "No3"
	defb 000h
l220_fin:
;     Cambia el disquete por el numero 2, por favor

; No se llega nunca: ir directo a NO2
l230:	defw l230_fin,230		;83aa   230
	defb 08bh,020h,053h,043h,0eeh,00fh,00fh,020h,0dah	;83ae   IF SC>15 THEN
	defb 020h,08dh,020h,00eh,0aeh,001h,03ah	;83b7    GOSUB 430:
	defb 08ah,020h,022h,04eh,06fh,032h,022h	;83be   RUN "No2"
	defb 000h
l230_fin:

; La pregunta Yes / No: el cursor es una barra azul en XOR; arriba y abajo la mueven y RETURN acepta. S1 = 0 es que si
l240:	defw l240_fin,240		;83c6   240
	defb 03ah,08fh,0e6h,059h,045h,053h,020h,04eh,04fh	;83ca   'YES NO
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;83d4   250
	defb 08dh,020h,00eh,0aeh,001h	;83d8   GOSUB 430
	defb 000h
l250_fin:
l265:	defw l265_fin,265		;83de   265
	defb 0c3h,020h,028h,01ch,090h,001h,02ch,00fh,010h,029h,03ah	;83e2   PRESET (400,16):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,020h,06fh,072h,020h,04eh,06fh,03fh,022h	;83ed   PRINT #1,"Yes or No?"
	defb 000h
l265_fin:
;     ¿Si o no?
l270:	defw l270_fin,270		;83ff   270
	defb 0c3h,020h,028h,01ch,0a6h,001h,02ch,00fh,020h,029h,03ah	;8403   PRESET (422,32):
	defb 091h,020h,023h,012h,02ch,022h,059h,065h,073h,022h,03ah	;840e   PRINT #1,"Yes":
	defb 0c3h,020h,028h,01ch,0a6h,001h,02ch,00fh,030h,029h,03ah	;8419   PRESET (422,48):
	defb 091h,020h,023h,012h,02ch,022h,04eh,06fh,022h	;8424   PRINT #1,"No"
	defb 000h
l270_fin:
;     Si
l280:	defw l280_fin,280		;842e   280
	defb 08bh,020h,059h,04eh,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,089h,020h,00eh,059h,001h	;8432   IF YN$=CHR$(13) GOTO 345
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;8445   290
	defb 0afh,028h,01ch,0a4h,001h,02ch,00fh,020h,0f1h,053h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h,053h	;8449   LINE(420,32+S*16)-(464,38+S*16),1,BF,XOR:
	defb 0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h,03ah	;8461
	defb 053h,0efh,053h,031h	;846d   S=S1
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8472   300
	defb 059h,04eh,024h,0efh,085h,024h,028h,012h,029h,03ah	;8476   YN$=INPUT$(1):
	defb 059h,04eh,0efh,0ffh,095h,028h,059h,04eh,024h,029h,03ah	;8480   YN=ASC(YN$):
	defb 053h,031h,0efh,053h,031h,0f1h,028h,059h,04eh,0efh,00fh,01eh,029h,0f2h,028h,059h,04eh,0efh,00fh,01fh,029h	;848b   S1=S1+(YN=30)-(YN=31)
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;84a1   310
	defb 08bh,020h,053h,031h,0f0h,011h,020h,0dah	;84a5   IF S1<0 THEN
	defb 020h,053h,031h,0efh,011h	;84ad    S1=0
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;84b3   320
	defb 08bh,020h,053h,031h,0eeh,012h,020h,0dah	;84b7   IF S1>1 THEN
	defb 020h,053h,031h,0efh,012h	;84bf    S1=1
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;84c5   330
	defb 0afh,028h,01ch,0a4h,001h,02ch,00fh,020h,0f1h,053h,031h,0f3h,00fh,010h,029h,0f2h,028h,01ch,0d0h,001h,02ch,00fh,026h,0f1h	;84c9   LINE(420,32+S1*16)-(464,38+S1*16),1,BF,XOR
	defb 053h,031h,0f3h,00fh,010h,029h,02ch,012h,02ch,042h,046h,02ch,0f8h	;84e1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;84ef   340
	defb 089h,020h,00eh,018h,001h	;84f3   GOTO 280
	defb 000h
l340_fin:
l345:	defw l345_fin,345		;84f9   345
	defb 0d8h,020h,011h,02ch,00fh,019h,03ah	;84fd   LOCATE 0,25:
	defb 08eh	;8504   RETURN
	defb 000h
l345_fin:

; Restos: aqui se leia un dibujo de otra manera, con una cabecera BTTFa y USR1. Nadie llama a esta rutina, y la 360 la corta con un RETURN
l350:	defw l350_fin,350		;8506   350
	defb 03ah,08fh,0e6h,050h,049h,043h,054h,055h,052h,045h	;850a   'PICTURE
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8515   360
	defb 08eh	;8519   RETURN
	defb 000h
l360_fin:
l365:	defw l365_fin,365		;851b   365
	defb 043h,025h,028h,011h,029h,0efh,00fh,032h,03ah	;851f   C%(0)=50:
	defb 043h,025h,028h,012h,029h,0efh,011h,03ah	;8528   C%(1)=0:
	defb 043h,025h,028h,013h,029h,0efh,01ch,07fh,002h,03ah	;8530   C%(2)=639:
	defb 043h,025h,028h,014h,029h,0efh,00fh,0c7h,03ah	;853a   C%(3)=199:
	defb 043h,025h,028h,015h,029h,0efh,011h	;8543   C%(4)=0
	defb 000h
l365_fin:
l370:	defw l370_fin,370		;854b   370
	defb 0b0h,022h,049h,022h,02ch,012h,02ch,046h,049h,024h	;854f   OPEN"I",1,FI$
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;855a   380
	defb 049h,024h,0efh,085h,024h,028h,016h,02ch,012h,029h,03ah	;855e   I$=INPUT$(5,1):
	defb 08bh,020h,049h,024h,0f0h,0eeh,022h,042h,054h,054h,046h,061h,022h,020h,0dah	;8569   IF I$<>"BTTFa" THEN
	defb 020h,04dh,053h,024h,0efh,022h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b6h,0deh,020h,0c1h,0b6h,0deh,0b2h,0cfh,0bdh,020h,0c3h,0deh	;8578    MS$=" テ゛ィスクカ゛ チカ゛イマス テ゛ィスケットヲ イレカエテクタ゛サイ":
	defb 0a8h,0bdh,0b9h,0afh,0c4h,0a6h,020h,0b2h,0dah,0b6h,0b4h,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,022h,03ah	;8590
	defb 08dh,020h,00eh,0a4h,001h,03ah	;85a3   GOSUB 420:
	defb 08dh,020h,00eh,0b8h,001h	;85a9   GOSUB 440
	defb 000h
l380_fin:
;     El disco no es el que toca. Cambia el disquete
l390:	defw l390_fin,390		;85af   390
	defb 041h,025h,0efh,0ddh,012h,028h,0e7h,028h,043h,025h,028h,011h,029h,029h,029h	;85b3   A%=USR1(VARPTR(C%(0)))
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;85c3   400
	defb 0b4h,03ah	;85c7   CLOSE:
	defb 08eh	;85c9   RETURN
	defb 000h
l400_fin:

; Escribir un texto; borrar el centro de la pantalla; esperar una tecla
l410:	defw l410_fin,410		;85cb   410
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,048h,049h,052h,041h,047h,041h,04eh,041h,020h,02ah,02ah,02ah	;85cf   '*** HIRAGANA ***
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;85e3   420
	defb 091h,020h,023h,012h,02ch,04dh,053h,024h,03ah	;85e7   PRINT #1,MS$:
	defb 08eh	;85f0   RETURN
	defb 000h
l420_fin:
l425:	defw l425_fin,425		;85f2   425
	defb 04dh,053h,024h,0efh,022h,022h,03ah	;85f6   MS$="":
	defb 08eh	;85fd   RETURN
	defb 000h
l425_fin:
l430:	defw l430_fin,430		;85ff   430
	defb 0afh,028h,01ch,022h,001h,02ch,00fh,00fh,029h,0f2h,028h,01ch,000h,002h,02ch,00fh,0a0h,029h,02ch,011h,02ch,042h,046h,03ah	;8603   LINE(290,15)-(512,160),0,BF:
	defb 08eh	;861b   RETURN
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;861d   440
	defb 091h,020h,023h,012h,02ch,0dfh,00fh,014h,029h,03bh,03ah	;8621   PRINT #1,SPC(20);:
	defb 04dh,053h,024h,0efh,022h,0e5h,0e6h,096h,020h,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,022h,03ah	;862c   MS$="なにか キーを おしてくた゛さい":
	defb 08dh,020h,00eh,09ah,001h,03ah	;8643   GOSUB 410:
	defb 057h,024h,0efh,085h,024h,028h,012h,029h,03ah	;8649   W$=INPUT$(1):
	defb 08eh	;8652   RETURN
	defb 000h
l440_fin:
;     Pulsa cualquier tecla

; Los errores: 69 (error de lectura; el aviso dice que no hay disco) y 53 (fichero que no esta), avisa y reintenta; cualquier otro, reintenta sin decir nada
l450:	defw l450_fin,450		;8654   450
	defb 03ah,08fh,0e6h,020h,045h,052h,052h,04fh,052h	;8658   ' ERROR
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8662   460
	defb 08bh,020h,0e2h,0efh,00fh,045h,020h,0dah	;8666   IF ERR=69 THEN
	defb 020h,04dh,053h,024h,0efh,022h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b6h,0deh,020h,0cah,0b2h,0afh,0c3h,0b2h,0cfh,0beh,0ddh,022h	;866e    MS$=" テ゛ィスクカ゛ ハイッテイマセン":
	defb 03ah	;8686
	defb 08dh,020h,00eh,0a4h,001h,03ah	;8687   GOSUB 420:
	defb 08dh,020h,00eh,0b8h,001h,03ah	;868d   GOSUB 440:
	defb 0a7h	;8693   RESUME
	defb 000h
l460_fin:
;     No hay ningun disco puesto
l470:	defw l470_fin,470		;8695   470
	defb 08bh,020h,0e2h,0efh,00fh,035h,020h,0dah	;8699   IF ERR=53 THEN
	defb 020h,04dh,053h,024h,0efh,022h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b6h,0deh,020h,0c1h,0b6h,0deh,0b2h,0cfh,0bdh,020h,0c3h,0deh	;86a1    MS$=" テ゛ィスクカ゛ チカ゛イマス テ゛ィスケットヲ イレカエテ クタ゛サイ":
	defb 0a8h,0bdh,0b9h,0afh,0c4h,0a6h,020h,0b2h,0dah,0b6h,0b4h,0c3h,020h,0b8h,0c0h,0deh,0bbh,0b2h,022h,03ah	;86b9
	defb 08dh,020h,00eh,0a4h,001h,03ah	;86cd   GOSUB 420:
	defb 08dh,020h,00eh,0b8h,001h,03ah	;86d3   GOSUB 440:
	defb 0a7h	;86d9   RESUME
	defb 000h
l470_fin:
;     El disco no es el que toca. Cambia el disquete
l480:	defw l480_fin,480		;86db   480
	defb 0a7h	;86df   RESUME
	defb 000h
l480_fin:

; CTRL+STOP: nada
l600:	defw l600_fin,600		;86e1   600
	defb 08eh	;86e5   RETURN
	defb 000h
l600_fin:

; Las variables a 0xDC11-0xDC1E y el equipaje a 0xDC1F-0xDC2A, encima de la rutina del candado
l1000:	defw l1000_fin,1000		;86e7   1000
	defb 044h,0efh,00ch,010h,0dch	;86eb   D=&HDC10
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;86f1   1010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;86f5   FOR I=1 TO 14:
	defb 098h,020h,044h,0f1h,049h,02ch,0ffh,086h,028h,056h,052h,028h,049h,029h,029h,03ah	;8700   POKE D+I,ABS(VR(I)):
	defb 083h,03ah	;8710   NEXT:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00bh,03ah	;8712   FOR I=0 TO 11:
	defb 098h,020h,044h,0f1h,049h,0f1h,00fh,00fh,02ch,0ffh,086h,028h,04dh,04fh,054h,028h,049h,029h,029h,03ah	;871d   POKE D+I+15,ABS(MOT(I)):
	defb 083h	;8731   NEXT
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8733   1020
	defb 08eh	;8737   RETURN
	defb 000h
l1020_fin:

; No hay mas lineas
	defw 00000h		;8739
