;*********************************************************
;*		HEGSNG8A.S     ( Song Data )		*
;*  			ORG. MDSNG11F.S			*
;*		'HEDGE'					*
;*		 for Mega Drive (68k)			*
;*			Ver  1.1 / 1990.7.3		*
;*				       By Y.MAKINO	*
;*********************************************************

;	section	soundtop
;
;	xdef	S8A
;
;	nolist
;	include	SOUND\HEGeq.LIB
;	include	SOUND\HEGmcr.LIB
;	include	SOUND\HEGtb.LIB
;	list

;<<<<<<< S8A USE CHANNEL >>>>>>>>
FM8A	EQU	6		; FM Use Channel for S8A
PSG8A	EQU	3		; PSG Use Channel for S8A
;<<<<<<<<<< S8A TEMPO >>>>>>>>>>>
TP8A	EQU	1		; Tempo for S8A
DL8A	EQU	5		; Delay Counter for S8A
;<<<<<<<<< S8A FM BIAS >>>>>>>>>>
FB8AM	EQU	0F4H		; STRINGS
FB8AB	EQU	0F4H		; BASS
FB8AK1	EQU	0F4H		; BRASS
FB8AK2	EQU	0F4H		; CHEMBALO
FB8AK3	EQU	0F4H		; SUBSTRINGS
PB8AM	EQU	0D0H		; PSG 1
PB8AB	EQU	0DCH		; PSG 2
PB8AK	EQU	0		; PSG 3
;<<<<<<<<<<< S8A VOLM >>>>>>>>>>>
FA8AM	EQU	0CH	   	; FM Melo
FA8AB	EQU	09H	    	; FM Bass
FA8AK1	EQU	0DH	    	; FM Back 1
FA8AK2	EQU	0CH	    	; FM Back 2
FA8AK3	EQU	0EH	    	; FM Back 3
PA8AM	EQU	3		; PSG 1
PA8AB	EQU	6		; PSG 2
PA8AK	EQU	4		; PSG 3
;<<<<<<<<<<< S8A VIBR >>>>>>>>>>>
PV8AM	EQU	0		; PSG 1
PV8AB	EQU	0		; PSG 2
PV8AK	EQU	0		; PSG 3
;<<<<<<<<<<< S8A ENVE >>>>>>>>>>>
PE8AM	EQU	5		; PSG 1
PE8AB	EQU	5		; PSG 2
PE8AK	EQU	4		; PSG 3

;********************************
;*     HEADDER                  *
;********************************

S8A:
	TDW	TIMB8A,S8A		; Voice Top Address
	DC.B	FM8A,PSG8A,TP8A,DL8A	; FM Channel,PSG Channel,Tempo,Delay

	TDW	TAB8AD,S8A		; FM 6ch Table Pointer
	DC.B	0,0			; Bias,Volm

	TDW	TAB8A0,S8A		; FM 0ch Table Pointer
	DC.B	FB8AM,FA8AM	 	; Bias,Volm

	TDW	TAB8A1,S8A		; FM 1ch Table Pointer
	DC.B	FB8AB,FA8AB		; Bias,Volm

	TDW	TAB8A2,S8A		; FM 2ch Table Pointer
	DC.B	FB8AK1,FA8AK1		; Bias,Volm

	TDW	TAB8A3,S8A		; FM 4ch Table Pointer
	DC.B	FB8AK2,FA8AK2		; Bias,Volm

	TDW	TAB8A4,S8A		; FM 5ch Table Pointer
	DC.B	FB8AK3,FA8AK3		; Bias,Volm

	TDW	TAB8A0P,S8A		; PSG 1ch Table Pointer
	DC.B	PB8AM,PA8AM,PV8AM,PE8AM	; Bias,Volm,Vibr,Enve

	TDW	TAB8A1P,S8A		; PSG 2ch Table Pointer
	DC.B	PB8AB,PA8AB,PV8AB,PE8AB	; Bias,Volm,Vibr,Enve

	TDW	TAB8A2P,S8A		; PSG 3ch Table Pointer
	DC.B	PB8AK,PA8AK,PV8AK,PE8AK	; Bias,Volm,Vibr,Enve

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  SUBMELO  >>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8A4	EQU	*
	DC.B	FDT,3
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  MELO  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8A0	EQU	*
	DC.B	FEV,0
	DC.B	NL,L1+L4
	DC.B	DF6,LF4+L16,NL,L16,DF6,L8,NL
	DC.B	DN6,L4+L16,NL,L16,BN5,L2,NL,L8
	DC.B	DF6,NL,DF6,NL,DF6,NL,AN5,NL
	DC.B	GN5,L4+L16,NL,L16,BN5,L4,NL,LF4
	DC.B	AN5,L8,NL,DF6,NL,AN6,NL,EN6,L4
	DC.B	NL,L8,AF6,LF4,AN6,L8,NL,LF4+L1+L1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8A1	EQU	*
	DC.B	FEV,1
	DC.B	SET_TFLG,1
	DC.B	NL,L1
	DC.B	AN3,L8,NL,AN3,NL,EN3,NL,EN3,NL
	DC.B	GN3,LF4,GF3,L4,GN3,L8,GF3,L4
	DC.B	AN3,L8,NL,AN3,NL,EN3,NL,EN3,NL
	DC.B	DN4,LF4,DF4,L4,DN4,L8,DF4,L4
	DC.B	NL,AN2,NL,AN2
	DC.B	NL,L8,AF3,LF4,AN3,L8,NL
	DC.B	AN2,L4+L1+L1
	DC.B	SET_TFLG,1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS 1  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8A2	EQU	*
	DC.B	FEV,2
	DC.B	NL,L1
	DC.B	EN6,L8,NL,EN6,NL,DF6,NL,DF6,NL
	DC.B	DN6,L4+L16,NL,L16,DN6,L2,NL,L8
	DC.B	EN6,NL,EN6,NL,DF6,NL,DF6,NL
	DC.B	GN6,L4+L16,NL,L16,GN6,L2,NL,L8
	DC.B	EN6,L4,NL,EN6,NL
	DC.B	NL,L8,EF6,LF4,EN6,L4
	DC.B	CMVADD,-4,FEV,1,FDT,3,AN2,L4+L1+L1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS 2  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8A3	EQU	*
	DC.B	FEV,2
	DC.B	NL,L1
	DC.B	DF6,L8,NL,DF6,NL,AN5,NL,AN5,NL
	DC.B	BN5,L4+L16,NL,L16,BN5,L2,NL,L8
	DC.B	DF6,NL,DF6,NL,AN5,NL,AN5,NL
	DC.B	DN6,L4+L16,NL,L16,DN6,L2,NL,L8
	DC.B	DF6,L4,NL,DF6,NL
	DC.B	NL,L8,CN6,LF4,DF6,L4
	DC.B	CMVADD,-3,FEV,1,FVR,0,1,6,4,AN2,L4+L1+L1
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 3  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8A2P	EQU	*
	DC.B	CMNOIS,NOIS7
	DC.B	NL,L1
T8A2P	EQU	*
	DC.B	CMGATE,3,0C6H,L4,CMGATE,0CH,L4,CMGATE,3,L4,CMGATE,0CH,L4
	DC.B	CMREPT,0,5
	JDW	T8A2P
	DC.B	CMGATE,3,L8,CMGATE,0EH,LF4,CMGATE,3,L4,CMGATE,0FH,L4
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  DRUMS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8AD	EQU	*
	DC.B	NL,L4,S,S,S
	DC.B	B,S,B,S,B,S,B,S
	DC.B	B,S,B,S
	DC.B	B,S,B,L8,NL,L16_3,S,S,S,LF8,S,L16
	DC.B	B,L4,S,B,S,B,L8,S,LF4,S,L4,B
TAB8A0P	EQU	*
TAB8A1P	EQU	*
	DC.B	CMEND


;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  VOICE   >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TIMB8A	EQU	*
;----------------< 101 Saxophone 1 REMAKE >----------------
;fev00	EQU	*
	CNF	2,7
	MD	1,5,8,0,1,5,2,0
	RSAR	0,30,0,30,0,30,0,16
	D1R	31,31,31,15
	D2R	0,0,0,2
	RRL	15,0,15,0,15,0,15,1
	TL	24,36,34,1
;----------------< 120 Chopper Bass 1 >----------------
;fev01	EQU	*
	CNF	0,4
	MD	6,3,5,3,0,3,1,3
	RSAR	3,31,3,31,2,31,2,31
	D1R	7,6,9,6
	D2R	7,6,6,8
	RRL	15,2,15,1,15,1,15,15
	TL	25,55,19,0
;----------------< 66 Trumpet 1 >----------------
;fev02	EQU	*
	CNF	2,7
	MD	1,0,7,0,1,0,1,0
	RSAR	2,14,2,14,2,13,1,19
	D1R	14,14,14,3
	D2R	0,0,0,0
	RRL	15,1,15,15,15,1,15,0
	TL	24,40,39,0
