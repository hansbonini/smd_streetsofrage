; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018D46: 018D46-018D62 (confirmed: executed in the CDL runs)

sub_018D46:
		move.l  #$FFF00000,$000A(a1)
		jsr     sub_019074(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		jmp     loc_018CD4(pc)
