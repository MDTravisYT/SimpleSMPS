;*********************************************************
;*		HEGSNG8D.S     ( Song Data )		*
;*  			ORG. MDSNG11F.S			*
;*		'HEDGE'					*
;*		 for Mega Drive (68k)			*
;*			Ver  1.1 / 1990.7.3		*
;*				       By Y.MAKINO	*
;*********************************************************

;	section	soundtop
;
;	xdef	S8D
;
;	nolist
;	include	SOUND\HEGeq.LIB
;	include	SOUND\HEGmcr.LIB
;	include	SOUND\HEGtb.LIB
;	list

;<<<<<<< S8D USE CHANNEL >>>>>>>>
FM8D	EQU	6		; FM Use Channel for S8D
PSG8D	EQU	3		; PSG Use Channel for S8D
;<<<<<<<<<< S8D TEMPO >>>>>>>>>>>
TP8D	EQU	2		; Tempo for S8D
DL8D	EQU	6		; Delay Counter for S8D
;<<<<<<<<< S8D FM BIAS >>>>>>>>>>
FB8DM	EQU	0		; STRINGS
FB8DB	EQU	0F4H		; BASS
FB8DK1	EQU	0F4H		; BRASS
FB8DK2	EQU	0F4H		; CHEMBALO
FB8DK3	EQU	0		; SUBSTRINGS
PB8DM	EQU	0D0H		; PSG 1
PB8DB	EQU	0DCH		; PSG 2
PB8DK	EQU	0DCH		; PSG 3
;<<<<<<<<<<< S8D VOLM >>>>>>>>>>>
FA8DM	EQU	12H	   	; STRINGS
FA8DB	EQU	0DH	    	; BASS
FA8DK1	EQU	0AH	    	; BRASS
FA8DK2	EQU	0FH	    	; CHEMBALO
FA8DK3	EQU	12H	    	; SUBSTRINGS
PA8DM	EQU	3		; PSG 1
PA8DB	EQU	6		; PSG 2
PA8DK	EQU	0		; PSG 3
;<<<<<<<<<<< S8D VIBR >>>>>>>>>>>
PV8DM	EQU	0		; PSG 1
PV8DB	EQU	0		; PSG 2
PV8DK	EQU	0		; PSG 3
;<<<<<<<<<<< S8D ENVE >>>>>>>>>>>
PE8DM	EQU	5		; PSG 1
PE8DB	EQU	5		; PSG 2
PE8DK	EQU	4		; PSG 3

;********************************
;*     HEADDER                  *
;********************************

S8D:
	TDW	TIMB8D,S8D		; Voice Top Address
	DC.B	FM8D,PSG8D,TP8D,DL8D	; FM Channel,PSG Channel,Tempo,Delay

	TDW	TAB8DD,S8D		; FM 6ch Table Pointer
	DC.B	0,0			; Bias,Volm

	TDW	TAB8D0,S8D		; FM 0ch Table Pointer
	DC.B	FB8DM,FA8DM	 	; Bias,Volm

	TDW	TAB8D1,S8D		; FM 1ch Table Pointer
	DC.B	FB8DB,FA8DB		; Bias,Volm

	TDW	TAB8D2,S8D		; FM 2ch Table Pointer
	DC.B	FB8DK1,FA8DK1		; Bias,Volm

	TDW	TAB8D3,S8D		; FM 4ch Table Pointer
	DC.B	FB8DK2,FA8DK2		; Bias,Volm

	TDW	TAB8D4,S8D		; FM 5ch Table Pointer
	DC.B	FB8DK3,FA8DK3		; Bias,Volm

	TDW	TAB8D0P,S8D		; PSG 1ch Table Pointer
	DC.B	PB8DM,PA8DM,PV8DM,PE8DM	; Bias,Volm,Vibr,Enve

	TDW	TAB8D1P,S8D		; PSG 2ch Table Pointer
	DC.B	PB8DB,PA8DB,PV8DB,PE8DB	; Bias,Volm,Vibr,Enve

	TDW	TAB8D2P,S8D		; PSG 3ch Table Pointer
	DC.B	PB8DK,PA8DK,PV8DK,PE8DK	; Bias,Volm,Vibr,Enve

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  SUBSTRINGS  >>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8D4	EQU	*
	DC.B	FDT,3
	DC.B	CMJUMP
	JDW	T8D000
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STRINGS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8D0	EQU	*
	DC.B	FVR,1AH,1,6,4
T8D000	EQU	*
	DC.B	FEV,0
	DC.B	BN6,L16,NL,AF6,NL,AF6,NL,BN6
	DC.B	BN6,NL,L2
T8D0	EQU	*
	DC.B	NL,L4,AN5,BN5,CN6
	DC.B	DN6,CN6,BN5,CN6
	DC.B	EN6,L1+L1
	DC.B	NL,L4,AN5,BN5,CN6
	DC.B	DN6,CN6,BN5,CN6
	DC.B	FN6,L1
	DC.B	GN6,L2,AF6
	DC.B	AN5,L4,AN5,AN5,AN5
	DC.B	BN5,BN5,BN5,BN5
	DC.B	CMJUMP
	JDW	T8D0
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8D1	EQU	*
	DC.B	FEV,1
	DC.B	SET_TFLG,1
	DC.B	EN4,L16,NL,EN3,NL,EN3,NL,EN4
	DC.B	EN4,NL,LF4,CN4,L16,BN3
T8D1	EQU	*
	DC.B	CMCALL
	JDW	SUB8D10
	DC.B	CN4,L16,BN3
	DC.B	CMCALL
	JDW	SUB8D10
	DC.B	AF3,L8
	DC.B	FN3,L4,FN3,LF8,FN3,L16,FN3,L8
	DC.B	FN3,L4,CN3,L8
	DC.B	GN3,GN3,L4,GN3,L8,EN3
	DC.B	EN3,L4,CN4,L16,BN3
	DC.B	SET_TFLG,1
	DC.B	CMJUMP
	JDW	T8D1
SUB8D10	EQU	*
	DC.B	AN3,L4,AN3,LF8,AN3,L16,AN3,L8
	DC.B	AN3,L4,EN3,L8
	DC.B	AN3,L16,EN3,AN3,L4,EN3,L8
	DC.B	AN3,L4,GN3
	DC.B	FN3,FN3,LF8,FN3,L16,FN3,L8
	DC.B	FN3,L4,CN3,L8
	DC.B	GN3,GN3,L4,GN3,L8,AF3
	DC.B	AF3,L4
	DC.B	CMRET
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8D2	EQU	*
	DC.B	FEV,2
	DC.B	EN7,L16,NL,EN6,NL,EN6,NL,EN7
	DC.B	EN7,L16,NL,L2
T8D2	EQU	*
	DC.B	CMCALL
	JDW	SUB8D20
	DC.B	DN7,L8,NL,CN7,L16,NL,BN6,NL
	DC.B	AF6,LF4
	DC.B	CMCALL
	JDW	SUB8D20
	DC.B	DN7,L8,NL,CN7,L16,NL,BN6,NL
	DC.B	AF6,LF4
	DC.B	AN5,L2,BN5,L4,CN6
	DC.B	BN5,L2,CN6,L4,DN6
	DC.B	CMJUMP
	JDW	T8D2
SUB8D20	EQU	*
	DC.B	NL,L2+L8,AN4,L16,NL,CN5,NL,EN5,NL
	DC.B	AN5,L16,GN5,AN5,L8+LF2+L8,CN7,L8,NL,AN6,L16,NL,FN6,NL
	DC.B	DN6,LF4+L8
	DC.B	CMRET
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  CHEMBALO  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8D3	EQU	*
	DC.B	FEV,2,CMVADD,-4,FDT,3
	DC.B	EN7,L16,NL,EN6,NL,EN6,NL,EN7
	DC.B	EN7,L16,NL,L2
	DC.B	CMVADD,4,FEV,3
T8D3	EQU	*
	DC.B	AN4,L8,EN4,BN4,EN4,CN5,EN4,BN4,EN4
	DC.B	AN4,EN4,BN4,EN4,CN5,EN4,BN4,EN4
	DC.B	AN4,EN4,BN4,EN4,CN5,EN4,AN4,EN4
	DC.B	BN4,EN4,DN5,EN4,CN5,EN4,BN4,EN4
	DC.B	CMREPT,0,2
	JDW	T8D3
T8D3B0	EQU	*
	DC.B	CN7,L16,BN6,BF6,AN6
	DC.B	CMREPT,0,4
	JDW	T8D3B0
T8D3B1	EQU	*
	DC.B	DN7,DF7,CN7,BN6
	DC.B	CMREPT,0,4
	JDW	T8D3B1
	DC.B	CMJUMP
	JDW	T8D3
;<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 1  >>>>>>>>>>>>>>>>>>>>>>>>
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 3  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 2  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8D0P	EQU	*
TAB8D1P	EQU	*
TAB8D2P	EQU	*
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  DRUMS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8DD	EQU	*
	DC.B	TP1,L8,TP3,TP3
	DC.B	TP1,L16,TP1,L8+L16,S,L16,S,L16,S,L16
	DC.B	S,L16,TP3,TP3
T8DD	EQU	*

	DC.B	S,L4,LF8,L16,L8,L8
	DC.B	TP1,TP3
	DC.B	S,S,L4,L8,L4,L4
	DC.B	L4,LF8,L16,L8
	DC.B	L8,TP1,L16,TP1,TP3,L8
	DC.B	S,L8,L4,L8,L8
	DC.B	L4,L8
	DC.B	CMREPT,0,2
	JDW	T8DD

	DC.B	L4,LF8,L16,L8
	DC.B	L4,L8
	DC.B	TP1,L8,TP3,TP1,TP3
	DC.B	TP1,TP3,TP1,TP3
	DC.B	CMJUMP
	JDW	T8DD


;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  VOICE   >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TIMB8D	EQU	*
;----------------< 43 Violin 1 >----------------
;fev00	EQU	*
	CNF	5,7
	MD	1,0,2,0,2,0,2,0
	RSAR	0,20,0,14,2,12,0,14
	D1R	8,5,2,5
	D2R	0,0,0,0
	RRL	15,1,15,1,15,1,15,1
	TL	26,18,39,0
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
;----------------< 116 Distortion Guitar 2 >----------------
;fev03	EQU	*
	CNF	2,7
	MD	2,4,3,4,4,1,1,7
	RSAR	0,31,0,18,0,31,0,31
	D1R	4,2,4,10
	D2R	1,1,2,2
	RRL	15,1,15,1,15,1,15,1
	TL	26,22,25,0
