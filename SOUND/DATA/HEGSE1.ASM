;********************************************************
;*		HEGSE.ASM	( SOUND S.E DATA )	*
;*  			ORG. M5SE11.ASM               	*
;*		HEDGE HOG                               *
;*		 for Mega Drive (68k)			*
;*			VER  1.1/1990.7.3		*
;*				BY        Y.Makino      *
;********************************************************


;	nolist
;	include SOUND\HEGeq.lib
;	include SOUND\HEGmcr.lib
;	include SOUND\HEGtb.lib
;	list
;	
;	section	soundtop
;
;	xdef	SA0,SA1,SA2,SA3,SA4,SA5,SA6,SA7,SA8,SA9,SAA,SAB,SAC,SAD,SAE,SAF


;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡ０│プレイヤー　ジャンプ・「ピョーン」　                      ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA0:

	TDW	TIMBA0,SA0		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,080H		; FLAG,CHIAN
	TDW	TABA00,SA0		; FM 1ch table pointer
	DC.B	0F4H,0		 	; bias,volm


;----------------- TABLE DATA ----------------
TABA00	EQU	*
	DC.B	EV,0
	DC.B	9EH,5
	DC.B	FVR,2,1,0F8H,65H
	DC.B	0A3H,15H
	DC.B	CMEND

TIMBA0	EQU	*
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡ１・セーブ音          　・　「ピンポン」　　　　　　　　　　　・
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  

SA1:
	TDW	TIMBA1,SA1		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABA11,SA1		; FM 1ch table pointer
	DC.B	0,1		 	; bias,volm

;----------------- TABLE DATA -------------------
TABA11	EQU	*
	DC.B	FEV,0
	DC.B	0BDH,6,0BAH,16H
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBA1	EQU	*
	DC.B	$3C
	DC.B	$05,$01,$0A,$01
	DC.B	$56,$5C,$5C,$5C
	DC.B	$0E,$11,$11,$11
	DC.B	$09,$0A,$06,$0A
	DC.B	$4F,$3F,$3F,$3F
	DC.B	$17,$80,$20,$80
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡ２・ぶつかり音　        ・「ドカン」 　　　　　               ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA2:
	TDW	TIMBA2,SA2			; VOICE TOP ADDR.
	DC.B	1,1				; base,use chian no

	DC.B	80H,0C0H			; FLAG,CHIAN
	TDW	TABA20,SA2			; FM 1ch table pointer
	DC.B	00H,0		 		; bias,volm

		;------ TABLE DATA --------
TABA20	EQU	*
	DC.B	FVR,1,1,0F0H,8,CMNOIS,NOIS7
	DC.B	0C0H,4,0CAH,4
TA20	EQU	*
	DC.B	0C0H,1,PVADD,1,CMREPT,0,6
	JDW	TA20
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBA2	EQU	*
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡ３・バウンド音          ・「ボヨン」　                        ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA3:
	TDW	TIMBA3,SA3		; VOICE TOP ADDR.
	DC.B	1,1			; base,use chian no
	
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABA30,SA3		; FM 1ch table pointer
	DC.B	0F4H,000H	 	; bias,volm

		;------ TABLE DATA --------
TABA30	EQU	*
	DC.B	FEV,0
	DC.B	0B0H,7H,CMTAB,0ADH
TA30	EQU	*
	DC.B	1,CMVADD,1,CMREPT,0,2FH
	JDW	TA30
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBA3	EQU	*
;----------------< 123 Wood Bass >----------------
	CNF	0,6
	MD	0,3,0,3,0,3,0,3
	RSAR	2,30,3,24,3,28,3,28
	D1R	14,10,4,5
	D2R	8,8,8,8
	RRL	15,11,15,11,15,11,15,11
	TL	20,60,20,0
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡ４・止まり音            ・「キキーッ」                        ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA4:
	TDW	TIMBA4,SA4		; VOICE TOP ADDR.
	DC.B	1,2			; base,use chian no

	DC.B	80H,0A0H		; FLAG,CHIAN
	TDW	TABA40,SA4		; FM 1ch table pointer
	DC.B	0F4H,0		 	; bias,volm

	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABA41,SA4		; FM 1ch table pointer
	DC.B	0F4H,0		 	; bias,volm

;----------------- TABLE DATA --------------

TABA40	EQU	*
	DC.B	EV,0
	DC.B	0AFH,1,NL,0AFH,NL,3
TA40	EQU	*
	DC.B	0AFH,1,NL,1
	DC.B	CMREPT,0,0BH
	JDW	TA40
	DC.B	CMEND


TABA41	EQU	*
	DC.B	EV,0
	DC.B	NL,1,0ADH,NL,0ADH,NL,3
TA41	EQU	*
	DC.B	0ADH,1,NL,1
	DC.B	CMREPT,0,0BH
	JDW	TA41
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBA4	EQU	*
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡ５・燃える音　　　　    ・「ボッ」　　                        ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA5:
	TDW	TIMBA5,SA5			; VOICE TOP ADDR.
	DC.B	1,1				; base,use chian no

	DC.B	80H,5				; FLAG,CHIAN
	TDW	TABA50,SA5			; FM 1ch table pointer
	DC.B	0,0		 		; bias,volm

		;------ TABLE DATA --------
TABA50	EQU	*
	DC.B	FEV,0
	DC.B	NL,1
	DC.B	8BH,0AH,NL,2
	DC.B	CMEND

	;------- VOICE DATA --------
TIMBA5	EQU	*
	DC.B	$FA
	DC.B	$21,$30,$10,$32
	DC.B	$2F,$1F,$2F,$2F
	DC.B	$05,$08,$09,$02
	DC.B	$06,$0F,$06,$02
	DC.B	$1F,$2F,$4F,$2F
	DC.B	$0F,$1A,$0E,$80
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡ６・とがった物につつかれる・「チクーン」                      ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA6:
	TDW	TIMBA6,SA6		; VOICE TOP ADDR.
	DC.B	1,1			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABA60,SA6		; FM 1ch table pointer
	DC.B	0F2H,0		 	; bias,volm

;----------------- TABLE DATA ---------------
TABA60	EQU	*
	DC.B	FEV,0
	DC.B	FVR,1,1,10H,0FFH
	DC.B	0CFH,5,0D7H,25H
	DC.B	CMEND
	
;----------------- VOICE DATA ---------------
TIMBA6	EQU	*
	CNF	3,7
	MD	12,3,9,3,0,3,1,3
	RSAR	3,31,0,31,0,31,3,31
	D1R	4,5,4,1
	D2R	4,4,4,2
	RRL	15,15,15,0,15,1,15,10
	TL	41,32,15,0
	even
	
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡ７・する音　　　        ・「ズズッ　ズズッ」                  ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA7:
	TDW	TIMBA7,SA7		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABA70,SA7		; FM 1ch table pointer
	DC.B	0,6		 	; bias,volm

;----------------- TABLE DATA -------------------
TABA70	EQU	*
	DC.B	FEV,0
	DC.B	8FH,7,NL,2,8FH,6,NL
	xdef	SUKIMA
SUKIMA	EQU	*
	DC.B	10H
	DC.B	BLOCK_END
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBA7	EQU	*
	DC.B	$FA
	DC.B	$21,$30,$10,$32
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$05,$18,$09,$02
	DC.B	$06,$0F,$06,$02
	DC.B	$1F,$2F,$4F,$2F
	DC.B	$0F,$0E,$0E,$80
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;  ・ＳＡ８・マップ回転音　　　  ・「ギューン」                        ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA8:
	TDW	TIMBA8,SA8		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABA81,SA8		; FM 1ch table pointer
	DC.B	0F2H,004H	 	; bias,volm


;----------------- TABLE DATA -------------------
TABA81	EQU	*
	DC.B	FEV,0
	DC.B	0A6H
TA80	EQU	*
	DC.B	2,CMTAB,0A4H,1,CMTAB,CMBIAS,2
	DC.B	CMREPT,0,26H
	JDW	TA80
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBA8	EQU	*
	CNF	3,7
	MD	12,3,9,3,0,3,1,3
	RSAR	3,31,0,31,0,31,3,31
	D1R	4,5,4,1
	D2R	4,4,4,2
	RRL	15,15,15,0,15,1,15,10
	TL	41,32,15,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡ９・　ブロック当たる音２・　「ピロ」　　　　　　　　　　　　　・
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SA9:
	TDW	TIMBA9,SA9		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,0A0H		; FLAG,CHIAN
	TDW	TABA90,SA9		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm


;----------------- TABLE DATA -------------------
TABA90	EQU	*
	DC.B	FVR,1,1,0E6H,35H
	DC.B	8EH,6
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBA9	EQU	*
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡＡ・水のはねる音        ・「ドッポーン」                      ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  

SAA:
	TDW	TIMBAA,SAA			; VOICE TOP ADDR.
	DC.B	1,2				; base,use chian no
	
	DC.B	80H,0C0H			; FLAG,CHIAN
	TDW	TABAA0,SAA			; FM 1ch table pointer
	DC.B	0,0		 		; bias,volm

	DC.B	80H,5				; FLAG,CHIAN
	TDW	TABAA1,SAA			; FM 1ch table pointer
	DC.B	0,3		 		; bias,volm

		;------ TABLE DATA --------
TABAA0	EQU	*
		DC.B	EV,0
		DC.B	CMNOIS,NOIS7,0C2H,5
		DC.B	0C6H,5,TIE
TAA0	EQU	*
		DC.B	7,PVADD,1,TIE
		DC.B	CMREPT,0,00FH
		JDW	TAA0
		DC.B	CMEND
TABAA1	EQU	*
		DC.B	FEV,0
		DC.B	0A6H,14H
		DC.B	CMEND

		;------- VOICE DATA --------
TIMBAA	EQU	*
;----------------< 174 Conga >----------------
	CNF	0,0
	MD	0,0,3,0,2,0,0,0
	RSAR	3,25,3,31,0,31,0,31
	D1R	18,17,20,15
	D2R	10,0,10,13
	RRL	15,15,15,15,15,15,15,15
	TL	34,7,39,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡＢ・水きり音            ・「ピシャッ　ピシャッ」              ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SAB:
	TDW	TIMBAB,SAB			; VOICE TOP ADDR
	DC.B	1,1				; base,use chian no

	DC.B	80H,0C0H			; FLAG,CHIAN
	TDW	TABAB0,SAB			; FM 1ch table pointer
	DC.B	0,0		 		; bias,volm

		;------ TABLE DATA --------
TABAB0	EQU	*
		DC.B	EV,0
		DC.B	CMNOIS,NOIS7,0C6H,3,80H,3
		DC.B	0C6H,1,TIE
TAB0	EQU	*
		DC.B	1,PVADD,1,TIE
		DC.B	CMREPT,0,15H
		JDW	TAB0
		DC.B	CMEND

		;------- VOICE DATA --------
TIMBAB	EQU	*
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＡＣ・エネミー爆発音  １  ・ 「ボン」                           ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SAC:
	TDW	TIMBAC,SAC			; VOICE TOP ADDR.
	DC.B	1,1				; base,use chian no

	DC.B	80H,05H				; FLAG,CHIAN
	TDW	TABAC0,SAC			; FM 1ch table pointer
	DC.B	0,0		 		; bias,volm

		;------ TABLE DATA --------
TABAC0	EQU	*
	DC.B	FEV,0
	DC.B	FVR,1,1,0CH,1
TAC0	EQU	*
	DC.B	81H,0AH,CMVADD,10H,CMREPT,0,4
	JDW	TAC0
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBAC	EQU	*
	CNF	1,31
	MD	1,2,0,3,0,1,2,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	5,24,9,2
	D2R	11,31,16,5
	RRL	15,1,15,2,15,4,15,2
	TL	0EH,07H,04H,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡＤ・ あわを食べる音　１ ・ 「パク」　　                       ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SAD:
	TDW	TIMBAD,SAD			; VOICE TOP ADDR.

	DC.B	1,1				; base,use chian no

	DC.B	80H,05H				; FLAG,CHIAN
	TDW	TABAD0,SAD			; FM 1ch table pointer
	DC.B	0EH,0			 	; bias,volm

;----------------- TABLE DATA -------------------
TABAD0	EQU	*
	DC.B	FEV,0,FVR,1,1,21H,6EH
	DC.B	0A6H,7,NL,6
	DC.B	FVR,1,1,44H,1EH,0ADH,8
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBAD	EQU	*
	DC.B	035H
	DC.B	005H,009H,008H,007H
	DC.B	01EH,00DH,00DH,00EH
	DC.B	00CH,015H,003H,006H
	DC.B	016H,00EH,009H,010H
	DC.B	02FH,02FH,01FH,01FH
	DC.B	015H,012H,012H,080H
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡＥ・ 火の飛び出る音　　 ・ 「ポッ　ポッ」                     ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SAE:
	TDW	TIMBAE,SAE		; VOICE TOP ADDR.
	DC.B	1,2			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABAE0,SAE		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABAE1,SAE		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

;------------------ TABLE DATA ----------------
TABAE0	EQU	*
	DC.B	FEV,0,NL,1
	DC.B	FVR,1,1,40H,48H
	DC.B	83H,6,85H,2
	DC.B	CMEND
TABAE1	EQU	*
	DC.B	EV,0,NL,0BH,CMNOIS,NOIS7,0C6H,1,TIE
TAE1	EQU	*
	DC.B	2,PVADD,1,TIE
	DC.B	CMREPT,0,10H
	JDW	TAE1
	DC.B	CMEND

;------------------ VOICE DATA ----------------
TIMBAE	EQU	*
FEV000	EQU	*
	DC.B	0FAH
	DC.B	002H,003H,000H,005H
	DC.B	012H,011H,00FH,013H
	DC.B	005H,018H,009H,002H
	DC.B	006H,00FH,006H,002H
	DC.B	01FH,02FH,04FH,02FH
	DC.B	02FH,01AH,00EH,080H
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＡＦ・ バリアの音　　　　 │ 「ビュワン」　　                   ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SAF:
	TDW	TIMBAF,SAF		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABAF0,SAF		; FM 1ch table pointer
	DC.B	0CH,0		 	; bias,volm

;----------------- TABLE DATA -------------------
TABAF0	EQU	*
	DC.B	FEV,0
	DC.B	NL,1,0A3H,5H,CMTAB,0A4H,26H
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBAF	EQU	*
	DC.B	$30
	DC.B	$30,$30,$30,$30
	DC.B	$9E,$A8,$AC,$DC
	DC.B	$0E,$0A,$04,$05
	DC.B	$08,$08,$08,$08
	DC.B	$BF,$BF,$BF,$BF
	DC.B	$04,$2C,$14,$80
	even

