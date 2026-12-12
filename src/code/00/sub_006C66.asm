; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006C66: 006C66-006C6E (confirmed: executed in the CDL runs)

sub_006C66:
		subq.b  #$01,$0047(a0)
		beq.s   sub_006C6E
		rts
