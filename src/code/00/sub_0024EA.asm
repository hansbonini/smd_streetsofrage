; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0024EA: 0024EA-0024F4 (confirmed: executed in the CDL runs)

sub_0024EA:
		clr.w   $004C(a0)
		moveq.l #$02,d0
		jmp     sub_002EE8(pc)
