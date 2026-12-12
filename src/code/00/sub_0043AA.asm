; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0043AA: 0043AA-0043D2 (confirmed: executed in the CDL runs)

sub_0043AA:
		cmpi.w  #$0014,($FF00).w
		bcs.w   loc_00442A
		cmpi.w  #$0018,($FF00).w
		bcc.w   loc_00442A
		tst.b   ($FA1A).w
		bne.s   loc_00442A
		lea     data_0045D4(pc),a1
		lea     ($B800).w,a0
		bsr.s   sub_0043D2
		lea     ($B880).w,a0
