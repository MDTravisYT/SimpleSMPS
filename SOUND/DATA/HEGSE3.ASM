;********************************************************
;*		HEGSE.ASM	( SOUND S.E DATA )	*
;*  			ORG. M5SE10.ASM               	*
;*		HEDGE HOG                               *
;*		 for Mega Drive (68k)			*
;*			VER  1.1/1990.7,3		*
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
;	xdef	SC0,SC1,SC2,SC3,SC4,SC5,SC6,SC7,SC8,SC9,SCA,SCB,SCC,SCD,SCE,SCF

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・
;・ＳＣ０・こうもりの飛ぶ音　　・「パッサ　パッサ」                  ・
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・
SC0:
	TDW	TIMBC0,SC0		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABC00,SC0		; FM 1ch table pointer
	DC.B	0,3		 	; bias,volm

;----------------- TABLE DATA -------------------
TABC00	EQU	*
	DC.B	FEV,0
TC0	EQU	*
	DC.B	94H,5,NL,5,94H,4,NL,4
	DC.B	CMEND
	
;----------------- VOICE DATA ---------------
TIMBC0	EQU	*
	CNF	0,7
	MD	8,0,8,0,8,0,8,0
	RSAR	0,31,0,31,0,31,0,14
	D1R	0,0,0,0
	D2R	0,0,0,0
	RRL	15,0,15,0,15,0,15,1
	TL	0,0,0,0
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣ１・エネミー爆発音  ２  ・「ポゥーン」　　                    ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC1:
	TDW	TIMBC1,SC1		; VOICE TOP ADDR.
	DC.B	1,2			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABC10,SC1		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

	DC.B	80H,0C0H			; FLAG,CHIAN
	TDW	TABC11,SC1		; FM 1ch table pointer
	DC.B	0,2		 	; bias,volm

;----------------- TABLE DATA -------------------
TABC10	EQU	*
	DC.B	FVR,3,1,72H,0BH,FEV,0
	DC.B	0BAH,16H
	DC.B	CMEND
TABC11	EQU	*
	DC.B	EV,1,CMNOIS,NOIS7
	DC.B	0B0H,1BH
	DC.B	CMEND

TIMBC1	EQU	*
;----------------< 45 Snare Drum ( X68000 ) >----------------
	CNF	4,7
	MD	15,0,1,0,3,0,1,0
	RSAR	0,31,0,31,0,31,0,31
	D1R	25,18,25,0EH
	D2R	5,18,0,15
	RRL	15,0,15,7,15,15,15,15
	TL	0,0,0,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣ２・数字の音　　　　　　・「プッ」　　                        ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC2:
	TDW	TIMBC2,SC2		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABC20,SC2		; FM 1ch table pointer
	DC.B	12,8		 	; bias,volm

;----------------- TABLE DATA ---------------
TABC20	EQU	*
	DC.B	FEV,0
	DC.B	0BAH,8,0BAH,25H
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBC2	EQU	*
	DC.B	$14
	DC.B	$25,$33,$36,$11
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$15,$18,$1C,$13
	DC.B	$0B,$08,$0D,$09
	DC.B	$0F,$9F,$8F,$0F
	DC.B	$24,$05,$0A,$80
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣ３・リングに飛び込む音　・「バヒューン」                      ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC3:
	TDW	TIMBC3,SC3		; VOICE TOP ADDR.

	DC.B	1,2			; base,use chian no

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABC30,SC3		; FM 1ch table pointer
	DC.B	0CH,0		 	; bias,volm

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABC31,SC3		; FM 1ch table pointer
	DC.B	0,13H		 	; bias,volm

;----------------- TABLE DATA -------------------
TABC30	EQU	*
	DC.B	FEV,1
	DC.B	NL,1,0A2H,8H
	DC.B	FEV,0
	DC.B	CMTAB,0ADH,26H
	DC.B	CMEND
TABC31	EQU	*
	DC.B	FEV,2,FVR,6,1,3,0FFH,NL,10
TC311	EQU	*
	DC.B	0C3H,6
	DC.B	CMREPT,0,5
	JDW	TC311
	DC.B	0C3H,17H
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBC3	EQU	*
	DC.B	$30
	DC.B	$30,$5C,$34,$30
	DC.B	$9E,$A8,$AC,$DC
	DC.B	$0E,$0A,$04,$05
	DC.B	$08,$08,$08,$08
	DC.B	$BF,$BF,$BF,$BF
	DC.B	$24,$1C,$04,$80

	DC.B	$30
	DC.B	$30,$5C,$34,$30
	DC.B	$9E,$A8,$AC,$DC
	DC.B	$0E,$0A,$04,$05
	DC.B	$08,$08,$08,$08
	DC.B	$BF,$BF,$BF,$BF
	DC.B	$24,$2C,$04,$80

	DC.B	$04
	DC.B	$37,$72,$77,$49
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$07,$0A,$07,$0D
	DC.B	$00,$0B,$00,$0B
	DC.B	$1F,$0F,$1F,$0F
	DC.B	$13,$81,$13,$88
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣ４・エネミー爆発音  ３  ・「ボン」                            ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC4:
	TDW	TIMBC4,SC4		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABC40,SC4		; FM 1ch table pointer
	DC.B	0,0		 	; bias,volm

		;------ TABLE DATA --------
TABC40	EQU	*
	DC.B	FEV,0
	DC.B	8AH,22H			;83H-> ~8AH
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBC4	EQU	*
;----------------< 50 Bongo ( X68000 ) (Remake)>----------------
	CNF	2,31
	MD	1,2,0,3,0,1,2,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	5,24,5,10H
	D2R	11,31,16,10H
	RRL	15,1,15,2,15,4,15,2
	TL	0DH,07H,04H,0

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣ５・スコア集計音        ・「ヂャリン」                        ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC5:
	TDW	TIMBC5,SC5		; VOICE TOP ADDR.

	DC.B	1,3			; BASE,USE CHAN NO

	DC.B	80H,005H		; FLAG,CHAN
	TDW	TABC50,SC5		; FM 1ch TABLE POINTER
	DC.B	0,0		 	; BIAS,VOLM

	DC.B	80H,004H		; FLAG,CHAN
	TDW	TABC52,SC5		; FM 1ch TABLE POINTER
	DC.B	0,0		 	; BIAS,VOLM

	DC.B	80H,0C0H		; FLAG,CHAN
	TDW	TABC51,SC5		; FM 1ch TABLE POINTER
	DC.B	0,0		 	; BIAS,VOLM

;----------------- TABLE DATA -------------------
TABC50	EQU	*
	DC.B	FEV,0
	DC.B	8AH,8,NL,2,8AH,8
	DC.B	CMEND
TABC52	EQU	*
	DC.B	FEV,1,NL,12H
	DC.B	0C6H,55H
	DC.B	CMEND
TABC51	EQU	*
	DC.B	EV,2
	DC.B	CMNOIS,NOIS7,NL,2
TC50	EQU	*
	DC.B	0C2H,5,0C4H,4,0C2H,5,0C4H,4
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBC5	EQU	*
;----------------< 50 Bongo ( X68000 ) >----------------
;fev00	EQU	*
	CNF	3,7
	MD	3,0,2,0,2,0,6,0
	RSAR	0,24,0,26,0,26,2,22
	D1R	23,14,10,16
	D2R	0,0,0,0
	RRL	15,15,15,15,15,15,15,15
	TL	0,40,57,0
;----------------< 54 Tubular Bells ( X68000 ) >----------------
;fev01	EQU	*
	CNF	4,0
	MD	7,3,2,7,7,7,25,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	7,10,7,13
	D2R	0,0BH,0,0BH
	RRL	15,1,15,0,15,1,15,0
	TL	35,0,35,0
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・
;☆・ＳＣ６・リングのちらばり音  ・「チャリリリーン」                  ・
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・
SC6:
	TDW	TIMBC6,SC6		; VOICE TOP ADDR.

	DC.B	1,2			; BASE,USE CHAN NO

	DC.B	80H,4			; FLAG,CHAN
	TDW	TABC60,SC6		; FM 1ch TABLE POINTER
	DC.B	0,005H		 	; BIAS,VOLM

	DC.B	80H,5			; FLAG,CHAN
	TDW	TABC61,SC6		; FM 1ch TABLE POINTER
	DC.B	0,008H		 	; BIAS,VOLM

;----------------- TABLE DATA ---------------
TABC60	EQU	*
	DC.B	FEV,0
TC60	EQU	*
	DC.B	0C6H,2,5,5,5,5,5,5,3AH
	DC.B	CMEND
TABC61	EQU	*
	DC.B	FEV,0
	DC.B	NL,2,0C4H,2,5,15H,2,5,32H
	DC.B	CMEND
;	DC.B	NL,2
;	DC.B	CMJUMP
;	JDW	TABC60

;----------------- VOICE DATA ---------------
TIMBC6	EQU	*
;----------------< 54 Tubular Bells ( X68000 ) >----------------
	CNF	4,0
	MD	7,3,2,7,7,7,25,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	7,10,7,13
	D2R	0,0BH,0,0BH
	RRL	15,1,15,0,15,1,15,0
	TL	35,0,35,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣ７・吊り天井巻きとり音　・「カラカラカラ」　　　              ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC7:
	TDW	TIMBC7,SC7		; VOICE TOP ADDR.

	DC.B	1,1			; BASE,USE CHAN NO
	DC.B	80H,5			; FLAG,CHAN
	TDW	TABC70,SC7		; FM 1ch TABLE POINTER
	DC.B	0,0		 	; BIAS,VOLM

;----------------- TABLE DATA ---------------
TABC70	EQU	*
	DC.B	FEV,0
TC70	EQU	*
	DC.B	0BEH,5,NL,4,0BEH,4,NL,4
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBC7	EQU	*
	DC.B	$28
	DC.B	$2F,$5F,$37,$2B
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$15,$15,$15,$13
	DC.B	$13,$0C,$0D,$10
	DC.B	$2F,$2F,$3F,$2F
	DC.B	$00,$10,$1F,$80
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣ８・炎　　　            ・「ブォー」                          ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC8:
	TDW	TIMBC8,SC8		; VOICE TOP ADDR.

	DC.B	1,1			; BASE,USE CHAN NO

	DC.B	80H,0C0H		; FLAG,CHAN
	TDW	TABC80,SC8		; FM 1ch TABLE POINTER
	DC.B	0,0		 	; BIAS,VOLM

		;------ TABLE DATA --------
TABC80	EQU	*
	DC.B	EV,0,CMNOIS,NOIS7
	DC.B	0A7H,25H
	DC.B	CMEND

		;------ VOICE DATA --------
TIMBC8	EQU	*
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣ９・点数のでる音　　    ・「パゥォーン」　                    ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SC9:
	TDW	TIMBC9,SC9			; VOICE TOP ADDR.
	DC.B	1,1				; BASE,USE CHAN NO

	DC.B	80H,5				; FLAG,CHAN
	TDW	TABC91,SC9			; TABLE POINTER
	DC.B	0EH,0		 		; BIAS,VOLM

	;---------- TABLE DATA ----------
TABC91	EQU	*
	DC.B	FEV,0,FVR,1,1,33H,18H
	DC.B	0B9H,1AH
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBC9	EQU	*
	DC.B	$3B
	DC.B	$0A,$31,$05,$02
	DC.B	$5F,$5F,$5F,$5F
	DC.B	$04,$14,$16,$0C
	DC.B	$00,$04,$00,$00
	DC.B	$1F,$6F,$D8,$FF
	DC.B	$03,$25,$00,$80
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣＡ・画面きりかえ音      ・「タッタッタッ」「シャコシャコ」　　・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SCA:
	TDW	TIMBCA,SCA		; VOICE TOP ADDR.

	DC.B	1,1			; BASE,USE CHAN NO
	DC.B	80H,05H			; FLAG,CHAN
	TDW	TABCA0,SCA		; FM 1ch TABLE POINTER
	DC.B	0,2		 	; BIAS,VOLM

;----------------- TABLE DATA -------------------
TABCA0	EQU	*
	DC.B	FEV,0
	DC.B	FVR,1,1,5BH,2
	DC.B	0CCH,65H
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBCA	EQU	*
	DC.B	$20
	DC.B	$36,$35,$30,$31
	DC.B	$41,$49,$3B,$4B
	DC.B	$09,$06,$09,$08
	DC.B	$01,$03,$02,$A9
	DC.B	$0F,$0F,$0F,$0F
	DC.B	$29,$27,$23,$80
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣＢ・爆発音　（軽）　　　・「ドッカーン」　                    ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SCB:
	TDW	TIMBCB,SCB		; VOICE TOP ADDR.

	DC.B	1,2			; base,use chian no

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABCB2,SCB		; FM 1ch table pointer
	DC.B	00H,000H	 	; bias,volm

	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABCB1,SCB		; FM 1ch table pointer
	DC.B	00H,000H	 	; bias,volm

		;------ TABLE DATA --------
TABCB2	EQU	*
TCB0	EQU	*
	DC.B	FEV,0
	DC.B	FVR,3,1,20H,4
TCB2	EQU	*
	DC.B	81H,24,CMVADD,0AH,CMREPT,0,6
	JDW	TCB2
	DC.B	CMEND

TABCB1	EQU	*
	DC.B	FVR,1,1,15,5,CMNOIS,NOIS7
TCB1	EQU	*
	DC.B	0B0h,24,TIE,PVADD,3,CMREPT,0,5
	JDW	TCB1
	DC.B	CMEND

		;------- VOICE DATA --------
TIMBCB	EQU	*
	CNF	1,31
	MD	1,2,0,3,0,1,2,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	5,24,9,2
	D2R	11,31,16,5
	RRL	15,1,15,2,15,4,15,2
	TL	0EH,07H,04H,0
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣＣ・スーパージャンプ　　・「ピュー」                          ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SCC:
	TDW	TIMBCC,SCC		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABCC0,SCC		; FM 1ch table pointer
	DC.B	000H,002H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABCC0	EQU	*
	DC.B	FEV,0
	DC.B	NL,1
	DC.B	FVR,3,1,5DH,0FH
	DC.B	0B0H,0CH
	DC.B	VROFF
TACC	DC.B	CMTAB,CMVADD,2,0BDH,2
	DC.B	CMREPT,0,19H
	JDW	TACC
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBCC	EQU	*
;----------------< 120 Chopper Bass 1 (REMAKE) >----------------
fev77	EQU	*
	CNF	0,4
	MD	6,3,5,3,0,3,1,3
	RSAR	3,31,3,31,2,31,2,31
	D1R	7,6,9,6
	D2R	7,6,6,8
	RRL	15,2,15,1,15,1,15,15
	TL	22,48,19,0
	even

;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;☆・ＳＣＤ・スコアカウント　　　・「ピッ」　　　　　　　              ・  
;  ・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SCD:
	TDW	TIMBCD,SCD		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,0C0H		; FLAG,CHIAN
	TDW	TABCD0,SCD		; FM 1ch table pointer
	DC.B	000H,000H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABCD0	EQU	*
	DC.B	0BBH,2
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBCD	EQU	*
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣＥ・*アイテムを取る音　 ・「キラン　キラン」                  ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SCE:
	TDW	TIMBCE,SCE		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABCE0,SCE		; FM 1ch table pointer
	DC.B	000H,005H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABCE0	EQU	*
	DC.B	FEV,0,LRPAN,LSET
	DC.B	0C1H,4H,0C4H,5H,0C9H,1BH
	DC.B	CMEND
	
;----------------- VOICE DATA ---------------
TIMBCE	EQU	*
;----------------< 54 Tubular Bells ( X68000 ) >----------------
	CNF	4,0
	MD	7,3,2,7,7,7,25,3
	RSAR	0,31,0,31,0,31,0,31
	D1R	7,10,7,13
	D2R	0,0BH,0,0BH
	RRL	15,1,15,0,15,1,15,0
	TL	35,0,35,0
	even

;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
;・ＳＣＦ・カンバンの回る音    ・　　　　　　　　　　　              ・  
;・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・・  
SCF:
	TDW	TIMBCF,SCF		; VOICE TOP ADDR.

	DC.B	1,2			; base,use chian no

	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABCF0,SCF		; FM 1ch table pointer
	DC.B	27H,3		 	; bias,volm

	DC.B	80H,5			; FLAG,CHIAN
	TDW	TABCF1,SCF		; FM 1ch table pointer
	DC.B	27H,0		 	; bias,volm

;----------------- TABLE DATA -------------------
TABCF0	EQU	*
	DC.B	NL,4
TABCF1	EQU	*
	DC.B	FEV,0
TCF0	EQU	*
	DC.B	0B4H,5,CMVADD,2
	DC.B	CMREPT,0,15H
	JDW	TCF0
	DC.B	CMEND

;----------------- VOICE DATA ---------------
TIMBCF	EQU	*
;-----------< SUZU NO MOTO (REMAKE) >-------------
	DC.B	0F4H
	DC.B	006H,004H,00FH,00EH
	DC.B	01FH,01FH,01FH,01FH
	DC.B	000H,000H,00BH,00BH
	DC.B	000H,000H,005H,008H
	DC.B	00FH,00FH,0FFH,0FFH
	DC.B	00CH,08BH,003H,080H
	even
