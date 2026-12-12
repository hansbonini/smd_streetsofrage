; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012576: 012576-0125E6 (confirmed: executed in the CDL runs)

sub_012576:
		bclr.b  #$00,($DE0E).w
		beq.s   loc_01259C
		move.l  #$52100003,d0
		move.w  #$86D7,d4
		moveq.l #$18,d1
		moveq.l #$03,d2
		btst.b  #$07,($FF44).w
		beq.s   loc_012596
		moveq.l #$07,d2
loc_012596:
		jsr     (sub_00808C).l
loc_01259C:
		bclr.b  #$01,($DE0E).w
		beq.s   loc_0125C8
		move.l  #$52820003,d0
		move.w  #$86D7,d4
		moveq.l #$04,d1
		moveq.l #$02,d2
		jsr     (sub_00808C).l
		move.l  #$52C40003,d0
		moveq.l #$04,d1
		moveq.l #$02,d2
		jsr     (sub_00808C).l
loc_0125C8:
		move.w  ($DE02).w,d0
		beq.s   loc_0125DC
		clr.w   ($DE02).w
		add.w   d0,d0
		move.w  loc_0125F4(pc,d0.w),d0
		jsr     jtbl_0125F6(pc,d0.w)
loc_0125DC:
		lea     ($DE60).w,a1
		bsr.s   sub_0125E6
		lea     ($DEA0).w,a1
