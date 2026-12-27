;=======================================================;
;	    HEGDR.SRC  (Sound PCM Drum Control)		;
;  			ORG. MDDR11.SRC			;
;		'HEDGEHOG'				;
;		 for Mega Drive (68K)			;
;			Ver  1.1 / 1990.7.3		;
;				      By  Y.Makino	;
;=======================================================;

;=======================================;
;		 ASSIGN			;
;=======================================;
VOICE_TOP	EQU	09688H
VOICE_SIZE	EQU	06978H
VOICE_DELAY	EQU	0BH

;----------------< I/O >----------------;
OPNADDRESS	EQU	4000H		; FM OPN1 address
OPN2ADDRESS	EQU	4000H		; FM OPN2 address
OPNDATA		EQU	4001H		; FM data set address
BANK		equ	6000H
PSG		EQU	7F11H		; PSG PORT

;----------------< RAM >----------------;
KEYFLAG:	EQU	1FFFH		; REQUEST FLAG
DELAY_STR:	EQU	1FFEH		; DELAY STORE
WRITING:	EQU	1FFDH		; Z80 WRITING FLAG
STACP:		EQU	1FFCH		; STACK BOTTOM

;------------< FM CHIP I/O >------------;
DREG		EQU	2AH		; FM REG (PCM OUT)
DSEL		EQU	2BH		; FM REG (MODE SET)

;------------< DATA OFFSET >------------;
TOP_ADR_OFS	equ	0		; data top adddress
HD_BYTE_OFS	equ	2		; data size
DLY_DT_OFS	equ	4		; delay

LOW		equ	22H		; MDT: redefined based on existing compiled version

;=======================================;
;					;
;		 START			;
;					;
;=======================================;

;	XREF	RYTHM_TB		; drum data top address
;RYTHM_TB	EQU	$200		; drum data top address

;-----------< USING REGISTOR >----------;
;	 A : FM reg
;	 C : FM data
;	HL : FM i/o 
;	IX : loop data store work point
;	IY : data headder top point
;	DE': data table pointer
;	HL': KEYFLAG
;	BC': data bytes counter

;	ORG	0000H
;	SECTION	Z80

	DI
	DI
	DI

;=======================================;
;		INITIAL			;
;=======================================;
	LD	SP,STACP		; stack set
	LD	IX,OPNADDRESS		; IX set
	XOR	A
	LD	(WRITING),A		; writing flag clear
	LD	(KEYFLAG),A		; key flag clear
;=======================================;
;		BANK SET		;
;=======================================;
BANKSET:
	LD	A,1
	LD	(BANK),A		; low set

	LD	B,8
	LD	A,7			; bank high data
BANK_LOOP:
	LD	(BANK),A		; high set
	RRCA
	DJNZ	BANK_LOOP

	JR	MAIN_LOOP
;=======================================;
;	     PCM CHANGE TABLE		;
;=======================================;
TO_PCM_TB:
	DB	000H,001H,002H,004H,008H,010H,020H,040H,080H
	DB	0FFH,0FEH,0FCH,0F8H,0F0H,0E0H,0C0H

;=======================================;
;					;
;		MAIN LOOP		;
;					;
;=======================================;
MAIN_LOOP:
	LD	HL,KEYFLAG
;===========  REQUEST CHECK  ===========;
REQ_CHK:
	LD	A,(HL)			; 1fffh
	OR	A
	JP	P,REQ_CHK		; loop --> DRST

	SUB	81H
	LD	(HL),A			; request clear
	CP	6			; if request > 6 then voice set
	JR	NC,VOICE_SET

;=======================================;
;					;
;					;
;	       ADPCM CONTROL		;
;					;
;					;
;=======================================;
DRUM_SET:
	LD	DE,0
	LD	IY,RYTHM_TB

	SLA	A			; a = a*2
	SLA	A			; a = a*4
	SLA	A			; a = a*8
	LD	B,0
	LD	C,A
	ADD	IY,BC			; iy = data headder top

;----------< GET TOP ADDRESS >----------;
	LD	E,(IY+TOP_ADR_OFS)	; DE = data top adr
	LD	D,(IY+TOP_ADR_OFS+1)	; ( Dr.-> direct adr Vo.-> soutai adr )
;-----------< GET DATA SIZE >-----------;
	LD	C,(IY+HD_BYTE_OFS)
	LD	B,(IY+HD_BYTE_OFS+1)	; bc = data bytes

	EXX
	LD	D,80H			; D = D/A start data ( 24 line under )
	LD	HL,WRITING		; HL = OPN writing flag
;----------< FM D/A MODE SET >----------;
	LD	(HL),D			; flag set (can't access from 68k )
	LD	(IX),DSEL
	LD	E,DREG			; E = DREG
	LD	C,(IY+DLY_DT_OFS)	; C = DELAY
	LD	(IX+1),D		; 80h = D/A mode set data
	LD	(HL),0			; flag clear
	EXX
	LD	H,0

;=======================================;
;					;
;	      ADPCM WRITE LOOP		;
;					;
;=======================================;
ADPCM_LOOP:
;=======================================;
;		HIGH NIBLE		;
;=======================================;
;----------------< GET >----------------;
	LD	A,(DE)			; get original 4 bit ADPCM data
;---------------< CHANGE >--------------;
	AND	0F0H			; get 4 bit data ( HIGH )
	RRCA
	RRCA
	RRCA
	RRCA				; HIGH 4 bit DATA -> LOW 4 bit AREA
	ADD	A,LOW TO_PCM_TB		; to_pcm_tb address -> write 2byte
	LD	L,A			; HL = TO_PCM_TB
	LD	A,(HL)			; get 8bit pcm data NO SA
;----------------< ADD >----------------;
	EXX				; HL = FM reg addr
	ADD	A,D			; A = pcm data
;---------------< WRITE >---------------;
	LD	D,A			; STORE DATA
	LD	(HL),L			; writing flag set
LOOP1:
;	BIT	7,(IX)			; OPN busy check
;	JR	NZ,LOOP1
	LD	(IX),E			;
	LD	(IX+1),D		; write
	LD	(HL),H			; writing flag reset
;---------------< DELAY >---------------;
	LD	B,C
	DJNZ	$
	EXX
;=======================================;
;		 PCM LOW		;
;=======================================;
;----------------< GET >----------------;
	LD	A,(DE)			; get original 4 bit ADPCM data
;---------------< CHANGE >--------------;
	AND	00FH			; get 4 bit data ( low )
	ADD	A,LOW TO_PCM_TB
	LD	L,A			; HL = TO_PCM_TB
	LD	A,(HL)			; get 8bit pcm data NO SA
;----------------< ADD >----------------;
	EXX
	ADD	A,D			; A = pcm data
;---------------< WRITE >---------------;
	LD	D,A			; STORE DATA
	LD	(HL),L			; writing flag set
LOOP2:
;	BIT	7,(IX)			; OPN busy check
;	JR	NZ,LOOP2
	LD	(IX),E			;
	LD	(IX+1),D		; write
	LD	(HL),H			; writing flag reset
;---------------< DELAY >---------------;
	LD	B,C
	DJNZ	$
	EXX

;=======================================;
;	      REQUEST CHECK		;
;=======================================;
	LD	A,(KEYFLAG)
	BIT	7,A			; HL = KEYFLAG
	JP	NZ,MAIN_LOOP		; new drum set, same drum -> bit 7 = 0
;=======================================;
;		SIZE CHECK		;
;=======================================;
	INC	DE			; inc table pointer
	DEC	BC
	LD	A,C
	OR	B			; B -> data byte low data
	JP	NZ,ADPCM_LOOP
	JP	MAIN_LOOP




;=======================================;
;					;
;					;
;		PCM CONTROL		;
;					;
;					;
;=======================================;
VOICE_SET:
;	LD	IY,VOICE_TOP
;	LD	HL,VOICE_TOP

;----------< GET TOP ADDRESS >----------;
;	LD	E,(IY+TOP_ADR_OFS)	; DE = data top adr
;	LD	D,(IY+TOP_ADR_OFS+1)	; ( Dr.-> direct adr Vo.-> soutai adr )
;	ADD	HL,DE
;	EX	DE,HL
	LD	DE,VOICE_TOP

;-----------< GET DATA SIZE >-----------;
;	LD	L,(IY+HD_BYTE_OFS)
;	LD	H,(IY+HD_BYTE_OFS+1)	; bc = data bytes
	LD	HL,VOICE_SIZE
;-------------< GET DELAY >-------------;
;	LD	A,(IY+DLY_DT_OFS)
;	LD	IY,DELAY_STR
;	LD	(IY),A
;----------------< ETC >----------------;
	LD	C,DREG
;=======================================;
;					;
;	      PCM WRITE LOOP		;
;					;
;=======================================;
PCM_LOOP:
;----------------< GET >----------------;
	LD	A,(DE)			; get original 4 bit ADPCM data
	LD	(IX),C			; registor
	LD	(IX+1),A		; data
;---------------< DELAY >---------------;
;	LD	B,(IY)
	LD	B,VOICE_DELAY
	DJNZ	$

;=======================================;
;		SIZE CHECK		;
;=======================================;
	INC	DE			; table pointer + 1
	DEC	HL
	LD	A,L
	OR	H			; if size · 0
	JP	NZ,PCM_LOOP		; then jump to SPEECH
	JP	MAIN_LOOP		; if size = 0 then START

	include	HEGDT.ASM