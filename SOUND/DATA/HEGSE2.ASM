;********************************************************
;*		HEGSE.ASM	( SOUND S.E DATA )	*
;*  			ORG. M5SE10.ASM               	*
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
;	xdef	SB0,SB1,SB2,SB3,SB4,SB5,SB6,SB7,SB8,SB9,SBA,SBB,SBC,SBD,SBE,SBF


;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢ０・ノコギリの音　　　  ・「チュイーン」     * 14 INT.        ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB0:
	TDW	TIMBB0,SB0			; VOICE TOP ADDR.

	DC.B	1,1				; base,use chian no

	DC.B	80H,05H				; FLAG,CHIAN
	TDW	TABB00,SB0			; FM 1ch table pointer
	DC.B	0FBH,5			 	; bias,volm
;----------------- TABLE DATA -------------------
TABB00	EQU	*
	DC.B	FEV,0
;TAB0	EQU	*
	DC.B	0DFH,7FH
TAB1	EQU	*
	DC.B	0DFH,2,CMVADD,1
	DC.B	CMREPT,0,1BH
	JDW	TAB1
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBB0	EQU	*
	DC.B	$83
	DC.B	$1F,$15,$1F,$1F
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$00,$00,$00,$00
	DC.B	$02,$02,$02,$02
	DC.B	$2F,$2F,$FF,$3F
	DC.B	$0B,$16,$01,$82

;	DC.B	$85
;	DC.B	$1F,$1E,$4F,$1F
;	DC.B	$1F,$1F,$1F,$1F
;	DC.B	$00,$00,$00,$00
;	DC.B	$02,$02,$02,$02
;	DC.B	$2F,$2F,$FF,$3F
;	DC.B	$07,$05,$01,$82
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢ１・ 電気の音　　　　 　・「ビリ　ビリ」　　　　　　          ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB1:
	TDW	TIMBB1,SB1			; VOICE TOP ADDR.

	DC.B	1,1				; base,use chian no

	DC.B	80H,05H				; FLAG,CHIAN
	TDW	TABB10,SB1			; FM 1ch table pointer
	DC.B	0FBH,2			 	; bias,volm
;----------------- TABLE DATA -------------------
TABB10	EQU	*
	DC.B	FEV,0
;	DC.B	FVR,1,1,35H,2
	DC.B	0B3H,5,NL,1,0B3H,9
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBB1	EQU	*
	DC.B	$83
	DC.B	$12,$10,$13,$1E
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$00,$00,$00,$00
	DC.B	$02,$02,$02,$02
	DC.B	$2F,$2F,$FF,$3F
	DC.B	$05,$10,$34,$87
	even


;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢ２・あわをはきだす音    ・「ブクブク」　　　　　              ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB2:
	TDW	TIMBB2,SB2		; VOICE TOP ADDR.

	DC.B	1,2			; base,use chian no

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABB21,SB2		; FM 1ch table pointer
	DC.B	00CH,004H	 	; bias,volm

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABB20,SB2		; FM 1ch table pointer
	DC.B	00EH,002H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABB20	EQU	*
	DC.B	FEV,0,FVR,1,1,83H,0CH
TB20	EQU	*
	DC.B	8AH,05H,05H,CMVADD,3
	DC.B	CMREPT,0,10
	JDW	TB20
	DC.B	CMEND
TABB21	EQU	*
	DC.B	NL,6
	DC.B	FEV,0,FVR,1,1,6FH,0EH
TB21	EQU	*
	DC.B	8DH,04H,05H,CMVADD,3
	DC.B	CMREPT,0,10
	JDW	TB21
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBB2	EQU	*
	DC.B	035H
	DC.B	014H,01AH,004H,009H
	DC.B	00EH,010H,011H,00EH
	DC.B	00CH,015H,003H,006H
	DC.B	016H,00EH,009H,010H
	DC.B	02FH,02FH,04FH,04FH
	DC.B	02FH,012H,012H,080H
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢ３・火の飛び出る音 ２   ・「ポッ　ポッ　ポッ」                ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB3:
	TDW	TIMBB3,SB3		; VOICE TOP ADDR.
	DC.B	1,2			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABB30,SB3		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABB31,SB3		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

;------------------ TABLE DATA ----------------
TABB30	EQU	*
	DC.B	FEV,0,NL,1
	DC.B	FVR,1,1,40H,48H
	DC.B	83H,6,85H,2
	DC.B	CMEND
TABB31	EQU	*
	DC.B	EV,0,NL,0BH,CMNOIS,NOIS7,0A7H,25H,TIE
TB31	EQU	*
	DC.B	2,PVADD,1,TIE
	DC.B	CMREPT,0,10H
	JDW	TB31
	DC.B	CMEND

TIMBB3	EQU	*
	DC.B	0FAH
	DC.B	002H,003H,000H,005H
	DC.B	012H,011H,00FH,013H
	DC.B	005H,018H,009H,002H
	DC.B	006H,00FH,006H,002H
	DC.B	01FH,02FH,04FH,02FH
	DC.B	02FH,01AH,00EH,080H
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＢ４・ボビン音　　　　　　・「ポーン」 　　                     ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB4:
	TDW	TIMBB4,SB4		; VOICE TOP ADDR.
	DC.B	1,3			; base,use chian no
	
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABB40,SB4		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABB41,SB4		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

	DC.B	80H,2			; FLAG,CHIAN
	TDW	TABB42,SB4		; FM 1ch table pointer
	DC.B	0,2		 	; bias,volm

		;------ TABLE DATA --------
TABB40	EQU	*
	DC.B	FEV,0
	DC.B	CMJUMP
	JDW	TA402
TABB41	EQU	*
	DC.B	FEV,0
	DC.B	FDT,7,NL,1
TA402	EQU	*
	DC.B	0BAH,20H
	DC.B	CMEND
TABB42	EQU	*
	DC.B	FEV,1
	DC.B	9AH,3
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBB4	EQU	*
;----------------< 190 Marimba 4 >----------------
fevB6	EQU	*
	CNF	4,7
	MD	5,0,1,0,10,0,1,0
	RSAR	1,22,1,28,1,28,1,28
	D1R	14,17,17,17
	D2R	9,10,6,10
	RRL	15,4,15,3,15,3,15,3
	TL	31,0,43,0
;----------------< 156 Bass Drum 4 >----------------
fev9B	EQU	*
	CNF	5,0
	MD	0,0,0,0,0,0,0,0
	RSAR	0,31,0,31,0,31,0,31
	D1R	18,12,12,12
	D2R	18,8,8,8
	RRL	15,1,15,5,15,5,15,5
	TL	7,0,0,0
;----------------< 144 Syn-Sound 11 >----------------
;fevA400	EQU	*
;	CNF	3,7
;	MD	2,5,1,3,1,5,1,5
;	RSAR	0,0CH,0,0CH,0,12H,0,12H
;	D1R	0EH,0,0EH,0CH
;	D2R	0,0,0,0EH
;	RRL	15,4,15,0,15,5,15,3
;	TL	15H,13H,1CH,0
	even
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＢ５・*アイテムを取る音　 ・「キラン　キラン」                  ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB5:
	TDW	TIMBB5,SB5		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABB50,SB5		; FM 1ch table pointer
	DC.B	000H,005H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABB50	EQU	*
	DC.B	FEV,0,LRPAN,RSET
TB50	EQU	*
	DC.B	0C1H,5H,0C4H,5H,0C9H,1BH
	DC.B	CMEND
	
;----------------- VOICE DATA ---------------
TIMBB5	EQU	*
;----------------< 54 Tubular Bells ( X68000 ) >----------------
	CNF	4,0
	MD	7,3,2,7,7,7,25,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	7,10,7,13
	D2R	0,0BH,0,0BH
	RRL	15,1,15,0,15,1,15,0
	TL	35,0,35,0
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＢ６・とがった物がとびだす・「ピシュッ」                        ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB6:
	TDW	TIMBB6,SB6			; VOICE TOP ADDR.

	DC.B	1,1				; base,use chian no
	DC.B	80H,0C0H			; FLAG,CHIAN
	TDW	TABB60,SB6			; FM 1ch table pointer
	DC.B	0,0		 		; bias,volm

		;------ TABLE DATA --------
TABB60	EQU	*
	DC.B	FVR,1,1,0F0H,8,CMNOIS,NOIS7
	DC.B	0C1H,7				; 0D0H,4
TB6	EQU	*
	DC.B	0D0H,1,PVADD,1,CMREPT,0,00CH
	JDW	TB6
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBB6	EQU	*
	even
	
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢ７・*島が浮かび上がる音 ・「ゴゴゴ」　                        ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB7:
	TDW	TIMBB7,SB7		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABB70,SB7		; FM 1ch table pointer
	DC.B	00H,000H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABB70	EQU	*
	DC.B	FEV,0
	DC.B	FVR,1,1,20H,8
TB70	EQU	*
	DC.B	8BH,0AH,CMREPT,0,8
	JDW	TB70
TB71	DC.B	8BH,16,CMVADD,3,CMREPT,0,9
	JDW	TB71
	DC.B	CMEND

TIMBB7	EQU	*
;----------------< 1 Grand Piano >----------------
fevC100	EQU	*
	CNF	2,31
	MD	1,2,0,3,0,1,2,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	5,24,9,2
	D2R	6,15,6,2
	RRL	15,1,15,2,15,4,15,2
	TL	15,26,14,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢ８・とがった物がささる音・「ザク　ザク」                      ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB8:
	TDW	TIMBB8,SB8			; VOICE TOP ADDR.

	DC.B	1,1				; base,use chian no
	DC.B	80H,0C0H			; FLAG,CHIAN
	TDW	TABB80,SB8			; FM 1ch table pointer
	DC.B	0,0		 		; bias,volm

		;------ TABLE DATA --------
TABB80	EQU	*
	DC.B	FVR,1,1,0F0H,8,CMNOIS,NOIS7
	DC.B	0B4H,8				; 0D0H,4
TB8	EQU	*
	DC.B	0B0H,2,PVADD,1,CMREPT,0,3
	JDW	TB8
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBB8	EQU	*
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＢ９・爆発音　　          ・「ドッカーン」 * MUTE 2ch,5ch       ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SB9:
	TDW	TIMBB9,SB9		; VOICE TOP ADDR.

	DC.B	1,4			; base,use chian no

	DC.B	80H,2			; FLAG,CHIAN
	TDW	TABB93,SB9		; FM 1ch table pointer
	DC.B	10H,000H	 	; bias,volm

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABB92,SB9		; FM 1ch table pointer
	DC.B	00H,000H	 	; bias,volm

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABB90,SB9		; FM 1ch table pointer
	DC.B	10H,000H	 	; bias,volm

	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABB91,SB9		; FM 1ch table pointer
	DC.B	00H,000H	 	; bias,volm

		;------ TABLE DATA --------
TABB93	EQU	*
	DC.B	LRPAN,RSET
	DC.B	NL,2
	DC.B	CMJUMP
	JDW	TB90

TABB90	EQU	*
	DC.B	LRPAN,LSET
	DC.B	NL,1

TABB92	EQU	*
TB90	EQU	*
	DC.B	FEV,0
	DC.B	FVR,3,1,20H,4
TB92	EQU	*
	DC.B	81H,24,CMVADD,0AH,CMREPT,0,6
	JDW	TB92
	DC.B	CMEND

TABB91	EQU	*
	DC.B	FVR,1,1,15,5,CMNOIS,NOIS7
TB91	EQU	*
	DC.B	0B0h,24,TIE,PVADD,3,CMREPT,0,5
	JDW	TB91
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBB9	EQU	*
	CNF	1,31
	MD	1,2,0,3,0,1,2,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	5,24,9,2
	D2R	11,31,16,5
	RRL	15,1,15,2,15,4,15,2
	TL	0EH,07H,04H,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢＡ・　ブロック当たる音１・　「コン」　　　　　　　　　　　　　・
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  

SBA:
	TDW	TIMBBA,SBA			; VOICE TOP ADDR.
	DC.B	1,1				; base,use chian no
	
	DC.B	80H,5				; FLAG,CHIAN
	TDW	TABBA0,SBA			; FM 1ch table pointer
	DC.B	0,7		 		; bias,volm

		;------ TABLE DATA --------	; C.F.  9F
TABBA0	EQU	*
	DC.B	FEV,0
	DC.B	0AEH,8
	DC.B	CMEND

		;------- VOICE DATA --------	; C.F.  B3~B6
TIMBBA	EQU	*
	CNF	4,3
	MD	14,2,2,0,15,0,2,0
	RSAR	0,31,0,31,0,31,0,31
	D1R	24,15,20,14
	D2R	0,0,0,0
	RRL	15,15,15,15,15,15,15,15
	TL	32,0,27,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢＢ・*ふたの閉まる音     ・「バタン」                          ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SBB:
	TDW	TIMBBB,SBB		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABBB0,SBB		; FM 1ch table pointer
	DC.B	0f4H,000H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABBB0	EQU	*
	DC.B	FEV,0
	DC.B	09BH,4,NL		; CF:09BH,4,NL
	DC.B	0A0H,6			; CF:0A5H,6
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBBB	EQU	*
	CNF	4,7
	MD	0,0,0,0,0,0,0,0
	RSAR	0,31,0,31,0,31,0,31
	D1R	0,22,15,15
	D2R	0,0,0,0
	RRL	15,0,15,10,15,15,15,15
	TL	0,0,10,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢＣ・ダッシュの音　      ・「ピシューン」　　                  ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SBC:
	TDW	TIMBBC,SBC		; VOICE TOP ADDR.

	DC.B	1,2			; base,use chian no

	DC.B	80H,05H			; FLAG,CHIAN
	TDW	TABBC0,SBC		; FM 1ch table pointer
	DC.B	90H,0		 	; bias,volm

	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABBC1,SBC		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

;----------------- TABLE DATA -------------------
TABBC0	EQU	*
	DC.B	FEV,0
	DC.B	FVR,1,1,0C5H,1AH
	DC.B	0CDH,07
	DC.B	CMEND
TABBC1	EQU	*
	DC.B	EV,7,NL,7
	DC.B	FVR,1,2,5,0FFH
	DC.B	CMNOIS,NOIS7,0BBH,4FH	; 0C6H,4FH
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBBC	EQU	*
fevBC00	EQU	*
	DC.B	0FDH
	DC.B	009H,003H,000H,000H
	DC.B	01FH,01FH,01FH,01FH
	DC.B	010H,00CH,00CH,00CH
	DC.B	00BH,01FH,010H,005H
	DC.B	01FH,02FH,04FH,02FH
	DC.B	009H,084H,092H,08EH
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＢＤ・吊り天井の落ちる音  ・「ジャキーン」                      ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SBD:
	TDW	TIMBBD,SBD		; VOICE TOP ADDR.

	DC.B	1,2			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABBD0,SBD		; FM 1ch table pointer
	DC.B	10H,0AH		 	; bias,volm

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABBD1,SBD		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

;----------------- TABLE DATA ---------------
TABBD0	EQU	*
	DC.B	FEV,0
	DC.B	FVR,1,1,60H,1
	DC.B	0A7H,08H		; 8EH
	DC.B	CMEND
TABBD1	EQU	*
	DC.B	NL,08H,FEV,1,84H,22H
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBBD	EQU	*
FEVBD0	EQU	*
	DC.B	0FAH
	DC.B	021H,03AH,019H,030H
	DC.B	01FH,01FH,01FH,01FH
	DC.B	005H,018H,009H,002H
	DC.B	00BH,01FH,010H,005H
	DC.B	01FH,02FH,04FH,02FH
	DC.B	00EH,007H,004H,080H
FEVBD1	EQU	*
	DC.B	0FAH
	DC.B	031H,030H,010H,032H
	DC.B	01FH,01FH,01FH,01FH
	DC.B	005H,018H,005H,010H
	DC.B	00BH,01FH,010H,010H
	DC.B	01FH,02FH,01FH,02FH
	DC.B	00DH,000H,001H,080H
;	DC.B	004H
;	DC.B	037H,072H,077H,049H
;	DC.B	01FH,01FH,01FH,01FH
;	DC.B	007H,00AH,007H,00DH
;	DC.B	000H,00BH,000H,00BH
;	DC.B	01FH,00FH,01FH,00FH
;	DC.B	023H,080H,023H,080H
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＢＥ・回転音　　          ・「ギューン」　                      ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  

SBE:
	TDW	TIMBBE,SBE		; VOICE TOP ADDR.

	DC.B	1,1			; BASE, USE CHAN. NO
	DC.B	80H,4			; FLAG, CHAN.
	TDW	TABBE1,SBE		; FM 1ch TABLE POINTER
	DC.B	0CH,005H	 	; BIAS, VOLM

;----------------- TABLE DATA -------------------
TABBE1	EQU	*
	DC.B	FEV,0
	DC.B	NL,1
	DC.B	FVR,3,1,9H,0FFH
	DC.B	0CAH,25H
	DC.B	VROFF
TBE0	DC.B	CMTAB,CMVADD,1,0D0H,2
	DC.B	CMREPT,0,2AH
	JDW	TBE0
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBBE	EQU	*
	DC.B	$3C			; FBCN
	DC.B	$00,$44,$02,$02		; detune / mult
	DC.B	$1F,$1F,$1F,$15		; KS / AR
	DC.B	$00,$1F,$00,$00		; AMON / DR
	DC.B	$00,$00,$00,$00		; SR
	DC.B	$0F,$0F,$0F,$0F		; SL / RR
	DC.B	$0D,$00,$28,$00		; total level
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・
;・ＳＢＦ・　コンティニュー音　        ・　「キララ」　　　  　　　・
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・
SBF:
	TDW	TIMBBF,SBF			; VOICE TOP ADDR.
	DC.B	1,3				; BASE,USE CHAN NO

	DC.B	80H,2				; FLAG,CHAN
	TDW	TABBF0,SBF			; TABLE POINTER
	DC.B	0F4H,6		 		; BIAS,VOLM

	DC.B	80H,4				; FLAG,CHAN
	TDW	TABBF1,SBF			; TABLE POINTER
	DC.B	0F4H,6		 		; BIAS,VOLM

	DC.B	80H,5				; FLAG,CHAN
	TDW	TABBF2,SBF			; TABLE POINTER
	DC.B	0F4H,6		 		; BIAS,VOLM

	;---------- TABLE DATA ----------
TABBF0	EQU	*
	DC.B	FEV,0
	DC.B	CN6,7,EN6,GN6,DN6,FN6,AN6,EN6,GN6,BN6,FN6,AN6,CN7
TABF01	EQU	*
	DC.B	GN6,7,BN6,DN7,CMVADD,5
	DC.B	CMREPT,0,8
	JDW	TABF01
	DC.B	CMEND
TABBF1	EQU	*
	DC.B	FEV,0,FDT,1
	DC.B	NL,7,EN6,21,FN6,GN6,AN6
TABF11	EQU	*
	DC.B	BN6,21,CMVADD,5
	DC.B	CMREPT,0,8
	JDW	TABF11
	DC.B	CMEND
TABBF2	EQU	*
	DC.B	FEV,0,FDT,1
	DC.B	CN6,21,DN6,EN6,FN6
TABF21	EQU	*
	DC.B	GN6,21,CMVADD,5
	DC.B	CMREPT,0,8
	JDW	TABF21
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBBF	EQU	*
	DC.B	$14
	DC.B	$25,$33,$36,$11
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$15,$18,$1C,$13
	DC.B	$0B,$08,$0D,$09
	DC.B	$0F,$9F,$8F,$0F
	DC.B	$24,$05,$0A,$80
	even

