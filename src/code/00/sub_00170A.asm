; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00170A: 00170A-00171A (confirmed: executed in the CDL runs)

sub_00170A:
		lea     jtbl_00171A(pc),a1
		move.w  ($F904).w,d0
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)
