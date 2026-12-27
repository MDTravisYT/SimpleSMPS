;*********************************************************
;*		HEGSNG93.S     ( Song Data )		*
;*  			ORG. MDSNG11F.S			*
;*		'HEDGE'					*
;*		 for Mega Drive (68k)			*
;*			Ver  1.1 / 1990.7.3		*
;*				       By Y.MAKINO	*
;*********************************************************

;	section	soundtop
;
;	xdef	S93
;
;	nolist
;	include	SOUND\HEGeq.LIB
;	include	SOUND\HEGmcr.LIB
;	include	SOUND\HEGtb.LIB
;	list

;<<<<<<< S93 USE CHANNEL >>>>>>>>
FM93	EQU	7		; FM Use Channel for S93
PSG93	EQU	3		; PSG Use Channel for S93
;<<<<<<<<<< S93 TEMPO >>>>>>>>>>>
TP93	EQU	1		; Tempo for S93
DL93	EQU	6		; Delay Counter for S93
;<<<<<<<<< S93 FM BIAS >>>>>>>>>>
FB93M	EQU	0F4H		; MELO
FB93B	EQU	0F4H		; SUBMELO
FB93K1	EQU	0F4H		; MELO 2
FB93K2	EQU	0F4H		; BRASS
FB93K3	EQU	0F4H		; BRASS
FB93K4	EQU	0F4H		; BRASS
PB93M	EQU	0F4H		; PSG 1
PB93B	EQU	0F4H		; PSG 2
PB93K	EQU	0F4H		; PSG 3
;<<<<<<<<<<< S93 VOLM >>>>>>>>>>>
FA93M	EQU	8	   	; MELO
FA93B	EQU	8	    	; SUBMELO
FA93K1	EQU	7	    	; MELO 2
FA93K2	EQU	16H	    	; BRASS
FA93K3	EQU	16H	    	; BRASS
FA93K4	EQU	16H	    	; BRASS
PA93M	EQU	2		; PSG 1
PA93B	EQU	2		; PSG 2
PA93K	EQU	0		; PSG 3
;<<<<<<<<<<< S93 VIBR >>>>>>>>>>>
PV93M	EQU	0		; PSG 1
PV93B	EQU	0		; PSG 2
PV93K	EQU	0		; PSG 3
;<<<<<<<<<<< S93 ENVE >>>>>>>>>>>
PE93M	EQU	4		; PSG 1
PE93B	EQU	5		; PSG 2
PE93K	EQU	4		; PSG 3

;********************************
;*     HEADDER                  *
;********************************

S93:
	TDW	TIMB93,S93		; Voice Top Address
	DC.B	FM93,PSG93,TP93,DL93	; FM Channel,PSG Channel,Tempo,Delay

	TDW	TAB93D,S93		; FM 6ch Table Pointer
	DC.B	0,0			; Bias,Volm

	TDW	TAB930,S93		; FM 0ch Table Pointer
	DC.B	FB93M,FA93M	 	; Bias,Volm

	TDW	TAB931,S93		; FM 1ch Table Pointer
	DC.B	FB93B,FA93B		; Bias,Volm

	TDW	TAB932,S93		; FM 2ch Table Pointer
	DC.B	FB93K1,FA93K1		; Bias,Volm

	TDW	TAB933,S93		; FM 4ch Table Pointer
	DC.B	FB93K2,FA93K2		; Bias,Volm

	TDW	TAB934,S93		; FM 5ch Table Pointer
	DC.B	FB93K3,FA93K3		; Bias,Volm

	TDW	TAB935,S93		; FM 5ch Table Pointer
	DC.B	FB93K4,FA93K4		; Bias,Volm

	TDW	TAB930P,S93		; PSG 1ch Table Pointer
	DC.B	PB93M,PA93M,PV93M,PE93M	; Bias,Volm,Vibr,Enve

	TDW	TAB931P,S93		; PSG 2ch Table Pointer
	DC.B	PB93B,PA93B,PV93B,PE93B	; Bias,Volm,Vibr,Enve

	TDW	TAB932P,S93		; PSG 3ch Table Pointer
	DC.B	PB93K,PA93K,PV93K,PE93K	; Bias,Volm,Vibr,Enve

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  MELO 2  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB932	EQU	*
	DC.B	FDT,2
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  MELO  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB930	EQU	*
	DC.B	FEV,0
	DC.B	EN5,6,GN5,CN6,EN6,0CH,CN6,GN6,2AH
	DC.B	CMEND

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  SUBMELO  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB931	EQU	*
	DC.B	FEV,0
	DC.B	CN5,6,EN5,GN5,CN6,0CH,AN5,DN6,2AH
	DC.B	CMEND

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS   >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB933	EQU	*
	DC.B	FEV,1
	DC.B	EN5,12,EN5,6,GN5,6,NL,GN5,NL,CN6,2AH
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB934	EQU	*
	DC.B	FEV,1
	DC.B	CN6,12,CN6,6,EN6,6,NL,EN6,NL,GN6,2AH
	DC.B	CMEND

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB935	EQU	*
	DC.B	FEV,1
	DC.B	GN5,12,GN5,6,CN6,6,NL,CN6,NL,EN6,2AH
	DC.B	CMEND

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 2  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB931P	EQU	*
	DC.B	NL,45
T931	EQU	*
	DC.B	GN5,L8,FN5,EN5,DN5
	DC.B	PVADD,3
	DC.B	CMREPT,0,4
	JDW	T931
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 1  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB930P	EQU	*
	DC.B	SET_TFLG,1
	DC.B	NL,2
	DC.B	NL,45
T930	EQU	*
	DC.B	GN5,L8,FN5,EN5,DN5
	DC.B	PVADD,3
	DC.B	CMREPT,0,4
	JDW	T930
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 3  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB932P	EQU	*
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  DRUMS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB93D	EQU	*
	DC.B	SET_TFLG,1
	DC.B	CMEND


;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  VOICE   >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TIMB93	EQU	*
;-------------< BELL MITAI >------------
;fev00	EQU	*
	DC.B	$04
	DC.B	$35,$72,$54,$46
	DC.B	$1F,$1F,$1F,$1F
	DC.B	$07,$0A,$07,$0D
	DC.B	$00,$0B,$00,$0B
	DC.B	$1F,$0F,$1F,$0F
	DC.B	$23,$14,$1D,$80

;-------------< BRASS MITAI >-----------
;fev01	EQU	*
	CNF	4,7
	MD	1,3,2,5,0,5,0,3
	RSAR	1,18,1,19,1,18,1,19
	D1R	8,0,8,0
	D2R	4,0,4,0
	RRL	0,1,7,0,0,1,7,0
	TL	26,0,22,0
