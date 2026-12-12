; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0024F4: 0024F4-002502 (confirmed: executed in the CDL runs)

sub_0024F4:
		move.b  #$05,$004E(a0)
		move.w  #$0082,d0
		jmp     sub_002EE8(pc)
