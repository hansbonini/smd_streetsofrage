; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006AA6: 006AA6-006AB4 (confirmed: executed in the CDL runs)

sub_006AA6:
		move.w  ($FF02).w,d0
		move.b  data_006AB4(pc,d0.w),d0
		or.b    d0,$0001(a0)
		rts
