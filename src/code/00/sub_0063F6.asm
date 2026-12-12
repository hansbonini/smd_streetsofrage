; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0063F6: 0063F6-00640A (confirmed: executed in the CDL runs)

sub_0063F6:
		move.w  ($E002).w,d0
		sub.w   ($E006).w,d0
		add.w   d0,$0010(a0)
		lea     jtbl_00640A(pc),a1
		jmp     sub_00B186(pc)
