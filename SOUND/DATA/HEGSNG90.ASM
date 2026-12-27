;*********************************************************
;*		HEGSNG90.S     ( Song Data )		*
;*  			ORG. MDSNG11F.S			*
;*		'HEDGE'					*
;*		 for Mega Drive (68k)			*
;*			Ver  1.1 / 1990.7.3		*
;*				       By Y.MAKINO	*
;*********************************************************

;	section	soundtop
;
;	xdef	S90
;
;	nolist
;	include	SOUND\HEGeq.LIB
;	include	SOUND\HEGmcr.LIB
;	include	SOUND\HEGtb.LIB
;	list

;<<<<<<< S90 USE CHANNEL >>>>>>>>
FM90	EQU	6		; FM Use Channel for S90
PSG90	EQU	3		; PSG Use Channel for S90
;<<<<<<<<<< S90 TEMPO >>>>>>>>>>>
TP90	EQU	1		; Tempo for S90
DL90	EQU	7		; Delay Counter for S90
;<<<<<<<<< S90 FM BIAS >>>>>>>>>>
FB90M	EQU	0E8H-3		; BRASS 1
FB90B	EQU	0E8H		; BRASS 2
FB90K1	EQU	0F4H		; BRASS 3
FB90K2	EQU	0F4H		; BRASS 1 SUB
FB90K3	EQU	0F4H		; BRASS 3 SUB
PB90M	EQU	0D0H		; PSG 1
PB90B	EQU	0DCH		; PSG 2
PB90K	EQU	0DCH		; PSG 3
;<<<<<<<<<<< S90 VOLM >>>>>>>>>>>
FA90M	EQU	08H	   	; FM Melo
FA90B	EQU	08H	    	; FM Bass
FA90K1	EQU	0FH	    	; FM Back 1
FA90K2	EQU	0FH	    	; FM Back 2
FA90K3	EQU	0AH	    	; FM Back 3
PA90M	EQU	3		; PSG 1
PA90B	EQU	6		; PSG 2
PA90K	EQU	0		; PSG 3
;<<<<<<<<<<< S90 VIBR >>>>>>>>>>>
PV90M	EQU	0		; PSG 1
PV90B	EQU	0		; PSG 2
PV90K	EQU	0		; PSG 3
;<<<<<<<<<<< S90 ENVE >>>>>>>>>>>
PE90M	EQU	5		; PSG 1
PE90B	EQU	5		; PSG 2
PE90K	EQU	4		; PSG 3

;********************************
;*     HEADDER                  *
;********************************

S90:
	TDW	TIMB90,S90		; Voice Top Address
	DC.B	FM90,PSG90,TP90,DL90	; FM Channel,PSG Channel,Tempo,Delay

	TDW	TAB90D,S90		; FM 6ch Table Pointer
	DC.B	0,0			; Bias,Volm

	TDW	TAB900,S90		; FM 0ch Table Pointer
	DC.B	FB90M,FA90M	 	; Bias,Volm

	TDW	TAB901,S90		; FM 1ch Table Pointer
	DC.B	FB90B,FA90B		; Bias,Volm

	TDW	TAB902,S90		; FM 2ch Table Pointer
	DC.B	FB90K1,FA90K1		; Bias,Volm

	TDW	TAB903,S90		; FM 4ch Table Pointer
	DC.B	FB90K2,FA90K2		; Bias,Volm

	TDW	TAB904,S90		; FM 5ch Table Pointer
	DC.B	FB90K3,FA90K3		; Bias,Volm

	TDW	TAB900P,S90		; PSG 1ch Table Pointer
	DC.B	PB90M,PA90M,PV90M,PE90M	; Bias,Volm,Vibr,Enve

	TDW	TAB901P,S90		; PSG 2ch Table Pointer
	DC.B	PB90B,PA90B,PV90B,PE90B	; Bias,Volm,Vibr,Enve

	TDW	TAB902P,S90		; PSG 3ch Table Pointer
	DC.B	PB90K,PA90K,PV90K,PE90K	; Bias,Volm,Vibr,Enve

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  SAX  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB900	EQU	*
	DC.B	FEV,0
	DC.B	NL,L1

T9000	EQU	*
	DC.B	CMBIAS,1
	DC.B	NL,L4,EF6,LF4,NL,L8,EF6,NL
	DC.B	EN6,L4,NL,L8,DF6,L2,NL,L8
	DC.B	CMREPT,0,3
	JDW	T9000
	DC.B	FN6,L8,NL,FN6,NL,FN6,NL,CN6,NL
	DC.B	BF5,L4,NL,L8,DN6,L8+L2+L1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB901	EQU	*
	DC.B	FEV,1,CMVADD,2,CMBIAS,-12
	DC.B	SET_TFLG,1
	DC.B	AN5,L4,AF5,GN5,GF5,CMVADD,-2,CMBIAS,12
	DC.B	FEV,2
T9010	EQU	*
	DC.B	AN4,L8,NL,AN4,NL,EN4,NL,EN4,NL
	DC.B	GN4,LF4,GF4,L4,GN4,L8,GF4,L4
	DC.B	CMBIAS,1
	DC.B	CMREPT,0,3
	JDW	T9010
	DC.B	CMBIAS,-3

	DC.B	BN4,L8,NL,BN4,NL,GF4,NL,GF4,NL
	DC.B	EN5,L4,NL,L8,EF5,L8+L2+L1
	DC.B	SET_TFLG,1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  MARIMBA 1  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB902	EQU	*
	DC.B	FEV,3
	DC.B	NL,L1
T9020	EQU	*
	DC.B	EN6,L8,NL,EN6,NL,DF6,NL,DF6,NL
	DC.B	DN6,LF4,DN6,L2+L8
	DC.B	CMREPT,0,3
	JDW	T9020

	DC.B	EN6,L8,NL,EN6,NL,DF6,NL,DF6,NL
	DC.B	GN6,L4,NL,L8,GN6,L8+L2
	DC.B	TIE,L1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  MARIMBA 2  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB903	EQU	*
	DC.B	FEV,3
	DC.B	NL,L1
T9030	EQU	*
	DC.B	DF6,L8,NL,DF6,NL,AN5,NL,AN5,NL
	DC.B	BN5,LF4,BN5,L2+L8
	DC.B	CMREPT,0,3
	JDW	T9030
	DC.B	DF6,L8,NL,DF6,NL,AN5,NL,AN5,NL
	DC.B	DN6,L4,NL,L8,DN6,L8+L2+L1
TAB904	EQU	*
TAB900P	EQU	*
TAB901P	EQU	*
TAB902P	EQU	*
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  DRUMS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB90D	EQU	*
	DC.B	NL,L1
T90D0	EQU	*
	DC.B	B,L4,S
	DC.B	CMREPT,0,7*2
	JDW	T90D0
	DC.B	B,L4,S,L8,B,L4
	DC.B	CMEND


;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  VOICE   >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TIMB90	EQU	*
;----------------< 101 Saxophone 1 REMAKE >----------------
;fev00	EQU	*
	CNF	2,7
	MD	1,5,8,0,1,5,2,0
	RSAR	0,30,0,30,0,30,0,16
	D1R	31,31,31,15
	D2R	0,0,0,2
	RRL	15,0,15,0,15,0,15,1
	TL	24,36,34,1
;----------------< 144 Syn-Sound 11 REMAKE-BIAS-12 >----------------
;fev01	EQU	*
	CNF	3,7
	MD	2,5,1,3,1,3,1,5
	RSAR	0,18,0,20,0,18,0,20
	D1R	13,0,13,2
	D2R	0,0,0,1
	RRL	15,4,15,0,15,5,15,3
	TL	30,24,45,0
;----------------< @003 ( MOKO MOKO BASS ) >----------------
;fev02	EQU	*
	CNF	2,7
	MD	1,6,12,3,4,1,1,3
	RSAR	2,28,3,27,2,28,3,26
	D1R	4,9,4,3
	D2R	3,1,3,0
	RRL	15,1,15,0,15,0,15,10
	TL	33,71,49,0
;----------------< 10 Electric Piano 3 REMAKE >----------------
;fev03	EQU	*
	CNF	4,3
	MD	15,6,1,0,1,2,1,7
	RSAR	2,31,3,27,2,30,1,30
	D1R	15,7,6,7
	D2R	8,10,11,0
	RRL	15,8,15,8,15,15,15,15
	TL	18H,13,26H,0
