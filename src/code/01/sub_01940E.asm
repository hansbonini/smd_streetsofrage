; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01940E: 01940E-01942E (confirmed: executed in the CDL runs)

sub_01940E:
		move.l  #$FFF00000,$000A(a1)
		jsr     sub_019074(pc)
		jsr     sub_0194E4(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		jmp     loc_018CD4(pc)
