;=======================================================;
;	    $$$CNT.ASM  (Sound Main Control)		;
;			ORG. MDCNT11.ASM		;
;		'Sound-Source'				;
;		 for Mega Drive (68K)			;
;			Ver  1.1 / 1990.9.1		;
;				      By  H.Kubota	;
;=======================================================;

;	nolist
;	include	SOUND\HEGEQ.LIB
;	include	SOUND\HEGMCR.LIB
;	include	SOUND\HEGVDT.LIB
;	list
;	
;	section	soundtop

voicemode	equ	on

;	ifeq	prg
;	xref	bgmtb,setb,backtb
;	xref	envetb,pltb
;	else
;	org	control_top
;	endif
;
;	xref	command,vol_set,jfenv0	; HEGCMD.ASM
;	xref	psg_cnt,psg_att_set	; HEGPSG.ASM
;	xref	psg_off,psg_off0	; HEGPSG.ASM
;	xref	psg_clear		; HEGPSG.ASM

;=======================================;
;					;
;	    SOUND MAIN ROUTINE		;
;					;
;=======================================;
; use registor
;     a6 : sound ram top
	xdef	sound
sound:
;---------< z80 bus request on >--------;
.loop_bus:
	z80bus_on
	nop
	nop
	nop
.loop_chk:
	btst.b	#0,z80busreq		; ifeq bit on then bus req ok.
	bne.s	.loop_chk
	btst.b	#7,z80_flg		; pcm writing flag
	beq.s	.bus_ok
	z80bus_off
	nop
	nop
	nop
	nop
	nop
	bra.s	.loop_bus
.bus_ok:
;-----------< sound ram set >-----------;
	lea	sound_ram,a6		; a6 = sound ram top
	clr.b	seflag(a6)		; se flag clear
;------------< pause check >------------;
	tst.b	pause_flg(a6)		; pause flag check
	bne	pause_chk		; pause check
;------------< delay check >------------;
	subq.b	#1,rcunt(a6)		; rcunt -1
	bne.s	.next1			; ifeq rcunt � 0 then end
	jsr	delcont(pc)		; delay counter check
.next1:
;-----------< faid out check >----------;
	move.b	foutfl(a6),d0		; ifeq foutfl = 0
	beq.s	.next2			; then next
	jsr	fout_chk(pc)		; faid out check
.next2:
;------------< faid in check >----------;
	tst.b	fin_flg(a6)		; ifeq faid in flag = 0
	beq.s	.next3			; then next
	jsr	fin_chk(pc)		; faid in check
.next3:
;------------< buffer scan >------------;
	tst.w	buf1(a6)		; ifeq buffer 1,2 = 0
	beq.s	.next4			; then next
	jsr	bufscan(pc)		; buffer scan & key scan
.next4:
;------------< buffer scan >------------;
	cmpi.b	#$80,kyflag0(a6)	; ifeq key flag0 = $80
	beq.s	.next5			; then next
	jsr	keyscan(pc)		; key scan
.next5:
;=======================================;
;					;
;	       SOUND SCAN		;
;					;
;=======================================;
; use registor
;     a6 : sound ram top
;     a5 : channel ram top
;     a4 : table pointer
	xdef	rythm_scan,fm_scan,psg_scan
	xdef	fm_se_scan,psg_se_scan
sound_scan:
;---------------------------------------;
;	       RHYTHM SCAN		;
;---------------------------------------;
rythm_scan:
	lea	pcm_rythm_wk(a6),a5	; pcm rhythm work top
	tst.b	(a5)			; ifeq _en = 0
	bpl.s	fm_scan			; then pass
	jsr	fm_rythm_cnt(pc)	; rhythm control
;---------------------------------------;
;		FM SCAN			;
;---------------------------------------;
fm_scan:
	clr.b	rythm_flag(a6)		; rythm flag clear
	moveq	#fm_no-1,d7		; FM total
.loop:
	adda.w	#flgvol,a5		; next channel ram
	tst.b	(a5)			; ifeq _en = 0
	bpl.s	.jump			; then pass
	jsr	fm_cnt(pc)		; FM control
.jump:
	dbra	d7,.loop		; loop
;---------------------------------------;
;		PSG SCAN		;
;---------------------------------------;
psg_scan:
	moveq	#psg_no-1,d7		; PSG total
.loop:
	adda.w	#flgvol,a5		; next channel ram
	tst.b	(a5)			; ifeq _en = 0
	bpl.s	.jump			; then pass
	jsr	psg_cnt(pc)		; PSG control
.jump:
	dbra	d7,.loop		; loop
;---------------------------------------;
;	       FM SE SCAN		;
;---------------------------------------;
fm_se_scan:
	move.b	#$80,seflag(a6)		; s.e flag set (s.e)
	moveq	#fm_se_no-1,d7		; FM s.e total
.loop:
	adda.w	#flgvol,a5		; next channel ram
	tst.b	(a5)			; ifeq _en = 0
	bpl.s	.jump			; then pass
	jsr	fm_cnt(pc)		; FM control
.jump:
	dbra	d7,.loop		; loop
;---------------------------------------;
;	      PSG SE SCAN		;
;---------------------------------------;
psg_se_scan:
	moveq	#psg_se_no-1,d7		; PSG s.e total
.loop:
	adda.w	#flgvol,a5		; next channel ram
	tst.b	(a5)			; ifeq _en = 0
	bpl.s	.jump			; then pass
	jsr	psg_cnt(pc)		; PSG control
.jump:
	dbra	d7,.loop		; loop
;---------------------------------------;
;	     FM BACK SE SCAN		;
;---------------------------------------;
fm_back_scan:
	move.b	#$40,seflag(a6)		; seflag $40 set
	adda.w	#flgvol,a5		; channel ram add
	tst.b	(a5)			; ifeq flag bit7 = 0
	bpl.s	.jump			; then jump
	jsr	fm_cnt(pc)		; back s.e 1
.jump:
	adda.w	#flgvol,a5		; channel ram add
	tst.b	(a5)			; ifeq flag bit7 = 0
	bpl.s	.jump1			; then jump
	jsr	psg_cnt(pc)		; back s.e 2
.jump1:

;=======================================;
;					;
;		SOUND END		;
;					;
;=======================================;
sound_end:
	z80bus_off
	rts

;=======================================;
;					;
;	      RHYTHM CONTROL		;
;					;
;=======================================;
; use resistor
;     a6 : sound ram top
;     a5 : channel ram top
;     a4 : table pointer
	xdef	fm_rythm_cnt,rythm_nextd,rythm_cmdchk,rythm_set
fm_rythm_cnt:
	subq.b	#1,lcont(a5)		; length counter -1
	bne.s	rythm_end		; ifeq lcont = 0 then next data
rythm_nextd:
	move.b	#$80,rythm_flag(a6)	; rythm flag on (for CMEND)
	movea.l	tbpon(a5),a4		; table pointer set
rythm_cmdchk:
	moveq	#0,d5
	move.b	(a4)+,d5		; d5 = table data
	cmpi.b	#$e0,d5			; ifeq data < $E0
	bcs.s	rythm_nextd0		; then jump (freq)
	jsr	command(pc)		; ifeq data >= $E0 then command
	bra.s	rythm_cmdchk		; loop
rythm_nextd0:
	tst.b	d5
	bpl.s	rythm_leng		; ifeq plus then length data
	move.b	d5,freqb(a5)		; data store
	move.b	(a4)+,d5		; d0 = next table data
	bpl.s	rythm_leng	        ; ifeq plus then length data
	subq.w	#1,a4			; table pointer adjust
	move.b	ecstr(a5),lcont(a5)	; length set
	bra.s	rythm_flg_set
rythm_leng:
	jsr	leng_set(pc)
rythm_flg_set:
	move.l	a4,tbpon(a5)		; table pointer store tbpon
;--------< drum request no. set >-------;
rythm_set:
	btst.b	#_wr,(a5)		; ifeq write protect flag on
	bne.s	rythm_end		; then end
	moveq	#0,d0			; d0 clear
	move.b	freqb(a5),d0		; data restore
	cmpi.b	#$80,d0			; ifeq data = 'NL'
	beq.s	rythm_end		; then not store
	btst	#3,d0			; ifeq data = 88h-8fh
	bne.s	rythm_timp_set		; then tom set
;---------------< write >---------------;
	move.b	d0,z80kyflag		; rythm req no. set
rythm_end:
	rts
;---------------------------------------;
;	      TIMP DELAY SET		;
;---------------------------------------;
rythm_timp_set:
	subi.b	#$88,d0			; 88h->0  89h->1  8A->2 ⅴ�
	move.b	timp_dl_tb(pc,d0.w),d0	; d0 = timp delay data
	move.b	d0,z80timp_dl_str	; data -> z80 timp delay addr
	move.b	#$83,z80kyflag		; rythm req no. set
	rts
;---------------------------------------;
;	     TIMP DELAY TABLE		;
;---------------------------------------;
timp_dl_tb:
	dc.b	12H,15H,1CH,1DH,0FFH,0FFH

;=======================================;
;					;
;	       FM CONTROL		;
;					;
;=======================================;
; use resisters
;  a4 : table pointer
;  a5 : channel ram top address
;  d5 : table data
	xdef	fm_cnt
fm_cnt:
	subq.b	#1,lcont(a5)		; length counter -1
	bne.s	fm_cnt1			; ifeq lcont � 0 then jump
fm_cnt0:
	bclr.b	#_tie,(a5)		; tie flag off
	jsr	fm_nextd(pc)		; table data get & flag set
	jsr	fm_frq_wrt(pc)		; frequency set
	bra	key_on			; key on
fm_cnt1:
	jsr	gate_chk(pc)		; gate check
	jsr	vibr_chk(pc)		; fvr check
	bra	vibr_frq_set		; frequency set
;---------------------------------------;
;	    FM NEXT DATA SCAN		;
;---------------------------------------;
	xdef	fm_nextd
fm_nextd:
	movea.l	tbpon(a5),a4		; a4 = table pointer
	bclr.b	#_null,(a5)		; null flag clear
fm_cmdchk:
	moveq	#0,d5
	move.b	(a4)+,d5		; d5 = table data
	cmpi.b	#$e0,d5			; ifeq data >= E0h
	bcs.s	fm_nextd0
	jsr	command(pc)		; then command
	bra.s	fm_cmdchk
fm_nextd0:
	jsr	key_off(pc)		; key off
	tst.b	d5			; ifeq data < 80h
	bpl.s	fm_nextd1               ; then length data
	jsr	fm_frq_get(pc)		; frequency get
	move.b	(a4)+,d5		; d5 next table data
	bpl.s	fm_nextd1               ; then length data
	subq.w	#1,a4			; table pointer adjust
	bra	flag_set
fm_nextd1:
	jsr	leng_set(pc)
	bra	flag_set
;=======================================;
;					;
;	     FM FREQUENCY GET		;
;					;
;=======================================;
; in  d5 : table data
; out d6 : frequency
	xdef	fm_frq_get
fm_frq_get:
	subi.b	#$80,d5			; table data -80h
	beq.s	nul_flg_set		; ifeq data = 80h then null
	add.b	bias(a5),d5		; add bias data
	andi.w	#$7f,d5
	lsl.w	#1,d5
	lea	fm_scale(pc),a0		; a0 = scale pointer
	move.w	(a0,d5.w),d6		; d6 = scale data
	move.w	d6,freqb(a5)		; data store freqb
	rts

;=======================================;
;					;
;	       LENGTH SET		;
;					;
;=======================================;
;  in a5 = channel ram top
;     d5 = length data
; use d0,d1
	xdef	leng_set
leng_set:
	move.b	d5,d0			; length store ecstr
	move.b	cbase(a5),d1		; d1 = base
.loop:
	subq.b	#1,d1
	beq.s	.end
	add.b	d5,d0			; length store ecstr
	bra.s	.loop
.end:
	move.b	d0,ecstr(a5)		; length set
	move.b	d0,lcont(a5)		; length set
	rts

;=======================================;
;					;
;	       FLAG SET			;
;					;
;=======================================;
;	a5 = channel ram top
	xdef	nul_flg_set,flag_set
;---------------------------------------;
;	    FLAG SET (ifeq 'NL')		;
;---------------------------------------;
nul_flg_set:
	bset.b	#_null,(a5)		; null flag on
	clr.w	freqb(a5)		; freq clear
;---------------------------------------;
;		FLAG SET		;
;---------------------------------------;
flag_set:
	move.l	a4,tbpon(a5)		; table pointer store
	move.b	ecstr(a5),lcont(a5)	; length set
flag_set0:
	btst.b	#_tie,(a5)		; ifeq tie flag = on
	bne.s	.end			; then end

	move.b	gate_str(a5),gate(a5)	; gate set
	clr.b	econt(a5)		; envelope counter clear

	btst.b	#_fvr,(a5)		; ifeq fvr flag = on
	beq.s	.end			; then end

	movea.l	fvr_str(a5),a0		; a0 = fvr store addr
	move.b	(a0)+,v_delay(a5)	; fvr delay set
	move.b	(a0)+,v_cont(a5)	; fvr counter set
	move.b	(a0)+,v_add(a5)		; fvr add data set
	move.b	(a0)+,d0		; d0 fvr limit data
	lsr.b	#1,d0			; d0 /2
	move.b	d0,v_limit(a5)		; fvr limit set
	clr.w	v_freq(a5)		; fvr frequency clear

.end:
	rts

;=======================================;
;					;
;	       GATE CHECK		;
;					;
;=======================================;
	xdef	gate_chk
gate_chk:
	tst.b	gate(a5)		; ifeq gate = 0
	beq.s	.end			; then end

	subq.b	#1,gate(a5)		; gate -1
	bne.s	.end			; ifeq gate = 0 then end
	bset.b	#_null,(a5)		; null flag on
	tst.b	chian(a5)		; ifeq channel = PSG
	bmi	.psg			; then jump (PSG clear)
.fm:
	jsr	key_off(pc)		; ifeq channel = FM then key off
	addq.w	#4,sp			; 2 return
	rts
.psg:
	jsr	psg_off(pc)		; then jump (PSG clear)
	addq.w	#4,sp			; 2 return
.end:
	rts


;=======================================;
;					;
;	        FVR CHECK		;
;					;
;=======================================;
; out d6 : frequency
	xdef	vibr_chk,vibr_delay,vibr_count,vibr_limit,vibr_add
vibr_chk:
	addq.w	#4,sp			; stack push
					; (for cansel freq set)
	btst.b	#_fvr,(a5)		; ifeq fvr flag = 0
	beq.s	vibr_end		; then end
;---------------------------------------;
;		FVR DELAY 		;
;---------------------------------------;
vibr_delay:
	tst.b	v_delay(a5)		; ifeq fvr delay = 0
	beq.s	vibr_count		; then jump (counter check)
	subq.b	#1,v_delay(a5)		; fvr delay -1
	rts
;---------------------------------------;
;	       FVR COUNTER		;
;---------------------------------------;
vibr_count:
	subq.b	#1,v_cont(a5)		; fvr counter -1
	beq.s	vibr_limit		; ifeq fvr counter = 0 then jump
	rts
;---------------------------------------;
;		FVR LIMIT		;
;---------------------------------------;
vibr_limit:
	movea.l	fvr_str(a5),a0		; a0 = fvr store address
	move.b	1(a0),v_cont(a5)	; fvr counter set

	tst.b	v_limit(a5)		; ifeq fvr limit = 0
	bne.s	vibr_add		; then jump

	move.b	3(a0),v_limit(a5)	; fvr limit set
	neg.b	v_add(a5)		; add data +/- change
	rts
;---------------------------------------;
;		FVR ADD			;
;---------------------------------------;
vibr_add:
	subq.b	#1,v_limit(a5)		; fvr limit -1
	move.b	v_add(a5),d6		; d6 = fvr add data (byte)
	ext.w	d6			; d6 = fvr add data (word)
	add.w	v_freq(a5),d6		; d6 = add data + fvr freq
	move.w	d6,v_freq(a5)		; new fvr freq store v_freq
	add.w	freqb(a5),d6		; d6 = new fvr freq + freqb
	subq.w	#4,sp			; stack get
vibr_end:
	rts
;=======================================;
;					;
;	     FM FREQUENCY SET		;
;					;
;=======================================;
;  in d6 : frequency
	xdef	fm_frq_wrt,vibr_frq_set,vibr_frq_wrt
fm_frq_wrt:				; from nextd
	btst.b	#_null,(a5)		; ifeq null flag = on
	bne.s	fm_frq_end		; then end
	move.w	freqb(a5),d6		; d6 = freqb data
	beq.s	nl_set			; then end
vibr_frq_set:				; from vibr_chk
	move.b	fdt_freq(a5),d0		; d0 = fdt frequency (byte)
	ext.w	d0			; d0 = fdt frequency (word)
	add.w	d0,d6			; d6 = freqb + fdt freq
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	fm_frq_end		; then end
;---------------------------------------;
;	     FREQUENCY WRITE		;
;---------------------------------------;
vibr_frq_wrt:
	move.w	d6,d1			; d1 = frequency
	lsr.w	#8,d1			; d1 = block & F-Number2 data
	move.b	#blk_f_num2,d0		; d0 = registor address
	jsr	opn_wrt(pc)		; block & F-Number2 write
	move.b	d6,d1			; d1 = frequency
	move.b	#f_num1,d0		; d0 = registor address
	jsr	opn_wrt(pc)		; F-Number1 write
fm_frq_end:
	rts
nl_set:
	bset.b	#_null,(a5)		; null flag on
	rts

;=======================================;
;					;
;	      PAUSE CHECK		;
;					;
;=======================================;
	xdef	pause_chk
pause_chk:
	bmi.s	pause_chk_off		; ifeq pause flag = minus then pause off
	cmpi.b	#2,pause_flg(a6)	; ifeq initial o.k.
	beq	pause_chk_end
	move.b	#2,pause_flg(a6)	; initial o.k. set

;=======================================;
;		PAUSE ON		;
;=======================================;
	xdef	pause_chk_on
pause_chk_on:
;============< all tone off >===========;
;---------------< LR off >--------------;
	moveq	#3-1,d3			; channel no.
	move.b	#lr_mod,d0		; LR registor
	moveq	#0,d1			; LR off data = 0
.loop1:
	jsr	opn1_wrt(pc)
	jsr	opn2_wrt(pc)
	addq.b	#1,d0			; registor change
	dbra	d3,.loop1
;--------------< key off >--------------;
	moveq	#3-1,d3			; channel no. total /2
	moveq	#key_cont,d0		; d0 = key on/off registor
.loop2:
	move.b	d3,d1			; d1 clear
	jsr	opn1_wrt(pc)		; channel 2->1->0
	addq.b	#4,d1			; key off channel add
	jsr	opn1_wrt(pc)		; channel 6->5->4
	dbra	d3,.loop2
;--------------< PSG off >--------------;
	jsr	psg_clear(pc)
	bra	sound_end

;=======================================;
;		PAUSE OFF		;
;=======================================;
pause_chk_off:
;==========< pause flag clear >=========;
	clr.b	pause_flg(a6)		; pause flag off

;=============< LR recover >============;
	moveq	#flgvol,d3		; d3 = constant add data
;--------------< FM song >--------------;
	lea	wk_top(a6),a5		; a5 = ch 0 ram top address
	moveq	#fm_no+pcm_no-1,d4	; d4 = channel total
;	jsr	z80opn_chk(pc)		; z80 bus req on
.loop1:
	btst.b	#_en,(a5)		; ifeq enable off
	beq.s	.pass1			; then jump
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	.pass1			; then jump
	move.b	#lr_mod,d0		; LR registor
	move.b	panstr(a5),d1		; d1 = pan data
	jsr	opn_wrt(pc)		; LR write (don't look _wr)
.pass1:
	adda.w	d3,a5			; ram address add
	dbra	d4,.loop1

;---------------< FM s.e >--------------;
	lea	fm_se_wk_top(a6),a5	; a5 = ch 0 ram top address
	moveq	#fm_se_no-1,d4		; d4 = channel total
.loop2:
	btst.b	#_en,(a5)		; ifeq enable off
	beq.s	.pass2			; then jump
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	.pass2			; then jump
	move.b	#lr_mod,d0		; LR registor
	move.b	panstr(a5),d1		; d1 = pan data
	jsr	opn_wrt(pc)		; LR write (don't look _wr)
.pass2:
	adda.w	d3,a5			; ram address add
	dbra	d4,.loop2

;------------< FM back s.e >------------;
	lea	back_se_wk(a6),a5	; a5 = ch 0 ram top address
	btst.b	#_en,(a5)		; ifeq enable off
	beq.s	.pass3			; then jump
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	.pass3			; then jump
	move.b	#lr_mod,d0		; LR registor
	move.b	panstr(a5),d1		; d1 = pan data
	jsr	opn_wrt(pc)		; LR write (don't look _wr)
.pass3:

pause_chk_end:
	bra	sound_end

;=======================================;
;					;
;	      BUFFER SCAN		;
;					;
;=======================================;
	xdef	bufscan
bufscan:
	movea.l	sound_top+hd_prtb*4,a0	; a1 = priority address
	lea	kyflag(a6),a1		; a0 = kyflag addr (=buf1)
	move.b	prfl(a6),d3		; d3 = priority flag
	moveq	#3-1,d4			; counter (buf = 3)
buf_loop:
	move.b	(a1),d0			; d0 = buffer
	move.b	d0,d1			; d1 = buffer
	clr.b	(a1)+			; buffer clear
	subi.b	#songstrt,d0		; kyflag -81h
	bcs.s	.jump1			; ifeq no.< $81 then don't set

	cmpi.b	#$80,kyflag0(a6)
	beq.s	.jump000
	move.b	d1,buf1(a6)		; key flag set
	bra.s	.jump1
.jump000:

	andi.w	#$7f,d0			;
	move.b	(a0,d0.w),d2		; d2 = new priority
	cmp.b	d3,d2			; ifeq new priority < prfl
	bcs.s	.jump1			; then jump (don't set)
	move.b	d2,d3			; priority set
	move.b	d1,kyflag0(a6)		; key flag set
.jump1:
	dbra	d4,buf_loop
	tst.b	d3			; ifeq priority >= $80
	bmi.s	.jump2			; then don't set
	move.b	d3,prfl(a6)		; new priority set
.jump2:
	rts

;=======================================;
;					;
;	      BUFFER SCAN		;
;					;
;=======================================;
	xdef	keyscan
keyscan:
	moveq	#0,d7			; clear
	move.b	kyflag0(a6),d7		; d7 = key no.
	beq	chamus			; ifeq key flag = 0 then chamus
	bpl.s	.end			; ifeq key flag = plus then end
	move.b	#$80,kyflag0(a6)	; kyflag set $80
	cmpi.b	#songend,d7		; ifeq no. <= songend
	bls	songscan		; then song
	cmpi.b	#sestrt,d7		; ifeq no. < sestrt
	bcs	.end			; then end
	cmpi.b	#seend,d7		; ifeq no. <= seend
	bls	sescan			; then seend
	cmpi.b	#bkstrt,d7		; ifeq no. < backse start
	bcs	.end			; then end
	cmpi.b	#utlst,d7		; ifeq no. < utlst
	bcs	backscan		; then back s.e
	cmpi.b	#lstno,d7		; ifeq no. <= lstno
	bls.s	utlset			; then utility set
.end:
	rts

;=======================================;
;					;
;	       UTILITY SET		;
;					;
;=======================================;
utlset:
	subi.b	#utlst,d7		; kyflag -E0h
	lsl.w	#2,d7			; *4
	jmp	utltb(pc,d7.w)		; table addr rutine call
utltb:
	bra	fout			; $E0
	bra	z80_voice_set		; $E1
	bra	speed_up		; $E2
	bra	speed_down		; $E3
	bra	chamus			; $E4

;=======================================;
;					;
;	  Z80 VOICE NUMBER SET		;
;					;
;=======================================;
	xdef	z80_voice_set
z80_voice_set:
	move.b	#$88,z80kyflag
	z80bus_off
	move.w	#$11,d1			; wait 1
.loop1:
	move.w	#$ffff,d0		; wait 2
.loop0:
	nop
	dbra	d0,.loop0
	dbra	d1,.loop1
	addq.w	#4,sp			; return to main
	rts

;=======================================;
;					;
;		SONG SCAN		;
;					;
;=======================================;
; in d7 = key no.
	xdef	songscan
songscan:
	cmpi.b	#item_sound_no,d7	; ifeq request � item sound no.
	bne.s	.jump0
;=======================================;
;	     ITEM SOUND SET		;
;=======================================;
.item_set:
;-----------< item using scan >---------;
	tst.b	item_flg(a6)		; ifeq item sound flag on
	bne	song_scan_end		; then end
;---------------< secut >---------------;
	lea	wk_top(a6),a5		; a5 = se work ram top
	moveq	#song_no-1,d0
.loop_s0:
	bclr.b	#_wr,(a5)		; song write protect flag off
	adda.w	#flgvol,a5		; ram address add
	dbra	d0,.loop_s0		; loop
	
	lea	fm_se_wk_top(a6),a5	; a5 = se work ram top
	moveq	#se_no-1,d0		; d7 = counter
.loop_s1:
	bclr.b	#_en,(a5)		; s.e enable off
	adda.w	#flgvol,a5		; ram address add
	dbra	d0,.loop_s1		; loop

	clr.b	prfl(a6)		; priority flag off

;---------< channel ram store >---------;
	movea.l	a6,a0			; work ram top
	lea	item_wk_str(a6),a1	; store ram top
	move.w	#(flags+flgvol*song_no)/4-1,d0
.loop0:
	move.l	(a0)+,(a1)+
	dbra	d0,.loop0
	move.b	#$80,item_flg(a6)	; item sound flag on
	clr.b	prfl(a6)		; priority clear
	bra.s	.jump1_1
;=======================================;
;		SOUND SET		;
;=======================================;
;-----< chip initial & ram clear >------;
.jump0:
	clr.b	item_flg(a6)		; item sound flag off
	clr.b	fin_tm(a6)		; faid in timer clear
.jump1_1:
	jsr	chamus2(pc)		; song ram clear
;--------< headder address get >--------;
	movea.l	sound_top+hd_dltb*4,a4	; a4 = dltb address
	subi.b	#songstrt,d7		; 81->0,82->1,83->2,...
	move.b	(a4,d7.w),dl2_str(a6)	; speed up delay store
	
	movea.l	sound_top+hd_bgmtb*4,a4	; a4 = bgmtb address
	lsl.w	#2,d7			; long word table
	movea.l	0(a4,d7.w),a4		; a4 = S.. bgm top
;--------< voice table top get >--------;
	moveq	#0,d0			; d0 clear
	move.w	(a4),d0			; rel. voice address (word)
	add.l	a4,d0			; bgmtop address + rel. voice address
	move.l	d0,sng_voice_addr(a6)	; voice address store
	ifeq	voicemode
	move.l	#$7c000,sng_voice_addr(a6)
	endif
;----------< delay counter set >---------;
	move.b	hd_delay(a4),d0		;
	move.b	d0,dl1_str(a6)		; normal delay store
	tst.b	speed_flg(a6)		; ifeq speed flag on
	beq.s	.jump1_2
	move.b	dl2_str(a6),d0		;
.jump1_2:
	move.b	d0,cuntst(a6)		;
	move.b	d0,rcunt(a6)		;
;=======================================;
;	headder set to channel ram	;
;=======================================;
;=================< FM >================;
	moveq	#0,d1			; d1 clear
	movea.l	a4,a3			; a3 = header
	addq.w	#hd_fmdt_top,a4		; a4 = header pointer
	moveq	#0,d7			; d7 clear
	move.b	hd_fmch_no(a3),d7	; d7 = FM use channel total
	beq	.psg_headder		; ifeq channel total = 0 then jump
	subq.b	#1,d7
	move.b	#$c0,d1			; d1 = pan data
	move.b	hd_base(a3),d4		; d4 = tempo base
	moveq	#flgvol,d6		; d6 = flag size (stac)
	move.b	#1,d5			; d5 = lcont data
	lea	wk_top(a6),a1		; a1 = ram addr
	lea	fm_chan_tb(pc),a2	; a2 = channel table
.loop_fm:
	bset.b	#7,(a1)			; flag set
	move.b	(a2)+,chian(a1)		; channel set
	move.b	d4,cbase(a1)		; base set
	move.b	d6,stac(a1)
	move.b	d1,panstr(a1)		; pan lrset
	move.b	d5,lcont(a1)		; length counter set

	moveq	#0,d0
	move.w	(a4)+,d0		; rel. table pointer addr get (word)
	add.l	a3,d0			; absolute addr making.
	move.l	d0,tbpon(a1)
	move.w	(a4)+,bias(a1)		; bias,volm send (word)

	adda.w	d6,a1			; flgvol add --> next channel
	dbra	d7,.loop_fm

;--------------< ch6 scan >-------------;
	cmpi.b	#7,hd_fmch_no(a3)	; ifeq FM channel total � 7
	bne.s	.pcm_use		; then jump (pcm use)

;--------------< ch6 = FM >-------------;
	moveq	#dsel,d0		; d0 = 6ch d/a or FM select registor
	moveq	#0,d1			; d1 = 6ch FM select data
	jsr	opn1_wrt(pc)		; write
	bra	.psg_headder		; jump
;--------------< ch6 = pcm >------------;
.pcm_use:
	moveq	#key_cont,d0		; d0 = key on/off
	moveq	#$06,d1			; d1 = 6ch key off
	jsr	opn1_wrt(pc)		; write

	move.b	#TL1+2,d0		; d0 = total level
	moveq	#$7f,d1			; d1 = 6ch TL off
	jsr	opn2_wrt(pc)		; write
	move.b	#TL2+2,d0		; d0 = total level
	moveq	#$7f,d1			; d1 = 6ch TL off
	jsr	opn2_wrt(pc)		; write
	move.b	#TL3+2,d0		; d0 = total level
	moveq	#$7f,d1			; d1 = 6ch TL off
	jsr	opn2_wrt(pc)		; write
	move.b	#TL4+2,d0		; d0 = total level
	moveq	#$7f,d1			; d1 = 6ch TL off
	jsr	opn2_wrt(pc)		; write

	move.b	#lr_mod+2,d0		; LR registor
	move.b	#$C0,d1			; LR data
	jsr	opn2_wrt(pc)		; ch6 direct write

;================< PSG >================;
.psg_headder:
	moveq	#0,d7			; d7 clear
	move.b	hd_psgch_no(a3),d7	; d7 = PSG use channel total
	beq.s	.end
	subq.b	#1,d7
	lea	psg_wk_top(a6),a1	; a1 = ram addr
	lea	psg_chan_tb(pc),a2	; a2 = channel table
.loop_psg:
	bset.b	#7,(a1)			; flag set
	move.b	(a2)+,chian(a1)		; channel set
	move.b	d4,cbase(a1)		; base set
	move.b	d6,stac(a1)
	move.b	d5,lcont(a1)		; length counter set

	moveq	#0,d0
	move.w	(a4)+,d0		; rel. table pointer addr get (word)
	add.l	a3,d0			; absolute addr making.
	move.l	d0,tbpon(a1)
	move.w	(a4)+,bias(a1)		; bias,volm send (word)
	move.b	(a4)+,d0
	move.b	(a4)+,enve(a1)		; enve set

	adda.w	d6,a1			; flgvol add --> next channel
	dbra	d7,.loop_psg
.end:
;=======================================;
;      se use channel write protect	;
;=======================================;
;================< s.e >================;
	lea	fm_se_wk_top(a6),a1	; a5 = se work ram top
	moveq	#se_no-1,d7		; d7 = counter
.loop_se:
	tst.b	(a1)			; ifeq enable off
	bpl	.next			; then next
	moveq	#0,d0			; d0 = clear
	move.b	chian(a1),d0		; d0 = channel no.
	bmi.s	.psg_se
;----------< channel enable >-----------;
	subq.b	#2,d0
	lsl.b	#2,d0			; 2->$00 , 3->$04 , 4->$08 , 5->$0C
	bra.s	.jump1
.psg_se:
	lsr.b	#3,d0			; $80->$10 , $A0->$14 , $C0->$18
.jump1:
	lea	se_song_tb(pc),a0	; a0 = song channel table
	movea.l	(a0,d0.w),a0		; a5 = enable channel address (song)
	bset.b	#_wr,(a0)		; write protect on
.next:
	adda.w	d6,a1
	dbra	d7,.loop_se

;==============< back s.e >=============;
	tst	back_se_wk(a6)
	bpl.s	.jump2
	bset.b	#_wr,fm4_wk(a6)		; write protect on
.jump2:
	tst	back_se2_wk(a6)
	bpl.s	.jump3
	bset.b	#_wr,psg2_wk(a6)	; write protect on
.jump3:
;=======================================;
;	     FM off & PSG off		;
;=======================================;
;=================< FM >================;
	lea	fm_wk_top(a6),a5	; channel ram top
	moveq	#fm_no-1,d4		; FM total
.loop_fm2:
	jsr	key_off(pc)		; (look _wr)
	adda.w	d6,a5
	dbra	d4,.loop_fm2

;=================< PSG >===============;
	moveq	#psg_no-1,d4		; PSG total
.loop_psg2:
	jsr	psg_off(pc)		; (look _wr)
.psg_next:
	adda.w	d6,a5
	dbra	d4,.loop_psg2

song_scan_end:
	addq.w	#4,sp			; 2 return
	rts

fm_chan_tb:
	dc.b	6,0,1,2,4,5,6		; FM channel data
psg_chan_tb:
	dc.b	$80,$a0,$c0		; PSG channel data

;=======================================;
;					;
;		 SE SCAN		;
;					;
;=======================================;
; in d7 = key no.
	xdef	sescan
sescan:
	tst.b	item_flg(a6)		; ifeq item sound flag on
	bne	sescan_pass		; then end
	tst.b	foutfl(a6)		; ifeq faid out flag on
	bne	sescan_pass		; then end
	tst.b	fin_flg(a6)		; ifeq faid in flag on
	bne	sescan_pass		; then end

	cmpi.b	#$B5,d7			; ifeq se � ring 1
	bne.s	.jump0_2		; then jump
	tst.b	ring_flg(a6)		; ifeq ring flag on
	bne.s	.jump0_1		; then jump
	move.b	#$CE,d7			; ring 2 set
.jump0_1:
	bchg.b	#0,ring_flg(a6)
.jump0_2:
	cmpi.b	#$A7,d7			; block
	bne.s	.jump0_3
	tst.b	block_flg(a6)
	bne	sescan_end		; then end
	move.b	#$80,block_flg(a6)
.jump0_3:
	movea.l	sound_top+hd_setb*4,a0	; a0 = setb address
	subi.b	#sestrt,d7		; d7 = key no. - se start no.
	lsl.w	#2,d7			; *4 (for long word)
	movea.l	(a0,d7.w),a3		; a3 = S.. se top
	movea.l	a3,a1			; a1 = S.. se top
;--------< voice table top get >--------;
	moveq	#0,d1			; d0 clear
	move.w	(a1)+,d1		; rel. voice address (word)
	add.l	a3,d1			; abs. voice address (long word)
;	move.l	d1,se_voice_addr(a6)	; voice address store
;-------< base,use channel total >------;
	move.b	(a1)+,d5		; d5 = base
	move.b	(a1)+,d7		; d7 = use channel total
	subq.b	#1,d7			; counter

	moveq	#flgvol,d6		; d6 = flgvol
;=======================================;
;	 s.e headder set to ram		;
;=======================================;
.loop:
;------< dischannel address get >-------;
	moveq	#0,d3			; d3 clear
	move.b	hd_sech_no(a1),d3	; d3 = channel no 
	move.b	d3,d4			; d4 = channel
	bmi.s	.psg
.fm:
	subq.w	#2,d3			
	lsl.w	#2,d3			; $02->$00 $03->$04 $04->$08 $05->$0C
	lea	se_song_tb(pc),a5	; song channel off ram
	movea.l	(a5,d3.w),a5		; song channel off ram
	bset.b	#_wr,(a5)		; write protect on
	bra.s	.header
.psg:
	lsr.w	#3,d3			; $80->$10 $A0->$14 $C0->$18
	lea	se_song_tb(pc),a5	; a5 = song channel table
	movea.l	(a5,d3.w),a5		; song channel off ram
	bset.b	#_wr,(a5)		; write protect on
	cmpi.b	#$c0,d4			; ifeq channel � $c0
	bne.s	.header			; then jump
	move.b	d4,d0			; channel data
	ori.b	#$1f,d0			; PSG off data
	move.b	d0,psg68k		; PSG off write
	bchg	#5,d0			; $c0->$e0 $e0->$c0
	move.b	d0,psg68k		; PSG off write
.header:
;-------< header ram address get >------;
	move.l	se_ram_tb(pc,d3.w),a5	; a5 = header send ram addr.
	movea.l	a5,a2
;-------< s.e channel ram clear >-------;
	moveq	#flgvol/4-1,d0
.loop1:
	clr.l	(a2)+			; ram clear
	dbra	d0,.loop1

;--------< header ram data set >--------;
	move.w	(a1)+,(a5)		; flag,channel set
	move.b	d5,cbase(a5)		; base set
	moveq	#0,d0			; d0 clear
	move.w	(a1)+,d0		; rel. table pointer
	add.l	a3,d0			; abs. table pointer
	move.l	d0,tbpon(a5)		; table pointer set
	move.w	(a1)+,bias(a5)		; bias, volm set
	move.b	#1,lcont(a5)		; length counter set
	move.b	d6,stac(a5)		; stac (flgvol) set
	tst.b	d4			; ifeq channel = PSG
	bmi.s	.pass1			; then pass
	move.b	#$c0,panstr(a5)		; FM pan store
	move.l	d1,voice_addr(a5)	; voice address
.pass1:
	dbra	d7,.loop

	tst.b	fm_se2_wk(a6)		; ifeq FM s.e2 enable off
	bpl.s	.jump1			; then jump
	bset.b	#_wr,back_se_wk(a6)	; back s.e write protect on
.jump1:
	tst.b	psg_se3_wk(a6)		; ifeq PSG s.e3 enable
	bpl.s	.jump2			; then jump
	bset.b	#_wr,back_se2_wk(a6)	; back s.e2 write protect on
.jump2:
sescan_end:
	rts
sescan_pass:
	clr.b	prfl(a6)		; priority flag off
	rts

	xdef	se_song_tb
se_song_tb:
	dc.l	fm2_wk+sound_ram	; FM 2ch
	dc.l	0			; dummy
	dc.l	fm4_wk+sound_ram	; FM 4ch
	dc.l	fm5_wk+sound_ram	; FM 5ch
	dc.l	psg0_wk+sound_ram	; PSG 80ch
	dc.l	psg1_wk+sound_ram	; PSG A0ch
	dc.l	psg2_wk+sound_ram	; PSG C0ch
	dc.l	psg2_wk+sound_ram	; PSG E0ch (for CMEND)

se_ram_tb:
	dc.l	fm_se1_wk+sound_ram	; FM 2ch
	dc.l	0			; dummy
	dc.l	fm_se2_wk+sound_ram	; FM 4ch
	dc.l	fm_se3_wk+sound_ram	; FM 5ch
	dc.l	psg_se1_wk+sound_ram	; PSG 80ch
	dc.l	psg_se2_wk+sound_ram	; PSG A0ch
	dc.l	psg_se3_wk+sound_ram	; PSG C0ch
	dc.l	psg_se3_wk+sound_ram	; PSG E0ch (for CMEND)


;=======================================;
;					;
;	      BACK SE SCAN		;
;					;
;=======================================;
; in d7 = key no.
	xdef	backscan
backscan:
	tst.b	item_flg(a6)		; ifeq item sound flag on
	bne	backscan_end		; then end
	tst.b	foutfl(a6)		; ifeq faid out flag on
	bne	backscan_end		; then end
	tst.b	fin_flg(a6)		; ifeq faid in flag on
	bne	backscan_end		; then end

	movea.l	sound_top+hd_backtb*4,a0 ; a0 = backtb address
	subi.b	#bkstrt,d7
	lsl.w	#2,d7			; long word table
	movea.l	(a0,d7.w),a3		; a3 = back se header address
	movea.l	a3,a1			; a1 = back se header address
;--------< voice table top get >--------;
	moveq	#0,d0			; d0 clear
	move.w	(a1)+,d0		; rel. voice address (word)
	add.l	a3,d0			; abs. voice address (long word)
	move.l	d0,back_voice_addr(a6)	; back se voice address store
;-------< base,use channel total >------;
	move.b	(a1)+,d5		; d5 = base
	move.b	(a1)+,d7		; d7 = use channel total
	subq.b	#1,d7			; counter

	moveq	#flgvol,d6		; d6 = flgvol
;=======================================;
;      back s.e headder set to ram	;
;=======================================;
.loop:
	move.b	hd_sech_no(a1),d4	; d4 = channel
	bmi.s	.psg

	bset.b	#_wr,fm4_wk(a6)		; song write protect on
	lea	back_se_wk(a6),a5	; back se1
	bra.s	.header
.psg:
	bset.b	#_wr,psg2_wk(a6)	; song write protect on
	lea	back_se2_wk(a6),a5	; back se2

;-------< header ram address get >------;
.header:
	movea.l	a5,a2
;----< bsck s.e channel ram clear >-----;
	moveq	#flgvol/4-1,d0
.loop1:
	clr.l	(a2)+			; ram clear
	dbra	d0,.loop1

;--------< header ram data set >--------;
	move.w	(a1)+,(a5)		; flag,channel set
	move.b	d5,cbase(a5)		; base set
	moveq	#0,d0			; d0 clear
	move.w	(a1)+,d0		; rel. table pointer
	add.l	a3,d0			; abs. table pointer
	move.l	d0,tbpon(a5)		; table pointer set
	move.w	(a1)+,bias(a5)		; bias, volm set
	move.b	#1,lcont(a5)		; length counter set
	move.b	d6,stac(a5)		; stac (flgvol) set
	tst.b	d4			; ifeq channel = PSG
	bmi.s	.pass1			; then pass
	move.b	#$c0,panstr(a5)		; FM pan store
.pass1:
	dbra	d7,.loop

	tst.b	fm_se2_wk(a6)		; ifeq FM s.e2 enable off
	bpl.s	.jump1			; then jump
	bset.b	#_wr,back_se_wk(a6)	; back se write protect on
.jump1:
	tst.b	psg_se3_wk(a6)		; ifeq PSG s.e3 enable off
	bpl.s	.jump2
	bset.b	#_wr,back_se2_wk(a6)	; back se2 write protect on
	ori.b	#$1f,d4			; PSG off data
	move.b	d4,psg68k		; PSG off write
	bchg	#5,d4			; $c0->$e0 $e0->$c0
	move.b	d4,psg68k		; PSG off write
.jump2:
backscan_end:
	rts

bse_song_tb:
	dc.l	fm4_wk+sound_ram	; FM 4ch
	dc.l	psg2_wk+sound_ram	; PSG C0ch
bse_se_tb:
	dc.l	fm_se2_wk+sound_ram	; FM 4ch
	dc.l	psg_se3_wk+sound_ram	; PSG E0ch (NOISE MODE USE)
bse_ram_tb:
	dc.l	back_se_wk+sound_ram	; FM 4ch
	dc.l	back_se2_wk+sound_ram	; PSG E0ch (NOISE MODE USE)

;=======================================;
;					;
;		 SE CUT			;
;					;
;=======================================;
	xdef	secut
secut:
	clr.b	prfl(a6)		; priority flag reset

	lea	fm_se_wk_top(a6),a5	; a5 = se work ram top
	moveq	#se_no-1,d7		; d7 = counter
.loop:
	tst.b	(a5)			; ifeq enable off
	bpl	.next			; then next
	bclr.b	#_en,(a5)		; s.e enable off
	moveq	#0,d3			; d3 = clear
	move.b	chian(a5),d3		; d3 = channel no.
	bmi.s	.psg
;==============< secut FM >=============;
;--------------< key off >--------------;
	jsr	key_off(pc)		;
;----------< channel enable >-----------;
	cmpi.b	#4,d3			; ifeq channel � 4
	bne.s	.jump1
	tst.b	back_se_wk(a6)		; ifeq back s.e enable off
	bpl.s	.jump1
	lea	back_se_wk(a6),a5	; a5 = back s.e ram
	movea.l	back_voice_addr(a6),a1	; a1 = back s.e voice address
	bra.s	.jump2
.jump1:
	subq.b	#2,d3
	lsl.b	#2,d3			; 2->$00 , 3->$04 , 4->$08 , 5->$0C
	lea	se_song_tb(pc),a0	; a0 = song channel table
	movea.l	a5,a3			; a5 store
	movea.l	(a0,d3.w),a5		; a5 = enable channel address (song)
	movea.l	sng_voice_addr(a6),a1	; a1 = song voice address
;----------< song voice set >-----------;
.jump2:
	bclr.b	#_wr,(a5)		; write protect off
	bset.b	#_null,(a5)		; null flag set

	move.b	enve(a5),d0		; d0 = voice no
	jsr	jfenv0(pc)		; song voice set (in a1=voice address)
	movea.l	a3,a5			; a5 restore
	bra.s	.next
;=============< secut PSG >=============;
.psg:
;--------------< PSG off >--------------;
	jsr	psg_off(pc)		;
;----------< channel enable >-----------;
	lea	back_se2_wk(a6),a0	; a0 = back s.e2 ram
	cmpi.b	#$e0,d3			; ifeq channel � $e0
	beq.s	.jump3			; then jump
	cmpi.b	#$c0,d3			; ifeq channel � $c0
	beq.s	.jump3			; then jump
	lsr.b	#3,d3			; $80->$10 , $A0->$14 , $C0->$18
	lea	se_song_tb(pc),a0	; a0 = song channel table
	movea.l	(a0,d3.w),a0		; a0 = enable channel address (song)
.jump3:
;-------------< flag set >--------------;
	bclr.b	#_wr,(a0)		; write protect off
	bset.b	#_null,(a0)		; null flag set
	cmpi.b	#$e0,chian(a0)		; ifeq channel � $e0 (noise mode)
	bne.s	.next			; then jump
	move.b	ntype(a0),psg68k	; noise mode recover
.next:
	adda.w	#flgvol,a5
	dbra	d7,.loop

	rts
;=======================================;
;					;
;     BACK SE CUT & SONG VOICE SET	;
;					;
;=======================================;
	xdef	backcut
backcut:
;==========< back s.e 1 (FM) >==========;
	lea	back_se_wk(a6),a5	; back s.e wk
	tst.b	(a5)			; ifeq back s.e enable off
	bpl.s	.back2			; then next back s.e
	bclr.b	#_en,(a5)		; back s.e enable off
	btst.b	#_wr,(a5)		; ifeq back s.e write protect on
	bne.s	.back2			; then next back s.e
	jsr	key_off0(pc)		; back s.e 1ch key off
	lea	fm4_wk(a6),a5		; song FM 4ch
	bclr.b	#_wr,(a5)		; song FM 4ch write protect off
	bset.b	#_null,(a5)		; song FM 4ch null set
	tst.b	(a5)			; ifeq song enable off
	bpl.s	.back2			; then jump
	movea.l	sng_voice_addr(a6),a1	; song voice address
	move.b	enve(a5),d0		; d0 = voice no
	jsr	jfenv0(pc)		; song voice set
;==========< back s.e 1 (PSG) >=========;
.back2:
	lea	back_se2_wk(a6),a5	; back s.e2 wk
	tst.b	(a5)			; ifeq back s.e2 enable off
	bpl.s	.end			; then jump
	bclr.b	#_en,(a5)		; back s.e2 enable off
	btst.b	#_wr,(a5)		; ifeq back s.e write protect on
	bne.s	.end			; then jump
	jsr	psg_off0(pc)		; back s.e2 PSG off
	lea	psg2_wk(a6),a5		; song PSG C0ch
	bclr.b	#_wr,(a5)		; song PSG C0ch write protect off
	bset.b	#_null,(a5)		; song PSG C0ch null set
	tst.b	(a5)			; ifeq song PSG C0ch enable off
	bpl.s	.end			; then jump
	cmpi.b	#$e0,chian(a5)		; ifeq channel � $e0 (noise mode)
	bne.s	.end			; then jump
	move.b	ntype(a5),psg68k	; noise mode write
.end:
	rts
;=======================================;
;					;
;	   FAID OUT SET (REQUEST)	;
;					;
;=======================================;
	xdef	fout
fout:
	jsr	secut(pc)		; se cut
	jsr	backcut(pc)		; backse cut
	move.b	#fout_ct0,fouttm(a6)	; fout timer
	move.b	#fout_ct1,foutfl(a6)	; interrupt
	clr.b	pcm_rythm_wk(a6)	; rythm off(flag set 0)
	clr.b	speed_flg(a6)		; speed flag off
	rts
;=======================================;
;					;
;	     FAID OUT CHECK		;
;					;
;=======================================;
	xdef	fout_chk,fout_fm,fout_psg
fout_chk:
	move.b	fouttm(a6),d0		; ifeq fout timer =0
	beq.s	fout_cnt		; then jump
	subq.b	#1,fouttm(a6)		; not 0 then fouttm -1
.end:
	rts

;---------------------------------------;
;	   FAID OUT END CHECK		;
;---------------------------------------;
fout_cnt:
	subq.b	#1,foutfl(a6)		; foutfl= foutfl--
	beq	chamus			; ifeq foutfl= 0 then sound clear

;---------------------------------------;
;	    FOUT VOLM SET (FM)	  	;
;---------------------------------------;
fout_fm:
	move.b	#fout_ct0,fouttm(a6)	; fouttm reset
	lea	fm_wk_top(a6),a5	; a5 = tone ram top
	moveq	#fm_no-1,d7		; counter
.loop:
	tst.b	(a5)			; ifeq disable
	bpl.s	.pass			; then jump

	addq.b	#1,volm(a5)		; volm add
	bpl.s	.jump			; ifeq volm = plus then jump0
	bclr.b	#_en,(a5)		; ifeq volm = minus ($80) then disable
	bra.s	.pass
.jump:
	jsr	vol_set(pc)
.pass:
	adda.w	#flgvol,a5
	dbra	d7,.loop

;---------------------------------------;
;	    FOUT VOLM SET (PSG)  	;
;---------------------------------------;
fout_psg:				; a5 = PSG ram top
	moveq	#psg_no-1,d7		; counter
.loop:
	tst.b	(a5)			; ifeq disable
	bpl.s	.pass			; then jump
	addq.b	#1,volm(a5)
	cmpi.b	#$10,volm(a5)		; ifeq volm < $10
	bcs.s	.jump			; then jump
	bclr.b	#_en,(a5)		; ifeq volm = minus ($80) then disable
	bra.s	.pass
.jump:
	move.b	volm(a5),d6		; d6 = volm data
	jsr	psg_att_set(pc)		; in d6 = volm
.pass:
	adda.w	#flgvol,a5
	dbra	d7,.loop

	rts

;=======================================;
;					;
;		 FM OFF			;
;					;
;=======================================;
	xdef	fm_clear
fm_clear:
;============< all key off >============:
	moveq	#3-1,d3			; channel no. total /2
	moveq	#key_cont,d0		; d0 = key on/off registor
.loop0:
	move.b	d3,d1			;
	jsr	opn1_wrt(pc)		; channel 2->1->0
	addq.b	#4,d1			; key off channel add
	jsr	opn1_wrt(pc)		; channel 6->5->4
	dbra	d3,.loop0

;========< all total level off >========:
	moveq	#$40,d0			; registor
	moveq	#$7f,d1			; total level off data
	moveq	#3-1,d4			; channel total /2
.loop1:
	moveq	#4-1,d3			; slot no.
.loop2:
	jsr	opn1_wrt(pc)
	jsr	opn2_wrt(pc)
	addq.w	#4,d0			; next slot making
	dbra	d3,.loop2

	subi.b	#15,d0			; next channel reg no. making
	dbra	d4,.loop1

;==========< all release off >==========:
;	moveq	#$80,d0			; registor
;	moveq	#$ff,d1			; release off data
;	moveq	#3-1,d3			; channel total /2
;.loop1:
;	moveq	#4-1,d2			; slot no.
;.loop2:
;	jsr	opn1_wrt(pc)
;	jsr	opn2_wrt(pc)
;	addq.w	#4,d0			; next slot making
;	dbra	d2,.loop2
;	subi.b	#15,d0			; next channel reg no. making
;	dbra	d3,.loop1

	rts

;=======================================;
;					;
;	   SOUND RAM CLEAR (ALL)	;
;					;
;=======================================;
	xdef	chamus
chamus:
;------------< D/A mode set >-----------;
	moveq	#dsel,d0
	move.b	#$80,d1			; d/a mode set
	jsr	opn1_wrt(pc)
;----------< normal mode set >----------;
	moveq	#mode_tim,d0
	moveq	#nomal_mode,d1
	jsr	opn1_wrt(pc)
;-------------< ram clear >-------------;
	movea.l	a6,a0			; a0 = sound ram
	move.w	#(chian_no*flgvol+$30)/4-1,d0
.loop:
	clr.l	(a0)+
	dbra	d0,.loop

	move.b	#$80,kyflag0(a6)	; ky no.set
	jsr	fm_clear(pc)
	bra	psg_clear

;=======================================;
;					;
;	SOUND RAM CLEAR (SONG ONLY)	;
;					;
;=======================================;
	xdef	chamus2
chamus2:
	movea.l	a6,a0			; a0 = sound ram
	move.b	prfl(a6),d1		; priority store
	move.b	item_flg(a6),d2		; item flag
	move.b	speed_flg(a6),d3	; speed flag
	move.b	fin_tm(a6),d4		; faid in timer
	move.w	buf1(a6),d5		; buf1 & buf2
	move.w	#((7+3)*flgvol+$40)/4-1,d0
.loop:
	clr.l	(a0)+
	dbra	d0,.loop
	move.b	d1,prfl(a6)		; priority set
	move.b	d2,item_flg(a6)		; item flag
	move.b	d3,speed_flg(a6)	; speed flag
	move.b	d4,fin_tm(a6)		; faid in timer
	move.w	d5,buf1(a6)		; buf1 & buf2

	move.b	#$80,kyflag0(a6)	; ky no.set

	jsr	fm_clear(pc)
	bra	psg_clear

;=======================================;
;					;
;	  DELAY CONTROL (SONG ONLY)	;
;					;
;=======================================;
	xdef	delcont
delcont:
	move.b	cuntst(a6),rcunt(a6)	; counter set
	lea	wk_top+lcont(a6),a0	; lcont work ram
	moveq	#flgvol,d0
	moveq	#song_no-1,d1
.loop:
	addq.b	#1,(a0)			; lcont +1
	adda.w	d0,a0			; channel ram add
	dbra	d1,.loop

	rts
;=======================================;
;					;
;	      SPEED UP/DOWN		;
;					;
;=======================================;
speed_up:
	tst.b	item_flg(a6)
	bne.s	.jump
	move.b	dl2_str(a6),cuntst(a6)	; delay data change
	move.b	dl2_str(a6),rcunt(a6)	; delay data change
	move.b	#$80,speed_flg(a6)	; speed flag on
	rts
.jump:
	move.b	dl2_str+item_wk_str(a6),cuntst+item_wk_str(a6)
	move.b	dl2_str+item_wk_str(a6),rcunt+item_wk_str(a6)
	move.b	#$80,speed_flg+item_wk_str(a6)
	rts

speed_down:
	tst.b	item_flg(a6)
	bne.s	.jump
	move.b	dl1_str(a6),cuntst(a6)	; delay data change
	move.b	dl1_str(a6),rcunt(a6)	; delay data change
	clr.b	speed_flg(a6)		; speed flag off
	rts
.jump:
	move.b	dl1_str+item_wk_str(a6),cuntst+item_wk_str(a6)
	move.b	dl1_str+item_wk_str(a6),rcunt+item_wk_str(a6)
	clr.b	speed_flg+item_wk_str(a6)
	rts

;=======================================;
;					;
;	     FAID IN CHECK		;
;					;
;=======================================;
	xdef	fin_chk
fin_chk:
	tst.b	fin_wk(a6)		; ifeq faid in work = 0
	beq.s	.jump0			; then jump
	subq.b	#1,fin_wk(a6)		; faid in work -1 (interrupt cont)
	rts
.jump0:
	tst.b	fin_tm(a6)		; ifeq faid in timer = 0
	beq.s	.end2			; then jump
	subq.b	#1,fin_tm(a6)		; faid in timer -1
	move.b	#fin_in_ct,fin_wk(a6)	; faid in work set (interrupt)

;---------------------------------------;
;		volm set		;
;---------------------------------------;
;-----------------< FM >----------------;

	lea	fm_wk_top(a6),a5	; a5 = tone ram top
	moveq	#fm_no-1,d7		; counter
.loop_fm:
	tst.b	(a5)			; ifeq disable
	bpl.s	.pass_fm		; then jump

	subq.b	#1,volm(a5)		; volm add
	jsr	vol_set(pc)
.pass_fm:
	adda.w	#flgvol,a5
	dbra	d7,.loop_fm
;-----------------< PSG >----------------;
	moveq	#psg_no-1,d7		; counter
.loop_psg:
	tst.b	(a5)			; ifeq disable
	bpl.s	.pass_psg		; then jump

	subq.b	#1,volm(a5)		; volm add
	move.b	volm(a5),d6
	cmpi.b	#$10,d6			; ifeq data < $10
	bcs.s	.jump_psg		; then jump
	moveq	#$f,d6			; ifeq data >= $10 then enve = $f
.jump_psg:
	jsr	psg_att_set(pc)
.pass_psg:
	adda.w	#flgvol,a5
	dbra	d7,.loop_psg

.end:
	rts
.end2:
	bclr.b	#_wr,pcm_rythm_wk(a6)	; pcm write protect on
	clr.b	fin_flg(a6)
	rts



;=======================================;
;					;
;		KEY ON			;
;					;
;=======================================;
	xdef	key_on
key_on:
	btst.b	#_null,(a5)		; ifeq null flag = on
	bne.s	.end			; then end
;	btst.b	#_tie,(a5)		; ifeq tie flag = on
;	bne.s	.end			; then end
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	.end			; then end
	moveq	#key_cont,d0
	move.b	chian(a5),d1
	ori.b	#$f0,d1			; key on data
	bra	opn1_wrt
.end:
	rts
;=======================================;
;					;
;		KEY OFF			;
;					;
;=======================================;
	xdef	key_off,key_off0
key_off:
	btst.b	#_tie,(a5)		; ifeq tie flag on
	bne.s	key_off_end		; then end
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	key_off_end		; then end
key_off0:
	moveq	#key_cont,d0
	move.b	chian(a5),d1
	bra	opn1_wrt
key_off_end:
	rts
;=======================================;
;					;
;	 OPN BUSY CHECK & WRITE		;
;					;
;=======================================;
;	input	d0 = FM reg addr.
;		d1 = FM write data.
;		a5 = ram top
	xdef	opn_wrt_chk
opn_wrt_chk:
	btst.b	#_wr,(a5)		; ifeq write protect on
	bne.s	.end			; then end
	bra	opn_wrt			; chip write
.end:
	rts
;=======================================;
;					;
;	       OPN WRITE		;
;					;
;=======================================;
;	input	d0 = FM reg addr.
;		d1 = FM write data.
;		a5 = ram top
	xdef	opn_wrt,opn1_wrt,opn2_wrt
opn_wrt:
;----------< OPN 1 or 2 scan >----------;
	btst.b	#2,chian(a5)
	bne.s	opn2_wrt0
	add.b	chian(a5),d0		; d0 = FM registor
;------------< OPN 1 write >------------;
opn1_wrt:
.loop1:
	move.b	opn_status,d2
	btst	#7,d2
	bne.s	.loop1
	move.b	d0,opn1_adr
	nop
	nop
	nop
.loop2:
	move.b	opn_status,d2
	btst	#7,d2
	bne.s	.loop2
	move.b	d1,opn1_data
	rts
;------------< OPN 2 write >------------;
opn2_wrt0:				;
	move.b	chian(a5),d2
	bclr	#2,d2
	add.b	d2,d0
opn2_wrt:
.loop1:
	move.b	opn_status,d2
	btst	#7,d2
	bne.s	.loop1
	move.b	d0,opn2_adr
	nop
	nop
	nop
.loop2:
	move.b	opn_status,d2
	btst	#7,d2
	bne.s	.loop2
	move.b	d1,opn2_data
	rts


;=======================================;
;					;
;		FM SCALE		;
;					;
;=======================================;
frq_cn		equ	606		; 284h		26ah
frq_cs		equ	644		; 284h		26ah
frq_dn		equ	683		; 2abh		28fh
frq_ds		equ	723		; 2d3h		2b6h
frq_en		equ	766		; 2feh		2dfh
frq_fn		equ	813		; 32dh		30bh
frq_fs		equ	860		; 35ch		339h
frq_gn		equ	911		; 38fh		36ah
frq_gs		equ	965		; 3c5h		39eh
frq_an		equ	1023		; 3ffh		3d5h
frq_as		equ	1084		; 43ch   /542	410h
frq_bn		equ	1148		; 47ch   /574	44eh
frq_c1		equ	1216		; 4c0h   /606	48fh

oct		EQU	$800

fm_scale:
	DC.W	frq_cn+oct*0,frq_cs+oct*0,frq_dn+oct*0,frq_ds+oct*0
	DC.W	frq_en+oct*0,frq_fn+oct*0,frq_fs+oct*0,frq_gn+oct*0
	DC.W	frq_gs+oct*0,frq_an+oct*0,frq_as+oct*0,frq_bn+oct*0

	DC.W	frq_cn+oct*1,frq_cs+oct*1,frq_dn+oct*1,frq_ds+oct*1
	DC.W	frq_en+oct*1,frq_fn+oct*1,frq_fs+oct*1,frq_gn+oct*1
	DC.W	frq_gs+oct*1,frq_an+oct*1,frq_as+oct*1,frq_bn+oct*1

	DC.W	frq_cn+oct*2,frq_cs+oct*2,frq_dn+oct*2,frq_ds+oct*2
	DC.W	frq_en+oct*2,frq_fn+oct*2,frq_fs+oct*2,frq_gn+oct*2
	DC.W	frq_gs+oct*2,frq_an+oct*2,frq_as+oct*2,frq_bn+oct*2

	DC.W	frq_cn+oct*3,frq_cs+oct*3,frq_dn+oct*3,frq_ds+oct*3
	DC.W	frq_en+oct*3,frq_fn+oct*3,frq_fs+oct*3,frq_gn+oct*3
	DC.W	frq_gs+oct*3,frq_an+oct*3,frq_as+oct*3,frq_bn+oct*3

	DC.W	frq_cn+oct*4,frq_cs+oct*4,frq_dn+oct*4,frq_ds+oct*4
	DC.W	frq_en+oct*4,frq_fn+oct*4,frq_fs+oct*4,frq_gn+oct*4
	DC.W	frq_gs+oct*4,frq_an+oct*4,frq_as+oct*4,frq_bn+oct*4

	DC.W	frq_cn+oct*5,frq_cs+oct*5,frq_dn+oct*5,frq_ds+oct*5
	DC.W	frq_en+oct*5,frq_fn+oct*5,frq_fs+oct*5,frq_gn+oct*5
	DC.W	frq_gs+oct*5,frq_an+oct*5,frq_as+oct*5,frq_bn+oct*5

	DC.W	frq_cn+oct*6,frq_cs+oct*6,frq_dn+oct*6,frq_ds+oct*6
	DC.W	frq_en+oct*6,frq_fn+oct*6,frq_fs+oct*6,frq_gn+oct*6
	DC.W	frq_gs+oct*6,frq_an+oct*6,frq_as+oct*6,frq_bn+oct*6

	DC.W	frq_cn+oct*7,frq_cs+oct*7,frq_dn+oct*7,frq_ds+oct*7
	DC.W	frq_en+oct*7,frq_fn+oct*7,frq_fs+oct*7,frq_gn+oct*7
	DC.W	frq_gs+oct*7,frq_an+oct*7,frq_as+oct*7,frq_bn+oct*7


;=======================================;
;	      END OF FILE		;
;=======================================;

