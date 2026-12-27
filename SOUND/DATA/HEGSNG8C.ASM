;*********************************************************
;*		HEGSNG8C.S     ( Song Data )		*
;*  			ORG. MDSNG11E.S			*
;*		'HEDGE'					*
;*		 for Mega Drive (68k)			*
;*			Ver  1.1 / 1990.7.3		*
;*				       By Y.MAKINO	*
;*********************************************************

;	section	soundtop
;
;	xdef	S8C
;
;	nolist
;	include	SOUND\HEGeq.LIB
;	include	SOUND\HEGmcr.LIB
;	include	SOUND\HEGtb.LIB
;	list

;<<<<<<< S8C USE CHANNEL >>>>>>>>
FM8C	EQU	6		; FM Use Channel for S8C
PSG8C	EQU	3		; PSG Use Channel for S8C
;<<<<<<<<<< S8C TEMPO >>>>>>>>>>>
TP8C	EQU	2		; Tempo for S8C
DL8C	EQU	4		; Delay Counter for S8C
;<<<<<<<<< S8C FM BIAS >>>>>>>>>>
FB8CM	EQU	0E8H		; HARPSI
FB8CB	EQU	0E8H		; BASS
FB8CK1	EQU	0F4H		; BRASS 1
FB8CK2	EQU	0F4H		; STRINGS 1
FB8CK3	EQU	0F4H		; STRINGS 2
PB8CM	EQU	0D0H		; PSG 1
PB8CB	EQU	0D0H		; PSG 2 (BRASS 2)
PB8CK	EQU	0DCH		; PSG 3
;<<<<<<<<<<< S8C VOLM >>>>>>>>>>>
FA8CM	EQU	0FH	   	; HARPSI
FA8CB	EQU	08H	    	; BASS
FA8CK1	EQU	0FH	    	; BRASS 1
FA8CK2	EQU	12H	    	; STRINGS 1
FA8CK3	EQU	12H	    	; STRINGS 2
PA8CM	EQU	03H		; PSG 1
PA8CB	EQU	03H		; PSG 2 (BRASS 2)
PA8CK	EQU	01H		; PSG 3
;<<<<<<<<<<< S8C VIBR >>>>>>>>>>>
PV8CM	EQU	0		; PSG 1
PV8CB	EQU	0		; PSG 2
PV8CK	EQU	0		; PSG 3
;<<<<<<<<<<< S8C ENVE >>>>>>>>>>>
PE8CM	EQU	5		; PSG 1
PE8CB	EQU	5		; PSG 2
PE8CK	EQU	8		; PSG 3

;********************************
;*     HEADDER                  *
;********************************

S8C:
	TDW	TIMB8C,S8C		; Voice Top Address
	DC.B	FM8C,PSG8C,TP8C,DL8C	; FM Channel,PSG Channel,Tempo,Delay

	TDW	TAB8CD,S8C		; PCMDRUM Table Pointer
	DC.B	0,0			; Bias,Volm

	TDW	TAB8C4,S8C		; FM 0ch Table Pointer
	DC.B	FB8CK3,FA8CK3		; Bias,Volm

	TDW	TAB8C1,S8C		; FM 1ch Table Pointer
	DC.B	FB8CB,FA8CB		; Bias,Volm

	TDW	TAB8C2,S8C		; FM 2ch Table Pointer
	DC.B	FB8CK1,FA8CK1		; Bias,Volm

	TDW	TAB8C3,S8C		; FM 4ch Table Pointer
	DC.B	FB8CK2,FA8CK2		; Bias,Volm

	TDW	TAB8C0,S8C		; FM 5ch Table Pointer
	DC.B	FB8CM,FA8CM	 	; Bias,Volm

	TDW	TAB8C0P,S8C		; PSG 1ch Table Pointer
	DC.B	PB8CM,PA8CM,PV8CM,PE8CM	; Bias,Volm,Vibr,Enve

	TDW	TAB8C1P,S8C		; PSG 2ch Table Pointer
	DC.B	PB8CB,PA8CB,PV8CB,PE8CB	; Bias,Volm,Vibr,Enve

	TDW	TAB8C2P,S8C		; PSG 3ch Table Pointer
	DC.B	PB8CK,PA8CK,PV8CK,PE8CK	; Bias,Volm,Vibr,Enve

;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  HARPSI  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8C0	EQU	*
	DC.B	FEV,5
T8C00	EQU	*
	DC.B	GF7,L4,GF7,GF7,GF7
	DC.B	CMVADD,2
	DC.B	CMCALL
	JDW	SUB8C00

	DC.B	AN6,GF6
	DC.B	GN6,GF6,EN6,GF6
	DC.B	AN6,GF6,GN6,GF6
	DC.B	DF7,GF6,EN6,GF6

	DC.B	CMCALL
	JDW	SUB8C00

	DC.B	BN6,GF6
	DC.B	AN6,GF6,GN6,GF6
	DC.B	AN6,GF6,BN6,GF6
	DC.B	DF7,BN6,FN7,DF7

	DC.B	CMVADD,-2
T8C0B	EQU	*
	DC.B	GF7,L16,DN7,L16,GF7,L16,DN7,L16
	DC.B	CMREPT,0,4
	JDW	T8C0B
	DC.B	CMJUMP
	JDW	T8C00
SUB8C00	EQU	*
	DC.B	BN6,L8,GF6,DN7,GF6
	DC.B	BN6,GF6,EN6,GF6
	DC.B	BN6,GF6,DN7,GF6
	DC.B	BN6,GF6,AN6,GF6
	DC.B	GN6,GF6
	DC.B	CMRET
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BASS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8C1	EQU	*
	DC.B	FEV,0
T8C10	EQU	*
	DC.B	SET_TFLG,1

	DC.B	GF4,L8,GF5,GF4,GF5
	DC.B	GF4,GF5,GF4,GF5

	DC.B	CMCALL
	JDW	SUB8C10
	DC.B	BN3,L8,EN4
	DC.B	EN4,L4,BN3,L8
	DC.B	CMCALL
	JDW	SUB8C10
	DC.B	EN4,L8,DN4
	DC.B	DN4,L4,DN4,L8
	DC.B	DF4,L1

	DC.B	SET_TFLG,1
	DC.B	CMJUMP
	JDW	T8C10
SUB8C10	EQU	*
	DC.B	BN3,L8,BN3,DN4,DN4
	DC.B	DF4,DF4,CN4,CN4
	DC.B	BN3,LF4,GF4,L8,BN4,L4,AN4
	DC.B	GN4,L8,GN4,L4,DN4,L8,GN4
	DC.B	GN4,L4,GF4,L8
	DC.B	EN4,EN4,L4
	DC.B	CMRET
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 2 (BRASS 2) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  BRASS 1  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8C1P	EQU	*
	DC.B	FDT,2
	DC.B	CMJUMP
	JDW	T8C20
TAB8C2	EQU	*
	DC.B	FEV,1
	DC.B	LRPAN,LSET
T8C20	EQU	*
	DC.B	NL,L1

	DC.B	CMCALL
	JDW	SUB8C20
	DC.B	EN5,LF4,NL,DN6,L16,NL,DF6,NL,AN5,LF4
	DC.B	CMCALL
	JDW	SUB8C20
	DC.B	EN5,L4,BN5,L16,NL,EN6,NL,EN6,L4,EN6,L16,NL,FN6,NL
	DC.B	FN6,L4,FN6,L16,NL
	DC.B	FS6,L1
	DC.B	CMJUMP
	JDW	T8C20
SUB8C20	EQU	*
	DC.B	NL,L2+L8,GF5,L16,NL,BN5,NL,DF6,NL,DN6,L1
	DC.B	NL,LF4,BN5,L16,NL,GN5,NL
	DC.B	CMRET
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STRINGS 2  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8C4	EQU	*
	DC.B	FDT,3
	DC.B	CMJUMP
	JDW	T8C300
;<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 1  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STRINGS 1  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8C3	EQU	*
	DC.B	LRPAN,RSET
T8C300	EQU	*
	DC.B	FEV,2
	DC.B	FVR,0CH,1,4,6
TAB8C0P	EQU	*
T8C30	EQU	*
	DC.B	NL,L1
	DC.B	CMCALL
	JDW	SUB8C30
	DC.B	EN7
	DC.B	CMCALL
	JDW	SUB8C30
	DC.B	EN7,L2,FN7
	DC.B	GF7,L1
	DC.B	CMJUMP
	JDW	T8C30
SUB8C30	EQU	*
	DC.B	BN6,L8_3,AN6,CN7,BN6,LF2
	DC.B	NL,L4,GF6,BN6,DF7
	DC.B	DN7,L1
	DC.B	CMRET
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  PSG 3  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8C2P	EQU	*
	DC.B	CMEND
;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  DRUMS  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TAB8CD	EQU	*
	DC.B	TP1,L8,TP3,TP1,TP3,TP1,TP3,TP1,TP3
T8CD0	EQU	*
	DC.B	S,L4,S,L8_3,S,S,S,L8,S,L4,S,L8
	DC.B	S,LF4,S,L8,S,L4,S,L4
	DC.B	CMREPT,0,3
	JDW	T8CD0
	DC.B	S,L4,S,L8_3,S,S,S,L8,S,L4,S,L8
	DC.B	S,L8,S,L4,S,L8,S,L8,S,L4,S,L8
	DC.B	S,1,TP1,L8-1,TP3,L8,TP1,TP3,TP1,TP3,TP1,TP3
	DC.B	CMJUMP
	JDW	TAB8CD


;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<   VOICE     >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
TIMB8C	EQU	*
;----------------< 130 Electric Bass 1 >----------------
;fev00	EQU	*
	CNF	0,1
	MD	10,0,0,7,0,3,0,0
	RSAR	0,31,0,31,1,31,1,31
	D1R	18,14,10,10
	D2R	0,4,4,3
	RRL	15,2,15,2,15,2,15,2
	TL	36,45,19,0
;----------------< 66 Trumpet 1 >----------------
;fev01	EQU	*
	CNF	2,7
	MD	1,0,7,0,1,0,1,0
	RSAR	2,14,2,14,2,13,1,19
	D1R	14,14,14,3
	D2R	0,0,0,0
	RRL	15,1,15,15,15,1,15,0
	TL	24,40,39,0
;----------------< 43 Violin 1 >----------------
;fev02	EQU	*
	CNF	5,7
	MD	1,0,2,0,2,0,2,0
	RSAR	0,20,0,14,2,12,0,14
	D1R	8,5,2,5
	D2R	0,0,0,0
	RRL	15,1,15,1,15,1,15,1
	TL	26,18,39,0

;----------------< 123 Wood Bass >----------------
;fev03	EQU	*
	CNF	0,6
	MD	0,3,0,3,0,3,0,3
	RSAR	2,30,3,24,3,28,3,28
	D1R	14,10,4,5
	D2R	8,8,8,8
	RRL	15,11,15,11,15,11,15,11
	TL	20,60,20,0
;----------------< 128 Syn-Bass 4 REMAKE >----------------
;fev04	EQU	*
	CNF	1,7
	MD	1,0,1,5,0,0,0,0
	RSAR	0,31,1,31,1,31,1,31
	D1R	16,17,9,9
	D2R	7,0,0,0
	RRL	15,2,15,2,15,2,15,1	;2F,2F,2F,1F
	TL	20H,22H,20H,0		;20,22,20,80
;----------------< 116 Distortion Guitar 2 REMAKE >----------------
;fev05	EQU	*
	CNF	2,7
	MD	2,4,3,4,4,1,1,7
	RSAR	0,31,0,18,0,31,0,31
	D1R	4,2,4,10
	D2R	1,1,2,0BH
	RRL	15,1,15,1,15,1,15,1
	TL	26,22,25,0
