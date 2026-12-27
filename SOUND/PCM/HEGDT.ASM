;=======================================================;
;	    HEGDT.SRC  (Sound PCM Drum Data)		;
;  			ORG. MDDT11.SRC			;
;		'HEDGEHOG'				;
;		 for Mega Drive (68K)			;
;			Ver  1.1 / 1990.7.3		;
;				      By  Y.Makino	;
;=======================================================;

;	SECTION	Z80

;=======================================;
;		 ASSIGN			;
;=======================================;
;---------------< FLAG >----------------;
NO_LOOP		EQU	0
LOOP		EQU	80H
NO_PRIORITY	EQU	0
PRIORITY	EQU	80H

;---------------< DELAY >---------------;
BD_DL		EQU	17H
;BD_DL		EQU	14H
SNR_DL		EQU	01H
TIMP_DL		EQU	1BH

;=======================================;
;					;
;		DRUM DATA		;
;					;
;=======================================;

;	XDEF	RYTHM_TB
RYTHM_TB:
;=======================================;
;		 HEADDER		;
;=======================================;

;==============< BASS DRUM >============;
BD_TB:		dw	BDTOP		; data address top
		dw	SNRTOP-BDTOP	; data size
BD_DL_DT:	db	BD_DL		; delay
		db	0,0,0		; dummy
;================< SNARE >==============;
SNR_TB:		dw	SNRTOP		; data address top
		dw	TIMPTOP-SNRTOP	; data size
SNR_DL_DT:	db	SNR_DL		; delay
		db	0,0,0		; dummy
;==============< TIMPANY >==============;
TIMP_TB:	dw	TIMPTOP		; data address top
		dw	DREND-TIMPTOP	; data size
TIMP_DL_DT:	db	TIMP_DL		; delay
		db	0,0,0		; dummy

;=======================================;
;	      INCLUDE FILES		;
;=======================================;
BDTOP:
	INCLUDE 	BD4.HHH
SNRTOP:
	INCLUDE 	SD11A.HHH
TIMPTOP:
	INCLUDE		TIMPB7.HHH
DREND:

