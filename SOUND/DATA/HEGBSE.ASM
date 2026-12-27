;********************************************************
;*		HEGBSE.ASM	( SOUND S.E DATA )	*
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
;	xdef	SD0

;†®†¢†¢†¢†Î†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†Î†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†²  
;†¤‚r‚c‚O†¤…‚Ì—¬‚ê‚é‰¹i‘êj  †¤uƒhƒhƒhEEEv                    †¤  
;†¶†¢†¢†¢†Ö†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†Ö†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†¢†º  
SD0:
	TDW	TIMBD0,SD0		; VOICE TOP ADDR.

	DC.B	1,1			; base,use chian no
	DC.B	80H,4			; FLAG,CHIAN
	TDW	TABD00,SD0		; FM 1ch table pointer
	DC.B	00H,010H	 	; bias,volm

;----------------- TABLE DATA -------------------
TABD00	EQU	*
	DC.B	FEV,0
	DC.B	0D0H,2
TD00	EQU	*
	DC.B	TIE,1
	DC.B	CMREPT,0,40H
	JDW	TD00
TD01	EQU	*
	DC.B	TIE,1,CMVADD,1,CMREPT,0,22H
	JDW	TD01
	DC.B	NL,1
	DC.B	BACKEND

;----------------- VOICE DATA ---------------
TIMBD0	EQU	*
	CNF	0,7
	MD	15,0,15,0,15,0,15,0
	RSAR	0,31,0,31,0,31,0,14
	D1R	0,0,0,0
	D2R	0,0,0,0
	RRL	15,0,15,0,15,0,15,1
	TL	0,0,0,0
	even

