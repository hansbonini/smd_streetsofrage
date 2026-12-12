; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002B14: 002B14-002B20 (confirmed: executed in the CDL runs)

sub_002B14:
		moveq.l #$5E,d0
		subq.b  #$01,$0041(a0)
		beq.w   sub_002EE8
		rts
