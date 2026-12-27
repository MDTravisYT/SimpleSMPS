;*********************************************************
;*		HEGSNG92.S     ( Song Data )		*
;*  			ORG. MDSNG111.S			*
;*		'HEDGE'					*
;*		 for Mega Drive (68k)			*
;*			Ver  1.1 / 1990.7.3		*
;*				       By Y.MAKINO	*
;*********************************************************

;	section	soundtop
;
;	xdef	S92,TIMB92
;
;	nolist
;	include	SOUND\HEGEQ.LIB
;	include	SOUND\HEGMCR.LIB
;	include	SOUND\HEGTB.LIB
;	list


VOICE	MACRO	X1
	TDW	X1,S92
	ENDM

FMCH	MACRO	X1
	DC.B	X1
	ENDM

PSGCH	MACRO	X1
	DC.B	X1
	ENDM

TEMPO	MACRO	X1
	DC.B	X1
	ENDM

DELAY	MACRO	X1
	DC.B	X1
	ENDM

FMH	MACRO	X1,X2,X3
	TDW	X1,S92
	DC.B	X2,X3
	ENDM

PSGH	MACRO	X1,X2,X3,X4,X5
	TDW	X1,S92
	DC.B	X2,X3,X4,X5
	ENDM


;---------------------------------------;
;					;
;		 HEADER			;
;					;
;---------------------------------------;

S92:	; MDT: unwrapped macros, asm68k didnt like them
	TDW	TIMB92,S92	;	VOICE	TIMB92
	FMCH	6
	PSGCH	0
	TEMPO	1
	DELAY	2

	TDW	TAB92D,S92	;	FMH	TAB92D,+00,000H
	DC.B	00,000H
	TDW	TAB920,S92	;	FMH	TAB920,+12,008H
	DC.B	12,008H
	TDW	TAB921,S92	;	FMH	TAB921,-24,00EH
	DC.B	-24,00EH
	TDW	TAB922,S92	;	FMH	TAB922,-12,040H
	DC.B	-12,040H
	TDW	TAB924,S92	;	FMH	TAB924,+06,011H
	DC.B	06,011H
	TDW	TAB925,S92	;	FMH	TAB925,+12,019H
	DC.B	12,019H

;-----------------------------------------------;
;		     FM 0ch			;
;-----------------------------------------------;
TAB920	EQU	*
;	DC.B	FEV,90H
	DC.B	FEV,0
	DC.B	SET_TFLG,1
	DC.B	CMGATE,5
T9200	EQU	*
	DC.B	CMCALL
	JDW	SUB0022
	DC.B	TEMPO_CHG,3
	DC.B	CMCALL
	JDW	SUB0022
	DC.B	TEMPO_CHG,4
	DC.B	CMCALL
	JDW	SUB0022
	DC.B	TEMPO_CHG,6
	DC.B	CMCALL
	JDW	SUB0022
	DC.B	TEMPO_CHG,10
	DC.B	CMCALL
	JDW	SUB0022
	DC.B	CN5,L8
	DC.B	SET_TFLG,1
	DC.B	CMEND

;-----------------------------------------------;
;		     FM 1ch			;
;-----------------------------------------------;
;	BASS

TAB921	EQU	*
;	DC.B	FEV,7BH
	DC.B	FEV,1
T9210	EQU	*
	DC.B	CMVADD,-1
	DC.B	CMCALL
	JDW	SUB001
	DC.B	CMREPT,0,10
	JDW	T9210
	DC.B	CN5,L8
	DC.B	CMEND

;-----------------------------------------------;
;		     FM 2ch			;
;-----------------------------------------------;
;	BACK

TAB922	EQU	*
;	DC.B	FEV,94H
	DC.B	FEV,2
T9220	EQU	*
	DC.B	CMVADD,-2
	DC.B	TIE,CN6,2,TIE,DF6,TIE,CN6,TIE,DF6,TIE
	DC.B	CN6,TIE,DF6,TIE,CN6,TIE,DF6
	DC.B	CMREPT,0,5*3*2
	JDW	T9220
	DC.B	CN6,L8
	DC.B	CMEND
;-----------------------------------------------;
;		     FM 4ch			;
;-----------------------------------------------;
;	MELO BACK

TAB924	EQU	*
;	DC.B	FEV,96H
	DC.B	FEV,3
	DC.B	CMGATE,5
	DC.B	NL,3
T9240	EQU	*
	DC.B	LRPAN,RSET,CN4,L8,CN5
	DC.B	LRPAN,LRSET,CN4,CN5
	DC.B	LRPAN,LSET,DF4,DF5
	DC.B	LRPAN,LRSET,DF4,DF5
	DC.B	CMREPT,0,10
	JDW	T9240
	DC.B	CMEND
;-----------------------------------------------;
;		     FM 5ch			;
;-----------------------------------------------;
;	MELO DELAY

TAB925	EQU	*
;	DC.B	FEV,90H
	DC.B	FEV,0
	DC.B	CMGATE,5
	DC.B	NL,4
T9250	EQU	*
	DC.B	LRPAN,LSET,CN4,L8,CN5
	DC.B	LRPAN,LSET,CN4,CN5
	DC.B	LRPAN,RSET,DF4,DF5
	DC.B	LRPAN,RSET,DF4,DF5
	DC.B	CMREPT,0,10
	JDW	T9250
	DC.B	CMEND
;-----------------------------------------------;
;		     DRUMS			;
;-----------------------------------------------;
TAB92D	EQU	*
	DC.B	S,L4,S,S,S
	DC.B	CMREPT,0,10
	JDW	TAB92D
	DC.B	S,L8
	DC.B	CMEND


SUB0022	EQU	*
	DC.B	CN4,L8,CN5,CN4,CN5,DF4,DF5,DF4,DF5
SUB001	EQU	*
	DC.B	CN4,L8,CN5,CN4,CN5,DF4,DF5,DF4,DF5
	DC.B	CMRET

;---------------------------------------;
;					;
;		  VOICE			;
;					;
;---------------------------------------;
TIMB92	EQU	*
;----------------< 145 Syn-Sound 12 ( Organ Brass ) >----------------
;fev00	EQU	*
	CNF	4,7
	MD	1,3,2,5,0,5,0,3
	RSAR	1,18,1,19,1,18,1,19
	D1R	8,0,8,0
	D2R	4,0,4,0
	RRL	15,1,15,0,15,1,15,0
	TL	26,0,22,0
;----------------< 124 Fretless Bass >----------------
;fev01	EQU	*
	CNF	0,3
	MD	7,3,0,3,0,3,1,3
	RSAR	2,30,3,28,0,28,2,28
	D1R	13,6,4,1
	D2R	8,10,3,5
	RRL	15,11,15,11,15,3,15,2
	TL	44,34,20,0
;----------------< 149 Syn-Sound 16 >----------------
;fev02	EQU	*
	CNF	4,5
	MD	2,5,8,5,4,3,4,3
	RSAR	0,31,0,18,0,31,0,18
	D1R	0,10,0,10
	D2R	0,0,0,0
	RRL	15,0,15,1,15,0,15,1
	TL	21,2,20,2
;----------------< 151 Syn-Sound 18 >----------------
;fev03	EQU	*
	CNF	7,0
	MD	4,3,1,3,4,5,1,5
	RSAR	0,20,0,20,0,20,0,20
	D1R	0,0,0,0
	D2R	0,0,0,0
	RRL	15,0,15,0,15,0,15,0
	TL	17,17,17,17


	if	0
;----------------< 144 Syn-Sound 11 REMAKE-BIAS-12 >----------------
;fev00	EQU	*
	CNF	3,7
	MD	2,5,1,3,1,3,1,5
	RSAR	0,18,0,20,0,18,0,20
	D1R	13,0,13,2
	D2R	0,0,0,1
	RRL	15,4,15,0,15,5,15,3
	TL	30,24,45,0
	ENDIF
