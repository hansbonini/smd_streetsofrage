; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018ECA: 018ECA-018F20 (confirmed: executed in the CDL runs)

sub_018ECA:
		tst.b   ($FA14).w
		beq.s   loc_018EFC
		subq.b  #$01,($FA12).w
		bne.s   loc_018EFC
		move.b  ($FA13).w,($FA12).w
		addq.w  #$0001,($FB36).w
		cmpi.w  #$0003,($FB36).w
		bcc.s   loc_018EFE
		move.b  #$01,($FA27).w
		move.w  ($FB36).w,d0
		add.w   d0,d0
		move.w  data_018F2C(pc,d0.w),d0
		add.w   d0,$000E(a1)
loc_018EFC:
		rts
loc_018EFE:
		clr.b   ($FA14).w
		tst.b   ($FA16).w
		bne.s   loc_018EFC
		addq.b  #$01,($FA16).w
		move.b  #$01,($FA15).w
		move.w  ($FF04).w,d0
		add.w   d0,d0
		move.w  data_018F20(pc,d0.w),($E126).w
		rts
