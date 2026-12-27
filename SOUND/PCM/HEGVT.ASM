;=======================================================;
;	    HEGVT.SRC  (Sound PCM Voice Data)		;
;  			ORG. MDVT11.SRC			;
;		'HEDGEHOG'				;
;		 for Mega Drive (68K)			;
;			Ver  1.1 / 1990.7.3		;
;				      By  Y.Makino	;
;=======================================================;

;=======================================;
;		 ASSIGN			;
;=======================================;
;--------------< ADDRESS >--------------;
;VDT_TOP		EQU	09688H

;=======================================;
;					;
;		VOICE DATA		;
;					;
;=======================================;

;	ORG	VDT_TOP
;	xdef	SEGATOP
;	SECTION	soundtop

;================  SEGA  ===============;

;=======================================;
;	      INCLUDE FILES		;
;=======================================;
SEGATOP:
;	INCLUDE 	SOUND\PCM\SEGA#P4.HHH
;	INCLUDE 	SOUND\PCM\SEGA.HEX
	INCLUDE 	SOUND\PCM\SEGA16k.HEX
VDTEND:

