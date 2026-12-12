; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0112F2: 0112F2-011300 (confirmed: executed in the CDL runs)

sub_0112F2:
		move.w  ($FF02).w,d0
		add.w   d0,d0
		move.w  jtbl_011300(pc,d0.w),d0
		jmp     jtbl_011300(pc,d0.w)
