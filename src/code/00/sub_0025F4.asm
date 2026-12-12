; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0025F4: 0025F4-0025FE (confirmed: executed in the CDL runs)

sub_0025F4:
		clr.w   $004C(a0)
		moveq.l #$02,d0
		jmp     sub_002EE8(pc)
