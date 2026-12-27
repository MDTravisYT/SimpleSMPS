;=======================================================;
;	    $$$CMD.ASM  (Sound Command Control)		;
;  			ORG. MDCMD11.ASM		;
;		'Sound-Source'				;
;		 for Mega Drive (68K)			;
;			Ver  1.1 / 1990.9.1		;
;				      By  H.Kubota	;
;=======================================================;

;	nolist
;	include	SOUND\HEGEQ.lib
;	include	SOUND\HEGMCR.lib
;	list
;	
;	section	soundtop
;
;	xref	opn_wrt_chk		; HEGCNT.ASM
;	xref	opn_wrt,opn1_wrt_chk	; HEGCNT.ASM
;	xref	opn1_wrt		; HEGCNT.ASM
;	xref	key_off,key_off0	; HEGCNT.ASM
;	xref	se_song_tb		; HEGCNT.ASM
;	xref	psg_off,psg_off0	; HEGPSG.ASM
;	xref	psg_clear		; HEGPSG.ASM

;=======================================;
;					;
;	       COMMAND SET		;
;					;
;=======================================;
; use resistor
;     a6 : sound ram top
;     a5 : channel ram top
;     a4 : table pointer
;     d5 : data
;	xdef	command
command:
	subi.w	#$e0,d5			; $E0 -> $00  $E1 -> $01
	lsl.w	#2,d5			; *4 (bra.w  d5=word o.k.)
	jmp	command_tbl(pc,d5.w)	; table address routine call
command_tbl:
	bra.w	jlrpan	 		; E0- LRPAN
	bra.w	jfdt	 		; E1- FDT
	bra.w	jset_tflg 		; E2- SET_TFLG
	bra.w	jret	 		; E3- CMRET
	bra.w	jitem_end 		; E4- ITEM_END
	bra.w	jbase	 		; E5- CMBASE
	bra.w	jvadd	 		; E6- CMVADD
	bra.w	jtab	 		; E7- CMTAB
	bra.w	jgate	 		; E8- CMGATE
	bra.w	jbias	 		; E9- CMBIAS
	bra.w	jtempo_chg 		; EA- TEMPO_CHG
	bra.w	jsng_base 		; EB- SNG_BASE
	bra.w	jpvadd	 		; EC- PVADD
	bra.w	jblock_end		; ED- BLOCK_END
	bra.w	jbackend 		; EE- BACKEND
	bra.w	jfenv			; EF- FEV
	bra.w	jfvr	 		; F0- FVR
	bra.w	jvron	 		; F1- VRON
	bra.w	jend	 		; F2- CMEND
	bra.w	jnois	 		; F3- CMNOIS
	bra.w	jvroff	 		; F4- VROFF
	bra.w	jev	 		; F5- EV
	bra.w	jjump	 		; F6- CMJUMP
	bra.w	jrept	 		; F7- CMREPT
	bra.w	jcall	 		; F8- CMCALL
	bra.w	jr15	 		; F9-
;	bra.w	jnop	 		; FA-
;	bra.w	jnop	 		; FB-
;	bra.w	jnop	 		; FC-
;	bra.w	jnop 			; FD-
;	bra.w	jnop 			; FE-

;=======================================;
;					;
;		LRPAN ($E0)		;
;					;
;=======================================;
	xdef	jlrpan
jlrpan:
	move.b	(a4)+,d1		; d1 = table data
	tst.b	chian(a5)		; ifeq channel = PSG
	bmi.s	.end			; then end
	move.b	panstr(a5),d0		; d0 = pan data
	andi.b	#%00110111,d0		; d0 = ams pms bit data
	or.b	d0,d1			; d1 = new pan data
	move.b	d1,panstr(a5)		; pan data store
	move.b	#lr_mod,d0		; lr registor
	bra	opn_wrt_chk
.end:
jnop:
	rts
;=======================================;
;					;
;		 FDT ($E1)		;
;					;
;=======================================;
	xdef	jfdt
jfdt:
	move.b	(a4)+,fdt_freq(a5)	; fdt frequency set
	rts
;=======================================;
;					;
;	       SET_TFLG ($E2)		;
;					;
;=======================================;
	xdef	jset_tflg
jset_tflg:
	move.b	(a4)+,t_flg(a6)		; t_flg set
	rts

;=======================================;
;					;
;		CMRET ($E3)		;
;					;
;=======================================;
	xdef	jret
jret:
	moveq	#0,d0
	move.b	stac(a5),d0
	movea.l	(a5,d0.w),a4		; a4 = table pointer
	move.l	#0,(a5,d0.w)		; ram clear
	addq.w	#2,a4			; DC.B cmjump /DC.W addr read out
	addq.b	#4,d0
	move.b	d0,stac(a5)
	rts

;=======================================;
;					;
;	       ITEM END ($E4)		;
;					;
;=======================================;
	xdef	jitem_end
jitem_end:
	move.l	a6,a0			; work ram top
	lea	item_wk_str(a6),a1	; store ram top
	move.w	#(flags+flgvol*song_no)/4-1,d0
.loop:
	move.l	(a1)+,(a0)+
	dbra	d0,.loop

	bset.b	#_wr,pcm_rythm_wk(a6)	; pcm write protect on

;---------------------------------------;
;		voice set		;
;---------------------------------------;
	movea.l	a5,a3			; a5 store
	move.b	#fin_tm_ct,d6		; faid in volm
	sub.b	fin_tm(a6),d6		; faid in volm
;-----------------< FM >----------------;
	moveq	#fm_no-1,d7		; fm channel total
	lea	fm_wk_top(a6),a5	; fm work ram top
.loop_fm:
	btst.b	#_en,(a5)		; ifeq enable flag off
	beq.s	.next_fm		; then jump

	bset.b	#_null,(a5)		; null flag on
;--------------< volm add >-------------;
	add.b	d6,volm(a5)		; faid in volm add

;-------------< voice write >-----------;
	btst.b	#_wr,(a5)		; ifeq write protect flag on
	bne.s	.next_fm		; then jump
	moveq	#0,d0			; d0 clear
	move.b	enve(a5),d0		; d0 = voice no
	movea.l	sng_voice_addr(a6),a1
	jsr	jfenv0(pc)
.next_fm:
	adda.w	#flgvol,a5
	dbra	d7,.loop_fm

;-----------------< PSG >----------------;
	moveq	#psg_no-1,d7		; psg channel total
.loop_psg:
	btst.b	#_en,(a5)		; ifeq enable flag off
	beq.s	.next_psg		; then jump

	bset.b	#_null,(a5)		; null flag on
	jsr	psg_off(pc)
;--------------< volm add >-------------;
	add.b	d6,volm(a5)		; faid in volm add

.next_psg:
	adda.w	#flgvol,a5

	dbra	d7,.loop_psg

	move.l	a3,a5			; a3 store

	move.b	#$80,fin_flg(a6)	; faid in flag on
	move.b	#fin_tm_ct,fin_tm(a6)	; faid in timer set

	clr.b	item_flg(a6)		; item sound flag clear

	z80bus_off
	addq.w	#8,sp			; 3 return -> return to main (from dr)
	rts

;=======================================;
;					;
;		CMBASE ($E5)		;
;					;
;=======================================;
	xdef	jbase
jbase:
	move.b	(a4)+,cbase(a5)
	rts

;=======================================;
;					;
;		CMVADD ($E6)		;
;					;
;=======================================;
	xdef	jvadd
jvadd:
	move.b	(a4)+,d0		; d0 = FM add data
	add.b	d0,volm(a5)		; add data store
	bra	vol_set			; volume set
;=======================================;
;					;
;		CMTAB ($E7)		;
;					;
;=======================================;
	xdef	jtab
jtab:
	bset.b	#_tie,(a5)		; then set flag
	rts
;=======================================;
;					;
;		CMGATE ($E8)		;
;					;
;=======================================;
	xdef	jgate
jgate:
	move.b	(a4),gate(a5)		; gate data store (work area)
	move.b	(a4)+,gate_str(a5)	; gate data store (store area)
	rts

;=======================================;
;					;
;		CMBIAS ($E9)		;
;					;
;=======================================;
	xdef	jbias
jbias:
	move.b	(a4)+,d0
	add.b	d0,bias(a5)
	rts

;=======================================;
;					;
;	      TEMPO_CHG ($EA)		;
;					;
;=======================================;
	xdef	jtempo_chg
jtempo_chg:
	move.b	(a4),cuntst(a6)		; change data set
	move.b	(a4)+,rcunt(a6)		; change data set
	rts

;=======================================;
;					;
;	       SNG_BASE ($EB)		;
;					;
;=======================================;
	xdef	jsng_base
jsng_base:
	lea	wk_top(a6),a0
	move.b	(a4)+,d0
	moveq	#flgvol,d1
	moveq	#song_no-1,d2		; d2 = channel no.
.loop:
	move.b	d0,cbase(a0)
	adda.w	d1,a0
	dbra	d2,.loop
	rts

;=======================================;
;					;
;		PVADD ($EC)		;
;					;
;=======================================;
	xdef	jpvadd
jpvadd:
	move.b	(a4)+,d0		; add data
	add.b	d0,volm(a5)		; data store
	rts

;=======================================;
;					;
;		BLOCK_END ($ED)		;
;					;
;=======================================;
	xdef	jblock_end
jblock_end:
	clr.b	block_flg(a6)
	rts

;=======================================;
;					;
;	       BACKEND ($EE)		;
;					;
;=======================================;
	xdef	jbackend
jbackend:
	bclr.b	#_en,(a5)		; enable clear
	bclr.b	#_tie,(a5)		; tie bit clear (for key off)
	jsr	key_off(pc)		; (look _wr)
	tst.b	fm_se2_wk(a6)		; ifeq fm s.e 4 ch enable
	bmi.s	.end			; then end

	movea.l	a5,a3			; a5 store
	lea	fm4_wk(a6),a5		; a5 = FM 4ch channel ram
	movea.l	sng_voice_addr(a6),a1	; a1 = song voice address
	bclr.b	#_wr,(a5)		; write protect off
	bset.b	#_null,(a5)		; null flag set
;----------< song voice set >-----------;
	move.b	enve(a5),d0		; d0 = voice no
	jsr	jfenv0(pc)		; song voice set
.jump_se3:
	movea.l	a3,a5			; a5 restore
;------------< s.e mode scan >----------;
.end:
	addq.w	#8,sp			; 3 return
	rts

;=======================================;
;					;
;		 FEV ($EF)		;
;					;
;=======================================;
; FM parameter write
;  FBC,others,TL,LR-ams-pms
	xdef	jfenv,jfenv0
jfenv:
	moveq	#0,d0			; d0 clear
	move.b	(a4)+,d0		; d0 = voice no.
	move.b	d0,enve(a5)		; voice no. store
	btst.b	#_wr,(a5)		; ifeq write protect on then jump
	bne	jfenv_end

	movea.l	sng_voice_addr(a6),a1	; a1 = song voice address
	tst.b	seflag(a6)		; ifeq s.e flag = 0
	beq.s	jfenv0			; then song (jump)
;	movea.l	se_voice_addr(a6),a1	; a1 = s.e voice address
	movea.l	voice_addr(a5),a1	; a1 = s.e voice address
	tst.b	seflag(a6)		; ifeq seflag = $80
	bmi.b	jfenv0			; then s.e (jump)
	movea.l	back_voice_addr(a6),a1	; a1 = back s.e voice address
jfenv0:					; from secut or jend
	subq.w	#1,d0			; voice no = 1.....
	bmi.s	.jump1
	move.w	#voice_vol,d1
.loop:
	adda.w	d1,a1
	dbra	d0,.loop
.jump1:					; a0 = FM voice top addr

;---------------------------------------;
;	      FM VOICE SET		;
;---------------------------------------;
	xdef	voice_set
voice_set:
;---------------< algo >----------------;
	move.b	(a1)+,d1		; algo
	move.b	d1,algo(a5)		; algo store
	move.b	d1,d4			; algo store (use volm_set)
	move.b	#FBC,d0			; registor
	jsr	opn_wrt(pc)		; write
;---------------< other >---------------;
	lea	fm_reg_tbl(pc),a2	; registor table address
	moveq	#20-1,d3		; parameter total
.loop:
	move.b	(a2)+,d0		; d0 = registor
	move.b	(a1)+,d1		; d1 = parameter
	jsr	opn_wrt(pc)		; write
	dbra	d3,.loop
;------------< total level >------------;
	moveq	#4-1,d5			; parameter total
	andi.w	#7,d4			; algo
	move.b	vol_flg_tbl(pc,d4.w),d4	; d4 = volm flag data
	move.b	volm(a5),d3		; d3 = volm data
.loop_t:
	move.b	(a2)+,d0		; d0 = registor
	move.b	(a1)+,d1		; d1 = total level data
	lsr.b	#1,d4			; d4 = flag data
	bcc.s	.jump_t			; ifeq cary then set volm
	add.b	d3,d1			; volm add
.jump_t:
	jsr	opn_wrt(pc)		; write
	dbra	d5,.loop_t
;---------------< lrpan >---------------;
	move.b	#lr_mod,d0		; lr ams pms
	move.b	panstr(a5),d1		; parameter
	jsr	opn_wrt(pc)		; write
;	z80bus_off
.end:
jfenv_end:
	rts
vol_flg_tbl:				; ·¬Ø± / Ó¼Þ­Ú°À É ÃÞ°À
	DC.B	08H			;
	DC.B	08H			; ¶¸ ËÞ¯Ä ¶Þ ·¬Ø±/Ó¼Þ­Ú°À ¦ ±×Ü½
	DC.B	08H			;
	DC.B	08H			; Bit=1 ¶Þ ·¬Ø±
	DC.B	0AH			;      0 ¶Þ Ó¼Þ­Ú°À
	DC.B	0EH			;
	DC.B	0EH			; Bit0=OP 1 , Bit1=OP 2 ... etc
	DC.B	0FH			;
;---------------------------------------;
;	      FM VOLUME SET		;
;---------------------------------------;
	xdef	vol_set
vol_set:
	btst.b	#_wr,(a5)		; ifeq write protect on then jump(s.e use)
	bne.s	.end
	moveq	#0,d0
	move.b	enve(a5),d0		; voice no.
.vol_s:
	movea.l	sng_voice_addr(a6),a1
	tst.b	seflag(a6)
	beq.s	.jump1
	movea.l	voice_addr(a6),a1
;	movea.l	se_voice_addr(a6),a1
	tst.b	seflag(a6)		; ifeq seflag = $80
	bmi.b	.jump1			; then not backse
	movea.l	back_voice_addr(a6),a1
.jump1:
	subq.w	#1,d0			; voice no = 1.....
	bmi.s	.vol_s0
	move.w	#voice_vol,d1
.loop_a:
	add.w	d1,a1
	dbra	d0,.loop_a
.vol_s0:				; a0 = FM voice top address
	adda.w	#1+4*5,a1		; total level data address
	lea	tl_reg_tbl(pc),a2	; total level registor address

	move.b	algo(a5),d0		; store to ram (a5 = channel ram top)
	andi.w	#7,d0
	move.b	vol_flg_tbl(pc,d0.w),d4

	move.b	volm(a5),d3		; d3 = volm data
	bmi.b	.end
	moveq	#4-1,d5			; counter
.loop_set:
	move.b	(a2)+,d0		; registor
	move.b	(a1)+,d1		; total level data
	lsr.b	#1,d4			; d6 = flag data
	bcc.s	.jump			; ifeq cary then set volm
	add.b	d3,d1			;
	bcs.s	.jump
	jsr	opn_wrt(pc)
.jump:
	dbra	d5,.loop_set
;	z80bus_off
.end:
	rts

fm_reg_tbl:
	DC.B	MU1,MU2,MU3,MU4
	DC.B	AR1,AR2,AR3,AR4
	DC.B	DR1,DR2,DR3,DR4
	DC.B	SR1,SR2,SR3,SR4
	DC.B	RR1,RR2,RR3,RR4
tl_reg_tbl:
	DC.B	TL1,TL2,TL3,TL4
	ifeq	0
	DC.B	SSG1,SSG2,SSG3,SSG4
	endif
;=======================================;
;					;
;		 FVR ($F0)		;
;					;
;=======================================;
	xdef	jfvr
jfvr:
	bset.b	#_fvr,(a5)		; fvrbit set
	move.l	a4,fvr_str(a5)		; tbpon store fvr_str

	move.b	(a4)+,v_delay(a5)	; delay data
	move.b	(a4)+,v_cont(a5)	; counter data
	move.b	(a4)+,v_add(a5)		; add add data
	move.b	(a4)+,d0		; limit data
	lsr.b	#1,d0			; 
	move.b	d0,v_limit(a5)		; 
	clr.w	v_freq(a5)		; 

	rts
;=======================================;
;					;
;		FVR ON ($F1)		;
;					;
;=======================================;
	xdef	jvron
jvron:
	bset.b	#_fvr,(a5)		; fvrbit set
	rts
;=======================================;
;					;
;		CMEND ($F2)		;
;					;
;=======================================;
	xdef	jend
jend:
	bclr.b	#_en,(a5)		; enable clear
	bclr.b	#_tie,(a5)		; tie bit clear (for key off)
.jump0:
	tst.b	chian(a5)		; ifeq channel = minus
	bmi.s	.psg			; then PSG
;=================< FM >================;
	tst.b	rythm_flag(a6)		; ifeq rythm_cnt
	bmi	.end			; then jump
	jsr	key_off(pc)		; (look _wr)
	bra.s	.jump2
;================< PSG >================;
.psg:
	jsr	psg_off(pc)		; (look _wr)
.jump2:
;==============< s.e scan >=============;
	tst.b	seflag(a6)		; ifeq seflag = plus then end
	bpl	.end
	clr.b	prfl(a6)		; priority clear
;--------------< s.e only >-------------;
	moveq	#0,d0			; d0 clear
	move.b	chian(a5),d0		; d0 = channel no.
	bmi.s	.psgse			; ifeq channel = minus then PSG
.fmse:
	lea	se_song_tb(pc),a0	; a0 = song channel table
	movea.l	a5,a3			; a5 store
	cmpi.b	#4,d0			; ifeq channel · 4
	bne.s	.jump_se1		; then jump to set
	tst.b	back_se_wk(a6)		; ifeq back s.e enable off
	bpl.s	.jump_se1		; then jump to set
	lea	back_se_wk(a6),a5	; a5 = back s.e ram
	movea.l	back_voice_addr(a6),a1	; a1 = back s.e voice address
	bra.s	.jump_se2
.jump_se1:
	subq.b	#2,d0
	lsl.b	#2,d0			; 2->$00 , 3->$04 , 4->$08 , 5->$0C
	movea.l	(a0,d0.w),a5		; a5 = enable channel address (song)
	tst.b	(a5)			; ifeq channel don't use
	bpl.s	.jump_se3		; then jump to not set
	movea.l	sng_voice_addr(a6),a1	; a1 = song voice address
.jump_se2:
	bclr.b	#_wr,(a5)		; write protect off
	bset.b	#_null,(a5)		; null flag set
;----------< song voice set >-----------;
	move.b	enve(a5),d0		; d0 = voice no
	jsr	jfenv0(pc)		; song voice set
.jump_se3:
	movea.l	a3,a5			; a5 restore
	bra.s	.end
.psgse:
;----------< channel enable >-----------;
	lea	back_se2_wk(a6),a0	; a0 = back s.e2 ram
	tst.b	(a0)			; ifeq back s.e2 enable off
	bpl.s	.jump_se4		; then jump
	cmpi.b	#$e0,d0			; ifeq channel · $e0
	beq.s	.jump_se5		; then jump
	cmpi.b	#$c0,d0			; ifeq channel · $c0
	beq.s	.jump_se5		; then jump
.jump_se4:
	lea	se_song_tb(pc),a0	; a0 = song channel table
	lsr.b	#3,d0			; $80->$10 , $A0->$14 , $C0->$18
	movea.l	(a0,d0.w),a0		; a0 = enable channel address (song)
.jump_se5:
	bclr.b	#_wr,(a0)		; write protect bit off
	bset.b	#_null,(a0)		; null flag set
	cmpi.b	#$e0,chian(a0)		; ifeq channel · $e0 (noise mode)
	bne.s	.jump_se6		; then jump
	move.b	ntype(a0),psg68k	; noise mode write
.jump_se6:
.end:
	addq.w	#8,sp			; 3 return
	rts

;=======================================;
;					;
;		CMNOIS ($F3)		;
;					;
;=======================================;
	xdef	jnois
jnois:
	move.b	#$e0,chian(a5)		; noise mode = E0h
	move.b	(a4)+,ntype(a5)		; set
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	.end			; then end
	move.b	-1(a4),psg68k		; set
.end:
	rts
;=======================================;
;					;
;		FVR OFF ($F4)		;
;					;
;=======================================;
	xdef	jvroff
jvroff:
	bclr.b	#_fvr,(a5)		; fvrbit set
	rts
;=======================================;
;					;
;		 EV ($F5)		;
;					;
;=======================================;
	xdef	jev
jev:
	move.b	(a4)+,enve(a5)		; set
	rts
;=======================================;
;					;
;		CMJUMP ($F6)		;
;					;
;=======================================;
	xdef	jjump
jjump:
	move.b	(a4)+,d0		; high addr get
	lsl.w	#8,d0			; high addr -> d0 high 8 bit
	move.b	(a4)+,d0		; low addr get
	adda.w	d0,a4			; add tbpon
	subq.w	#1,a4			; adjust
	rts
;=======================================;
;					;
;		CMREPT ($F7)		;
;					;
;=======================================;
	xdef	jrept
jrept:
	moveq	#0,d0
	move.b	(a4)+,d0		; rept-reg no get
	move.b	(a4)+,d1		; rept counter data get
	tst.b	reptr(a5,d0.w)
	bne.s	.jump			; then jump
	move.b	d1,reptr(a5,d0.w)	; set rept counter
.jump:
	subq.b	#1,reptr(a5,d0.w)	; d0 = repeat reg no.
	bne.s	jjump			; CMJUMP
	addq.w	#2,a4			; table pointer adjust
	rts
;=======================================;
;					;
;		CMCALL ($F8)		;
;					;
;=======================================;
	xdef	jcall
jcall:
	moveq	#0,d0
	move.b	stac(a5),d0		; d0 = stac
	subq.b	#4,d0			; stac -4
	move.l	a4,(a5,d0.w)		; table address store
	move.b	d0,stac(a5)		; stac store
	bra.s	jjump			; CMJUMP

;=======================================;
;					;
;	     RRL_FM0_0FH ($F9)		;
;					;
;=======================================;
jr15:
	move.b	#$88,d0
	move.b	#$0f,d1
	jsr	opn1_wrt(pc)

	move.b	#$8c,d0
	move.b	#$0f,d1
	bra	opn1_wrt

