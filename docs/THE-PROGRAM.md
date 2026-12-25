# The program

It is four BASIC programs, **958 lines**. The first brings up the title and the saved game; the other three carry the adventure and hand over to one another, because they do not fit in memory all together. The three share a good many routines.

The explanation comes before each piece.


## AUTOEXEC.BAS


The command to save the program again, by hand from the editor

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1</b> ' save "autoexec.bas</pre>

The programmer's label: "Buck to the future" (sic), STARTUP, (C)DATA WEST PONICA NEWON

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> '   Buck to the future</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> '       STARTUP</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> '        (C)DATA WEST  PONICA  NEWON</pre>

Keeps the memory from 0xDA00 up for the machine code; errors go to 450 and CTRL+STOP does nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> CLEAR300,&amp;HD9FF:MAXFILES=2:ON ERROR GOTO  450</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>133</b> ON STOP GOSUB 600:STOP ON</pre>

All variables are integers; SCREEN 7 (512 x 212, 16 colours) in black

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>135</b> DEFINT A-Z:DIM A$(11),MOT(11),VR(14):COLOR 15,0,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>141</b> SCREEN 7:COLOR 15,0,0</pre>

The palette: only eight colours are used, the eight you get by turning red, green and blue fully on or off

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>143</b> COLOR=(0,0,0,0):COLOR=(1,0,0,7):COLOR=(2,7,0,0)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>145</b> COLOR=(3,7,0,7):COLOR=(4,0,7,0):COLOR=(5,0,7,7)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>147</b> COLOR=(6,7,7,0):COLOR=(7,7,7,7)</pre>

Loads CPU.OBJ; USR0 is 0xDC20, the lock

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>150</b> BLOAD "cpu.obj":DEFUSR0=&amp;HDC20</pre>

For the title picture: sector 12 (PIC0 must be the first file on the disk), column 8, row 1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>155</b> POKE &amp;HDC00,12:POKE &amp;HDC01,0:POKE &amp;HDC02,8:POKE &amp;HDC03,0:POKE &amp;HDC04,1</pre>

Opens the graphics screen for writing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>160</b> OPEN "grp:" FOR OUTPUT AS #1:PRESET(0,160)</pre>

Lock and title; waits for a key; asks whether to go on with the saved game, wipes the right side of the title (the credits) and shows the Yes / No

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>170</b> A=USR0(A):GOSUB 440:MS$=SPACE$(20)+"まえの つつ゛きを しますか?":GOSUB 420:LINE(402,15)-(639,148),0,BF:GOSUB 240</pre>

The pictures to come go at column 10, row 36, under the title lettering, which is never wiped again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>175</b> POKE &amp;HDC02,10:POKE &amp;HDC04,36</pre>

No: scene 1 and on to NO1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>180</b> IF S1 THEN VR(7)=1:GOSUB 1000:RUN "No1"</pre>

Yes: reads SAVE. It must start with BTTFb; after it come fourteen variables and the twelve pieces of luggage

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>190</b> OPEN "save" FOR INPUT AS #2:INPUT #2,I$:IF I$&lt;&gt;"BTTFb" THEN ERROR 53 ELSE FOR I=1 TO 14:INPUT #2,VR(I):NEXT:FOR I=0 TO 11:INPUT #2,MOT(I):NEXT:CLOSE #2</pre>

A comment, and it should not be one: here the loose variables (SC=VR(7) and the rest) took what was read. As it is disabled, SC is 0 in the three lines that follow

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>200</b> 'AD=VR(1):DE=VR(2):BF=VR(3):DA=VR(4):EI=VR(5):PA=VR(6):SC=VR(7):SS=0:TU=VR(9):VD=VR(10):PM=VR(11):TT=VR(12):HEC=VR(13):TE=VR(14)</pre>

Leaves them in memory for the next program

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>205</b> GOSUB 1000</pre>

It always goes to NO1, because SC is 0. It works because NO1 hands scenes 16 and up to NO2, and NO2 those from 32 up to NO3

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> IF SC&lt;32 THEN GOSUB 430:RUN "No1"</pre>

Never reached (SC is 0): ask for disk 2 and go straight to NO3

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>220</b> IF SC&gt;31 THEN MS$=" テ゛ィスケットを No2に いれかえて くた゛さい":GOSUB 420:GOSUB 440:SS=1:POKE D+8,1:RUN "No3"</pre>

Never reached: go straight to NO2

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>230</b> IF SC&gt;15 THEN GOSUB 430:RUN "No2"</pre>

The Yes / No question: the cursor is a blue XOR bar; up and down move it and RETURN accepts. S1 = 0 means yes

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>240</b> 'YES NO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>250</b> GOSUB 430</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>265</b> PRESET (400,16):PRINT #1,"Yes or No?"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>270</b> PRESET (422,32):PRINT #1,"Yes":PRESET (422,48):PRINT #1,"No"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>280</b> IF YN$=CHR$(13) GOTO 345</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>290</b> LINE(420,32+S&#42;16)-(464,38+S&#42;16),1,BF,XOR:S=S1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>300</b> YN$=INPUT$(1):YN=ASC(YN$):S1=S1+(YN=30)-(YN=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>310</b> IF S1&lt;0 THEN S1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>320</b> IF S1&gt;1 THEN S1=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>330</b> LINE(420,32+S1&#42;16)-(464,38+S1&#42;16),1,BF,XOR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>340</b> GOTO 280</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>345</b> LOCATE 0,25:RETURN</pre>

Leftovers: this used to read a picture in another way, with a BTTFa header and USR1. Nobody calls this routine, and 360 cuts it off with a RETURN

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>350</b> 'PICTURE</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>360</b> RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>365</b> C%(0)=50:C%(1)=0:C%(2)=639:C%(3)=199:C%(4)=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>370</b> OPEN"I",1,FI$</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>380</b> I$=INPUT$(5,1):IF I$&lt;&gt;"BTTFa" THEN MS$=" テ゛ィスクカ゛ チカ゛イマス テ゛ィスケットヲ イレカエテクタ゛サイ":GOSUB 420:GOSUB 440</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>390</b> A%=USR1(VARPTR(C%(0)))</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>400</b> CLOSE:RETURN</pre>

Write a text; wipe the middle of the screen; wait for a key

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>410</b> '&#42;&#42;&#42; HIRAGANA &#42;&#42;&#42;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>420</b> PRINT #1,MS$:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>425</b> MS$="":RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>430</b> LINE(290,15)-(512,160),0,BF:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>440</b> PRINT #1,SPC(20);:MS$="なにか キーを おしてくた゛さい":GOSUB 410:W$=INPUT$(1):RETURN</pre>

Errors: 69 (read error; the warning says there is no disk) and 53 (missing file), warns and tries again; any other, tries again without a word

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>450</b> ' ERROR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>460</b> IF ERR=69 THEN MS$=" テ゛ィスクカ゛ ハイッテイマセン":GOSUB 420:GOSUB 440:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>470</b> IF ERR=53 THEN MS$=" テ゛ィスクカ゛ チカ゛イマス テ゛ィスケットヲ イレカエテ クタ゛サイ":GOSUB 420:GOSUB 440:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>480</b> RESUME</pre>

CTRL+STOP: nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>600</b> RETURN</pre>

The variables to 0xDC11-0xDC1E and the luggage to 0xDC1F-0xDC2A, on top of the lock routine

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1000</b> D=&amp;HDC10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1010</b> FOR I=1 TO 14:POKE D+I,ABS(VR(I)):NEXT:FOR I=0 TO 11:POKE D+I+15,ABS(MOT(I)):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1020</b> RETURN</pre>

## NO1


Set-up: memory, USR0 (draw a picture), errors to 45000, variables back from memory (7000)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> CLEAR 90,&amp;HD9FF:MAXFILES=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15</b> ON STOP GOSUB 6000:STOP ON</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20</b> DEFINT A-Z:DEFUSR0=&amp;HDB00:ON ERROR GOTO 45000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25</b> DIM A$(11),MOT(11),VR(14):GOSUB 7000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30</b> OPEN "GRP:" FOR OUTPUT AS #1:COLOR 15,0,0</pre>

The twelve orders of the menu: look, show, talk, say, listen, ask, search, take, go, use, do nothing and SAVE

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60</b> DATA 11,ミル,ミセル,ハナス,イウ,キク,タス゛ネル,サカ゛ス,トル,イク,ツカウ,ナニモシナイ,SAVE</pre>

From scene 16 on, to NO2

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>65</b> IF SC&gt;15 THEN29000</pre>

To scene SC, 1 to 15

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>70</b> ON SC GOTO 10000,11000,12040,13000,13100,15000,17000,18180,20000,20100,21500,23000,24500,26000,27500</pre>

A menu: reads how many options there are and writes them on the right, one per line

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> GOSUB 3000:READ M</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>105</b> C=1:FOR I=0 TO M:READ MS$:PRESET(400,(2+I)&#42;8):GOSUB 2000:NEXT</pre>

Choosing: the blue bar (XOR) goes up and down with the cursor keys and wraps round; RETURN accepts. Returns L, from 1. While packing (CL = 1) it does not wipe the menu

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> YOM$="":L=0:L1=0:C=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> IF YOM$=CHR$(13) GOTO 210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>125</b> LINE(394,15+L&#42;8)-(511,22+L&#42;8),1,BF,XOR:L=L1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> YOM$=INPUT$(1):YO=ASC(YOM$):L1=L+(YO=30)-(YO=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>135</b> IF L1=&gt;M+1 THEN L1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>136</b> IF L1&lt;0 THEN L1=M</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> LINE(394,15+L1&#42;8)-(511,22+L1&#42;8),1,BF,XOR:GOTO 120</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> L=L+1:IF CL=0 THEN GOSUB 3000</pre>

Wipes the text area, from row 160 down

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>300</b> LINE(0,160)-(511,211),0,BF:PRESET(0,160):RETURN</pre>

The Yes / No question. S1 = 0 means yes. The bar starts where the previous question left it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>500</b> GOSUB 3000:YN$=""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>510</b> PRESET(400,16):PRINT #1,"Yes or No?"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>530</b> PRESET(422,32):PRINT #1,"Yes":PRESET(422,48):PRINT #1,"No"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>550</b> IF YN$=CHR$(13) GOTO 620</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>560</b> LINE(421,32+S&#42;16)-(464,38+S&#42;16),1,BF,XOR:S=S1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>570</b> YN$=INPUT$(1):YN=ASC(YN$):S1=S1+(YN=30)-(YN=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>580</b> IF S1&lt;0 THEN S1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>590</b> IF S1&gt;1 THEN S1=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>600</b> LINE(421,32+S1&#42;16)-(464,38+S1&#42;16),1,BF,XOR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>610</b> GOTO 550</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>620</b> GOSUB 3000:GOSUB 300:RETURN</pre>

Draw picture PN: wipes the space, opens the file only to learn its first cluster (bytes 26 and 27 of its record), turns it into a sector and calls 0xDB00

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1000</b> LINE(7,36)-(386,146),0,BF:FI$="PIC"+MID$(STR$(PN),2)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1040</b> OPEN FI$ FOR INPUT AS #2:A=VARPTR(#2):B=PEEK(A+1)+PEEK(A+2)&#42;256-65536:A=PEEK(B+26)+PEEK(B+27)&#42;256:CLOSE #2:A=A&#42;2+8</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1045</b> POKE &amp;HDC00,A MOD 256:POKE &amp;HDC01,INT(A/256)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1060</b> A=USR0(A):GOTO 300</pre>

Write MS$: starts in hiragana; with C = 1 (menu options) it leaves no margin

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2000</b> KN=1:B=1:IF C=0 THEN PRINT #1,"    ";</pre>

Letter by letter: an underscore switches between hiragana and katakana; in hiragana, 32 is taken from or added to each letter

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2010</b> FOR KK=1 TO LEN(MS$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2020</b> A$=MID$(MS$,KK,1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2030</b> IF A$="&#95;" THEN KN=1-KN:GOTO 2110</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2040</b> IF (A$&gt;="ヲ" AND A$&lt;="ソ") AND KN THEN A$=CHR$(ASC(A$)-&amp;H20)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2050</b> IF (A$&gt;="タ" AND A$&lt;="ン") AND KN THEN A$=CHR$(ASC(A$)+&amp;H20):GOTO 2100</pre>

Six abbreviations: め year, も month, や day, ゆ hour, よ minute, ら second

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2060</b> IF A$="め" THEN A$="ねん"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2070</b> IF A$="も" THEN A$="か゛つ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2075</b> IF A$="や" THEN A$="にち"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2080</b> IF A$="ゆ" THEN A$="し゛"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2085</b> IF A$="よ" THEN A$="ふん"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2090</b> IF A$="ら" THEN A$="ひ゛ょう"</pre>

Writes it; after 40 letters it starts a new line, even in the middle of a word

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2100</b> FOR KJ=1 TO LEN(A$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2103</b> IF B=41 THEN PRINT #1," ":PRINT #1,"    ";:B=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2105</b> PRINT #1,MID$(A$,KJ,1);:B=B+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2107</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2110</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2130</b> PRINT #1,""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2140</b> RETURN</pre>

Wipes the menu

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3000</b> LINE(385,15)-(511,118),0,BF:PRESET(0,160):RETURN</pre>

Asks for the space bar, waits for it and wipes the texts

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4000</b> PRINT #1,SPC(20);:MS$="&#95;スヘ゜ース・キー&#95;ヲ オシテクタ゛サイ":GOSUB 2000:W$=""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4010</b> IF W$=" " THEN 300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4020</b> W$=INPUT$(1):GOTO 4010</pre>

SAVE: checks that the file belongs to this game (BTTFb), deletes it and writes a new one. If it does not, ERROR 63: endless beeps (45050)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5010</b> OPEN "save" FOR INPUT AS #2:I$=INPUT$(5,2):IF I$="BTTFb" THEN CLOSE #2:KILL"SAVE":OPEN "save" FOR OUTPUT AS #2 ELSE CLOSE #2:ERROR 63</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5020</b> GOSUB 7500:PRINT #2,"BTTFb":FOR I=1 TO 14:PRINT #2,VR(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5030</b> FOR I=0 TO 11:PRINT #2,MOT(I):NEXT:CLOSE #2</pre>

Return doing nothing: this is what the orders that are of no use in a scene do

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>6000</b> RETURN</pre>

The fourteen variables and the luggage, from memory to the program (7000) and back (7200)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7000</b> D=&amp;HDC10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7010</b> FOR I=1 TO 14:VR(I)=PEEK(D+I):NEXT:FOR I=0 TO 11:MOT(I)=PEEK(D+15+I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7100</b> AD=VR(1):DE=VR(2):BF=VR(3):DA=VR(4):EI=VR(5):PA=VR(6):SC=VR(7):SS=0:TU=VR(9):VD=VR(10):PM=VR(11):TT=VR(12):HEC=VR(13):TE=VR(14):RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7200</b> GOSUB 7500:D=&amp;HDC10:FOR I=1 TO 14:POKE D+I,ABS(VR(I)):NEXT:FOR I=0 TO 11:POKE D+I+15,ABS(MOT(I)):NEXT:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7500</b> VR(1)=AD:VR(2)=DE:VR(3)=BF:VR(4)=DA:VR(5)=EI:VR(6)=PA:VR(7)=SC:VR(8)=SS:VR(9)=TU:VR(10)=VD:VR(11)=PM:VR(12)=TT:VR(13)=HEC:VR(14)=TE:RETURN</pre>

SCENE 1, Doc's laboratory (PIC1). The phone rings; eight of the eleven orders do something

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10010</b> GOSUB 3000:SC=1:RESTORE 60:PN=1:GOSUB 1000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10020</b> MS$="カ゛ッコウニ イクトチュウ、ホ゛クハ&#95;キ゛ター&#95;ノレンシュウヲシヨウト &#95;ト゛ク・フ゛ラウン&#95;ノ ケンキュウシツヘヤッテキタ。ココニハ、タクサンノトケイヤ アヤシケ゛ナキカイテ゛イッハ゜イタ゛。":GOSUB 2000:GOSUB 4000:MS$="&#95;ト゛ク&#95;ハ、ココスウシ゛ツ ホ゛クニタ゛マッテ ト゛コカヘクモカ゛クレシテイル。 イッタイト゛コヘイッテシマッタンタ゛ロウ?":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10030</b> MS$="イキナリ テ゛ンワカ゛ カカッテキタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10040</b> RESTORE 60:GOSUB 100:ON L GOSUB 10150,6000,10200,6000,10230,6000,10250,10286,10300,10320,10400,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10050</b> GOTO 10040</pre>

Look at the clock or the television: the news talks about the stolen plutonium

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10150</b> RESTORE 10150:DATA 1,トケイ,&#95;テレヒ゛&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10160</b> GOSUB 100:ON L GOTO 10170,10180</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10170</b> MS$="マタ゛ 8ゆマエタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10180</b> MS$="アサノ&#95;ニュース&#95;カ゛ ナカ゛レテイル。":GOSUB 2000:MS$="&#95;フ゜ルトニウム&#95;カ゛ &#95;リヒ゛ア&#95;ノ&#95;テロリスト&#95;ニ ヌスマレタトイッテイル。ナニニツカウツモリタ゛ロウ":GOTO 2000</pre>

Answer: Doc asks Marty to come to the car park at 1:15. And off to school

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10200</b> MS$="「&#95;マーティ&#95;カ ワタシタ゛。」 テ゛ンワハ、&#95;ト゛ク&#95;カラタ゛ッタ。":GOSUB 2000:GOSUB 4000:MS$="「ツイニ ナカ゛ネンノ ケンキュウヲ タメストキカ゛キタ。 ヨルノ 1ゆ15よニ &#95;ツインハ゜インス゛ショッヒ゜ンク゛センター&#95;ノ チュウシャシ゛ョウマテ゛ キテクレ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10210</b> MS$="「Ok &#95;ト゛ク&#95;」 ソノトキ、イッセイニ トケイカ゛ナッタ。":GOSUB 2000:MS$="「8ゆカ! ヤッタ、25よヒ゜ッタリオクレタソ゛。」":GOSUB 2000:GOSUB 4000:GOTO 10900</pre>

Listen, search for Doc or the dog, and take the phone, which is the same as answering

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10230</b> MS$="サッキカラ テ゛ンワカ゛ ナリッハ゜ナシタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10250</b> RESTORE 10250:DATA 1,&#95;ト゛ク&#95;,&#95;アインシュタイン&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10260</b> GOSUB 100:ON L GOTO 10270,10280</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10270</b> MS$="キョウモ イナイラシイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10280</b> MS$="&#95;ト゛ク&#95;ノ アイケン &#95;アインシュタイン&#95;モ、 &#95;ト゛ク&#95;トイッショニ クモカ゛クレシテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10286</b> GOSUB 3000:M=0:A$(0)="テ゛ンワ":PRESET(400,16):MS$=A$(0):GOSUB 2000:GOSUB 110:GOTO 10200</pre>

Leave or do nothing: DE = 1, he has not talked to Doc. Use: the phone, or the amplifier, which blows him off his feet

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10300</b> MS$="テ゛ンワハ キカナカッタコトニシテ、カ゛ッコウニイクコトニシタ。":GOSUB 2000:DE=1:RETURN 10900</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10320</b> RESTORE 10320:DATA 1,テ゛ンワ,&#95;アンフ゜&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10330</b> GOSUB 100:ON L GOTO 10200,10340</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10340</b> MS$=" &#95;キ゛ター&#95;ニツナイテ゛ オトヲ タ゛シタトタン、ホ゛クハ フキトハ゛サレテシマッタ。 &#95;アンフ゜&#95;ノ&#95;オーハ゛ーロート゛&#95;タ゛":GOSUB 2000:MS$="イッタイ ト゛ウナッテルンタ゛!":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10400</b> DE=1:RETURN 10900</pre>

Off to school, in a hurry

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10900</b> MS$="チコクシソウタ゛。 ホ゛クハオオイソキ゛テ゛、カ゛ッコウヘ ムカッタ。":GOSUB 2000:GOSUB 4000</pre>

School: late, with Strickland (PIC2), and the band's audition (PIC3)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11010</b> PN=2:GOSUB 3000:GOSUB 1000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11020</b> MS$="マタチコクシテシマッタ。 コレテ゛4カレンソ゛ク。 オマケニ ミツカッタノカ゛ &#95;ストリクラント゛&#95;センセイテ゛ 「&#95;マクフライ&#95;ケノ ニンケ゛ンハ、オチコホ゛レハ゛カリタ゛。」ナンテイヤミマテ゛ イワレテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11510</b> PN=3:GOSUB 1000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11520</b> MS$="ホ゛クハ イマ&#95;ロック&#95;ニムチュウ。 キョウハカ゛ッコウノ&#95;タ゛ンスハ゜ーティー&#95;ノ&#95;ハ゛ント゛&#95;ノ&#95;オーテ゛ィション&#95;ノヒタ゛。ホ゛クノ&#95;ク゛ルーフ゜「ヒ゜ンヘット゛&#95;」ナラセ゛ッタイコ゛ウカクタ゛トオモッタ。":GOSUB 2000:GOSUB 4000:MS$="シカシ、ケッカハラクセン。 キョウハツイテナイ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 3, in town with Jennifer (PIC4) and the woman collecting money for the clock tower (PIC5)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12010</b> SC=3:PN=4:GOSUB 1000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12020</b> MS$="ホウカコ゛、&#95;カ゛ールフレント゛&#95;ノ&#95;シ゛ェニファー&#95;トマチヲアルイテイタ。":GOSUB 2000:MS$="マチテ゛ハ &#95;コ゛ールテ゛ィ・ウイルソン&#95;ヲ シチョウニサイセンシヨウト ハテ゛ニセンテ゛ンシテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12030</b> MS$="&#95;シ゛ェニファー&#95;ハ、「アナタタチノエンソウハ、スハ゛ラシカッタワ。 オトカ゛オオキスキ゛タタ゛ケヨ。 &#95;テ゛モテーフ゜&#95;ヲ &#95;レコート゛&#95;カ゛イシャニ オクレハ゛ セ゛ッタイヨ!」ト ハケ゛マシテクレタ。 シカシ、ホ゛クニハ シ゛シンカ゛ナイ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12040</b> PN=5:GOSUB 1000:MS$="ソンナトキ、チュウネンシ゛ョセイカ゛ コエヲカケテキタ。カノシ゛ョハキフヲ モトメテイルノタ゛。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12050</b> DATA 5,ミル,ハナス,キク,イク,キフスル,SAVE</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12060</b> RESTORE 12050:GOSUB 100:ON L GOSUB 12170,12260,12330,12310,12090,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12070</b> GOTO 12060</pre>

Give money: with 10 cents or nothing, she leaves; from 25 up she gives the leaflet

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12090</b> DATA 4,10&#95;セント&#95;,25&#95;セント&#95;,50&#95;セント&#95;,1&#95;ト゛ル&#95;,コトワル</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12100</b> RESTORE 12090:GOSUB 100:ON L GOTO 12120,12130,12140,12150,12155</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12120</b> MS$="「アリカ゛トウ。」トイッテ シ゛ョセイハ サッテイッタ。":GOSUB 2000:GOSUB 4000:RETURN 13000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12130</b> MS$="シ゛ョセイハ 1マイノ カミキレヲ クレタ。":GOSUB 2000:GOSUB 4000:RETURN 12500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12140</b> MS$="シ゛ョセイハ、ホ゛クト &#95;シ゛ェニファー&#95;ニ 1マイス゛ツ カミキレヲ クレタ。":GOSUB 2000:GOSUB 4000:RETURN 12500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12150</b> MS$="シ゛ョセイハ タイヘンカンシャシテ、1タハ゛ノ &#95;ハ゜ンフレット&#95;ヲ クレタ。":GOSUB 2000:MS$="「オトモタ゛チニモ クハ゛ッテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RETURN 12500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12155</b> MS$="「イマ チョット モチアワセカ゛ ナインタ゛。」トイウト、 シ゛ョセイハ ト゛コカヘ イッテシマッタ。":GOSUB 2000:GOSUB 4000:RETURN 13000</pre>

Look at the tower, the cinema or around; talk to the woman or to Jennifer

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12170</b> RESTORE 12170:DATA 2,トケイトウ,エイカ゛カン,マワリ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12180</b> GOSUB 100:ON L GOTO 12190,12200,12210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12190</b> MS$="10ゆ 4フ゜ンヲ サシタママタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12200</b> MS$="セイシ゛ンエイカ゛ヲ ヤッテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12210</b> MS$="&#95;コ゛ールテ゛ィ・ウィルソン&#95;ノ センキョ&#95;カー&#95;カ゛ ハシッテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12260</b> DATA 1,シ゛ョセイ,&#95;シ゛ェニファー&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12270</b> RESTORE 12260:GOSUB 100:ON L GOTO 12280,12290</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12280</b> MS$="「30めマエ、トケイトウニ カミナリカ゛オチテ イライ、アノトケイトウハ トキヲキサ゛ンテ゛イマセン。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12290</b> MS$="「キフヲ シテアケ゛レハ゛・・・」":GOTO 2000</pre>

A leftover: the line says "-12360". It is what would remain of typing "12300-12360" without the command in front (DELETE, for instance). It would give an error if run; it is never reached

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12300</b> -12360</pre>

Leave (the woman follows him) and listen to the campaign car

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12310</b> MS$="ハ゛ショヲ カエヨウトシタカ゛ シ゛ョセイハ、シツコク ツイテクル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12330</b> MS$="「シチョウニハ、&#95;コ゛ールテ゛ィ・ウィルソン&#95;ヲ!」ト センキョ&#95;カー&#95;カ゛、サケンテ゛イル。":GOTO 2000</pre>

The leaflet about the tower, PA = 1, with Jennifer's phone number

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12500</b> MS$="「&#95;ハ゜ンフレット&#95;ヲ サシアケ゛マショウ。 トケイトウノコトカ゛ クワシク カカレテイマス。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12510</b> MS$="&#95;シ゛ェニファー&#95;ハ、コンヤ テ゛ンワシテトイッテ &#95;ハ゜ンフレット&#95;ニ ハ゛ンコ゛ウヲカイテクレタ。`アイシテルワ`トイウ &#95;メッセーシ゛&#95;トトモニ。":GOSUB 2000:PA=1:GOSUB 4000</pre>

SCENE 4, at home: Biff and the wrecked car (PIC6). Only to be read

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12990</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13000</b> SC=4:GOSUB 3000:PN=6:GOSUB 1000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13010</b> MS$="イエニ カエッテミルト、 チチノ クルマハ ヘ゜シャンコニ ナッテ&#95;レッカー&#95;シャニヒカレテキテイタ。 アスノヨルハ、&#95;シ゛ェニファー&#95;ト &#95;ト゛ライフ゛&#95;ノヤクソクタ゛ッタノニ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13020</b> MS$="イエノ ナカテ゛ハ チチノシ゛ョウシノ&#95;ヒ゛フ&#95;カ゛ モンクヲイッテイル。":GOSUB 2000:MS$="「ケッカンシャトモ オシエナイテ゛、オレニ クルマヲ カシタナ!」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13030</b> MS$="「&#95;ヒ゛フ&#95;、イママテ゛ト゛コモ ワルイトコナンテ ナカッタンタ゛・・・」 チチハ、ヨワヨワシク イイカエスノカ゛ セイイッハ゜イタ゛。":GOSUB 2000:GOSUB 4000:MS$=" ケッキョク チチハ、 &#95;ヒ゛フ&#95;ノ オコシタ シ゛コノ セキニンヲ トラサレタヨウタ゛。 チチハ、 &#95;ハイスクール&#95;シ゛タ゛イカラ &#95;ヒ゛フ&#95;ニ アタマカ゛アカ゛ラナイ ラシイ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13040</b> GOSUB 4000</pre>

SCENE 5, dinner (PIC7): the parents tell how they met. It is the clue to what must happen again in 1955

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13090</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13100</b> SC=5:PN=7:GOSUB 1000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13110</b> MS$="ユウショクノシ゛カンニナリ、イッカセ゛ンインカ゛ ソロッタ。 ホ゛クノカソ゛クハ5ニン タヨリナイチチト サイキン フトリキ゛ミノハハ、ソレニ アニト アネカ゛イル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13120</b> MS$="アネカ゛ホ゛クニ、「サッキ &#95;シ゛ェニファー&#95;ッテ イウコカラ テ゛ンワカ゛アッタワヨ。」トオシエテクレタ。":GOSUB 2000:GOSUB 4000:MS$="スルト ハハカ゛、「オトコノコニ ヘイキテ゛ テ゛ンワシテクルコハ、 スキシ゛ャナイワネ。 ワタシノ ワカイコロハ、ソンナコト シナカッタワヨ。」トホ゛クニイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13130</b> MS$="ソレヲキイタ アネハ、 ハハニ キイタ。「ト゛ウヤッテ オトコノヒトト シリアウノ?」":GOSUB 2000:MS$="ハハ ハ、 ホホエミナカ゛ラ コタエタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13140</b> MS$="「ク゛ウセ゛ンヨ、オシ゛イサンカ゛ ク゛ウセ゛ン、オトウサンヲ クルマテ゛ハネタノヲ ワタシカ゛カンコ゛シタノヨ。 ソシテ ツキ゛ノ シュウマツニカ゛ッコウテ゛ `シンカイノ&#95;タ゛ンスハ゜ーティー&#95;`カ゛アッテ、ハシ゛メテ &#95;テ゛ート&#95;シタノヨ":GOSUB 2000:GOSUB 4000:MS$="&#95;タ゛ンスフロア&#95;テ゛ オトウサンカ゛ &#95;キス&#95;シテクレテ・・・、 ソウイエハ゛ カミナリノ スコ゛イ ヨルタ゛ッタワネ。」":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13160</b> RESTORE 60:GOSUB 100:ON L GOSUB 13210,6000,6000,6000,13610,6000,6000,6000,14010,14110,14210,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13170</b> GOTO 13160</pre>

Look at the television, mother or the clock; listen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13210</b> RESTORE 13210:DATA 2,&#95;テレヒ゛&#95;,ハハ,トケイ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13220</b> GOSUB 100:ON L GOTO 13230,13240,13250</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13230</b> MS$="&#95;テレヒ゛&#95;テ゛ハ、 シロクロノ&#95;コメテ゛ィ&#95;「&#95;ハネムーンナース゛&#95;」ヲサイホウソウ シテイル。ミアキタハ゛ンク゛ミタ゛カ゛ チチハ、オオワライシテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13240</b> MS$="マタ オサケヲ ノミタ゛シタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13250</b> MS$="&#95;シ゛ェニファー&#95;ノ イエニ テ゛ンワスルニハ スコシ オソイカモ シレナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13610</b> MS$="&#95;テレヒ゛&#95;ノ オトニ ホ゛クハ ウンサ゛リシテキタ。":GOTO 2000</pre>

Go to his room, or phone Jennifer or Doc first

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14010</b> MS$="シカタナク シ゛フ゛ンノ ヘヤヘ イッタ。":GOSUB 2000:GOSUB 4000:RETURN 15000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14110</b> RESTORE 14110:DATA 0,テ゛ンワ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14120</b> GOSUB 100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14130</b> RESTORE 14130:DATA 1,&#95;シ゛ェニファー&#95;,&#95;ト゛ク&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14140</b> GOSUB 100:ON L GOTO 14150,14160</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14150</b> MS$="ホ゛クハ &#95;シ゛ェニファー&#95;ニ アスノ&#95;ト゛ライフ゛&#95;カ゛ &#95;ハ゜ー&#95;ニナッテシマッタトイッタ。&#95;シ゛ェニファー&#95;ハ スコ゛クサ゛ンネンカ゛ッテイタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14160</b> MS$="&#95;ト゛ク&#95;ニ テ゛ンワシタカ゛ タ゛レモテ゛ナイ。 ト゛コヘイッテルンタ゛ロウ?":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14210</b> GOTO 14010</pre>

SCENE 6, at night (PIC8). NA = 1: the phone is ringing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14900</b> '6</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15000</b> SC=6:GOSUB 3000:PN=8:GOSUB 1000:MS$="キョウノ コトヲ カンカ゛エテイルウチニ、 イツノマニカ ネムリコンテ゛イタ。 マヨナカ、 テ゛ンワノオトテ゛ メカ゛サメタ。":GOSUB 2000:NA=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15010</b> RESTORE 60:GOSUB 100:ON L GOSUB 15110,6000,15310,6000,15510,6000,6000,15810,15910,16010,16110,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15020</b> GOTO 15010</pre>

Look at the clock, talk, listen and take the phone

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15110</b> MS$="マクラモトノ &#95;テ゛シ゛タル&#95;ト゛ケイハ、 0ゆ28フ゜ンヲ サシテイタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15310</b> GOTO 16030</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15510</b> ON NA GOTO 15520,15530</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15520</b> MS$="ヤカマシク テ゛ンワカ゛ ナッテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15530</b> MS$="テ゛ンワハ ナリヤミ、 イマハ &#95;ラシ゛オ&#95;カラナカ゛レテクル オンカ゛クシカ キコエナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15810</b> GOTO 16010</pre>

Packing: five things out of twelve. The chosen ones vanish from the list; without the leaflet (PA = 0) its place is blank and cannot be chosen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15910</b> DATA &#95;カセットフ゜レーヤ&#95;,&#95;ハ゜ンフレット&#95;,&#95;マッチ&#95;,トケイ,&#95;サインヘ゜ン&#95;,サイフ,&#95;スケートホ゛ート゛&#95;,&#95;メモ&#95;チョウ,&#95;サンク゛ラス&#95;,クシ,メンキョショウ,&#95;ト゛ライヤー&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15915</b> GOSUB 3000:PRESET(0,160):MS$="ホ゛クハ &#95;ト゛ク&#95;ニ アイニ イクタメノ シタクヲ ハシ゛メタ。":GOSUB 2000:MS$="ツキ゛ノ ナカカラ ヒツヨウナモノヲ エランテ゛クタ゛サイ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15920</b> RESTORE 15910:FOR I=0 TO 11:READ A$(I):NEXT:CL=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15930</b> FOR II=4 TO 0 STEP-1:C=1:FOR I=0 TO 11:MS$=A$(I):PRESET(400,(2+I)&#42;8):IF PA=0 THEN A$(1)=" ":MOT(1)=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15934</b> GOSUB 2000:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15935</b> L1=0:L=0:C=0:YOM$=" ":J$=STR$(II):GOSUB 120:IF MOT(L-1) THEN 15935 ELSE MOT(L-1)=1:A$(L-1)=" ":GOSUB 3000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15940</b> IF II=0 THEN NEXT ELSE PRESET(0,160):MS$="アト"+J$+"コマテ゛ モテマス":GOSUB 2000:NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15945</b> CL=0:IF PA=0 THEN MOT(1)=0</pre>

Where to go: only Twin Pines goes on with the adventure. The school and the tower are a bad ending

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15950</b> RESTORE 15950:DATA 2,&#95;ツインハ゜インス゛&#95;,カ゛ッコウ,トケイトウマエ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15960</b> PRESET(0,160):MS$="イキサキハ ?":GOSUB 2000:GOSUB 100:ON L GOTO  15970,15980,15980</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15970</b> RETURN 17000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15980</b> MS$="&#95;ト゛ク&#95;ハ ト゛コニモ イナイ。 シカタナク ホ゛クハ ヒキカエシタ。":GOSUB 2000:GOSUB 4000:RETURN 40000</pre>

Answer at night: Doc asks for the video camera, VD = 1. Without this there is no experiment

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16010</b> RESTORE 16010:DATA 0,テ゛ンワ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16020</b> GOSUB 100</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16030</b> IF NA&lt;&gt;2 THEN NA=2:VD=1:MS$="「&#95;ハロー」 ト゛ク&#95;ノ コエタ゛。「&#95;マーティ&#95;、スマンカ゛ ヨウシ゛ヲ タノミタインタ゛。 &#95;ヒ゛テ゛オカメラ&#95;ヲ ワスレテナ。 イエヘヨッテ モッテキテクレ。」 ソウイウト テ゛ンワハ、 キレテシマッタ。":GOTO  2000 ELSE MS$="テ゛ンワハ ナリヤンテ゛ タ゛レモ テ゛ナイ。":GOTO  2000</pre>

Do nothing: the phone goes quiet. If he did not talk to Doc in the morning either (DE = 1), he falls asleep and that is the end

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16110</b> IF NA=2 THEN RETURN  ELSE NA=2:IF DE THEN GOTO 16200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16120</b> MS$="ソノウチ テ゛ンワハ ナルノヲ ヤメテシマッタ。":DE=1:GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16200</b> MS$="ソノウチ テ゛ンワモ ナリヤミ ホ゛クハ ク゛ッスリト ネイッテシマッタ。 オヤスミナサイ。":GOSUB 2000:GOSUB 4000:RETURN 40000</pre>

SCENE 7, the car park (PIC9): the DeLorean and Doc appear. With the camera, on to 8

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17010</b> SC=7:GOSUB 3000:PN=9:GOSUB 1000:MS$="&#95;ショッヒ゜ンク゛センター&#95;ノ チュウシャシ゛ョウニハ、 ミナレタ &#95;ト゛ク&#95;ノ &#95;ハ゛ン&#95;ト アイケン&#95;アインシュタイン&#95;カ゛イタ。 ソノトキ、&#95;ハ゛ン&#95;ノ&#95;ハッチ&#95;カ゛ヒラキ &#95;エンシ゛ン&#95;オントトモニ キ゛ンイロニカカ゛ヤク クルマカ゛ テ゛テキタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17020</b> MS$="&#95;テ゛ロリアン&#95;タ゛! シカモ コウフ゛ハ カイソ゛ウサレ、 マルテ゛SFエイカ゛ニテ゛テクルクルマノヨウタ゛。":GOSUB 2000:MS$="クルマノ &#95;ト゛ア&#95;カ゛ヒラキ アラワレタノハ、 ナント &#95;ト゛ク&#95;タ゛ッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17030</b> IF VD THEN MS$="「&#95;ヤア! マーティ&#95;。 コンヤハ、ワタシノ ショウカ゛イノナカテ゛ オソラク サイタ゛イノ シ゛ッケンニ ナルタ゛ロウ。 サァ &#95;ヒ゛テ゛オ&#95;ヲ マワシテクレ。」":GOSUB  2000:GOSUB 4000:GOTO 18000</pre>

Without the camera: whether he goes for it or not, it is over

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17040</b> MS$="&#95;ト゛ク&#95;ハ ナニヤラ フフクソウナ カオヲ シテイル。 「サッキ キミニ &#95;ヒ゛テ゛オカメラ&#95;ヲ モッテキテモラオウトオモッテ テ゛ンワヲシタンタ゛カ゛、ナンテ゛テ゛テクレナカッタンタ゛。スマンカ゛、トッテキテクレンカ。」":GOSUB 2000:MS$="トリニカエル?":GOSUB 2000:GOSUB 500:GOSUB 3000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17050</b> IF S1 THEN MS$="「コレカラ イクノハ メント゛ウタ゛ヨ。」ト ホ゛クカ゛イウト、「シ゛ャア キョウノ シ゛ッケンハ チュウシタ゛!」 &#95;ト゛ク&#95;ハ ハラヲタテテ カエッテシマッタ。":GOSUB 2000:GOSUB 4000:GOTO 40000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17060</b> MS$="「Ok &#95;ト゛ク&#95;、 トッテクルヨ。」 ホ゛クハテ゛カケタ゛。":GOSUB 2000:MS$="シカシ モト゛ッテミルト &#95;ト゛ク&#95;ハ イナクナッテイタ。":GOSUB 2000:GOSUB 4000:GOTO 40000</pre>

SCENE 8, the experiment, read from start to finish (PIC10, 11, 12, 9, 13 and 14) until the terrorists come (PIC15). VD goes back to 0: the camera is on the ground

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18010</b> SC=8:GOSUB 3000:PN=10:GOSUB 1000:MS$="&#95;ヒ゛テ゛オカメラ&#95;ヲ ムケルト、 &#95;ト゛ク&#95;ハ キュウニ マシ゛メナカオニナリ ハナシタ゛シタ。":GOSUB 2000:GOSUB 4000:MS$="「ミナサン、ワタシハ &#95;ト゛クター・エメット・フ゛ラウン&#95;テ゛ス。キョウハ コレカラ ワタシノ シ゛ケ゛ンテンイリロンニモトツ゛ク シ゛ッケンヲ オコナイマス。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18020</b> MS$="ソウイウト &#95;ト゛ク&#95;ハ、&#95;アインシュタイン&#95;ヲ クルマニノセタ。":GOSUB 2000:MS$="「タ゛イ1シ゛ッケン カイシ!」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18030</b> MS$="「ケ゛ンサ゛イ、1985め10も26や コ゛セ゛ン1ゆ19よ、ワタシノ テモトノトケイト &#95;アインシュタイン&#95;ノ シテイルトケイカ゛ イッチシテイルコトニ チュウモク シテクタ゛サイ。」 &#95;ト゛ク&#95;ハ、&#95;テ゛ロリアン&#95;ノ &#95;ト゛ア&#95;ヲ シメタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18040</b> MS$="&#95;ト゛ク&#95;ノ テニハ、 &#95;ラシ゛コン&#95;ノ ソウシンキカ゛ アッタ。 ソレヲ ソウサスルト&#95;テ゛ロリアン&#95;ハ イキナリ ウナリヲアケ゛テ チュウシャシ゛ョウノ ハシマテ゛ イッテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18050</b> MS$="「140Km/hニ タッシタトキ、シ゛ョウシキヲ コエタ ケ゛ンショウカ゛ オコルハス゛タ゛。」ソウイウト、 &#95;ト゛ク&#95;ハ &#95;テ゛ロリアン&#95;ヲ シ゛フ゛ンタチニムカッテハッシンサセタ。":GOSUB 2000:GOSUB 4000:MS$="フ゛ツカル! トオモッタ シュンカン、&#95;テ゛ロリアン&#95;ハ ヒカリニ ツツマレテ、キエテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18060</b> PN=11:GOSUB 1000:MS$="ロメンニハ ホノオノアトカ゛ 2ホン ノコッテイルタ゛ケタ゛ッタ。":GOSUB 2000:MS$="「1ゆ20フ゜ン チョウト゛タ゛!」&#95;ト゛ク&#95;ハ フタタヒ゛ &#95;カメラ&#95;ニ ムカッテ ハナシハシ゛メタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18070</b> MS$="「イマ、ワタシハ &#95;アインシュタイン&#95;ヲ 1フ゜ンコ゛ノ ミライヘ オクリマシタ。 コ゛セ゛ン1ゆ21フ゜ン00チョウト゛ニ、 アノクルマハ アラワレルハス゛テ゛ス。」":GOSUB 2000:GOSUB 4000:MS$="「3・・2・・1・・0」らヨミトト゛ウシ゛ニ &#95;テ゛ロリアン&#95;カ゛アラワレタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18080</b> MS$="クルマヲトメ、&#95;ト゛ア&#95;ヲアケルト ナカカラ&#95;アインシュタイン&#95;カ゛トヒ゛タ゛シテキタ。&#95;ト゛ク&#95;ハ トケイヲ ミクラヘ゛テ サケンタ゛。":GOSUB 2000:GOSUB  4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18090</b> MS$="「タ゛イセイコウタ゛! 1フ゜ンチョウト゛ノ チカ゛イタ゛。サァ &#95;マーティ&#95; キミニモ ウコ゛カシカタヲ オシエテ アケ゛ヨウ。」":GOSUB 2000:GOSUB 4000:MS$="ソウイウト、 &#95;ト゛ク&#95;ハ クルマノ &#95;インハ゜ネ&#95;ニ ツイテイル &#95;テ゛シ゛タルカウンター&#95;ニ &#95;カメラ&#95;ヲ ムケサセタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18100</b> PN=12:GOSUB  1000:MS$="「コノ &#95;キーホ゛ート゛&#95;テ゛ モクテキゆヲ ウチコム」":GOSUB 2000:PRINT #1,"    1776-7-4":MS$="「ト゛クリツセンケ゛ンノ ショメイケ゛ンハ゛ヲ ミタイカネ? ソレトモ・・・」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18110</b> PRINT #1,"    0000-12-25":MS$="「&#95;キリスト&#95;タンシ゛ョウノ モクケ゛キシャニ ナリタイカネ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18115</b> PRINT #1,"    1955-11-5":MS$="「レキシシ゛ョウ キネンスヘ゛キヒタ゛。 &#95;タイムトラヘ゛ル&#95;ノリロンヲ オモイツイタヒサ。」":GOSUB 2000:GOSUB 4000:MS$="「シ゛ツハ、&#95;トイレ&#95;テ゛スヘ゛ッテ アタマヲウッタトキ オモイツイタンタ゛カ゛ネ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18120</b> PN=9:GOSUB 1000:MS$="「トコロテ゛ ネンリョウハ ナニヲ ツカウノ?」ホ゛クハ、キイテミタ。":GOSUB 2000:MS$="スルトトツセ゛ン &#95;ト゛ク&#95;ハ、&#95;カメラ&#95;ニムカッテ エンセ゛ツクチョウテ゛ハナシタ゛シタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18130</b> MS$="「コノクルマハ、 &#95;フ゜ルトニウム&#95;テ゛ カクハンノウヲオコシ、1.21&#95;キ゛カ゛ワット&#95;ノ テ゛ンリョクヲ ハツテ゛ンシテ、 シ゛ケ゛ンテンイカイロヲ サト゛ウサセマス。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18140</b> MS$="「&#95;フ゜ルトニウム&#95;ナンテ ト゛ウシタノ? ミセテ゛ウッテイル ハス゛ナイシ・・・ マサカ! &#95;ト゛ク&#95;」「チ・チカ゛ウチカ゛ウ。」&#95;ト゛ク&#95;ハ アワテテイル。":GOSUB 2000:GOSUB 4000:MS$="「アァ クワシクハ イエンカ゛、&#95;テロリスト&#95;ト コウカン シテモラッタンタ゛。 ニセハ゛クタ゛ントネ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18150</b> PN=13:GOSUB 1000:MS$="「&#95;フ゜ルトニウム&#95;ヲ ツメカエヨウ。 &#95;タイムトラヘ゛ル&#95;1カイニツキ、 1コカ゛ヒツヨウナンタ゛。 サァコレヲ キナサイ。」ソウイウト &#95;ト゛ク&#95;ハ、ホ゛ウコ゛フクヲ サシタ゛シタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18160</b> MS$="&#95;フ゜ルトニウム&#95;ヲ クルマノ コウフ゛ノ ソウテン&#95;ホッハ゜ー&#95;ニ ハメコンタ゛アト、&#95;ト゛ク&#95;ハ ミシ゛タクヲシテ &#95;カメラ&#95;ト ホ゛クニ ハナシタ゛シタ。":GOSUB 2000:GOSUB 4000:MS$="「ワタシハ コレカラ 25めコ゛ノ ミライヘノタヒ゛ニ シュッハ゜ツスル・・」&#95;ト゛ク&#95;カ゛ イイオワラナイウチニ 1タ゛イノ &#95;ハ゛ン&#95;カ゛ チカツ゛イテキタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18170</b> PN=14:GOSUB 1000:MS$="「シマッタ! &#95;テロリスト&#95; タチタ゛! ヤツラニ ミツカッテシマッタ。 ニケ゛ルンタ゛。」&#95;ト゛ク&#95;ハ ケンシ゛ュウヲ トリタ゛スト &#95;ハ゛ン&#95;ニムカッテ ウトウトシタ。シカシ、&#95;テロリスト&#95;ノ &#95;マシンカ゛ン&#95;ノマエニ &#95;ト゛ク&#95;ハ タオレテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18180</b> PN=15:GOSUB 1000:MS$="&#95;ハ゛ン&#95;ハ ホ゛クノホウヘ ムカッテ イマニモ シ゛ュウケ゛キ シソウニ チカツ゛イテクル。":GOSUB 2000:VD=0</pre>

The menu with the terrorists upon him: look, listen to his heart, and talk or say, for which his voice fails

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18190</b> RESTORE 60:GOSUB 100:ON L GOSUB  18510,6000,18710,18810,18910,6000,6000,19210,19310,6000,19510,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18200</b> GOTO 18190</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18510</b> RESTORE 18510:DATA 1,&#95;ト゛ク&#95;,&#95;テロリスト&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18520</b> GOSUB 100:ON L GOTO  18530,18540</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18530</b> MS$="&#95;ト゛ク&#95;ハ ク゛ッタリシテイル モウ シンテ゛シマッタンタ゛ロウカ":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18540</b> MS$="&#95;ハ゛ン&#95;ノ テンシ゛ョウカラ ホ゛クヲ ウトウト マチカマエテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18710</b> MS$="&#95;テロリスト&#95;ニ ハナスタ゛ケ ムタ゛ノ ヨウタ゛ タ゛イイチ コエカ゛ テ゛ナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18810</b> MS$="タスケヲ ヨフ゛タメ サケホ゛ウトシタカ゛ コエカ゛ セ゛ンセ゛ン テ゛ナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>18910</b> MS$="シ゛フ゛ンノ シンソ゛ウノ オトカ゛ キコエテクル。":GOTO 2000</pre>

Take the pistol (no bullets), the camera (VD = 1) or the skateboard, if he brought it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19210</b> RESTORE 19210:DATA 2,&#95;ヒ゜ストル&#95;,&#95;ヒ゛テ゛オカメラ&#95;,&#95;スケートホ゛ート゛&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19220</b> GOSUB 100:ON L GOTO  19230,19240,19250</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19230</b> MS$="&#95;ト゛ク&#95;ノ &#95;ヒ゜ストル&#95;カ゛ コロカ゛ッテイル! ホ゛クハ ソレヲ ヒロッテ ウトウトシタカ゛、タマカ゛ テ゛ナイ。 シカタナク マタナケ゛ステテシマッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19240</b> MS$="タイセツナ キロクタ゛。 ホ゛クハ オトサナイヨウ シッカリ カカエタ。":VD=1:GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19250</b> IF MOT(6) THEN MS$="&#95;スケホ゛ー&#95;テ゛ ニケ゛ヨウ! トオモッタンタ゛カ゛、 &#95;テロリスト&#95;ノ&#95;ハ゛ン&#95;ノムコウニ オキッハ゜ナシテ゛ トリニイケソウモナイ。":GOTO  2000 ELSE MS$="&#95;スケート・ホ゛ート゛&#95;ハ イエニ オキワスレテ キタンタ゛。":GOTO 2000</pre>

Where to go: the DeLorean is the only way out

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19310</b> RESTORE 19310:DATA 3,&#95;ト゛ク&#95;ノ&#95;ハ゛ン&#95;,&#95;ト゛ク&#95;ノトコロ,&#95;テ゛ロリアン&#95;,ハシル</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19320</b> GOSUB 100:ON L GOTO  19330,19340,19350,19360</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19330</b> MS$="&#95;ハ゛ン&#95;ノカケ゛ニ カクレタカ゛、コノママテ゛ハ スク゛ニ ミツカッテシマウ。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19340</b> MS$="&#95;ト゛ク&#95;ハ ク゛ッタリシテイル テノ ホト゛コシヨウモ ナイ。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19350</b> MS$="ホ゛クハ &#95;テ゛ロリアン&#95;ニ カケコミ、クルマヲ ハッシン サセタ!":GOSUB 2000:GOSUB 4000:RETURN 20000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19360</b> MS$="ホ゛クハ、ハシッテ ニケ゛ヨウトシタ。 シカシ、アイテハ クルマタ゛。アットイウマニ マエニ マワリコマレタ。":GOTO 2000</pre>

Surrender: it is over

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>19510</b> MS$="ホ゛クハ スヘ゛テヲ アキラメテ テヲアケ゛テ テ゛テイッタ。 &#95;テロリス&#95;トタチハソンナ ホ゛クヲ ユルシハ シナカッタ。 キカンシ゛ュウカ゛ ヒヲ フイタ・・・":GOSUB 2000:GOSUB  4000:RETURN 40000</pre>

SCENE 9, the escape at 140 km/h (PIC10)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20010</b> SC=9:GOSUB 3000:PN=10:GOSUB 1000:MS$="アワテテ &#95;テ゛ロリアン&#95;ニ トヒ゛コミ、&#95;キ゛ヤ&#95;ヲ イレ &#95;アクセル&#95;ヲ フンタ゛。 &#95;クルマ&#95;ハ モノスコ゛イ カソクリョクテ゛ ハシリタ゛シタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20020</b> MS$="ウシロカラハ &#95;テロリスト&#95;タチノ &#95;ハ゛ン&#95;カ゛ セマッテクル。 &#95;ハ゛ックミラー&#95;コ゛シニ ミルト ヤツラハ &#95;ハ゛ス゛ーカ&#95;ホウミタイナモノマテ゛ モチタ゛シテキタ。":GOSUB 2000:GOSUB 4000:MS$="コノママテ゛ハ ヤラレル! ホ゛クハ オモイキリ カソク シタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20030</b> MS$="&#95;スヒ゜ート゛メーター&#95;カ゛ 140Km/hニ タッシタトタン マワリノ ケシキカ゛トツセ゛ン カワッテ シマッタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 10, the barn (PIC16)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20100</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20110</b> SC=10:PN=16:GOSUB  1000:MS$="ナニカニ フ゛ツカッタ ヨウテ゛、アワテテ &#95;フ゛レーキ&#95;ヲ フンタ゛カ゛ マニアワナカッタ。 キカ゛ツクト ナヤノ ナカタ゛ッタ。":GOSUB  2000:GOSUB 4000:MS$="シハ゛ラクスルト ヒトカ゛ チカツ゛イテクル。 シキリニ ナニカ サケンテ゛イルミタイタ゛。 トリアエス゛ クルマカラ オリテミタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20120</b> RESTORE 60:GOSUB 100:ON L GOSUB 20210,6000,20410,6000,20610,20710,6000,6000,21010,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20130</b> GOTO 20120</pre>

Look, talk, listen and ask: they take him for a space zombie

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20210</b> RESTORE 20210:DATA 2,ヒト,マワリ,&#95;テ゛ロリアン&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20220</b> GOSUB 100:ON L GOTO 20230,20240,20250</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20230</b> MS$="&#95;ト゛ア&#95;ノ トコロニハ 3,4ニンノ ヒトカケ゛カ゛ タッテイテ、ソノヒトリハ &#95;ライフル&#95;ヲ カマエテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20240</b> MS$="ココハ ウシコ゛ヤノ ヨウタ゛。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20250</b> MS$="&#95;テ゛ロリアン&#95;ハ ナヤノ カヘ゛ヲ フ゛チヤフ゛ッテモ ヒ゛クトモ シナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20410</b> MS$="「ナヤヲ コワシテシマッテ コ゛メンナサイ・・・」ト ハナシカケルト チチオヤラシイオトコカ゛ &#95;ライフル&#95;ヲ ムケテ ウッテキタ。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20610</b> MS$="コト゛モカ゛ サケンタ゛。":GOSUB 2000:MS$="「トウチャン &#95;スヘ゜ース・ソ゛ンヒ゛ー&#95;タ゛!!」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20710</b> MS$="「ココハ ト゛コテ゛スカ?」タス゛ネタトタン、&#95;ライフル&#95;テ゛ ウタレソウニナッタ。":GOTO 2000</pre>

Leave: not on foot, not running; by car

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21010</b> RESTORE 21010:DATA 2,アルイテ,ハシッテ,クルマニノッテ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21020</b> GOSUB 100:ON L GOTO  21030,21040,21050</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21030</b> MS$="ホ゛クハ、 アルイテナヤヲ テ゛ヨウトシタカ゛、ノウフハ &#95;ライフル&#95;テ゛ ネラッテイル。 アワテテ ニケ゛モト゛ッタ。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21040</b> MS$="ホ゛クハ ハシッタ。 シカシ、ホ゛ウコ゛フクカ゛ オモクテ コロンテ゛シマッタ。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21050</b> MS$="&#95;テ゛ロリアン&#95;ハ ナヤヲ フタタヒ゛ ツキヤフ゛リ マツノ ナエキ゛ヲ 1ホ゜ンタオシテ シ゛ャリミチヘ テ゛タ。 ウシロテ゛ シ゛ュウセイカ゛ トオサ゛カッテイク。":GOSUB 2000:GOSUB 4000:RETURN 21510</pre>

SCENE 11, the empty lot where his house will be (PIC17): look, listen (out of plutonium) and go into town

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21500</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21510</b> SC=11:GOSUB 3000:PN=17:GOSUB  1000:MS$="フシキ゛ナ フウケイカ゛ ヒロカ゛ッテイタ。 ソコハ タシカニ シ゛フ゛ンノ ウチノアッタトコロナノニ イエナト゛ イッケンモナイ。 カワリニ`&#95;ライアン&#95; フ゛ンシ゛ョウチ`ト カカレタ カンハ゛ンカ゛ タッテイルタ゛ケタ゛":GOSUB  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21520</b> RESTORE 60:GOSUB 100:ON L GOSUB 21610,6000,6000,6000,22010,6000,6000,6000,22410,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21530</b> GOTO 21520</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21610</b> RESTORE 21610:DATA 2,&#95;インハ゜ネ&#95;,マワリ,カンハ゛ン</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21620</b> GOSUB 100:ON L GOTO 21630,21640,21650</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21630</b> MS$="&#95;インストルメント・ハ゜ネル&#95;ノ ヨコノ &#95;テ゛シ゛タルカウンター&#95;ハ 1955め11も 5やト ヒョウシ゛シテイル!":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21640</b> MS$="ヒロイ アキチニ カンハ゛ンカ゛ タッテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21650</b> MS$="`&#95;モテ゛ルハウス&#95; キョウカラ アスノ イエニスム! &#95;ライアン&#95;シ゛ュウタク コノフユ カンセイヨテイ`":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>22010</b> MS$="ソノトキ &#95;フ゛サ゛ー&#95;ノ オトカ゛シタ。ソノホウヲ ミルト &#95;フ゜ルトニウム&#95; ネンリョウキ゛レノ &#95;ランフ゜&#95;カ゛ カカ゛ヤイテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>22410</b> MS$="トリアエス゛ ホ゛クハ クルマヲカンハ゛ンノ ウシロヘ カクシテ マチニ イクコトニシタ。":GOSUB 2000:GOSUB 4000:RETURN 23000</pre>

SCENE 12, the town in 1955 (PIC18)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23010</b> SC=12:GOSUB 3000:PN=18:GOSUB 1000:MS$="ヨカ゛ アケテ マチヘ テ゛タ。 コノマチテ゛ ミライヘ カエル ホウホウヲ ミツケナケレハ゛ イケナイ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23020</b> RESTORE 60:GOSUB 100:ON L GOSUB 23110,6000,6000,6000,23510,23610,23710,23810,23910,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23030</b> GOTO 23020</pre>

Look, listen, ask, search for a phone and take the newspaper with the date

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23110</b> RESTORE 23110:DATA 3,マチナミ,トケイトウ,&#95;ソータ゛ショッフ゜&#95;,エイカ゛カン</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23120</b> GOSUB  100:ON L GOTO  23130,23140,23150,23160</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23130</b> MS$="ト゛ウミテモ 1950めタ゛イノ マチナミタ゛。マルテ゛ エイカ゛ノ &#95;セット&#95; ミタイタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23140</b> MS$="マタ゛ トケイトウハ キレイテ゛ ウコ゛イテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23150</b> MS$="チチト ハハノ ハナシニ ヨクテ゛テクル &#95;ソータ゛ショッフ゜&#95;タ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23160</b> MS$="「&#95;ロナルト゛・レーカ゛ン&#95;」シュエン 「&#95;ハ゛ッファロー&#95;ヘイケ゛ン」ト カンハ゛ンニハ カカレテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23510</b> MS$="&#95;レコート゛ショッフ゜&#95;カラハ &#95;オールテ゛ィース゛&#95;カ゛ ナカ゛レテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23610</b> MS$="タ゛レカニ ナニカヲ タス゛ネヨウトシタカ゛ ナニヲ タス゛ネレハ゛イイノカ ワカラナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23710</b> RESTORE 23710:DATA 1,テ゛ンワ&#95;ホ゛ックス&#95;,ケイカン</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23720</b> GOSUB 100:ON L GOTO 23730,23740</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23730</b> MS$="テ゛ンワハ ミツカラナイ。 ト゛コカミセノナカニテ゛モ ハイレハ゛ アルカモ シレナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23740</b> MS$="ミチヲ タス゛ネヨウト オモッタカ゛、 カンシ゛ンノ シ゛ュウショカ゛ ワカラナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23810</b> MS$="ホ゛クハ &#95;コ゛ミ&#95;カコ゛ニステラレタ シンフ゛ンヲ ヒロッテヨンタ゛。 ヒツ゛ケハ`1955め11も5や`ト ナッテイタ。 ココハヤハリ 30めマエノ セカイ ナンタ゛。":GOTO  2000</pre>

Go: the tower, no; the cinema, if he has his wallet, and it is later when he comes out (EI = 1); the soda shop; or Doc's house, if he knows the address (AD = 1)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23910</b> RESTORE  23910:DATA 3,トケイトウ,エイカ゛カン,&#95;ソータ゛ショッフ゜&#95;,&#95;ト゛ク&#95;ノイエ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23920</b> GOSUB 100:ON L GOTO 23930,23940,23950,23960</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23930</b> MS$="イリク゛チテ゛ 「カンケイシャ イカ゛イ タチイリキンシ」ト コトワラレタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23940</b> IF MOT(5) THENMS$="エイカ゛ヲ ミナカ゛ラ ツイ ネコンテ゛ シマッタ。 キカ゛ツクト、エイカ゛カ゛チョウト゛ オワルトコロタ゛ッタ。 シカタナク、&#95;ソータ゛ショッフ゜&#95;ヘテ゛モ イクコトニシタ。":EI=1:GOSUB 2000:GOSUB 4000:RETURN 24500 ELSE MS$="ホ゛クハ サイフヲ モッテナイコトニ キカ゛ツイタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23950</b> RETURN  24500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23960</b> IF AD THEN SC=18:RETURN  29000 ELSE MS$="コノシ゛タ゛イノ &#95;ト゛ク&#95;ノ シ゛ュウショヲ ホ゛クハ シラナカッタ。":GOTO  2000</pre>

SCENE 13, the soda shop (PIC19)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24500</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24510</b> SC=13:GOSUB 3000:PN=19:GOSUB  1000:MS$="&#95;ソータ゛ショッフ゜&#95;ニ ハイッタ。 ココハ チチト ハハカ゛ イツモ ハナシテイタトコロニ チカ゛イナイ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24520</b> RESTORE 60:GOSUB 100:ON L GOSUB 24610,6000,24810,24910,25010,25430,25110,6000,25410,25510,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24530</b> GOTO 24520</pre>

Look; talk to the owner, who wants him to order first. Ordering "Tab" or "Pepsi Free" is no good: the owner does not understand those names

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24610</b> RESTORE 24610:DATA 1,マワリ,&#95;カウンター&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24620</b> GOSUB 100:ON L GOTO 24630,24640</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24630</b> MS$="カヘ゛ニハ オオキク「&#95;コーヒー&#95; 1ハ゜イ 5&#95;セント&#95;」 トハッテアル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24640</b> MS$="&#95;カウンター&#95;テ゛ハ、ホ゛クトオナイト゛シ クライノ オトコカ゛ カキモノヲ シテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24810</b> IF TU THEN MS$="ホ゛クハ、&#95;マスター&#95;ニ ハナシヲ キコウトシタ。 ソノトキ「&#95;マクフライ&#95;!」ト イキナリ ウシロカラ コエヲ カケラレタ。":GOSUB 2000:GOSUB 4000:RETURN  27500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24820</b> MS$="ホ゛クハ、&#95;マスター&#95;ニ ハナシヲ キコウト シタカ゛、&#95;マスター&#95;ハ「チュウモンヲ サキニシナ。」トイッタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24830</b> RESTORE  24830:DATA 2,&#95;タフ゛&#95;,&#95;ヘ゜フ゜シフリー&#95;,&#95;コーヒー&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24840</b> GOSUB 100:ON L GOTO 24850,24860,24870</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24850</b> MS$="「&#95;タフ゛&#95;ッテノハ カンシ゛ョウカ゛キノコトタ゛ チュウモンシナキャ &#95;タフ゛&#95;ハタ゛セナイセ゛。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24860</b> MS$="「&#95;ヘ゜フ゜シ&#95; ハ タタ゛シ゛ャ ナイセ゛。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24870</b> MS$="「5&#95;セント&#95;タ゛」":TU=1:GOTO 2000</pre>

Saying "a drink without sugar" is ordering too (TU = 1); listen to the jukebox; search

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24910</b> IF TU=0 THEN MS$="「サトウヌキノ ノミモノ」ト チュウモンスルト &#95;コーヒー&#95;カ゛ テ゛テキタ。":TU=1:GOTO 2000 ELSE 24810</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25010</b> MS$="&#95;シ゛ュークホ゛ックス&#95;カラハ `&#95;テ゛イヒ゛ー・クロケット&#95;`カ゛ ナカ゛レテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25110</b> MS$="テ゛ンワヲ サカ゛シタカ゛ ワカラナイ &#95;マスター&#95;ニキクホウカ゛ ハヤソウタ゛。":GOTO 2000</pre>

Go to the phone booth, the counter or outside; use the phone

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25410</b> RESTORE  25410:DATA 2,テ゛ンワ&#95;フ゛ース&#95;,&#95;カウンター&#95;,ソト</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25420</b> GOSUB 100:ON L GOTO 25430,25440,25450</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25430</b> MS$="ホ゛クハ &#95;マスター&#95;ニ テ゛ンワ&#95;フ゛ース&#95;ノ ハ゛ショヲ キイタ。":GOSUB 2000:RETURN 26000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25440</b> MS$="ホ゛クハ キノヨワソウナ オトコノ トナリニ スワッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25450</b> MS$="シカタナク ソトヘ テ゛テシマッタ。":GOSUB 2000:GOSUB 4000:RETURN 23000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25510</b> MS$="ホ゛クハ テ゛ンワヲ ツカオウトオモッテ テ゛ンワ&#95;フ゛ース&#95;ノホウヘ イッタ。":GOSUB 2000:RETURN 26000</pre>

SCENE 14, the phone booth: it has no picture (PIC20 is missing). The menu comes without SAVE

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26010</b> GOSUB 4000:SC=14:GOSUB 3000:MS$="トリアエス゛、 ホ゛クノシッテイルヒトニ レンラクヲ トラナケリャ ナラナイ。 ソレモ コノシ゛タ゛イニ ホ゛クノ ハナシヲ キイテクレル ヒトニタ゛。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26020</b> RESTORE 60:READ M:M=M-1:GOSUB 105:ON L GOSUB 26110,6000,26310,6000,26510,6000,26710,6000,26910,27010,6000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26030</b> GOTO 26020</pre>

Look at the phone or the wristwatch; listen; search the phone book for Doc's address (AD = 1); go back

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26110</b> RESTORE 26110:DATA 1,テ゛ンワキ,トケイ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26120</b> GOSUB 100:ON L GOTO  26130,26140</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26130</b> MS$="&#95;タ゛イヤル&#95;シキテ゛ オマケニ シ゛ュワキハ オオキクテ オモソウタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26140</b> IF MOT(3) THENMS$="ホ゛クハ ナニケ゛ナク ウテ゛ト゛ケイヲ ミヨウトシタ。 ソノトキ、 トケイノ &#95;アラーム&#95;カ゛ ナリタ゛シタ。 マス゛イ!アワテテ &#95;ホ゜ケット&#95;ニ カクシタ。":GOTO 2000 ELSE MS$="ホ゛クハ トケイヲ モッテイナイコトニ キカ゛ツイタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26310</b> IF AD THEN 27040 ELSE 27030</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26510</b> MS$="ミセノ &#95;シ゛ュウクホ゛ックス&#95;カラノ オンカ゛クカ゛ キコエテクル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26710</b> MS$="テ゛ンワチョウテ゛ ワカッタコトハ、&#95;ト゛ク&#95;ノ シ゛ュウショト テ゛ンワハ゛ンコ゛ウ タ゛ッタ。":AD=1:GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26910</b> RESTORE  26910:DATA 1,&#95;カウンター&#95;,ソト</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26920</b> GOSUB 100:ON L GOTO 26930,26940</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26930</b> MS$="ホ゛クハ &#95;マスター&#95;ニ ハナシヲ キコウト &#95;カウンター&#95;ヘ ムカッタ。":GOSUB 2000:GOSUB 4000:RETURN 24520</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26940</b> MS$="ココニハ モウ ヨウシ゛カ゛ナイ。 ホ゛クハ &#95;ソータ゛ショッフ゜&#95;ヲ テ゛タ。":GOSUB 2000:GOSUB 4000:RETURN 23000</pre>

Phone: impossible without the number; if he has been to the cinema, Doc answers and he goes straight to his house (scene 18), skipping his father's accident

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27010</b> RESTORE 27010:DATA 1,テ゛ンワキ,テ゛ンワチョウ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27020</b> GOSUB 100:ON L GOTO 27030,27060</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27030</b> IF AD=0 THEN MS$="テ゛ンワヲ カケヨウト オモッタカ゛、 テ゛ンワハ゛ンコ゛ウカ゛ ワカラナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27040</b> IF EI THEN MS$="「&#95;ト゛クター・フ゛ラウン&#95;テ゛スカ?シ゛ツハ オリイッテ ソウタ゛ンシタイコトカ゛ アルンテ゛スカ゛・・・」&#95;ト゛ク&#95;カ゛ Okシタノテ゛ チョクセツ アイニ イクコトニシタ。":GOSUB 2000:SC=18:RETURN 29000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27050</b> MS$="ト゛ウシテモ カカラナイ。 ホ゛クハ &#95;ト゛ク&#95;ノシ゛ュウショノ アル&#95;ヘ゜ーシ゛&#95;ヲ ヒキチキ゛リ、 テンナイヘ モト゛ッタ。":GOSUB 2000:GOSUB 4000:RETURN 24520</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27060</b> MS$="ホ゛クハ、テ゛ンワチョウテ゛ &#95;ト゛ク&#95;ノシ゛ュウショト テ゛ンワハ゛ンコ゛ウヲ シラヘ゛タ。":AD=1:GOTO 2000</pre>

SCENE 15, George and Biff in the soda shop (PIC21)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27500</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27510</b> GOSUB 3000:SC=15:PN=21:GOSUB 1000:MS$="コエニ オト゛ロイテ フリカエルト、4ニンノ フリョウッホ゜イオトコカ゛ タッテイタ。ソノウチノ ヒトリニハ ミオホ゛エカ゛アル。 &#95;ヒ゛フ&#95;タ゛。 カレハ、ホ゛クノ ヨコニイル オトコニ コエヲ カケタノタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27520</b>  MS$="ホ゛クノ ヨコニイルオトコハ、ナント&#95;シ゛ョーシ゛・マクフライ&#95;!":GOSUB 2000:MS$="ホ゛クノ チチオヤタ゛ッタ。":GOSUB 2000:GOSUB 4000:MS$="チチハ、30めマエカラ、&#95;ヒ゛フ&#95;ニ アタマカ゛ アカ゛ラナカッタラシイ。&#95;ヒ゛フ&#95;ハチチニ シュクタ゛イヲヤッテオクヨウ イイツケテ テ゛テイッテ シマッタ。 ソレヲ ミテイタ コクシ゛ンテンインカ゛ チチヲ ハケ゛マシテイル。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27530</b> RESTORE 60:GOSUB 100:ON L GOSUB 27610,6000,27810,27830,6000,28110,28210,6000,28410,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27540</b> GOTO 27530</pre>

Look at, talk to and ask his father, the owner and Goldie Wilson

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27600</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27610</b> RESTORE 27610:DATA 1,チチオヤ,テンイン</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27620</b> GOSUB 100:ON L GOTO 27630,27640</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27630</b> MS$="ホ゛クハ、 オソルオソル チチヲミタ。 マチカ゛イナイ。 ホ゛クハ オト゛ロクトトモニ コノコロカラタ゛ラシナイチチニ カ゛ッカリシテシマッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27640</b> MS$="コクシ゛ンテンインハ チチヲハケ゛マシテイルカ゛、 チチハ ナマヘンシ゛ヲ スルハ゛カリタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27810</b> RESTORE 27810:DATA 2,チチオヤ,&#95;マスター&#95;,テンイン</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27820</b> GOSUB 100:ON L GOTO  27830,27840,27850</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27830</b> MS$="「&#95;シ゛ョーシ゛、ヒ゛フ&#95;ノヨウナヤツノ イイナリニナッチャ タ゛メタ゛ヨ。」ト  ホ゛クハ オモワス゛ イッテシマッタ。 チチハ ウサンクサソウニ ホ゛クヲミルト「ホットイテクレ。」トイッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27840</b> MS$="&#95;マスター&#95;ハ「ツイカ チョウモンカ゛ ナインナラ テ゛テイッテクレナイカ。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27850</b> MS$="コクシ゛ンテンイント ハナシヲ スルト「ワタシハ、&#95;コ゛ールテ゛ィ・ウィルソン&#95;。ワタシハ イッショウヲ コンナトコロテ゛ オワラセマセンヨ。」ト イキコ゛ンテ゛イル。 ソレモソノハス゛、 ミライノシチョウ ナンタ゛カラ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28110</b> MS$="「&#95;シ゛ョーシ゛、シ゛ョーシ゛・マクフライ&#95;タ゛ロ?」ホ゛クカ゛ キクト、チチハ ウサンクサケ゛ニ ホ゛クヲミテイッタ。「ソウタ゛ケト゛、キミハタ゛レナンタ゛。」":GOTO 2000</pre>

Follow his father (scene 16) or go to Doc's house (18), even if he has not looked in the phone book

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28210</b> MS$="チチハ イツノマニカ テ゛テイッテシマッタ。ホ゛クハ チチヲサカ゛スタメ イソイテ゛ ミセヲテ゛タ。":GOSUB 2000:SC=16:RETURN 29000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28410</b> RESTORE 28410:DATA 1,ソト,&#95;ト゛ク&#95;ノイエ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28420</b> GOSUB 100:ON L GOTO  28430,28450</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28430</b> MS$="チチハ イツノマニカ テ゛テイッテシマッタ。 シカタナク、ホ゛クハ ミセヲ テ゛ルコトニシタ。":GOSUB 2000:GOSUB 4000:MS$="ミセヲテ゛タトコロテ゛ シ゛テンシャテ゛ハシル チチヲ ミツケタ。イソイテ゛ アトヲオイカケナキャ":GOSUB 2000:SC=16:RETURN 29000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28450</b> IF AD THEN MS$="ホ゛クハ、&#95;ト゛ク&#95;ニアッテ ミライニモト゛ルホウホウヲ ソウタ゛ンスルコトニシタ。":GOSUB 2000:SC=18:RETURN 29000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28460</b> MS$="ホ゛クハ テ゛ンワチョウテ゛ &#95;ト゛ク&#95;ノシ゛ュウショヲ シラヘ゛、&#95;ト゛ク&#95;ニ チョクセツ アイニイクコトニシタ。":GOSUB 2000:SC=18:RETURN 29000</pre>

Stores the variables and loads NO2

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29000</b> MS$="シハ゛ラク オマチ クタ゛サイ。":GOSUB 2000:GOSUB 7200:RUN "no2</pre>

Bad ending: again from the title, or NEW, which wipes the program and leaves BASIC

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40000</b> MS$="アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス。 モウイチト゛ チョウセン シマスカ?":GOSUB 2000:GOSUB 500:IF S1 THEN NEW ELSE RUN "autoexec.bas</pre>

Errors: 53 (missing file), 69 (read error) and 68 (write-protected), warns and tries again; 54 (already open), only asks for the space bar; any other, a beep and the same again. With no disk the error is 70, so it beeps and does not say what is wrong

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45005</b> GOSUB 300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45010</b> IF ERR=54 THEN CLOSE #2:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45020</b> IF ERR=53 THEN MS$="&#95;テ゛ィスケット&#95;カ゛ チカ゛イマス &#95;テ゛ィスク&#95;ヲ カクニン シテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45030</b> IF ERR=69 THEN MS$="&#95;テ゛ィスク&#95;カ゛ ハイッテイマセン &#95;テ゛ィスク&#95;ヲ イレテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45040</b> IF ERR=68 THEN MS$="&#95;テ゛ィスク&#95;ニ &#95;ライトフ゜ロテクト&#95;カ゛ カカッテイマス ハス゛シテクタ゛サイ。":GOSUB 2000:GOSUB 4000:CLOSE #2:RESUME 6000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45050</b> BEEP:RESUME</pre>

## NO2


The command to save the program again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1</b> 'SAVE"No2"</pre>

Set-up, and asks for disk 2 if needed (46000)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5</b> CLEAR 200,&amp;HD8FF:MAXFILES=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7</b> ON STOP GOSUB 6000:STOP ON</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> DEFINT A-Z:DEFUSR0=&amp;HDB00:ON ERROR GOTO 45000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20</b> DIM A$(11),MOT(11),VR(14):GOSUB 7000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30</b> OPEN "GRP:" FOR OUTPUT AS #1:COLOR 15,0,0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35</b> GOSUB 46000</pre>

The palette, again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40</b> COLOR=(0,0,0,0):COLOR=(1,0,0,7):COLOR=(2,7,0,0)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>43</b> COLOR=(3,7,0,7):COLOR=(4,0,7,0):COLOR=(5,0,7,7)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>47</b> COLOR=(6,7,7,0):COLOR=(7,7,7,7)</pre>

The twelve orders of the menu: look, show, talk, say, listen, ask, search, take, go, use, do nothing and SAVE

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60</b> DATA 11,ミル,ミセル,ハナス,イウ,キク,タス゛ネル,サカ゛ス,トル,イク,ツカウ,ナニモシナイ,SAVE</pre>

From 32 on, to NO3. It is also the way out of scene 21 without having saved the father, which sets SC = 39

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>65</b> IF SC&gt;31 THEN24050</pre>

To scene SC, 16 to 31

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>70</b> ON SC-15 GOTO 10000,10450,11650,13100,14200,15250,16750,16900,17150,17300,20000,21500,23000,23090,23500,24000</pre>

A menu: reads how many options there are and writes them on the right

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>90</b> 'COMMAND</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> GOSUB 3000:READ M:C=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>105</b> FOR I=0 TO M:READ A$(I):PRESET(400,(I+2)&#42;8):MS$=A$(I):GOSUB 2000:NEXT</pre>

Choosing, as in NO1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> YOM$="":L=0:L1=0:C=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> IF YOM$=CHR$(13) GOTO 210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>125</b> LINE(393,15+L&#42;8)-(511,22+L&#42;8),1,BF,XOR:L=L1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> YOM$=INPUT$(1):YO=ASC(YOM$):L1=L+(YO=30)-(YO=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>135</b> IF L1=&gt;M+1 THEN L1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>136</b> IF L1&lt;0 THEN L1=M</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> LINE(393,15+L1&#42;8)-(511,22+L1&#42;8),1,BF,XOR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>200</b> GOTO 120</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> L=L+1:GOSUB 3000</pre>

Wipes the text area, from row 160 down

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>300</b> LINE(0,160)-(511,211),0,BF:PRESET(0,160):RETURN</pre>

The Yes / No question. S1 = 0 means yes. The bar starts where the previous question left it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>500</b> 'YES NO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>510</b> GOSUB 3000:YN$=""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>520</b> PRESET(400,16):PRINT #1,"Yes or No?"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>530</b> PRESET(422,32):PRINT #1,"Yes":PRESET(422,48):PRINT #1,"No"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>550</b> IF YN$=CHR$(13) GOTO 620</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>560</b> LINE(420,32+S&#42;16)-(464,38+S&#42;16),1,BF,XOR:S=S1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>570</b> YN$=INPUT$(1):YN=ASC(YN$):S1=S1+(YN=30)-(YN=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>580</b> IF S1&lt;0 THEN S1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>590</b> IF S1&gt;1 THEN S1=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>600</b> LINE(420,32+S1&#42;16)-(464,38+S1&#42;16),1,BF,XOR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>610</b> GOTO 550</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>620</b> GOSUB 3000:GOTO 300</pre>

Draw picture PN: wipes the space, opens the file only to learn its first cluster (bytes 26 and 27 of its record), turns it into a sector and calls 0xDB00

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1000</b> 'PICTURE</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1010</b> LINE(7,35)-(386,146),0,BF:FI$="PIC"+MID$(STR$(PN),2)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1040</b> OPEN FI$ FOR INPUT AS #2:A=VARPTR(#2):B=PEEK(A+1)+PEEK(A+2)&#42;256-65536:A=PEEK(B+26)+PEEK(B+27)&#42;256:A=2&#42;A+8:CLOSE #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1045</b> POKE &amp;HDC00,A MOD 256:POKE &amp;HDC01,INT(A/256)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1060</b> A%=USR0(A%)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1070</b> GOTO 300</pre>

Write MS$: starts in hiragana; with C = 1 (menu options) it leaves no margin

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2000</b> KN=1:B=1:IF C=0 THEN PRINT #1,"    ";</pre>

Letter by letter: an underscore switches between hiragana and katakana; in hiragana, 32 is taken from or added to each letter

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2010</b> FOR KK=1 TO LEN(MS$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2020</b> A$=MID$(MS$,KK,1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2030</b> IF A$="&#95;" THEN KN=1-KN:A$="":GOTO 2110</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2040</b> IF (A$&gt;="ヲ" AND A$&lt;="ソ") AND KN THEN A$=CHR$(ASC(A$)-&amp;H20)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2050</b> IF (A$&gt;="タ" AND A$&lt;="ン") AND KN THEN A$=CHR$(ASC(A$)+&amp;H20):GOTO 2100</pre>

Six abbreviations: め year, も month, や day, ゆ hour, よ minute, ら second

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2060</b> IF A$="め" THEN A$="ねん"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2070</b> IF A$="も" THEN A$="か゛つ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2075</b> IF A$="や" THEN A$="にち"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2080</b> IF A$="ゆ" THEN A$="し゛"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2085</b> IF A$="よ" THEN A$="ふ゜ん"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2090</b> IF A$="ら" THEN A$="ひ゛ょう"</pre>

Writes it; after 40 letters it starts a new line, even in the middle of a word

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2100</b> FOR KJ=1 TO LEN(A$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2103</b> IF B=41 THEN PRINT #1," ":PRINT #1,"    ";:B=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2105</b> PRINT #1,MID$(A$,KJ,1);:B=B+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2107</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2110</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2130</b> PRINT #1,""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2140</b> RETURN</pre>

Wipes the menu

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3000</b> LINE(385,15)-(511,118),0,BF:PRESET(0,160):RETURN</pre>

Asks for the space bar, waits for it and wipes the texts

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4000</b> PRINT #1,SPC(20);:MS$="&#95;スヘ゜ース・キー&#95;ヲ オシテクタ゛サイ":GOSUB 2000:W$=""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4010</b> IF W$=" " THEN 300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4020</b> W$=INPUT$(1):GOTO 4010</pre>

SAVE, the same; from scene 20 on it asks for disk 1 first and disk 2 afterwards

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5000</b> 'SAVE</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5005</b> IF SC&gt;19 THEN MS$="&#95;テ゛ィスク&#95; No1ニ イレカエテクタ゛サイ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5010</b> OPEN "save" FOR INPUT AS #2:I$=INPUT$(5,2):IF I$="BTTFb" THEN CLOSE #2:KILL"SAVE":OPEN "save" FOR OUTPUT AS #2 ELSE CLOSE #2:ERROR 63</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5020</b> GOSUB 7500:PRINT #2,"BTTFb":FOR I=1 TO 14:PRINT #2,VR(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5030</b> FOR I=0 TO 11:PRINT #2,MOT(I):NEXT:CLOSE #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5040</b> IF SC&gt;19 THEN MS$="&#95;テ゛ィスク&#95; No2ニ イレカエテクタ゛サイ。":GOSUB 2000:GOSUB 4000</pre>

Return doing nothing: this is what the orders that are of no use in a scene do

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>6000</b> RETURN</pre>

The fourteen variables and the luggage, from memory to the program (7000) and back (7200)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7000</b> D=&amp;HDC10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7010</b> FOR I=1 TO 14:VR(I)=PEEK(D+I):NEXT:FOR I=0 TO 11:MOT(I)=PEEK(D+15+I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7100</b> AD=VR(1):DE=VR(2):BF=VR(3):DA=VR(4):EI=VR(5):PA=VR(6):SC=VR(7):SS=VR(8):TU=VR(9):VD=VR(10):PM=VR(11):TT=VR(12):HEC=VR(13):TE=VR(14):RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7200</b> GOSUB 7500:D=&amp;HDC10:FOR I=1 TO 14:POKE D+I,ABS(VR(I)):NEXT:FOR I=0 TO 11:POKE D+I+15,ABS(MOT(I)):NEXT:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7500</b> VR(1)=AD:VR(2)=DE:VR(3)=BF:VR(4)=DA:VR(5)=EI:VR(6)=PA:VR(7)=SC:VR(8)=SS:VR(9)=TU:VR(10)=VD:VR(11)=PM:VR(12)=TT:VR(13)=HEC:VR(14)=TE:RETURN</pre>

SCENE 16, George is peeping from a tree and falls (PIC22). The first question that matters: save him or not

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10000</b> 'シーン16</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10050</b> SC=16:PN=22:GOSUB  1000:MS$="チチヲ オイカケテ キテミルト、 チチハ キノウエカラ ムカイノイエノ 2カイヲノソ゛イテイタ。ナンテコッタ。":GOSUB 2000:GOSUB 4000:MS$="チチハ トツセ゛ン &#95;ハ゛ランス&#95;ヲ クス゛シ キノウエカラ オチテシマッタ。 ソコヘ ウンワルク クルマカ゛ ヤッテキタ。! タスケル?":GOSUB 2000:GOSUB 500:GOSUB 3000</pre>

Save him: TT = 1 (PIC23). Marty gets hit instead

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10100</b> IF S1=0 THEN TT=1:PN=23:GOSUB 1000:MS$="ホ゛クハ チチヲ ツキトハ゛シ、ミカ゛ワリニ クルマニ ハネラレテシマッタ。 タオレタトキ シ゛メンニアタマヲウッタヨウタ゛ タ゛ンタ゛ン イシキカ゛ ウスレテクル。":GOSUB 2000:GOSUB 4000:GOTO 10300</pre>

Not save him, knowing Doc's address: the parents meet and he goes to Doc's. BF = 2: the good ending is lost

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10150</b> IF AD THEN MS$="チチハ クルマニ ハネラレ、イシキヲ ウシナッテイル。クルマカラ オリテキタ ウンテンシュヲミルト ナント! ホ゛クノ オシ゛イチャンタ゛ッタ。 ":GOSUB 2000:GOSUB 4000:MS$="ホ゛クハ、チチト ハハノ テ゛アイヲ モクケ゛キシタンタ゛。 ホ゛クハ トリアエス゛、&#95;ト゛ク&#95;ノイエニ イッテミルコトニシタ。":GOSUB 2000:GOSUB 4000:BF=2:GOTO 11650</pre>

Not save him without the address: Marty fades away (ending 4)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10200</b> MS$="チチカ゛ ハネラレタトタン、ホ゛クマテ゛ イシキカ゛ウスレテキタ。 コノトキニナッテ、チチカ゛シンタ゛ラ ホ゛クノソンサ゛イカ゛ ナクナルコトニ キカ゛ツイタ。シカシ、キカ゛ツクノカ゛ チョット オソカッタ ミタイタ゛。":GOSUB 2000:GOSUB 4000:GOTO 36610</pre>

SCENE 17: he wakes in the dark; his mother, young (PIC24)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10250</b> 'シーン17</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10300</b> SC=17:GOSUB 3000:LINE(8,36)-(386,150),0,BF:GOSUB 300:MS$="キカ゛ツクト マックラナ ヘヤノ ナカタ゛ッタ。 ナツカシイ ハハノ コエカ゛シタ。 イママテ゛ノ コトハ キット ユメタ゛ッタニ チカ゛イナイ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10350</b> MS$="「オカシナ ユメヲ ミタンタ゛。30めモ カコヘ イッタユメ」ト ホ゛クカ゛イウト、ハハ ハ、「モウ タ゛イシ゛ョウフ゛ヨ、アナタハ フ゛シ゛ニ カエッテキタノヨ 1955めニ。」トイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10400</b> PN=24:GOSUB 1000:MS$="「1955め!」":GOSUB 2000:MS$="オモワス゛ トヒ゛オキ アカリヲツケルト、ソハ゛ニハ マタ゛ ワカイコロノ ハハカ゛イタ。":GOSUB 2000:GOSUB 4000</pre>

Dinner with the Baines family (PIC25)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10450</b> PN=25:GOSUB 1000:MS$="ホ゛クハ、&#95;ヘ゛インス゛&#95; イッカノユウショクニ マネカレタ。ホ゛クノセキハ ハハノトナリテ゛ ハハハ、ナントナク アツイマナサ゛シヲ オクッテクル。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10500</b> RESTORE  60:GOSUB 100:ON L GOSUB 10650,10900,11000,6000,6000,11150,6000,6000,11350,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10550</b> GOTO  10500</pre>

Look, show, talk and ask about Doc's street

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10650</b> RESTORE  10650:DATA 1,&#95;テレヒ゛&#95;,&#95;テーフ゛ル&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10700</b> GOSUB 100:ON L GOTO 10750,10800</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10750</b> MS$="キョウハシ゛メテトト゛イタトイウ &#95;テレヒ゛&#95;ヲ ミテイルト、`&#95;ハネムーンナース゛&#95;`ノ ホウソウチュウ タ゛ッタ。 ホ゛クハ、サイホウソウテ゛ ナント゛モ ミテイタカ゛、ホンホウソウハ ハシ゛メテタ゛ッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10800</b> MS$="ウチテ゛ テ゛テクル リョウリト オナシ゛ &#95;マッシュホ゜テト&#95;ヤ、 &#95;ミート・ローフ&#95;ナト゛カ゛ ナランテ゛イル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10900</b> MS$="ココテ゛ ミライノモノヲ ミセヒ゛ラカシテモ シカタナイミタイタ゛。 ナンタッテ&#95;タ゛ウンヘ゛スト&#95;ヲ キュウメイト゛ウイト イウ ヒトタチナンタ゛カラ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11000</b> MS$="カソ゛クノヒトタチハ、コンヤ トマッテイクヨウニ、 ススメテクレタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11150</b> MS$="「&#95;リハ゛ーサイト゛・ト゛ライフ゛&#95;ッテ ト゛コテ゛スカ?」ホ゛クハ &#95;ト゛ク&#95;ノ シ゛ュウショヲ タシカメルタメ キイテミタ。「マチノ ヒカ゛シカ゛ワ &#95;メーフ゜ル&#95;ノ1&#95;フ゛ロック&#95;サキタ゛ヨ」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11160</b> MS$="「&#95;シ゛ョン・&#95;F&#95;・ケネテ゛ィ・ト゛ライフ゛&#95;ノコトカ・・」イッテシマッテカラ シマッタトオモッタ、ミンナ ケケ゛ンナカオテ゛ ホ゛クヲ ミテイル。":GOTO 2000</pre>

To Doc's house, or stay the night, which is ending 3: it was all a dream

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11350</b> RESTORE  11350:DATA 1,&#95;ト゛ク&#95;ノイエ,ココニトト゛マル</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11400</b> GOSUB 100:ON L GOTO 11450,11500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11450</b> MS$="ホ゛クハ、&#95;ヘ゛インス゛&#95; イッカノ ヒトタチカ゛、コンヤ トマッテイクヨウニ ススメルノヲ コトワッテ、&#95;ト゛ク&#95;ノイエニ ムカッタ。":GOSUB 2000:GOSUB 4000:RETURN 11650</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11500</b> MS$="ホ゛クハ、&#95;ヘ゛インス゛&#95; イッカノ ススメニ オウシ゛、ココニ トマルコトヲ ショウチ シタ。":GOSUB 2000:GOSUB 4000:GOSUB 3000:RETURN  36200</pre>

SCENE 18, Doc's house (PIC26)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11650</b> 'シーン18</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11700</b> SC=18:GOSUB 3000:PN=26:GOSUB 1000:MS$="&#95;ト゛ク&#95;ノ イエニツイタ。ホ゛クカ゛ &#95;ノック&#95;ヲスルナリ、&#95;ト゛ク&#95;ハ、ホ゛クヲイエニ ヒキコミ イッタ。「キミハ ナニモ シャヘ゛ッチャイカン。 コノキカイテ゛ キミノコトヲ アテテヤロウ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11750</b> MS$="&#95;ト゛ク&#95;ハ ホ゛クカ゛シャヘ゛ロウトスルノヲ サエキ゛リ イッタ。 「キミハ、シンフ゛ンノ カンユウニ キタ。チカ゛ウ? シ゛ャア キフヲ モトメニキタ!」":GOSUB 2000:MS$="ホ゛クハ オモワス゛ サケンタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11800</b> MS$="「チカ゛ウンテ゛ス&#95;ト゛ク&#95;。 ホ゛クハ アナタノ ツクッタ &#95;タイムマシン&#95;テ゛1985めノ ミライカラ ヤッテキタンテ゛ス。」":GOSUB 2000:MS$="&#95;ト゛ク&#95;ハ アキレタカオテ゛ イキナリ ホ゛クヲ オイタ゛ソウトシタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11850</b> RESTORE  60:GOSUB 100:ON L GOSUB 12000,12250,12550,12650,6000,12750,12800,6000,12950,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>11900</b> GOTO 11850</pre>

Look: Doc has a plaster on his forehead, and that is the clue

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12000</b> RESTORE  12000:DATA 1,&#95;ト゛ク&#95;,マワリ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12050</b> GOSUB 100:ON L GOTO 12100,12150</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12100</b> MS$="&#95;ト゛ク&#95;ノ ヒタイニハ、&#95;ハ゛ンソーコー&#95;カ゛アッタ。 キットキョウ &#95;トイレ&#95;テ゛スヘ゛ッテ アタマヲウッタンタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12150</b> MS$="ヘヤノカヘ゛ニハ ユウメイナ ハツメイカヤ カカ゛クシャノ ショウソ゛ウカ゛カ゛カサ゛ッテアル。":GOTO 2000</pre>

Show him the photo, the licence or the watch, and tell him about President Reagan: he does not believe it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12250</b> RESTORE  12250:DATA 2,シャシン,メンキョショウ,トケイ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12300</b> GOSUB 100:ON L GOTO 12350,12400,12450</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12350</b> MS$="「ホラ ホ゛クノ カソ゛クノシャシン。アネノT&#95;シャツ&#95;ニ 1984めト アルテ゛ショウ。」シカシ、&#95;ト゛ク&#95;ハ「コンナシャシン ショウコニ ナラン。ニイサンノ アタマカ゛ ナイソ゛!」トイッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12400</b> IF MOT(10) THEN MS$="「メンキョショウノヒツ゛ケヲ ミテクタ゛サイ! キケ゛ンカ゛1987めニナッテ イルテ゛ショウ。」「タシカニ ホンモノミタイタ゛ナ・・・」テ゛モ マタ゛&#95;ト゛ク&#95;ハ シンヨウ シテナイミタイタ゛。":GOTO 2000 ELSE MS$="シマッタ! メンキョショウヲ モッテキテナインタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12450</b> IF MOT(3) THEN MS$="ホ゛クノ &#95;テ゛シ゛タル&#95;ト゛ケイヲ &#95;ト゛ク&#95;ニ ミセタ。 シカシト゛クハ、「タシカニメス゛ラシイモノタ゛カ゛、 シンハツメイヲ ワシニ ミセニキタタ゛ケカモ シレンシ゛ャナイカ。」トイウ。":GOTO 2000 ELSE MS$="シマッタ! トケイヲ モッテナインタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12550</b> MS$="「ホ゛クニ ミライノコトヲ タス゛ネテミテクタ゛サイ。」「ソレシ゛ャ、1985ネンノタ゛イトウリョウハ タ゛レカネ?」「&#95;ロナルト゛・レーカ゛ン&#95;!」「ハイユウカ゛ タ゛イトウリョウニ!」&#95;ト゛ク&#95;ハ オオコ゛エテ゛ ワライタ゛シタ。":GOSUB 2000:MS$="コノママテ゛ハ オイタ゛サレテシマウ。":GOTO 2000</pre>

Say the thing about hitting his head in the toilet: the only thing that convinces him

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12650</b> MS$="ホ゛クハ タ゛イシ゛ナコトヲ オモイタ゛シ オオコ゛エテ゛ ウッタエタ。":GOSUB 2000:GOSUB 4000:MS$="「キョウ、&#95;トイレ&#95;テ゛ スヘ゛ッテ アタマヲ フ゛ツケテ、ソノトキニ シ゛ケ゛ンテンイリロンヲ オモイツイタテ゛ショウ。」 &#95;ト゛ク&#95;ハ ヤット シンヨウ シテクレタミタイタ゛。":GOSUB 2000:GOSUB 4000:RETURN 13150</pre>

Ask, search and go: nothing

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12750</b> MS$="「ト゛ウヤレハ゛ シンシ゛テモラエルンテ゛スカ?」 「ナニカ ショウコニナルコトテ゛モ イッテミタマエ!」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12800</b> MS$="ショウコニ ナルモノヲ サカ゛シテミタカ゛ ニモツハ クルマノナカニ ホトント゛オイテキテシマッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>12950</b> MS$="「&#95;ト゛ク&#95; ソレシ゛ャアナタノツクッタ &#95;タイムマシン&#95;ノトコロヘ イキマショウ。」トイッタカ゛ &#95;ト゛ク&#95;ハ ショウチ シテクレナイ。":GOTO 2000</pre>

SCENE 19, fetching the DeLorean (PIC27)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13100</b> 'シーン19</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13150</b> SC=19:GOSUB 3000:PN=27:GOSUB 1000:MS$="マヨナカ、&#95;ト゛ク&#95;ト ホ゛クハ &#95;テ゛ロリアン&#95;ヲ トリニイッタ。":GOSUB 2000:MS$="「スハ゛ラシイ!ワタシカ゛ コレヲ ハツメイスルノカ!」&#95;ト゛ク&#95;ハ シキリニ カンケ゛キ シテイタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13200</b> RESTORE  60:GOSUB 100:ON L GOSUB 13350,13600,13700,13750,6000,13850,6000,6000,14050,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13250</b> GOTO 13200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13350</b> RESTORE 13350:DATA 1,カンハ゛ン,マワリ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13400</b> GOSUB 100:ON L GOTO  13450,13500</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13450</b> MS$="&#95;モテ゛ルハウス&#95;`キョウカラ アシタノ イエニスム! &#95;ライアン&#95;シ゛ュウタク。 コノフユ カンセイヨテイ`":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13500</b> MS$="&#95;ト゛ク&#95;ノ クルマノ アカリ イカ゛イ、マックラテ゛ ナニモ ミエナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13600</b> MS$="ホ゛クハ &#95;ト゛ク&#95;ニ シ゛ケ゛ン テンイ カイロヲ ミセタ":GOSUB 2000:MS$="「マサシク シ゛ケ゛ン テンイカイロタ゛!」&#95;ト゛ク&#95;ノ テニハ、オナシ゛モノカ゛ エカ゛カレタ カミキレカ゛ アッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13700</b> MS$="「ヤッタソ゛!ハシ゛メテ ヤクニタツモノヲ ハツメイシタソ゛!」&#95;ト゛ク&#95;ハ シキリニ サケヒ゛コ゛エヲ アケ゛テイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13750</b> MS$="「ホ゛クノ イッタコトヲ シンシ゛テモラエマシタネ。」「アァ スマナカッタ。」 &#95;ト゛ク&#95;ハ &#95;テ゛ロリアン&#95;ニ ヒタスラカンケ゛キシテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>13850</b> MS$="「ウコ゛カセソウテ゛スカ?」「マタ゛ワカランナ、トニカク ケンキュウシツヘ ハコホ゛ウ。」":GOTO 2000</pre>

They take the car. With the camera (VD) to scene 20; without it, to 24. The disk is changed here

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14050</b> MS$="ホ゛クタチハ、 &#95;テ゛ロリアン&#95;ヲ &#95;ト゛ク&#95;ノケンキュウシツマテ゛ ハコンテ゛イッタ。":GOSUB 2000:GOSUB 4000:IF VD THEN SC=20:GOSUB 46000:GOTO 14250 ELSE SC=24:GOSUB 46000:RETURN 17200</pre>

SCENE 20, the video (PIC28). Watching it or asking makes Doc hear about the 1.21 gigawatts

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14200</b> 'シーン20</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14250</b> SC=20:GOSUB 3000:PN=28:GOSUB 1000:MS$="クルマヲ &#95;ト゛ク&#95;ノ イエヘ ハコヒ゛コミ、ホ゛クハ &#95;ヒ゛テ゛オ&#95;ヲ &#95;テレヒ゛&#95;ニツナイテ゛、アノシ゛ッケンノ キロクヲ ミセタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14300</b> RESTORE  60:GOSUB 100:ON L GOSUB 14450,14700,14800,6000,6000,14950,6000,6000,6000,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14350</b> GOTO 14300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14450</b> RESTORE  14450:DATA 1,&#95;ト゛ク&#95;,&#95;ヒ゛テ゛オ&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14500</b> GOSUB 100:ON L GOTO  14550,14600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14550</b> MS$="&#95;ト゛ク&#95;ハ &#95;ヒ゛テ゛オ&#95;ヲ ミテ、「ケイタイ&#95;テレヒ゛&#95;キョクトハ オト゛ロイタ! タ゛イトウリョウカ゛ ハイユウナワケタ゛。」ナト゛ト カンシン シテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14600</b> MS$="&#95;テレヒ゛&#95;ノ ナカノ &#95;ト゛ク&#95;カ゛ セツメイシテイル。":GOSUB 2000:GOSUB 4000:MS$="「・・・コノクルマハ、&#95;フ゜ルトニウム&#95;テ゛ カクハンノウヲオコシ 1.21&#95;キ゛カ゛ワット&#95;ノ テ゛ンリョクヲ ハツテ゛ンシ・・・」ソノトタン、&#95;ト゛ク&#95;ハ アタマヲカカエテ ワメキタ゛シタ。":RETURN 15210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14700</b> MS$="&#95;ト゛ク&#95;ニ、ホ゛クノ モチモノヲ ミセルタヒ゛、&#95;ト゛ク&#95;ハ ムチュウニナッテ ナカ゛メマワシタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14800</b> MS$="「ミテミロ! &#95;マーティ&#95;。エライ シ゛イサンニ ナッテルナァ。 ヨカッタ マタ゛ カミノケカ゛ アルソ゛!」&#95;ト゛ク&#95;ノ カケイハ ハケ゛ニ ナルラシイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>14950</b> MS$="「ミライニ カエレソウテ゛スカ?」ホ゛クハ &#95;ヒ゛テ゛オ&#95;ヲミテイタ&#95;ト゛ク&#95;ニ タス゛ネタ。ソノトキ &#95;ト゛ク&#95;ハ トツセ゛ンワメキハシ゛メタ。":RETURN 15210</pre>

The fork of the whole game: with the leaflet in the luggage (MOT(1)), to 21, the lightning plan; without it, to 22, the converter

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15210</b> GOSUB 2000:GOSUB 4000:IF MOT(1) THEN 15250 ELSE 16800</pre>

SCENE 21, where to get 1.21 gigawatts. Look at the things, the video or the leaflet

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15250</b> 'シーン21</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15300</b> SC=21:MS$="「1.21&#95;キ゛カ゛ワット&#95;! ソンナ オオキナテ゛ンリョクヲ ツクリタ゛スコトナンテ トテモ ムリタ゛・・・」&#95;ト゛ク&#95;ハ アタマヲ カカエテ ワメイテイル。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15350</b> RESTORE  60:GOSUB 100:ON L GOSUB 15500,15800,16010,6000,6000,16250,16500,6000,6000,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15400</b> GOTO  15350</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15500</b> RESTORE  15500:DATA 2,モチモノ,&#95;ヒ゛テ゛オ&#95;,&#95;ハ゜ンフレット&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15550</b> GOSUB 100:ON L GOTO  15600,15650,15700</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15600</b> MS$="ホ゛クハ、ナニカ テカ゛カリカ゛ナイカ シ゛フ゛ンノ モッテイルモノヲ タ゛シテミタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15650</b> MS$="ナニカ テカ゛カリニナルコトヲ ミオトシテナイカ、 モウ1ト゛ ミナオシタカ゛、アタラシイ ハッケンハ ナニモ ナカッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15700</b> MS$="`1985め トケイトウ ホソ゛ン &#95;キャンヘ゜ーン&#95;`1955め11も13やツ゛ケノ シンフ゛ンカ゛ ノッテイテ、`トケイトウ、カミナリノタメ トマル。ハリハ10ゆ4よヲ サシタママ。`トアル":GOTO 2000</pre>

Show the leaflet: the lightning plan. If he saved his father (TT) the parents must be brought together, to 23; if not, straight to the night of the lightning (SC = 39, in NO3)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15800</b> RESTORE  15800:DATA 1,&#95;ハ゜ンフレット&#95;,ソノタノモノ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15850</b> GOSUB 100:ON L GOTO  15900,15950</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15900</b> MS$="&#95;ト゛ク&#95;ニ &#95;ハ゜ンフレット&#95;ヲ ミセタ。「コレタ゛!」&#95;ト゛ク&#95;ハ サケンタ゛":GOSUB 2000:GOSUB 4000:MS$="「キミヲミライニ カエセルソ゛!!ト゛ヨウノヨルニ カミナリカ゛ オチルトテ゛テイル、コレヲ リヨウスルンタ゛。」コレテ゛ ノソ゛ミカ゛ テ゛テキタソ゛! &#95;ハ゛ンサ゛イ&#95;":GOSUB 2000:GOSUB 4000:IF TT THEN RETURN 16950 ELSE SC=39:RETURN 65</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15950</b> MS$="&#95;ト゛ク&#95;ニ ミセタカ゛ ヤクニ タチソウモ ナカッタ。":GOTO 2000</pre>

Talk, ask about plutonium or other power, and search

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16010</b> MS$="&#95;ト゛ク&#95;ハ、コノシ゛タ゛イモ ワルクハナイ、ナト゛ト ムセキニンナ コトヲ イウ。ホ゛クハ、「1985めニハ、ホ゛クノ セイカツカ゛ アルンタ゛! コイヒ゛ト タ゛ッテイルシ、ホ゛クヲ カエシテクタ゛サイ。」ト オモワス゛ ト゛ナッテシマッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16250</b> RESTORE  16250:DATA 1,&#95;フ゜ルトニウム&#95;,タノテ゛ンリョク</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16300</b> GOSUB 100:ON L GOTO  16350,16400</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16350</b> MS$="ホ゛クハ &#95;フ゜ルトニウム&#95;カ゛ テニハイラナイカ タス゛ネタ。":GOSUB 2000:MS$="「ナァ &#95;マーティ&#95;1985めテ゛ハ ミセテ゛&#95;フ゜ルトニウム&#95;カ゛ カエルカモ シレンカ゛1955めテ゛ハ、 テニハイルモンシ゛ャ ナインタ゛ヨ。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16400</b> MS$="「1.21&#95;キ゛カ゛ワット&#95;ホト゛ノ テ゛ンリョクトモナルト カミナリノ&#95;エネルキ゛ー&#95;テ゛テ゛モナイトタ゛メタ゛・・・」&#95;ト゛ク&#95;ハ タメイキヲ ツイタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16450</b> 'サカ゛ス</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16500</b> MS$="1.21&#95;キ゛カ゛ワット&#95;ノ テ゛ンリョクヲ タ゛ス ホウホウヲ イロイロサカ゛シタカ゛、&#95;ト゛ク&#95;ハ カミナリノ &#95;エネルキ゛ー&#95;テ゛テ゛モ ナイカキ゛リ ソンナモノハ ツクリタ゛セナイ トイッタ。":GOTO 2000</pre>

SCENE 22: Doc had already built a converter. HEC = 1: the good ending cannot be reached this way

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16750</b> 'シーン22</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16800</b> MS$="「1.21&#95;キ゛カ゛ワット&#95;!ナンテ ク゛ウセ゛ン ナンタ゛。 シ゛ツハ コンナコトモ アロウカト &#95;ハイハ゜ワー・エナシ゛ー・コンハ゛ータ&#95;ヲ ツクッテオイタンタ゛。":GOSUB 2000:GOSUB 4000:MS$="コレテ゛ 1.21&#95;キ゛カ゛ワット&#95;ノ テ゛ンリョクヲ ツクリタ゛セルソ゛!」&#95;ト゛ク&#95;ハ ニヤット ワラッタ。":GOSUB 2000:GOSUB 4000:HEC=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16850</b> IF TT THEN SC=23 ELSE SC=25</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16860</b> GOTO  70</pre>

SCENE 23: his brother's head is missing from the photo; the parents must be brought together before Saturday

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16900</b> 'シーン23</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>16950</b> SC=23:GOSUB 3000:GOSUB 300:MS$="ヤット ノソ゛ミカ゛ テ゛テキタ。シカシ、マタシテモ モンタ゛イカ゛ オコッタ。「ナント、リョウシンニ アッタッテ!」&#95;ト゛ク&#95;ハ ホ゛クカ゛ カコヘ キテカラノ タイケンタ゛ンノ ナカテ゛ チチトハハニ アッタコトニ キョウミヲ シメシタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17000</b> MS$="トクニ チチカ゛ クルマニハネラレルノヲ スクッタコトニキョウミヲ シメシタ。 「キミハ リョウシンノ サイショノテ゛アイヲ シ゛ャマシタンタ゛ヨ。 キミノ カソ゛クノ シャシンヲ ミセテクレ。」":GOSUB 2000:GOSUB 4000:MS$="シャシンヲ ミルナリ &#95;ト゛ク&#95;ハ オモイ ヒョウシ゛ョウニナッタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17050</b> MS$="シャシンノ ナカテ゛、アニノ アタマノフ゛フ゛ンカ゛ キエテイタ。":GOSUB 2000:GOSUB 4000:MS$="「キミノシタコトテ゛、リョウシンカ゛ ケッコン シナイカモ シレナイ。シタカ゛ッテ キミノ ニイサンモ ウマレナクナルワケタ゛。ツキ゛ハ ネエサンカ゛キエルタ゛ロウ。ソノツキ゛ハ キミタ゛。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17100</b> MS$="「スク゛ニ カ゛ッコウニ イキナサイ。キミハ リョウシンノナカヲ トリモタナクテハ イケナイ。 ソレモ ツキ゛ノ ト゛ヨウヒ゛マテ゛ニ。」":GOSUB 2000:GOSUB 4000:GOTO 20100</pre>

SCENE 24, without the camera: Doc studies the car and Marty remembers the 1.21 gigawatts. On to 22

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17150</b> 'シーン24</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17200</b> SC=24:GOSUB 3000:PN=28:GOSUB 1000:MS$="クルマヲ &#95;ト゛ク&#95;ノ イエニ ハコヒ゛コンタ゛。&#95;ト゛ク&#95;ハ クルマヲ シラヘ゛テイルウチニ、ヒョウシ゛ョウカ゛ カタクナッテイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17250</b> MS$="「&#95;マーティ&#95;、コノソウチニハ タイヘンナ&#95;エネルキ゛ー&#95;カ゛ヒツヨウナ ヨウタ゛ネ。」「ソウイッテミレハ゛、ホ゛クカ゛ シュッハ゜ツスルマエ、&#95;ト゛ク&#95;カ゛ 1.21&#95;キ゛カ゛ワット&#95;ノテ゛ンリョクヲ &#95;フ゜ルトニウム&#95;テ゛ツクリタ゛ストカ イッテタナァ。」":GOSUB 2000:GOSUB 4000:GOTO 16800</pre>

SCENE 25, with the converter and without having saved his father: he leaves at once, and ends up in the Village (ending 5)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17300</b> 'シーン25</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17350</b> SC=25:GOSUB 3000:PN=10:GOSUB 1000:MS$="&#95;ト゛ク&#95;ハ &#95;テ゛ロリアン&#95;ニ&#95;ハイハ゜ワー・エナシ゛ー・コンハ゛ータ&#95; ヲトリツケタ。":GOSUB 2000:MS$="「コレテ゛キミヲ ミライニ カエシテアケ゛ラレルソ゛。サアノッタノッタ!!」 ":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17400</b> MS$="クルマノ シ゛ョシュセキニハ オオキナハコカ゛ オカレテイル。ホ゛クハ クルマニノリコミ &#95;ト゛ク&#95;ニ サヨナラヲ イッタ。&#95;ト゛ク&#95;ハ ワライナカ゛ラ テヲ フッテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>17450</b> MS$="クルマヲ &#95;スタート&#95;サセ カソクシタ。 &#95;スヒ゜ート゛&#95;ハ ツイニ 140km/hヲ &#95;オーハ゛ー&#95;シ 150km/hニ チカイ。 ソノトキ シ゛ョシュセキノ キカイカ゛ウナリタ゛シ ツイニ クルマハ ヒカリニ ツツマレタ。":GOSUB 2000:GOSUB 4000:GOTO 36710</pre>

SCENE 26, the school in 1955 (PIC29)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20000</b> 'シーン26</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20100</b> SC=26:GOSUB 3000:PN=29:GOSUB 1000:MS$="カ゛ッコウテ゛ ツイニチチヲ ミツケタ。 チチハ ホ゛クヲミテ &#95;ホ゜カン&#95;トシテイタカ゛、コ゛ウインニ ウテ゛ヲツカミ ハハノマエヘ ツレテイッタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20200</b> RESTORE  60:GOSUB 100:ON L GOSUB  20310,6000,20510,6000,20710,6000,6000,6000,21210,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20300</b> GOTO  20200</pre>

Look (the dance poster sets PM = 1), talk, listen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20310</b> RESTORE  20310:DATA 4,&#95;ト゛ク&#95;,チチ,&#95;ストリクラント゛&#95;,&#95;ホ゜スター&#95;,ハハ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20320</b> GOSUB 100:ON L GOTO 20330,20340,20350,20360,20370</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20330</b> MS$="ロウカノ スミテ゛&#95;ホ゜スター&#95;ヲ ミテイル":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20340</b> MS$="チチハ イキカ゛ッテ &#95;ホ゜ース゛&#95;ヲ ツケテイル":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20350</b> MS$="&#95;ストリクラント゛&#95;センセイカ゛イル! ホ゛クノ シッテイル センセイト チットモカワッテイナイ。 センセイハ ムカシカラ ハケ゛テイタンタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20360</b> PM=1:MS$="`シンカイノ &#95;タ゛ンスハ゜ーティー&#95;・11も12やト゛ヨウヒ゛カイサイ`":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20370</b> MS$="ハハハ、ナントナク ウットリシタメツキテ゛ ホ゛クヲ ミテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20510</b> RESTORE  20510:DATA 1,ハハ,&#95;ト゛ク&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20520</b> GOSUB 100:ON L GOTO  20530,20540</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20530</b> MS$="「&#95;ロレイン&#95; ショウカイスルヨ、コチラハ &#95;シ゛ョーシ゛・マクフライ&#95;」 シカシ ハハハ、ホ゛クノホウ ハ゛カリミテイル。 「アタマノケカ゛ハ タ゛イシ゛ョウフ゛?」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20540</b> MS$="「&#95;マーティ、シ゛ョーシ゛&#95;ヲ インショウ ツ゛ケルンタ゛。」ソンナニ カンタンニイケハ゛ クロウシナイヨ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20710</b> MS$="&#95;チャイム&#95;カ゛ナッテ、ミンナキョウシツヘ イコウトシテイル。":GOTO 2000</pre>

Go: if he has not looked at the poster, nothing happens and nothing explains why

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21210</b> IF PM THEN MS$="ミンナ キョウシツニ ムカッタノテ゛、 ホ゛クハ &#95;ト゛ク&#95;ノトコロヘ イッタ。":GOSUB 2000:MS$="「サクセンヲ ネリナオソウ。キミノ オトウサンニ オカアサンヲ &#95;タ゛ンス・ハ゜ーティー&#95;ニ サソワセルンタ゛。」":GOSUB 2000:GOSUB 4000:RETURN  21510 ELSE RETURN</pre>

SCENE 27, the cafeteria (PIC30). George must be told that Lorraine wants to go with him

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21500</b> 'シーン27</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21510</b> SC=27:GOSUB 3000:PN=30:GOSUB 1000:MS$="チチハ ショクト゛ウテ゛ ナニカカキモノヲ シテイル。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21520</b> RESTORE  60:GOSUB 100:ON L GOSUB  21610,6000,21810,21910,6000,6000,22210,6000,6000,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21530</b> GOTO  21520</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21610</b> MS$="チチヲ ミルト、イッショウケンメイ ナニカカキモノヲ シテイル。 ホ゛クノ コトナト゛ カ゛ンチュウニ ナイミタイタ゛。":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21810</b> MS$="「&#95;ハイ、シ゛ョーシ゛&#95;、ナニヲ カイテイルノ。」「ショウセツサ、SFショウセツヲ カイテイルンタ゛」「キミニ ソンナサイノウカ゛ アルトハ シラナカッタヨ。ネェ ヨマセテ?」「タ゛メタ゛ヨ。ハス゛カシイシ、サイノウカ゛ナイッテ イワレルノハ イヤタ゛シ ・・・。」":GOTO  2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>21910</b> MS$="「&#95;シ゛ョ-シ゛&#95;、シ゛ツハ &#95;ロレイン&#95;ニ キミヲ &#95;タ゛ンス&#95;ニ サソウヨウ、タノマレタンタ゛。カノシ゛ョ、キミヲ キニイッタヨウタ゛セ゛。」":GOSUB 2000:GOSUB 4000:MS$="「ホントウカイ? テ゛モサソッテ コトワラレタライヤタ゛シ ・・・ ソレニ、カノシ゛ョノアイテハ キマッテイルミタイタ゛ヨ。」チチハ マエノ&#95;テーフ゛ル&#95;ヲ ユヒ゛サシタ。":GOSUB 2000:GOSUB 4000:RETURN 23010</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>22210</b> MS$="ハハモ ショクト゛ウニ キテウルカトオモイ サカ゛スト、チチト サホト゛トオクナイ &#95;テーフ゛ル&#95;ニ スワッテイタ。":GOTO 2000</pre>

SCENE 28, Biff is bothering Lorraine (PIC31): help her or not

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23000</b> 'シーン28</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23010</b> SC=28:GOSUB 3000:PN=31:GOSUB 1000:MS$="ウシロノ&#95;テーフ゛ル&#95;テ゛ハ、&#95;ヒ゛フ&#95;カ゛ ハハノカタニテヲオキ、&#95;ニヤニヤ&#95;シナカ゛ラ クト゛イテイル。 ハハ ハ、イヤカ゛ッテ ニケ゛ヨウトシテイル。":GOSUB 2000:MS$="タスケル?":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23020</b> GOSUB 500:GOSUB 300:IF S1 THEN 23500 ELSE 23100</pre>

SCENE 29, helping her: Strickland comes

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23090</b> 'シーン29</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23100</b> SC=29:MS$="「&#95;ヒ゛フ、ロレイン&#95;カラ テヲト゛ケロ!」ホ゛クカ゛ イウト &#95;ヒ゛フ&#95;ハタチアカ゛ッタ。メカ゛ オコッテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23110</b> MS$="「ナンタ゛、キサマ。」 &#95;ヒ゛フ&#95;ハ ホ゛クノ ムナク゛ラヲ ツカンタ゛モノノスク゛テヲ ハナシタ。「オマエハ シンカ゛オタ゛カラナ。カンヘ゛ンシテヤル。」トイイノコシテ、テ゛テイッテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23120</b> MS$="イヤニ ヒキキ゛ワカ゛イイノテ゛、ウシロヲ フリカエッテミルト、&#95;ストリクラント゛&#95;センセイカ゛タッテイタ。「キミ、ミカケナイカオタ゛ナ。カ゛ッコウテ゛ハ &#95;ハ゛カ&#95;ナマネハ ヤメタホウカ゛イイソ゛。」":GOSUB 2000:GOSUB 4000:GOTO 24010</pre>

SCENE 30, not helping her: Strickland comes too. Both are the same

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23500</b> 'シーン30</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23510</b> SC=30:MS$="ホ゛クハ ハハヲタスケヨウト オモッタカ゛、ホ゛クシ゛シンカ゛ テ゛テイッテハ ナニモカイケツテ゛キナイコトニ キカ゛ツイタ。シカシ、チチカ゛ ハハヲ タスケルトモ オモエナイシ、ト゛ウシタライイカ コマッテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>23520</b> MS$="ソノトキ、&#95;ストリクラント゛&#95;センセイカ゛ ヤッテキタ。ソレヲ ミタ&#95;ヒ゛フ&#95;ハ コソコソト ショクト゛ウヲ テ゛テイッタ。アノ &#95;ヒ゛フ&#95;モ、&#95;ストリクラント゛&#95;センセイニハアタマカ゛ アカ゛ラナイラシイ。 シカシ、タスカッタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 31, George refuses to ask her (PIC41), and on to NO3

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24000</b> 'シーン31</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24010</b> SC=31:PN=41:GOSUB 1000:MS$="ホウカコ゛、イエニカエロウトスル チチヲ ミツケタ。「&#95;シ゛ョーシ゛、ロレイン&#95;ハ ホントウニ キミニサソッテ ホシインタ゛ヨ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24020</b> MS$="「イヤ、モウコ゛メンタ゛ネ。ホ゛クハ &#95;タ゛ンスハ゜ーティ&#95;ナンカヨリ、&#95;テレヒ゛&#95;ノ `&#95;サイエンス フィクション シアター&#95;`ヲ ミルホウカ゛ イイヨ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24030</b> MS$="「チキュウシ゛ョウノ タ゛レニイワレテモ、カノシ゛ョヲ サソウノハ コ゛メンタ゛!」 ソウイウト チチハ イッテシマッタ。":GOSUB 2000:GOSUB 4000:SC=32</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24050</b> GOSUB 3000:MS$="シハ゛ラク オマチクタ゛サイ。":GOSUB 2000:GOSUB 7200:RUN "no3"</pre>

ENDING 3: he wakes in his bed, it was a dream (PIC8)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36200</b> 'END3</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36210</b> PN=8:GOSUB 1000:MS$="メヲ サマスト シ゛フ゛ンノヘヤタ゛ッタ。&#95;カレンタ゛ー&#95;ハ10も26やタ゛。アレハ ワルイユメタ゛ッタニチカ゛イナイ。":GOSUB 2000:GOSUB 4000:GOTO 47000</pre>

ENDING 4: he turns transparent and dies

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36600</b> 'END4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36610</b> LINE(8,36)-(386,150),0,BF:GOSUB 300:MS$="ホ゛クノカラタ゛ハ トウメイニナリ イシキカ゛トオノイテイク・・・。ソウ ホ゛クハシンタ゛。シ゛ンルイサイショノ &#95;タイムトラヘ゛ラー&#95;ノ ヒサンナ マツロテ゛アッタ。":GOSUB 2000:GOSUB 4000:GOTO 47000</pre>

ENDING 5: the screen in negative; he wakes in a strange place, before Number 2: he is Number 6

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36700</b> 'END5</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36710</b> LINE(0,0)-(384,150),7,BF,XOR:GOSUB 300:MS$="ココハ ト゛コタ゛ロウ? ホ゛クハ シラナイヘヤノ &#95;ヘ゛ット゛&#95;テ゛ ネテイルヨウタ゛。マト゛カラ ミエルソトノケシキハ アキラカニ 1985め テ゛モ マシテ1955め テ゛モナイ フシキ゛ナフウケイタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36720</b> MS$="「オメサ゛メカナ?」 ト゛コニイタノタ゛ロウ? トツセ゛ン ヒトリノ クロフクノオトコカ゛ コエヲ カケテキタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36730</b> MS$="ホ゛クハ シツモンシタ。「ココハト゛コテ゛スカ?」オトコハコタエタ「ムラタ゛。」サイト゛シツモンシタ。「アナタハ タ゛レテ゛スカ?」 オトコハ ホ゛クノメヲミテコウイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36740</b> MS$="「&#95;ナンハ゛ー&#95;2タ゛。ソシテキミハ キョウカラ &#95;ナンハ゛ー&#95;6タ゛。」":GOSUB 2000:GOSUB 4000:GOTO 47000</pre>

Errors: 53 (missing file), 69 (read error) and 68 (write-protected), warns and tries again; 54 (already open), only asks for the space bar; any other, a beep and the same again. With no disk the error is 70, so it beeps and does not say what is wrong

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45000</b> 'ERROR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45005</b> GOSUB 300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45010</b> IF ERR=54 THEN CLOSE:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45020</b> IF ERR=53 THEN MS$="&#95;テ゛ィスケット&#95;カ゛ チカ゛イマス &#95;テ゛ィスク&#95;ヲ カクニン シテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45030</b> IF ERR=69 THEN MS$="&#95;テ゛ィクスケット&#95;カ゛ ハイッテイマセン &#95;テ゛ィスク&#95;ヲ イレテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45040</b> IF ERR=68 THEN MS$="&#95;テ゛ィスク&#95;ニ &#95;ライトフ゜ロテクト&#95;カ゛ カカッテイマス ハス゛シテクタ゛サイ。":GOSUB 2000:GOSUB 4000:CLOSE:RESUME 6000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45050</b> BEEP:RESUME</pre>

From scene 20 on disk 2 is needed: it asks for it once (SS)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>46000</b> IF SC&gt;19 AND SS=0 THEN GOSUB 300:MS$="&#95;テ゛ィスケット&#95;ヲ No2ニ イレカエテクタ゛サイ。":GOSUB 2000:GOSUB 4000:SS=1:RETURN  ELSE RETURN</pre>

Start again: asks for disk 1 if needed

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>47000</b> MS$="アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス。 モウイチト゛ チョウセン シマスカ?":GOSUB 2000:GOSUB 500:IF S1 THEN NEW</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>47010</b> IF SC&gt;19 THEN MS$="&#95;テ゛ィスケット&#95;ヲ No1ニ カエテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RUN "autoexec.bas" ELSE RUN "autoexec.bas"</pre>

## NO3


The command to save the program again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1</b> 'SAVE"No3"</pre>

Set-up, as in NO1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>10</b> CLEAR 200,&amp;HD8FF:MAXFILES=2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>15</b> ON STOP GOSUB 6000:STOP ON</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>20</b> DEFINT A-Z:DEFUSR0=&amp;HDB00:ON ERROR GOTO  45000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25</b> DIM A$(11),MOT(11),VR(14):GOSUB 7000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30</b> OPEN "GRP:" FOR OUTPUT AS #1:COLOR 15,0,0</pre>

The palette, again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40</b> COLOR=(0,0,0,0):COLOR=(1,0,0,7):COLOR=(2,7,0,0)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>43</b> COLOR=(3,7,0,7):COLOR=(4,0,7,0):COLOR=(5,0,7,7)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>47</b> COLOR=(6,7,7,0):COLOR=(7,7,7,7)</pre>

The twelve orders of the menu: look, show, talk, say, listen, ask, search, take, go, use, do nothing and SAVE

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>60</b> DATA 11,ミル,ミセル,ハナス,イウ,キク,タス゛ネル,サカ゛ス,トル,イク,ツカウ,ナニモシナイ,SAVE</pre>

To scene SC, 32 to 56

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>70</b> ON SC-31 GOTO  24500,26000,27500,28000,28100,28300,28500,28700,29000,29100,29200,29300,29500,31000,31100,31200,32500,34000,34100,34200,35500,35600,36000,36100,36200</pre>

A menu: reads how many options there are and writes them on the right

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>90</b> 'COMMAND</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>100</b> GOSUB 3000:READ M</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>105</b> C=1:FOR I=0 TO M:READ A$(I):PRESET(400,(2+I)&#42;8):MS$=A$(I):GOSUB 2000:NEXT</pre>

Choosing, as in NO1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>110</b> YOM$="":L=0:L1=0:C=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>120</b> IF YOM$=CHR$(13) GOTO 210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>125</b> LINE(393,15+L&#42;8)-(511,22+L&#42;8),1,BF,XOR:L=L1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>130</b> YOM$=INPUT$(1):YO=ASC(YOM$):L1=L+(YO=30)-(YO=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>135</b> IF L1=&gt;M+1 THEN L1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>136</b> IF L1&lt;0 THEN L1=M</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>140</b> LINE(393,15+L1&#42;8)-(511,22+L1&#42;8),1,BF,XOR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>200</b> GOTO 120</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>210</b> L=L+1:GOSUB 3000</pre>

Wipes the text area, from row 160 down

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>300</b> LINE (0,160)-(511,211),0,BF:PRESET(0,160):RETURN</pre>

The Yes / No question. S1 = 0 means yes. The bar starts where the previous question left it

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>500</b> 'YES NO</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>510</b> GOSUB 3000:YN$=""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>520</b> PRESET(400,16):PRINT #1,"Yes or No?"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>530</b> PRESET(422,32):PRINT #1,"Yes":PRESET(422,48):PRINT #1,"No"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>550</b> IF YN$=CHR$(13) GOTO 620</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>560</b> LINE(421,32+S&#42;16)-(464,38+S&#42;16),1,BF,XOR:S=S1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>570</b> YN$=INPUT$(1):YN=ASC(YN$):S1=S1+(YN=30)-(YN=31)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>580</b> IF S1&lt;0 THEN S1=0</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>590</b> IF S1&gt;1 THEN S1=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>600</b> LINE(421,32+S1&#42;16)-(464,38+S1&#42;16),1,BF,XOR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>610</b> GOTO 550</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>620</b> GOSUB 3000:GOTO 300</pre>

Draw picture PN: wipes the space, opens the file only to learn its first cluster (bytes 26 and 27 of its record), turns it into a sector and calls 0xDB00

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1000</b> '</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1010</b> LINE(7,36)-(386,146),0,BF:FI$="PIC"+MID$(STR$(PN),2)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1040</b> OPEN FI$ FOR INPUT AS #2:A=VARPTR(#2):B=PEEK(A+1)+PEEK(A+2)&#42;256-65536:A=PEEK(B+26)+PEEK(B+27)&#42;256:CLOSE #2:A=A&#42;2+8</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1045</b> POKE &amp;HDC00,A MOD 256:POKE &amp;HDC01,INT(A/256)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>1060</b> A%=USR0(A%):GOTO 300</pre>

Write MS$: starts in hiragana; with C = 1 (menu options) it leaves no margin

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2000</b> KN=1:B=1:IF C=0 THEN PRINT #1,"    ";</pre>

Letter by letter: an underscore switches between hiragana and katakana; in hiragana, 32 is taken from or added to each letter

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2010</b> FOR KK=1 TO LEN(MS$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2020</b> A$=MID$(MS$,KK,1)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2030</b> IF A$="&#95;" THEN KN=1-KN:A$="":GOTO 2110</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2040</b> IF (A$&gt;="ヲ" AND A$&lt;="ソ") AND KN THEN A$=CHR$(ASC(A$)-&amp;H20)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2050</b> IF (A$&gt;="タ" AND A$&lt;="ン") AND KN THEN A$=CHR$(ASC(A$)+&amp;H20):GOTO 2100</pre>

Six abbreviations: め year, も month, や day, ゆ hour, よ minute, ら second

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2060</b> IF A$="め" THEN A$="ねん"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2070</b> IF A$="も" THEN A$="か゛つ"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2075</b> IF A$="や" THEN A$="にち"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2080</b> IF A$="ゆ" THEN A$="し゛"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2085</b> IF A$="よ" THEN A$="ふ゜ん"</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2090</b> IF A$="ら" THEN A$="ひ゛ょう"</pre>

Writes it; after 40 letters it starts a new line, even in the middle of a word

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2100</b> FOR KJ=1 TO LEN(A$)</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2103</b> IF B=41 THEN PRINT #1," ":PRINT #1,"    ";:B=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2105</b> PRINT #1,MID$(A$,KJ,1);:B=B+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2107</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2110</b> NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2130</b> PRINT #1,""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>2140</b> RETURN</pre>

Wipes the menu

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>3000</b> LINE(386,15)-(511,118),0,BF:PRESET(0,160):RETURN</pre>

Asks for the space bar, waits for it and wipes the texts

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4000</b> PRINT #1,SPC(20);:MS$="&#95;スヘ゜ース・キー&#95;ヲ オシテクタ゛サイ":GOSUB 2000:W$=""</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4010</b> IF W$=CHR$(32) THEN LINE (0,160)-(511,211),0,BF:PRESET(0,160):RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>4020</b> W$=INPUT$(1):GOTO 4010</pre>

SAVE, the same; asks for disk 1 first and disk 2 afterwards

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5000</b> 'SAVE</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5005</b> MS$="&#95;テ゛ィスク&#95;No1ニ イレカエテ クタ゛サイ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5010</b> OPEN "save" FOR INPUT AS #2:I$=INPUT$(5,2):IF I$="BTTFb" THEN CLOSE #2:KILL"SAVE":OPEN "save" FOR OUTPUT AS #2 ELSE CLOSE:ERROR 63</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5020</b> GOSUB 7500:PRINT #2,"BTTFb":FOR I=1 TO 14:PRINT #2,VR(I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5030</b> FOR I=0 TO 11:PRINT #2,MOT(I):NEXT:CLOSE #2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>5040</b> MS$="&#95;テ゛ィスク&#95;No2ニ イレカエテ クタ゛サイ。":GOSUB 2000:GOSUB 4000</pre>

Return doing nothing: this is what the orders that are of no use in a scene do

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>6000</b> RETURN</pre>

The fourteen variables and the luggage, from memory to the program (7000) and back (7200)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7000</b> D=&amp;HDC10</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7010</b> FOR I=1 TO 14:VR(I)=PEEK(D+I):NEXT:FOR I=0 TO 11:MOT(I)=PEEK(D+15+I):NEXT</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7100</b> AD=VR(1):DE=VR(2):BF=VR(3):DA=VR(4):EI=VR(5):PA=VR(6):SC=VR(7):SS=0:TU=VR(9):VD=VR(10):PM=VR(11):TT=VR(12):HEC=VR(13):TE=VR(14):RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7200</b> GOSUB 7500:D=&amp;HDC10:FOR I=1 TO 14:POKE D+I,ABS(VR(I)):NEXT:FOR I=0 TO 11:POKE D+I+15,ABS(MOT(I)):NEXT:RETURN</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>7500</b> VR(1)=AD:VR(2)=DE:VR(3)=BF:VR(4)=DA:VR(5)=EI:VR(6)=PA:VR(7)=SC:VR(8)=SS:VR(9)=TU:VR(10)=VD:VR(11)=PM:VR(12)=TT:VR(13)=HEC:VR(14)=TE:RETURN</pre>

SCENE 32, at night in George's room (PIC33). Without the cassette player in the luggage it skips to 36 or 37

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24500</b> 'シーン32</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24505</b> IF MOT(0)=0 THEN 28040</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24510</b> SC=32:GOSUB 3000:PN=33:GOSUB 1000:MS$="ホ゛クハ、 アル キハ゛ツナ サクセンヲ シ゛ッコウニ ウツシタ。 ソノタメ シンヤ チチノヘヤニ シノヒ゛コンタ゛。 ホ゛クハ ネムッテイル チチノアタマニ &#95;ヘット゛ホーン&#95;ヲ トリツケタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24515</b> MS$="アイヨウノ &#95;カセットフ゜レーヤー&#95;ヲトリタ゛シ &#95;テーフ゜&#95;ヲ&#95;セット。ホ゛リューム&#95;ハ サイタ゛イタ゛。":GOSUB 2000:GOSUB 4000</pre>

Look; talk as Darth Vader; give the order (IU = 1)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24520</b> RESTORE  60:GOSUB 100:ON L GOSUB  24610,6000,24810,24910,6000,6000,6000,6000,6000,25510,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24530</b> GOTO  24520</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24610</b> RESTORE  24610:DATA 1,チチ,&#95;カセット&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24620</b> GOSUB 100:ON L GOTO  24630,24640</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24630</b> MS$="チチハ オト゛ロクトトモニ オヒ゛エテイルヨウタ゛。ト゛ウヤラ サクセンハ ウマクイキソウタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24640</b> MS$="キニイッテイル&#95;テーフ゜ ラヘ゛ル&#95;ニハ `&#95;ウ゛ァン・ヘイレン&#95;`ト カカレテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24810</b> MS$="「チキュウシ゛ンヨ、ヨクキケ、ワタシノナハ ・・・ &#95;タ゛ースヘ゛イタ゛ー&#95;、トオク &#95;ハ゛ルカン&#95;セイヨリ ヤッテキタ。」カレハ アマリノコトニクチカ゛ キケナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>24910</b> MS$="「シレイヲアタエル。 オマエハ シ゛クウレンソ゛クタイニ サケメヲ ツクッテシマッタ。ソコテ゛ &#95;ロレイン・ヘ゛インス゛&#95;ナルオンナヲ ト゛ヨウヒ゛ &#95;ヒルハ゛レーハイスクール&#95;テ゛ オコナワレル &#95;タ゛ンスハ゜ーティ&#95;ニ ツレテイカナケレハ゛ ナラナイ。」":IU=1:GOTO 2000</pre>

Use the cassette player, the hair dryer (if he has it) or the anaesthetic, which is only listed after giving the order and is the way out

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25510</b> RESTORE 25510:DATA &#95;カセット&#95;,&#95;ト゛ライヤー&#95;,マスイ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25515</b> IF IU THEN M=2 ELSE M=1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25520</b> GOSUB 3000:GOSUB 105:ON L GOTO  25530,25540,25560</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25530</b> MS$="チチハ トヒ゛オキタ。ホ゛クノスカ゛タニ ヒ゛ックリシテイル。ホ゛クハ &#95;テーフ゜&#95;ヲトメタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25540</b> IF MOT(11) THEN MS$="「ワタシノ メイレイヲキケ! サカラエハ゛ オマエノノウハ ネツテ゛ &#95;ト゛ロト゛ロ&#95;ニ トケルソ゛。」":GOTO 2000 ELSE MS$="ホ゛クハ &#95;ト゛ライヤー&#95;ヲ モッテクルノヲ ワスレタンタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>25560</b> IF IU THEN MS$="「コノコトハ タコ゛ンシテハ ナラヌ。」 トイイノコシ チチノハナニ マスイヲカカ゛セテ ネムラセタ。":GOSUB 2000:GOSUB 4000:RETURN 26010 ELSE RETURN</pre>

SCENE 33, George outside the soda shop (PIC34): teach him what to say, and go in

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26000</b> 'シーン33</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26010</b> SC=33:GOSUB 3000:PN=34:GOSUB 1000:MS$="ツキ゛ノヒ ホ゛クハ、&#95;ソータ゛ショッフ゜&#95;マエノ &#95;コーラ&#95;シ゛ト゛ウハンハ゛イキノマエテ゛ &#95;コーラ&#95;ヲ アケヨウトシテタトキ、チチカ゛ヤッテキタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26020</b> RESTORE 60:GOSUB 100:ON L GOSUB 26110,6000,26310,6000,6000,26410,6000,6000,26910,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26030</b> GOTO 26020</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26110</b> MS$="チチハ サクヤノコトテ゛ タ゛イフ゛ト゛ウヨウシテイル、サクセンハ ウマクイッタミタイタ゛。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26310</b> MS$="チチハ ハハヲ サソウホウホウヲ オシエテホシイトイウ。":GOSUB 2000:MS$="「OK &#95;シ゛ョーシ゛&#95;、コウイウンタ゛。`ホ゛クカ゛ アナタニアッタノハ、ウンメイタ゛。`ッテネ。」カレハ &#95;メモ&#95;シテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26410</b> MS$="「&#95;シ゛ョーシ゛&#95;ト゛ウシタンタ゛イ。」トホ゛クカ゛ キクト「シ゛ツハ キノウ ホ゛クノイエニ ウチュウシ゛ンカ゛キテネ。」「ソノハナシハ ココタ゛ケニシヨウ。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>26910</b> MS$="「&#95;ロレイン&#95;ナラ &#95;ソータ゛ショッフ゜&#95;ニイルヨ。」ホ゛クハ、チチトイッショニ&#95;ソータ゛ショッフ゜&#95;ニハイッタ。":GOSUB 2000:GOSUB 4000:RETURN 27510</pre>

SCENE 34, George talks to Lorraine and Biff arrives (PIC35)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27500</b> 'シーン34</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27510</b> SC=34:GOSUB 3000:PN=35:GOSUB 1000:MS$="チチハ ミセノ&#95;カウンター&#95;テ゛ &#95;チョコレートミルク&#95;ヲ イッキノミシテ、ハハノイル &#95;テーフ゛ル&#95;ヘ チカツ゛イテイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27520</b> MS$="チチハ オト゛オト゛ト ハハニ ハナシカケタ 「アノ ・・&#95;ロレイン&#95;、ホ゛クハ、アナタノ ウンテンテ゛ス ・・・」チチハ アカ゛ッテシマッテイル。「ト゛コカテ゛ オアイシマシタ?」ハハハ、ワラウノヲコラエテ タス゛ネタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27530</b> MS$="「エエ &#95;シ゛ョーシ゛&#95;テ゛ス、&#95;シ゛ョーシ゛・マクフライ&#95;、ホ゛クカ゛アナタニアッタノハ ウンメイテ゛ス。」ナカナカ、ウマクイキソウタ゛ト オモッタトタン &#95;ヒ゛フ&#95;カ゛ミセニ ハイッテキタ。 コレテ゛マタ ケイカクカ゛ &#95;ハ゜ー&#95;タ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27540</b> MS$="「&#95;マクフライ&#95;! ナニシニキテルンタ゛。」&#95;ヒ゛フ&#95;ハ、マタ チチヲ イシ゛メヨウト チチニ チカツ゛イテイク。":GOSUB 2000</pre>

Four answers: talking or running away add a bad point (BF); the punch adds none; tripping him up brings on the chase

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27550</b> RESTORE  27550:DATA 3,ハナシアウ,ニケ゛ル,ナク゛リカカル,アシヲヒッカケル</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27560</b> GOSUB 100:ON L GOTO  27570,27580,27590,27600</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27570</b> MS$="ホ゛クハ &#95;ヒ゛フ&#95;ノマエニ タチフサカ゛リ イッタ 「&#95;ヒ゛フ&#95; マアオチツケヨ。」 シカシ &#95;ヒ゛フ&#95;ハ ナカマヲヨヒ゛ 4んカ゛カリテ゛ ナク゛リカカッテ キタ。  ホ゛クハ メチャクチャニナク゛ラレ ソノハ゛ニ タオレタ。":GOTO 27610</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27580</b> MS$="ホ゛クハ コワサノアマリ ミセノソトヘ ニケ゛タ゛シテシマッタ":GOTO 27610</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27590</b> MS$="ホ゛クハ、イキナリ &#95;ヒ゛フ&#95;ニナク゛リカカッタ。 スルト ウマイク゛アイニ カ゛ンメンニ &#95;ハ゜ンチ&#95;カ゛ キマッテ &#95;ヒ゛フ&#95;ハノヒ゛テシマッタ。":GOSUB 2000:GOSUB 4000:GOTO 27620</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27600</b> MS$="ホ゛クハ、&#95;ヒ゛フ&#95;ノアシヲヒッカケテ ツマツ゛カセタ。 &#95;ヒ゛フ&#95;ハタチアカ゛リ イマニモナク゛リカカロウトシテイル。ホ゛クハ カレノキヲソラシ、ホオニ &#95;ハ゜ンチ&#95;ヲ オミマイシタ。":GOSUB 2000:GOSUB 4000:GOTO 28010</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27610</b> GOSUB 2000:BF=BF+1:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>27620</b> GOSUB 3000:IF HEC THEN 28310ELSE 28110</pre>

SCENE 35, the skateboard chase (PIC36, 37 and 38)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28000</b> 'シーン35</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28010</b> SC=35:GOSUB 3000:PN=36:GOSUB 1000:MS$="ソトヘトヒ゛タ゛スト &#95;スクーター&#95;ニノッタ コト゛モカ゛イタ。 コト゛モカラ &#95;スクーター&#95;ヲ ウハ゛イトリ キハ゛コヲ ケリトハ゛スト、&#95;インスタント・スケートホ゛ート゛&#95;カ゛テ゛キタ。ホ゛クハ ソレヲ イッキニ ハシラセタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28020</b> PN=37:GOSUB 1000:MS$="ハシッテモ オイツケナイトミタ&#95;ヒ゛フ&#95;タチハ クルマテ゛ オイカケテキタ。 &#95;ヒ゛フ&#95;ノクルマトノサハ ト゛ント゛ンチチ゛マル。 ツイニ、クルマニオサレル カタチニ ナッテシマッタ。マエニハ &#95;トラック&#95;カ゛ トマッテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28030</b> PN=38:GOSUB 1000:MS$="キキイッハ゜ツ! ソノトキ ホ゛クハ クルマニトヒ゛ノリ、4ニンノ アタマノウエヲ &#95;シ゛ャンフ゜&#95;シテ、クルマノシタヲクク゛リヌケテキタ &#95;スケート・ホ゛ート゛&#95;ニ トヒ゛ノッタ。":GOSUB 2000:GOSUB 4000:MS$="&#95;ヒ゛フ&#95;タチハ、ヒリョウノ&#95;トラック&#95;ニツッコミ アタマカラ ヒリョウヲカフ゛ッテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28040</b> IF HEC THEN 28310</pre>

SCENE 36, the model of the tower (PIC39), only with the lightning plan

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28100</b> 'シーン36</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28110</b> SC=36:GOSUB 3000:PN=39:GOSUB 1000:MS$="&#95;ト゛ク&#95;ハ トケイトウシュウヘンノ モケイヲツクリ ト゛ヨウヒ゛ノ &#95;タイムトラヘ゛ル&#95;ノ セツメイヲ ハシ゛メタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28120</b> MS$="「キミハ クルマノナカテ゛ マッテイル、ソシテ アイス゛トトモニ ヒライシンカラノヒ゛テイル &#95;ケーフ゛ル&#95;ニ ムカッテハシリタ゛ス。ACテ゛ンケ゛ンハ カミナリニナル。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28140</b> MS$="&#95;ト゛ク&#95;ハ、コウフ゛ニ ハリカ゛ネノツイタオモチャノクルマヲ ホ゛クニワタシタ。 「ソノハリカ゛ネノ&#95;フック&#95;カ゛、 &#95;ケーフ゛ル&#95;ニフレルト、シ゛ケ゛ンカイロニ &#95;エネルキ゛ー&#95;カ゛ ナカ゛レコムトイウシカケサ。ヨウイハ イイカ &#95;マーティ&#95;?」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28160</b> MS$="ホ゛クハ クルマヲ&#95;テーフ゛ル&#95;ノウエニオイテ マッタ。「&#95;スタート&#95;!」クルマハ ハシリタ゛シ &#95;ケーフ゛ル&#95;ニ &#95;フック&#95;カ゛セッショクスルト、ヒハ゛ナトトモニ クルマハ モエアカ゛ッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28170</b> MS$="クルマハ ソノママ、ハシッテ &#95;テーフ゛ル&#95;カラオチ、マト゛ノソハ゛ノ&#95;カーテン&#95;ニ ヒカ゛ウツッタ。&#95;ト゛ク&#95;ハ アワテテ ショウカキヲ ツカンタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28180</b> MS$="ホ゛ヤハ スク゛ニオサマッタカ゛、ホントウニ ホンハ゛ンカ゛ タ゛イシ゛ョウフ゛カ シンハ゜イニナッテキタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 37, Lorraine asks him to take her to the dance (PIC40). Saying no adds a bad point and skips the whole dance (DA = 1)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28300</b> 'シーン37</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28310</b> IF TT=0 THEN 28710 ELSE SC=37:PN=40:GOSUB 1000:MS$="&#95;ト゛ア&#95;ヲ &#95;ノック&#95;スルオトカ゛スルノテ゛、&#95;ト゛ク&#95;カ゛ミニイッタ。":GOSUB 2000:MS$="「タイヘンタ゛ &#95;マーティ&#95;、オフクロサンタ゛ソ゛!」ホ゛クタチハ アワテテ、&#95;テ゛ロリアン&#95;ニ &#95;カハ゛ー&#95;ヲ カケタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28320</b> MS$="ハハカ゛ ハイッテキタ。「&#95;マーティ&#95;、シ゛ツハ ・・・、 ト゛ヨウヒ゛ノ &#95;タ゛ンスハ゜ーティ&#95;ニ、アナタニサソッテホシインタ゛ケレト゛ ・・・。」ハハハ、テレクサソウニ イッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28330</b> MS$="「テ゛モ &#95;シ゛ョーシ゛&#95;カ゛ サソッタンシ゛ャナイ?」「&#95;シ゛ョーシ゛&#95; ? カレハ カレナリニ&#95;キュート&#95;タ゛ケレト゛。・・・」オトコハ オンナヲ カラタ゛ヲハッテ マモッテクレナイト ナンテイウ":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28340</b> MS$="カノシ゛ョヲ &#95;タ゛ンス&#95;ニ サソウ?":GOSUB 2000:GOSUB 500:GOSUB 3000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28350</b> IF S1 THEN BF=BF+1:DA=1:GOTO 28710</pre>

SCENE 38, the rehearsal with George (PIC41, the same picture as 31)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28500</b> 'シーン38</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28510</b> SC=38:PN=41:GOSUB 1000:MS$="ト゛ヨウヒ゛ノ &#95;タ゛ンス&#95;ノヒ、チチト ハハヲ アワセルタメ 1ツシハ゛イヲ ウツコトニシタ。チチヲ セットクシテ、ケイカクヲ タテタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28520</b> MS$="「コンヤ 9ゆチョウト゛ カノシ゛ョハ ホ゛クニハラヲタテル。ソシテキミハ チュウシャシ゛ョウテ゛、ホ゛クト&#95;ロレイン&#95;カ゛ クルマノナカテ゛ アラソッテイルケ゛ンハ゛ニキテ イウンタ゛。`ソノ キタナイテヲト゛ケロ!`ッテネ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28530</b> MS$="「ソシテ、ホ゛クハ、キミニナク゛ラレテ &#95;タ゛ウン&#95;スルンタ゛。」 「ウマク イクカナ。」チチハ シンハ゜イソウタ゛。 サッソク レンシュウヲ ハシ゛メタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 39, Saturday: the letter to Doc (PIC42)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28700</b> 'シーン39</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28710</b> PN=42:GOSUB 1000:IF HEC=0 THEN MS$="ツイニ ト゛ヨウヒ゛ノヨルニナッタ。&#95;ト゛ク&#95;ハ トケイトウカラ &#95;ワイヤー&#95;ヲノハ゛シシ゛ュンヒ゛ヲ オエテイル。":GOSUB 2000:GOSUB 4000ELSE MS$="ツイニ ト゛ヨウヒ゛ニ ナッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28720</b> MS$="ホ゛クハ、アノシ゛ッケンノヒノコトヲ &#95;ト゛ク&#95;ニハナソウトシタカ゛、&#95;ト゛ク&#95;ハ キコウトシナイ。「ミライノコトヲシッテ キミノヨウナ キケンニオチルノハイヤタ゛。」ト イウノタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28730</b> MS$="ソコテ゛、ホ゛クハ 1ツウノテカ゛ミヲカイタ":GOSUB 2000:MS$="`シンアイナル &#95;ト゛ク・フ゛ラウン&#95;ヘ`":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28740</b> MS$="ホ゛クカ゛ モト゛ッタヒノヨル、 コ゛セ゛ン 1ゆ30よコ゛ロ アナタハ &#95;テロリスト&#95;ニ ウタレマス。キケンカラ ミヲ マモルタメ テキセツナソチヲ トッテクタ゛サイ。 アナタノ シンユウ &#95;マーティ&#95;`":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28750</b> MS$="テカ゛ミヲ ト゛コニ イレル?":GOSUB 2000</pre>

The letter: in the pocket (TE = 1) or in the postbox (TE = 2) saves Doc; handing it to him does not

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28760</b> RESTORE 28760:GOSUB 100:ON L GOTO 28770,28780,28790:DATA 2,&#95;ホ゜ケット&#95;,テワタス,&#95;ホ゜スト&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28770</b> MS$="ホ゛クハ &#95;ト゛ク&#95;ノスキヲミハカラッテ &#95;ト゛ク&#95;ノ&#95;コート&#95;ノ &#95;ホ゜ケット&#95;ニ テカ゛ミヲイレタ。":GOSUB 2000:TE=1:GOTO 28800</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28780</b> MS$="&#95;ト゛ク&#95;ハ「ワタシハ ミライノ テ゛キコ゛トヲ オシエルナト イッタハス゛タ゛。」トイッテ テカ゛ミヲ ヤフ゛リステテシマッタ。":GOSUB 2000:GOTO 28800</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28790</b> MS$="ホ゛クハ キッテヲハッテ &#95;ホ゜スト&#95;ニイレタ。":GOSUB 2000:TE=2</pre>

Without having saved his father, or if he did not ask her, straight to 47

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>28800</b> GOSUB 4000:IF TT=0 OR DA=1 THEN 31220</pre>

SCENE 40, in the car with Lorraine; Biff arrives (PIC44). It notes SC = 43, not 40

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29000</b> 'シーン40</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29010</b> SC=43:GOSUB 300:MS$="&#95;ハ゜ーティ&#95;カイシ゛ョウノ チュウシャシ゛ョウテ゛ クルマヲトメタ。ハハハ、&#95;シ゛ン&#95;ノコヒ゛ンヲ トリタ゛シ、ノミタ゛シタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29020</b> MS$="ホ゛クハ トリアエス゛、ハハト チョウシヲアワスタメ &#95;シ゛ン&#95;ヲ ノンタ゛カ゛、スク゛ニフキタ゛シテシマッタ。 ハハカ゛ コント゛ハ &#95;タハ゛コ&#95;ヲ フカシタ゛シタノタ゛。コレカ゛アノカタイ ハハタ゛ナンテ。・・・":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29030</b> MS$="ヤクソクノ 9ゆニナッタ。チチハ マタ゛ヤッテコナイ。 ホ゛クカ゛ソワソワシテイルト、イキナリ ハハカ゛セマッテキテ &#95;キス&#95;サレテシマッタ。&#95;キス&#95;シタアト ハハハフシキ゛ナカオヲ シテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29040</b> MS$="「アナタト&#95;キス&#95;スルト オトウトト &#95;キス&#95;シテイルミタイ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29050</b> MS$="タ゛レカカ゛ クルマノ&#95;ト゛ア&#95;ヲアケタ。ヤット チチカ゛キタノカト オモッタカ゛、ソコニイルノハ &#95;ヒ゛フ&#95;タ゛ッタ。 &#95;ヒ゛フ&#95;ハ ヨッハ゜ラッテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29060</b> PN=44:GOSUB 1000:MS$="「イイトコロテ゛ アッタナ。マエカラ オマエハ メサ゛ワリナンタ゛。」ホ゛クハ クルマノソトニツレタ゛サレ、&#95;ヒ゛フ&#95;ノナカマニ ツカマッテシマッタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 41: fighting and running away end the same, in the car boot; running away adds a bad point

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29100</b> 'シーン41</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29110</b> SC=41:MS$="ホ゛クハ ハンケ゛キシヨウトスルノタ゛カ゛ 4タイ1テ゛ハ カチメハナカッタ。":GOSUB 2000:MS$="ソレテ゛モ タタカウ?":GOSUB 2000:GOSUB 500:GOSUB 300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29115</b> IF S1 THEN 29130 ELSE 29120</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29120</b> MS$="ホ゛クハ &#95;ヒ゛フ&#95;ニナク゛リカカロウトシタカ゛ キ゛ャクニ&#95;ヒ゛フ&#95;ノナカマニナク゛ラレ クルマノ&#95;トランク&#95;ニ トシ゛コメラレテシマッタ。":GOSUB 2000:GOSUB 4000:GOTO 29200</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29130</b> MS$="ホ゛クハ コワクナッテ ニケ゛タ゛シテシマッタ。ケッキョク ホ゛クモ、アノ&#95;シ゛ョーシ゛&#95;ノ ムスコナノタ゛。タ゛カ゛ ニケ゛ルトチュウ &#95;ヒ゛フ&#95;ノナカマニ ツカマッテ クルマノ &#95;トランク&#95;ニ トシ゛コメラレテ シマッタ。":GOSUB 2000:GOSUB 4000:BF=BF+1</pre>

SCENE 42, inside the boot, in the dark

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29200</b> 'シーン42</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29210</b> SC=42:LINE(8,36)-(386,150),0,BF:GOSUB 300:MS$="&#95;トランク&#95;ノソトテ゛ハ クルマニノッテイタ コクシ゛ンタチカ゛トシ゛コメラレタホ゛クヲ タスケヨウト &#95;トランク&#95;ヲコシ゛アケテイル。":GOSUB 2000:GOSUB 4000</pre>

SCENE 43, out (PIC45): saying he will not help his father adds a bad point; George knocks Biff out anyway

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29300</b> 'シーン43</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29310</b> SC=43:PN=45:GOSUB 1000:MS$="&#95;トランク&#95;カ゛アキ アワテテ ソトニテ゛ルト 5ニンノ コクシ゛ン &#95;ミューシ゛シャン&#95;タチカ゛イタ。 ハハカ゛シンハ゜イタ゛。 ホ゛クハ クルマヘ カケツケタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29320</b> MS$="ソコニハ チチカ゛&#95;ヒ゛フ&#95;ニ ネシ゛リアケ゛ラレテイル スカ゛タカ゛ アッタ。":GOSUB 2000:MS$="チチヲ タスケル?":GOSUB 2000:GOSUB 500:GOSUB 3000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29325</b> IF S1 THEN BF=BF+1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29330</b> MS$="ソノトキ チチハコフ゛シヲ ニキ゛リシメ、&#95;ヒ゛フ&#95;ヲ &#95;ノックアウト&#95;シタ! ホ゛クハウレシクナッテシマッタ。ホ゛クハ、モウタ゛イシ゛ョウフ゛タ゛トオモイ シャシンヲミタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29340</b> MS$="シカシ、ソコニハ マタ゛ホ゛ク ヒトリシカ ウツッテイナカッタ。「ソウカ &#95;タ゛ンスハ゜ーティ&#95;テ゛ &#95;キス&#95;ヲシナクチャイケナインタ゛!」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29360</b> MS$="ホ゛クハ カエロウトスル &#95;ミューシ゛シャン&#95;タチヲ ヒキトメ モウイチト゛ エンソウスルヨウタノンタ゛。「サッキ キミヲ&#95;トランク&#95;カラタ゛ストキ &#95;キ゛ター&#95;ノヤツカ゛テヲキッチマッタンタ゛。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29370</b> MS$="ホ゛クハ シ゛シンヲモッテ イッタ 「&#95;キ゛ター&#95;ナラ ホ゛クカ゛ヒクヨ。」":GOSUB 2000:GOSUB 4000:GOSUB 3000</pre>

SCENE 44, the guitar (PIC46). With more than two bad points, Marty fades away (ending 4)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29500</b> 'シーン44</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29510</b> SC=44:PN=46:GOSUB 1000:MS$="カイシ゛ョウテ゛ハ モウイチト゛ &#95;タ゛ンス&#95;カ゛ハシ゛マッタ。エンソウハ ホ゛クト&#95;スターライタース゛&#95;タ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29515</b> MS$="ホ゛クハ &#95;キ゛ター&#95;ヲ ツカミ &#95;リート゛&#95;ヲ トッタ。シカシ 、シタ゛イニ ミキ゛テカ゛ ツカエナクナッタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29520</b> RESTORE  60:GOSUB 100:ON L GOSUB 29610,6000,29810,29910,6000,6000,6000,6000,6000,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29530</b> GOTO  29520</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29570</b> MS$="ホ゛クハ シ゛フ゛ンノ イシキカ゛ トオノクノヲ カンシ゛タ。":GOSUB 2000:GOSUB 4000:GOTO  36610</pre>

Look at his hand, the photo or his parents; talk

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29610</b> RESTORE  29610:DATA 2,テ,シャシン,リョウシン</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29620</b> GOSUB 100:ON L GOTO  29630,29640,29650</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29630</b> MS$="ナントイウコトタ゛! ホ゛クノ ミキ゛テカ゛ スケテミエル!":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29640</b> MS$="アニモ アネモ キエテ、ホ゛クシ゛シンモ スカ゛タカ゛ キエカカッテイル":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29650</b> MS$="&#95;タ゛ンス&#95;ヲ オト゛ッテイタチチハ、ヘ゛ツノオトコニ オシノケラレテシマッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29810</b> MS$="「タ゛イシ゛ョウフ゛カ?」&#95;ヒ゜アニスト&#95;カ゛ シンハ゜イソウニ イウカ゛ ヘンシ゛モテ゛キナイ。":GOTO 2000</pre>

Say "George!": this is what moves the scene on

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>29910</b> MS$="「&#95;シ゛ョーシ゛&#95;!」ホ゛クハ サケホ゛ウトシタカ゛ コエカ゛テ゛ナイ":GOSUB 2000:GOSUB 4000:IF BF&gt;2 THEN29570</pre>

The kiss (PIC47)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30700</b> GOSUB 3000:PN=47:GOSUB 1000:MS$="カ゛シカシ トツセ゛ン カラタ゛ノナカヲ&#95;エネルキ゛ー&#95;カ゛ カケヌケタ。ホ゛クハ イキカエッタノタ゛。チチカ゛ハハヲヒキヨセ &#95;キス&#95;ヲシテイタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30710</b> MS$="シャシンニハ キエタハス゛ノ アニモアネモ ソシテシ゛フ゛ンモ ウツッテイル。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>30720</b> MS$="ホ゛クハ シ゛シンヲモッテ &#95;リート゛&#95;ヲトリ 1キョクヒキオエタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 45, one more song? (PIC49). Saying no skips the farewell; nothing else

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31000</b> 'シーン45</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31010</b> SC=45:MS$="&#95;ハ゛ント゛&#95;ノ &#95;リータ゛ー&#95;カ゛ ヤッテキテ モウ1キョク ヤッテクレナイカトイウ":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31015</b> GOSUB 500:GOSUB 3000:IF S1 THEN 31040</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31020</b> PN=49:GOSUB 1000:MS$="シ゛カンハ キニナルカ゛、リョウシンノタメ 1キョクヤリタカッタ。スク゛サマ ヒトリ ヒトリニ シシ゛ヲアタエタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31030</b> MS$="ソシテ ホ゛クハヒキハシ゛メタ &#95;ロック&#95;ヲ `&#95;シ゛ョニー・&#95;B&#95;・ク゛ット゛&#95;`ヲ。":GOSUB 2000:GOSUB 4000:GOTO 31110</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31040</b> MS$="ホ゛クハ ト゛ウシテモ イソク゛ヨウシ゛カ゛アルカラト エンソウヲ コトワッタ":GOSUB 2000:GOSUB 4000:GOTO 31220</pre>

SCENE 46, farewell to the parents (PIC50)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31100</b> 'シーン46</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31110</b> SC=46:GOSUB 3000:PN=50:GOSUB 1000:MS$="フ゛タイノヨコテ゛ チチハ ハハトトモニ ホ゛クニアイニキタ":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31130</b> MS$="「アリカ゛トウ。」トチチ 「レイヲイウノハ ホ゛クノホウタ゛ヨ。」コレテ゛ フタリハ ハナレルコトハナイタ゛ロウ。ホ゛クハ フタリニ サヨナラヲツケ゛タ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31140</b> MS$="ミライニ カエルマエニ キカ゛エナケリャイケナイ。 コンナカッコウテ゛1985めニカエルノハ マッヒ゜ラタ゛。":GOSUB 2000:GOSUB 4000</pre>

SCENE 47, in front of the tower (PIC51). With the converter, to 50

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31200</b> 'シーン47</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31220</b> IF HEC THEN 34120 ELSE GOSUB 3000:SC=47:PN=51:GOSUB 1000:MS$="トケイトウノマエテ゛ &#95;ト゛ク&#95;ハ マッテイタ。「スク゛ニ シタクヲシナサイ。」 ト&#95;ト゛ク&#95;ハイッタ。ステ゛ニ クロクモカ゛タチコメ、ライメイカ゛トト゛ロイテイル。 &#95;ト゛ク&#95;ハ、 ワスレモノカ゛ナイカ シラヘ゛テイル。":GOSUB 2000:GOSUB 4000</pre>

If the letter is in the pocket, Doc finds it and tears it up; TE is still 1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31230</b> IF TE=0 THEN 31260</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31235</b> IF TE=2 THEN 31260</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31240</b> MS$="ソノトキ &#95;ト゛ク&#95;ハ ホ゛クノテカ゛ミヲ ミツケテシマッタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31250</b> MS$="「コレハ、ミライニカンスル テカ゛ミタ゛ロウ。 ワタシハ ミライヲ シラナイホウカ゛ イインタ゛。」トイッテ、&#95;ト゛ク&#95;ハ テカ゛ミヲヤフ゛ッテシマッタ。":GOSUB 2000:GOSUB 4000</pre>

The cable comes loose. Look, talk, say, listen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31260</b> MS$="ソノトキ トッフ゜ウカ゛フキ、キヲ ナキ゛タオシ &#95;ケーフ゛ル&#95;ヲ ハス゛シテシマッタ。&#95;ト゛ク&#95;ハ アワテテトケイタ゛イヘ ノホ゛リ &#95;ケーフ゛ル&#95;ノ&#95;ソケット&#95;ヲ ツナコ゛ウトシテイル。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31270</b> RESTORE  60:GOSUB 100:ON L GOSUB 31310,6000,31510,31610,31710,6000,6000,6000,32110,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31280</b> GOTO  31270</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31310</b> MS$="&#95;ト゛ク&#95;ハ アフ゛ナッカシク トウニ ヨシ゛ノホ゛ッテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31510</b> MS$="「&#95;ト゛ク&#95; ハナシヲ キイテクタ゛サイ!」サケンタ゛カ゛ &#95;ト゛ク&#95;ハ「シ゛カンカ゛ナイ! &#95;テ゛ロリアン&#95;ヘイケ。」":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31610</b> MS$="「&#95;ト゛ク&#95; アナタノセイシニ カカワルコトナンテ゛ス!」 ソノトキ、トケイトウカ゛10ゆノカネヲ ツキハシ゛メタ。&#95;ト゛ク&#95;ハ&#95;テ゛ロリアン&#95;ヘ イケト アイス゛スル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31710</b> MS$="スサマシ゛イ ライメイカ゛ キコエテクル。":GOTO 2000</pre>

A leftover that is never reached: the question from scene 45 copied behind a GOTO

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>31715</b> GOSUB 500:GOSUB 3000:IF S1 THEN 31040</pre>

To the DeLorean

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32110</b> MS$="シ゛カンカ゛ナイ。 &#95;テ゛ロリアン&#95;ノハ゛ショヘ ムカッタ。":GOSUB 2000:GOSUB 4000:RETURN 32500</pre>

SCENE 48, at the starting point (PIC52)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32500</b> 'シーン48</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32510</b> GOSUB 3000:SC=48:PN=52:GOSUB 1000:MS$="ホ゛クハ &#95;テ゛ロリアン&#95;ヲ &#95;スタート&#95;イチヘ ハシラセタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32520</b> RESTORE  60:GOSUB 100:ON L GOSUB 32610,6000,6000,6000,33010,6000,6000,6000,33410,6000,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32530</b> GOTO  32520</pre>

Look at the counter: this is what moves on, because it brings the arrival forward to 1:24. Look at the sky or the tower, and listen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32610</b> RESTORE  32610:DATA 2,&#95;カウンター&#95;,ソラ,トケイトウ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32620</b> GOSUB 100:ON L GOTO  32630,32640,32650</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32630</b> MS$="ホ゛クハ &#95;テ゛シ゛タルカウンター&#95;ヲミテ アルコトヲ オモイツイタ。トウチャクシ゛カンヲ1:35 カラ 1:24ニヘンコウシタ。コレテ゛&#95;ト゛ク&#95;ヲスクウコトカ゛テ゛キル。":GOSUB 2000:GOSUB 4000:RETURN 34000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32640</b> MS$="カミナリカ゛ トコロト゛コロテ゛ カカ゛ヤイテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>32650</b> MS$="ココカラテ゛ハ ヨクミエナイ。&#95;ト゛ク&#95;ハ タ゛イシ゛ョウフ゛タ゛ロウカ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>33010</b> MS$="カミナリノ トト゛ロク オトカ゛ キコエテクル。":GOTO 2000</pre>

Go to the Coke machine, or back to the tower, which ends in the Village (ending 5)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>33410</b> RESTORE  33410:DATA 1,&#95;コーラ&#95;ハンハ゛イキ,トケイトウ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>33420</b> GOSUB 100:ON L GOTO  33430,33440</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>33430</b> MS$="ホ゛クハ カワイタノト゛ヲ ウルオソウト &#95;コーラ&#95;ノシ゛ト゛ウハンハ゛イキヘ クルマテ゛ノリツケ ヒ゛ンイリ&#95;コーラ&#95;ヲ カイモト゛ッタ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>33440</b> MS$="ホ゛クハ &#95;ト゛ク&#95;ニ ケイコクスルタメ、&#95;テ゛ロリアン&#95;テ゛ トケイトウヘイソイタ゛。&#95;ト゛ク&#95;ハ トケイトウノウエテ゛ サキ゛ョウシテイタカ゛、ホ゛クノスカ゛タヲミルト「&#95;ケーフ゛ル&#95;ヲツナケ゛!」ト サケンテ゛イル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>33450</b> MS$="ミルト &#95;ケーフ゛ル&#95;ノ トチュウカ゛ ハス゛レテイタ。アワテテツナイタ゛トキ、トケイトウニ カミナリカ゛オチタ。ホ゛クハ メノマエカ゛ マッシロニナルノヲカンシ゛タ。":GOSUB 2000:GOSUB 4000:GOTO 36710</pre>

SCENE 49, the engine will not start, the lightning (PIC53)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34000</b> 'シーン49</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34010</b> SC=49:GOSUB 3000:PN=53:GOSUB 1000:MS$="ホ゛クカ゛ &#95;キ゛ア&#95;ヲイレルト トタンニ &#95;エンシ゛ン&#95;カ゛ &#95;ストッフ゜&#95;シテシマッタ。&#95;ト゛ク&#95;カ゛ヨウイシテクレタ メサ゛マシト゛ケイカ゛ナリ &#95;スタート&#95;ノ シ゛コクヲツケ゛タ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34020</b> MS$="&#95;イク゛ニッションキー&#95;ヲ ナント゛モマワスカ゛ &#95;エンシ゛ン&#95;カ゛ カカラナイ!":GOSUB 2000:MS$="「タノム! カカレ!」 ソノトタン、&#95;エンシ゛ン&#95;カ゛ カカッタ!":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34030</b> MS$="ホ゛クハ &#95;アクセル&#95;ヲ イッハ゜イマテ゛ フミコンテ゛ カソクシタ。シ゛ソク 140kmニ タッシ セ゛ンホ゜ウニ&#95;ワイヤー&#95;カ゛ミエタトタン、マワリカ゛マッシロニナッタ。":GOSUB 2000:GOSUB 4000:GOTO 34210</pre>

SCENE 50, leaving with the converter (PIC53): it always ends in the Village

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34100</b> 'シーン50</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34120</b> GOSUB 3000:SC=50:PN=53:GOSUB 1000:MS$="&#95;ト゛ク&#95;ハ &#95;テ゛ロリアン&#95;ノ シ゛ョシュセキノ オモソウナ キカイヲ チョウセイシオエテ「イヨイヨ シュッハ゜ツタ゛。ワタシノ &#95;ハイハ゜ワー・エナシ゛ー・コンハ゛ーター&#95;ノシ゛ッケンヲスルソ゛。」トサケンタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34140</b> MS$="「トイウコトハ マタ゛シ゛ッケンタ゛ンカイノキカイナンテ゛スカ?」トキクト「&#95;イエス&#95;。シカシシンハ゜イハ イランヨ!」トワラッテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34150</b> MS$="ホ゛クハ &#95;ト゛ク&#95;ニイママテ゛ノ レイヲイッテ クルマニノリコンタ゛。&#95;ト゛ク&#95;ハ テヲフッテ ニコニコシテイル。サア シュッハ゜ツタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34160</b> MS$="クルマハ &#95;スヒ゜ート゛&#95;ヲマシ シ゛ソクハ 140km ヲコエ シ゛ョシュセキノ キカイカ゛&#95;フ゛ーン&#95;ト オトヲタ゛シタトキ クルマハ ヒカリニツツマレタ。    ソシテ・・・":GOSUB 2000:GOSUB 4000:GOTO 36710</pre>

SCENE 51, 1985, 1:24 (PIC54)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34200</b> 'シーン51</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34210</b> SC=51:PN=54:GOSUB 1000:MS$="ホ゛クハ クルマトトモニ ヤミノナカニイタ。クルマヲ&#95;ハ゛ック&#95;サセ トケイトウヲミルト、ソコハ タシカニ1985めタ゛ッタ。ツイニ カエッテキタ。シカシ ヨロコンテ゛ハ゛カリイラレナイ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34220</b> MS$="クルマヲ &#95;スタート&#95;サセヨウト シタトタン、マタ&#95;エンシ゛ン&#95;カ゛ トマッテシマッタ。":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34230</b> RESTORE  60:GOSUB 100:ON L GOSUB 34310,6000,6000,6000,34710,6000,6000,6000,35110,35210,6000,5000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34240</b> GOTO  34230</pre>

Look around or at the clock; listen

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34310</b> RESTORE  34310:DATA 1,マワリ,トケイ</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34320</b> GOSUB 100:ON L GOTO  34330,34340</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34330</b> MS$="トナリヲ &#95;テロリスト&#95;ノ クルマカ゛ ハシリヌケテイッタ! &#95;ト゛ク&#95;カ゛アフ゛ナイ。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34340</b> MS$="1ゆ24よヲ サシテイル。":GOTO 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>34710</b> MS$="アタリハ シントシス゛マッテイル。":GOTO 2000</pre>

Go home (two bad points: Doc is left on his own) or to the shopping centre; use the key

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35110</b> RESTORE  35110:DATA 1,イエ,&#95;ショッヒ゜ンク゛&#95;</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35120</b> GOSUB 100:ON L GOTO 35130,35140</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35130</b> MS$="ホ゛クハツカレタ。モウイエニカエロウ。":BF=BF+2:GOSUB 2000:GOSUB 4000:RETURN 36210</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35140</b> MS$="ハヤク&#95;ト゛ク&#95;ノモトヘ イカネハ゛。 ホ゛クハクルマヲオイテ ハシッタ。":GOSUB 2000:GOSUB 4000:RETURN 35510</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35210</b> RESTORE  35210:GOSUB 100:MS$="&#95;エンシ゛ン&#95;ハ カカラナイ。 ト゛ウシヨウ。":GOTO 2000:DATA0,&#95;カキ゛&#95;</pre>

SCENE 52, Lone Pine (PIC55): the shooting happens again

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35500</b> 'シーン52</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35510</b> SC=52:GOSUB 3000:PN=55:GOSUB 1000:MS$="ホ゛クハ`&#95;ツインハ゜インス゛ショッフ゜&#95;`ヘヤッテキタ。ミルト カンハ゛ンカ゛`&#95;ローンハ゜インショッフ゜&#95;`ニカワッテイル!":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35520</b> MS$="シ゛ッケンシ゛ョウヘ ヤッテキタトキ、スヘ゛テノコウケイカ゛ フタタヒ゛クリカエサレテイタ。&#95;ト゛ク&#95;カ゛、チョウト゛ウタレヨウトシテイル!":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35530</b> MS$="ホ゛クハ ソノハ゛ヘムカッタ。ステ゛ニ &#95;テロリスト&#95;ハ モウ1タ゛イノ &#95;テ゛ロリアン&#95;ヲ オイカケテイル。ソノトキ、&#95;テ゛ロリアン&#95;ハ ヒカリトトモニ キエルトコロタ゛ッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35540</b> MS$="アトヲオウ &#95;テロリスト&#95;ノ&#95;ハ゛ン&#95;ハ シャシン&#95;スタント゛&#95;ヘ ツッコミ ヨコタ゛オシニナッテシマッタ。ホ゛クハ &#95;ト゛ク&#95;ノ モトヘ ハシッテイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35550</b> IF TE THEN 36010</pre>

SCENE 53, without a letter: Doc is dead (PIC57). Two bad points

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35600</b> 'シーン53</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35610</b> SC=53:PN=57:GOSUB 1000:MS$="ホ゛クハ タオレテイル&#95;ト゛ク&#95;ノモトヘ カケヨッタ「&#95;ト゛ク&#95;・・・シナナイテ゛!」 &#95;ト゛ク&#95;ハ &#95;テロリスト&#95;ニヨッテ コロサレテシマッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>35620</b> MS$="ホ゛クハ &#95;ト゛ク&#95;カ゛ウタレルコトヲ ツケ゛ラレナカッタコトヲ クヤンタ゛。ホ゛クハ カナシミヲ コラエ &#95;ショッヒ゜ンク゛センター&#95;ヲ アトニシタ。":GOSUB 2000:GOSUB 4000:BF=BF+2:GOTO 36210</pre>

SCENE 54, with a letter: the bulletproof vest (PIC56)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36000</b> 'シーン54</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36010</b> SC=54:PN=56:GOSUB 1000:MS$="ホ゛クハ タオレテイル&#95;ト゛ク&#95;ノモトヘカケヨッタ":GOSUB 2000:MS$="「&#95;ト゛ク&#95;・・・シナナイテ゛! &#95;ト゛ク&#95;」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36020</b> MS$="「ワシャ ソンナニカンタンニハ シナナイヨ。」シタイカ゛シャヘ゛ッタ! &#95;ト゛ク&#95;ハオキアカ゛リ ムネヲヒライテ ホ゛ウタ゛ン&#95;チョッキ&#95;ヲ ミセタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36030</b> MS$="「キミカ゛ケイコクシテクレナカッタラ・・・」トイッテ フルクサイ ツキ゛ハキ゛ タ゛ラケノ カミヲトリタ゛シタ。 ソレハ 1955めテ゛ホ゛クノカイタテカ゛ミタ゛ッタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 55, Doc leaves for the future (PIC10)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36100</b> 'シーン55</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36110</b> SC=55:PN=10:GOSUB 1000:MS$="「コレカラ ミライニ イクツモリタ゛。」「&#95;フ゜ルトニウム&#95; ハ?」「アァ カエリノフ゛ンモツンタ゛。」「ト゛レクライ サキノミライナノ?」「キリノイイトコロテ゛30めサキニスルヨ。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36120</b> MS$="「セ゛ヒ ホ゛クニアイニキテクタ゛サイネ。」&#95;ト゛ク&#95;ハ &#95;ウインク&#95;シタ。 ホ゛クハ &#95;ト゛ア&#95;ヲシメ &#95;ト゛ク&#95;ノ &#95;タイムトラヘ゛ル&#95;ヲ ミオクッタ。&#95;ト゛ク&#95;ノノッタ &#95;テ゛ロリアン&#95;ハ ヒカリノナカニ キエテイッタ。":GOSUB 2000:GOSUB 4000</pre>

SCENE 56, in his bed (PIC8). With two bad points or more, or without having saved his father, ending 2; otherwise, ending 1

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36200</b> 'シーン56</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36210</b> SC=56:GOSUB 3000:PN=8:GOSUB 1000:MS$="メヲ サマスト シ゛フ゛ンノヘヤタ゛ッタ。&#95;カレンタ゛ー&#95;ハ10も26やタ゛。アレハ ワルイユメタ゛ッタノカ?":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36220</b> IF BF&gt;1 OR TT=0 THEN 36510</pre>

ENDING 1, the good one: the new family (PIC59), and Doc comes back for them (PIC60 and 61)

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36300</b> 'END1</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36310</b> PN=59:GOSUB 1000:MS$="&#95;タ゛イニンク゛ルーム&#95;ニイクト &#95;スーツ&#95;スカ゛タノアニト &#95;ト゛レス&#95;ヲキタアネカ゛ハナシヲシテイタ。チチトハハカ゛ヘヤニハイッテキタ。フタリトモ &#95;ラフ&#95;ナスカ゛タテ゛ ト゛ウシタコトタ゛ロウ! トクニハハハ ホッソリシテイタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36320</b> MS$="フタリトモ ワカカ゛エッタヨウタ゛。イエノマエテ゛ハ アノ&#95;ヒ゛フ&#95;カ゛ BMWヲミカ゛イテイタ。カオツキモナセ゛カアカルクカワッタヨウタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36325</b> MS$="&#95;ヒ゛フ&#95;カ゛ &#95;タ゛ンホ゛ール&#95;ハ゛コヲ カカエ イエニハイッテキタ。ハコノナカカラ ホンカ゛テ゛テキタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36330</b> MS$="&#95;タイトル&#95;ハ 「&#95;ア・マッチ・メート゛イン・スヘ゜ース&#95;」チョシャハ &#95;シ゛ョーシ゛・マクフライ&#95;タ゛。チチハ SFショウセツヲ シュッハ゜ンシタノタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36340</b> MS$="&#95;ヒ゛フ&#95;ハ ホ゛クニイッタ「キミノクルマモ &#95;ワックス&#95;ヲカケテオイタヨ。」ソシテ &#95;キー&#95;ヲ ワタシテクレタ。&#95;カ゛レーシ゛&#95;ニイッテミルト ソコニハ マエカラホシカッタ4WD &#95;ヒ゜ックアッフ゜&#95;カ゛オカレテイタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36350</b> MS$="「&#95;ハーイ&#95; クルマニ ノセテクレナイ?」 ウシロカラ コエヲカケタノハ &#95;シ゛ェニファー&#95;タ゛ッタ。ホ゛クハカノシ゛ョヲ タ゛キヨセ &#95;キス&#95;シヨウトシタトキ・・・":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36360</b> PN=60:GOSUB 1000:MS$="コ゛ウオントトモニ &#95;テ゛ロリアン&#95;カ゛ヤッテキタ。ナカカラ&#95;ト゛ク&#95;カ゛オリテキタ。キンイロノ&#95;マント&#95;ト ヘンナ&#95;マスク&#95;ヲシテイル。「スク゛イッショニキテクレ。ミライニカエルンタ゛。」":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36370</b> MS$="「イッタイ ト゛ウシタンテ゛ス?」「キミタチノ コト゛モカ゛ タイヘンナンタ゛ チョウト゛イイ フタリトモ クルマニノッテ!」 &#95;ト゛ク&#95;ハ&#95;コ゛ミハ゛コ&#95;カラ&#95;コ゛ミ&#95;ヲヒロイ ソウテン&#95;ホッハ゜ー&#95;ニ ホウリコンタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36380</b> MS$="サンニン カ゛クルマニ ノリコンタ゛。&#95;ト゛ク&#95;ハ ウンテンセキタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36390</b> MS$="「クルマ &#95;ハ゛ック&#95;シタホウカ゛イイテ゛スヨ。」「イヤ シンハ゜イイランヨ。」ソウイッテ &#95;ト゛ク&#95;ハ'MFHEC'トカカレタ&#95;スイッチ&#95;ヲイレタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36400</b> PN=61:GOSUB 1000:MS$="スルト クルマハフシ゛ョウシハシ゛メ イッキニ&#95;スヒ゜ート゛&#95;ヲアケ゛タ。ソシテ クルマハヒカリニツツマレ・・・ ヒカリノムコウニ ミライカ゛ミエタ。":GOSUB 2000:GOSUB 4000:MS$="オメテ゛トウ! ホ゛ウケンハ コレテ゛ オワリテ゛ス アラタニハシ゛メマスカ?":GOSUB 2000:GOTO 40010</pre>

ENDING 2: everything is as it always was

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36500</b> 'END2</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36510</b> MS$="&#95;タ゛イニンク゛ルーム&#95;ニイクト チチト ハハカ゛イタ。チチハ &#95;ヒ゛フ&#95;ノホウコクショヲ カイテイル。ハハハ ニチヨウヒ゛ノアサカラ タヘ゛ノコシノ&#95;ケーキ&#95;ヲ ホオハ゛ッテイル。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36520</b> MS$="ホ゛クハツイ9ゆカンホト゛マエマテ゛ニオコッタ テ゛キコ゛トニツイテ リョウシンニ ハナソウトハオモワナカッタ。タフ゛ンシンヨウシテクレナイタ゛ロウ。&#95;テレヒ゛&#95;テ゛ハアイカワラス゛シロクロシ゛タ゛イノ&#95;コメテ゛ィー&#95;ヲ サイホウソウシテイタ。":GOSUB 2000:GOSUB 4000:GOTO 40000</pre>

ENDING 4: Marty fades away

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36600</b> 'END4</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36610</b> LINE(8,36)-(386,150),0,BF:GOSUB 3000:MS$="ホ゛クノカラタ゛ハ トウメイニナリ イシキカ゛トオノイテイク・・・。ソウ ホ゛クハシンタ゛。シ゛ンルイサイショノ &#95;タイムトラヘ゛ラー&#95;ノ ヒサンナ マツロテ゛アッタ。":GOSUB 2000:GOSUB 4000:GOTO 40000</pre>

ENDING 5: the Village

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36700</b> 'END 5</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36710</b> LINE(0,0)-(386,150),7,BF,XOR:GOSUB 300:MS$="ココハ ト゛コタ゛ロウ? ホ゛クハ シラナイヘヤノ &#95;ヘ゛ット゛&#95;テ゛ ネテイルヨウタ゛。マト゛カラ ミエルソトノケシキハ アキラカニ 1985め テ゛モ マシテ1955め テ゛モナイ フシキ゛ナフウケイタ゛。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36720</b> MS$="「オメサ゛メカナ?」 ト゛コニイタノタ゛ロウ? トツセ゛ン ヒトリノ クロフクノオトコカ゛ コエヲ カケテキタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36730</b> MS$="ホ゛クハ シツモンシタ。「ココハト゛コテ゛スカ?」オトコハコタエタ「ムラタ゛。」サイト゛シツモンシタ。「アナタハ タ゛レテ゛スカ?」 オトコハ ホ゛クノメヲミテコウイッタ。":GOSUB 2000:GOSUB 4000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>36740</b> MS$="「&#95;ナンハ゛ー&#95;2タ゛。ソシテキミハ キョウカラ &#95;ナンハ゛ー&#95;6タ゛。」":GOSUB 2000:GOSUB 4000</pre>

Start again, with disk 1, or NEW

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40000</b> MS$="アナタノ ホ゛ウケンハ ココテ゛ オワリテ゛ス。 モウイチト゛ チョウセン シマスカ?":GOSUB 2000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>40010</b> GOSUB 500:IF S1 THEN NEW ELSE MS$="&#95;テ゛ィスク&#95;No1ヲ イレテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RUN "autoexec.bas</pre>

Errors: 53 (missing file), 69 (read error) and 68 (write-protected), warns and tries again; 54 (already open), only asks for the space bar; any other, a beep and the same again. With no disk the error is 70, so it beeps and does not say what is wrong

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45000</b> 'ERROR</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45005</b> GOSUB 300</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45010</b> IF ERR=54 THEN CLOSE #2:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45020</b> IF ERR=53 THEN MS$="&#95;テ゛ィスケット&#95;カ゛ チカ゛イマス &#95;テ゛ィスク&#95;ヲ カクニン シテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45030</b> IF ERR=69 THEN MS$="&#95;テ゛ィスケット&#95;カ゛ ハイッテイマセン &#95;テ゛ィスク&#95;ヲ イレテクタ゛サイ。":GOSUB 2000:GOSUB 4000:RESUME</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45040</b> IF ERR=68 THEN MS$="&#95;テ゛ィスク&#95;ニ &#95;ライトフ゜ロテクト&#95;カ゛ カカッテイマス ハス゛シテクタ゛サイ。":GOSUB 2000:GOSUB 4000:CLOSE #2:RESUME6000</pre>
<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:3px 0 3px 12px;margin:0"><b>45050</b> BEEP:RESUME</pre>
