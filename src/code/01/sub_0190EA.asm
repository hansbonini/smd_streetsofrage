; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0190EA: 0190EA-019196 (confirmed: executed in the CDL runs)

sub_0190EA:
		ext.l   d0
		move.w  $0044(a1),d7
		lea     $0046(a1),a3
loc_0190F4:
		move.w  (a3)+,d6
		add.w   d6,d6
		addq.w  #$0001,d6
		move.l  d0,d1
		addq.w  #$0004,a3
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_01910C
		cmpa.w  #$E100,a1
		beq.s   loc_019138
loc_01910C:
		muls.w  (a3)+,d1
		divs.w  (a3)+,d1
		move.w  (a3),$0002(a3)
		move.w  d1,(a3)+
		neg.w   d1
		addq.w  #$0002,a3
		move.w  $000E(a1),(a3)+
		move.w  $0012(a1),(a3)+
loc_019122:
		move.w  d1,(a2)+
		dbf     d6,loc_019122
		dbf     d7,loc_0190F4
		cmpi.w  #$0002,($FF02).w
		beq.w   sub_01919E
		rts
loc_019138:
		move.w  ($E002).w,d0
		sub.w   ($E006).w,d0
		ext.l   d0
		move.w  d7,d2
		add.w   d2,d2
		move.w  data_019196(pc,d2.w),d2
		ext.l   d2
		add.l   d0,d2
		muls.w  (a3)+,d2
		divs.w  (a3)+,d2
		move.w  (a3),$0002(a3)
		add.w   d2,(a3)+
		neg.w   d2
		addq.w  #$0002,a3
		move.w  $000E(a1),(a3)+
		move.w  $0012(a1),(a3)+
loc_019164:
		add.w   d2,(a2)+
		dbf     d6,loc_019164
		dbf     d7,loc_0190F4
		move.l  $00AA(a1),d0
		add.l   d0,$00AE(a1)
		subq.b  #$01,$00A8(a1)
		bne.s   loc_019186
		move.b  $00A9(a1),$00A8(a1)
		neg.l   $00AA(a1)
loc_019186:
		move.l  $00AE(a1),d0
		move.l  ($E00E).w,($E012).w
		add.l   d0,($E00E).w
		rts
