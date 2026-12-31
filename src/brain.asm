; ==========================================================================
; The Brain - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0xBFF0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0f0h,0bfh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 495 lineas. En texto, src/brain.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    donde empieza una tabla de la pantalla
;   AS#  la palabra AS de OPEN, no es una variable
;   D    un byte de los datos
;   D$   un byte de los datos, en texto
;   I    contador
;   J    contador
;   K    una direccion de la palanca: encendida o no
;   KS   que casilla da cada direccion de la palanca, sin boton y con el
;   L    cuantos jugadores quedan
;   L$   lo que dura cada nota
;   ML$  el dibujo del boton
;   MS$  el dibujo de una direccion de la palanca
;   MT   que direcciones se encienden, sin boton y con el
;   N    cuantas casillas hay, menos una
;   NM$  el nombre de cada jugador
;   NN   cuantos pasos tiene ya la secuencia
;   P    a quien le toca
;   PD   con que se juega: 0 cursores, 1 joystick, 2 numeros
;   PL   quien esta eliminado
;   PN   cuantos jugadores hay
;   PX   columna de cada mano
;   PY   linea de cada mano
;   R    la R de FNR(Z), un numero al azar de 0 a Z
;   RF   si toca pintar o saltar
;   RI   si ha acertado
;   RR   si se ha pasado de 10.000 puntos
;   S    una casilla, o hacia donde empuja la palanca
;   SC   el color de cada casilla
;   SC$  el caracter de cada casilla
;   SD   no se pone nunca: siempre cero
;   SM$  la nota de cada casilla
;   SP   que mano se dibuja
;   SP$  los cuatro dibujos de sprite
;   SQ   la secuencia
;   ST   si el boton esta apretado
;   SX   columna de cada casilla
;   SY   fila de cada casilla
;   T    si el boton esta apretado ahora
;   TM$  el tempo
;   TN   los puntos de cada jugador
;   W    para todo un poco; al volver de la portada, si han pulsado
;   W$   para todo un poco
;   W1   un jugador, al sortear el orden
;   W1$  la melodia del final: primera voz
;   W2   el otro jugador, al sortear el orden
;   W2$  la melodia del final: segunda voz
;   W3$  la melodia del final: tercera voz
;   W4$  la melodia del final: primera voz, el remate
;   W5$  la melodia del final: segunda voz, el remate
;   W6$  la melodia del final: tercera voz, el remate
;   X    una columna
;   Y    una linea
;   Z    la letra de DEF FNR(Z), y el boton

programa:

; ===== LA FICHA (comentarios del autor) =====
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l10:
	defw l10_fin,10		;8013   10
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8017   '***********************************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;802f
	defb 000h	;803d
l10_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l20:
	defw l20_fin,20		;803e   20
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8042   '*****                         *****
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah	;805a
	defb 000h	;8068
l20_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l30:
	defw l30_fin,30		;8069   30
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,054h,068h,065h,020h,042h,052h,041h,049h,04eh	;806d   '*****       The BRAIN         *****
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah	;8085
	defb 000h	;8093
l30_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l40:
	defw l40_fin,40		;8094   40
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,028h,043h,029h,020h,031h,039h	;8098   '*****Copyright (C) 1983 ASCII *****
	defb 038h,033h,020h,041h,053h,043h,049h,049h,020h,02ah,02ah,02ah,02ah,02ah	;80b0
	defb 000h	;80be
l40_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l50:
	defw l50_fin,50		;80bf   50
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,020h,057h,072h,069h,074h,074h,065h,06eh,020h,062h,079h,020h,048h,02eh,04eh,061h	;80c3   '***** Written by H.Nagahara   *****
	defb 067h,061h,068h,061h,072h,061h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah	;80db
	defb 000h	;80e9
l50_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l60:
	defw l60_fin,60		;80ea   60
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,020h,020h,020h,020h,06fh,06eh,020h,041h,075h,067h,075h,073h,074h,020h,032h,039h	;80ee   '*****    on August 29 1983    *****
	defb 020h,031h,039h,038h,033h,020h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah	;8106
	defb 000h	;8114
l60_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l70:
	defw l70_fin,70		;8115   70
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,04dh,075h,073h,069h,063h,020h,063h,06fh,06dh,070h,06fh,073h,065h,020h,062h,079h	;8119   '*****Music compose by M.Ohkuma*****
	defb 020h,04dh,02eh,04fh,068h,06bh,075h,06dh,061h,02ah,02ah,02ah,02ah,02ah	;8131
	defb 000h	;813f
l70_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l80:
	defw l80_fin,80		;8140   80
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,054h,068h,061h,06eh,06bh,020h,079h,06fh	;8144   '*****        Thank you        *****
	defb 075h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah	;815c
	defb 000h	;816a
l80_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l90:
	defw l90_fin,90		;816b   90
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;816f   '*****                         *****
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah	;8187
	defb 000h	;8195
l90_fin:
; El titulo y quien lo hizo: H. Nagahara, el 29 de agosto de 1983, con musica de M. Ohkuma. "Gracias"
l95:
	defw l95_fin,95		;8196   95
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;819a   '***********************************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;81b2
	defb 000h	;81c0
l95_fin:

; ===== PREPARAR EL PROGRAMA =====
; Letrero del autor: arranque
l100:
	defw l100_fin,100		;81c1   100
	defb 03ah,08fh,0e6h,02dh,02dh,069h,06eh,069h,074h,02dh,02dh	;81c5   '--init--
	defb 000h	;81d0
l100_fin:
; 2.000 bytes para textos, pantalla negra de 32 columnas y todas las variables enteras
l110:
	defw l110_fin,110		;81d1   110
	defb 092h,01ch,0d0h,007h,03ah	;81d5   CLEAR2000:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;81da   COLOR15,1,1:
	defb 0c5h,012h,02ch,013h,02ch,011h,03ah	;81e2   SCREEN1,2,0:
	defb 0cch,0ebh,03ah	;81e9   KEYOFF:
	defb 0a0h,00fh,020h,03ah	;81ec   WIDTH32:
	defb 0ach,041h,0f2h,05ah	;81f0   DEFINTA-Z
	defb 000h	;81f4
l110_fin:
; Las listas. La secuencia, SQ, admite 1.000 pasos
l120:
	defw l120_fin,120		;81f5   120
	defb 086h,020h,04bh,053h,028h,012h,02ch,019h,029h,02ch,050h,058h,028h,018h,029h,02ch,050h,059h,028h,018h,029h,02ch,053h,058h	;81f9   DIM KS(1,8),PX(7),PY(7),SX(7),SY(7),SC(7),SC$(7),SM$(7),SQ(1000),MT(1,3),TN(6),NM$(6),SP$(3),MS$(1,1),ML$(1,1)
	defb 028h,018h,029h,02ch,053h,059h,028h,018h,029h,02ch,053h,043h,028h,018h,029h,02ch,053h,043h,024h,028h,018h,029h,02ch,053h	;8211
	defb 04dh,024h,028h,018h,029h,02ch,053h,051h,028h,01ch,0e8h,003h,029h,02ch,04dh,054h,028h,012h,02ch,014h,029h,02ch,054h,04eh	;8229
	defb 028h,017h,029h,02ch,04eh,04dh,024h,028h,017h,029h,02ch,053h,050h,024h,028h,014h,029h,02ch,04dh,053h,024h,028h,012h,02ch	;8241
	defb 012h,029h,02ch,04dh,04ch,024h,028h,012h,02ch,012h,029h	;8259
	defb 000h	;8264
l120_fin:
; Los cuatro dibujos de sprite, de las lineas 60000: la mano abierta, la misma al reves, y las dos manos que senalan
l130:
	defw l130_fin,130		;8265   130
	defb 08ch,020h,00eh,060h,0eah	;8269   RESTORE 60000
	defb 000h	;826e
l130_fin:
; Los cuatro dibujos de sprite, de las lineas 60000: la mano abierta, la misma al reves, y las dos manos que senalan
l140:
	defw l140_fin,140		;826f   140
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h,03ah	;8273   FOR I=0 TO 3:
	defb 053h,050h,024h,028h,049h,029h,0efh,022h,022h,03ah	;827d   SP$(I)="":
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,00fh,01fh,03ah	;8287   FOR J=0 TO 31:
	defb 087h,020h,057h,024h,03ah	;8292   READ W$:
	defb 057h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,057h,024h,029h,03ah	;8297   W=VAL("&H"+W$):
	defb 053h,050h,024h,028h,049h,029h,0efh,053h,050h,024h,028h,049h,029h,0f1h,0ffh,096h,028h,057h,029h,03ah	;82a5   SP$(I)=SP$(I)+CHR$(W):
	defb 083h,03ah	;82b9   NEXT:
	defb 083h	;82bb   NEXT
	defb 000h	;82bc
l140_fin:
; FNR(Z): un numero al azar de 0 a Z
l150:
	defw l150_fin,150		;82bd   150
	defb 097h,0deh,052h,028h,05ah,029h,0efh,0ffh,088h,028h,012h,029h,0f3h,028h,05ah,0f1h,012h,029h	;82c1   DEFFNR(Z)=RND(1)*(Z+1)
	defb 000h	;82d3
l150_fin:
; Los trozos del dibujo de la palanca: cada direccion, 2x2 caracteres, apagada o encendida
l160:
	defw l160_fin,160		;82d4   160
	defb 04dh,053h,024h,028h,011h,02ch,011h,029h,0efh,0ffh,096h,028h,00ch,0a4h,000h,029h,0f1h,0ffh,096h,028h,00ch,0a5h,000h,029h	;82d8   MS$(0,0)=CHR$(&HA4)+CHR$(&HA5):
	defb 03ah	;82f0
	defb 04dh,053h,024h,028h,011h,02ch,012h,029h,0efh,0ffh,096h,028h,00ch,0a6h,000h,029h,0f1h,0ffh,096h,028h,00ch,0a7h,000h,029h	;82f1   MS$(0,1)=CHR$(&HA6)+CHR$(&HA7)
	defb 000h	;8309
l160_fin:
; Los trozos del dibujo de la palanca: cada direccion, 2x2 caracteres, apagada o encendida
l170:
	defw l170_fin,170		;830a   170
	defb 04dh,053h,024h,028h,012h,02ch,011h,029h,0efh,0ffh,096h,028h,00ch,0ach,000h,029h,0f1h,0ffh,096h,028h,00ch,0adh,000h,029h	;830e   MS$(1,0)=CHR$(&HAC)+CHR$(&HAD):
	defb 03ah	;8326
	defb 04dh,053h,024h,028h,012h,02ch,012h,029h,0efh,0ffh,096h,028h,00ch,0aeh,000h,029h,0f1h,0ffh,096h,028h,00ch,0afh,000h,029h	;8327   MS$(1,1)=CHR$(&HAE)+CHR$(&HAF)
	defb 000h	;833f
l170_fin:
; Los del boton: seis caracteres de ancho, suelto o apretado
l180:
	defw l180_fin,180		;8340   180
	defb 04dh,04ch,024h,028h,011h,02ch,011h,029h,0efh,0ffh,096h,028h,00ch,0a4h,000h,029h,0f1h,0e3h,028h,015h,02ch,00ch,0a3h,000h	;8344   ML$(0,0)=CHR$(&HA4)+STRING$(4,&HA3)+CHR$(&HA5):
	defb 029h,0f1h,0ffh,096h,028h,00ch,0a5h,000h,029h,03ah	;835c
	defb 04dh,04ch,024h,028h,011h,02ch,012h,029h,0efh,0ffh,096h,028h,00ch,0a6h,000h,029h,0f1h,0e3h,028h,015h,02ch,00ch,0a2h,000h	;8366   ML$(0,1)=CHR$(&HA6)+STRING$(4,&HA2)+CHR$(&HA7)
	defb 029h,0f1h,0ffh,096h,028h,00ch,0a7h,000h,029h	;837e
	defb 000h	;8387
l180_fin:
; Los del boton: seis caracteres de ancho, suelto o apretado
l190:
	defw l190_fin,190		;8388   190
	defb 04dh,04ch,024h,028h,012h,02ch,011h,029h,0efh,0ffh,096h,028h,00ch,0ach,000h,029h,0f1h,0e3h,028h,015h,02ch,00ch,0abh,000h	;838c   ML$(1,0)=CHR$(&HAC)+STRING$(4,&HAB)+CHR$(&HAD):
	defb 029h,0f1h,0ffh,096h,028h,00ch,0adh,000h,029h,03ah	;83a4
	defb 04dh,04ch,024h,028h,012h,02ch,012h,029h,0efh,0ffh,096h,028h,00ch,0aeh,000h,029h,0f1h,0e3h,028h,015h,02ch,00ch,0aah,000h	;83ae   ML$(1,1)=CHR$(&HAE)+STRING$(4,&HAA)+CHR$(&HAF)
	defb 029h,0f1h,0ffh,096h,028h,00ch,0afh,000h,029h	;83c6
	defb 000h	;83cf
l190_fin:
; Baraja el azar con el reloj
l200:
	defw l200_fin,200		;83d0   200
	defb 049h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;83d4   I=RND(-TIME)
	defb 000h	;83dc
l200_fin:

; ===== UNA PARTIDA =====
; Letrero del autor: el juego
l1000:
	defw l1000_fin,1000		;83dd   1000
	defb 03ah,08fh,0e6h,02dh,02dh,067h,061h,06dh,065h,02dh,02dh	;83e1   '--game--
	defb 000h	;83ec
l1000_fin:
; La portada y las preguntas; al volver, baraja otra vez
l1010:
	defw l1010_fin,1010		;83ed   1010
	defb 08dh,00dh,055h,086h,03ah	;83f1   GOSUB10000:
	defb 049h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;83f6   I=RND(-TIME):
	defb 03ah,08fh,0e6h,064h,065h,06dh,06fh	;83ff   'demo
	defb 000h	;8406
l1010_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1020:
	defw l1020_fin,1020		;8407   1020
	defb 095h,020h,04eh,0f2h,012h,020h,089h,020h,00dh,02ah,084h,02ch,00dh,038h,084h,02ch,00dh,046h,084h,02ch,00dh,054h,084h,02ch	;840b   ON N-1 GOTO 1030,1040,1050,1060,1070,1080
	defb 00dh,062h,084h,02ch,00dh,070h,084h	;8423
	defb 000h	;842a
l1020_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1030:
	defw l1030_fin,1030		;842b   1030
	defb 08ch,00eh,008h,0cfh,03ah	;842f   RESTORE53000:
	defb 089h,00dh,079h,084h	;8434   GOTO1090
	defb 000h	;8438
l1030_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1040:
	defw l1040_fin,1040		;8439   1040
	defb 08ch,00eh,0f0h,0d2h,03ah	;843d   RESTORE54000:
	defb 089h,00dh,079h,084h	;8442   GOTO1090
	defb 000h	;8446
l1040_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1050:
	defw l1050_fin,1050		;8447   1050
	defb 08ch,00eh,0d8h,0d6h,03ah	;844b   RESTORE55000:
	defb 089h,00dh,079h,084h	;8450   GOTO1090
	defb 000h	;8454
l1050_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1060:
	defw l1060_fin,1060		;8455   1060
	defb 08ch,00eh,0c0h,0dah,03ah	;8459   RESTORE56000:
	defb 089h,00dh,079h,084h	;845e   GOTO1090
	defb 000h	;8462
l1060_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1070:
	defw l1070_fin,1070		;8463   1070
	defb 08ch,00eh,0a8h,0deh,03ah	;8467   RESTORE57000:
	defb 089h,00dh,079h,084h	;846c   GOTO1090
	defb 000h	;8470
l1070_fin:
; Busca los datos segun cuantas casillas haya: de 3 a 8. N es siempre una menos
l1080:
	defw l1080_fin,1080		;8471   1080
	defb 08ch,00eh,090h,0e2h	;8475   RESTORE58000
	defb 000h	;8479
l1080_fin:
; Que casilla da cada direccion de la palanca, sin boton y con el
l1090:
	defw l1090_fin,1090		;847a   1090
	defb 082h,020h,049h,0efh,011h,020h,0d9h,012h,03ah	;847e   FOR I=0 TO1:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,019h,03ah	;8487   FOR J=0 TO 8:
	defb 087h,020h,04bh,053h,028h,049h,02ch,04ah,029h,03ah	;8491   READ KS(I,J):
	defb 083h,03ah	;849b   NEXT:
	defb 083h	;849d   NEXT
	defb 000h	;849e
l1090_fin:
; Donde va la mano de cada casilla
l1100:
	defw l1100_fin,1100		;849f   1100
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;84a3   FOR I=0 TO N:
	defb 087h,020h,050h,058h,028h,049h,029h,02ch,050h,059h,028h,049h,029h,03ah	;84ad   READ PX(I),PY(I):
	defb 083h	;84bb   NEXT
	defb 000h	;84bc
l1100_fin:
; Donde se pinta cada casilla
l1110:
	defw l1110_fin,1110		;84bd   1110
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;84c1   FOR I=0 TO N:
	defb 087h,020h,053h,058h,028h,049h,029h,02ch,053h,059h,028h,049h,029h,03ah	;84cb   READ SX(I),SY(I):
	defb 083h	;84d9   NEXT
	defb 000h	;84da
l1110_fin:
; El color, el caracter y la nota de cada una
l1120:
	defw l1120_fin,1120		;84db   1120
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;84df   FOR I=0 TO N:
	defb 087h,020h,053h,043h,028h,049h,029h,03ah	;84e9   READ SC(I):
	defb 087h,020h,057h,024h,03ah	;84f1   READ W$:
	defb 053h,043h,024h,028h,049h,029h,0efh,0ffh,096h,028h,0ffh,094h,028h,022h,026h,068h,022h,0f1h,057h,024h,029h,029h,03ah	;84f6   SC$(I)=CHR$(VAL("&h"+W$)):
	defb 087h,020h,053h,04dh,024h,028h,049h,029h,03ah	;850d   READ SM$(I):
	defb 083h	;8516   NEXT
	defb 000h	;8517
l1120_fin:
; Que direcciones se encienden en el dibujo de la palanca
l1130:
	defw l1130_fin,1130		;8518   1130
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;851c   FOR I=0 TO 1:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,014h,03ah	;8526   FOR J=0 TO 3:
	defb 087h,020h,04dh,054h,028h,049h,02ch,04ah,029h,03ah	;8530   READ MT(I,J):
	defb 083h,03ah	;853a   NEXT:
	defb 083h	;853c   NEXT
	defb 000h	;853d
l1130_fin:
; Los marcadores a cero
l1135:
	defw l1135_fin,1135		;853e   1135
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,04eh,03ah	;8542   FOR I=1 TO PN:
	defb 054h,04eh,028h,049h,029h,0efh,011h,03ah	;854d   TN(I)=0:
	defb 083h	;8555   NEXT
	defb 000h	;8556
l1135_fin:
; A jugar
l1140:
	defw l1140_fin,1140		;8557   1140
	defb 08dh,020h,00dh,0b4h,095h,03ah	;855b   GOSUB 20000:
	defb 03ah,08fh,0e6h,070h,06ch,061h,079h	;8561   'play
	defb 000h	;8568
l1140_fin:
; La clasificacion
l1150:
	defw l1150_fin,1150		;8569   1150
	defb 08dh,020h,00dh,0a6h,0a1h,03ah	;856d   GOSUB 30000:
	defb 03ah,08fh,0e6h,065h,06eh,064h,069h,06eh,067h	;8573   'ending
	defb 000h	;857c
l1150_fin:
; "RETURN para jugar otra vez con los mismos jugadores y casillas; otra tecla, no"
l1160:
	defw l1160_fin,1160		;857d   1160
	defb 0d8h,018h,02ch,00fh,014h,03ah	;8581   LOCATE7,20:
	defb 091h,022h,048h,069h,074h,020h,043h,052h,020h,06bh,065h,079h,020h,074h,06fh,020h,073h,074h,061h,072h,074h,022h,03bh,03ah	;8587   PRINT"Hit CR key to start";:
	defb 0d8h,020h,014h,02ch,00fh,015h,03ah	;859f   LOCATE 3,21:
	defb 091h,022h,077h,069h,074h,068h,020h,073h,061h,06dh,065h,020h,070h,06ch,061h,079h,065h,072h,073h,020h,026h,020h,073h,065h	;85a6   PRINT"with same players & sells";:
	defb 06ch,06ch,073h,022h,03bh,03ah	;85be
	defb 0d8h,020h,019h,02ch,00fh,016h,03ah	;85c4   LOCATE 8,22:
	defb 091h,022h,04fh,074h,068h,065h,077h,069h,073h,065h,020h,061h,06eh,079h,020h,06bh,065h,079h,022h,03bh	;85cb   PRINT"Othewise any key";
	defb 000h	;85df
l1160_fin:
; Se come las teclas que hubiera pendientes
l1165:
	defw l1165_fin,1165		;85e0   1165
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0ffh,03ah	;85e4   FOR I=1 TO 255:
	defb 057h,024h,0efh,0ech,03ah	;85ef   W$=INKEY$:
	defb 083h	;85f4   NEXT
	defb 000h	;85f5
l1165_fin:
; Espera un rato a que se pulse algo
l1170:
	defw l1170_fin,1170		;85f6   1170
	defb 057h,0efh,011h,03ah	;85fa   W=0:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,088h,013h	;85fe   FOR I=1 TO 5000
	defb 000h	;8609
l1170_fin:
; Espera un rato a que se pulse algo
l1180:
	defw l1180_fin,1180		;860a   1180
	defb 057h,024h,0efh,0ech,03ah	;860e   W$=INKEY$:
	defb 08bh,020h,057h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8613   IF W$=CHR$(13) THEN
	defb 020h,057h,0efh,0f2h,012h	;8620    W=-1
	defb 000h	;8625
l1180_fin:
; Espera un rato a que se pulse algo
l1185:
	defw l1185_fin,1185		;8626   1185
	defb 08bh,020h,057h,024h,0f0h,0eeh,022h,022h,020h,0dah	;862a   IF W$<>"" THEN
	defb 020h,049h,0efh,01ch,020h,04eh	;8634    I=20000
	defb 000h	;863a
l1185_fin:
; Espera un rato a que se pulse algo
l1190:
	defw l1190_fin,1190		;863b   1190
	defb 083h	;863f   NEXT
	defb 000h	;8640
l1190_fin:
; RETURN: otra partida igual. Si no, a la portada
l1200:
	defw l1200_fin,1200		;8641   1200
	defb 08bh,020h,057h,020h,0dah	;8645   IF W THEN
	defb 020h,00dh,006h,084h,020h	;864a    1020 
	defb 03ah,0a1h,020h,00dh,0ech,083h	;864f   ELSE 1010
	defb 000h	;8655
l1200_fin:

; ===== LA PORTADA Y LAS PREGUNTAS =====

portada_y_preguntas:
; Letrero del autor: demostracion
l10000:
	defw l10000_fin,10000		;8656   10000
	defb 03ah,08fh,0e6h,02dh,02dh,064h,065h,06dh,06fh,02dh,02dh	;865a   '--demo--
	defb 000h	;8665
l10000_fin:
; La portada. W dice si alguien ha pulsado
l10010:
	defw l10010_fin,10010		;8666   10010
	defb 08dh,020h,00dh,0deh,089h,03ah	;866a   GOSUB 11000:
	defb 03ah,08fh,0e6h,074h,069h,074h,06ch,065h	;8670   'title
	defb 000h	;8678
l10010_fin:
; La portada. W dice si alguien ha pulsado
l10020:
	defw l10020_fin,10020		;8679   10020
	defb 08bh,020h,057h,020h,0dah	;867d   IF W THEN
	defb 020h,00dh,0dch,086h	;8682    10100
	defb 000h	;8686
l10020_fin:
; Las instrucciones
l10030:
	defw l10030_fin,10030		;8687   10030
	defb 08dh,020h,00dh,05eh,08ch,03ah	;868b   GOSUB 12000:
	defb 03ah,08fh,0e6h,069h,06eh,073h,074h,072h,061h,063h,074h,069h,06fh,06eh	;8691   'instraction
	defb 000h	;869f
l10030_fin:
; Las instrucciones
l10040:
	defw l10040_fin,10040		;86a0   10040
	defb 08bh,020h,057h,020h,0dah	;86a4   IF W THEN
	defb 020h,00dh,0dch,086h	;86a9    10100
	defb 000h	;86ad
l10040_fin:
; Una partida de muestra
l10050:
	defw l10050_fin,10050		;86ae   10050
	defb 08dh,020h,00dh,00eh,090h,03ah	;86b2   GOSUB 13000:
	defb 03ah,08fh,0e6h,064h,065h,06dh,06fh,020h,070h,06ch,061h,079h	;86b8   'demo play
	defb 000h	;86c4
l10050_fin:
; Una partida de muestra
l10060:
	defw l10060_fin,10060		;86c5   10060
	defb 08bh,020h,057h,020h,0dah	;86c9   IF W THEN
	defb 020h,00dh,0dch,086h	;86ce    10100
	defb 000h	;86d2
l10060_fin:
; Y vuelta a empezar, hasta que se pulse
l10070:
	defw l10070_fin,10070		;86d3   10070
	defb 089h,020h,00dh,065h,086h	;86d7   GOTO 10010
	defb 000h	;86dc
l10070_fin:
; Letrero del autor: pedir el nombre
l10100:
	defw l10100_fin,10100		;86dd   10100
	defb 03ah,08fh,0e6h,067h,065h,074h,020h,06eh,061h,06dh,065h,02eh,02eh	;86e1   'get name..
	defb 000h	;86ee
l10100_fin:
; Se come las teclas pendientes
l10105:
	defw l10105_fin,10105		;86ef   10105
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;86f3   FOR I=1 TO 200:
	defb 057h,024h,0efh,0ech,03ah	;86fe   W$=INKEY$:
	defb 083h	;8703   NEXT
	defb 000h	;8704
l10105_fin:
; Pantalla limpia y el titulo
l10110:
	defw l10110_fin,10110		;8705   10110
	defb 0bdh,00fh,00fh,02ch,012h,02ch,00fh,00ch,03ah	;8709   COLOR15,1,12:
	defb 0c5h,012h,03ah	;8712   SCREEN1:
	defb 0a0h,00fh,020h	;8715   WIDTH32
	defb 000h	;8718
l10110_fin:
; Pantalla limpia y el titulo
l10120:
	defw l10120_fin,10120		;8719   10120
	defb 0d8h,020h,018h,02ch,011h,03ah	;871d   LOCATE 7,0:
	defb 091h,022h,02dh,02dh,02dh,020h,054h,068h,065h,020h,042h,052h,041h,049h,04eh,020h,02dh,02dh,02dh,022h,03bh	;8723   PRINT"--- The BRAIN ---";
	defb 000h	;8738
l10120_fin:
; "¿Cuantas casillas?" (3-8). Escribe "sells" por "cells"
l10130:
	defw l10130_fin,10130		;8739   10130
	defb 0d8h,013h,02ch,014h,03ah	;873d   LOCATE2,3:
	defb 091h,022h,048h,06fh,077h,020h,06dh,061h,06eh,079h,020h,073h,065h,06ch,06ch,073h,020h,064h,06fh,020h,079h,06fh,075h,020h	;8742   PRINT"How many sells do you try?";:
	defb 074h,072h,079h,03fh,022h,03bh,03ah	;875a
	defb 0d8h,017h,02ch,015h,03ah	;8761   LOCATE6,4:
	defb 057h,024h,0efh,022h,022h,03ah	;8766   W$="":
	defb 085h,020h,022h,028h,033h,02dh,038h,029h,022h,03bh,057h,024h	;876c   INPUT "(3-8)";W$
	defb 000h	;8778
l10130_fin:
; Sin escribir nada, 4
l10140:
	defw l10140_fin,10140		;8779   10140
	defb 08bh,020h,057h,024h,0efh,022h,022h,020h,0dah	;877d   IF W$="" THEN
	defb 020h,057h,024h,0efh,022h,034h,022h	;8786    W$="4"
	defb 000h	;878d
l10140_fin:
; Fuera de 3 a 8, lo pregunta otra vez
l10150:
	defw l10150_fin,10150		;878e   10150
	defb 04eh,0efh,0ffh,094h,028h,057h,024h,029h,03ah	;8792   N=VAL(W$):
	defb 08bh,020h,04eh,0f0h,014h,020h,0f7h,020h,04eh,0eeh,019h,020h,0dah	;879b   IF N<3 OR N>8 THEN
	defb 020h,00dh,038h,087h	;87a8    10130
	defb 000h	;87ac
l10150_fin:
; Lo escribe bien puesto
l10155:
	defw l10155_fin,10155		;87ad   10155
	defb 0d8h,020h,00fh,00bh,02ch,015h,03ah	;87b1   LOCATE 11,4:
	defb 091h,04eh,03bh,0ffh,099h,028h,00fh,00ah,029h,03bh	;87b8   PRINTN;SPACE$(10);
	defb 000h	;87c2
l10155_fin:
; "¿Cuantos jugadores?" (1-6)
l10160:
	defw l10160_fin,10160		;87c3   10160
	defb 0d8h,013h,02ch,017h,03ah	;87c7   LOCATE2,6:
	defb 091h,022h,048h,06fh,077h,020h,06dh,061h,06eh,079h,020h,070h,06ch,061h,079h,065h,072h,073h,028h,031h,02dh,036h,029h,022h	;87cc   PRINT"How many players(1-6)";:
	defb 03bh,03ah	;87e4
	defb 057h,024h,0efh,022h,022h,03ah	;87e6   W$="":
	defb 057h,024h,0efh,022h,022h,03ah	;87ec   W$="":
	defb 085h,020h,057h,024h	;87f2   INPUT W$
	defb 000h	;87f6
l10160_fin:
; Sin escribir nada, uno
l10170:
	defw l10170_fin,10170		;87f7   10170
	defb 08bh,020h,057h,024h,0efh,022h,022h,020h,0dah	;87fb   IF W$="" THEN
	defb 020h,057h,024h,0efh,022h,031h,022h	;8804    W$="1"
	defb 000h	;880b
l10170_fin:
; Fuera de 1 a 6, lo pregunta otra vez
l10180:
	defw l10180_fin,10180		;880c   10180
	defb 050h,04eh,0efh,0ffh,094h,028h,057h,024h,029h,03ah	;8810   PN=VAL(W$):
	defb 08bh,020h,050h,04eh,0f0h,012h,020h,0f7h,020h,050h,04eh,0eeh,017h,020h,0dah	;881a   IF PN<1 OR PN>6 THEN
	defb 020h,00dh,0c2h,087h	;8829    10160
	defb 000h	;882d
l10180_fin:
; Lo escribe bien puesto
l10185:
	defw l10185_fin,10185		;882e   10185
	defb 0d8h,020h,00fh,017h,02ch,017h,03ah	;8832   LOCATE 23,6:
	defb 091h,050h,04eh,03bh,0ffh,099h,028h,00fh,00ah,029h,03bh	;8839   PRINTPN;SPACE$(10);
	defb 000h	;8844
l10185_fin:
; "Escribe los nombres, de hasta 5 letras"
l10190:
	defw l10190_fin,10190		;8845   10190
	defb 0d8h,020h,013h,02ch,019h,03ah	;8849   LOCATE 2,8:
	defb 091h,022h,049h,06eh,070h,075h,074h,020h,06eh,061h,06dh,065h,073h,020h,077h,069h,074h,068h,069h,06eh,020h,035h,020h,06ch	;884f   PRINT"Input names within 5 letters.";
	defb 065h,074h,074h,065h,072h,073h,02eh,022h,03bh	;8867
	defb 000h	;8870
l10190_fin:
; El de cada jugador
l10200:
	defw l10200_fin,10200		;8871   10200
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,04eh	;8875   FOR I=1 TO PN
	defb 000h	;887f
l10200_fin:
; El de cada jugador
l10210:
	defw l10210_fin,10210		;8880   10210
	defb 0d8h,020h,014h,02ch,049h,0f3h,013h,0f1h,019h,03ah	;8884   LOCATE 3,I*2+8:
	defb 091h,020h,0e4h,020h,022h,050h,06ch,061h,079h,065h,072h,023h,023h,03ah,022h,03bh,049h,03bh,03ah	;888e   PRINT USING "Player##:";I;:
	defb 057h,024h,0efh,022h,022h,03ah	;88a1   W$="":
	defb 085h,020h,057h,024h	;88a7   INPUT W$
	defb 000h	;88ab
l10210_fin:
; Sin escribir nada, "Man" y su numero
l10220:
	defw l10220_fin,10220		;88ac   10220
	defb 08bh,020h,057h,024h,0efh,022h,022h,020h,0dah	;88b0   IF W$="" THEN
	defb 020h,057h,024h,0efh,022h,04dh,061h,06eh,022h,0f1h,0ffh,093h,028h,049h,029h	;88b9    W$="Man"+STR$(I)
	defb 000h	;88c8
l10220_fin:
; Se queda con cinco letras
l10230:
	defw l10230_fin,10230		;88c9   10230
	defb 04eh,04dh,024h,028h,049h,029h,0efh,0ffh,081h,028h,057h,024h,02ch,016h,029h,03ah	;88cd   NM$(I)=LEFT$(W$,5):
	defb 0d8h,00fh,00ch,02ch,049h,0f3h,013h,0f1h,019h,03ah	;88dd   LOCATE12,I*2+8:
	defb 091h,020h,04eh,04dh,024h,028h,049h,029h,03bh,0ffh,099h,028h,00fh,014h,029h,03bh	;88e7   PRINT NM$(I);SPACE$(20);
	defb 000h	;88f7
l10230_fin:
; El siguiente
l10240:
	defw l10240_fin,10240		;88f8   10240
	defb 083h	;88fc   NEXT
	defb 000h	;88fd
l10240_fin:
; A partir de aqui, N es una menos
l10250:
	defw l10250_fin,10250		;88fe   10250
	defb 04eh,0efh,04eh,0f2h,012h	;8902   N=N-1
	defb 000h	;8907
l10250_fin:
; Con tres o cuatro casillas no pregunta. SD no se pone nunca: seria para saltarse la pregunta
l10260:
	defw l10260_fin,10260		;8908   10260
	defb 08bh,020h,053h,044h,0efh,012h,020h,0f7h,020h,04eh,0f0h,015h,020h,0dah	;890c   IF SD=1 OR N<4 THEN
	defb 020h,00dh,0d8h,089h	;891a    10320
	defb 000h	;891e
l10260_fin:
; "¿Usar las teclas de numeros?"
l10270:
	defw l10270_fin,10270		;891f   10270
	defb 0d8h,020h,013h,02ch,00fh,016h,03ah	;8923   LOCATE 2,22:
	defb 091h,020h,022h,055h,073h,065h,020h,06eh,075h,06dh,065h,072h,069h,063h,061h,06ch,020h,06bh,065h,079h,03fh,020h,028h,079h	;892a   PRINT "Use numerical key? (y/n)";:
	defb 02fh,06eh,029h,022h,03bh,03ah	;8942
	defb 057h,024h,0efh,085h,024h,028h,012h,029h	;8948   W$=INPUT$(1)
	defb 000h	;8950
l10270_fin:
; "¿Usar las teclas de numeros?"
l10280:
	defw l10280_fin,10280		;8951   10280
	defb 08bh,020h,057h,024h,0efh,022h,079h,022h,020h,0f7h,020h,057h,024h,0efh,022h,059h,022h,020h,0dah	;8955   IF W$="y" OR W$="Y" THEN
	defb 020h,050h,044h,0efh,013h,03ah	;8968    PD=2:
	defb 089h,020h,00dh,0a5h,089h	;896e   GOTO 10300
	defb 000h	;8973
l10280_fin:
; "¿Usar las teclas de numeros?"
l10290:
	defw l10290_fin,10290		;8974   10290
	defb 08bh,020h,057h,024h,0efh,022h,06eh,022h,020h,0f7h,020h,057h,024h,0efh,022h,04eh,022h,020h,0f7h,020h,057h,024h,0efh,0ffh	;8978   IF W$="n" OR W$="N" OR W$=CHR$(13) THEN
	defb 096h,028h,00fh,00dh,029h,020h,0dah	;8990
	defb 020h,00dh,0a5h,089h	;8997    10300
	defb 000h	;899b
l10290_fin:
; Otra tecla: lo pregunta otra vez
l10295:
	defw l10295_fin,10295		;899c   10295
	defb 089h,020h,00dh,01eh,089h	;89a0   GOTO 10270
	defb 000h	;89a5
l10295_fin:
; Escribe la respuesta
l10300:
	defw l10300_fin,10300		;89a6   10300
	defb 0d8h,020h,00fh,01ah,02ch,00fh,016h,03ah	;89aa   LOCATE 26,22:
	defb 08bh,020h,050h,044h,0efh,013h,020h,0dah	;89b2   IF PD=2 THEN
	defb 020h,057h,024h,0efh,022h,059h,065h,073h,022h,020h	;89ba    W$="Yes" 
	defb 03ah,0a1h,020h,057h,024h,0efh,022h,04eh,06fh,022h	;89c4   ELSE W$="No"
	defb 000h	;89ce
l10300_fin:
; Escribe la respuesta
l10310:
	defw l10310_fin,10310		;89cf   10310
	defb 091h,020h,057h,024h,03bh	;89d3   PRINT W$;
	defb 000h	;89d8
l10310_fin:
; Preguntas hechas
l10320:
	defw l10320_fin,10320		;89d9   10320
	defb 08eh	;89dd   RETURN
	defb 000h	;89de
l10320_fin:

; ===== LA PORTADA =====

portada:
; Letrero del autor: el titulo
l11000:
	defw l11000_fin,11000		;89df   11000
	defb 03ah,08fh,0e6h,02dh,02dh,074h,069h,074h,06ch,065h,02dh,02dh	;89e3   '--title--
	defb 000h	;89ef
l11000_fin:
; Pantalla de graficos, azul
l11010:
	defw l11010_fin,11010		;89f0   11010
	defb 08ch,00eh,040h,09ch,03ah	;89f4   RESTORE40000:
	defb 0bdh,00fh,00fh,02ch,015h,02ch,018h,03ah	;89f9   COLOR15,4,7:
	defb 0c5h,013h,02ch,013h,02ch,011h,03ah	;8a01   SCREEN2,2,0:
	defb 09fh,03ah	;8a08   CLS:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h	;8a0a   OPEN"GRP:"AS#1
	defb 000h	;8a15
l11010_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11020:
	defw l11020_fin,11020		;8a16   11020
	defb 0bdh,020h,014h	;8a1a   COLOR 3
	defb 000h	;8a1d
l11020_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11030:
	defw l11030_fin,11030		;8a1e   11030
	defb 082h,020h,059h,0efh,00fh,00ah,020h,0d9h,020h,00fh,027h	;8a22   FOR Y=10 TO 39
	defb 000h	;8a2d
l11030_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11040:
	defw l11040_fin,11040		;8a2e   11040
	defb 0beh,022h,043h,033h,042h,04dh,038h,030h,02ch,03dh,059h,03bh,022h,03ah	;8a32   DRAW"C3BM80,=Y;":
	defb 052h,046h,0efh,0f2h,012h,03ah	;8a40   RF=-1:
	defb 08dh,00dh,043h,095h	;8a46   GOSUB19000
	defb 000h	;8a4a
l11040_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11050:
	defw l11050_fin,11050		;8a4b   11050
	defb 087h,020h,057h,03ah	;8a4f   READ W:
	defb 08bh,020h,057h,0efh,011h,020h,0dah	;8a53   IF W=0 THEN
	defb 020h,00dh,08fh,08ah	;8a5a    11080
	defb 000h	;8a5e
l11050_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11060:
	defw l11060_fin,11060		;8a5f   11060
	defb 08bh,020h,052h,046h,020h,0dah	;8a63   IF RF THEN
	defb 020h,0beh,022h,052h,03dh,057h,03bh,022h,020h	;8a69    DRAW"R=W;" 
	defb 03ah,0a1h,020h,0beh,022h,042h,052h,03dh,057h,03bh,022h	;8a72   ELSE DRAW"BR=W;"
	defb 000h	;8a7d
l11060_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11070:
	defw l11070_fin,11070		;8a7e   11070
	defb 052h,046h,0efh,0e0h,028h,052h,046h,029h,03ah	;8a82   RF=NOT(RF):
	defb 089h,00dh,04ah,08ah	;8a8b   GOTO11050
	defb 000h	;8a8f
l11070_fin:
; "THE", verde: 30 renglones hechos de rayas. Los datos dicen cuanto pintar y cuanto saltar, por turnos. Se pinta el fondo, y las letras quedan huecas
l11080:
	defw l11080_fin,11080		;8a90   11080
	defb 083h	;8a94   NEXT
	defb 000h	;8a95
l11080_fin:
; "BRAIN", rojo: 55 renglones, igual
l11090:
	defw l11090_fin,11090		;8a96   11090
	defb 0bdh,020h,01ah	;8a9a   COLOR 9
	defb 000h	;8a9d
l11090_fin:
; "BRAIN", rojo: 55 renglones, igual
l11100:
	defw l11100_fin,11100		;8a9e   11100
	defb 082h,020h,059h,0efh,00fh,02dh,020h,0d9h,020h,00fh,063h	;8aa2   FOR Y=45 TO 99
	defb 000h	;8aad
l11100_fin:
; "BRAIN", rojo: 55 renglones, igual
l11110:
	defw l11110_fin,11110		;8aae   11110
	defb 0beh,022h,043h,039h,042h,04dh,030h,02ch,03dh,059h,03bh,022h,03ah	;8ab2   DRAW"C9BM0,=Y;":
	defb 052h,046h,0efh,0f2h,012h,03ah	;8abf   RF=-1:
	defb 08dh,00dh,043h,095h	;8ac5   GOSUB19000
	defb 000h	;8ac9
l11110_fin:
; "BRAIN", rojo: 55 renglones, igual
l11120:
	defw l11120_fin,11120		;8aca   11120
	defb 087h,020h,057h,03ah	;8ace   READ W:
	defb 08bh,020h,057h,0efh,011h,020h,0dah	;8ad2   IF W=0 THEN
	defb 020h,00dh,010h,08bh	;8ad9    11150
	defb 000h	;8add
l11120_fin:
; "BRAIN", rojo: 55 renglones, igual
l11130:
	defw l11130_fin,11130		;8ade   11130
	defb 08bh,020h,052h,046h,020h,0dah	;8ae2   IF RF THEN
	defb 020h,0beh,022h,043h,039h,052h,03dh,057h,03bh,022h,020h	;8ae8    DRAW"C9R=W;" 
	defb 03ah,0a1h,020h,0beh,022h,042h,052h,03dh,057h,03bh,022h	;8af3   ELSE DRAW"BR=W;"
	defb 000h	;8afe
l11130_fin:
; "BRAIN", rojo: 55 renglones, igual
l11140:
	defw l11140_fin,11140		;8aff   11140
	defb 052h,046h,0efh,0e0h,028h,052h,046h,029h,03ah	;8b03   RF=NOT(RF):
	defb 089h,00dh,0c9h,08ah	;8b0c   GOTO11120
	defb 000h	;8b10
l11140_fin:
; "BRAIN", rojo: 55 renglones, igual
l11150:
	defw l11150_fin,11150		;8b11   11150
	defb 083h	;8b15   NEXT
	defb 000h	;8b16
l11150_fin:
; "Desafia el limite de tu memoria", letra a letra y apretadas a seis puntos
l11170:
	defw l11170_fin,11170		;8b17   11170
	defb 057h,024h,0efh,022h,043h,068h,061h,06ch,06ch,065h,06eh,067h,065h,020h,074h,068h,065h,020h,06ch,069h,06dh,069h,074h,020h	;8b1b   W$="Challenge the limit of your memory":
	defb 06fh,066h,020h,079h,06fh,075h,072h,020h,06dh,065h,06dh,06fh,072h,079h,022h,03ah	;8b33
	defb 0bdh,020h,012h	;8b43   COLOR 1
	defb 000h	;8b46
l11170_fin:
; "Desafia el limite de tu memoria", letra a letra y apretadas a seis puntos
l11180:
	defw l11180_fin,11180		;8b47   11180
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,057h,024h,029h	;8b4b   FOR I=1 TO LEN(W$)
	defb 000h	;8b59
l11180_fin:
; "Desafia el limite de tu memoria", letra a letra y apretadas a seis puntos
l11190:
	defw l11190_fin,11190		;8b5a   11190
	defb 0c2h,028h,00fh,018h,0f1h,017h,0f3h,049h,02ch,00fh,066h,029h,02ch,015h,03ah	;8b5e   PSET(24+6*I,102),4:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,057h,024h,02ch,049h,02ch,012h,029h,03bh	;8b6d   PRINT#1,MID$(W$,I,1);
	defb 000h	;8b7c
l11190_fin:
; "Desafia el limite de tu memoria", letra a letra y apretadas a seis puntos
l11200:
	defw l11200_fin,11200		;8b7d   11200
	defb 083h	;8b81   NEXT
	defb 000h	;8b82
l11200_fin:
; El copyright
l11210:
	defw l11210_fin,11210		;8b83   11210
	defb 057h,024h,0efh,022h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,028h,043h,029h,020h,031h,039h,038h,033h,020h,041h	;8b87   W$="Copyright (C) 1983 ASCII"
	defb 053h,043h,049h,049h,022h	;8b9f
	defb 000h	;8ba4
l11210_fin:
; El copyright
l11220:
	defw l11220_fin,11220		;8ba5   11220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,057h,024h,029h	;8ba9   FOR I=1 TO LEN(W$)
	defb 000h	;8bb7
l11220_fin:
; El copyright
l11230:
	defw l11230_fin,11230		;8bb8   11230
	defb 0c2h,028h,00fh,02dh,0f1h,017h,0f3h,049h,02ch,00fh,082h,029h,02ch,015h,03ah	;8bbc   PSET(45+6*I,130),4:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,057h,024h,02ch,049h,02ch,012h,029h,03bh	;8bcb   PRINT#1,MID$(W$,I,1);
	defb 000h	;8bda
l11230_fin:
; El copyright
l11240:
	defw l11240_fin,11240		;8bdb   11240
	defb 083h	;8bdf   NEXT
	defb 000h	;8be0
l11240_fin:
; "Pulsa espacio para empezar", a cinco puntos
l11241:
	defw l11241_fin,11241		;8be1   11241
	defb 057h,024h,0efh,022h,048h,069h,074h,020h,073h,070h,061h,063h,065h,020h,074h,06fh,020h,073h,074h,061h,072h,074h,022h	;8be5   W$="Hit space to start"
	defb 000h	;8bfc
l11241_fin:
; "Pulsa espacio para empezar", a cinco puntos
l11242:
	defw l11242_fin,11242		;8bfd   11242
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,0ffh,092h,028h,057h,024h,029h	;8c01   FOR I=1 TO LEN(W$)
	defb 000h	;8c0f
l11242_fin:
; "Pulsa espacio para empezar", a cinco puntos
l11243:
	defw l11243_fin,11243		;8c10   11243
	defb 0c2h,028h,00fh,04ah,0f1h,016h,0f3h,049h,02ch,00fh,0a0h,029h,02ch,015h,03ah	;8c14   PSET(74+5*I,160),4:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,057h,024h,02ch,049h,02ch,012h,029h,03bh	;8c23   PRINT#1,MID$(W$,I,1);
	defb 000h	;8c32
l11243_fin:
; "Pulsa espacio para empezar", a cinco puntos
l11244:
	defw l11244_fin,11244		;8c33   11244
	defb 083h	;8c37   NEXT
	defb 000h	;8c38
l11244_fin:
; Se queda un rato, mirando el boton
l11250:
	defw l11250_fin,11250		;8c39   11250
	defb 0b4h,020h,023h,012h,03ah	;8c3d   CLOSE #1:
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,01ch,0dch,005h,03ah	;8c42   FOR J=1 TO 1500:
	defb 08dh,00dh,043h,095h,03ah	;8c4e   GOSUB19000:
	defb 083h,03ah	;8c53   NEXT:
	defb 057h,0efh,011h	;8c55   W=0
	defb 000h	;8c58
l11250_fin:
; Nadie ha pulsado
l11260:
	defw l11260_fin,11260		;8c59   11260
	defb 08eh	;8c5d   RETURN
	defb 000h	;8c5e
l11260_fin:

; ===== LAS INSTRUCCIONES =====

instrucciones:
; Letrero del autor: instrucciones
l12000:
	defw l12000_fin,12000		;8c5f   12000
	defb 03ah,08fh,0e6h,02dh,02dh,069h,06eh,073h,074h,072h,075h,063h,074h,069h,06fh,06eh,02dh,02dh	;8c63   '--instruction--
	defb 000h	;8c75
l12000_fin:
; Pantalla de textos, verde
l12010:
	defw l12010_fin,12010		;8c76   12010
	defb 0bdh,020h,00fh,00fh,02ch,014h,02ch,014h,03ah	;8c7a   COLOR 15,3,3:
	defb 0c5h,012h,03ah	;8c83   SCREEN1:
	defb 0a0h,00fh,01eh,03ah	;8c86   WIDTH30:
	defb 09fh	;8c8a   CLS
	defb 000h	;8c8b
l12010_fin:
; Pone en rojo los caracteres 32 a 39: el $ y el & hacen de adorno
l12015:
	defw l12015_fin,12015		;8c8c   12015
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,015h,02ch,00ch,080h,000h	;8c90   VPOKE BASE(6)+4,&H80
	defb 000h	;8c9c
l12015_fin:
; El titulo
l12020:
	defw l12020_fin,12020		;8c9d   12020
	defb 0d8h,020h,019h,02ch,012h,03ah	;8ca1   LOCATE 8,1:
	defb 091h,022h,024h,020h,054h,068h,065h,020h,042h,052h,041h,049h,04eh,020h,024h,022h	;8ca7   PRINT"$ The BRAIN $"
	defb 000h	;8cb7
l12020_fin:
; De que va: recordar las casillas que se encienden y repetirlas en el mismo orden
l12030:
	defw l12030_fin,12030		;8cb8   12030
	defb 0d8h,020h,014h,02ch,014h,03ah	;8cbc   LOCATE 3,3:
	defb 091h,022h,042h,052h,041h,049h,04eh,0eah,020h,0ebh,096h,08fh,0e0h,0beh,0d9h,086h,020h,095h,0eeh,0deh,094h,0e3h,095h,097h	;8cc2   PRINT"BRAINは ひかったセルを おほ゛えておき,":
	defb 02ch,022h,03ah	;8cda
	defb 091h,03ah	;8cdd   PRINT:
	defb 091h,022h,020h,0ebh,096h,08fh,0e0h,020h,09ch,0deh,08dh,0fdh,0eah,0deh,0fdh,0e6h,020h,0beh,0d9h,0e6h,095h,093h,09ch,0deh	;8cdf   PRINT" ひかった し゛ゅんは゛んに セルにおうし゛た キーを"
	defb 0e0h,020h,0b7h,0b0h,086h,022h	;8cf7
	defb 000h	;8cfd
l12030_fin:
; De que va: recordar las casillas que se encienden y repetirlas en el mismo orden
l12040:
	defw l12040_fin,12040		;8cfe   12040
	defb 091h,03ah	;8d02   PRINT:
	defb 091h,022h,020h,095h,09ch,0e3h,0f5h,098h,020h,0b9h,0deh,0b0h,0d1h,0e3h,0deh,09dh,02eh,022h	;8d04   PRINT" おしてゆく ケ゛ームて゛す."
	defb 000h	;8d16
l12040_fin:
; Como se usa el joystick
l12050:
	defw l12050_fin,12050		;8d17   12050
	defb 0d8h,020h,014h,02ch,00fh,00ah,03ah	;8d1b   LOCATE 3,10:
	defb 091h,022h,026h,026h,0bch,0deh,0aeh,0b2h,0a5h,0bdh,0c3h,0a8h,0afh,0b8h,0e9h,020h,0e2h,096h,092h,096h,0e0h,022h,03ah	;8d22   PRINT"&&シ゛ョイ・スティックの つかいかた":
	defb 091h	;8d39   PRINT
	defb 000h	;8d3a
l12050_fin:
; Como se usa el joystick
l12060:
	defw l12060_fin,12060		;8d3b   12060
	defb 091h,022h,020h,093h,094h,0e9h,034h,0e2h,0e9h,0beh,0d9h,0eah,020h,09fh,0e9h,0eeh,093h,09ah,093h,0e6h,020h,0bdh,0c3h,0a8h	;8d3f   PRINT" うえの4つのセルは そのほうこうに スティクをおすと にゅうりょく て゛きます。 したの 1~4つのセルは ホ゛タンをおしなか゛ら たおすと にゅうりょく て゛きます。":
	defb 0b8h,086h,095h,09dh,0e4h,020h,0e6h,08dh,093h,0f8h,08eh,098h,020h,0e3h,0deh,097h,0efh,09dh,0a1h,020h,09ch,0e0h,0e9h,020h	;8d57
	defb 031h,07eh,034h,0e2h,0e9h,0beh,0d9h,0eah,020h,0ceh,0deh,0c0h,0ddh,086h,095h,09ch,0e5h,096h,0deh,0f7h,020h,0e0h,095h,09dh	;8d6f
	defb 0e4h,020h,0e6h,08dh,093h,0f8h,08eh,098h,020h,0e3h,0deh,097h,0efh,09dh,0a1h,022h,03ah	;8d87
	defb 091h	;8d98   PRINT
	defb 000h	;8d99
l12060_fin:
; Como se usa el teclado
l12070:
	defw l12070_fin,12070		;8d9a   12070
	defb 091h,022h,020h,020h,020h,026h,026h,0b7h,0b0h,0ceh,0deh,0b0h,0c4h,0deh,0e9h,020h,0e2h,096h,092h,096h,0e0h,022h,03ah	;8d9e   PRINT"   &&キーホ゛ート゛の つかいかた":
	defb 091h	;8db5   PRINT
	defb 000h	;8db6
l12070_fin:
; Como se usa el teclado
l12080:
	defw l12080_fin,12080		;8db7   12080
	defb 091h,022h,020h,0b6h,0b0h,0bfh,0d9h,0b7h,0b0h,0e4h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,0e2h,096h,08fh,0e3h,0a4h,0bdh	;8dbb   PRINT" カーソルキーとスヘ゜ースキーをつかって、スティックと おなし゛ように にゅうりょく します。 セルか゛4っいし゛ょう あるときは 1~8のキーをつかっても にゅうりょく て゛きます。"
	defb 0c3h,0a8h,0afh,0b8h,0e4h,020h,095h,0e5h,09ch,0deh,0f6h,093h,0e6h,020h,0e6h,08dh,093h,0f8h,08eh,098h,020h,09ch,0efh,09dh	;8dd3
	defb 0a1h,020h,0beh,0d9h,096h,0deh,034h,08fh,092h,09ch,0deh,08eh,093h,020h,091h,0f9h,0e4h,097h,0eah,020h,031h,07eh,038h,0e9h	;8deb
	defb 0b7h,0b0h,086h,0e2h,096h,08fh,0e3h,0f3h,020h,0e6h,08dh,093h,0f8h,08eh,098h,020h,0e3h,0deh,097h,0efh,09dh,0a1h,022h	;8e03
	defb 000h	;8e1a
l12080_fin:
; "Pulsa el espacio o el boton"
l12090:
	defw l12090_fin,12090		;8e1b   12090
	defb 0d8h,020h,017h,02ch,00fh,017h,03ah	;8e1f   LOCATE 6,23:
	defb 091h,022h,050h,075h,073h,068h,020h,073h,070h,061h,063h,065h,020h,06fh,072h,020h,062h,075h,074h,074h,061h,06eh,022h,03bh	;8e26   PRINT"Push space or buttan";
	defb 000h	;8e3e
l12090_fin:
; Un rato para leerlo
l12100:
	defw l12100_fin,12100		;8e3f   12100
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0ach,00dh,03ah	;8e43   FOR I=1 TO 3500:
	defb 08dh,00dh,043h,095h,03ah	;8e4f   GOSUB19000:
	defb 083h	;8e54   NEXT
	defb 000h	;8e55
l12100_fin:
; Borra la parte de abajo
l12110:
	defw l12110_fin,12110		;8e56   12110
	defb 0d8h,020h,011h,02ch,00fh,00ah,03ah	;8e5a   LOCATE 0,10:
	defb 082h,059h,0efh,00fh,00ah,0d9h,00fh,016h,03ah	;8e61   FORY=10TO22:
	defb 091h,0ffh,099h,028h,00fh,01eh,029h,03bh,03ah	;8e6a   PRINTSPACE$(30);:
	defb 083h	;8e73   NEXT
	defb 000h	;8e74
l12110_fin:
; Un jugador: las casillas nuevas las elige el MSX
l12120:
	defw l12120_fin,12120		;8e75   12120
	defb 0d8h,020h,013h,02ch,00fh,00ah,03ah	;8e79   LOCATE 2,10:
	defb 091h,022h,026h,026h,0ebh,0e4h,0f8h,0e3h,0deh,020h,091h,09fh,0ech,0deh,0e4h,097h,022h,03ah	;8e80   PRINT"&&ひとりて゛ あそふ゛とき":
	defb 091h	;8e92   PRINT
	defb 000h	;8e93
l12120_fin:
; Un jugador: las casillas nuevas las elige el MSX
l12130:
	defw l12130_fin,12130		;8e94   12130
	defb 091h,022h,020h,091h,0e0h,0f7h,09ch,092h,0beh,0d9h,0eah,020h,0bah,0ddh,0cbh,0dfh,0adh,0b0h,0c0h,096h,0deh,020h,097h,0f2h	;8e98   PRINT" あたらしいセルは コンヒ゜ュータか゛ きめます。":
	defb 0efh,09dh,0a1h,022h,03ah	;8eb0
	defb 091h	;8eb5   PRINT
	defb 000h	;8eb6
l12130_fin:
; Dos o mas: las pone el que acierta
l12140:
	defw l12140_fin,12140		;8eb7   12140
	defb 091h,022h,020h,020h,020h,026h,026h,0ech,0e0h,0f8h,092h,09ch,0deh,08eh,093h,0e3h,0deh,020h,091h,09fh,0ech,0deh,0e4h,097h	;8ebb   PRINT"   &&ふたりいし゛ょうて゛ あそふ゛とき":
	defb 022h,03ah	;8ed3
	defb 091h	;8ed5   PRINT
	defb 000h	;8ed6
l12140_fin:
; Dos o mas: las pone el que acierta
l12150:
	defw l12150_fin,12150		;8ed7   12150
	defb 091h,022h,020h,09bh,092h,09ch,08eh,0e9h,0beh,0d9h,0eah,020h,0bah,0ddh,0cbh,0dfh,0adh,0b0h,0c0h,096h,0deh,097h,0f2h,0efh	;8edb   PRINT" さいしょのセルは コンヒ゜ュータか゛きめます。 つき゛からは しし゛にしたか゛って フ゜レイしたひとか゛ 1つのセルをついかして くた゛さい。 まちか゛えると そのひとは フ゜レイて゛きなく なります。"
	defb 09dh,0a1h,020h,0e2h,097h,0deh,096h,0f7h,0eah,020h,09ch,09ch,0deh,0e6h,09ch,0e0h,096h,0deh,08fh,0e3h,020h,0cch,0dfh,0dah	;8ef3
	defb 0b2h,09ch,0e0h,0ebh,0e4h,096h,0deh,020h,031h,0e2h,0e9h,0beh,0d9h,086h,0e2h,092h,096h,09ch,0e3h,020h,098h,0e0h,0deh,09bh	;8f0b
	defb 092h,0a1h,020h,0efh,0e1h,096h,0deh,094h,0f9h,0e4h,020h,09fh,0e9h,0ebh,0e4h,0eah,020h,0cch,0dfh,0dah,0b2h,0e3h,0deh,097h	;8f23
	defb 0e5h,098h,020h,0e5h,0f8h,0efh,09dh,0a1h,022h	;8f3b
	defb 000h	;8f44
l12150_fin:
; Un rato para leerlo
l12160:
	defw l12160_fin,12160		;8f45   12160
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0ach,00dh,03ah	;8f49   FOR I=1 TO 3500:
	defb 08dh,00dh,043h,095h,03ah	;8f55   GOSUB19000:
	defb 083h	;8f5a   NEXT
	defb 000h	;8f5b
l12160_fin:
; Borra la parte de abajo
l12170:
	defw l12170_fin,12170		;8f5c   12170
	defb 0d8h,020h,011h,02ch,00fh,00ah,03ah	;8f60   LOCATE 0,10:
	defb 082h,059h,0efh,00fh,00ah,0d9h,00fh,016h,03ah	;8f67   FORY=10TO22:
	defb 091h,0ffh,099h,028h,00fh,01eh,029h,03bh,03ah	;8f70   PRINTSPACE$(30);:
	defb 083h	;8f79   NEXT
	defb 000h	;8f7a
l12170_fin:
; Los puntos: cada acierto da tantos como casillas
l12180:
	defw l12180_fin,12180		;8f7b   12180
	defb 0d8h,020h,013h,02ch,00fh,00ah,03ah	;8f7f   LOCATE 2,10:
	defb 091h,022h,026h,026h,0e4h,098h,0e3h,0fdh,022h,03ah	;8f86   PRINT"&&とくてん":
	defb 091h	;8f90   PRINT
	defb 000h	;8f91
l12180_fin:
; Los puntos: cada acierto da tantos como casillas
l12190:
	defw l12190_fin,12190		;8f92   12190
	defb 091h,022h,020h,0e0h,0e0h,0deh,09ch,092h,0b7h,0b0h,086h,020h,095h,09dh,0e0h,0ebh,0deh,0e6h,020h,0beh,0d9h,0e9h,096h,09dh	;8f96   PRINT" たた゛しいキーを おすたひ゛に セルのかす゛に おうし゛たとくてんか゛ あたえられます。":
	defb 0deh,0e6h,020h,095h,093h,09ch,0deh,0e0h,0e4h,098h,0e3h,0fdh,096h,0deh,020h,091h,0e0h,094h,0f7h,0fah,0efh,09dh,0a1h,022h	;8fae
	defb 03ah	;8fc6
	defb 091h	;8fc7   PRINT
	defb 000h	;8fc8
l12190_fin:
; "Pon a prueba tu memoria"
l12200:
	defw l12200_fin,12200		;8fc9   12200
	defb 091h,022h,020h,0e3h,0eah,020h,091h,0e5h,0e0h,0e9h,020h,097h,095h,098h,0f8h,08eh,098h,086h,020h,0e0h,0f2h,09ch,0e3h,0f0h	;8fcd   PRINT" ては あなたの きおくりょくを ためしてみてくた゛さい。"
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;8fe5
	defb 000h	;8fed
l12200_fin:
; Un rato para leerlo
l12210:
	defw l12210_fin,12210		;8fee   12210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0ach,00dh,03ah	;8ff2   FOR I=1 TO 3500:
	defb 08dh,00dh,043h,095h,03ah	;8ffe   GOSUB19000:
	defb 083h	;9003   NEXT
	defb 000h	;9004
l12210_fin:
; Nadie ha pulsado
l12220:
	defw l12220_fin,12220		;9005   12220
	defb 057h,0efh,011h,03ah	;9009   W=0:
	defb 08eh	;900d   RETURN
	defb 000h	;900e
l12220_fin:

; ===== LA PARTIDA DE MUESTRA =====

muestra:
; Letrero del autor: partida de muestra
l13000:
	defw l13000_fin,13000		;900f   13000
	defb 03ah,08fh,0e6h,02dh,02dh,064h,065h,06dh,06fh,020h,070h,06ch,061h,079h,02dh,02dh	;9013   '--demo play--
	defb 000h	;9023
l13000_fin:
; De 3 a 8 casillas, al azar, y un jugador que se llama "Demo"
l13010:
	defw l13010_fin,13010		;9024   13010
	defb 04eh,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,029h,0f1h,013h,03ah	;9028   N=INT(RND(1)*6)+2:
	defb 050h,04eh,0efh,012h,03ah	;9038   PN=1:
	defb 04eh,04dh,024h,028h,012h,029h,0efh,022h,044h,065h,06dh,06fh,022h,03ah	;903d   NM$(1)="Demo":
	defb 054h,04eh,028h,012h,029h,0efh,011h	;904b   TN(1)=0
	defb 000h	;9052
l13010_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13020:
	defw l13020_fin,13020		;9053   13020
	defb 095h,020h,04eh,0f2h,012h,020h,089h,020h,00dh,076h,090h,02ch,00dh,084h,090h,02ch,00dh,092h,090h,02ch,00dh,0a0h,090h,02ch	;9057   ON N-1 GOTO 13030,13040,13050,13060,13070,13080
	defb 00dh,0aeh,090h,02ch,00dh,0bch,090h	;906f
	defb 000h	;9076
l13020_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13030:
	defw l13030_fin,13030		;9077   13030
	defb 08ch,00eh,008h,0cfh,03ah	;907b   RESTORE53000:
	defb 089h,00dh,0c5h,090h	;9080   GOTO13090
	defb 000h	;9084
l13030_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13040:
	defw l13040_fin,13040		;9085   13040
	defb 08ch,00eh,0f0h,0d2h,03ah	;9089   RESTORE54000:
	defb 089h,00dh,0c5h,090h	;908e   GOTO13090
	defb 000h	;9092
l13040_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13050:
	defw l13050_fin,13050		;9093   13050
	defb 08ch,00eh,0d8h,0d6h,03ah	;9097   RESTORE55000:
	defb 089h,00dh,0c5h,090h	;909c   GOTO13090
	defb 000h	;90a0
l13050_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13060:
	defw l13060_fin,13060		;90a1   13060
	defb 08ch,00eh,0c0h,0dah,03ah	;90a5   RESTORE56000:
	defb 089h,00dh,0c5h,090h	;90aa   GOTO13090
	defb 000h	;90ae
l13060_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13070:
	defw l13070_fin,13070		;90af   13070
	defb 08ch,00eh,0a8h,0deh,03ah	;90b3   RESTORE57000:
	defb 089h,00dh,0c5h,090h	;90b8   GOTO13090
	defb 000h	;90bc
l13070_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13080:
	defw l13080_fin,13080		;90bd   13080
	defb 08ch,00eh,090h,0e2h	;90c1   RESTORE58000
	defb 000h	;90c5
l13080_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13090:
	defw l13090_fin,13090		;90c6   13090
	defb 082h,020h,049h,0efh,011h,020h,0d9h,012h,03ah	;90ca   FOR I=0 TO1:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,019h,03ah	;90d3   FOR J=0 TO 8:
	defb 087h,020h,04bh,053h,028h,049h,02ch,04ah,029h,03ah	;90dd   READ KS(I,J):
	defb 083h,03ah	;90e7   NEXT:
	defb 08dh,00dh,043h,095h,03ah	;90e9   GOSUB19000:
	defb 083h	;90ee   NEXT
	defb 000h	;90ef
l13090_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13100:
	defw l13100_fin,13100		;90f0   13100
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;90f4   FOR I=0 TO N:
	defb 087h,020h,050h,058h,028h,049h,029h,02ch,050h,059h,028h,049h,029h,03ah	;90fe   READ PX(I),PY(I):
	defb 083h	;910c   NEXT
	defb 000h	;910d
l13100_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13110:
	defw l13110_fin,13110		;910e   13110
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;9112   FOR I=0 TO N:
	defb 087h,020h,053h,058h,028h,049h,029h,02ch,053h,059h,028h,049h,029h,03ah	;911c   READ SX(I),SY(I):
	defb 083h	;912a   NEXT
	defb 000h	;912b
l13110_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13120:
	defw l13120_fin,13120		;912c   13120
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;9130   FOR I=0 TO N:
	defb 087h,020h,053h,043h,028h,049h,029h,03ah	;913a   READ SC(I):
	defb 087h,020h,057h,024h,03ah	;9142   READ W$:
	defb 053h,043h,024h,028h,049h,029h,0efh,0ffh,096h,028h,0ffh,094h,028h,022h,026h,068h,022h,0f1h,057h,024h,029h,029h,03ah	;9147   SC$(I)=CHR$(VAL("&h"+W$)):
	defb 087h,020h,053h,04dh,024h,028h,049h,029h,03ah	;915e   READ SM$(I):
	defb 083h	;9167   NEXT
	defb 000h	;9168
l13120_fin:
; Los datos de esas casillas, como en la linea 1020, pero mirando el boton
l13130:
	defw l13130_fin,13130		;9169   13130
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;916d   FOR I=0 TO 1:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,014h,03ah	;9177   FOR J=0 TO 3:
	defb 087h,020h,04dh,054h,028h,049h,02ch,04ah,029h,03ah	;9181   READ MT(I,J):
	defb 083h,03ah	;918b   NEXT:
	defb 08dh,00dh,043h,095h,03ah	;918d   GOSUB19000:
	defb 083h	;9192   NEXT
	defb 000h	;9193
l13130_fin:
; Empieza con cinco pasos ya hechos
l13150:
	defw l13150_fin,13150		;9194   13150
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h,03ah	;9198   FOR I=1 TO 5:
	defb 053h,051h,028h,049h,029h,0efh,0deh,052h,028h,04eh,029h,03ah	;91a2   SQ(I)=FNR(N):
	defb 08dh,020h,00dh,043h,095h,03ah	;91ae   GOSUB 19000:
	defb 083h,03ah	;91b4   NEXT:
	defb 04eh,04eh,0efh,016h,03ah	;91b6   NN=5:
	defb 050h,044h,0efh,011h	;91bb   PD=0
	defb 000h	;91bf
l13150_fin:
; La pantalla, y deprisa
l13160:
	defw l13160_fin,13160		;91c0   13160
	defb 08dh,020h,00dh,0dfh,098h,03ah	;91c4   GOSUB 21000:
	defb 054h,04dh,024h,0efh,022h,038h,030h,022h,03ah	;91ca   TM$="80":
	defb 04ch,024h,0efh,022h,038h,022h,03ah	;91d3   L$="8":
	defb 0c1h,022h,056h,034h,022h	;91da   PLAY"V4"
	defb 000h	;91df
l13160_fin:
; "Pulsa espacio para empezar"
l13165:
	defw l13165_fin,13165		;91e0   13165
	defb 0d8h,020h,012h,02ch,00fh,017h,03ah	;91e4   LOCATE 1,23:
	defb 091h,022h,048h,069h,074h,020h,073h,070h,061h,063h,065h,020h,074h,06fh,020h,073h,074h,061h,072h,074h,022h,03bh	;91eb   PRINT"Hit space to start";
	defb 000h	;9201
l13165_fin:
; Ensena la secuencia
l13170:
	defw l13170_fin,13170		;9202   13170
	defb 08dh,020h,00dh,08bh,09ah,03ah	;9206   GOSUB 22000:
	defb 08dh,020h,00dh,043h,095h	;920c   GOSUB 19000
	defb 000h	;9211
l13170_fin:
; "Demo, responde"
l13175:
	defw l13175_fin,13175		;9212   13175
	defb 0d8h,00fh,014h,02ch,00fh,00bh,03ah	;9216   LOCATE20,11:
	defb 091h,022h,044h,065h,06dh,06fh,022h,03bh,03ah	;921d   PRINT"Demo";:
	defb 0d8h,020h,00fh,014h,02ch,00fh,00bh,03ah	;9226   LOCATE 20,11:
	defb 091h,022h,049h,06eh,070h,075h,074h,020h,061h,06eh,073h,022h,03bh,03ah	;922e   PRINT"Input ans";:
	defb 000h	;923c
l13175_fin:
; Una espera
l13177:
	defw l13177_fin,13177		;923d   13177
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;9241   FOR J=1 TO 500:
	defb 08dh,00dh,043h,095h,03ah	;924d   GOSUB19000:
	defb 083h	;9252   NEXT
	defb 000h	;9253
l13177_fin:
; Los dibujos de las manos que senalan
l13180:
	defw l13180_fin,13180		;9254   13180
	defb 082h,020h,049h,0efh,013h,020h,0d9h,020h,014h,03ah	;9258   FOR I=2 TO 3:
	defb 0c7h,024h,028h,049h,029h,0efh,053h,050h,024h,028h,049h,029h,03ah	;9262   SPRITE$(I)=SP$(I):
	defb 083h	;926f   NEXT
	defb 000h	;9270
l13180_fin:
; Paso a paso
l13190:
	defw l13190_fin,13190		;9271   13190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,04eh,04eh	;9275   FOR I=1 TO NN
	defb 000h	;927f
l13190_fin:
; Paso a paso
l13200:
	defw l13200_fin,13200		;9280   13200
	defb 08dh,020h,00dh,043h,095h	;9284   GOSUB 19000
	defb 000h	;9289
l13200_fin:
; Que casilla toca y donde esta
l13210:
	defw l13210_fin,13210		;928a   13210
	defb 053h,0efh,053h,051h,028h,049h,029h,03ah	;928e   S=SQ(I):
	defb 058h,0efh,050h,058h,028h,053h,029h,03ah	;9296   X=PX(S):
	defb 059h,0efh,050h,059h,028h,053h,029h	;929e   Y=PY(S)
	defb 000h	;92a5
l13210_fin:
; Las de abajo van con el boton apretado: lo ensena en el dibujo
l13215:
	defw l13215_fin,13215		;92a6   13215
	defb 08bh,020h,053h,0eeh,014h,020h,0dah	;92aa   IF S>3 THEN
	defb 020h,053h,054h,0efh,012h,03ah	;92b1    ST=1:
	defb 08dh,020h,00dh,088h,0a0h	;92b7   GOSUB 25000
	defb 000h	;92bc
l13215_fin:
; La mano que senala, debajo o encima de la casilla
l13220:
	defw l13220_fin,13220		;92bd   13220
	defb 08bh,020h,053h,0f0h,015h,020h,0dah	;92c1   IF S<4 THEN
	defb 020h,059h,0efh,059h,0f1h,00fh,012h,03ah	;92c8    Y=Y+18:
	defb 053h,050h,0efh,013h,020h	;92d0   SP=2 
	defb 03ah,0a1h,020h,059h,0efh,059h,0f2h,00fh,012h,03ah	;92d5   ELSE Y=Y-18:
	defb 053h,050h,0efh,014h	;92df   SP=3
	defb 000h	;92e3
l13220_fin:
; La dibuja
l13230:
	defw l13230_fin,13230		;92e4   13230
	defb 0b3h,020h,0c7h,020h,00fh,00ah,02ch,028h,058h,02ch,059h,029h,02ch,016h,02ch,053h,050h	;92e8   PUT SPRITE 10,(X,Y),5,SP
	defb 000h	;92f9
l13230_fin:
; Enciende la casilla: la mano se invierte y cambian los colores
l13240:
	defw l13240_fin,13240		;92fa   13240
	defb 0b3h,020h,0c7h,020h,053h,02ch,02ch,053h,043h,028h,053h,029h,02ch,012h	;92fe   PUT SPRITE S,,SC(S),1
	defb 000h	;930c
l13240_fin:
; Enciende la casilla: la mano se invierte y cambian los colores
l13245:
	defw l13245_fin,13245		;930d   13245
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,0ffh,095h,028h,053h,043h,024h,028h,053h,029h,029h,0fch,019h,02ch,00ch,0e1h,000h	;9311   VPOKE BASE(6)+ASC(SC$(S))\8,&HE1
	defb 000h	;9328
l13245_fin:
; Su nota, y espera a que acabe
l13250:
	defw l13250_fin,13250		;9329   13250
	defb 057h,024h,0efh,022h,054h,031h,030h,030h,022h,0f1h,053h,04dh,024h,028h,053h,029h,03ah	;932d   W$="T100"+SM$(S):
	defb 0c1h,020h,057h,024h	;933e   PLAY W$
	defb 000h	;9342
l13250_fin:
; Su nota, y espera a que acabe
l13260:
	defw l13260_fin,13260		;9343   13260
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;9347   IF PLAY(0) THEN
	defb 020h,08dh,020h,00dh,043h,095h,03ah	;934f    GOSUB 19000:
	defb 089h,020h,00dh,042h,093h	;9356   GOTO 13260
	defb 000h	;935b
l13260_fin:
; La apaga
l13265:
	defw l13265_fin,13265		;935c   13265
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,0ffh,095h,028h,053h,043h,024h,028h,053h,029h,029h,0fch,019h,02ch,053h,043h,028h,053h	;9360   VPOKE BASE(6)+ASC(SC$(S))\8,SC(S)*16+1
	defb 029h,0f3h,00fh,010h,0f1h,012h	;9378
	defb 000h	;937e
l13265_fin:
; La mano, como antes, y quita la que senala
l13270:
	defw l13270_fin,13270		;937f   13270
	defb 0b3h,020h,0c7h,020h,053h,02ch,02ch,012h,02ch,011h,03ah	;9383   PUT SPRITE S,,1,0:
	defb 0b3h,020h,0c7h,020h,00fh,00ah,02ch,028h,011h,02ch,00fh,0cfh,029h,02ch,011h	;938e   PUT SPRITE 10,(0,207),0
	defb 000h	;939d
l13270_fin:
; Los puntos
l13272:
	defw l13272_fin,13272		;939e   13272
	defb 054h,04eh,028h,012h,029h,0efh,054h,04eh,028h,012h,029h,0f1h,04eh,0f2h,028h,04eh,0eeh,014h,029h,03ah	;93a2   TN(1)=TN(1)+N-(N>3):
	defb 0d8h,020h,00fh,01dh,02ch,00fh,011h,03ah	;93b6   LOCATE 29,17:
	defb 091h,0e4h,022h,023h,023h,023h,022h,03bh,054h,04eh,028h,012h,029h,03bh	;93be   PRINTUSING"###";TN(1);
	defb 000h	;93cc
l13272_fin:
; Suelta el boton
l13275:
	defw l13275_fin,13275		;93cd   13275
	defb 08bh,020h,053h,0eeh,014h,020h,0dah	;93d1   IF S>3 THEN
	defb 020h,053h,054h,0efh,011h,03ah	;93d8    ST=0:
	defb 08dh,020h,00dh,088h,0a0h	;93de   GOSUB 25000
	defb 000h	;93e3
l13275_fin:
; El paso siguiente
l13280:
	defw l13280_fin,13280		;93e4   13280
	defb 083h	;93e8   NEXT
	defb 000h	;93e9
l13280_fin:
; Una espera
l13285:
	defw l13285_fin,13285		;93ea   13285
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;93ee   FOR J=1 TO 400:
	defb 08dh,020h,00dh,043h,095h,03ah	;93fa   GOSUB 19000:
	defb 083h	;9400   NEXT
	defb 000h	;9401
l13285_fin:
; Un paso mas
l13290:
	defw l13290_fin,13290		;9402   13290
	defb 04eh,04eh,0efh,04eh,04eh,0f1h,012h,03ah	;9406   NN=NN+1:
	defb 053h,051h,028h,04eh,04eh,029h,0efh,0deh,052h,028h,04eh,029h	;940e   SQ(NN)=FNR(N)
	defb 000h	;941a
l13290_fin:
; Hasta llegar a diez
l13300:
	defw l13300_fin,13300		;941b   13300
	defb 08bh,020h,04eh,04eh,0f0h,00fh,00ah,020h,0dah	;941f   IF NN<10 THEN
	defb 020h,00dh,001h,092h	;9428    13170
	defb 000h	;942c
l13300_fin:
; Nadie ha pulsado
l13310:
	defw l13310_fin,13310		;942d   13310
	defb 057h,0efh,011h,03ah	;9431   W=0:
	defb 08eh	;9435   RETURN
	defb 000h	;9436
l13310_fin:

; ===== LOS CARACTERES =====

carga_caracteres:
; Letrero del autor: caracteres
l18000:
	defw l18000_fin,18000		;9437   18000
	defb 03ah,08fh,0e6h,02dh,02dh,073h,065h,074h,020h,070h,063h,067h,02dh,02dh	;943b   '--set pcg--
	defb 000h	;9449
l18000_fin:
; Los dibujos, en las lineas 50000
l18010:
	defw l18010_fin,18010		;944a   18010
	defb 08ch,00eh,050h,0c3h	;944e   RESTORE50000
	defb 000h	;9452
l18010_fin:
; Los dibujos, en las lineas 50000
l18100:
	defw l18100_fin,18100		;9453   18100
	defb 041h,0efh,0c9h,028h,018h,029h	;9457   A=BASE(7)
	defb 000h	;945d
l18100_fin:
; Ocho parejas: un caracter lleno y el numero de la casilla, calado
l18110:
	defw l18110_fin,18110		;945e   18110
	defb 082h,020h,049h,0efh,00ch,0c0h,000h,020h,0d9h,020h,00ch,0f8h,000h,020h,0dch,020h,019h,03ah	;9462   FOR I=&HC0 TO &HF8 STEP 8:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,018h	;9474   FOR J=0 TO 7
	defb 000h	;947d
l18110_fin:
; Ocho parejas: un caracter lleno y el numero de la casilla, calado
l18111:
	defw l18111_fin,18111		;947e   18111
	defb 0c6h,020h,041h,0f1h,049h,0f3h,019h,0f1h,04ah,02ch,00ch,0ffh,000h,03ah	;9482   VPOKE A+I*8+J,&HFF:
	defb 087h,020h,044h,024h,03ah	;9490   READ D$:
	defb 044h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,029h,03ah	;9495   D=VAL("&H"+D$):
	defb 0c6h,020h,041h,0f1h,028h,049h,0f1h,012h,029h,0f3h,019h,0f1h,04ah,02ch,044h	;94a3   VPOKE A+(I+1)*8+J,D
	defb 000h	;94b2
l18111_fin:
; Ocho parejas: un caracter lleno y el numero de la casilla, calado
l18112:
	defw l18112_fin,18112		;94b3   18112
	defb 083h,03ah	;94b7   NEXT:
	defb 083h	;94b9   NEXT
	defb 000h	;94ba
l18112_fin:
; Los 32 del dibujo de la palanca, la flecha y las dos marcas del marcador
l18131:
	defw l18131_fin,18131		;94bb   18131
	defb 082h,020h,049h,0efh,00ch,0a0h,000h,020h,0d9h,020h,00ch,0bfh,000h,03ah	;94bf   FOR I=&HA0 TO &HBF:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,018h	;94cd   FOR J=0 TO 7
	defb 000h	;94d6
l18131_fin:
; Los 32 del dibujo de la palanca, la flecha y las dos marcas del marcador
l18132:
	defw l18132_fin,18132		;94d7   18132
	defb 087h,020h,044h,024h,03ah	;94db   READ D$:
	defb 044h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,029h,03ah	;94e0   D=VAL("&H"+D$):
	defb 0c6h,020h,041h,0f1h,049h,0f3h,019h,0f1h,04ah,02ch,044h	;94ee   VPOKE A+I*8+J,D
	defb 000h	;94f9
l18132_fin:
; Los 32 del dibujo de la palanca, la flecha y las dos marcas del marcador
l18133:
	defw l18133_fin,18133		;94fa   18133
	defb 083h,03ah	;94fe   NEXT:
	defb 083h	;9500   NEXT
	defb 000h	;9501
l18133_fin:
; Los colores de esos caracteres, de ocho en ocho
l18140:
	defw l18140_fin,18140		;9502   18140
	defb 041h,0efh,0c9h,028h,017h,029h	;9506   A=BASE(6)
	defb 000h	;950c
l18140_fin:
; Los colores de esos caracteres, de ocho en ocho
l18150:
	defw l18150_fin,18150		;950d   18150
	defb 082h,020h,049h,0efh,00fh,014h,020h,0d9h,020h,00fh,01fh,03ah	;9511   FOR I=20 TO 31:
	defb 087h,020h,044h,024h,03ah	;951d   READ D$:
	defb 044h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h,0f1h,022h,031h,022h,029h,03ah	;9522   D=VAL("&H"+D$+"1"):
	defb 0c6h,020h,041h,0f1h,049h,02ch,044h,03ah	;9534   VPOKE A+I,D:
	defb 083h	;953c   NEXT
	defb 000h	;953d
l18150_fin:
; Listo
l18160:
	defw l18160_fin,18160		;953e   18160
	defb 08eh	;9542   RETURN
	defb 000h	;9543
l18160_fin:

; ===== ¿HAN PULSADO? =====

mira_si_empieza:
; Letrero del autor: mirar si se empieza
l19000:
	defw l19000_fin,19000		;9544   19000
	defb 03ah,08fh,0e6h,02dh,02dh,063h,068h,065h,063h,06bh,020h,073h,074h,061h,072h,074h,02dh,02dh	;9548   '--check start--
	defb 000h	;955a
l19000_fin:
; El espacio: se juega con el teclado
l19010:
	defw l19010_fin,19010		;955b   19010
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;955f   IF STRIG(0) THEN
	defb 020h,050h,044h,0efh,011h,03ah	;9568    PD=0:
	defb 08eh,020h,00dh,092h,095h	;956e   RETURN 19030
	defb 000h	;9573
l19010_fin:
; El boton del joystick 1: con el joystick
l19015:
	defw l19015_fin,19015		;9574   19015
	defb 08bh,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9578   IF STRIG(1) THEN
	defb 020h,050h,044h,0efh,012h,03ah	;9581    PD=1:
	defb 08eh,020h,00dh,092h,095h	;9587   RETURN 19030
	defb 000h	;958c
l19015_fin:
; Nada
l19020:
	defw l19020_fin,19020		;958d   19020
	defb 08eh	;9591   RETURN
	defb 000h	;9592
l19020_fin:
; Se llega con RETURN 19030, que olvida de donde venia
l19030:
	defw l19030_fin,19030		;9593   19030
	defb 057h,0efh,0f2h,012h,03ah	;9597   W=-1:
	defb 0b4h	;959c   CLOSE
	defb 000h	;959d
l19030_fin:
; Asi que este RETURN sale de la portada, las instrucciones o la muestra enteras
l19040:
	defw l19040_fin,19040		;959e   19040
	defb 08eh,03ah	;95a2   RETURN:
	defb 03ah,08fh,0e6h,066h,072h,06fh,06dh,020h,064h,065h,06dh,06fh,020h,073h,075h,062h	;95a4   'from demo sub
	defb 000h	;95b4
l19040_fin:

; ===== JUGAR =====

juega:
; Letrero del autor: jugar
l20000:
	defw l20000_fin,20000		;95b5   20000
	defb 03ah,08fh,0e6h,02dh,02dh,070h,06ch,061h,079h,02dh,02dh	;95b9   '--play--
	defb 000h	;95c4
l20000_fin:
; Con uno no hay nada que sortear
l20001:
	defw l20001_fin,20001		;95c5   20001
	defb 08bh,020h,050h,04eh,0efh,012h,020h,0dah	;95c9   IF PN=1 THEN
	defb 020h,00dh,035h,096h	;95d1    20010
	defb 000h	;95d5
l20001_fin:
; Cambia de sitio dos jugadores cinco veces: el orden sale a suertes
l20002:
	defw l20002_fin,20002		;95d6   20002
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;95da   FOR I=1 TO 5
	defb 000h	;95e3
l20002_fin:
; Cambia de sitio dos jugadores cinco veces: el orden sale a suertes
l20003:
	defw l20003_fin,20003		;95e4   20003
	defb 057h,031h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,050h,04eh,029h,0f1h,012h,03ah	;95e8   W1=INT(RND(1)*PN)+1:
	defb 057h,032h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,050h,04eh,029h,0f1h,012h,03ah	;95fa   W2=INT(RND(1)*PN)+1:
	defb 08bh,020h,057h,031h,0efh,057h,032h,020h,0dah	;960c   IF W1=W2 THEN
	defb 020h,00dh,0e3h,095h	;9615    20003
	defb 000h	;9619
l20003_fin:
; Cambia de sitio dos jugadores cinco veces: el orden sale a suertes
l20004:
	defw l20004_fin,20004		;961a   20004
	defb 0a4h,020h,04eh,04dh,024h,028h,057h,031h,029h,02ch,04eh,04dh,024h,028h,057h,032h,029h	;961e   SWAP NM$(W1),NM$(W2)
	defb 000h	;962f
l20004_fin:
; Cambia de sitio dos jugadores cinco veces: el orden sale a suertes
l20005:
	defw l20005_fin,20005		;9630   20005
	defb 083h	;9634   NEXT
	defb 000h	;9635
l20005_fin:
; La pantalla
l20010:
	defw l20010_fin,20010		;9636   20010
	defb 08dh,020h,00dh,0dfh,098h,03ah	;963a   GOSUB 21000:
	defb 03ah,08fh,0e6h,070h,075h,074h	;9640   'put
	defb 000h	;9646
l20010_fin:
; Empieza despacio: tempo 50
l20020:
	defw l20020_fin,20020		;9647   20020
	defb 04eh,04eh,0efh,011h,03ah	;964b   NN=0:
	defb 054h,04dh,024h,0efh,022h,035h,030h,022h,03ah	;9650   TM$="50":
	defb 04ch,024h,0efh,022h,038h,022h,03ah	;9659   L$="8":
	defb 0c1h,022h,056h,038h,022h,03ah	;9660   PLAY"V8":
	defb 050h,0efh,012h	;9666   P=1
	defb 000h	;9669
l20020_fin:
; ¿Varios?
l20030:
	defw l20030_fin,20030		;966a   20030
	defb 08bh,020h,050h,04eh,0eeh,012h,020h,0dah	;966e   IF PN>1 THEN
	defb 020h,00dh,0dch,096h	;9676    20100
	defb 000h	;967a
l20030_fin:
; Uno solo: un paso mas, al azar
l20040:
	defw l20040_fin,20040		;967b   20040
	defb 03ah,08fh,0e6h,06fh,06eh,065h	;967f   'one
	defb 000h	;9685
l20040_fin:
; Uno solo: un paso mas, al azar
l20050:
	defw l20050_fin,20050		;9686   20050
	defb 04eh,04eh,0efh,04eh,04eh,0f1h,012h,03ah	;968a   NN=NN+1:
	defb 053h,051h,028h,04eh,04eh,029h,0efh,0deh,052h,028h,04eh,029h	;9692   SQ(NN)=FNR(N)
	defb 000h	;969e
l20050_fin:
; Ensena la secuencia
l20060:
	defw l20060_fin,20060		;969f   20060
	defb 08dh,00dh,08bh,09ah,03ah	;96a3   GOSUB22000:
	defb 03ah,08fh,0e6h,064h,069h,073h,070h,020h,061h,06eh,073h	;96a8   'disp ans
	defb 000h	;96b3
l20060_fin:
; y la pide
l20070:
	defw l20070_fin,20070		;96b4   20070
	defb 08dh,00dh,04bh,09ch,03ah	;96b8   GOSUB23000:
	defb 03ah,08fh,0e6h,067h,065h,074h,020h,061h,06eh,073h	;96bd   'get ans
	defb 000h	;96c7
l20070_fin:
; Bien: otro paso
l20080:
	defw l20080_fin,20080		;96c8   20080
	defb 08bh,020h,052h,049h,020h,0dah	;96cc   IF RI THEN
	defb 020h,00dh,085h,096h	;96d2    20050
	defb 000h	;96d6
l20080_fin:
; Mal: se acabo
l20090:
	defw l20090_fin,20090		;96d7   20090
	defb 08eh	;96db   RETURN
	defb 000h	;96dc
l20090_fin:
; Letrero del autor: varios
l20100:
	defw l20100_fin,20100		;96dd   20100
	defb 03ah,08fh,0e6h,073h,06fh,06dh,065h	;96e1   'some
	defb 000h	;96e8
l20100_fin:
; Aun no ha jugado nadie
l20105:
	defw l20105_fin,20105		;96e9   20105
	defb 050h,0efh,011h,03ah	;96ed   P=0:
	defb 052h,052h,0efh,011h	;96f1   RR=0
	defb 000h	;96f5
l20105_fin:
; El primer paso, al azar. PL, quien esta eliminado
l20110:
	defw l20110_fin,20110		;96f6   20110
	defb 04eh,04eh,0efh,012h,03ah	;96fa   NN=1:
	defb 053h,051h,028h,04eh,04eh,029h,0efh,0deh,052h,028h,04eh,029h,03ah	;96ff   SQ(NN)=FNR(N):
	defb 086h,020h,050h,04ch,028h,050h,04eh,029h,03ah	;970c   DIM PL(PN):
	defb 04ch,0efh,050h,04eh	;9715   L=PN
	defb 000h	;9719
l20110_fin:
; Ensena la secuencia
l20120:
	defw l20120_fin,20120		;971a   20120
	defb 08dh,00dh,08bh,09ah,03ah	;971e   GOSUB22000:
	defb 03ah,08fh,0e6h,064h,069h,073h,070h,020h,061h,06eh,073h	;9723   'disp ans
	defb 000h	;972e
l20120_fin:
; Le toca al siguiente
l20130:
	defw l20130_fin,20130		;972f   20130
	defb 050h,0efh,050h,0f1h,012h,03ah	;9733   P=P+1:
	defb 08bh,020h,050h,0eeh,050h,04eh,020h,0dah	;9739   IF P>PN THEN
	defb 020h,050h,0efh,012h	;9741    P=1
	defb 000h	;9745
l20130_fin:
; que no este eliminado
l20132:
	defw l20132_fin,20132		;9746   20132
	defb 08bh,020h,050h,04ch,028h,050h,029h,020h,0dah	;974a   IF PL(P) THEN
	defb 020h,00dh,02eh,097h	;9753    20130
	defb 000h	;9757
l20132_fin:
; La flecha y su nombre
l20135:
	defw l20135_fin,20135		;9758   20135
	defb 0d8h,00fh,014h,02ch,050h,0f1h,00fh,010h,03ah	;975c   LOCATE20,P+16:
	defb 091h,020h,0ffh,096h,028h,00ch,0beh,000h,029h,03bh,03ah	;9765   PRINT CHR$(&HBE);:
	defb 0d8h,00fh,015h,02ch,00fh,00bh,03ah	;9770   LOCATE21,11:
	defb 091h,04eh,04dh,024h,028h,050h,029h,03bh	;9777   PRINTNM$(P);
	defb 000h	;977f
l20135_fin:
; La pide
l20140:
	defw l20140_fin,20140		;9780   20140
	defb 08dh,00dh,04bh,09ch,03ah	;9784   GOSUB23000:
	defb 03ah,08fh,0e6h,067h,065h,074h,020h,061h,06eh,073h	;9789   'get ans
	defb 000h	;9793
l20140_fin:
; Mal: eliminado
l20150:
	defw l20150_fin,20150		;9794   20150
	defb 08bh,020h,0e0h,028h,052h,049h,029h,020h,0dah	;9798   IF NOT(RI) THEN
	defb 020h,00dh,021h,098h	;97a1    20200
	defb 000h	;97a5
l20150_fin:
; "Elige una casilla para anadir"
l20160:
	defw l20160_fin,20160		;97a6   20160
	defb 0d8h,00fh,014h,02ch,00fh,00bh,03ah	;97aa   LOCATE20,11:
	defb 091h,020h,022h,053h,065h,06ch,065h,063h,074h,020h,053h,065h,06ch,06ch,020h,020h,022h,03bh,03ah	;97b1   PRINT "Select Sell  ";:
	defb 0d8h,00fh,014h,02ch,00fh,00ch,03ah	;97c4   LOCATE20,12:
	defb 091h,020h,022h,020h,074h,06fh,020h,061h,070h,070h,065h,06eh,064h,020h,021h,020h,020h,022h,03bh	;97cb   PRINT " to append !  ";
	defb 000h	;97de
l20160_fin:
; El que acierta pone el paso siguiente
l20170:
	defw l20170_fin,20170		;97df   20170
	defb 08dh,00dh,00ch,09fh,03ah	;97e3   GOSUB24000:
	defb 03ah,08fh,0e6h,067h,065h,074h,020h,073h,065h,06ch,06ch	;97e8   'get sell
	defb 000h	;97f3
l20170_fin:
; A la secuencia, y a por otro
l20180:
	defw l20180_fin,20180		;97f4   20180
	defb 04eh,04eh,0efh,04eh,04eh,0f1h,012h,03ah	;97f8   NN=NN+1:
	defb 053h,051h,028h,04eh,04eh,029h,0efh,057h,03ah	;9800   SQ(NN)=W:
	defb 0d8h,00fh,014h,02ch,050h,0f1h,00fh,010h,03ah	;9809   LOCATE20,P+16:
	defb 091h,020h,022h,020h,022h,03bh	;9812   PRINT " ";
	defb 000h	;9818
l20180_fin:
; A la secuencia, y a por otro
l20190:
	defw l20190_fin,20190		;9819   20190
	defb 089h,00dh,019h,097h	;981d   GOTO20120
	defb 000h	;9821
l20190_fin:
; Eliminado, con su marca; si es por pasar de 10.000 puntos, con otra
l20200:
	defw l20200_fin,20200		;9822   20200
	defb 050h,04ch,028h,050h,029h,0efh,0f2h,012h,03ah	;9826   PL(P)=-1:
	defb 0d8h,00fh,014h,02ch,050h,0f1h,00fh,010h,03ah	;982f   LOCATE20,P+16:
	defb 08bh,052h,052h,0efh,011h,020h,0dah	;9838   IFRR=0 THEN
	defb 091h,020h,0ffh,096h,028h,00ch,0b7h,000h,029h,03bh,020h	;983f   PRINT CHR$(&HB7); 
	defb 03ah,0a1h,020h,091h,0ffh,096h,028h,00ch,0a1h,000h,029h,03bh	;984a   ELSE PRINTCHR$(&HA1);
	defb 000h	;9856
l20200_fin:
; Si quedan dos o mas, siguen
l20210:
	defw l20210_fin,20210		;9857   20210
	defb 04ch,0efh,04ch,0f2h,012h,03ah	;985b   L=L-1:
	defb 08bh,020h,04ch,0eeh,012h,020h,0dah	;9861   IF L>1 THEN
	defb 020h,00dh,019h,097h	;9868    20120
	defb 000h	;986c
l20210_fin:
; Busca al que queda
l20230:
	defw l20230_fin,20230		;986d   20230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,04eh	;9871   FOR I=1 TO PN
	defb 000h	;987b
l20230_fin:
; Busca al que queda
l20240:
	defw l20240_fin,20240		;987c   20240
	defb 08bh,020h,050h,04ch,028h,049h,029h,0efh,011h,020h,0dah	;9880   IF PL(I)=0 THEN
	defb 020h,050h,0efh,049h,03ah	;988b    P=I:
	defb 049h,0efh,050h,04eh	;9890   I=PN
	defb 000h	;9894
l20240_fin:
; Busca al que queda
l20250:
	defw l20250_fin,20250		;9895   20250
	defb 083h,03ah	;9899   NEXT:
	defb 0a5h,020h,050h,04ch	;989b   ERASE PL
	defb 000h	;989f
l20250_fin:
; "¡Ultimo jugador!"
l20260:
	defw l20260_fin,20260		;98a0   20260
	defb 0d8h,020h,00fh,014h,02ch,050h,0f1h,00fh,010h,03ah	;98a4   LOCATE 20,P+16:
	defb 091h,020h,0ffh,096h,028h,00ch,0beh,000h,029h,03bh	;98ae   PRINT CHR$(&HBE);
	defb 000h	;98b8
l20260_fin:
; "¡Ultimo jugador!"
l20270:
	defw l20270_fin,20270		;98b9   20270
	defb 0d8h,020h,00fh,014h,02ch,00fh,00dh,03ah	;98bd   LOCATE 20,13:
	defb 091h,022h,04ch,061h,073h,074h,020h,050h,06ch,061h,079h,065h,072h,021h,022h,03bh	;98c5   PRINT"Last Player!";
	defb 000h	;98d5
l20270_fin:
; Ese sigue solo hasta fallar, y los pasos nuevos los pone ya el azar
l20280:
	defw l20280_fin,20280		;98d6   20280
	defb 089h,020h,00dh,09eh,096h	;98da   GOTO 20060
	defb 000h	;98df
l20280_fin:

; ===== LA PANTALLA =====

pon_la_pantalla:
; Letrero del autor: pantalla
l21000:
	defw l21000_fin,21000		;98e0   21000
	defb 03ah,08fh,0e6h,070h,075h,074h,020h,073h,063h,072h,065h,065h,06eh	;98e4   'put screen
	defb 000h	;98f1
l21000_fin:
; Negra, de 32 columnas, con los caracteres nuevos
l21010:
	defw l21010_fin,21010		;98f2   21010
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;98f6   COLOR15,1,1:
	defb 0c5h,012h,02ch,013h,02ch,011h,03ah	;98fe   SCREEN1,2,0:
	defb 03ah	;9905   :
	defb 0a0h,00fh,020h,03ah	;9906   WIDTH32:
	defb 08dh,00dh,036h,094h	;990a   GOSUB18000
	defb 000h	;990e
l21010_fin:
; El titulo y el copyright
l21020:
	defw l21020_fin,21020		;990f   21020
	defb 0d8h,00fh,014h,02ch,011h,03ah	;9913   LOCATE20,0:
	defb 091h,022h,054h,068h,065h,020h,042h,052h,041h,049h,04eh,022h,03bh,03ah	;9919   PRINT"The BRAIN";:
	defb 0d8h,00fh,015h,02ch,012h,03ah	;9927   LOCATE21,1:
	defb 091h,022h,028h,043h,029h,020h,031h,039h,038h,033h,022h,03bh,03ah	;992d   PRINT"(C) 1983";:
	defb 0d8h,00fh,016h,02ch,013h,03ah	;993a   LOCATE22,2:
	defb 091h,022h,062h,079h,020h,041h,053h,043h,049h,049h,022h,03bh	;9940   PRINT"by ASCII";
	defb 000h	;994c
l21020_fin:
; El dibujo de la palanca
l21030:
	defw l21030_fin,21030		;994d   21030
	defb 053h,054h,0efh,011h,03ah	;9951   ST=0:
	defb 08dh,00dh,088h,0a0h,03ah	;9956   GOSUB25000:
	defb 03ah,08fh,0e6h,06dh,061h,070h	;995b   'map
	defb 000h	;9961
l21030_fin:
; Cuantos pasos van, y los jugadores con sus puntos
l21040:
	defw l21040_fin,21040		;9962   21040
	defb 0d8h,00fh,015h,02ch,00fh,00eh,03ah	;9966   LOCATE21,14:
	defb 091h,022h,043h,04fh,055h,04eh,054h,03ah,022h,03bh	;996d   PRINT"COUNT:";
	defb 000h	;9977
l21040_fin:
; Cuantos pasos van, y los jugadores con sus puntos
l21050:
	defw l21050_fin,21050		;9978   21050
	defb 0d8h,00fh,014h,02ch,00fh,010h,03ah	;997c   LOCATE20,16:
	defb 091h,022h,050h,04ch,041h,059h,045h,052h,020h,053h,043h,04fh,052h,045h,022h,03bh	;9983   PRINT"PLAYER SCORE";
	defb 000h	;9993
l21050_fin:
; Cuantos pasos van, y los jugadores con sus puntos
l21060:
	defw l21060_fin,21060		;9994   21060
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,04eh,03ah	;9998   FOR I=1 TO PN:
	defb 0d8h,00fh,015h,02ch,049h,0f1h,00fh,010h,03ah	;99a3   LOCATE21,I+16:
	defb 091h,0e4h,022h,026h,020h,020h,020h,026h,02dh,02dh,023h,023h,023h,023h,022h,03bh,04eh,04dh,024h,028h,049h,029h,02ch,054h	;99ac   PRINTUSING"&   &--####";NM$(I),TN(I);:
	defb 04eh,028h,049h,029h,03bh,03ah	;99c4
	defb 083h	;99ca   NEXT
	defb 000h	;99cb
l21060_fin:
; Las casillas: cuatro por cuatro caracteres
l21070:
	defw l21070_fin,21070		;99cc   21070
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh	;99d0   FOR I=0 TO N
	defb 000h	;99d9
l21070_fin:
; Las casillas: cuatro por cuatro caracteres
l21080:
	defw l21080_fin,21080		;99da   21080
	defb 058h,0efh,053h,058h,028h,049h,029h,03ah	;99de   X=SX(I):
	defb 059h,0efh,053h,059h,028h,049h,029h	;99e6   Y=SY(I)
	defb 000h	;99ed
l21080_fin:
; Las casillas: cuatro por cuatro caracteres
l21090:
	defw l21090_fin,21090		;99ee   21090
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,014h,03ah	;99f2   FOR J=0 TO 3:
	defb 0d8h,020h,058h,02ch,059h,0f1h,04ah,03ah	;99fc   LOCATE X,Y+J:
	defb 091h,0e3h,028h,015h,02ch,053h,043h,024h,028h,049h,029h,029h,03bh,03ah	;9a04   PRINTSTRING$(4,SC$(I));:
	defb 083h	;9a12   NEXT
	defb 000h	;9a13
l21090_fin:
; Las casillas: cuatro por cuatro caracteres
l21095:
	defw l21095_fin,21095		;9a14   21095
	defb 08bh,020h,050h,044h,0efh,013h,020h,0dah	;9a18   IF PD=2 THEN
	defb 020h,0d8h,020h,058h,02ch,059h,03ah	;9a20    LOCATE X,Y:
	defb 091h,020h,0ffh,096h,028h,0ffh,095h,028h,053h,043h,024h,028h,049h,029h,029h,0f1h,012h,029h,03bh	;9a27   PRINT CHR$(ASC(SC$(I))+1);
	defb 000h	;9a3a
l21095_fin:
; Las casillas: cuatro por cuatro caracteres
l21100:
	defw l21100_fin,21100		;9a3b   21100
	defb 083h	;9a3f   NEXT
	defb 000h	;9a40
l21100_fin:
; Las manos, en negro
l21110:
	defw l21110_fin,21110		;9a41   21110
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;9a45   FOR I=0 TO 1:
	defb 0c7h,024h,028h,049h,029h,0efh,053h,050h,024h,028h,049h,029h,03ah	;9a4f   SPRITE$(I)=SP$(I):
	defb 083h	;9a5c   NEXT
	defb 000h	;9a5d
l21110_fin:
; Las manos, en negro
l21120:
	defw l21120_fin,21120		;9a5e   21120
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04eh,03ah	;9a62   FOR I=0 TO N:
	defb 0b3h,020h,0c7h,020h,049h,02ch,028h,050h,058h,028h,049h,029h,02ch,050h,059h,028h,049h,029h,029h,02ch,012h,02ch,011h,03ah	;9a6c   PUT SPRITE I,(PX(I),PY(I)),1,0:
	defb 083h	;9a84   NEXT
	defb 000h	;9a85
l21120_fin:
; Lista
l21130:
	defw l21130_fin,21130		;9a86   21130
	defb 08eh	;9a8a   RETURN
	defb 000h	;9a8b
l21130_fin:

; ===== ENSENAR LA SECUENCIA =====

ensena:
; Letrero del autor: ensenar la respuesta
l22000:
	defw l22000_fin,22000		;9a8c   22000
	defb 03ah,08fh,0e6h,02dh,02dh,064h,069h,073h,070h,020h,061h,06eh,073h,02dh,02dh	;9a90   '--disp ans--
	defb 000h	;9a9f
l22000_fin:
; Cuantos pasos van, y borra los avisos
l22002:
	defw l22002_fin,22002		;9aa0   22002
	defb 0d8h,00fh,01bh,02ch,00fh,00eh,03ah	;9aa4   LOCATE27,14:
	defb 091h,0e4h,022h,023h,023h,022h,03bh,04eh,04eh,03bh,03ah	;9aab   PRINTUSING"##";NN;:
	defb 0d8h,00fh,014h,02ch,00fh,00bh,03ah	;9ab6   LOCATE20,11:
	defb 091h,0ffh,099h,028h,00fh,00ch,029h,03bh,03ah	;9abd   PRINTSPACE$(12);:
	defb 0d8h,00fh,014h,02ch,00fh,00ch,03ah	;9ac6   LOCATE20,12:
	defb 091h,0ffh,099h,028h,00fh,00ch,029h,03bh	;9acd   PRINTSPACE$(12);
	defb 000h	;9ad5
l22002_fin:
; Hace limpieza en los textos, para que no la haga a media musica, y espera
l22009:
	defw l22009_fin,22009		;9ad6   22009
	defb 049h,0efh,0ffh,08fh,028h,022h,022h,029h,03ah	;9ada   I=FRE(""):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;9ae3   FOR I=1 TO 500:
	defb 083h	;9aef   NEXT
	defb 000h	;9af0
l22009_fin:
; Paso a paso
l22010:
	defw l22010_fin,22010		;9af1   22010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,04eh,04eh	;9af5   FOR I=1 TO NN
	defb 000h	;9aff
l22010_fin:
; Invierte la mano y enciende la casilla
l22020:
	defw l22020_fin,22020		;9b00   22020
	defb 057h,0efh,053h,051h,028h,049h,029h,03ah	;9b04   W=SQ(I):
	defb 0b3h,020h,0c7h,020h,057h,02ch,02ch,053h,043h,028h,057h,029h,02ch,012h	;9b0c   PUT SPRITE W,,SC(W),1
	defb 000h	;9b1a
l22020_fin:
; Invierte la mano y enciende la casilla
l22022:
	defw l22022_fin,22022		;9b1b   22022
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,0ffh,095h,028h,053h,043h,024h,028h,057h,029h,029h,0fch,019h,02ch,00ch,0e1h,000h	;9b1f   VPOKE BASE(6)+ASC(SC$(W))\8,&HE1
	defb 000h	;9b36
l22022_fin:
; Su nota, al tempo de ahora, y espera a que acabe
l22025:
	defw l22025_fin,22025		;9b37   22025
	defb 057h,024h,0efh,022h,054h,022h,0f1h,054h,04dh,024h,0f1h,053h,04dh,024h,028h,057h,029h,0f1h,04ch,024h	;9b3b   W$="T"+TM$+SM$(W)+L$
	defb 000h	;9b4f
l22025_fin:
; Su nota, al tempo de ahora, y espera a que acabe
l22030:
	defw l22030_fin,22030		;9b50   22030
	defb 0c1h,020h,057h,024h	;9b54   PLAY W$
	defb 000h	;9b58
l22030_fin:
; Su nota, al tempo de ahora, y espera a que acabe
l22040:
	defw l22040_fin,22040		;9b59   22040
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;9b5d   IF PLAY(0) THEN
	defb 020h,00dh,058h,09bh	;9b65    22040
	defb 000h	;9b69
l22040_fin:
; La apaga
l22045:
	defw l22045_fin,22045		;9b6a   22045
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,0ffh,095h,028h,053h,043h,024h,028h,057h,029h,029h,0fch,019h,02ch,053h,043h,028h,057h	;9b6e   VPOKE BASE(6)+ASC(SC$(W))\8,SC(W)*16+1
	defb 029h,0f3h,00fh,010h,0f1h,012h	;9b86
	defb 000h	;9b8c
l22045_fin:
; La apaga
l22050:
	defw l22050_fin,22050		;9b8d   22050
	defb 0b3h,020h,0c7h,020h,057h,02ch,02ch,012h,02ch,011h	;9b91   PUT SPRITE W,,1,0
	defb 000h	;9b9b
l22050_fin:
; El paso siguiente
l22060:
	defw l22060_fin,22060		;9b9c   22060
	defb 083h	;9ba0   NEXT
	defb 000h	;9ba1
l22060_fin:
; El tempo sube de cinco en cinco, hasta 255
l22070:
	defw l22070_fin,22070		;9ba2   22070
	defb 057h,0efh,0ffh,094h,028h,054h,04dh,024h,029h,03ah	;9ba6   W=VAL(TM$):
	defb 057h,0efh,057h,0f1h,016h,03ah	;9bb0   W=W+5:
	defb 08bh,020h,057h,0f0h,0efh,00fh,0ffh,020h,0dah	;9bb6   IF W<=255 THEN
	defb 020h,00dh,008h,09ch	;9bbf    22100
	defb 000h	;9bc3
l22070_fin:
; Pasado el tope, el tempo a la mitad y las notas el doble de cortas, hasta semifusas
l22080:
	defw l22080_fin,22080		;9bc4   22080
	defb 057h,0efh,0ffh,094h,028h,054h,04dh,024h,029h,0f4h,013h,03ah	;9bc8   W=VAL(TM$)/2:
	defb 057h,032h,0efh,0ffh,094h,028h,04ch,024h,029h,0f3h,013h,03ah	;9bd4   W2=VAL(L$)*2:
	defb 08bh,020h,057h,032h,0eeh,00fh,040h,020h,0dah	;9be0   IF W2>64 THEN
	defb 020h,057h,032h,0efh,00fh,040h,03ah	;9be9    W2=64:
	defb 057h,0efh,00fh,0ffh	;9bf0   W=255
	defb 000h	;9bf4
l22080_fin:
; Pasado el tope, el tempo a la mitad y las notas el doble de cortas, hasta semifusas
l22090:
	defw l22090_fin,22090		;9bf5   22090
	defb 04ch,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,057h,032h,029h,02ch,013h,029h	;9bf9   L$=MID$(STR$(W2),2)
	defb 000h	;9c08
l22090_fin:
; El tempo de la proxima vez
l22100:
	defw l22100_fin,22100		;9c09   22100
	defb 054h,04dh,024h,0efh,0ffh,083h,028h,0ffh,093h,028h,057h,029h,02ch,013h,029h	;9c0d   TM$=MID$(STR$(W),2)
	defb 000h	;9c1c
l22100_fin:
; Se come las teclas pendientes
l22110:
	defw l22110_fin,22110		;9c1d   22110
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0ffh,03ah	;9c21   FOR I=1 TO 255:
	defb 057h,024h,0efh,0ech,03ah	;9c2c   W$=INKEY$:
	defb 08bh,020h,057h,024h,0efh,022h,022h,020h,0dah	;9c31   IF W$="" THEN
	defb 020h,049h,0efh,00fh,0ffh	;9c3a    I=255
	defb 000h	;9c3f
l22110_fin:
; Se come las teclas pendientes
l22120:
	defw l22120_fin,22120		;9c40   22120
	defb 083h	;9c44   NEXT
	defb 000h	;9c45
l22120_fin:
; Lista
l22130:
	defw l22130_fin,22130		;9c46   22130
	defb 08eh	;9c4a   RETURN
	defb 000h	;9c4b
l22130_fin:

; ===== PEDIR LA RESPUESTA =====

pide:
; Letrero del autor: pedir la respuesta
l23000:
	defw l23000_fin,23000		;9c4c   23000
	defb 03ah,08fh,0e6h,02dh,02dh,067h,065h,074h,020h,061h,06eh,073h,02dh,02dh	;9c50   '--get ans--
	defb 000h	;9c5e
l23000_fin:
; "Responde"
l23010:
	defw l23010_fin,23010		;9c5f   23010
	defb 0d8h,00fh,015h,02ch,00fh,00ch,03ah	;9c63   LOCATE21,12:
	defb 091h,022h,049h,06eh,070h,075h,074h,020h,061h,06eh,073h,022h,03bh	;9c6a   PRINT"Input ans";
	defb 000h	;9c77
l23010_fin:
; Desde el primer paso
l23020:
	defw l23020_fin,23020		;9c78   23020
	defb 049h,0efh,012h,03ah	;9c7c   I=1:
	defb 053h,054h,0efh,011h	;9c80   ST=0
	defb 000h	;9c84
l23020_fin:
; Una casilla
l23030:
	defw l23030_fin,23030		;9c85   23030
	defb 08dh,00dh,00ch,09fh,03ah	;9c89   GOSUB24000:
	defb 03ah,08fh,0e6h,067h,065h,074h,020h,073h,065h,06ch,06ch	;9c8e   'get sell
	defb 000h	;9c99
l23030_fin:
; ¿No es la que tocaba?
l23040:
	defw l23040_fin,23040		;9c9a   23040
	defb 08bh,020h,053h,051h,028h,049h,029h,0f0h,0eeh,057h,020h,0dah	;9c9e   IF SQ(I)<>W THEN
	defb 020h,00dh,079h,09dh	;9caa    23080
	defb 000h	;9cae
l23040_fin:
; Los puntos: tantos como casillas, menos con 3 y con 4, que dan uno menos. Al pasar de 10.000 se acaba, con "GOOD"
l23041:
	defw l23041_fin,23041		;9caf   23041
	defb 054h,04eh,028h,050h,029h,0efh,054h,04eh,028h,050h,029h,0f1h,04eh,0f2h,028h,04eh,0eeh,014h,029h,03ah	;9cb3   TN(P)=TN(P)+N-(N>3):
	defb 08bh,054h,04eh,028h,050h,029h,0eeh,01ch,010h,027h,0dah	;9cc7   IFTN(P)>10000THEN
	defb 020h,052h,049h,0efh,011h,03ah	;9cd2    RI=0:
	defb 052h,052h,0efh,0f2h,012h,03ah	;9cd8   RR=-1:
	defb 0d8h,020h,00fh,01ch,02ch,00fh,010h,0f1h,050h,03ah	;9cde   LOCATE 28,16+P:
	defb 091h,020h,022h,047h,04fh,04fh,044h,022h,03bh,03ah	;9ce8   PRINT "GOOD";:
	defb 089h,020h,00dh,082h,09dh	;9cf2   GOTO 23090
	defb 000h	;9cf7
l23041_fin:
; El siguiente paso
l23042:
	defw l23042_fin,23042		;9cf8   23042
	defb 0d8h,00fh,01ch,02ch,00fh,010h,0f1h,050h,03ah	;9cfc   LOCATE28,16+P:
	defb 091h,0e4h,022h,023h,023h,023h,023h,022h,03bh,054h,04eh,028h,050h,029h,03bh,03ah	;9d05   PRINTUSING"####";TN(P);:
	defb 049h,0efh,049h,0f1h,012h,03ah	;9d15   I=I+1:
	defb 08bh,020h,049h,0f0h,0efh,04eh,04eh,020h,0dah	;9d1b   IF I<=NN THEN
	defb 020h,00dh,084h,09ch	;9d24    23030
	defb 000h	;9d28
l23042_fin:
; Toda la secuencia bien
l23045:
	defw l23045_fin,23045		;9d29   23045
	defb 052h,049h,0efh,0f2h,012h	;9d2d   RI=-1
	defb 000h	;9d32
l23045_fin:
; Do, mi, sol
l23050:
	defw l23050_fin,23050		;9d33   23050
	defb 0c1h,020h,022h,054h,031h,030h,030h,04fh,034h,056h,035h,043h,022h,02ch,022h,054h,031h,030h,030h,04fh,034h,056h,035h,045h	;9d37   PLAY "T100O4V5C","T100O4V5E","T100O4V5G":
	defb 022h,02ch,022h,054h,031h,030h,030h,04fh,034h,056h,035h,047h,022h,03ah	;9d4f
	defb 0c1h,022h,056h,038h,022h	;9d5d   PLAY"V8"
	defb 000h	;9d62
l23050_fin:
; Do, mi, sol
l23060:
	defw l23060_fin,23060		;9d63   23060
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;9d67   IF PLAY(0) THEN
	defb 020h,00dh,062h,09dh	;9d6f    23060
	defb 000h	;9d73
l23060_fin:
; Do, mi, sol
l23070:
	defw l23070_fin,23070		;9d74   23070
	defb 08eh	;9d78   RETURN
	defb 000h	;9d79
l23070_fin:
; Fallo
l23080:
	defw l23080_fin,23080		;9d7a   23080
	defb 052h,049h,0efh,011h	;9d7e   RI=0
	defb 000h	;9d82
l23080_fin:
; La melodia del final, a tres voces
l23090:
	defw l23090_fin,23090		;9d83   23090
	defb 057h,031h,024h,0efh,022h,054h,031h,032h,030h,056h,038h,04fh,034h,043h,038h,02eh,04fh,033h,041h,031h,036h,046h,038h,02eh	;9d87   W1$="T120V8O4C8.O3A16F8.G16A8.B16A8.G16O4C8.O3A16F8.G16A8.B16A8.G16"
	defb 047h,031h,036h,041h,038h,02eh,042h,031h,036h,041h,038h,02eh,047h,031h,036h,04fh,034h,043h,038h,02eh,04fh,033h,041h,031h	;9d9f
	defb 036h,046h,038h,02eh,047h,031h,036h,041h,038h,02eh,042h,031h,036h,041h,038h,02eh,047h,031h,036h,022h	;9db7
	defb 000h	;9dcb
l23090_fin:
; La melodia del final, a tres voces
l23091:
	defw l23091_fin,23091		;9dcc   23091
	defb 057h,032h,024h,0efh,022h,054h,031h,032h,030h,056h,035h,04fh,033h,043h,038h,045h,038h,047h,038h,045h,038h,047h,038h,045h	;9dd0   W2$="T120V5O3C8E8G8E8G8E8G8C8E8G8O4C8O3G8E8G8E8C8"
	defb 038h,047h,038h,043h,038h,045h,038h,047h,038h,04fh,034h,043h,038h,04fh,033h,047h,038h,045h,038h,047h,038h,045h,038h,043h	;9de8
	defb 038h,022h	;9e00
	defb 000h	;9e02
l23091_fin:
; La melodia del final, a tres voces
l23092:
	defw l23092_fin,23092		;9e03   23092
	defb 057h,033h,024h,0efh,022h,054h,031h,032h,030h,056h,035h,04fh,033h,043h,04fh,032h,047h,04fh,033h,043h,04fh,032h,047h,04fh	;9e07   W3$="T120V5O3CO2GO3CO2GO3CO2GO3CO2G"
	defb 033h,043h,04fh,032h,047h,04fh,033h,043h,04fh,032h,047h,022h	;9e1f
	defb 000h	;9e2b
l23092_fin:
; La melodia del final, a tres voces
l23093:
	defw l23093_fin,23093		;9e2c   23093
	defb 057h,034h,024h,0efh,022h,04fh,034h,046h,038h,02eh,044h,031h,036h,046h,038h,02eh,044h,031h,036h,046h,038h,02eh,045h,031h	;9e30   W4$="O4F8.D16F8.D16F8.E16C8.O3B16O4C2."
	defb 036h,043h,038h,02eh,04fh,033h,042h,031h,036h,04fh,034h,043h,032h,02eh,022h	;9e48
	defb 000h	;9e57
l23093_fin:
; La melodia del final, a tres voces
l23094:
	defw l23094_fin,23094		;9e58   23094
	defb 057h,035h,024h,0efh,022h,04fh,034h,043h,038h,04fh,033h,042h,038h,041h,038h,046h,038h,041h,038h,042h,038h,043h,038h,044h	;9e5c   W5$="O4C8O3B8A8F8A8B8C8D8C64B64C64B64C64B64C64B64C64B64C64B64C64B64C64B64C64B64"
	defb 038h,043h,036h,034h,042h,036h,034h,043h,036h,034h,042h,036h,034h,043h,036h,034h,042h,036h,034h,043h,036h,034h,042h,036h	;9e74
	defb 034h,043h,036h,034h,042h,036h,034h,043h,036h,034h,042h,036h,034h,043h,036h,034h,042h,036h,034h,043h,036h,034h,042h,036h	;9e8c
	defb 034h,043h,036h,034h,042h,036h,034h,022h	;9ea4
	defb 000h	;9eac
l23094_fin:
; La melodia del final, a tres voces
l23095:
	defw l23095_fin,23095		;9ead   23095
	defb 057h,036h,024h,0efh,022h,04fh,033h,045h,043h,045h,043h,043h,032h,02eh,022h	;9eb1   W6$="O3ECECC2."
	defb 000h	;9ec0
l23095_fin:
; La toca entera
l23096:
	defw l23096_fin,23096		;9ec1   23096
	defb 0c1h,020h,057h,031h,024h,02ch,057h,032h,024h,02ch,057h,033h,024h,03ah	;9ec5   PLAY W1$,W2$,W3$:
	defb 0c1h,020h,057h,034h,024h,02ch,057h,035h,024h,02ch,057h,036h,024h	;9ed3   PLAY W4$,W5$,W6$
	defb 000h	;9ee0
l23096_fin:
; La toca entera
l23100:
	defw l23100_fin,23100		;9ee1   23100
	defb 0c1h,020h,022h,056h,038h,022h,02ch,022h,056h,038h,022h,02ch,022h,056h,038h,022h	;9ee5   PLAY "V8","V8","V8"
	defb 000h	;9ef5
l23100_fin:
; La toca entera
l23106:
	defw l23106_fin,23106		;9ef6   23106
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;9efa   IF PLAY(0) THEN
	defb 020h,00dh,0f5h,09eh	;9f02    23106
	defb 000h	;9f06
l23106_fin:
; Hecho
l23110:
	defw l23110_fin,23110		;9f07   23110
	defb 08eh	;9f0b   RETURN
	defb 000h	;9f0c
l23110_fin:

; ===== LEER UNA CASILLA =====

lee_casilla:
; Letrero del autor: leer una casilla
l24000:
	defw l24000_fin,24000		;9f0d   24000
	defb 03ah,08fh,0e6h,02dh,02dh,067h,065h,074h,020h,073h,065h,06ch,06ch,02dh,02dh	;9f11   '--get sell--
	defb 000h	;9f20
l24000_fin:
; ¿Con las teclas de numeros?
l24005:
	defw l24005_fin,24005		;9f21   24005
	defb 08bh,020h,050h,044h,0f0h,0eeh,013h,020h,0dah	;9f25   IF PD<>2 THEN
	defb 020h,00dh,07ah,09fh	;9f2e    24010
	defb 000h	;9f32
l24005_fin:
; Espera una
l24006:
	defw l24006_fin,24006		;9f33   24006
	defb 057h,024h,0efh,0ech,03ah	;9f37   W$=INKEY$:
	defb 08bh,020h,057h,024h,0efh,022h,022h,020h,0dah	;9f3c   IF W$="" THEN
	defb 020h,00dh,032h,09fh	;9f45    24006
	defb 000h	;9f49
l24006_fin:
; que sea de una casilla que haya
l24007:
	defw l24007_fin,24007		;9f4a   24007
	defb 057h,0efh,0ffh,094h,028h,057h,024h,029h,03ah	;9f4e   W=VAL(W$):
	defb 08bh,020h,057h,0f0h,012h,020h,0f7h,020h,057h,0eeh,04eh,0f1h,012h,020h,0dah	;9f57   IF W<1 OR W>N+1 THEN
	defb 020h,00dh,032h,09fh	;9f66    24006
	defb 000h	;9f6a
l24007_fin:
; La 1 es la cero
l24008:
	defw l24008_fin,24008		;9f6b   24008
	defb 057h,0efh,057h,0f2h,012h,03ah	;9f6f   W=W-1:
	defb 089h,020h,00dh,0d6h,09fh	;9f75   GOTO 24050
	defb 000h	;9f7a
l24008_fin:
; El dibujo de la palanca
l24010:
	defw l24010_fin,24010		;9f7b   24010
	defb 08dh,00dh,088h,0a0h,03ah	;9f7f   GOSUB25000:
	defb 03ah,08fh,0e6h,06dh,061h,070h	;9f84   'map
	defb 000h	;9f8a
l24010_fin:
; Al apretar o soltar el boton, cambia el dibujo
l24020:
	defw l24020_fin,24020		;9f8b   24020
	defb 054h,0efh,0ffh,0a3h,028h,050h,044h,029h,03ah	;9f8f   T=STRIG(PD):
	defb 08bh,020h,054h,0f0h,0eeh,053h,054h,020h,0dah	;9f98   IF T<>ST THEN
	defb 020h,053h,054h,0efh,054h,03ah	;9fa1    ST=T:
	defb 08dh,00dh,088h,0a0h	;9fa7   GOSUB25000
	defb 000h	;9fab
l24020_fin:
; La direccion y el boton dicen la casilla
l24030:
	defw l24030_fin,24030		;9fac   24030
	defb 053h,0efh,0ffh,0a2h,028h,050h,044h,029h,03ah	;9fb0   S=STICK(PD):
	defb 057h,0efh,04bh,053h,028h,0ffh,086h,028h,054h,029h,02ch,053h,029h	;9fb9   W=KS(ABS(T),S)
	defb 000h	;9fc6
l24030_fin:
; Ninguna: sigue mirando
l24040:
	defw l24040_fin,24040		;9fc7   24040
	defb 08bh,020h,057h,0f0h,011h,020h,0dah	;9fcb   IF W<0 THEN
	defb 020h,00dh,08ah,09fh	;9fd2    24020
	defb 000h	;9fd6
l24040_fin:
; Enciende la casilla
l24050:
	defw l24050_fin,24050		;9fd7   24050
	defb 0b3h,020h,0c7h,020h,057h,02ch,02ch,053h,043h,028h,057h,029h,02ch,012h	;9fdb   PUT SPRITE W,,SC(W),1
	defb 000h	;9fe9
l24050_fin:
; Enciende la casilla
l24055:
	defw l24055_fin,24055		;9fea   24055
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,0ffh,095h,028h,053h,043h,024h,028h,057h,029h,029h,0fch,019h,02ch,00ch,0e1h,000h	;9fee   VPOKE BASE(6)+ASC(SC$(W))\8,&HE1
	defb 000h	;a005
l24055_fin:
; y toca su nota
l24060:
	defw l24060_fin,24060		;a006   24060
	defb 0c1h,020h,022h,054h,032h,030h,030h,022h,0f1h,053h,04dh,024h,028h,057h,029h	;a00a   PLAY "T200"+SM$(W)
	defb 000h	;a019
l24060_fin:
; y toca su nota
l24070:
	defw l24070_fin,24070		;a01a   24070
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;a01e   IF PLAY(0) THEN
	defb 020h,00dh,019h,0a0h	;a026    24070
	defb 000h	;a02a
l24070_fin:
; Espera a que se suelte la palanca
l24075:
	defw l24075_fin,24075		;a02b   24075
	defb 08bh,020h,050h,044h,0efh,013h,020h,0dah	;a02f   IF PD=2 THEN
	defb 020h,00dh,050h,0a0h	;a037    24085
	defb 000h	;a03b
l24075_fin:
; Espera a que se suelte la palanca
l24080:
	defw l24080_fin,24080		;a03c   24080
	defb 08bh,020h,0ffh,0a2h,028h,050h,044h,029h,0efh,053h,020h,0dah	;a040   IF STICK(PD)=S THEN
	defb 020h,00dh,03bh,0a0h	;a04c    24080
	defb 000h	;a050
l24080_fin:
; La apaga
l24085:
	defw l24085_fin,24085		;a051   24085
	defb 0c6h,020h,0c9h,028h,017h,029h,0f1h,0ffh,095h,028h,053h,043h,024h,028h,057h,029h,029h,0fch,019h,02ch,053h,043h,028h,057h	;a055   VPOKE BASE(6)+ASC(SC$(W))\8,SC(W)*16+1
	defb 029h,0f3h,00fh,010h,0f1h,012h	;a06d
	defb 000h	;a073
l24085_fin:
; La apaga
l24090:
	defw l24090_fin,24090		;a074   24090
	defb 0b3h,020h,0c7h,020h,057h,02ch,02ch,012h,02ch,011h	;a078   PUT SPRITE W,,1,0
	defb 000h	;a082
l24090_fin:
; Hecho
l24100:
	defw l24100_fin,24100		;a083   24100
	defb 08eh	;a087   RETURN
	defb 000h	;a088
l24100_fin:

; ===== EL DIBUJO DE LA PALANCA =====

dibuja_la_palanca:
; Letrero del autor: el mapa
l25000:
	defw l25000_fin,25000		;a089   25000
	defb 03ah,08fh,0e6h,02dh,02dh,064h,069h,073h,070h,020h,06dh,061h,070h,02dh,02dh	;a08d   '--disp map--
	defb 000h	;a09c
l25000_fin:
; Con las teclas de numeros no hace falta
l25005:
	defw l25005_fin,25005		;a09d   25005
	defb 08bh,020h,050h,044h,0efh,013h,020h,0dah	;a0a1   IF PD=2 THEN
	defb 020h,00dh,0a0h,0a1h	;a0a9    25130
	defb 000h	;a0ad
l25005_fin:
; Con el boton o sin el
l25010:
	defw l25010_fin,25010		;a0ae   25010
	defb 05ah,0efh,0ffh,086h,028h,053h,054h,029h	;a0b2   Z=ABS(ST)
	defb 000h	;a0ba
l25010_fin:
; Arriba, izquierda, derecha y abajo: encendidas las que tienen casilla
l25020:
	defw l25020_fin,25020		;a0bb   25020
	defb 04bh,0efh,04dh,054h,028h,05ah,02ch,011h,029h,03ah	;a0bf   K=MT(Z,0):
	defb 0d8h,00fh,01ch,02ch,015h,03ah	;a0c9   LOCATE28,4:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,011h,029h,03bh,03ah	;a0cf   PRINTMS$(K,0);:
	defb 0d8h,00fh,01ch,02ch,016h,03ah	;a0da   LOCATE28,5:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,012h,029h,03bh	;a0e0   PRINTMS$(K,1);
	defb 000h	;a0ea
l25020_fin:
; Arriba, izquierda, derecha y abajo: encendidas las que tienen casilla
l25030:
	defw l25030_fin,25030		;a0eb   25030
	defb 04bh,0efh,04dh,054h,028h,05ah,02ch,012h,029h,03ah	;a0ef   K=MT(Z,1):
	defb 0d8h,00fh,01ah,02ch,017h,03ah	;a0f9   LOCATE26,6:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,011h,029h,03bh,03ah	;a0ff   PRINTMS$(K,0);:
	defb 0d8h,00fh,01ah,02ch,018h,03ah	;a10a   LOCATE26,7:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,012h,029h,03bh	;a110   PRINTMS$(K,1);
	defb 000h	;a11a
l25030_fin:
; Arriba, izquierda, derecha y abajo: encendidas las que tienen casilla
l25040:
	defw l25040_fin,25040		;a11b   25040
	defb 04bh,0efh,04dh,054h,028h,05ah,02ch,013h,029h,03ah	;a11f   K=MT(Z,2):
	defb 0d8h,00fh,01eh,02ch,017h,03ah	;a129   LOCATE30,6:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,011h,029h,03bh,03ah	;a12f   PRINTMS$(K,0);:
	defb 0d8h,00fh,01eh,02ch,018h,03ah	;a13a   LOCATE30,7:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,012h,029h,03bh	;a140   PRINTMS$(K,1);
	defb 000h	;a14a
l25040_fin:
; Arriba, izquierda, derecha y abajo: encendidas las que tienen casilla
l25045:
	defw l25045_fin,25045		;a14b   25045
	defb 04bh,0efh,04dh,054h,028h,05ah,02ch,014h,029h,03ah	;a14f   K=MT(Z,3):
	defb 0d8h,00fh,01ch,02ch,019h,03ah	;a159   LOCATE28,8:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,011h,029h,03bh,03ah	;a15f   PRINTMS$(K,0);:
	defb 0d8h,00fh,01ch,02ch,01ah,03ah	;a16a   LOCATE28,9:
	defb 091h,04dh,053h,024h,028h,04bh,02ch,012h,029h,03bh	;a170   PRINTMS$(K,1);
	defb 000h	;a17a
l25045_fin:
; El boton
l25050:
	defw l25050_fin,25050		;a17b   25050
	defb 0d8h,00fh,014h,02ch,019h,03ah	;a17f   LOCATE20,8:
	defb 091h,04dh,04ch,024h,028h,05ah,02ch,011h,029h,03bh,03ah	;a185   PRINTML$(Z,0);:
	defb 0d8h,00fh,014h,02ch,01ah,03ah	;a190   LOCATE20,9:
	defb 091h,04dh,04ch,024h,028h,05ah,02ch,012h,029h,03bh	;a196   PRINTML$(Z,1);
	defb 000h	;a1a0
l25050_fin:
; Hecho
l25130:
	defw l25130_fin,25130		;a1a1   25130
	defb 08eh	;a1a5   RETURN
	defb 000h	;a1a6
l25130_fin:

; ===== LA CLASIFICACION =====

clasificacion:
; Letrero del autor: el final
l30000:
	defw l30000_fin,30000		;a1a7   30000
	defb 03ah,08fh,0e6h,02dh,02dh,065h,06eh,064h,069h,06eh,067h,02dh,02dh	;a1ab   '--ending--
	defb 000h	;a1b8
l30000_fin:
; Pantalla de textos, verde oscura
l30010:
	defw l30010_fin,30010		;a1b9   30010
	defb 0bdh,00fh,00fh,02ch,00fh,00ch,02ch,017h,03ah	;a1bd   COLOR15,12,6:
	defb 0c5h,012h,03ah	;a1c6   SCREEN1:
	defb 0a0h,00fh,01eh	;a1c9   WIDTH30
	defb 000h	;a1cc
l30010_fin:
; Con uno no hay que ordenar
l30015:
	defw l30015_fin,30015		;a1cd   30015
	defb 08bh,020h,050h,04eh,0efh,012h,020h,0dah	;a1d1   IF PN=1 THEN
	defb 020h,00dh,035h,0a2h	;a1d9    30050
	defb 000h	;a1dd
l30015_fin:
; Ordena a los jugadores por puntos
l30020:
	defw l30020_fin,30020		;a1de   30020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,04eh,0f2h,012h,03ah	;a1e2   FOR I=1 TO PN-1:
	defb 082h,020h,04ah,0efh,049h,0f1h,012h,020h,0d9h,020h,050h,04eh	;a1ef   FOR J=I+1 TO PN
	defb 000h	;a1fb
l30020_fin:
; Ordena a los jugadores por puntos
l30030:
	defw l30030_fin,30030		;a1fc   30030
	defb 08bh,020h,054h,04eh,028h,049h,029h,0f0h,054h,04eh,028h,04ah,029h,020h,0dah	;a200   IF TN(I)<TN(J) THEN
	defb 020h,0a4h,020h,054h,04eh,028h,049h,029h,02ch,054h,04eh,028h,04ah,029h,03ah	;a20f    SWAP TN(I),TN(J):
	defb 0a4h,020h,04eh,04dh,024h,028h,049h,029h,02ch,04eh,04dh,024h,028h,04ah,029h	;a21e   SWAP NM$(I),NM$(J)
	defb 000h	;a22d
l30030_fin:
; Ordena a los jugadores por puntos
l30040:
	defw l30040_fin,30040		;a22e   30040
	defb 083h,03ah	;a232   NEXT:
	defb 083h	;a234   NEXT
	defb 000h	;a235
l30040_fin:
; El titulo
l30050:
	defw l30050_fin,30050		;a236   30050
	defb 0d8h,020h,018h,02ch,012h,03ah	;a23a   LOCATE 7,1:
	defb 091h,022h,02ah,02ah,02ah,020h,054h,068h,065h,020h,042h,052h,041h,049h,04eh,020h,02ah,02ah,02ah,022h,03bh	;a240   PRINT"*** The BRAIN ***";
	defb 000h	;a255
l30050_fin:
; El titulo
l30060:
	defw l30060_fin,30060		;a256   30060
	defb 0d8h,020h,019h,02ch,016h,03ah	;a25a   LOCATE 8,5:
	defb 091h,022h,050h,06ch,061h,079h,065h,072h,020h,020h,020h,020h,053h,063h,06fh,072h,065h,022h,03bh	;a260   PRINT"Player    Score";
	defb 000h	;a273
l30060_fin:
; Cada uno con sus puntos
l30070:
	defw l30070_fin,30070		;a274   30070
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,04eh	;a278   FOR I=1 TO PN
	defb 000h	;a282
l30070_fin:
; Cada uno con sus puntos
l30080:
	defw l30080_fin,30080		;a283   30080
	defb 0d8h,020h,01ah,02ch,049h,0f3h,013h,0f1h,016h,03ah	;a287   LOCATE 9,I*2+5:
	defb 091h,020h,0e4h,020h,022h,026h,020h,020h,020h,026h,0a5h,0a5h,0a5h,0a5h,023h,023h,023h,023h,023h,022h,03bh,04eh,04dh,024h	;a291   PRINT USING "&   &・・・・#####";NM$(I),TN(I);
	defb 028h,049h,029h,02ch,054h,04eh,028h,049h,029h,03bh	;a2a9
	defb 000h	;a2b3
l30080_fin:
; Con mas de 10.000, "¡¡Magnifico!!"
l30085:
	defw l30085_fin,30085		;a2b4   30085
	defb 08bh,020h,054h,04eh,028h,049h,029h,0eeh,01ch,010h,027h,020h,0dah	;a2b8   IF TN(I)>10000 THEN
	defb 020h,0d8h,020h,00fh,00eh,02ch,049h,0f3h,013h,0f1h,017h,03ah	;a2c5    LOCATE 14,I*2+6:
	defb 091h,020h,022h,09dh,0eah,0deh,0f7h,09ch,092h,020h,021h,021h,022h,03bh	;a2d1   PRINT "すは゛らしい !!";
	defb 000h	;a2df
l30085_fin:
; Hecho
l30090:
	defw l30090_fin,30090		;a2e0   30090
	defb 083h	;a2e4   NEXT
	defb 000h	;a2e5
l30090_fin:
; Hecho
l30100:
	defw l30100_fin,30100		;a2e6   30100
	defb 08eh	;a2ea   RETURN
	defb 000h	;a2eb
l30100_fin:

; ===== LOS DATOS =====
; Letrero del autor: titulo 1
l40000:
	defw l40000_fin,40000		;a2ec   40000
	defb 03ah,08fh,0e6h,02dh,02dh,074h,069h,074h,06ch,065h,031h,02dh,02dh	;a2f0   '--title1--
	defb 000h	;a2fd
l40000_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40010:
	defw l40010_fin,40010		;a2fe   40010
	defb 084h,020h,039h,030h,02ch,030h	;a302   DATA 90,0
	defb 000h	;a308
l40010_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40020:
	defw l40020_fin,40020		;a309   40020
	defb 084h,020h,039h,030h,02ch,030h	;a30d   DATA 90,0
	defb 000h	;a313
l40020_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40030:
	defw l40030_fin,40030		;a314   40030
	defb 084h,020h,039h,030h,02ch,030h	;a318   DATA 90,0
	defb 000h	;a31e
l40030_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40040:
	defw l40040_fin,40040		;a31f   40040
	defb 084h,020h,039h,030h,02ch,030h	;a323   DATA 90,0
	defb 000h	;a329
l40040_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40050:
	defw l40050_fin,40050		;a32a   40050
	defb 084h,020h,033h,02ch,032h,034h,02ch,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,032h,030h,02ch,035h,02ch	;a32e   DATA 3,24,8,4,12,4,10,20,5,0
	defb 030h	;a346
	defb 000h	;a347
l40050_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40060:
	defw l40060_fin,40060		;a348   40060
	defb 084h,020h,033h,02ch,032h,034h,02ch,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,032h,030h,02ch,035h,02ch	;a34c   DATA 3,24,8,4,12,4,10,20,5,0
	defb 030h	;a364
	defb 000h	;a365
l40060_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40070:
	defw l40070_fin,40070		;a366   40070
	defb 084h,020h,033h,02ch,032h,034h,02ch,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,032h,030h,02ch,035h,02ch	;a36a   DATA 3,24,8,4,12,4,10,20,5,0
	defb 030h	;a382
	defb 000h	;a383
l40070_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40080:
	defw l40080_fin,40080		;a384   40080
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a388   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a3a0
	defb 000h	;a3a2
l40080_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40090:
	defw l40090_fin,40090		;a3a3   40090
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a3a7   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a3bf
	defb 000h	;a3c1
l40090_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40100:
	defw l40100_fin,40100		;a3c2   40100
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a3c6   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a3de
	defb 000h	;a3e0
l40100_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40110:
	defw l40110_fin,40110		;a3e1   40110
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a3e5   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a3fd
	defb 000h	;a3ff
l40110_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40120:
	defw l40120_fin,40120		;a400   40120
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a404   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a41c
	defb 000h	;a41e
l40120_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40130:
	defw l40130_fin,40130		;a41f   40130
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a423   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a43b
	defb 000h	;a43d
l40130_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40140:
	defw l40140_fin,40140		;a43e   40140
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a442   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a45a
	defb 000h	;a45c
l40140_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40150:
	defw l40150_fin,40150		;a45d   40150
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,032h,030h,02ch,031h,030h,02ch,031h,037h,02ch,038h,02ch,030h	;a461   DATA 14,3,18,20,10,17,8,0
	defb 000h	;a477
l40150_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40160:
	defw l40160_fin,40160		;a478   40160
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,032h,030h,02ch,031h,030h,02ch,031h,037h,02ch,038h,02ch,030h	;a47c   DATA 14,3,18,20,10,17,8,0
	defb 000h	;a492
l40160_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40170:
	defw l40170_fin,40170		;a493   40170
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,032h,030h,02ch,031h,030h,02ch,031h,037h,02ch,038h,02ch,030h	;a497   DATA 14,3,18,20,10,17,8,0
	defb 000h	;a4ad
l40170_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40180:
	defw l40180_fin,40180		;a4ae   40180
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a4b2   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a4ca
	defb 000h	;a4cc
l40180_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40190:
	defw l40190_fin,40190		;a4cd   40190
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a4d1   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a4e9
	defb 000h	;a4eb
l40190_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40200:
	defw l40200_fin,40200		;a4ec   40200
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a4f0   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a508
	defb 000h	;a50a
l40200_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40210:
	defw l40210_fin,40210		;a50b   40210
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a50f   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a527
	defb 000h	;a529
l40210_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40220:
	defw l40220_fin,40220		;a52a   40220
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a52e   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a546
	defb 000h	;a548
l40220_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40230:
	defw l40230_fin,40230		;a549   40230
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,033h,02ch,032h,032h	;a54d   DATA 14,3,18,4,12,4,10,3,22,0
	defb 02ch,030h	;a565
	defb 000h	;a567
l40230_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40240:
	defw l40240_fin,40240		;a568   40240
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,032h,030h,02ch,035h	;a56c   DATA 14,3,18,4,12,4,10,20,5,0
	defb 02ch,030h	;a584
	defb 000h	;a586
l40240_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40250:
	defw l40250_fin,40250		;a587   40250
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,032h,030h,02ch,035h	;a58b   DATA 14,3,18,4,12,4,10,20,5,0
	defb 02ch,030h	;a5a3
	defb 000h	;a5a5
l40250_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40260:
	defw l40260_fin,40260		;a5a6   40260
	defb 084h,020h,031h,034h,02ch,033h,02ch,031h,038h,02ch,034h,02ch,031h,032h,02ch,034h,02ch,031h,030h,02ch,032h,030h,02ch,035h	;a5aa   DATA 14,3,18,4,12,4,10,20,5,0
	defb 02ch,030h	;a5c2
	defb 000h	;a5c4
l40260_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40270:
	defw l40270_fin,40270		;a5c5   40270
	defb 084h,020h,039h,030h,02ch,030h	;a5c9   DATA 90,0
	defb 000h	;a5cf
l40270_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40280:
	defw l40280_fin,40280		;a5d0   40280
	defb 084h,020h,039h,030h,02ch,030h	;a5d4   DATA 90,0
	defb 000h	;a5da
l40280_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40290:
	defw l40290_fin,40290		;a5db   40290
	defb 084h,020h,039h,030h,02ch,030h	;a5df   DATA 90,0
	defb 000h	;a5e5
l40290_fin:
; "THE", renglon a renglon: pinta, salta, pinta... hasta un 0
l40300:
	defw l40300_fin,40300		;a5e6   40300
	defb 084h,020h,039h,030h,02ch,030h	;a5ea   DATA 90,0
	defb 000h	;a5f0
l40300_fin:
; Letrero del autor: titulo 2
l40310:
	defw l40310_fin,40310		;a5f1   40310
	defb 03ah,08fh,0e6h,02dh,02dh,074h,069h,074h,06ch,065h,032h,02dh,02dh	;a5f5   '--title2--
	defb 000h	;a602
l40310_fin:
; "BRAIN", igual
l40320:
	defw l40320_fin,40320		;a603   40320
	defb 084h,020h,032h,035h,035h,02ch,030h	;a607   DATA 255,0
	defb 000h	;a60e
l40320_fin:
; "BRAIN", igual
l40330:
	defw l40330_fin,40330		;a60f   40330
	defb 084h,020h,032h,035h,035h,02ch,030h	;a613   DATA 255,0
	defb 000h	;a61a
l40330_fin:
; "BRAIN", igual
l40340:
	defw l40340_fin,40340		;a61b   40340
	defb 084h,020h,032h,035h,035h,02ch,030h	;a61f   DATA 255,0
	defb 000h	;a626
l40340_fin:
; "BRAIN", igual
l40350:
	defw l40350_fin,40350		;a627   40350
	defb 084h,020h,032h,035h,035h,02ch,030h	;a62b   DATA 255,0
	defb 000h	;a632
l40350_fin:
; "BRAIN", igual
l40360:
	defw l40360_fin,40360		;a633   40360
	defb 084h,020h,032h,035h,035h,02ch,030h	;a637   DATA 255,0
	defb 000h	;a63e
l40360_fin:
; "BRAIN", igual
l40361:
	defw l40361_fin,40361		;a63f   40361
	defb 084h,020h,032h,035h,035h,02ch,030h	;a643   DATA 255,0
	defb 000h	;a64a
l40361_fin:
; "BRAIN", igual
l40370:
	defw l40370_fin,40370		;a64b   40370
	defb 084h,020h,031h,030h,02ch,032h,039h,02ch,032h,031h,02ch,032h,038h,02ch,034h,031h,02ch,032h,02ch,033h,034h,02ch,033h,030h	;a64f   DATA 10,29,21,28,41,2,34,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a667
	defb 000h	;a677
l40370_fin:
; "BRAIN", igual
l40380:
	defw l40380_fin,40380		;a678   40380
	defb 084h,020h,031h,030h,02ch,033h,031h,02ch,031h,039h,02ch,033h,031h,02ch,033h,038h,02ch,032h,02ch,033h,034h,02ch,033h,030h	;a67c   DATA 10,31,19,31,38,2,34,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a694
	defb 000h	;a6a4
l40380_fin:
; "BRAIN", igual
l40390:
	defw l40390_fin,40390		;a6a5   40390
	defb 084h,020h,031h,030h,02ch,033h,032h,02ch,031h,038h,02ch,033h,034h,02ch,033h,035h,02ch,032h,02ch,033h,034h,02ch,033h,030h	;a6a9   DATA 10,32,18,34,35,2,34,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a6c1
	defb 000h	;a6d1
l40390_fin:
; "BRAIN", igual
l40400:
	defw l40400_fin,40400		;a6d2   40400
	defb 084h,020h,031h,030h,02ch,033h,034h,02ch,031h,036h,02ch,033h,035h,02ch,033h,033h,02ch,034h,02ch,033h,033h,02ch,033h,030h	;a6d6   DATA 10,34,16,35,33,4,33,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a6ee
	defb 000h	;a6fe
l40400_fin:
; "BRAIN", igual
l40410:
	defw l40410_fin,40410		;a6ff   40410
	defb 084h,020h,031h,030h,02ch,033h,035h,02ch,031h,035h,02ch,033h,036h,02ch,033h,032h,02ch,034h,02ch,033h,033h,02ch,033h,030h	;a703   DATA 10,35,15,36,32,4,33,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a71b
	defb 000h	;a72b
l40410_fin:
; "BRAIN", igual
l40420:
	defw l40420_fin,40420		;a72c   40420
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,033h,039h,02ch,032h,038h,02ch,036h,02ch,033h,032h,02ch,033h,030h	;a730   DATA 10,36,14,39,28,6,32,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a748
	defb 000h	;a758
l40420_fin:
; "BRAIN", igual
l40430:
	defw l40430_fin,40430		;a759   40430
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,033h,039h,02ch,032h,038h,02ch,036h,02ch,033h,032h,02ch,033h,030h	;a75d   DATA 10,36,14,39,28,6,32,30,15,12,16,12,6,0
	defb 02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a775
	defb 000h	;a785
l40430_fin:
; "BRAIN", igual
l40440:
	defw l40440_fin,40440		;a786   40440
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,033h,039h,02ch,032h,037h,02ch,038h,02ch,033h,031h,02ch,033h,030h	;a78a   DATA 10,37,13,39,27,8,31,30,15,13,15,12,6,0
	defb 02ch,031h,035h,02ch,031h,033h,02ch,031h,035h,02ch,031h,032h,02ch,036h,02ch,030h	;a7a2
	defb 000h	;a7b2
l40440_fin:
; "BRAIN", igual
l40450:
	defw l40450_fin,40450		;a7b3   40450
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,034h,030h,02ch,032h,036h,02ch,038h,02ch,033h,031h,02ch,033h,030h	;a7b7   DATA 10,37,13,40,26,8,31,30,15,14,14,12,6,0
	defb 02ch,031h,035h,02ch,031h,034h,02ch,031h,034h,02ch,031h,032h,02ch,036h,02ch,030h	;a7cf
	defb 000h	;a7df
l40450_fin:
; "BRAIN", igual
l40460:
	defw l40460_fin,40460		;a7e0   40460
	defb 084h,020h,031h,030h,02ch,033h,038h,02ch,031h,032h,02ch,034h,030h,02ch,032h,036h,02ch,038h,02ch,033h,031h,02ch,033h,030h	;a7e4   DATA 10,38,12,40,26,8,31,30,15,15,13,12,6,0
	defb 02ch,031h,035h,02ch,031h,035h,02ch,031h,033h,02ch,031h,032h,02ch,036h,02ch,030h	;a7fc
	defb 000h	;a80c
l40460_fin:
; "BRAIN", igual
l40470:
	defw l40470_fin,40470		;a80d   40470
	defb 084h,020h,031h,030h,02ch,033h,038h,02ch,031h,032h,02ch,034h,030h,02ch,032h,035h,02ch,031h,030h,02ch,033h,035h,02ch,032h	;a811   DATA 10,38,12,40,25,10,35,20,20,16,12,12,6,0
	defb 030h,02ch,032h,030h,02ch,031h,036h,02ch,031h,032h,02ch,031h,032h,02ch,036h,02ch,030h	;a829
	defb 000h	;a83a
l40470_fin:
; "BRAIN", igual
l40480:
	defw l40480_fin,40480		;a83b   40480
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,034h,030h,02ch,032h,035h,02ch,031h,030h,02ch,033h,035h,02ch,032h	;a83f   DATA 10,37,13,40,25,10,35,20,20,17,11,12,6,0
	defb 030h,02ch,032h,030h,02ch,031h,037h,02ch,031h,031h,02ch,031h,032h,02ch,036h,02ch,030h	;a857
	defb 000h	;a868
l40480_fin:
; "BRAIN", igual
l40490:
	defw l40490_fin,40490		;a869   40490
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,034h,030h,02ch,032h,034h,02ch,031h,032h,02ch,033h,034h,02ch,032h	;a86d   DATA 10,37,13,40,24,12,34,20,20,18,10,12,6,0
	defb 030h,02ch,032h,030h,02ch,031h,038h,02ch,031h,030h,02ch,031h,032h,02ch,036h,02ch,030h	;a885
	defb 000h	;a896
l40490_fin:
; "BRAIN", igual
l40500:
	defw l40500_fin,40500		;a897   40500
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,034h,030h,02ch,032h,034h,02ch,031h,032h,02ch,033h,034h,02ch,032h	;a89b   DATA 10,37,13,40,24,12,34,20,20,19,9,12,6,0
	defb 030h,02ch,032h,030h,02ch,031h,039h,02ch,039h,02ch,031h,032h,02ch,036h,02ch,030h	;a8b3
	defb 000h	;a8c3
l40500_fin:
; "BRAIN", igual
l40510:
	defw l40510_fin,40510		;a8c4   40510
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,034h,030h,02ch,032h,034h,02ch,031h,032h,02ch,033h,034h,02ch,032h	;a8c8   DATA 10,36,14,40,24,12,34,20,20,20,8,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,030h,02ch,038h,02ch,031h,032h,02ch,036h,02ch,030h	;a8e0
	defb 000h	;a8f0
l40510_fin:
; "BRAIN", igual
l40520:
	defw l40520_fin,40520		;a8f1   40520
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,034h,030h,02ch,032h,033h,02ch,031h,034h,02ch,033h,033h,02ch,032h	;a8f5   DATA 10,36,14,40,23,14,33,20,20,21,7,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,031h,02ch,037h,02ch,031h,032h,02ch,036h,02ch,030h	;a90d
	defb 000h	;a91d
l40520_fin:
; "BRAIN", igual
l40530:
	defw l40530_fin,40530		;a91e   40530
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,034h,030h,02ch,032h,033h,02ch,031h,034h,02ch,033h,033h,02ch,032h	;a922   DATA 10,36,14,40,23,14,33,20,20,22,6,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,032h,02ch,036h,02ch,031h,032h,02ch,036h,02ch,030h	;a93a
	defb 000h	;a94a
l40530_fin:
; "BRAIN", igual
l40540:
	defw l40540_fin,40540		;a94b   40540
	defb 084h,020h,031h,030h,02ch,033h,035h,02ch,031h,035h,02ch,034h,030h,02ch,032h,032h,02ch,031h,036h,02ch,033h,032h,02ch,032h	;a94f   DATA 10,35,15,40,22,16,32,20,20,23,5,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,033h,02ch,035h,02ch,031h,032h,02ch,036h,02ch,030h	;a967
	defb 000h	;a977
l40540_fin:
; "BRAIN", igual
l40550:
	defw l40550_fin,40550		;a978   40550
	defb 084h,020h,031h,030h,02ch,033h,035h,02ch,031h,035h,02ch,033h,039h,02ch,032h,033h,02ch,031h,036h,02ch,033h,032h,02ch,032h	;a97c   DATA 10,35,15,39,23,16,32,20,20,24,4,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,034h,02ch,034h,02ch,031h,032h,02ch,036h,02ch,030h	;a994
	defb 000h	;a9a4
l40550_fin:
; "BRAIN", igual
l40560:
	defw l40560_fin,40560		;a9a5   40560
	defb 084h,020h,031h,030h,02ch,033h,033h,02ch,031h,037h,02ch,033h,038h,02ch,032h,033h,02ch,031h,038h,02ch,033h,031h,02ch,032h	;a9a9   DATA 10,33,17,38,23,18,31,20,20,25,3,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,035h,02ch,033h,02ch,031h,032h,02ch,036h,02ch,030h	;a9c1
	defb 000h	;a9d1
l40560_fin:
; "BRAIN", igual
l40570:
	defw l40570_fin,40570		;a9d2   40570
	defb 084h,020h,031h,030h,02ch,033h,031h,02ch,031h,039h,02ch,033h,037h,02ch,032h,034h,02ch,031h,038h,02ch,033h,031h,02ch,032h	;a9d6   DATA 10,31,19,37,24,18,31,20,20,26,2,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,036h,02ch,032h,02ch,031h,032h,02ch,036h,02ch,030h	;a9ee
	defb 000h	;a9fe
l40570_fin:
; "BRAIN", igual
l40580:
	defw l40580_fin,40580		;a9ff   40580
	defb 084h,020h,031h,030h,02ch,033h,030h,02ch,032h,030h,02ch,033h,036h,02ch,032h,034h,02ch,032h,030h,02ch,033h,030h,02ch,032h	;aa03   DATA 10,30,20,36,24,20,30,20,20,27,1,12,6,0
	defb 030h,02ch,032h,030h,02ch,032h,037h,02ch,031h,02ch,031h,032h,02ch,036h,02ch,030h	;aa1b
	defb 000h	;aa2b
l40580_fin:
; "BRAIN", igual
l40590:
	defw l40590_fin,40590		;aa2c   40590
	defb 084h,020h,031h,030h,02ch,033h,031h,02ch,031h,039h,02ch,033h,035h,02ch,032h,035h,02ch,032h,030h,02ch,033h,030h,02ch,032h	;aa30   DATA 10,31,19,35,25,20,30,20,20,40,6,0
	defb 030h,02ch,032h,030h,02ch,034h,030h,02ch,036h,02ch,030h	;aa48
	defb 000h	;aa53
l40590_fin:
; "BRAIN", igual
l40600:
	defw l40600_fin,40600		;aa54   40600
	defb 084h,020h,031h,030h,02ch,033h,033h,02ch,031h,037h,02ch,033h,034h,02ch,032h,036h,02ch,032h,030h,02ch,033h,030h,02ch,032h	;aa58   DATA 10,33,17,34,26,20,30,20,20,40,6,0
	defb 030h,02ch,032h,030h,02ch,034h,030h,02ch,036h,02ch,030h	;aa70
	defb 000h	;aa7b
l40600_fin:
; "BRAIN", igual
l40610:
	defw l40610_fin,40610		;aa7c   40610
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,033h,030h,02ch,032h,039h,02ch,032h,032h,02ch,032h,039h,02ch,032h	;aa80   DATA 10,36,14,30,29,22,29,20,20,12,1,27,6,0
	defb 030h,02ch,032h,030h,02ch,031h,032h,02ch,031h,02ch,032h,037h,02ch,036h,02ch,030h	;aa98
	defb 000h	;aaa8
l40610_fin:
; "BRAIN", igual
l40620:
	defw l40620_fin,40620		;aaa9   40620
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,031h,032h,02ch,036h,02ch,031h,032h,02ch,032h,039h,02ch,032h,032h	;aaad   DATA 10,37,13,12,6,12,29,22,29,20,20,12,2,26,6,0
	defb 02ch,032h,039h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,032h,02ch,032h,036h,02ch,036h,02ch,030h	;aac5
	defb 000h	;aada
l40620_fin:
; "BRAIN", igual
l40630:
	defw l40630_fin,40630		;aadb   40630
	defb 084h,020h,031h,030h,02ch,033h,038h,02ch,031h,032h,02ch,031h,032h,02ch,036h,02ch,031h,032h,02ch,032h,038h,02ch,032h,034h	;aadf   DATA 10,38,12,12,6,12,28,24,28,20,20,12,3,25,6,0
	defb 02ch,032h,038h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,033h,02ch,032h,035h,02ch,036h,02ch,030h	;aaf7
	defb 000h	;ab0c
l40630_fin:
; "BRAIN", igual
l40640:
	defw l40640_fin,40640		;ab0d   40640
	defb 084h,020h,031h,030h,02ch,033h,039h,02ch,031h,031h,02ch,031h,032h,02ch,037h,02ch,031h,031h,02ch,032h,038h,02ch,032h,034h	;ab11   DATA 10,39,11,12,7,11,28,24,28,20,20,12,4,24,6,0
	defb 02ch,032h,038h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,034h,02ch,032h,034h,02ch,036h,02ch,030h	;ab29
	defb 000h	;ab3e
l40640_fin:
; "BRAIN", igual
l40650:
	defw l40650_fin,40650		;ab3f   40650
	defb 084h,020h,031h,030h,02ch,033h,039h,02ch,031h,031h,02ch,031h,032h,02ch,037h,02ch,031h,031h,02ch,032h,037h,02ch,032h,036h	;ab43   DATA 10,39,11,12,7,11,27,26,27,20,20,12,5,23,6,0
	defb 02ch,032h,037h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,035h,02ch,032h,033h,02ch,036h,02ch,030h	;ab5b
	defb 000h	;ab70
l40650_fin:
; "BRAIN", igual
l40660:
	defw l40660_fin,40660		;ab71   40660
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,038h,02ch,031h,030h,02ch,032h,037h,02ch,032h,036h	;ab75   DATA 10,40,10,12,8,10,27,26,27,20,20,12,6,22,6,0
	defb 02ch,032h,037h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,036h,02ch,032h,032h,02ch,036h,02ch,030h	;ab8d
	defb 000h	;aba2
l40660_fin:
; "BRAIN", igual
l40665:
	defw l40665_fin,40665		;aba3   40665
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,039h,02ch,031h,030h,02ch,032h,035h,02ch,032h,038h	;aba7   DATA 10,40,10,12,9,10,25,28,26,20,20,12,8,20,6,0
	defb 02ch,032h,036h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,038h,02ch,032h,030h,02ch,036h,02ch,030h	;abbf
	defb 000h	;abd4
l40665_fin:
; "BRAIN", igual
l40670:
	defw l40670_fin,40670		;abd5   40670
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,031h,030h,02ch,031h,030h,02ch,032h,034h,02ch,032h	;abd9   DATA 10,40,10,12,10,10,24,28,26,20,20,12,9,19,6,0
	defb 038h,02ch,032h,036h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,039h,02ch,031h,039h,02ch,036h,02ch,030h	;abf1
	defb 000h	;ac07
l40670_fin:
; "BRAIN", igual
l40680:
	defw l40680_fin,40680		;ac08   40680
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,031h,031h,02ch,031h,030h,02ch,032h,032h,02ch,033h	;ac0c   DATA 10,40,10,12,11,10,22,30,25,20,20,12,10,18,6,0
	defb 030h,02ch,032h,035h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,031h,030h,02ch,031h,038h,02ch,036h,02ch,030h	;ac24
	defb 000h	;ac3b
l40680_fin:
; "BRAIN", igual
l40690:
	defw l40690_fin,40690		;ac3c   40690
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,031h,031h,02ch,031h,030h,02ch,032h,032h,02ch,033h	;ac40   DATA 10,40,10,12,11,10,22,30,25,20,20,12,11,17,6,0
	defb 030h,02ch,032h,035h,02ch,032h,030h,02ch,032h,030h,02ch,031h,032h,02ch,031h,031h,02ch,031h,037h,02ch,036h,02ch,030h	;ac58
	defb 000h	;ac6f
l40690_fin:
; "BRAIN", igual
l40700:
	defw l40700_fin,40700		;ac70   40700
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,031h,031h,02ch,031h,031h,02ch,032h,030h,02ch,033h	;ac74   DATA 10,40,10,12,11,11,20,32,19,30,15,12,12,16,6,0
	defb 032h,02ch,031h,039h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,032h,02ch,031h,036h,02ch,036h,02ch,030h	;ac8c
	defb 000h	;aca3
l40700_fin:
; "BRAIN", igual
l40710:
	defw l40710_fin,40710		;aca4   40710
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,031h,031h,02ch,031h,032h,02ch,031h,039h,02ch,033h	;aca8   DATA 10,40,10,12,11,12,19,32,19,30,15,12,13,15,6,0
	defb 032h,02ch,031h,039h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,033h,02ch,031h,035h,02ch,036h,02ch,030h	;acc0
	defb 000h	;acd7
l40710_fin:
; "BRAIN", igual
l40720:
	defw l40720_fin,40720		;acd8   40720
	defb 084h,020h,031h,030h,02ch,034h,030h,02ch,031h,030h,02ch,031h,032h,02ch,031h,031h,02ch,031h,032h,02ch,031h,038h,02ch,033h	;acdc   DATA 10,40,10,12,11,12,18,34,18,30,15,12,14,14,6,0
	defb 034h,02ch,031h,038h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,034h,02ch,031h,034h,02ch,036h,02ch,030h	;acf4
	defb 000h	;ad0b
l40720_fin:
; "BRAIN", igual
l40730:
	defw l40730_fin,40730		;ad0c   40730
	defb 084h,020h,031h,030h,02ch,033h,039h,02ch,031h,031h,02ch,031h,032h,02ch,031h,031h,02ch,031h,033h,02ch,031h,037h,02ch,033h	;ad10   DATA 10,39,11,12,11,13,17,34,18,30,15,12,15,13,6,0
	defb 034h,02ch,031h,038h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,035h,02ch,031h,033h,02ch,036h,02ch,030h	;ad28
	defb 000h	;ad3f
l40730_fin:
; "BRAIN", igual
l40740:
	defw l40740_fin,40740		;ad40   40740
	defb 084h,020h,031h,030h,02ch,033h,039h,02ch,031h,031h,02ch,031h,032h,02ch,031h,031h,02ch,031h,033h,02ch,031h,037h,02ch,033h	;ad44   DATA 10,39,11,12,11,13,17,34,18,30,15,12,16,12,6,0
	defb 034h,02ch,031h,038h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;ad5c
	defb 000h	;ad73
l40740_fin:
; "BRAIN", igual
l40750:
	defw l40750_fin,40750		;ad74   40750
	defb 084h,020h,031h,030h,02ch,033h,038h,02ch,031h,032h,02ch,031h,032h,02ch,031h,031h,02ch,031h,034h,02ch,031h,035h,02ch,033h	;ad78   DATA 10,38,12,12,11,14,15,36,17,30,15,12,16,12,6,0
	defb 036h,02ch,031h,037h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;ad90
	defb 000h	;ada7
l40750_fin:
; "BRAIN", igual
l40760:
	defw l40760_fin,40760		;ada8   40760
	defb 084h,020h,031h,030h,02ch,033h,037h,02ch,031h,033h,02ch,031h,032h,02ch,031h,031h,02ch,031h,035h,02ch,031h,034h,02ch,033h	;adac   DATA 10,37,13,12,11,15,14,36,17,30,15,12,16,12,6,0
	defb 036h,02ch,031h,037h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;adc4
	defb 000h	;addb
l40760_fin:
; "BRAIN", igual
l40770:
	defw l40770_fin,40770		;addc   40770
	defb 084h,020h,031h,030h,02ch,033h,036h,02ch,031h,034h,02ch,031h,032h,02ch,031h,031h,02ch,031h,035h,02ch,031h,033h,02ch,033h	;ade0   DATA 10,36,14,12,11,15,13,38,16,30,15,12,16,12,6,0
	defb 038h,02ch,031h,036h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;adf8
	defb 000h	;ae0f
l40770_fin:
; "BRAIN", igual
l40780:
	defw l40780_fin,40780		;ae10   40780
	defb 084h,020h,031h,030h,02ch,033h,035h,02ch,031h,035h,02ch,031h,032h,02ch,031h,031h,02ch,031h,036h,02ch,031h,032h,02ch,033h	;ae14   DATA 10,35,15,12,11,16,12,38,16,30,15,12,16,12,6,0
	defb 038h,02ch,031h,036h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;ae2c
	defb 000h	;ae43
l40780_fin:
; "BRAIN", igual
l40790:
	defw l40790_fin,40790		;ae44   40790
	defb 084h,020h,031h,030h,02ch,033h,033h,02ch,031h,037h,02ch,031h,032h,02ch,031h,031h,02ch,031h,037h,02ch,031h,030h,02ch,034h	;ae48   DATA 10,33,17,12,11,17,10,40,15,30,15,12,16,12,6,0
	defb 030h,02ch,031h,035h,02ch,033h,030h,02ch,031h,035h,02ch,031h,032h,02ch,031h,036h,02ch,031h,032h,02ch,036h,02ch,030h	;ae60
	defb 000h	;ae77
l40790_fin:
; "BRAIN", igual
l40800:
	defw l40800_fin,40800		;ae78   40800
	defb 084h,020h,032h,035h,035h,02ch,030h	;ae7c   DATA 255,0
	defb 000h	;ae83
l40800_fin:
; "BRAIN", igual
l40810:
	defw l40810_fin,40810		;ae84   40810
	defb 084h,020h,032h,035h,035h,02ch,030h	;ae88   DATA 255,0
	defb 000h	;ae8f
l40810_fin:
; "BRAIN", igual
l40820:
	defw l40820_fin,40820		;ae90   40820
	defb 084h,020h,032h,035h,035h,02ch,030h	;ae94   DATA 255,0
	defb 000h	;ae9b
l40820_fin:
; "BRAIN", igual
l40830:
	defw l40830_fin,40830		;ae9c   40830
	defb 084h,020h,032h,035h,035h,02ch,030h	;aea0   DATA 255,0
	defb 000h	;aea7
l40830_fin:
; "BRAIN", igual
l40840:
	defw l40840_fin,40840		;aea8   40840
	defb 084h,020h,032h,035h,035h,02ch,030h	;aeac   DATA 255,0
	defb 000h	;aeb3
l40840_fin:
; Letrero del autor: letras
l50000:
	defw l50000_fin,50000		;aeb4   50000
	defb 03ah,08fh,0e6h,02dh,02dh,066h,06fh,06eh,074h,02dh,02dh	;aeb8   '--font--
	defb 000h	;aec3
l50000_fin:
; Los numeros del 1 al 8, calados
l50010:
	defw l50010_fin,50010		;aec4   50010
	defb 084h,020h,046h,046h,02ch,043h,031h,02ch,042h,045h,02ch,042h,045h,02ch,046h,039h,02ch,045h,037h,02ch,044h,046h,02ch,038h	;aec8   DATA FF,C1,BE,BE,F9,E7,DF,80
	defb 030h	;aee0
	defb 000h	;aee1
l50010_fin:
; Los numeros del 1 al 8, calados
l50020:
	defw l50020_fin,50020		;aee2   50020
	defb 084h,020h,046h,046h,02ch,038h,030h,02ch,042h,046h,02ch,042h,046h,02ch,038h,031h,02ch,046h,045h,02ch,042h,045h,02ch,043h	;aee6   DATA FF,80,BF,BF,81,FE,BE,C1
	defb 031h	;aefe
	defb 000h	;aeff
l50020_fin:
; Los numeros del 1 al 8, calados
l50030:
	defw l50030_fin,50030		;af00   50030
	defb 084h,020h,046h,046h,02ch,043h,031h,02ch,042h,045h,02ch,046h,045h,02ch,045h,031h,02ch,046h,045h,02ch,042h,045h,02ch,043h	;af04   DATA FF,C1,BE,FE,E1,FE,BE,C1
	defb 031h	;af1c
	defb 000h	;af1d
l50030_fin:
; Los numeros del 1 al 8, calados
l50040:
	defw l50040_fin,50040		;af1e   50040
	defb 084h,020h,046h,046h,02ch,046h,037h,02ch,045h,037h,02ch,044h,037h,02ch,046h,037h,02ch,046h,037h,02ch,046h,037h,02ch,043h	;af22   DATA FF,F7,E7,D7,F7,F7,F7,C3
	defb 033h	;af3a
	defb 000h	;af3b
l50040_fin:
; Los numeros del 1 al 8, calados
l50050:
	defw l50050_fin,50050		;af3c   50050
	defb 084h,020h,046h,046h,02ch,046h,042h,02ch,046h,033h,02ch,045h,042h,02ch,044h,042h,02ch,038h,030h,02ch,046h,042h,02ch,046h	;af40   DATA FF,FB,F3,EB,DB,80,FB,FB
	defb 042h	;af58
	defb 000h	;af59
l50050_fin:
; Los numeros del 1 al 8, calados
l50060:
	defw l50060_fin,50060		;af5a   50060
	defb 084h,020h,046h,046h,02ch,043h,031h,02ch,042h,045h,02ch,042h,046h,02ch,038h,031h,02ch,042h,045h,02ch,042h,045h,02ch,043h	;af5e   DATA FF,C1,BE,BF,81,BE,BE,C1
	defb 031h	;af76
	defb 000h	;af77
l50060_fin:
; Los numeros del 1 al 8, calados
l50070:
	defw l50070_fin,50070		;af78   50070
	defb 084h,020h,046h,046h,02ch,043h,031h,02ch,042h,045h,02ch,042h,045h,02ch,043h,031h,02ch,042h,045h,02ch,042h,045h,02ch,043h	;af7c   DATA FF,C1,BE,BE,C1,BE,BE,C1
	defb 031h	;af94
	defb 000h	;af95
l50070_fin:
; Los numeros del 1 al 8, calados
l50080:
	defw l50080_fin,50080		;af96   50080
	defb 084h,020h,046h,046h,02ch,038h,031h,02ch,042h,045h,02ch,046h,045h,02ch,046h,044h,02ch,046h,042h,02ch,046h,037h,02ch,045h	;af9a   DATA FF,81,BE,FE,FD,FB,F7,EF
	defb 046h	;afb2
	defb 000h	;afb3
l50080_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50090:
	defw l50090_fin,50090		;afb4   50090
	defb 084h,020h,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h	;afb8   DATA FF,FF,FF,FF,FF,FF,FF,FF
	defb 046h	;afd0
	defb 000h	;afd1
l50090_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50100:
	defw l50100_fin,50100		;afd2   50100
	defb 084h,020h,031h,038h,02ch,039h,039h,02ch,042h,044h,02ch,036h,045h,02ch,037h,036h,02ch,037h,045h,02ch,037h,045h,02ch,030h	;afd6   DATA 18,99,BD,6E,76,7E,7E,00
	defb 030h	;afee
	defb 000h	;afef
l50100_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50110:
	defw l50110_fin,50110		;aff0   50110
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,046h,046h,02ch,030h,030h,02ch,030h	;aff4   DATA 00,00,00,00,00,FF,00,00
	defb 030h	;b00c
	defb 000h	;b00d
l50110_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50120:
	defw l50120_fin,50120		;b00e   50120
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,046h,046h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b012   DATA 00,00,FF,00,00,00,00,00
	defb 030h	;b02a
	defb 000h	;b02b
l50120_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50130:
	defw l50130_fin,50130		;b02c   50130
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,033h,046h,02ch,032h,030h,02ch,032h,030h,02ch,032h,030h,02ch,032h,030h,02ch,032h	;b030   DATA 00,00,3F,20,20,20,20,20
	defb 030h	;b048
	defb 000h	;b049
l50130_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50140:
	defw l50140_fin,50140		;b04a   50140
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,046h,043h,02ch,030h,034h,02ch,030h,034h,02ch,030h,034h,02ch,030h,034h,02ch,030h	;b04e   DATA 00,00,FC,04,04,04,04,04
	defb 034h	;b066
	defb 000h	;b067
l50140_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50150:
	defw l50150_fin,50150		;b068   50150
	defb 084h,020h,032h,030h,02ch,032h,030h,02ch,032h,030h,02ch,032h,030h,02ch,032h,030h,02ch,033h,046h,02ch,030h,030h,02ch,030h	;b06c   DATA 20,20,20,20,20,3F,00,00
	defb 030h	;b084
	defb 000h	;b085
l50150_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50160:
	defw l50160_fin,50160		;b086   50160
	defb 084h,020h,030h,034h,02ch,030h,034h,02ch,030h,034h,02ch,030h,034h,02ch,030h,034h,02ch,046h,043h,02ch,030h,030h,02ch,030h	;b08a   DATA 04,04,04,04,04,FC,00,00
	defb 030h	;b0a2
	defb 000h	;b0a3
l50160_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50250:
	defw l50250_fin,50250		;b0a4   50250
	defb 084h,020h,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h	;b0a8   DATA FF,FF,FF,FF,FF,FF,FF,FF
	defb 046h	;b0c0
	defb 000h	;b0c1
l50250_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50260:
	defw l50260_fin,50260		;b0c2   50260
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b0c6   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b0de
	defb 000h	;b0df
l50260_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50270:
	defw l50270_fin,50270		;b0e0   50270
	defb 084h,020h,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,030h,030h,02ch,030h	;b0e4   DATA FF,FF,FF,FF,FF,FF,00,00
	defb 030h	;b0fc
	defb 000h	;b0fd
l50270_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50280:
	defw l50280_fin,50280		;b0fe   50280
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h	;b102   DATA 00,00,FF,FF,FF,FF,FF,FF
	defb 046h	;b11a
	defb 000h	;b11b
l50280_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50290:
	defw l50290_fin,50290		;b11c   50290
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,033h	;b120   DATA 00,00,3F,3F,3F,3F,3F,3F
	defb 046h	;b138
	defb 000h	;b139
l50290_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50300:
	defw l50300_fin,50300		;b13a   50300
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,046h	;b13e   DATA 00,00,FC,FC,FC,FC,FC,FC
	defb 043h	;b156
	defb 000h	;b157
l50300_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50310:
	defw l50310_fin,50310		;b158   50310
	defb 084h,020h,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,033h,046h,02ch,030h,030h,02ch,030h	;b15c   DATA 3F,3F,3F,3F,3F,3F,00,00
	defb 030h	;b174
	defb 000h	;b175
l50310_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50320:
	defw l50320_fin,50320		;b176   50320
	defb 084h,020h,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,046h,043h,02ch,030h,030h,02ch,030h	;b17a   DATA FC,FC,FC,FC,FC,FC,00,00
	defb 030h	;b192
	defb 000h	;b193
l50320_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50410:
	defw l50410_fin,50410		;b194   50410
	defb 084h,020h,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h	;b198   DATA FF,FF,FF,FF,FF,FF,FF,FF
	defb 046h	;b1b0
	defb 000h	;b1b1
l50410_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50420:
	defw l50420_fin,50420		;b1b2   50420
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b1b6   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b1ce
	defb 000h	;b1cf
l50420_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50430:
	defw l50430_fin,50430		;b1d0   50430
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b1d4   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b1ec
	defb 000h	;b1ed
l50430_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50440:
	defw l50440_fin,50440		;b1ee   50440
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b1f2   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b20a
	defb 000h	;b20b
l50440_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50450:
	defw l50450_fin,50450		;b20c   50450
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b210   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b228
	defb 000h	;b229
l50450_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50460:
	defw l50460_fin,50460		;b22a   50460
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b22e   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b246
	defb 000h	;b247
l50460_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50470:
	defw l50470_fin,50470		;b248   50470
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b24c   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b264
	defb 000h	;b265
l50470_fin:
; El dibujo de la palanca, encendido y apagado, y las dos marcas de quien ya no juega
l50480:
	defw l50480_fin,50480		;b266   50480
	defb 084h,020h,033h,043h,02ch,037h,045h,02ch,035h,041h,02ch,037h,045h,02ch,033h,043h,02ch,033h,043h,02ch,031h,038h,02ch,030h	;b26a   DATA 3C,7E,5A,7E,3C,3C,18,00
	defb 030h	;b282
	defb 000h	;b283
l50480_fin:
; La flecha del que juega
l50570:
	defw l50570_fin,50570		;b284   50570
	defb 084h,020h,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h	;b288   DATA FF,FF,FF,FF,FF,FF,FF,FF
	defb 046h	;b2a0
	defb 000h	;b2a1
l50570_fin:
; La flecha del que juega
l50580:
	defw l50580_fin,50580		;b2a2   50580
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b2a6   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b2be
	defb 000h	;b2bf
l50580_fin:
; La flecha del que juega
l50590:
	defw l50590_fin,50590		;b2c0   50590
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b2c4   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b2dc
	defb 000h	;b2dd
l50590_fin:
; La flecha del que juega
l50600:
	defw l50600_fin,50600		;b2de   50600
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b2e2   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b2fa
	defb 000h	;b2fb
l50600_fin:
; La flecha del que juega
l50610:
	defw l50610_fin,50610		;b2fc   50610
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b300   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b318
	defb 000h	;b319
l50610_fin:
; La flecha del que juega
l50620:
	defw l50620_fin,50620		;b31a   50620
	defb 084h,020h,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;b31e   DATA 00,00,00,00,00,00,00,00
	defb 030h	;b336
	defb 000h	;b337
l50620_fin:
; La flecha del que juega
l50630:
	defw l50630_fin,50630		;b338   50630
	defb 084h,020h,030h,038h,02ch,030h,034h,02ch,030h,032h,02ch,046h,046h,02ch,030h,032h,02ch,030h,034h,02ch,030h,038h,02ch,030h	;b33c   DATA 08,04,02,FF,02,04,08,00
	defb 030h	;b354
	defb 000h	;b355
l50630_fin:
; La flecha del que juega
l50640:
	defw l50640_fin,50640		;b356   50640
	defb 084h,020h,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h,046h,02ch,046h	;b35a   DATA FF,FF,FF,FF,FF,FF,FF,FF
	defb 046h	;b372
	defb 000h	;b373
l50640_fin:
; Letrero del autor: colores
l50650:
	defw l50650_fin,50650		;b374   50650
	defb 03ah,08fh,0e6h,02dh,02dh,063h,06fh,06ch,06fh,072h,02dh,02dh	;b378   '--color--
	defb 000h	;b384
l50650_fin:
; Los colores de esos caracteres
l50660:
	defw l50660_fin,50660		;b385   50660
	defb 084h,020h,044h,02ch,038h,02ch,037h,02ch,043h,02ch,034h,02ch,044h,02ch,041h,02ch,038h,02ch,032h,02ch,037h,02ch,039h,02ch	;b389   DATA D,8,7,C,4,D,A,8,2,7,9,C
	defb 043h	;b3a1
	defb 000h	;b3a2
l50660_fin:
; Letrero del autor: 3 casillas
l53000:
	defw l53000_fin,53000		;b3a3   53000
	defb 03ah,08fh,0e6h,02dh,02dh,033h,020h,073h,065h,06ch,06ch,073h,02dh,02dh	;b3a7   '--3 sells--
	defb 000h	;b3b5
l53000_fin:
; Que casilla da cada direccion, sin boton y con el. -1, ninguna
l53010:
	defw l53010_fin,53010		;b3b6   53010
	defb 084h,020h,02dh,031h,02ch,030h,02ch,02dh,031h,02ch,032h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,031h,02ch,02dh	;b3ba   DATA -1,0,-1,2,-1,-1,-1,1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1
	defb 031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh	;b3d2
	defb 031h,02ch,02dh,031h	;b3ea
	defb 000h	;b3ee
l53010_fin:
; Donde va cada mano
l53020:
	defw l53020_fin,53020		;b3ef   53020
	defb 084h,020h,037h,032h,02ch,034h,030h,02ch,032h,034h,02ch,031h,030h,034h,02ch,031h,032h,030h,02ch,031h,030h,034h	;b3f3   DATA 72,40,24,104,120,104
	defb 000h	;b409
l53020_fin:
; Donde va cada casilla
l53030:
	defw l53030_fin,53030		;b40a   53030
	defb 084h,020h,038h,02ch,034h,02ch,032h,02ch,031h,032h,02ch,031h,034h,02ch,031h,032h	;b40e   DATA 8,4,2,12,14,12
	defb 000h	;b41e
l53030_fin:
; Color, caracter y nota: do, mi, sol
l53040:
	defw l53040_fin,53040		;b41f   53040
	defb 084h,020h,038h,02ch,044h,038h,02ch,04fh,033h,043h,02ch,034h,02ch,043h,030h,02ch,04fh,033h,045h,02ch,031h,030h,02ch,044h	;b423   DATA 8,D8,O3C,4,C0,O3E,10,D0,O3G
	defb 030h,02ch,04fh,033h,047h	;b43b
	defb 000h	;b440
l53040_fin:
; Que direcciones se encienden
l53050:
	defw l53050_fin,53050		;b441   53050
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b445   DATA 1,1,1,0,0,0,0,0
	defb 000h	;b456
l53050_fin:
; 4 casillas: anade el si, abajo
l54000:
	defw l54000_fin,54000		;b457   54000
	defb 03ah,08fh,0e6h,02dh,02dh,034h,020h,073h,065h,06ch,06ch,073h,02dh,02dh	;b45b   '--4 sells--
	defb 000h	;b469
l54000_fin:
; 4 casillas: anade el si, abajo
l54010:
	defw l54010_fin,54010		;b46a   54010
	defb 084h,020h,02dh,031h,02ch,030h,02ch,02dh,031h,02ch,032h,02ch,02dh,031h,02ch,033h,02ch,02dh,031h,02ch,031h,02ch,02dh,031h	;b46e   DATA -1,0,-1,2,-1,3,-1,1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1
	defb 02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h	;b486
	defb 02ch,02dh,031h	;b49e
	defb 000h	;b4a1
l54010_fin:
; 4 casillas: anade el si, abajo
l54020:
	defw l54020_fin,54020		;b4a2   54020
	defb 084h,020h,037h,032h,02ch,034h,030h,02ch,032h,034h,02ch,038h,038h,02ch,031h,032h,030h,02ch,038h,038h,02ch,037h,032h,02ch	;b4a6   DATA 72,40,24,88,120,88,72,136
	defb 031h,033h,036h	;b4be
	defb 000h	;b4c1
l54020_fin:
; 4 casillas: anade el si, abajo
l54030:
	defw l54030_fin,54030		;b4c2   54030
	defb 084h,020h,038h,02ch,034h,02ch,032h,02ch,031h,030h,02ch,031h,034h,02ch,031h,030h,02ch,038h,02ch,031h,036h	;b4c6   DATA 8,4,2,10,14,10,8,16
	defb 000h	;b4db
l54030_fin:
; 4 casillas: anade el si, abajo
l54040:
	defw l54040_fin,54040		;b4dc   54040
	defb 084h,020h,038h,02ch,044h,038h,02ch,04fh,033h,043h,02ch,034h,02ch,043h,030h,02ch,04fh,033h,045h,02ch,031h,030h,02ch,044h	;b4e0   DATA 8,D8,O3C,4,C0,O3E,10,D0,O3G,2,E0,O3B
	defb 030h,02ch,04fh,033h,047h,02ch,032h,02ch,045h,030h,02ch,04fh,033h,042h	;b4f8
	defb 000h	;b506
l54040_fin:
; 4 casillas: anade el si, abajo
l54050:
	defw l54050_fin,54050		;b507   54050
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b50b   DATA 1,1,1,1,0,0,0,0
	defb 000h	;b51c
l54050_fin:
; 5 casillas: anade el do agudo, con el boton
l55000:
	defw l55000_fin,55000		;b51d   55000
	defb 03ah,08fh,0e6h,02dh,02dh,035h,020h,073h,065h,06ch,06ch,073h,02dh,02dh	;b521   '--5 sells--
	defb 000h	;b52f
l55000_fin:
; 5 casillas: anade el do agudo, con el boton
l55010:
	defw l55010_fin,55010		;b530   55010
	defb 084h,020h,02dh,031h,02ch,030h,02ch,02dh,031h,02ch,032h,02ch,02dh,031h,02ch,033h,02ch,02dh,031h,02ch,031h,02ch,02dh,031h	;b534   DATA -1,0,-1,2,-1,3,-1,1,-1,-1,4,-1,-1,-1,-1,-1,-1,-1
	defb 02ch,02dh,031h,02ch,034h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch	;b54c
	defb 02dh,031h	;b564
	defb 000h	;b566
l55010_fin:
; 5 casillas: anade el do agudo, con el boton
l55020:
	defw l55020_fin,55020		;b567   55020
	defb 084h,020h,037h,032h,02ch,031h,036h,02ch,033h,032h,02ch,035h,036h,02ch,031h,031h,032h,02ch,035h,036h,02ch,037h,032h,02ch	;b56b   DATA 72,16,32,56,112,56,72,96,72,152
	defb 039h,036h,02ch,037h,032h,02ch,031h,035h,032h	;b583
	defb 000h	;b58c
l55020_fin:
; 5 casillas: anade el do agudo, con el boton
l55030:
	defw l55030_fin,55030		;b58d   55030
	defb 084h,020h,038h,02ch,031h,02ch,033h,02ch,036h,02ch,031h,033h,02ch,036h,02ch,038h,02ch,031h,031h,02ch,038h,02ch,031h,038h	;b591   DATA 8,1,3,6,13,6,8,11,8,18
	defb 000h	;b5a9
l55030_fin:
; 5 casillas: anade el do agudo, con el boton
l55040:
	defw l55040_fin,55040		;b5aa   55040
	defb 084h,020h,038h,02ch,044h,038h,02ch,04fh,033h,043h,02ch,034h,02ch,043h,030h,02ch,04fh,033h,045h,02ch,031h,030h,02ch,044h	;b5ae   DATA 8,D8,O3C,4,C0,O3E,10,D0,O3G,2,E0,O3B,13,C8,O5C
	defb 030h,02ch,04fh,033h,047h,02ch,032h,02ch,045h,030h,02ch,04fh,033h,042h,02ch,031h,033h,02ch,043h,038h,02ch,04fh,035h,043h	;b5c6
	defb 000h	;b5de
l55040_fin:
; 5 casillas: anade el do agudo, con el boton
l55050:
	defw l55050_fin,55050		;b5df   55050
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h	;b5e3   DATA 1,1,1,1,1,0,0,0
	defb 000h	;b5f4
l55050_fin:
; 6 casillas: el do y el mi agudos, con el boton y a los lados
l56000:
	defw l56000_fin,56000		;b5f5   56000
	defb 03ah,08fh,0e6h,02dh,02dh,036h,020h,073h,065h,06ch,06ch,073h,02dh,02dh	;b5f9   '--6 sells--
	defb 000h	;b607
l56000_fin:
; 6 casillas: el do y el mi agudos, con el boton y a los lados
l56010:
	defw l56010_fin,56010		;b608   56010
	defb 084h,020h,02dh,031h,02ch,030h,02ch,02dh,031h,02ch,032h,02ch,02dh,031h,02ch,033h,02ch,02dh,031h,02ch,031h,02ch,02dh,031h	;b60c   DATA -1,0,-1,2,-1,3,-1,1,-1,-1,-1,-1,5,-1,-1,-1,4,-1
	defb 02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,035h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,034h,02ch,02dh	;b624
	defb 031h	;b63c
	defb 000h	;b63d
l56010_fin:
; 6 casillas: el do y el mi agudos, con el boton y a los lados
l56020:
	defw l56020_fin,56020		;b63e   56020
	defb 084h,020h,037h,032h,02ch,031h,036h,02ch,033h,032h,02ch,035h,036h,02ch,031h,031h,032h,02ch,035h,036h,02ch,037h,032h,02ch	;b642   DATA 72,16,32,56,112,56,72,96,32,152,112,152
	defb 039h,036h,02ch,033h,032h,02ch,031h,035h,032h,02ch,031h,031h,032h,02ch,031h,035h,032h	;b65a
	defb 000h	;b66b
l56020_fin:
; 6 casillas: el do y el mi agudos, con el boton y a los lados
l56030:
	defw l56030_fin,56030		;b66c   56030
	defb 084h,020h,038h,02ch,031h,02ch,033h,02ch,036h,02ch,031h,033h,02ch,036h,02ch,038h,02ch,031h,031h,02ch,033h,02ch,031h,038h	;b670   DATA 8,1,3,6,13,6,8,11,3,18,13,18
	defb 02ch,031h,033h,02ch,031h,038h	;b688
	defb 000h	;b68e
l56030_fin:
; 6 casillas: el do y el mi agudos, con el boton y a los lados
l56040:
	defw l56040_fin,56040		;b68f   56040
	defb 084h,020h,038h,02ch,044h,038h,02ch,04fh,033h,043h,02ch,034h,02ch,043h,030h,02ch,04fh,033h,045h,02ch,031h,030h,02ch,044h	;b693   DATA 8,D8,O3C,4,C0,O3E,10,D0,O3G,2,E0,O3B,13,C8,O5C,7,E8,O5E
	defb 030h,02ch,04fh,033h,047h,02ch,032h,02ch,045h,030h,02ch,04fh,033h,042h,02ch,031h,033h,02ch,043h,038h,02ch,04fh,035h,043h	;b6ab
	defb 02ch,037h,02ch,045h,038h,02ch,04fh,035h,045h	;b6c3
	defb 000h	;b6cc
l56040_fin:
; 6 casillas: el do y el mi agudos, con el boton y a los lados
l56050:
	defw l56050_fin,56050		;b6cd   56050
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,030h,02ch,031h,02ch,031h,02ch,030h	;b6d1   DATA 1,1,1,1,0,1,1,0
	defb 000h	;b6e2
l56050_fin:
; 7 casillas: anade el sol agudo
l57000:
	defw l57000_fin,57000		;b6e3   57000
	defb 03ah,08fh,0e6h,02dh,02dh,037h,020h,073h,065h,06ch,06ch,073h,02dh,02dh	;b6e7   '--7 sells--
	defb 000h	;b6f5
l57000_fin:
; 7 casillas: anade el sol agudo
l57010:
	defw l57010_fin,57010		;b6f6   57010
	defb 084h,020h,02dh,031h,02ch,030h,02ch,02dh,031h,02ch,032h,02ch,02dh,031h,02ch,033h,02ch,02dh,031h,02ch,031h,02ch,02dh,031h	;b6fa   DATA -1,0,-1,2,-1,3,-1,1,-1,-1,4,-1,6,-1,-1,-1,5,-1
	defb 02ch,02dh,031h,02ch,034h,02ch,02dh,031h,02ch,036h,02ch,02dh,031h,02ch,02dh,031h,02ch,02dh,031h,02ch,035h,02ch,02dh,031h	;b712
	defb 000h	;b72a
l57010_fin:
; 7 casillas: anade el sol agudo
l57020:
	defw l57020_fin,57020		;b72b   57020
	defb 084h,020h,037h,032h,02ch,038h,02ch,033h,032h,02ch,034h,030h,02ch,031h,031h,032h,02ch,034h,030h,02ch,037h,032h,02ch,037h	;b72f   DATA 72,8,32,40,112,40,72,72,72,128,32,160,112,160
	defb 032h,02ch,037h,032h,02ch,031h,032h,038h,02ch,033h,032h,02ch,031h,036h,030h,02ch,031h,031h,032h,02ch,031h,036h,030h	;b747
	defb 000h	;b75e
l57020_fin:
; 7 casillas: anade el sol agudo
l57030:
	defw l57030_fin,57030		;b75f   57030
	defb 084h,020h,038h,02ch,030h,02ch,033h,02ch,034h,02ch,031h,033h,02ch,034h,02ch,038h,02ch,038h,02ch,038h,02ch,031h,035h,02ch	;b763   DATA 8,0,3,4,13,4,8,8,8,15,3,19,13,19
	defb 033h,02ch,031h,039h,02ch,031h,033h,02ch,031h,039h	;b77b
	defb 000h	;b785
l57030_fin:
; 7 casillas: anade el sol agudo
l57040:
	defw l57040_fin,57040		;b786   57040
	defb 084h,020h,038h,02ch,044h,038h,02ch,04fh,033h,043h,02ch,034h,02ch,043h,030h,02ch,04fh,033h,045h,02ch,031h,030h,02ch,044h	;b78a   DATA 8,D8,O3C,4,C0,O3E,10,D0,O3G,2,E0,O3B,13,C8,O5C,7,E8,O5E,12,F8,O5G
	defb 030h,02ch,04fh,033h,047h,02ch,032h,02ch,045h,030h,02ch,04fh,033h,042h,02ch,031h,033h,02ch,043h,038h,02ch,04fh,035h,043h	;b7a2
	defb 02ch,037h,02ch,045h,038h,02ch,04fh,035h,045h,02ch,031h,032h,02ch,046h,038h,02ch,04fh,035h,047h	;b7ba
	defb 000h	;b7cd
l57040_fin:
; 7 casillas: anade el sol agudo
l57050:
	defw l57050_fin,57050		;b7ce   57050
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,030h	;b7d2   DATA 1,1,1,1,1,1,1,0
	defb 000h	;b7e3
l57050_fin:
; 8 casillas: anade el si agudo
l58000:
	defw l58000_fin,58000		;b7e4   58000
	defb 03ah,08fh,0e6h,02dh,02dh,038h,020h,073h,065h,06ch,06ch,073h,02dh,02dh	;b7e8   '--8 sells--
	defb 000h	;b7f6
l58000_fin:
; 8 casillas: anade el si agudo
l58010:
	defw l58010_fin,58010		;b7f7   58010
	defb 084h,020h,02dh,031h,02ch,030h,02ch,02dh,031h,02ch,032h,02ch,02dh,031h,02ch,033h,02ch,02dh,031h,02ch,031h,02ch,02dh,031h	;b7fb   DATA -1,0,-1,2,-1,3,-1,1,-1,-1,4,-1,6,-1,7,-1,5,-1
	defb 02ch,02dh,031h,02ch,034h,02ch,02dh,031h,02ch,036h,02ch,02dh,031h,02ch,037h,02ch,02dh,031h,02ch,035h,02ch,02dh,031h	;b813
	defb 000h	;b82a
l58010_fin:
; 8 casillas: anade el si agudo
l58020:
	defw l58020_fin,58020		;b82b   58020
	defb 084h,020h,037h,032h,02ch,038h,02ch,033h,032h,02ch,033h,032h,02ch,031h,031h,032h,02ch,033h,032h,02ch,037h,032h,02ch,035h	;b82f   DATA 72,8,32,32,112,32,72,56,72,112,32,136,112,136,72,160
	defb 036h,02ch,037h,032h,02ch,031h,031h,032h,02ch,033h,032h,02ch,031h,033h,036h,02ch,031h,031h,032h,02ch,031h,033h,036h,02ch	;b847
	defb 037h,032h,02ch,031h,036h,030h	;b85f
	defb 000h	;b865
l58020_fin:
; 8 casillas: anade el si agudo
l58030:
	defw l58030_fin,58030		;b866   58030
	defb 084h,020h,038h,02ch,030h,02ch,033h,02ch,033h,02ch,031h,033h,02ch,033h,02ch,038h,02ch,036h,02ch,038h,02ch,031h,033h,02ch	;b86a   DATA 8,0,3,3,13,3,8,6,8,13,3,16,13,16,8,19
	defb 033h,02ch,031h,036h,02ch,031h,033h,02ch,031h,036h,02ch,038h,02ch,031h,039h	;b882
	defb 000h	;b891
l58030_fin:
; 8 casillas: anade el si agudo
l58040:
	defw l58040_fin,58040		;b892   58040
	defb 084h,020h,038h,02ch,044h,038h,02ch,04fh,033h,043h,02ch,034h,02ch,043h,030h,02ch,04fh,033h,045h,02ch,031h,030h,02ch,044h	;b896   DATA 8,D8,O3C,4,C0,O3E,10,D0,O3G,2,E0,O3B,13,C8,O5C,7,E8,O5E,12,F8,O5G,9,F0,O5B
	defb 030h,02ch,04fh,033h,047h,02ch,032h,02ch,045h,030h,02ch,04fh,033h,042h,02ch,031h,033h,02ch,043h,038h,02ch,04fh,035h,043h	;b8ae
	defb 02ch,037h,02ch,045h,038h,02ch,04fh,035h,045h,02ch,031h,032h,02ch,046h,038h,02ch,04fh,035h,047h,02ch,039h,02ch,046h,030h	;b8c6
	defb 02ch,04fh,035h,042h	;b8de
	defb 000h	;b8e2
l58040_fin:
; 8 casillas: anade el si agudo
l58050:
	defw l58050_fin,58050		;b8e3   58050
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h	;b8e7   DATA 1,1,1,1,1,1,1,1
	defb 000h	;b8f8
l58050_fin:
; Letrero del autor: sprites
l60000:
	defw l60000_fin,60000		;b8f9   60000
	defb 03ah,08fh,0e6h,02dh,02dh,073h,070h,072h,069h,074h,065h,02dh,02dh	;b8fd   '--sprite--
	defb 000h	;b90a
l60000_fin:
; La mano abierta
l60010:
	defw l60010_fin,60010		;b90b   60010
	defb 084h,020h,030h,032h,02ch,030h,035h,02ch,032h,035h,02ch,035h,035h,02ch,035h,035h,02ch,034h,038h,02ch,034h,030h,02ch,032h	;b90f   DATA 02,05,25,55,55,48,40,20,10,08,08,09,09,09,09,09,20,50,52,55,55,89,01,02,04,08,88,48,48,48,48,48
	defb 030h,02ch,031h,030h,02ch,030h,038h,02ch,030h,038h,02ch,030h,039h,02ch,030h,039h,02ch,030h,039h,02ch,030h,039h,02ch,030h	;b927
	defb 039h,02ch,032h,030h,02ch,035h,030h,02ch,035h,032h,02ch,035h,035h,02ch,035h,035h,02ch,038h,039h,02ch,030h,031h,02ch,030h	;b93f
	defb 032h,02ch,030h,034h,02ch,030h,038h,02ch,038h,038h,02ch,034h,038h,02ch,034h,038h,02ch,034h,038h,02ch,034h,038h,02ch,034h	;b957
	defb 038h	;b96f
	defb 000h	;b970
l60010_fin:
; La misma, al reves: es la que se ve al encender la casilla
l60020:
	defw l60020_fin,60020		;b971   60020
	defb 084h,020h,046h,044h,02ch,046h,041h,02ch,044h,041h,02ch,041h,041h,02ch,041h,041h,02ch,042h,037h,02ch,042h,046h,02ch,044h	;b975   DATA FD,FA,DA,AA,AA,B7,BF,DF,EF,F7,F7,F6,F6,F6,F6,F6,DF,AF,AD,AA,AA,76,FE,FD,FB,F7,77,B7,B7,B7,B7,B7
	defb 046h,02ch,045h,046h,02ch,046h,037h,02ch,046h,037h,02ch,046h,036h,02ch,046h,036h,02ch,046h,036h,02ch,046h,036h,02ch,046h	;b98d
	defb 036h,02ch,044h,046h,02ch,041h,046h,02ch,041h,044h,02ch,041h,041h,02ch,041h,041h,02ch,037h,036h,02ch,046h,045h,02ch,046h	;b9a5
	defb 044h,02ch,046h,042h,02ch,046h,037h,02ch,037h,037h,02ch,042h,037h,02ch,042h,037h,02ch,042h,037h,02ch,042h,037h,02ch,042h	;b9bd
	defb 037h	;b9d5
	defb 000h	;b9d6
l60020_fin:
; La mano que senala hacia arriba
l60030:
	defw l60030_fin,60030		;b9d7   60030
	defb 084h,020h,033h,030h,02ch,033h,030h,02ch,033h,030h,02ch,033h,030h,02ch,033h,030h,02ch,033h,046h,02ch,033h,046h,02ch,037h	;b9db   DATA 30,30,30,30,30,3F,3F,7F,7F,3F,1F,0F,0F,0F,0F,0F,00,00,00,00,00,00,F8,F8,F8,F8,F0,F0,F0,F0,F0,F0
	defb 046h,02ch,037h,046h,02ch,033h,046h,02ch,031h,046h,02ch,030h,046h,02ch,030h,046h,02ch,030h,046h,02ch,030h,046h,02ch,030h	;b9f3
	defb 046h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,046h,038h,02ch,046h	;ba0b
	defb 038h,02ch,046h,038h,02ch,046h,038h,02ch,046h,030h,02ch,046h,030h,02ch,046h,030h,02ch,046h,030h,02ch,046h,030h,02ch,046h	;ba23
	defb 030h	;ba3b
	defb 000h	;ba3c
l60030_fin:
; La mano que senala hacia abajo
l60040:
	defw l60040_fin,60040		;ba3d   60040
	defb 084h,020h,030h,046h,02ch,030h,046h,02ch,030h,046h,02ch,030h,046h,02ch,030h,046h,02ch,030h,046h,02ch,031h,046h,02ch,031h	;ba41   DATA 0F,0F,0F,0F,0F,0F,1F,1F,1F,1F,00,00,00,00,00,00,F0,F0,F0,F0,F0,F8,FC,FE,FE,FC,FC,0C,0C,0C,0C,0C
	defb 046h,02ch,031h,046h,02ch,031h,046h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h,030h,02ch,030h	;ba59
	defb 030h,02ch,046h,030h,02ch,046h,030h,02ch,046h,030h,02ch,046h,030h,02ch,046h,030h,02ch,046h,038h,02ch,046h,043h,02ch,046h	;ba71
	defb 045h,02ch,046h,045h,02ch,046h,043h,02ch,046h,043h,02ch,030h,043h,02ch,030h,043h,02ch,030h,043h,02ch,030h,043h,02ch,030h	;ba89
	defb 043h	;baa1
	defb 000h	;baa2
l60040_fin:

; No hay mas lineas
	defw 00000h		;baa3

; ----------------------------------------------------------------------
; DATOS resto_memoria: Restos de memoria. No los lee nadie
;   0xbaa5..0xbab2  (13 bytes)
DATA_resto_memoria:
	defb 000h,008h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h	; baa5  ..A.........0

; ----------------------------------------------------------------------
; DATOS resto_mole: Restos: estos bytes estan tambien, y en la misma
;   direccion, en Mole, otro cartucho de ASCII de 1983. No los lee ni los
;   ejecuta nadie
;   0xbab2..0xbff0  (1342 bytes)
DATA_resto_mole:
	defb 003h,001h,038h,005h,003h,007h,006h,005h,004h,003h,002h,001h,036h,035h,001h,003h	; bab2  ..8.........65..
	defb 001h,035h,001h,003h,001h,036h,002h,004h,002h,036h,002h,004h,038h,001h,003h,005h	; bac2  .5...6...6..8...
	defb 003h,001h,038h,005h,003h,007h,006h,005h,004h,003h,002h,001h,036h,035h,0f2h,001h	; bad2  ..8.........65..
	defb 003h,0f2h,001h,035h,0f2h,001h,003h,032h,033h,034h,035h,0f2h,001h,003h,0f2h,001h	; bae2  ...5...2345.....
	defb 035h,0f2h,001h,003h,032h,033h,034h,035h,0f2h,001h,003h,0f2h,001h,035h,0f2h,001h	; baf2  5...2345.....5..
	defb 003h,033h,034h,035h,036h,0f2h,036h,003h,035h,036h,001h,002h,0f2h,004h,003h,032h	; bb02  .3456.6.56.....2
	defb 033h,034h,006h,00dh,00ch,00bh,00ah,009h,008h,007h,035h,006h,005h,004h,003h,002h	; bb12  34........5.....
	defb 001h,036h,035h,0f2h,001h,003h,0f2h,001h,035h,0f2h,001h,003h,032h,033h,034h,035h	; bb22  .65.....5...2345
	defb 0f2h,001h,003h,0f2h,001h,035h,0f2h,001h,003h,032h,033h,034h,035h,0f2h,001h,003h	; bb32  .....5...2345...
	defb 0f2h,001h,035h,0f2h,001h,003h,033h,034h,035h,036h,0f2h,036h,003h,035h,036h,001h	; bb42  ..5...3456.6.56.
	defb 002h,0f2h,004h,003h,032h,033h,034h,035h,0f2h,001h,003h,0f2h,001h,035h,0f2h,001h	; bb52  ....2345.....5..
	defb 003h,032h,033h,034h,035h,0f2h,001h,003h,0f2h,001h,035h,0f2h,001h,003h,032h,033h	; bb62  .2345.....5...23
	defb 034h,035h,0f2h,001h,003h,0f2h,001h,035h,0f2h,001h,003h,033h,034h,035h,036h,0f2h	; bb72  45.....5...3456.
	defb 036h,003h,035h,036h,001h,002h,0f2h,004h,003h,032h,033h,034h,035h,001h,003h,001h	; bb82  6.56.....2345...
	defb 035h,001h,003h,001h,036h,002h,004h,002h,036h,002h,004h,038h,001h,003h,005h,003h	; bb92  5...6...6..8....
	defb 001h,038h,005h,003h,007h,006h,005h,004h,003h,002h,001h,036h,035h,001h,003h,001h	; bba2  .8.........65...
	defb 035h,001h,003h,001h,036h,002h,004h,002h,036h,002h,004h,038h,001h,003h,005h,003h	; bbb2  5...6...6..8....
	defb 001h,038h,005h,003h,007h,006h,005h,004h,003h,002h,001h,036h,035h,0f2h,001h,003h	; bbc2  .8.........65...
	defb 0f2h,001h,035h,0f2h,001h,003h,032h,033h,034h,035h,0f2h,001h,003h,0f2h,001h,035h	; bbd2  ..5...2345.....5
	defb 0f2h,001h,003h,032h,033h,034h,035h,0f2h,001h,003h,0f2h,001h,035h,0f2h,001h,003h	; bbe2  ...2345.....5...
	defb 033h,034h,035h,036h,0f2h,036h,003h,035h,036h,001h,002h,0f2h,004h,003h,032h,033h	; bbf2  3456.6.56.....23
	defb 034h,004h,008h,007h,006h,005h,004h,002h,003h,004h,0f7h,000h,000h,038h,0f3h,038h	; bc02  4............8.8
	defb 0f1h,038h,0f5h,038h,0f1h,038h,0f5h,038h,0f1h,038h,0f3h,038h,038h,0f2h,038h,038h	; bc12  .8.8.8.8.8.88.88
	defb 038h,0f3h,038h,0f1h,038h,0f5h,038h,0f1h,038h,0f5h,038h,0f1h,038h,0f1h,038h,038h	; bc22  8.8.8.8.8.8.8.88
	defb 038h,038h,038h,038h,038h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bc32  8888889898..9898
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bc42  98..989898..9898
	defb 006h,0f1h,039h,038h,006h,0f1h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bc52  ..98..9898..9898
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,039h	; bc62  98..989898..9899
	defb 039h,038h,039h,039h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bc72  9899989898..9898
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bc82  98..989898..9898
	defb 006h,0f1h,039h,038h,006h,0f1h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bc92  ..98..9898..9898
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,039h	; bca2  98..989898..9899
	defb 039h,038h,039h,039h,039h,038h,00ah,009h,008h,007h,006h,005h,004h,003h,009h,008h	; bcb2  989998..........
	defb 007h,006h,005h,004h,003h,002h,008h,007h,006h,005h,004h,003h,002h,001h,038h,0f7h	; bcc2  ..............8.
	defb 00ah,009h,008h,007h,006h,005h,004h,003h,009h,008h,007h,006h,005h,004h,003h,002h	; bcd2  ................
	defb 008h,007h,006h,005h,004h,003h,002h,001h,038h,0f7h,039h,038h,039h,038h,006h,0f1h	; bce2  ........8.9898..
	defb 039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bcf2  989898..989898..
	defb 039h,038h,039h,038h,006h,0f1h,039h,038h,006h,0f1h,039h,038h,039h,038h,006h,0f1h	; bd02  9898..98..9898..
	defb 039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bd12  989898..989898..
	defb 039h,038h,039h,039h,039h,038h,039h,039h,039h,038h,038h,038h,038h,038h,038h,038h	; bd22  9899989998888888
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,039h,038h,039h,038h,006h,0f1h	; bd32  88888888889898..
	defb 039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bd42  989898..989898..
	defb 039h,038h,039h,038h,006h,0f1h,039h,038h,006h,0f1h,039h,038h,039h,038h,006h,0f1h	; bd52  9898..98..9898..
	defb 039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bd62  989898..989898..
	defb 039h,038h,039h,039h,039h,038h,039h,039h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bd72  98999899989898..
	defb 039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bd82  989898..989898..
	defb 039h,038h,039h,038h,006h,0f1h,039h,038h,006h,0f1h,039h,038h,039h,038h,006h,0f1h	; bd92  9898..98..9898..
	defb 039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h	; bda2  989898..989898..
	defb 039h,038h,039h,039h,039h,038h,039h,039h,039h,038h,00ah,009h,008h,007h,006h,005h	; bdb2  9899989998......
	defb 004h,003h,009h,008h,007h,006h,005h,004h,003h,002h,008h,007h,006h,005h,004h,003h	; bdc2  ................
	defb 002h,001h,038h,0f7h,00ah,009h,008h,007h,006h,005h,004h,003h,009h,008h,007h,006h	; bdd2  ..8.............
	defb 005h,004h,003h,002h,008h,007h,006h,005h,004h,003h,002h,001h,038h,0f7h,039h,038h	; bde2  ............8.98
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; bdf2  98..989898..9898
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,006h,0f1h,039h,038h,006h,0f1h,039h,038h	; be02  98..9898..98..98
	defb 039h,038h,006h,0f1h,039h,038h,039h,038h,039h,038h,006h,0f1h,039h,038h,039h,038h	; be12  98..989898..9898
	defb 039h,038h,006h,0f1h,039h,038h,039h,039h,039h,038h,039h,039h,039h,038h,002h,006h	; be22  98..9899989998..
	defb 005h,004h,003h,002h,036h,001h,002h,0f7h,000h,000h,0e6h,0c6h,047h,07bh,0e6h,038h	; be32  ....6.......G{.8
	defb 0b0h,047h,07dh,0c9h,0feh,088h,0c0h,011h,058h,040h,07bh,0c9h,0feh,0f1h,028h,013h	; be42  .G}.....X@{...(.
	defb 0feh,0f8h,028h,009h,0feh,0d0h,0c0h,001h,0e0h,0ebh,07dh,018h,00ch,001h,0f8h,008h	; be52  ..(.......}.....
	defb 07dh,018h,006h,07dh,0e6h,0f9h,001h,0e0h,0e3h,0b9h,0c0h,0c3h,0b3h,08ch,0c0h,0cbh	; be62  }..}............
	defb 07ah,0c8h,0cdh,0b7h,08eh,0c4h,011h,090h,03ch,006h,046h,03dh,028h,00bh,03dh,006h	; be72  z.......<.F=(.=.
	defb 056h,028h,006h,03dh,006h,05eh,0c4h,011h,090h,0c3h,0f0h,08ch,0ebh,07dh,0feh,031h	; be82  V(.=.^.......}.1
	defb 020h,007h,07bh,0feh,0b8h,0c0h,0c3h,0ceh,08ch,0feh,089h,0c0h,0cbh,042h,0c8h,07bh	; be92   .{..........B.{
	defb 0e6h,038h,0feh,030h,0c8h,0cbh,058h,006h,040h,020h,001h,004h,0b0h,047h,0c3h,0f0h	; bea2  .8.0..X.@ ...G..
	defb 08ch,0c0h,0cbh,06ah,0c8h,0e6h,030h,0b0h,047h,0c3h,0b3h,08ch,0c0h,0feh,030h,0c0h	; beb2  ...j..0.G.....0.
	defb 0cdh,0b7h,08eh,0c4h,011h,090h,04fh,0e6h,038h,0b9h,0c4h,011h,090h,0b0h,047h,0c3h	; bec2  ......O.8.....G.
	defb 0c5h,08ch,0c0h,0feh,030h,0c0h,02ah,0f0h,094h,022h,000h,095h,0c3h,0dch,08fh,0c0h	; bed2  ....0.*.."......
	defb 0b7h,028h,009h,0feh,030h,0c0h,02ah,0f0h,094h,022h,011h,095h,0ddh,0cbh,0ffh,046h	; bee2  .(..0.*..".....F
	defb 028h,013h,0ddh,0cbh,000h,046h,020h,00ah,0ddh,0cbh,000h,04eh,020h,007h,0ddh,0cbh	; bef2  (....F ....N ...
	defb 000h,0c6h,0cdh,0c3h,08ah,0c3h,00dh,084h,0c0h,0feh,030h,0c0h,02ah,000h,095h,0ebh	; bf02  ..........0.*...
	defb 02ah,0f0h,094h,019h,022h,000h,095h,018h,031h,0c0h,0feh,030h,0c0h,021h,0a9h,096h	; bf12  *..."...1..0.!..
	defb 0cdh,016h,090h,0feh,03ah,0c2h,0f4h,08fh,02ah,0f0h,094h,022h,002h,095h,0ebh,0ddh	; bf22  ....:...*.."....
	defb 0cbh,0ffh,046h,020h,015h,02ah,0feh,094h,03ah,0fdh,094h,0b7h,028h,009h,02bh,02bh	; bf32  ..F .*..:...(.++
	defb 0cbh,0feh,023h,023h,011h,000h,000h,073h,023h,072h,0c3h,0c9h,08ch,0ddh,0cbh,005h	; bf42  ..##...s#r......
	defb 0c6h,0c9h,0ddh,0cbh,005h,0ceh,0c9h,0ddh,0cbh,005h,0d6h,0c9h,03eh,008h,021h,03eh	; bf52  ............>.!>
	defb 010h,021h,03eh,020h,0ddh,0b6h,005h,0ddh,077h,005h,02ah,002h,095h,022h,000h,095h	; bf62  .!> ....w.*.."..
	defb 0fdh,021h,02eh,096h,006h,003h,0afh,0cdh,000h,08dh,010h,0fah,0c3h,0fdh,083h,0ddh	; bf72  .!..............
	defb 0cbh,005h,0e6h,0c9h,006h,006h,011h,04fh,096h,0d5h,03eh,020h,012h,013h,010h,0fch	; bf82  .......O..> ....
	defb 0d1h,0cdh,04bh,090h,0feh,03fh,0d8h,0feh,05bh,0d0h,04fh,078h,0feh,006h,028h,004h	; bf92  ..K..?..[.Ox..(.
	defb 079h,012h,013h,004h,023h,07eh,0feh,030h,0d8h,0feh,03ah,020h,002h,023h,0c9h,038h	; bfa2  y...#~.0..: .#.8
	defb 0e9h,0feh,041h,0d8h,0feh,05bh,0d0h,018h,0e1h,07eh,0feh,020h,0c0h,023h,018h,0f9h	; bfb2  ..A..[...~. .#..
	defb 0cdh,00fh,091h,0ddh,0cbh,0ffh,046h,020h,032h,038h,02ch,00eh,00bh,0e5h,009h,0edh	; bfc2  ......F 28,.....
	defb 05bh,0eeh,094h,0b7h,0edh,052h,0d1h,030h,02fh,00eh,006h,021h,04fh,096h,0edh,0b0h	; bfd2  [....R.0/..!O...
	defb 0ebh,022h,0feh,094h,0edh,05bh,000h,095h,073h,023h,072h,023h,0afh,077h	; bfe2  ."...[..s#r#.w

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX" y siete bytes: una marca que no lee nadie
;   0xbff0..0xc000  (16 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h,011h,059h,001h,000h,001h,000h,030h	; bff0  ASCII-MSX.Y....0
