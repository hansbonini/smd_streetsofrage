; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002502: 002502-002516 (confirmed: executed in the CDL runs)

sub_002502:
		bclr.b  #$06,$0059(a0)
		move.b  #$05,$004E(a0)
		move.w  #$0090,d0
		jmp     sub_002C74(pc)
