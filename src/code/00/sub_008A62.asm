; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008A62: 008A62-008AE8 (traced: reached by the static sweep)

sub_008A62:
		move.w  ($E00E).w,d0
		andi.w  #$000F,d0
		bne.s   loc_008AD4
		tst.w   ($E010).w
		bne.s   loc_008AD4
		movea.l ($F922).w,a1
		moveq.l #$00,d0
		move.b  (a1),d0
		lsl.w   #$04,d0
		move.w  ($E00E).w,d2
		eor.w   d0,d2
		beq.s   loc_008A88
		move.w  ($E00E).w,d0
loc_008A88:
		lea     ($F926).w,a2
		move.w  #$87C0,d4
		addi.w  #$00F0,d0
		andi.w  #$00FF,d0
		lsl.w   #$04,d0
		andi.w  #$FF00,d0
		addq.w  #$0004,d0
		ori.w   #$4000,d0
		move.w  d0,(a2)+
		addq.w  #$0001,a1
		moveq.l #$28,d7
		tst.w   d2
		bne.s   loc_008ACA
loc_008AAE:
		moveq.l #$00,d1
		move.b  (a1)+,d1
		cmpi.b  #$FE,d1
		beq.s   loc_008AC6
		cmpi.b  #$FF,d1
		beq.s   loc_008ADE
		add.w   d4,d1
		move.w  d1,(a2)+
		subq.w  #$0001,d7
		bra.s   loc_008AAE
loc_008AC6:
		move.l  a1,($F922).w
loc_008ACA:
		subq.b  #$01,d7
		bmi.s   loc_008AD4
		moveq.l #$00,d1
		move.w  d1,(a2)+
		bra.s   loc_008ACA
loc_008AD4:
		addi.l  #$00008000,($E00E).w
		rts
loc_008ADE:
		addq.w  #$0002,($F910).w
		clr.w   -$0002(a2)
		rts
