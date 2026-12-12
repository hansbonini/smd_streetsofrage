; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0114DA: 0114DA-011518 (confirmed: executed in the CDL runs)

sub_0114DA:
		jsr     sub_012576(pc)
		bclr.b  #$00,($FA18).w
		beq.s   loc_0114EE
		moveq.l #$04,d0
		jsr     (sub_00A5F4).l
loc_0114EE:
		lea     ($00C00004).l,a3
		lea     -$0004(a3),a2
		bsr.s   sub_01152A
		move.w  ($FB1C).w,d1
		beq.s   loc_011528
		clr.w   ($FB1C).w
		move.l  #$00800000,d4
		move.l  #$6B800003,d0
		bsr.s   sub_011518
		move.l  #$6BC00003,d0
